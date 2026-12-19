unit uSGIGridZoom;

// ---------------------------------------------------------------------------
// Zoom das grids FNC com Ctrl + roda do mouse, como numa pagina web - 23/10/2026.
//
// Vale para TODA TTMSFNCDataGrid do SGI sem mexer em tela nenhuma: um
// TApplicationEvents (o mesmo esquema do uCorretorHotkey) pega a roda com
// Ctrl antes de ela chegar na grid e da' o zoom na grid que esta' debaixo do
// mouse. A grid nao rola junto. No notebook, o gesto de pinca do touchpad
// chega como Ctrl + roda e tambem funciona.
//
// O zoom e' de cada grid e fica guardado por estacao no SysConf.ini, secao
// [ZOOM_GRID], chave "<classe do form>.<nome da grid>" - por exemplo
// TfConsultaSGI.sgMonGrid=90. A tela reabre no zoom em que foi deixada.
// 100 = sem zoom; vai de 60 a 200, de 10 em 10.
//
// Quem redimensiona e' o proprio componente: ChangeDPIScale, a rotina que a
// TMS usa quando a janela troca de monitor. Ela escala fonte de todas as
// camadas, altura de linha, largura de coluna, cabecalho, rodape e filtro.
// E' protected, dai a classe de acesso no implementation.
//
// Fator(AGrid) junta o que muda o tamanho de uma grid alem do perfil: a
// escala do SGI (uScaleManager desenha a janela abaixo do DPI do monitor) e
// este zoom. O uSGIGridConfig multiplica fonte, linha e largura do perfil por
// ele; sem isso a grid voltaria ao tamanho do perfil a cada Apply.
// ---------------------------------------------------------------------------

interface

uses
  VCL.TMSFNCDataGrid;

type
  TSGIGridZoom = class
  public
    // Liga o Ctrl + roda para todas as grids (FormCreate do fMenu)
    class procedure Instalar; static;

    // Escala do SGI x zoom desta grid; 1 = tamanho do perfil. Na primeira
    // vez que ve a grid, aplica o zoom guardado para ela.
    class function Fator(AGrid: TTMSFNCDataGrid): Double; static;

    // Um passo de zoom: ADelta e' o da roda (> 0 aumenta)
    class procedure Passo(AGrid: TTMSFNCDataGrid; ADelta: Integer); static;
  end;

implementation

uses
  Winapi.Windows, Winapi.Messages, System.Classes, System.SysUtils, System.Math,
  System.IniFiles, System.Generics.Collections, Vcl.Controls, Vcl.Forms,
  Vcl.AppEvnts;

const
  ZOOM_PADRAO = 100;
  ZOOM_MINIMO = 60;
  ZOOM_MAXIMO = 200;
  ZOOM_PASSO  = 10;

  ARQUIVO_INI = 'SysConf.ini';
  SECAO_INI   = 'ZOOM_GRID';

type
  // ChangeDPIScale e' protected na TTMSFNCCustomDataGrid
  TGridAcesso = class(TTMSFNCDataGrid);

  // Recebe a roda da aplicacao e o aviso de grid destruida - as duas coisas
  // pedem metodo de objeto, dai ser componente.
  TReceptorZoom = class(TComponent)
  private
    FEventos: TApplicationEvents;
    FAcumulado: Integer;
    FUltimaGrid: TTMSFNCDataGrid;
    procedure AppMessage(var Msg: TMsg; var Handled: Boolean);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    procedure Ligar;
  end;

var
  Receptor: TReceptorZoom;
  Grids: TDictionary<TComponent, Integer>;   // grid -> zoom em %

procedure GarantirReceptor;
begin
  if Receptor = nil then
    Receptor := TReceptorZoom.Create(nil);
  if Grids = nil then
    Grids := TDictionary<TComponent, Integer>.Create;
end;

function ArquivoConfig: string;
begin
  Result := ExtractFilePath(Application.ExeName) + ARQUIVO_INI;
end;

// Grid sem dono ou sem nome (criada em codigo) fica sem zoom guardado
function ChaveDaGrid(AGrid: TTMSFNCDataGrid): string;
begin
  Result := '';
  if (AGrid.Owner <> nil) and (AGrid.Name <> '') then
    Result := AGrid.Owner.ClassName + '.' + AGrid.Name;
end;

function ZoomGuardado(AGrid: TTMSFNCDataGrid): Integer;
var
  Ini: TIniFile;
  Chave: string;
begin
  Result := ZOOM_PADRAO;
  Chave := ChaveDaGrid(AGrid);
  if Chave = '' then Exit;
  Ini := TIniFile.Create(ArquivoConfig);
  try
    Result := Ini.ReadInteger(SECAO_INI, Chave, ZOOM_PADRAO);
  finally
    Ini.Free;
  end;
  Result := EnsureRange(Result, ZOOM_MINIMO, ZOOM_MAXIMO);
end;

procedure GuardarZoom(AGrid: TTMSFNCDataGrid; APercentual: Integer);
var
  Ini: TIniFile;
  Chave: string;
begin
  Chave := ChaveDaGrid(AGrid);
  if Chave = '' then Exit;
  try
    Ini := TIniFile.Create(ArquivoConfig);
    try
      if APercentual = ZOOM_PADRAO then
        Ini.DeleteKey(SECAO_INI, Chave)
      else
        Ini.WriteInteger(SECAO_INI, Chave, APercentual);
    finally
      Ini.Free;
    end;
  except
    // Pasta do exe sem permissao de escrita: o zoom vale nesta sessao.
    // Nao vale uma caixa de erro no meio da roda do mouse.
  end;
end;

// Escala do SGI vista pela grid: o PPI em que ela esta' desenhada sobre o
// PPI do monitor. Form ainda sem janela (FormCreate, antes da aba) da' 1 -
// o ScaleForPPI que o TDI faz depois leva a grid junto.
// PixelsPerInch, e nao CurrentPPI: com janela, o CurrentPPI devolve o DPI do
// monitor (GetDpiForWindow), e a conta dava sempre 1.
function EscalaSGI(AGrid: TTMSFNCDataGrid): Double;
var
  Form: TCustomForm;
  PPI: Integer;
begin
  Result := 1;
  Form := GetParentForm(AGrid);
  if (Form = nil) or not Form.HandleAllocated or (AGrid.PixelsPerInch <= 0) then
    Exit;
  PPI := Form.Monitor.PixelsPerInch;
  if PPI > 0 then
    Result := AGrid.PixelsPerInch / PPI;
end;

// O ChangeDPIScale trunca altura de linha e largura de coluna para inteiro a
// cada chamada: indo e voltando no zoom, a grid perderia 1 px por vez. As
// duas sao refeitas aqui a partir do valor de antes, sem truncar.
procedure Redimensionar(AGrid: TTMSFNCDataGrid; ANovo: Integer);
var
  Atual, C: Integer;
  Linha: Double;
  Larguras: TArray<Single>;
begin
  Atual := Grids[AGrid];
  if ANovo = Atual then Exit;

  Linha := AGrid.DefaultRowHeight;
  SetLength(Larguras, AGrid.Columns.Count);
  for C := 0 to High(Larguras) do
    Larguras[C] := AGrid.Columns[C].Width;

  AGrid.BeginUpdate;
  try
    TGridAcesso(AGrid).ChangeDPIScale(ANovo, Atual);
    AGrid.DefaultRowHeight := Linha * ANovo / Atual;
    for C := 0 to High(Larguras) do
      AGrid.Columns[C].Width := Larguras[C] * ANovo / Atual;
  finally
    AGrid.EndUpdate;
  end;
  Grids[AGrid] := ANovo;
end;

function ZoomDaGrid(AGrid: TTMSFNCDataGrid): Integer;
var
  Guardado: Integer;
begin
  GarantirReceptor;
  if Grids.TryGetValue(AGrid, Result) then Exit;

  Grids.Add(AGrid, ZOOM_PADRAO);
  AGrid.FreeNotification(Receptor);

  Guardado := ZoomGuardado(AGrid);
  Redimensionar(AGrid, Guardado);
  Result := Guardado;
end;

// A grid em que o controle esta' (a propria, ou o editor/filtro dentro dela)
function GridDe(AControl: TControl): TTMSFNCDataGrid;
begin
  while (AControl <> nil) and not (AControl is TTMSFNCDataGrid) do
    AControl := AControl.Parent;
  Result := TTMSFNCDataGrid(AControl);
end;

{ TReceptorZoom }

procedure TReceptorZoom.Ligar;
begin
  if Assigned(FEventos) then Exit;
  FEventos := TApplicationEvents.Create(Self);
  FEventos.OnMessage := AppMessage;
end;

procedure TReceptorZoom.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if Operation <> opRemove then Exit;
  if Assigned(Grids) then
    Grids.Remove(AComponent);
  if AComponent = FUltimaGrid then
    FUltimaGrid := nil;
end;

procedure TReceptorZoom.AppMessage(var Msg: TMsg; var Handled: Boolean);
var
  Grid: TTMSFNCDataGrid;
begin
  if (Msg.message <> WM_MOUSEWHEEL) or ((LoWord(DWORD(Msg.wParam)) and MK_CONTROL) = 0) then
    Exit;

  // A grid debaixo do mouse, como no navegador; senao, a que recebeu a roda
  Grid := GridDe(FindVCLWindow(Msg.pt));
  if Grid = nil then
    Grid := GridDe(FindControl(Msg.hwnd));
  if (Grid = nil) or not Grid.HandleAllocated then Exit;
  // Janela desabilitada = ha' um modal por cima: a roda e' dele
  if not IsWindowEnabled(GetAncestor(Grid.Handle, GA_ROOT)) then Exit;
  Handled := True;

  // Touchpad manda a roda em pedacos menores que um "dente" (WHEEL_DELTA):
  // soma ate' completar um, senao a pinca pularia de 10 em 10% a cada evento
  if Grid <> FUltimaGrid then
  begin
    FAcumulado := 0;
    FUltimaGrid := Grid;
    Grid.FreeNotification(Self);
  end;
  Inc(FAcumulado, SmallInt(HiWord(DWORD(Msg.wParam))));
  while Abs(FAcumulado) >= WHEEL_DELTA do
  begin
    TSGIGridZoom.Passo(Grid, FAcumulado);
    Dec(FAcumulado, Sign(FAcumulado) * WHEEL_DELTA);
  end;
end;

{ TSGIGridZoom }

class procedure TSGIGridZoom.Instalar;
begin
  GarantirReceptor;
  Receptor.Ligar;
end;

class function TSGIGridZoom.Fator(AGrid: TTMSFNCDataGrid): Double;
begin
  Result := EscalaSGI(AGrid) * ZoomDaGrid(AGrid) / ZOOM_PADRAO;
end;

class procedure TSGIGridZoom.Passo(AGrid: TTMSFNCDataGrid; ADelta: Integer);
var
  Atual, Novo: Integer;
begin
  Atual := ZoomDaGrid(AGrid);
  if ADelta > 0 then
    Novo := Atual + ZOOM_PASSO
  else
    Novo := Atual - ZOOM_PASSO;
  Novo := EnsureRange(Novo, ZOOM_MINIMO, ZOOM_MAXIMO);
  if Novo = Atual then Exit;

  Redimensionar(AGrid, Novo);
  GuardarZoom(AGrid, Novo);
end;

initialization

finalization
  FreeAndNil(Receptor);
  FreeAndNil(Grids);

end.
