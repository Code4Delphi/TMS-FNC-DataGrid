unit uTemaExemplo;

{ ----------------------------------------------------------------------------
  Tema das TELAS do exemplo.

  Igual ao SGI: a janela e' pintada por um VCL Style (Windows11 Polar Dark /
  Polar Light, arquivos .vsf na pasta "estilos" do projeto, carregados em
  runtime - nao precisa mexer no .dproj) e a grid acompanha por uma flag so':
  TSGIGrid.DarkMode. No SGI essa flag e' fMenu.bTemaDark - nunca decida tema
  pelo NOME do estilo.

  Cor propria num controle com estilo (etiqueta colorida, texto verde do
  cabecalho): o estilo passa por cima da cor, a nao ser que se tire o elemento
  do StyleElements - seFont para a cor da fonte, seClient para o fundo. Quem
  faz isso aqui e' CorDaFonte / CorDoFundo.

  Se a pasta "estilos" nao for achada, PintarTela pinta os paineis a mao com
  as cores da grid (reserva - fica parecido, mas abas e checkboxes ficam no
  visual do Windows).
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.UITypes, Vcl.Graphics, Vcl.Controls,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Forms, Vcl.Buttons,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl;

const
  ESTILO_ESCURO = 'Windows11 Polar Dark';
  ESTILO_CLARO  = 'Windows11 Polar Light';

  { Fonte de icones do Windows 10/11 (codepoints da Segoe MDL2 Assets). }
  FONTE_ICONES   = 'Segoe MDL2 Assets';
  ICO_MENU       = $E700;
  ICO_PESQUISAR  = $E721;
  ICO_FECHAR     = $E711;
  ICO_TEMA       = $E793;
  ICO_ATUALIZAR  = $E72C;
  ICO_AJUDA      = $E897;
  ICO_SAIR       = $E7E8;
  ICO_PESSOA     = $E77B;
  ICO_PESSOAS    = $E716;
  ICO_TELEFONE   = $E717;
  ICO_DOCUMENTO  = $E8A5;
  ICO_FILTRO     = $E71C;
  ICO_EXPORTAR   = $EDE1;
  ICO_CONFIG     = $E713;
  ICO_GRAFICO    = $E9D2;
  ICO_ANEXO      = $E723;
  ICO_ADICIONAR  = $E710;
  ICO_OK         = $E73E;
  ICO_LOCAL      = $E707;
  ICO_PASTA      = $E8B7;
  ICO_EMAIL      = $E715;

  ICO_HISTORICO  = $E81C;
  ICO_DOWNLOAD   = $E896;
  ICO_LISTA      = $E8FD;
  ICO_CHECKBOX   = $E73A;
  ICO_PAGAMENTO  = $E8C7;
  ICO_ACORDO     = $E8FB;
  ICO_EXCLUIDO   = $E74D;
  ICO_RAIO       = $E945;
  ICO_MONITOR    = $E7F4;

  { Cores dos icones (BGR). Azul e' o do SGI. }
  COR_ICONE    = $00F5B041;
  COR_LARANJA  = $000080FF;
  COR_VERDE    = $0050D24A;
  COR_AMARELO  = $0016C7F5;
  COR_VERMELHO = $004444EF;

  { Altura das abas FNC em pixel logico (96 dpi); o padrao do componente e' 22. }
  ALTURA_ABA = 34;

type
  TCoresTema = record
    Fundo: TColor;        // fundo da janela
    Painel: TColor;       // barras e cabecalhos
    Campo: TColor;        // fundo de edit/combo/memo
    Texto: TColor;
    TextoSuave: TColor;   // rotulos
    Destaque: TColor;     // azul do SGI
    Verde: TColor;        // texto verde do cabecalho / documento no historico
  end;

{ Procura a pasta "estilos" acima do .exe e registra os .vsf. Devolve True se
  os dois estilos (escuro e claro) ficaram disponiveis. }
function CarregarEstilos: Boolean;
function EstiloDisponivel: Boolean;

{ Liga o tema: DarkMode da grid + VCL Style. }
procedure DefinirTema(AEscuro: Boolean);

function CoresTema: TCoresTema;

{ Chamar no FormCreate e sempre que o tema mudar. Com estilo carregado so'
  reaplica as cores proprias; sem estilo, pinta tudo a mao. }
procedure PintarTela(AControl: TWinControl);

{ Cor propria que sobrevive ao estilo. }
procedure CorDaFonte(AControl: TControl; ACor: TColor);
procedure CorDoFundo(APanel: TPanel; ACor: TColor);

{ Botao de icone (Segoe MDL2 Assets), como os da barra lateral do SGI. }
procedure ConfigurarBotaoIcone(ABotao: TSpeedButton; ACodigo: Cardinal;
  ACor: TColor = COR_ICONE; ATamanho: Integer = 16);
function Icone(ACodigo: Cardinal): string;

{ O TSGIGrid.Apply pinta celulas e colunas, mas nao a MOLDURA da grid FNC:
  o fundo livre (alem da ultima linha/coluna) e as barras do cabecalho e do
  rodape ficariam brancas no tema escuro. Chamar depois de todo Apply. }
procedure PintarMolduraGrid(AGrid: TTMSFNCDataGrid);

{ Formato de exibicao da coluna (numero, data). ATENCAO: em runtime nao basta
  preencher Columns[c].Formatting - o renderer so' aplica o formato se
  gcsFormatting estiver em Columns[c].Settings, e o componente so' liga essa
  marca sozinho em DESIGN-time (TTMSFNCDataGridColumn.UpdateSettings). Sem
  ela a data aparece como numero (46111) e o valor sem milhar. }
procedure FormatarColuna(AGrid: TTMSFNCDataGrid; ACol: Integer;
  AType: TTMSFNCDataGridDataFormattingType; const AFormat: string);

{ Abas com o TTMSFNCPageControl (FNC UI Pack, o mesmo pacote da grid).

  Criado em runtime de proposito: o .dfm do page control FNC carrega a
  colecao Pages, um TTMSFNCPageControlContainer por aba e os icones em SVG
  embutidos - escrever isso a mao e' fragil. Aqui o .dfm so' tem PAINEIS
  comuns (um por aba, Visible = False) e cada um vai para dentro do
  Container da sua pagina. AConteudos[i] = nil cria a aba com um aviso de
  "nao faz parte do exemplo".

  AdaptToStyle = True: o componente segue o VCL Style (Polar Dark / Light),
  como no SGI. AFonte <> '' troca a fonte do titulo (o SGI usa Consolas nas
  abas do cadastro). }
function CriarAbas(AOwner: TComponent; AParent: TWinControl;
  const ATitulos: array of string; const AConteudos: array of TControl;
  const AFonte: string = ''): TTMSFNCPageControl;

{ Painel/form que esta' dentro da pagina AIndex (o primeiro controle do
  Container). }
{ Page control que JA' esta' no .dfm (paginas e containers desenhados no
  designer): poe o titulo com icone em cada pagina (o .dfm guarda texto
  simples), aplica as cores do tema e liga a sincronizacao das paginas - o
  mesmo que o CriarAbas faz com o que ele cria. }
procedure PrepararAbas(APC: TTMSFNCPageControl; const ATitulos: array of string);

function ConteudoDaAba(APC: TTMSFNCPageControl; AIndex: Integer): TControl;

{ Troca a aba ativa por codigo. Use SEMPRE este, e nao ActivePageIndex
  direto: ver SincronizarPaginas na implementacao. }
procedure MostrarAba(APC: TTMSFNCPageControl; AIndex: Integer);

{ Titulo de aba com icone: o texto da aba FNC aceita HTML, entao o icone vai
  como <font face="Segoe MDL2 Assets" color="#RRGGBB"> antes do texto - sem
  bitmap, e na cor que se quiser. A cor do texto continua vindo do
  TabAppearance (ativa / normal / hover). }
function Aba(ACodigo: Cardinal; const ATexto: string; ACor: TColor = COR_ICONE): string;

{ Cores do tema nas abas FNC: barra, aba normal / ativa / hover, texto,
  borda e o fundo de cada pagina. O AdaptToStyle do componente deixava as
  abas brancas no Polar Dark, por isso as cores vao aqui, a mao, a partir
  das mesmas cores da grid. O PintarTela chama para todo page control que
  achar, entao a troca de tema repinta as abas tambem. }
procedure PintarAbas(APC: TTMSFNCPageControl);

implementation

uses
  System.Math, System.IOUtils, Vcl.Themes, Vcl.Styles, VCL.TMSFNCGraphicsTypes,
  uSGIGridConfig;

var
  FEstilos: Boolean;

{ --------------------------------------------------------------------------- }

function Icone(ACodigo: Cardinal): string;
begin
  Result := Char(ACodigo);
end;

function CarregarEstilos: Boolean;
var
  Pasta, Arq: string;
  I: Integer;
  Info: TStyleInfo;
begin
  Result := False;
  Pasta := ExtractFilePath(ParamStr(0));
  for I := 0 to 4 do
  begin
    if DirectoryExists(TPath.Combine(Pasta, 'estilos')) then
    begin
      for Arq in TDirectory.GetFiles(TPath.Combine(Pasta, 'estilos'), '*.vsf') do
        if TStyleManager.IsValidStyle(Arq, Info) and
           (TStyleManager.Style[Info.Name] = nil) then
          TStyleManager.LoadFromFile(Arq);
      Break;
    end;
    Pasta := ExtractFilePath(ExcludeTrailingPathDelimiter(Pasta));
    if Pasta = '' then
      Break;
  end;
  FEstilos := (TStyleManager.Style[ESTILO_ESCURO] <> nil) and
              (TStyleManager.Style[ESTILO_CLARO] <> nil);
  Result := FEstilos;
end;

function EstiloDisponivel: Boolean;
begin
  Result := FEstilos;
end;

procedure DefinirTema(AEscuro: Boolean);
begin
  TSGIGrid.DarkMode := AEscuro;
  if FEstilos then
  begin
    if AEscuro then
      TStyleManager.TrySetStyle(ESTILO_ESCURO, False)
    else
      TStyleManager.TrySetStyle(ESTILO_CLARO, False);
  end;
end;

function CoresTema: TCoresTema;
var
  S: TSGIGridSettings;
begin
  S := TSGIGrid.BuildSettings(gpDefault);   // resolve claro/escuro pelo DarkMode
  Result.Fundo := S.CorFundo;
  Result.Texto := S.CorTexto;
  Result.Painel := S.CorFundoHeader;
  if TSGIGrid.DarkMode then
  begin
    Result.Campo      := $00403833;
    Result.TextoSuave := $00C8C0B8;
    Result.Destaque   := $00F5B041;
    Result.Verde      := $0050D24A;
  end
  else
  begin
    Result.Campo      := clWhite;
    Result.TextoSuave := $00505050;
    Result.Destaque   := $00B06010;
    Result.Verde      := $00308A16;
  end;
end;

procedure CorDaFonte(AControl: TControl; ACor: TColor);
begin
  AControl.StyleElements := AControl.StyleElements - [seFont];
  if AControl is TLabel then
    TLabel(AControl).Font.Color := ACor
  else if AControl is TPanel then
    TPanel(AControl).Font.Color := ACor
  else if AControl is TSpeedButton then
    TSpeedButton(AControl).Font.Color := ACor
  else if AControl is TCheckBox then
    TCheckBox(AControl).Font.Color := ACor;
end;

procedure CorDoFundo(APanel: TPanel; ACor: TColor);
begin
  APanel.StyleElements := APanel.StyleElements - [seClient];
  APanel.ParentBackground := False;
  APanel.Color := ACor;
end;

procedure ConfigurarBotaoIcone(ABotao: TSpeedButton; ACodigo: Cardinal;
  ACor: TColor; ATamanho: Integer);
begin
  ABotao.Flat := True;
  ABotao.Caption := Icone(ACodigo);
  ABotao.Font.Name := FONTE_ICONES;
  ABotao.Font.Size := ATamanho;
  ABotao.Font.Style := [];
  ABotao.ParentFont := False;
  ABotao.ShowHint := True;
  CorDaFonte(ABotao, ACor);
end;

procedure PintarMolduraGrid(AGrid: TTMSFNCDataGrid);
var
  S: TSGIGridSettings;
begin
  S := TSGIGrid.BuildSettings(gpDefault);
  AGrid.Fill.Kind := gfkSolid;
  AGrid.Fill.Color := S.CorFundo;
  AGrid.Header.Fill.Kind := gfkSolid;
  AGrid.Header.Fill.Color := S.CorFundoHeader;
  AGrid.Header.Bar.Fill.Color := S.CorFundoHeader;
  AGrid.Footer.Fill.Color := S.CorFundo;
  AGrid.Footer.Bar.Fill.Color := S.CorFundo;
end;

procedure FormatarColuna(AGrid: TTMSFNCDataGrid; ACol: Integer;
  AType: TTMSFNCDataGridDataFormattingType; const AFormat: string);
begin
  AGrid.Columns[ACol].Formatting.&Type := AType;
  AGrid.Columns[ACol].Formatting.Format := AFormat;
  AGrid.Columns[ACol].Settings := AGrid.Columns[ACol].Settings + [gcsFormatting];
end;

type
  { O page control FNC so' esconde a pagina ANTERIOR (FPrevActivePageContainer)
    quando outra fica ativa. Pagina criada em runtime por AddPage pode ficar
    visivel por baixo sem nunca ter sido "a anterior" - e aparece onde a
    pagina da frente nao cobre (era a aba Dados vazando por tras do Historico
    e do Devedor). Este ajudante, dono do page control, deixa visivel so' o
    container da aba ativa a cada troca. }
  TSincronizaAbas = class(TComponent)
  private
    FPC: TTMSFNCPageControl;
  public
    procedure Mudou(Sender: TObject; APreviousPageIndex, ACurrentPageIndex: Integer);
  end;

procedure SincronizarPaginas(APC: TTMSFNCPageControl);
var
  I: Integer;
  Cont: TWinControl;
begin
  for I := 0 to APC.Pages.Count - 1 do
  begin
    Cont := TTMSFNCPageControlPage(APC.Pages[I]).Container;
    if Cont = nil then
      Continue;
    Cont.Visible := I = APC.ActivePageIndex;
    if Cont.Visible then
      Cont.BringToFront;
  end;
end;

procedure TSincronizaAbas.Mudou(Sender: TObject; APreviousPageIndex, ACurrentPageIndex: Integer);
begin
  SincronizarPaginas(FPC);
end;

procedure LigarSincronizacao(APC: TTMSFNCPageControl);
var
  Sinc: TSincronizaAbas;
begin
  Sinc := TSincronizaAbas.Create(APC);   // liberado junto com o page control
  Sinc.FPC := APC;
  APC.OnChangePage := Sinc.Mudou;
end;

procedure MostrarAba(APC: TTMSFNCPageControl; AIndex: Integer);
begin
  if (AIndex < 0) or (AIndex >= APC.Pages.Count) then
    Exit;
  APC.ActivePageIndex := AIndex;
  SincronizarPaginas(APC);
end;

function CriarAbas(AOwner: TComponent; AParent: TWinControl;
  const ATitulos: array of string; const AConteudos: array of TControl;
  const AFonte: string): TTMSFNCPageControl;
var
  I: Integer;
  Pg: TTMSFNCPageControlPage;
  L: TLabel;
begin
  Result := TTMSFNCPageControl.Create(AOwner);
  Result.Parent := AParent;
  Result.Align := alClient;
  { TabSize.Height e' usado direto em pixel no desenho: vai pela escala do
    monitor (no 4K a 150%, 34 vira 51). }
  Result.TabSize.Height := MulDiv(ALTURA_ABA, AParent.CurrentPPI, 96);
  PintarAbas(Result);
  if AFonte <> '' then
    Result.TabAppearance.Font.Name := AFonte;

  for I := 0 to High(ATitulos) do
  begin
    Pg := Result.AddPage(ATitulos[I]);
    if (I <= High(AConteudos)) and (AConteudos[I] <> nil) then
    begin
      AConteudos[I].Parent := Pg.Container;
      AConteudos[I].Align := alClient;
      AConteudos[I].Visible := True;
      { Painel transparente deixaria aparecer o fundo do container FNC. }
      if AConteudos[I] is TPanel then
        TPanel(AConteudos[I]).ParentBackground := False;
    end
    else
    begin
      L := TLabel.Create(AOwner);
      L.Parent := Pg.Container;
      L.AlignWithMargins := True;
      L.Margins.SetBounds(16, 16, 16, 16);
      L.Align := alTop;
      L.Caption := 'Esta aba existe no SGI e não faz parte do exemplo.';
    end;
  end;
  LigarSincronizacao(Result);
  MostrarAba(Result, 0);
end;

procedure PrepararAbas(APC: TTMSFNCPageControl; const ATitulos: array of string);
var
  I: Integer;
begin
  for I := 0 to Min(High(ATitulos), APC.Pages.Count - 1) do
    APC.Pages[I].Text := ATitulos[I];
  PintarAbas(APC);
  LigarSincronizacao(APC);
  MostrarAba(APC, 0);
end;

function Aba(ACodigo: Cardinal; const ATexto: string; ACor: TColor): string;
begin
  Result := Format('<font face="%s" color="%s">%s</font>&nbsp;&nbsp;%s',
    [FONTE_ICONES, TSGIGrid.HexDeCor(ACor), Icone(ACodigo), ATexto]);
end;

function ConteudoDaAba(APC: TTMSFNCPageControl; AIndex: Integer): TControl;
var
  Cont: TWinControl;
begin
  Result := nil;
  if (AIndex < 0) or (AIndex >= APC.Pages.Count) then
    Exit;
  { Pages[i] devolve o TTMSFNCTabSetTab da classe base; o Container e' da
    TTMSFNCPageControlPage. }
  Cont := TTMSFNCPageControlPage(APC.Pages[AIndex]).Container;
  if (Cont <> nil) and (Cont.ControlCount > 0) then
    Result := Cont.Controls[0];
end;

{ ---------------------------------------------------------------------------
  Reserva: sem estilo, pinta a mao.
  --------------------------------------------------------------------------- }
procedure PintarSemEstilo(AControl: TWinControl);
var
  C: TCoresTema;

  procedure Pintar(W: TWinControl);
  var
    I: Integer;
    Ctl: TControl;
  begin
    for I := 0 to W.ControlCount - 1 do
    begin
      Ctl := W.Controls[I];
      if Ctl.Tag = 1 then             // cor propria: nao repinta
        Continue;

      if Ctl is TPanel then
      begin
        TPanel(Ctl).ParentBackground := False;
        TPanel(Ctl).Color := C.Painel;
        TPanel(Ctl).Font.Color := C.Texto;
      end
      else if (Ctl is TLabel) and (seFont in Ctl.StyleElements) then
      begin
        TLabel(Ctl).Transparent := True;
        TLabel(Ctl).Font.Color := C.TextoSuave;
      end
      else if Ctl is TCustomEdit then
      begin
        TEdit(Ctl).Color := C.Campo;
        TEdit(Ctl).Font.Color := C.Texto;
      end
      else if Ctl is TComboBox then
      begin
        TComboBox(Ctl).Color := C.Campo;
        TComboBox(Ctl).Font.Color := C.Texto;
      end
      else if Ctl is TScrollBox then
      begin
        TScrollBox(Ctl).Color := C.Fundo;
        TScrollBox(Ctl).ParentBackground := False;
      end;

      if Ctl is TWinControl then
        Pintar(TWinControl(Ctl));
    end;
  end;

begin
  C := CoresTema;
  if AControl is TForm then
  begin
    TForm(AControl).Color := C.Fundo;
    TForm(AControl).Font.Color := C.Texto;
  end;
  Pintar(AControl);
end;

procedure PintarAbasDentro(AControl: TWinControl);
var
  I: Integer;
begin
  for I := 0 to AControl.ControlCount - 1 do
  begin
    if AControl.Controls[I] is TTMSFNCPageControl then
      PintarAbas(TTMSFNCPageControl(AControl.Controls[I]));
    if AControl.Controls[I] is TWinControl then
      PintarAbasDentro(TWinControl(AControl.Controls[I]));
  end;
end;

procedure PintarAbas(APC: TTMSFNCPageControl);
var
  C: TCoresTema;
  Borda, Hover: TColor;
  I: Integer;
  Cont: TWinControl;
  Pg: TTMSFNCPageControlPage;
begin
  C := CoresTema;
  if TSGIGrid.DarkMode then
  begin
    Borda := $00574B42;
    Hover := $00473C35;
  end
  else
  begin
    Borda := $00D6CEC6;
    Hover := $00EFE8E2;
  end;

  APC.AdaptToStyle := False;
  APC.Fill.Kind := gfkSolid;
  APC.Fill.Color := C.Painel;           // barra atras das abas
  APC.Stroke.Color := Borda;

  with APC.TabAppearance do
  begin
    Fill.Kind := gfkSolid;        Fill.Color := C.Painel;
    ActiveFill.Kind := gfkSolid;  ActiveFill.Color := C.Fundo;
    HoverFill.Kind := gfkSolid;   HoverFill.Color := Hover;
    DownFill.Kind := gfkSolid;    DownFill.Color := C.Fundo;
    Stroke.Color := Borda;
    ActiveStroke.Color := Borda;
    HoverStroke.Color := Borda;
    DownStroke.Color := Borda;
    TextColor := C.TextoSuave;
    ActiveTextColor := C.Texto;
    HoverTextColor := C.Texto;
    DownTextColor := C.Texto;
    Font.Color := C.Texto;
  end;

  for I := 0 to APC.Pages.Count - 1 do
  begin
    Pg := TTMSFNCPageControlPage(APC.Pages[I]);
    { ATENCAO: pagina criada em runtime (AddPage) nasce com
      UseDefaultAppearance = False, e ai o desenho ignora o TabAppearance e
      usa as cores da propria aba (ActiveColor branco, texto preto) - era a
      aba branca no tema escuro. No .dfm o IDE grava True, por isso as abas
      desenhadas no designer nao tem o problema. }
    Pg.UseDefaultAppearance := True;
    Cont := Pg.Container;
    if Cont is TTMSFNCPageControlContainer then
    begin
      TTMSFNCPageControlContainer(Cont).Fill.Kind := gfkSolid;
      TTMSFNCPageControlContainer(Cont).Fill.Color := C.Fundo;
      TTMSFNCPageControlContainer(Cont).Stroke.Color := Borda;
    end;
  end;
end;

procedure PintarTela(AControl: TWinControl);
begin
  PintarAbasDentro(AControl);
  if not FEstilos then
    PintarSemEstilo(AControl);
  { Com estilo, o proprio VCL Style pinta tudo; as cores proprias ja foram
    postas por CorDaFonte / CorDoFundo e sobrevivem a troca de estilo. }
end;

end.
