unit uPrincipal;

{ ----------------------------------------------------------------------------
  Janela principal no formato do SGI:
  - barra lateral de icones a esquerda (consulta, fechar aba, tema, recriar
    banco, ajuda, sair);
  - abas TDI: "Pesquisar" (Consulta Geral) e uma aba por processo aberto,
    cada uma com um "x" que fecha;
  - titulo da janela com tema, monitor e calibracao da grid, como a barra de
    titulo do SGI (TSGIGrid.DescricaoMonitor / DescricaoCalibracao).

  Tambem liga o zoom com Ctrl + roda (uSGIGridZoom) para todas as grids e
  repassa F2 / F3 para o cadastro da aba ativa.
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  System.UITypes, System.Types, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl;

type
  TfPrincipal = class(TForm)
    pnLateral: TPanel;
    sbMenu: TSpeedButton;
    sbConsulta: TSpeedButton;
    sbFecharAba: TSpeedButton;
    sbTema: TSpeedButton;
    sbRecriarBanco: TSpeedButton;
    sbSair: TSpeedButton;
    sbAjuda: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure sbConsultaClick(Sender: TObject);
    procedure sbFecharAbaClick(Sender: TObject);
    procedure sbTemaClick(Sender: TObject);
    procedure sbRecriarBancoClick(Sender: TObject);
    procedure sbAjudaClick(Sender: TObject);
    procedure sbSairClick(Sender: TObject);
  private
    FAbriuConsulta: Boolean;
    { Abas TDI: TTMSFNCPageControl criado em runtime (ver CriarAbas). }
    pcTDI: TTMSFNCPageControl;
    function NovaAba(AForm: TForm; const ATitulo: string): Integer;
    function FormDaAba(AIndex: Integer): TForm;
    procedure FecharAba(AIndex: Integer);
    procedure TDIBeforeClosePage(Sender: TObject; APageIndex: Integer;
      var ACloseAction: TTMSFNCPageControlPageCloseAction);
    procedure AtualizarTitulo;
  public
    procedure AbrirCadastro(ASOLICod: Integer);
    { Chamado pelo cadastro depois de gravar, para a consulta refletir. }
    procedure AtualizarConsulta;
  end;

var
  fPrincipal: TfPrincipal;

implementation

{$R *.dfm}

uses
  Vcl.Themes, uDM, uSGIGridConfig, uSGIGridZoom, uTemaExemplo,
  uConsultaGeral, uCadastroGeral;

procedure TfPrincipal.FormCreate(Sender: TObject);
begin
  TSGIGridZoom.Instalar;            // Ctrl + roda em todas as grids
  KeyPreview := True;               // F2 / F3 do cadastro

  { No SGI a preferencia vem da tabela SGIUsuGridPref, lida no login
    (TSGIGrid.CarregarPrefUsuario). O zebrado nasce DESLIGADO la; aqui
    ligamos para o exemplo mostrar a faixa alternada. }
  var P := TSGIGrid.PrefUsuario;
  P.Zebrado := True;
  TSGIGrid.PrefUsuario := P;

  ConfigurarBotaoIcone(sbMenu, ICO_MENU);
  ConfigurarBotaoIcone(sbConsulta, ICO_PESQUISAR);
  ConfigurarBotaoIcone(sbFecharAba, ICO_FECHAR);
  ConfigurarBotaoIcone(sbTema, ICO_TEMA);
  ConfigurarBotaoIcone(sbRecriarBanco, ICO_ATUALIZAR);
  ConfigurarBotaoIcone(sbAjuda, ICO_AJUDA);
  ConfigurarBotaoIcone(sbSair, ICO_SAIR);

  { TDI: o "x" de fechar e' do proprio componente (CloseMode = tcmTab). }
  pcTDI := CriarAbas(Self, Self, [], []);
  pcTDI.Options.CloseMode := tcmTab;
  pcTDI.OnBeforeClosePage := TDIBeforeClosePage;

  PintarTela(Self);
  AtualizarTitulo;
end;

procedure TfPrincipal.FormShow(Sender: TObject);
begin
  if FAbriuConsulta then
    Exit;
  FAbriuConsulta := True;
  NovaAba(TfConsultaGeral.Create(Self), Aba(ICO_PESQUISAR, 'Pesquisar'));
end;

procedure TfPrincipal.AtualizarTitulo;
var
  Tema: string;
begin
  if EstiloDisponivel then
    Tema := TStyleManager.ActiveStyle.Name
  else if TSGIGrid.DarkMode then
    Tema := 'escuro (sem estilo)'
  else
    Tema := 'claro (sem estilo)';
  Caption := Format('SGI  [ Exemplo com dados fictícios | Tema: %s | %s | Grid %s ]',
    [Tema, TSGIGrid.DescricaoMonitor, TSGIGrid.DescricaoCalibracao]);
end;

{ ---------------------------------------------------------------------------
  Abas
  --------------------------------------------------------------------------- }

function TfPrincipal.NovaAba(AForm: TForm; const ATitulo: string): Integer;
var
  Pg: TTMSFNCPageControlPage;
begin
  Pg := pcTDI.AddPage(ATitulo);
  PintarAbas(pcTDI);          // a pagina nova tambem segue o tema
  AForm.BorderStyle := bsNone;
  AForm.Parent := Pg.Container;
  AForm.Align := alClient;
  AForm.Show;
  Result := pcTDI.Pages.Count - 1;
  pcTDI.ActivePageIndex := Result;
end;

function TfPrincipal.FormDaAba(AIndex: Integer): TForm;
var
  C: TControl;
begin
  C := ConteudoDaAba(pcTDI, AIndex);
  if C is TForm then
    Result := TForm(C)
  else
    Result := nil;
end;

procedure TfPrincipal.FecharAba(AIndex: Integer);
var
  F: TForm;
begin
  if (AIndex < 0) or (AIndex >= pcTDI.Pages.Count) then
    Exit;
  F := FormDaAba(AIndex);
  if F is TfConsultaGeral then
  begin
    ShowMessage('A aba Pesquisar fica sempre aberta.');
    Exit;
  end;
  F.Free;
  pcTDI.RemovePage(AIndex);
end;

{ O "x" da aba: o componente pergunta antes. A aba e' fechada por FecharAba
  (libera o form e remove a pagina) fora do evento - remover a pagina de
  dentro do proprio evento de fechar dela nao e' seguro. }
procedure TfPrincipal.TDIBeforeClosePage(Sender: TObject; APageIndex: Integer;
  var ACloseAction: TTMSFNCPageControlPageCloseAction);
begin
  { Qualificado pelo tipo: VCL.TMSFNCTabSet tem outro enum com ttcaNone. }
  ACloseAction := TTMSFNCPageControlPageCloseAction.ttcaNone;
  TThread.ForceQueue(nil,
    procedure
    begin
      FecharAba(APageIndex);
    end);
end;

procedure TfPrincipal.AbrirCadastro(ASOLICod: Integer);
var
  I: Integer;
  F: TForm;
begin
  for I := 0 to pcTDI.Pages.Count - 1 do
  begin
    F := FormDaAba(I);
    if (F is TfCadastroGeral) and (TfCadastroGeral(F).SOLICod = ASOLICod) then
    begin
      pcTDI.ActivePageIndex := I;
      Exit;
    end;
  end;

  { Primeiro poe na aba (a grid ja tem onde se desenhar), depois carrega. }
  F := TfCadastroGeral.Create(Self);
  var Idx := NovaAba(F, Aba(ICO_DOCUMENTO, IntToStr(ASOLICod), COR_AMARELO));
  try
    TfCadastroGeral(F).Carregar(ASOLICod);
  except
    F.Free;
    pcTDI.RemovePage(Idx);
    raise;
  end;
end;

procedure TfPrincipal.AtualizarConsulta;
var
  I: Integer;
  F: TForm;
begin
  for I := 0 to pcTDI.Pages.Count - 1 do
  begin
    F := FormDaAba(I);
    if F is TfConsultaGeral then
      TfConsultaGeral(F).Pesquisar;
  end;
end;

procedure TfPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  F: TForm;
begin
  if (Key <> VK_F2) and (Key <> VK_F3) then
    Exit;
  F := FormDaAba(pcTDI.ActivePageIndex);
  if (F is TfCadastroGeral) and TfCadastroGeral(F).Atalho(Key) then
    Key := 0;
end;

{ ---------------------------------------------------------------------------
  Barra lateral
  --------------------------------------------------------------------------- }

procedure TfPrincipal.sbConsultaClick(Sender: TObject);
begin
  if pcTDI.Pages.Count > 0 then
    pcTDI.ActivePageIndex := 0;
end;

procedure TfPrincipal.sbFecharAbaClick(Sender: TObject);
begin
  FecharAba(pcTDI.ActivePageIndex);
end;

procedure TfPrincipal.sbTemaClick(Sender: TObject);
var
  I: Integer;
  F: TForm;
begin
  { Uma flag so' decide o tema - no SGI e' fMenu.bTemaDark. }
  DefinirTema(not TSGIGrid.DarkMode);
  PintarTela(Self);
  AtualizarTitulo;

  for I := 0 to pcTDI.Pages.Count - 1 do
  begin
    F := FormDaAba(I);
    if F is TfConsultaGeral then
      TfConsultaGeral(F).AplicarTema
    else if F is TfCadastroGeral then
      TfCadastroGeral(F).AplicarTema;
  end;
end;

procedure TfPrincipal.sbRecriarBancoClick(Sender: TObject);
var
  I: Integer;
begin
  if Application.MessageBox(PChar('Apagar o banco de exemplo e criar de novo pelo ' +
    'criar_banco.sql?' + sLineBreak + 'As datas passam a ser relativas a hoje.'),
    'Atenção', MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;

  { Fecha os cadastros abertos: eles apontam para registros que vao sumir. }
  for I := pcTDI.Pages.Count - 1 downto 0 do
    if FormDaAba(I) is TfCadastroGeral then
    begin
      FormDaAba(I).Free;
      pcTDI.RemovePage(I);
    end;

  Screen.Cursor := crHourGlass;
  try
    dmDados.RecriarBanco;
  finally
    Screen.Cursor := crDefault;
  end;
  AtualizarConsulta;
end;

procedure TfPrincipal.sbAjudaClick(Sender: TObject);
begin
  ShowMessage(
    'Exemplo da TTMSFNCDataGrid no padrão do SGI Imobill (dados fictícios).' + sLineBreak +
    sLineBreak +
    '- Duplo clique num processo abre o cadastro numa aba.' + sLineBreak +
    '- No cadastro: F2 = Dados, F3 = Histórico.' + sLineBreak +
    '- Ctrl + roda do mouse: zoom da grid.' + sLineBreak +
    '- Rodapé da consulta: clique numa situação para filtrar.' + sLineBreak +
    '- Botão direito na grid: agrupar, abrir, copiar.' + sLineBreak +
    sLineBreak +
    'Veja o LEIA-ME.md na pasta do projeto.');
end;

procedure TfPrincipal.sbSairClick(Sender: TObject);
begin
  Close;
end;

end.
