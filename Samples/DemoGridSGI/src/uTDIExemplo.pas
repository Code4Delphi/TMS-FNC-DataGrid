unit uTDIExemplo;

{ ----------------------------------------------------------------------------
  TDI (Tabbed Document Interface) do exemplo - mesma API e mesmo
  comportamento do TDI.pas do SGI. A diferenca e' so' o componente: o SGI usa
  TRzPageControl; aqui e' o TTMSFNCPageControl.

  Comportamento (igual ao SGI):
    - TTDI.Create(Owner, FormPadrao, PodeFechar): cria o page control e abre
      o form padrao (a Consulta Geral).
    - MostrarFormulario(Classe, Multi): sem Multi, se ja' existe aba dessa
      classe so' ativa a aba; com Multi, cria outra (o cadastro do processo
      abre assim, uma aba por processo).
    - A tela e' criada DENTRO da aba (dona = a pagina) e o Caption do form
      vira o titulo da aba. O icone vem de TDIIconeAbaProximo, como o SGI faz
      com o icone do item de menu.
    - O "x" da aba chama CloseTab: Form.Close (o form pode recusar no
      OnCloseQuery), libera o form e remove a pagina. As abas NORMAIS da tela
      (Dados / Historico / ...) somem junto, porque sao do form.
    - Fechou a ultima aba: o form padrao reabre sozinho (OnTabHide do SGI).
    - TDIFecharAba(Form): o botao "Fechar" de uma tela fecha a propria aba.
  ---------------------------------------------------------------------------- }

interface

uses
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl;

type
  TTDI = class(TComponent)
  private
    FPageControl: TTMSFNCPageControl;
    FFormPadrao: TFormClass;
    procedure BeforeClosePage(Sender: TObject; APageIndex: Integer;
      var ACloseAction: TTMSFNCPageControlPageCloseAction);
    function CriarFormulario(Classe: TFormClass): TForm;
    function Pagina(AClasseForm: TFormClass): Integer;
  public
    constructor Create(AOwner: TWinControl; aFormPadrao: TFormClass;
      PodeFechar: Boolean); reintroduce;
    { No SGI e' procedure; aqui devolve o form aberto (ou ja' existente). }
    function MostrarFormulario(Classe: TFormClass; Multi: Boolean): TForm;
    procedure CloseTab(APagina: Integer);
    procedure Fechar(Todas: Boolean);
    function Formulario(APagina: Integer): TForm;
    function PaginaDoForm(AForm: TCustomForm): Integer;
    procedure Ativar(APagina: Integer);
    function Quantidade: Integer;
    property PageControl: TTMSFNCPageControl read FPageControl;
    property FormPadrao: TFormClass read FFormPadrao write FFormPadrao;
  end;

var
  { Icone (codepoint Segoe MDL2) e cor da PROXIMA aba que o TDI abrir - no
    SGI e' o icone do item de menu que abriu a tela. Volta ao padrao depois
    de usado. }
  TDIIconeAbaProximo: Cardinal = 0;
  TDICorIconeProximo: TColor = clNone;

{ Fecha a aba onde o form esta' (botao Fechar das telas). Fora do evento de
  quem chamou, como o PostMessage(WM_CLOSE_TAB) do SGI. }
function TDIFecharAba(AForm: TCustomForm): Boolean;

implementation

uses
  System.Math, uTemaExemplo;

var
  FTDIAtivo: TTDI;    // um TDI por aplicacao, como o fMenu.FTDI

function TDIFecharAba(AForm: TCustomForm): Boolean;
var
  Idx: Integer;
begin
  Result := False;
  if (FTDIAtivo = nil) or (AForm = nil) then
    Exit;
  Idx := FTDIAtivo.PaginaDoForm(AForm);
  if Idx < 0 then
    Exit;
  TThread.ForceQueue(nil,
    procedure
    begin
      FTDIAtivo.CloseTab(Idx);
    end);
  Result := True;
end;

{ TTDI }

constructor TTDI.Create(AOwner: TWinControl; aFormPadrao: TFormClass; PodeFechar: Boolean);
begin
  inherited Create(AOwner);
  FTDIAtivo := Self;

  { Abas do TDI: TTMSFNCPageControl com o "x" em cada aba (no SGI:
    TRzPageControl com ShowCloseButton). As cores seguem o tema. }
  FPageControl := CriarAbas(Self, AOwner, [], []);
  if PodeFechar then
    FPageControl.Options.CloseMode := tcmTab;
  FPageControl.OnBeforeClosePage := BeforeClosePage;

  FFormPadrao := aFormPadrao;
  if Assigned(FFormPadrao) then
    MostrarFormulario(FFormPadrao, False);
end;

function TTDI.Quantidade: Integer;
begin
  Result := FPageControl.Pages.Count;
end;

function TTDI.Formulario(APagina: Integer): TForm;
var
  C: TControl;
begin
  C := ConteudoDaAba(FPageControl, APagina);
  if C is TForm then
    Result := TForm(C)
  else
    Result := nil;
end;

function TTDI.PaginaDoForm(AForm: TCustomForm): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Quantidade - 1 do
    if Formulario(I) = AForm then
      Exit(I);
end;

procedure TTDI.Ativar(APagina: Integer);
begin
  MostrarAba(FPageControl, APagina);
end;

{ Procura a aba de uma classe a partir da ativa, para alternar entre as
  instancias quando houver mais de uma (mesma regra do Pagina do SGI). }
function TTDI.Pagina(AClasseForm: TFormClass): Integer;
var
  I, Inicio: Integer;
begin
  Result := -1;
  Inicio := 0;
  if (FPageControl.ActivePageIndex >= 0) and
     (Formulario(FPageControl.ActivePageIndex) is AClasseForm) then
    Inicio := FPageControl.ActivePageIndex;
  for I := Inicio to Quantidade - 1 do
    if Formulario(I) is AClasseForm then
    begin
      Result := I;
      if I <> FPageControl.ActivePageIndex then
        Break;
    end;
end;

function TTDI.MostrarFormulario(Classe: TFormClass; Multi: Boolean): TForm;
var
  Idx: Integer;
begin
  if not Multi then   // se nao pode criar mais de uma instancia da classe
  begin
    Idx := Pagina(Classe);
    if Idx >= 0 then  // achou: so' ativa
    begin
      TDIIconeAbaProximo := 0;
      TDICorIconeProximo := clNone;
      Ativar(Idx);
      Exit(Formulario(Idx));
    end;
  end;
  Result := CriarFormulario(Classe);
end;

function TTDI.CriarFormulario(Classe: TFormClass): TForm;
var
  Pg: TTMSFNCPageControlPage;
  Icone: Cardinal;
  Cor: TColor;
begin
  Pg := FPageControl.AddPage('Carregando...');

  { O form nasce dentro da aba (dono = container da pagina), como o
    TFormClass(Classe).Create(NovaAba) do SGI. }
  Result := Classe.Create(Pg.Container);
  Result.BorderStyle := bsNone;
  Result.Align := alClient;
  Result.Parent := Pg.Container;

  { Titulo da aba = Caption do form, com o icone pedido. }
  Icone := TDIIconeAbaProximo;
  Cor := TDICorIconeProximo;
  TDIIconeAbaProximo := 0;
  TDICorIconeProximo := clNone;
  if Icone = 0 then
    Icone := ICO_DOCUMENTO;
  if Cor = clNone then
    Cor := COR_ICONE;
  Pg.Text := Aba(Icone, Result.Caption, Cor);

  PintarAbas(FPageControl);
  Ativar(Quantidade - 1);
  Result.Show;
end;

{ O "x" da aba: o componente pergunta antes. A aba e' fechada por CloseTab
  fora do evento - remover a pagina de dentro do evento de fechar dela nao e'
  seguro. }
procedure TTDI.BeforeClosePage(Sender: TObject; APageIndex: Integer;
  var ACloseAction: TTMSFNCPageControlPageCloseAction);
begin
  { Qualificado pelo tipo: VCL.TMSFNCTabSet tem outro enum com ttcaNone. }
  ACloseAction := TTMSFNCPageControlPageCloseAction.ttcaNone;
  TThread.ForceQueue(nil,
    procedure
    begin
      CloseTab(APageIndex);
    end);
end;

procedure TTDI.CloseTab(APagina: Integer);
var
  Form: TForm;
begin
  if (APagina < 0) or (APagina >= Quantidade) then
    Exit;
  Form := Formulario(APagina);
  if Form <> nil then
  begin
    Form.Close;              // OnCloseQuery / OnClose do form valem
    if Form.Visible then     // o form recusou
      Exit;
    Form.Free;
  end;
  FPageControl.RemovePage(APagina);

  { Fechou a ultima: reabre o form padrao (OnTabHide do SGI). }
  if (Quantidade = 0) and Assigned(FFormPadrao) then
    MostrarFormulario(FFormPadrao, False)
  else
    Ativar(Min(APagina, Quantidade - 1));
end;

{ Todas = True fecha tudo, menos as duas primeiras abas (mesma regra do
  Fechar do SGI); False fecha a ativa. }
procedure TTDI.Fechar(Todas: Boolean);
var
  I: Integer;
begin
  if FPageControl.ActivePageIndex < 0 then
    Exit;
  if Todas then
  begin
    for I := Quantidade - 1 downto 0 do
      if I > 1 then
        CloseTab(I);
  end
  else
    CloseTab(FPageControl.ActivePageIndex);
end;

end.
