unit uPrincipal;

{ ----------------------------------------------------------------------------
  Janela principal no formato do SGI:
  - barra lateral de icones a esquerda (consulta, fechar aba, tema, recriar
    banco, campos adicionais, ajuda, sair);
  - TDI (FTDI, uTDIExemplo): o mesmo TTDI do SGI. As telas principais -
    Pesquisar (form padrao), o processo aberto pelo duplo clique e Campos
    adicionais - abrem como aba do TDI, com "x". As abas DE DENTRO de cada
    tela (Dados / Historico / ...) sao abas normais, sem "x", e fecham junto
    quando a aba do TDI fecha;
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
  uTDIExemplo;

type
  TfPrincipal = class(TForm)
    pnLateral: TPanel;
    sbMenu: TSpeedButton;
    sbConsulta: TSpeedButton;
    sbFecharAba: TSpeedButton;
    sbTema: TSpeedButton;
    sbRecriarBanco: TSpeedButton;
    sbCamposAd: TSpeedButton;
    sbSair: TSpeedButton;
    sbAjuda: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure sbConsultaClick(Sender: TObject);
    procedure sbFecharAbaClick(Sender: TObject);
    procedure sbTemaClick(Sender: TObject);
    procedure sbRecriarBancoClick(Sender: TObject);
    procedure sbCamposAdClick(Sender: TObject);
    procedure sbAjudaClick(Sender: TObject);
    procedure sbSairClick(Sender: TObject);
  private
    procedure AtualizarTitulo;
  public
    { TDI da aplicacao - no SGI: fMenu.FTDI. }
    FTDI: TTDI;
    { Duplo clique na consulta: abre o processo numa aba do TDI (uma por
      processo; se ja' estiver aberto, so' ativa). }
    procedure AbrirCadastro(ASOLICod: Integer);
    { Chamado pelo cadastro depois de gravar, para a consulta refletir. }
    procedure AtualizarConsulta;
    { Fecha a aba do TDI onde o form esta' (botao Fechar das telas). }
    procedure FecharForm(AForm: TForm);
    { Campo adicional incluido/alterado: consulta e cadastros abertos
      recarregam o que depende dele. }
    procedure AvisarCamposAlterados;
  end;

var
  fPrincipal: TfPrincipal;

implementation

{$R *.dfm}

uses
  Vcl.Themes, uDM, uSGIGridConfig, uSGIGridZoom, uTemaExemplo,
  uConsultaGeral, uCadastroGeral, uCadValAndaCampos;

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
  ConfigurarBotaoIcone(sbCamposAd, ICO_CHECKBOX);
  ConfigurarBotaoIcone(sbAjuda, ICO_AJUDA);
  ConfigurarBotaoIcone(sbSair, ICO_SAIR);

  PintarTela(Self);
  AtualizarTitulo;
end;

{ O TDI nasce no primeiro Show, com a janela ja' no tamanho final - como o
  FTDI := TTDI.Create(Self, TfConsultaSGI, False) do fMenu. A consulta e' o
  form padrao: se todas as abas fecharem, ela reabre. }
procedure TfPrincipal.FormShow(Sender: TObject);
begin
  if FTDI <> nil then
    Exit;
  TDIIconeAbaProximo := ICO_PESQUISAR;
  FTDI := TTDI.Create(Self, TfConsultaGeral, True);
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
  Telas no TDI
  --------------------------------------------------------------------------- }

procedure TfPrincipal.AbrirCadastro(ASOLICod: Integer);
var
  I: Integer;
  F: TForm;
begin
  for I := 0 to FTDI.Quantidade - 1 do
  begin
    F := FTDI.Formulario(I);
    if (F is TfCadastroGeral) and (TfCadastroGeral(F).SOLICod = ASOLICod) then
    begin
      FTDI.Ativar(I);
      Exit;
    end;
  end;

  { Como no SGI: o processo vai numa variavel e o TDI cria a tela (Multi =
    True, uma aba por processo). O cadastro le' o codigo no FormCreate. }
  ProcessoParaAbrir := ASOLICod;
  TDIIconeAbaProximo := ICO_DOCUMENTO;
  TDICorIconeProximo := COR_AMARELO;
  FTDI.MostrarFormulario(TfCadastroGeral, True);
end;

procedure TfPrincipal.FecharForm(AForm: TForm);
begin
  TDIFecharAba(AForm);
end;

procedure TfPrincipal.AtualizarConsulta;
var
  I: Integer;
begin
  for I := 0 to FTDI.Quantidade - 1 do
    if FTDI.Formulario(I) is TfConsultaGeral then
      TfConsultaGeral(FTDI.Formulario(I)).Pesquisar;
end;

procedure TfPrincipal.AvisarCamposAlterados;
var
  I: Integer;
  F: TForm;
begin
  for I := 0 to FTDI.Quantidade - 1 do
  begin
    F := FTDI.Formulario(I);
    if F is TfConsultaGeral then
    begin
      TfConsultaGeral(F).RecarregarCatalogo;
      TfConsultaGeral(F).Pesquisar;
    end
    else if F is TfCadastroGeral then
      TfCadastroGeral(F).RecarregarCamposAdicionais;
  end;
end;

procedure TfPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  F: TForm;
begin
  if ((Key <> VK_F2) and (Key <> VK_F3)) or (FTDI = nil) then
    Exit;
  F := FTDI.Formulario(FTDI.PageControl.ActivePageIndex);
  if (F is TfCadastroGeral) and TfCadastroGeral(F).Atalho(Key) then
    Key := 0;
end;

{ ---------------------------------------------------------------------------
  Barra lateral
  --------------------------------------------------------------------------- }

procedure TfPrincipal.sbConsultaClick(Sender: TObject);
begin
  TDIIconeAbaProximo := ICO_PESQUISAR;
  FTDI.MostrarFormulario(TfConsultaGeral, False);
end;

procedure TfPrincipal.sbFecharAbaClick(Sender: TObject);
begin
  FTDI.Fechar(False);
end;

procedure TfPrincipal.sbCamposAdClick(Sender: TObject);
begin
  TDIIconeAbaProximo := ICO_CHECKBOX;
  TDICorIconeProximo := COR_VERDE;
  FTDI.MostrarFormulario(TfCadValAndaCampos, False);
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

  for I := 0 to FTDI.Quantidade - 1 do
  begin
    F := FTDI.Formulario(I);
    if F is TfConsultaGeral then
      TfConsultaGeral(F).AplicarTema
    else if F is TfCadastroGeral then
      TfCadastroGeral(F).AplicarTema
    else if F is TfCadValAndaCampos then
      TfCadValAndaCampos(F).AplicarTema;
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
  for I := FTDI.Quantidade - 1 downto 0 do
    if FTDI.Formulario(I) is TfCadastroGeral then
      FTDI.CloseTab(I);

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
    '- Duplo clique num processo abre o cadastro numa aba do TDI.' + sLineBreak +
    '- O "x" da aba do TDI fecha a tela e as abas de dentro dela.' + sLineBreak +
    '- No cadastro: F2 = Dados, F3 = Histórico.' + sLineBreak +
    '- Ctrl + roda do mouse: zoom da grid.' + sLineBreak +
    '- Rodapé da consulta: clique numa situação para filtrar.' + sLineBreak +
    '- Botão direito na grid: agrupar, larguras, abrir, copiar.' + sLineBreak +
    sLineBreak +
    'Veja o LEIA-ME.md na pasta do projeto.');
end;

procedure TfPrincipal.sbSairClick(Sender: TObject);
begin
  Close;
end;

end.
