unit uCadastroGeral;

{ ----------------------------------------------------------------------------
  CADASTRO GERAL - exemplo no padrao do uCadSGI do SGI Imobill.

  Uma aba por processo. Em cima, o cabecalho: a caixa colorida da situacao
  (CANCELAMENTO EM ..., SUSPENSO EM ..., ou a situacao e o prazo) e tres
  linhas com mensalista, devedor, cartorio e melhor contato.

  Abas:
    Dados da Intimacao ( F2 ) - grid de devedores, campos do processo e,
                                a direita, exigencia do cartorio e observacao
    Historico ( F3 )          - sub-abas Andamento (grid com as colunas do
                                SGI, documento em verde) e Custas
    Devedor / Mutuario        - cartoes dos participantes, ficha e enderecos
    (as demais abas ficam so' como no SGI, sem conteudo no exemplo)

  Todas as grids sao montadas pelo mesmo TSGIGrid.Apply da consulta: muda so'
  a lista de colunas. Gravar pergunta antes, com o Nao como padrao (regra da
  casa para qualquer acao que altere dado).
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.UITypes, System.Types, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCCustomGrid, VCL.TMSFNCDataGrid,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl, System.Rtti,
  VCL.TMSFNCDataGridConditionalFormatting;

type
  TTextoAndamento = record
    Complemento: string;
    ObsInterna: string;
  end;

  { Um campo adicional na aba "Campos adicionais" (SGIValAndaCampos). }
  TCampoTela = record
    Cod: Integer;          // SGIValAndaCamposCod
    Tipo: Integer;         // 2 lista, 3 data, 4 texto
    Rotulo: string;
    Obrigatorio: Boolean;
    Ctl: TControl;         // TComboBox / TDateTimePicker / TEdit
  end;

  TfCadastroGeral = class(TForm)
    { cabecalho }
    pnCabecalho: TPanel;
    pnStatus: TPanel;
    lbStatus1: TLabel;
    lbStatus2: TLabel;
    lbStatus3: TLabel;
    pnInfo: TPanel;
    pnLinha1: TPanel;
    pnLinha2: TPanel;
    pnLinha3: TPanel;
    { rodape }
    pnBotoes: TPanel;
    btnIncluir: TButton;
    btnAlterar: TButton;
    btnRequerimento: TButton;
    ckClonar: TCheckBox;
    lbAviso: TLabel;
    { Conteudo das abas: cada painel vai para dentro de uma pagina do
      container do TTMSFNCPageControl (pcAbas), no proprio .dfm. }
    pnAbaDados: TPanel;
    pnAbaHistorico: TPanel;
    pnAbaDevedor: TPanel;
    pnAbaCampos: TPanel;
    lbCamposInfo: TLabel;
    sbCamposAdicionais: TScrollBox;
    { Dados }
    pnDevedoresTopo: TPanel;
    pnDevIcone: TPanel;
    lbDevIcone: TLabel;
    GridDevedores: TTMSFNCDataGrid;
    pnLateral: TPanel;
    lbExigencia: TLabel;
    mExigencia: TMemo;
    pnObsLateral: TPanel;
    lbObs: TLabel;
    mObs: TMemo;
    pnDadosMeio: TPanel;
    sbDados: TScrollBox;
    lbCredor: TLabel;
    edCredor: TEdit;
    lbCredorCNPJ: TLabel;
    edCredorCNPJ: TEdit;
    lbCredorEndereco: TLabel;
    edCredorEndereco: TEdit;
    lbCartorioCod: TLabel;
    edCartorioCod: TEdit;
    edCartorio: TEdit;
    lbRegistro: TLabel;
    edRegistro: TEdit;
    lbMatricula: TLabel;
    edMatricula: TEdit;
    lbSubtipo: TLabel;
    cbSubtipo: TComboBox;
    lbClassif: TLabel;
    cbClassif: TComboBox;
    ckCondominio: TCheckBox;
    lbEndereco: TLabel;
    edEndereco: TEdit;
    lbComplemento: TLabel;
    edComplemento: TEdit;
    lbNumero: TLabel;
    edNumero: TEdit;
    lbBairro: TLabel;
    edBairro: TEdit;
    lbCidade: TLabel;
    edCidade: TEdit;
    lbUF: TLabel;
    cbUF: TComboBox;
    lbCEP: TLabel;
    edCEP: TEdit;
    lbValorAvaliacao: TLabel;
    edValorAvaliacao: TEdit;
    lbQtdParcelas: TLabel;
    edQtdParcelas: TEdit;
    lbPrimeiroVenc: TLabel;
    dtPrimeiroVenc: TDateTimePicker;
    lbValorDeclarado: TLabel;
    edValorDeclarado: TEdit;
    lbDataContrato: TLabel;
    dtDataContrato: TDateTimePicker;
    lbContrato: TLabel;
    edContrato: TEdit;
    lbClausulas: TLabel;
    pnOutorga: TPanel;
    lbOutorgaNenhuma: TLabel;
    lbNumCliente: TLabel;
    edNumCliente: TEdit;
    lbMensalista: TLabel;
    cbMensalista: TComboBox;
    lbProduto: TLabel;
    cbProduto: TComboBox;
    lbFase: TLabel;
    cbFase: TComboBox;
    lbResponsavel: TLabel;
    cbResponsavel: TComboBox;
    lbPrioridade: TLabel;
    cbPrioridade: TComboBox;
    lbTipoContrato: TLabel;
    cbTipoContrato: TComboBox;
    lbValorAtraso: TLabel;
    edValorAtraso: TEdit;
    lbDiasAtraso: TLabel;
    edDiasAtraso: TEdit;
    lbPrazo: TLabel;
    dtPrazo: TDateTimePicker;
    lbProtocolo: TLabel;
    edProtocolo: TEdit;
    lbMelhorContato: TLabel;
    cbMelhorContato: TComboBox;
    lbSituacaoFlags: TLabel;
    ckSuspenso: TCheckBox;
    ckCancelado: TCheckBox;
    ckConcluido: TCheckBox;
    pnImoveis: TPanel;
    lbImoveisTit: TLabel;
    lbImovelPrincipal: TLabel;
    pnBadgePrincipal: TPanel;
    lbImovelDesc: TLabel;
    { Historico }
    pnAndamento: TPanel;
    pnHistFiltros: TPanel;
    ckCasoReiniciado: TCheckBox;
    ckArquivo: TCheckBox;
    ckFaseStatus: TCheckBox;
    ckBI: TCheckBox;
    ckObsInterna: TCheckBox;
    pnHistIcones: TPanel;
    sbHistAtualizar: TSpeedButton;
    sbHistAnexo: TSpeedButton;
    sbHistTelefone: TSpeedButton;
    sbHistEmail: TSpeedButton;
    pnHistMemos: TPanel;
    mComplemento: TMemo;
    mObsInterna: TMemo;
    GridAndamentos: TTMSFNCDataGrid;
    pnCustasHist: TPanel;
    GridCustas: TTMSFNCDataGrid;
    pnTotalCustas: TPanel;
    lbTotalCustas: TLabel;
    { Devedor }
    pnCards: TPanel;
    pnDevForm: TPanel;
    lbPessoa: TLabel;
    cbPessoa: TComboBox;
    lbDevCPF: TLabel;
    edDevCPF: TEdit;
    lbDevNome: TLabel;
    edDevNome: TEdit;
    lbSexo: TLabel;
    cbSexo: TComboBox;
    lbRG: TLabel;
    edRG: TEdit;
    lbProfissao: TLabel;
    edProfissao: TEdit;
    lbDevEmail: TLabel;
    edDevEmail: TEdit;
    lbNacionalidade: TLabel;
    cbNacionalidade: TComboBox;
    lbTipo: TLabel;
    cbTipo: TComboBox;
    lbEstCivil: TLabel;
    cbEstCivil: TComboBox;
    lbRegime: TLabel;
    cbRegime: TComboBox;
    lbConjuge: TLabel;
    edConjuge: TEdit;
    lbDevTelefone: TLabel;
    edDevTelefone: TEdit;
    btnLimparDev: TButton;
    btnGravarDev: TButton;
    pnEnderecosTit: TPanel;
    lbEnderecosTit: TLabel;
    GridEnderecos: TTMSFNCDataGrid;
    { Abas (TTMSFNCPageControl no .dfm - editaveis no designer). }
    pcAbas: TTMSFNCPageControl;
    pgDados: TTMSFNCPageControlContainer;
    pgHistorico: TTMSFNCPageControlContainer;
    pgDevedor: TTMSFNCPageControlContainer;
    pgPrefeituras: TTMSFNCPageControlContainer;
    lbAvisoPrefeituras: TLabel;
    pgComplemento: TTMSFNCPageControlContainer;
    lbAvisoComplemento: TLabel;
    pgDocumentos: TTMSFNCPageControlContainer;
    lbAvisoDocumentos: TLabel;
    pgCampos: TTMSFNCPageControlContainer;
    pcDadosSub: TTMSFNCPageControl;
    pgDadosForm: TTMSFNCPageControlContainer;
    pcHist: TTMSFNCPageControl;
    pgAndamento: TTMSFNCPageControlContainer;
    pgCustasHist: TTMSFNCPageControlContainer;
    pgAcordo: TTMSFNCPageControlContainer;
    lbAvisoAcordo: TLabel;
    pgContato: TTMSFNCPageControlContainer;
    lbAvisoContato: TLabel;
    pgExcluidos: TTMSFNCPageControlContainer;
    lbAvisoExcluidos: TLabel;
    pgIA: TTMSFNCPageControlContainer;
    lbAvisoIA: TLabel;
    pgMonitorPlat: TTMSFNCPageControlContainer;
    lbAvisoMonitorPlat: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure CampoAlterado(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure HistOpcaoClick(Sender: TObject);
    procedure sbHistAtualizarClick(Sender: TObject);
    procedure GridAndamentosCellClick(Sender: TObject; AColumn, ARow: Integer);
    procedure GridCustasBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
    procedure GridCustasAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell);
    procedure GridDevedoresCellClick(Sender: TObject; AColumn, ARow: Integer);
    procedure btnLimparDevClick(Sender: TObject);
    procedure btnGravarDevClick(Sender: TObject);
  private
    FSOLICod: Integer;
    FCarregando: Boolean;
    FCarregou: Boolean;
    FAlterado: Boolean;
    FDevSel: Integer;                                     // SOLIMCod na ficha
    FTextos: TDictionary<Integer, TTextoAndamento>;       // SOLIACod -> textos
    FCampos: TList<TCampoTela>;       // aba Campos adicionais
    procedure CarregarCombo(ACombo: TComboBox; const ASQL: string);
    procedure SelecionarCodigo(ACombo: TComboBox; ACodigo: Integer);
    function CodigoDoCombo(ACombo: TComboBox): Integer;
    procedure SelecionarTexto(ACombo: TComboBox; const ATexto: string);
    procedure CarregarProcesso;
    procedure CarregarCabecalho;
    procedure CarregarDevedores;
    procedure CarregarAndamentos;
    procedure CarregarCustas;
    procedure MostrarDevedor(ASOLIMCod: Integer);
    procedure CardClick(Sender: TObject);
    procedure LimparLinha(ALinha: TPanel);
    function AddSeg(ALinha: TPanel; const ATexto: string; ACor: TColor;
      ANegrito: Boolean = False): TLabel;
    procedure SetAlterado(AValor: Boolean);
    procedure MontarCamposAdicionais;
    function CamposObrigatoriosOk: Boolean;
    procedure GravarCamposAdicionais;
  public
    { Campo adicional incluido/alterado na outra aba: remonta a aba. }
    procedure RecarregarCamposAdicionais;
    procedure Carregar(ASOLICod: Integer);
    procedure AplicarTema;
    { F2 = Dados, F3 = Historico. Devolve True se tratou a tecla. }
    function Atalho(AKey: Word): Boolean;
    property SOLICod: Integer read FSOLICod;
  end;

var
  { Processo que a proxima tela vai abrir. Como no SGI: quem chama preenche e
    pede ao TDI (fPrincipal.FTDI.MostrarFormulario(TfCadastroGeral, True));
    o FormCreate le' e o Caption vira o titulo da aba. }
  ProcessoParaAbrir: Integer = 0;

implementation

{$R *.dfm}

uses
  System.Math, System.DateUtils, System.StrUtils, FireDAC.Comp.Client, Data.DB,
  uDM, uSGIGridConfig, uTemaExemplo, uModeloGrid, uPrincipal;

const
  { GridAndamentos }
  AND_LANC = 0;  AND_PROX = 1;  AND_DIAS = 2;  AND_POR = 3;  AND_DESC = 4;
  AND_RESP = 5;  AND_GRUPO = 6; AND_ATRIB = 7; AND_BI_INI = 8; AND_BI_FIM = 9;
  AND_BI_DIAS = 10; AND_BI_HORAS = 11; AND_CUSTA = 12; AND_ID = 13;
  { GridCustas }
  CUS_SITUACAO = 5;
  { GridDevedores: ID escondido no fim }
  DEV_ID = 9;

  FMT_DATAHORA = 'dd/mm/yyyy hh:nn:ss';

{ ---------------------------------------------------------------------------
  Criacao / carga
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.FormCreate(Sender: TObject);
begin
  FTextos := TDictionary<Integer, TTextoAndamento>.Create;
  FSOLICod := ProcessoParaAbrir;
  ProcessoParaAbrir := 0;
  Caption := IntToStr(FSOLICod);    // titulo da aba no TDI
  FCampos := TList<TCampoTela>.Create;

  CarregarCombo(cbMensalista, 'select CLICod, CLINome from CLI order by CLINome');
  CarregarCombo(cbProduto, 'select IPROCod, IPRODesc from IPRO order by IPRODesc');
  CarregarCombo(cbFase, 'select FaseCod, FaseDesc from FASE order by FaseCod');
  CarregarCombo(cbResponsavel, 'select OPECod, OPENome from OPE order by OPENome');
  cbPrioridade.Items.CommaText := 'Normal,Alta,Urgente';
  cbSubtipo.Items.CommaText := 'Lote,Casa,Apartamento,Sala';
  cbClassif.Items.CommaText := 'Urbano,Rural';
  cbUF.Items.CommaText := 'AC,AL,AM,AP,BA,CE,DF,ES,GO,MA,MG,MS,MT,PA,PB,PE,PI,PR,' +
    'RJ,RN,RO,RR,RS,SC,SE,SP,TO';
  cbTipoContrato.Items.CommaText := 'HABITACIONAL_PROPRIOS,SFH,SFI,CONSORCIO';
  cbMelhorContato.Items.CommaText := 'E-mail,WhatsApp,Telefone';
  cbPessoa.Items.CommaText := 'Física,Jurídica';
  cbSexo.Items.CommaText := 'M,F';
  cbNacionalidade.Items.CommaText := 'Brasileira,Estrangeira';
  cbTipo.Items.CommaText := 'Mutuario,Conjuge,Fiador';
  cbEstCivil.Items.CommaText := '"Solteiro(a)","Casado(a)","Divorciado(a)",' +
    '"Viúvo(a)","União estável"';
  cbRegime.Items.CommaText := '"","Comunhão parcial de bens",' +
    '"Comunhão universal de bens","Separação total de bens"';

  { Icones (Segoe MDL2 Assets), como os do SGI. }
  lbDevIcone.Font.Name := FONTE_ICONES;
  lbDevIcone.Caption := Icone(ICO_PESSOAS);
  CorDaFonte(lbDevIcone, COR_ICONE);
  ConfigurarBotaoIcone(sbHistAtualizar, ICO_ATUALIZAR, $000080FF);
  ConfigurarBotaoIcone(sbHistAnexo, ICO_ANEXO);
  ConfigurarBotaoIcone(sbHistTelefone, ICO_TELEFONE);
  ConfigurarBotaoIcone(sbHistEmail, ICO_EMAIL);

  { Etiquetas com cor propria. }
  CorDoFundo(pnOutorga, $00888A0F);           // verde-azulado do SGI
  CorDaFonte(pnOutorga, clWhite);
  pnOutorga.Caption := #$2713 + ' Outorga';
  CorDoFundo(pnBadgePrincipal, $00888A0F);
  CorDaFonte(pnBadgePrincipal, clWhite);

  { Abas como no SGI. Paginas, containers e paineis estao no .dfm; aqui so'
    o que o .dfm nao guarda: titulo com icone (HTML), cores do tema e a
    sincronizacao das paginas (PrepararAbas). }
  PrepararAbas(pcAbas, [
    Aba(ICO_PESSOAS, 'Dados da Intimação - Alteração ( F2 )'),
    Aba(ICO_HISTORICO, 'Histórico ( F3 )', COR_LARANJA),
    Aba(ICO_CHECKBOX, 'Devedor /  Mutuário'),
    Aba(ICO_TELEFONE, 'Prefeituras - Emissão de documentos'),
    Aba(ICO_LISTA, 'Complemento do Imóvel'),
    Aba(ICO_DOCUMENTO, 'Lista de documentos'),
    Aba(ICO_LISTA, 'Campos adicionais', COR_VERDE)]);
  PrepararAbas(pcDadosSub, [Aba(ICO_LISTA, 'Dados')]);
  PrepararAbas(pcHist, [
    Aba(ICO_ATUALIZAR, 'Andamento'),
    Aba(ICO_PAGAMENTO, 'Custas', COR_VERDE),
    Aba(ICO_ACORDO, 'Acordo', COR_AMARELO),
    Aba(ICO_PESSOA, 'Contato com comprador'),
    Aba(ICO_EXCLUIDO, 'Dados excluídos', COR_VERMELHO),
    Aba(ICO_RAIO, 'IA Importa Dados', COR_AMARELO),
    Aba(ICO_MONITOR, 'Monitor Andamento Plataforma', COR_LARANJA)]);

  PintarTela(Self);
end;

procedure TfCadastroGeral.FormDestroy(Sender: TObject);
begin
  FTextos.Free;
  FCampos.Free;
end;

procedure TfCadastroGeral.FormResize(Sender: TObject);
begin
  mComplemento.Width := pnHistMemos.ClientWidth div 2;
end;

procedure TfCadastroGeral.FormShow(Sender: TObject);
begin
  if FCarregou or (FSOLICod = 0) then
    Exit;
  FCarregou := True;
  Carregar(FSOLICod);
end;

procedure TfCadastroGeral.Carregar(ASOLICod: Integer);
begin
  FSOLICod := ASOLICod;
  FCarregando := True;
  try
    CarregarProcesso;
    CarregarCabecalho;
    CarregarDevedores;
    CarregarAndamentos;
    CarregarCustas;
    MontarCamposAdicionais;
  finally
    FCarregando := False;
  end;
  SetAlterado(False);
end;

procedure TfCadastroGeral.AplicarTema;
begin
  PintarTela(Self);
  FCarregando := True;
  try
    CarregarCabecalho;      // cores dos segmentos dependem do tema
    CarregarDevedores;      // grids remontadas: o Apply resolve as cores
    CarregarAndamentos;
    CarregarCustas;
  finally
    FCarregando := False;
  end;
end;

function TfCadastroGeral.Atalho(AKey: Word): Boolean;
begin
  Result := True;
  case AKey of
    VK_F2: MostrarAba(pcAbas, 0);     // Dados
    VK_F3: MostrarAba(pcAbas, 1);     // Historico
  else
    Result := False;
  end;
end;

procedure TfCadastroGeral.CarregarCombo(ACombo: TComboBox; const ASQL: string);
var
  Q: TFDQuery;
begin
  ACombo.Items.Clear;
  Q := dmDados.Abrir(ASQL, []);
  try
    while not Q.Eof do
    begin
      ACombo.Items.AddObject(Q.Fields[1].AsString, TObject(NativeInt(Q.Fields[0].AsInteger)));
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

procedure TfCadastroGeral.SelecionarCodigo(ACombo: TComboBox; ACodigo: Integer);
var
  I: Integer;
begin
  ACombo.ItemIndex := -1;
  for I := 0 to ACombo.Items.Count - 1 do
    if NativeInt(ACombo.Items.Objects[I]) = ACodigo then
    begin
      ACombo.ItemIndex := I;
      Exit;
    end;
end;

function TfCadastroGeral.CodigoDoCombo(ACombo: TComboBox): Integer;
begin
  if ACombo.ItemIndex < 0 then
    Result := 0
  else
    Result := NativeInt(ACombo.Items.Objects[ACombo.ItemIndex]);
end;

procedure TfCadastroGeral.SelecionarTexto(ACombo: TComboBox; const ATexto: string);
begin
  ACombo.ItemIndex := ACombo.Items.IndexOf(ATexto);
end;

{ ---------------------------------------------------------------------------
  Aba Dados
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.CarregarProcesso;
var
  Q: TFDQuery;

  procedure Data(APicker: TDateTimePicker; const ACampo: string);
  var
    D: TDateTime;
  begin
    D := CampoData(Q.FieldByName(ACampo));
    if D > 0 then APicker.Date := D else APicker.Date := Date;
  end;

begin
  Q := dmDados.Abrir(
    'select s.*, c.CartorioNome from SOLI s ' +
    'left join CARTORIO c on c.CartorioCod = s.CartorioCod where s.SOLICod = ?', [FSOLICod]);
  try
    if Q.IsEmpty then
      raise Exception.CreateFmt('Processo %d não encontrado.', [FSOLICod]);

    edCredor.Text         := Q.FieldByName('SOLICredor').AsString;
    edCredorCNPJ.Text     := Q.FieldByName('SOLICredorCNPJ').AsString;
    edCredorEndereco.Text := Q.FieldByName('SOLICredorEndereco').AsString;
    edCartorioCod.Text    := Q.FieldByName('CartorioCod').AsString;
    edCartorio.Text       := Q.FieldByName('CartorioNome').AsString;
    edRegistro.Text       := Q.FieldByName('SOLIRegistro').AsString;
    edMatricula.Text      := Q.FieldByName('SOLIMatricula').AsString;
    SelecionarTexto(cbSubtipo, Q.FieldByName('SOLISubtipoBem').AsString);
    SelecionarTexto(cbClassif, Q.FieldByName('SOLIClassifImovel').AsString);
    ckCondominio.Checked  := Q.FieldByName('SOLICondominio').AsInteger = 1;
    edEndereco.Text       := Q.FieldByName('SOLIEndereco').AsString;
    edComplemento.Text    := Q.FieldByName('SOLIComplemento').AsString;
    edNumero.Text         := Q.FieldByName('SOLINumero').AsString;
    edBairro.Text         := Q.FieldByName('SOLIBairro').AsString;
    edCidade.Text         := Q.FieldByName('SOLICidade').AsString;
    SelecionarTexto(cbUF, Q.FieldByName('SOLIUF').AsString);
    edCEP.Text            := Q.FieldByName('SOLICEP').AsString;
    edValorAvaliacao.Text := FormatFloat('#,##0.00', CampoFloat(Q.FieldByName('SOLIValorAvaliacao')));
    edQtdParcelas.Text    := Q.FieldByName('SOLIQtdParcelas').AsString;
    Data(dtPrimeiroVenc, 'SOLIPrimeiroVencimento');
    edValorDeclarado.Text := FormatFloat('#,##0.00', CampoFloat(Q.FieldByName('SOLIValorDeclarado')));
    Data(dtDataContrato, 'SOLIDataContrato');
    edContrato.Text       := Q.FieldByName('SOLIContrato').AsString;
    edNumCliente.Text     := Q.FieldByName('SOLINumCliente').AsString;
    SelecionarCodigo(cbMensalista, Q.FieldByName('CLICod').AsInteger);
    SelecionarCodigo(cbProduto, Q.FieldByName('IPROCod').AsInteger);
    SelecionarCodigo(cbFase, Q.FieldByName('FaseCod').AsInteger);
    SelecionarCodigo(cbResponsavel, Q.FieldByName('OPECod').AsInteger);
    SelecionarTexto(cbPrioridade, Q.FieldByName('SOLIPrioridade').AsString);
    SelecionarTexto(cbTipoContrato, Q.FieldByName('SOLITipoContrato').AsString);
    edValorAtraso.Text    := FormatFloat('#,##0.00', CampoFloat(Q.FieldByName('SOLIValorAtraso')));
    edDiasAtraso.Text     := Q.FieldByName('SOLIDiasAtraso').AsString;
    Data(dtPrazo, 'SOLIPrazo');
    edProtocolo.Text      := Q.FieldByName('SOLIProtocolo').AsString;
    SelecionarTexto(cbMelhorContato, Q.FieldByName('SOLIMelhorContato').AsString);
    ckSuspenso.Checked    := Q.FieldByName('SOLISuspenso').AsInteger in [1, 99];
    ckCancelado.Checked   := Q.FieldByName('SOLICancelamento').AsInteger = 1;
    ckConcluido.Checked   := Q.FieldByName('SOLIStatus').AsInteger = 100;
    mExigencia.Text       := Q.FieldByName('SOLIExigencia').AsString;
    mObs.Text             := Q.FieldByName('SOLIObs').AsString;

    lbImovelPrincipal.Caption := '1 ' + #$00B7 + ' Imóvel principal';
    lbImovelDesc.Caption := Format('Mat. %s %s %s, %s - %s - %s/%s', [
      Q.FieldByName('SOLIMatricula').AsString, #$00B7,
      Q.FieldByName('SOLIEndereco').AsString, Q.FieldByName('SOLINumero').AsString,
      Q.FieldByName('SOLIBairro').AsString, Q.FieldByName('SOLICidade').AsString,
      Q.FieldByName('SOLIUF').AsString]);
  finally
    Q.Free;
  end;
end;

{ ---------------------------------------------------------------------------
  Cabecalho
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.LimparLinha(ALinha: TPanel);
begin
  while ALinha.ControlCount > 0 do
    ALinha.Controls[0].Free;
end;

{ Um pedaco de texto da linha do cabecalho, com cor propria. Os pedacos se
  enfileiram da esquerda para a direita (Align = alLeft na ordem). }
function TfCadastroGeral.AddSeg(ALinha: TPanel; const ATexto: string;
  ACor: TColor; ANegrito: Boolean): TLabel;
begin
  Result := TLabel.Create(ALinha);
  Result.Parent := ALinha;
  Result.Left := 100000;
  Result.Align := alLeft;
  Result.Layout := tlCenter;
  Result.Caption := ATexto;
  if ANegrito then
    Result.Font.Style := [fsBold];
  CorDaFonte(Result, ACor);
end;

procedure TfCadastroGeral.CarregarCabecalho;
var
  Q, QD: TFDQuery;
  Sit, Prio: string;
  C: TCoresTema;
  CorBox: TColor;
  DSit, DCad: TDateTime;
  Dias: Integer;
begin
  C := CoresTema;
  Q := dmDados.Abrir(
    'select v.*, s.SOLIDataSituacao, s.SOLIMelhorContato, ca.CartorioNome, ' +
    '  o.OPENome as OpeSituacao ' +
    'from vwConsultaGeral v join SOLI s on s.SOLICod = v.SOLICod ' +
    'left join CARTORIO ca on ca.CartorioCod = s.CartorioCod ' +
    'left join OPE o on o.OPECod = s.SOLIOPESituacao ' +
    'where v.SOLICod = ?', [FSOLICod]);
  try
    Sit := TSGIGrid.SituacaoDoProcesso(
      Q.FieldByName('SOLIWEB').AsInteger,
      Q.FieldByName('SOLISuspenso').AsInteger,
      Q.FieldByName('SOLIStatus').AsInteger,
      Q.FieldByName('SOLICancelamento').AsInteger,
      Q.FieldByName('SOLISuspensaoTemporaria').AsInteger,
      Q.FieldByName('SOLIDeleted').AsInteger,
      CampoInt(Q.FieldByName('QtdDias')));

    { Caixa da situacao: a mesma cor do chip da consulta (cancelado no
      vermelho vivo, como o SGI destaca). }
    if Sit = 'Cancelado' then
      CorBox := clRed
    else
      CorBox := TSGIGrid.CorDoChipSituacao(Sit);
    CorDoFundo(pnStatus, CorBox);
    CorDaFonte(lbStatus1, clWhite);
    CorDaFonte(lbStatus2, clWhite);
    CorDaFonte(lbStatus3, clWhite);

    DSit := CampoData(Q.FieldByName('SOLIDataSituacao'));
    if (Sit = 'Cancelado') or (Sit = 'Suspenso') or (Sit = 'Concluído') then
    begin
      if Sit = 'Cancelado' then lbStatus1.Caption := 'CANCELAMENTO EM'
      else if Sit = 'Suspenso' then lbStatus1.Caption := 'SUSPENSO EM'
      else lbStatus1.Caption := 'CONCLUÍDO EM';
      if DSit > 0 then
        lbStatus2.Caption := FormatDateTime(FMT_DATAHORA, DSit)
      else
        lbStatus2.Caption := '';
      lbStatus3.Caption := Q.FieldByName('OpeSituacao').AsString;
    end
    else
    begin
      lbStatus1.Caption := AnsiUpperCase(Sit);
      lbStatus2.Caption := 'PRAZO ' + FormatDateTime('dd/mm/yyyy', CampoData(Q.FieldByName('SOLIPrazo')));
      lbStatus3.Caption := Q.FieldByName('Responsavel').AsString;
    end;

    { Linha 1: MENSALISTA ( SUB PRODUTO ) - ( Prioridade: X ) }
    LimparLinha(pnLinha1);
    AddSeg(pnLinha1, Q.FieldByName('Mensalista').AsString + ' ', C.Texto, True);
    AddSeg(pnLinha1, '( ' + AnsiUpperCase(Q.FieldByName('SubProduto').AsString) + ' )', C.Verde);
    AddSeg(pnLinha1, ' - ', C.Texto);
    Prio := Q.FieldByName('Prioridade').AsString;
    AddSeg(pnLinha1, '( Prioridade: ' + Prio + ' )', C.Destaque, True);

    { Linha 2: devedor, conjuge, data de cadastro }
    LimparLinha(pnLinha2);
    AddSeg(pnLinha2, 'Devedor / Mutuário:  ', C.Texto);
    AddSeg(pnLinha2, Q.FieldByName('Devedor').AsString +
      Format(' ( %d )', [FSOLICod]), C.Texto, True);
    AddSeg(pnLinha2, '   CPF: ', C.Texto);
    AddSeg(pnLinha2, Q.FieldByName('CPF').AsString, C.Texto, True);
    QD := dmDados.Abrir('select SOLIMNome, SOLIMCPF, SOLIMDocumento from SOLIM ' +
      'where SOLICod = ? and SOLIMQualificacao = ''Conjuge'' limit 1', [FSOLICod]);
    try
      if not QD.IsEmpty then
        AddSeg(pnLinha2, Format('   ( Conjuge: %s CPF: %s Doc. Identif.: %s )', [
          QD.Fields[0].AsString, QD.Fields[1].AsString, QD.Fields[2].AsString]), C.Texto);
    finally
      QD.Free;
    end;
    DCad := CampoData(Q.FieldByName('SOLIDataCadastro'));
    Dias := Trunc(Date - DCad);
    AddSeg(pnLinha2, '   Data cadastro: ', C.Texto);
    AddSeg(pnLinha2, FormatDateTime('dd/mm/yyyy hh:nn', DCad), C.Texto, True);
    AddSeg(pnLinha2, Format(' ( %d dia(s) )', [Dias]), C.Texto, True);

    { Linha 3: cartorio e melhor contato }
    LimparLinha(pnLinha3);
    AddSeg(pnLinha3, 'Cartório: ', C.Texto);
    AddSeg(pnLinha3, Q.FieldByName('CartorioNome').AsString, C.Texto, True);
    AddSeg(pnLinha3, '   ( Melhor contato: ', C.Verde, True);
    AddSeg(pnLinha3, Q.FieldByName('SOLIMelhorContato').AsString, C.Destaque, True);
    AddSeg(pnLinha3, ' )', C.Verde, True);
  finally
    Q.Free;
  end;
end;

{ ---------------------------------------------------------------------------
  Devedores: grid da aba Dados + cartoes e ficha da aba Devedor
  --------------------------------------------------------------------------- }

{ Largura do texto do rotulo na fonte dele (pixel fisico). }
function LarguraTexto(ALabel: TLabel): Integer;
var
  B: TBitmap;
begin
  B := TBitmap.Create;
  try
    B.Canvas.Font.Assign(ALabel.Font);
    Result := B.Canvas.TextWidth(ALabel.Caption);
  finally
    B.Free;
  end;
end;

procedure TfCadastroGeral.CarregarDevedores;
var
  Q: TFDQuery;
  R, N: Integer;
  Card: TPanel;
  L: TLabel;
  C: TCoresTema;
  Primeiro: Integer;

  procedure Ligar(AControl: TControl; ACod: Integer);
  begin
    AControl.Tag := ACod;
    AControl.Cursor := crHandPoint;
    if AControl is TLabel then TLabel(AControl).OnClick := CardClick
    else if AControl is TPanel then TPanel(AControl).OnClick := CardClick;
  end;

begin
  C := CoresTema;
  TSGIGrid.Apply(GridDevedores, gpDefault, 0, [
    TSGIGrid.Col('Nome',          240),
    TSGIGrid.Col('CPF/CNPJ',      110, caLeft, True),
    TSGIGrid.Col('Telefone',      110),
    TSGIGrid.Col('e-mail',        220),
    TSGIGrid.Col('Documento',     120),
    TSGIGrid.Col('Estado civil',   90),
    TSGIGrid.Col('Classificação',  90),
    TSGIGrid.Col('Sexo',           40, caCenter),
    TSGIGrid.Col('Endereço',      420),
    TSGIGrid.Col('ID',             50, caLeft, True, False)   // escondido
  ]);
  TSGIGrid.SetColumnAligns(GridDevedores, [7], caCenter);
  TSGIGrid.IgualarFonteSelecao(GridDevedores);
  PintarMolduraGrid(GridDevedores);

  while pnCards.ControlCount > 0 do
    pnCards.Controls[0].Free;

  Q := dmDados.Abrir('select * from SOLIM where SOLICod = ? order by ' +
    'case SOLIMQualificacao when ''Mutuario'' then 0 when ''Conjuge'' then 1 else 2 end, SOLIMCod',
    [FSOLICod]);
  try
    Primeiro := 0;
    GridDevedores.BeginUpdate;
    try
      GridDevedores.RowCount := Q.RecordCount + 1;
      R := 0;
      while not Q.Eof do
      begin
        Inc(R);
        if Primeiro = 0 then
          Primeiro := Q.FieldByName('SOLIMCod').AsInteger;
        GridDevedores.Cells[0, R] := Q.FieldByName('SOLIMNome').AsString;
        GridDevedores.Cells[1, R] := StringReplace(StringReplace(
          Q.FieldByName('SOLIMCPF').AsString, '.', '', [rfReplaceAll]), '-', '', [rfReplaceAll]);
        GridDevedores.Cells[2, R] := Q.FieldByName('SOLIMTelefone').AsString;
        GridDevedores.Cells[3, R] := AnsiUpperCase(Q.FieldByName('SOLIMEmail').AsString);
        GridDevedores.Cells[4, R] := Q.FieldByName('SOLIMDocumento').AsString;
        GridDevedores.Cells[5, R] := Q.FieldByName('SOLIMEstCivil').AsString;
        GridDevedores.Cells[6, R] := Q.FieldByName('SOLIMQualificacao').AsString;
        GridDevedores.Cells[7, R] := Q.FieldByName('SOLIMSexo').AsString;
        GridDevedores.Cells[8, R] := Q.FieldByName('SOLIMEndereco').AsString;
        GridDevedores.Cells[DEV_ID, R] := Q.FieldByName('SOLIMCod').AsInteger;

        { Cartao do participante (aba Devedor / Mutuario). }
        Card := TPanel.Create(pnCards);
        Card.Parent := pnCards;
        Card.AlignWithMargins := True;
        Card.Margins.SetBounds(8, 6, 0, 6);
        Card.Left := 100000;
        Card.Align := alLeft;
        Card.Width := 270;
        Card.BevelOuter := bvNone;
        Card.Padding.SetBounds(10, 4, 6, 4);
        if TSGIGrid.DarkMode then CorDoFundo(Card, $00473C35) else CorDoFundo(Card, $00F3EEEA);
        Ligar(Card, Q.FieldByName('SOLIMCod').AsInteger);

        N := R;
        L := TLabel.Create(Card);
        L.Parent := Card;
        L.Align := alTop;
        L.Caption := Format('%d %s %s', [N, #$00B7, Q.FieldByName('SOLIMNome').AsString]);
        if Q.FieldByName('SOLIMQualificacao').AsString = 'Mutuario' then
          L.Caption := L.Caption + '   [Titular]';
        L.Font.Style := [fsBold];
        CorDaFonte(L, C.Texto);
        Ligar(L, Q.FieldByName('SOLIMCod').AsInteger);

        L := TLabel.Create(Card);
        L.Parent := Card;
        L.Top := 1000;
        L.Align := alTop;
        L.Caption := Q.FieldByName('SOLIMCPF').AsString;
        if Q.FieldByName('SOLIMConjuge').AsString <> '' then
        begin
          if Q.FieldByName('SOLIMSexo').AsString = 'M' then
            L.Caption := L.Caption + '   ' + #$2665 + ' Esposo de ' + Q.FieldByName('SOLIMConjuge').AsString
          else
            L.Caption := L.Caption + '   ' + #$2665 + ' Esposa de ' + Q.FieldByName('SOLIMConjuge').AsString;
          CorDaFonte(L, $00B469FF);          // rosa
        end
        else
          CorDaFonte(L, C.TextoSuave);
        Ligar(L, Q.FieldByName('SOLIMCod').AsInteger);

        { Largura do cartao pelo texto mais comprido (nome + [Titular] ou
          CPF + conjuge), com um minimo - fixo em 270 cortava o "[Titular]". }
        Card.Width := Max(MulDiv(270, Card.CurrentPPI, 96),
          Max(LarguraTexto(TLabel(Card.Controls[0])), LarguraTexto(L)) +
          Card.Padding.Left + Card.Padding.Right + 8);

        Q.Next;
      end;
    finally
      GridDevedores.EndUpdate;
    end;
    GridDevedores.AutoSizeColumns(gamAllCells, 12);
  finally
    Q.Free;
  end;

  if (FDevSel = 0) or not GridDevedores.IsRowValid(1) then
    FDevSel := Primeiro;
  MostrarDevedor(FDevSel);
end;

procedure TfCadastroGeral.CardClick(Sender: TObject);
begin
  MostrarDevedor(TControl(Sender).Tag);
end;

procedure TfCadastroGeral.GridDevedoresCellClick(Sender: TObject; AColumn, ARow: Integer);
begin
  if ARow >= 1 then
    MostrarDevedor(StrToIntDef(GridDevedores.Strings[DEV_ID, ARow], 0));
end;

{ Ficha do participante + grid de enderecos (o endereco e' quebrado em partes
  so' para o exemplo ter uma grid pequena com varias colunas). }
procedure TfCadastroGeral.MostrarDevedor(ASOLIMCod: Integer);
var
  Q: TFDQuery;
  End0, Rua, Num, Bairro, CidUF: string;
  P: TArray<string>;
  I: Integer;
begin
  FDevSel := ASOLIMCod;
  { Destaca o cartao escolhido. }
  for I := 0 to pnCards.ControlCount - 1 do
    if pnCards.Controls[I] is TPanel then
      if pnCards.Controls[I].Tag = ASOLIMCod then
        CorDoFundo(TPanel(pnCards.Controls[I]), $00805A1E)
      else if TSGIGrid.DarkMode then
        CorDoFundo(TPanel(pnCards.Controls[I]), $00473C35)
      else
        CorDoFundo(TPanel(pnCards.Controls[I]), $00F3EEEA);

  TSGIGrid.Apply(GridEnderecos, gpDefault, 0, [
    TSGIGrid.Col('Endereço',    360), TSGIGrid.Col('Nº', 60),
    TSGIGrid.Col('Complemento', 140), TSGIGrid.Col('Bairro', 160),
    TSGIGrid.Col('Cidade',      180), TSGIGrid.Col('UF', 40, caCenter),
    TSGIGrid.Col('CEP',          90)]);
  PintarMolduraGrid(GridEnderecos);

  Q := dmDados.Abrir('select * from SOLIM where SOLIMCod = ?', [ASOLIMCod]);
  try
    if Q.IsEmpty then
      Exit;
    SelecionarTexto(cbPessoa, Q.FieldByName('SOLIMPessoa').AsString);
    edDevCPF.Text      := Q.FieldByName('SOLIMCPF').AsString;
    edDevNome.Text     := Q.FieldByName('SOLIMNome').AsString;
    SelecionarTexto(cbSexo, Q.FieldByName('SOLIMSexo').AsString);
    edRG.Text          := Q.FieldByName('SOLIMDocumento').AsString;
    edProfissao.Text   := Q.FieldByName('SOLIMProfissao').AsString;
    edDevEmail.Text    := Q.FieldByName('SOLIMEmail').AsString;
    SelecionarTexto(cbNacionalidade, Q.FieldByName('SOLIMNacionalidade').AsString);
    SelecionarTexto(cbTipo, Q.FieldByName('SOLIMQualificacao').AsString);
    SelecionarTexto(cbEstCivil, Q.FieldByName('SOLIMEstCivil').AsString);
    SelecionarTexto(cbRegime, Q.FieldByName('SOLIMRegime').AsString);
    edConjuge.Text     := Q.FieldByName('SOLIMConjuge').AsString;
    edDevTelefone.Text := Q.FieldByName('SOLIMTelefone').AsString;

    { 'RUA, 123 - BAIRRO - CIDADE/UF' }
    End0 := Q.FieldByName('SOLIMEndereco').AsString;
    P := End0.Split([' - ']);
    Rua := ''; Num := ''; Bairro := ''; CidUF := '';
    if Length(P) > 0 then
    begin
      I := P[0].LastIndexOf(',');
      if I > 0 then
      begin
        Rua := Trim(P[0].Substring(0, I));
        Num := Trim(P[0].Substring(I + 1));
      end
      else
        Rua := P[0];
    end;
    if Length(P) > 1 then Bairro := P[1];
    if Length(P) > 2 then CidUF := P[2];

    GridEnderecos.RowCount := 2;
    GridEnderecos.Cells[0, 1] := Rua;
    GridEnderecos.Cells[1, 1] := Num;
    GridEnderecos.Cells[2, 1] := '';
    GridEnderecos.Cells[3, 1] := Bairro;
    if Pos('/', CidUF) > 0 then
    begin
      GridEnderecos.Cells[4, 1] := Copy(CidUF, 1, Pos('/', CidUF) - 1);
      GridEnderecos.Cells[5, 1] := Copy(CidUF, Pos('/', CidUF) + 1, 2);
    end
    else
      GridEnderecos.Cells[4, 1] := CidUF;
    GridEnderecos.Cells[6, 1] := '';
  finally
    Q.Free;
  end;
end;

procedure TfCadastroGeral.btnLimparDevClick(Sender: TObject);
begin
  MostrarDevedor(FDevSel);        // desfaz o que foi digitado na ficha
end;

procedure TfCadastroGeral.btnGravarDevClick(Sender: TObject);
begin
  if FDevSel = 0 then
    Exit;
  if Application.MessageBox('Gravar as alterações deste participante?', 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;
  dmDados.Executar(
    'update SOLIM set SOLIMPessoa = ?, SOLIMCPF = ?, SOLIMNome = ?, SOLIMSexo = ?, ' +
    '  SOLIMDocumento = ?, SOLIMProfissao = ?, SOLIMEmail = ?, SOLIMNacionalidade = ?, ' +
    '  SOLIMQualificacao = ?, SOLIMEstCivil = ?, SOLIMRegime = ?, SOLIMConjuge = ?, ' +
    '  SOLIMTelefone = ? where SOLIMCod = ?',
    [cbPessoa.Text, edDevCPF.Text, AnsiUpperCase(edDevNome.Text), cbSexo.Text,
     edRG.Text, edProfissao.Text, edDevEmail.Text, cbNacionalidade.Text,
     cbTipo.Text, cbEstCivil.Text, cbRegime.Text, AnsiUpperCase(edConjuge.Text),
     edDevTelefone.Text, FDevSel]);
  FCarregando := True;
  try
    CarregarCabecalho;
    CarregarDevedores;
  finally
    FCarregando := False;
  end;
  fPrincipal.AtualizarConsulta;
end;

{ ---------------------------------------------------------------------------
  Historico: andamentos
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.CarregarAndamentos;
var
  Q: TFDQuery;
  R, C, Cod: Integer;
  DLanc, DProx, DIni, DFim: TDateTime;
  Doc: Boolean;
  Txt, Fase: string;
  T: TTextoAndamento;
  Cores: TCoresTema;
begin
  Cores := CoresTema;
  TSGIGrid.Apply(GridAndamentos, gpDefault, 0, [
    TSGIGrid.Col('Lançamento',              150, caLeft, True),
    TSGIGrid.Col('próx contato',            150, caLeft, True),
    TSGIGrid.Col('Dia(s)',                   55, caRight, True),
    TSGIGrid.Col('Lancando por',            130),
    TSGIGrid.Col('Andamento / Status',      380),
    TSGIGrid.Col('Responsável',             110),
    TSGIGrid.Col('Grupo',                   115),
    TSGIGrid.Col('Atribuido para',          170),
    TSGIGrid.Col('Dt Inicio prazo ( BI )',  150, caLeft, True),
    TSGIGrid.Col('Dt Conclusao prazo ( BI )', 150, caLeft, True),
    TSGIGrid.Col('Qtd dia(s) ( BI )',        95, caRight, True),
    TSGIGrid.Col('Qtd hora(s) ( BI )',       95, caRight, True),
    TSGIGrid.Col('Custa vinculada',         220),
    TSGIGrid.Col('ID',                       50, caLeft, True, False)   // escondido
  ], [goColumnSizing]);
  TSGIGrid.SetColumnAligns(GridAndamentos, [AND_DIAS, AND_BI_DIAS, AND_BI_HORAS], caRight);
  for C in [AND_LANC, AND_PROX, AND_BI_INI, AND_BI_FIM] do
    FormatarColuna(GridAndamentos, C, gdftDateTime, FMT_DATAHORA);
  TSGIGrid.IgualarFonteSelecao(GridAndamentos);
  PintarMolduraGrid(GridAndamentos);

  FTextos.Clear;
  Q := dmDados.Abrir(
    'select a.*, o.OPELogin, oa.OPENome as Atribuido from SOLIA a ' +
    'left join OPE o on o.OPECod = a.OPECod ' +
    'left join OPE oa on oa.OPECod = a.SOLIAOPEAtribuido ' +
    'where a.SOLICod = ? order by a.SOLIAData desc, a.SOLIACod desc', [FSOLICod]);
  try
    GridAndamentos.BeginUpdate;
    try
      GridAndamentos.RowCount := Q.RecordCount + 1;
      R := 0;
      while not Q.Eof do
      begin
        Inc(R);
        Cod   := Q.FieldByName('SOLIACod').AsInteger;
        Doc   := Q.FieldByName('SOLIADocumento').AsInteger = 1;
        DLanc := CampoData(Q.FieldByName('SOLIAData'));
        DProx := CampoData(Q.FieldByName('SOLIAProxContato'));
        DIni  := CampoData(Q.FieldByName('SOLIADataVencimentoAndamento'));
        DFim  := CampoData(Q.FieldByName('SOLIADataConclusaoAndamento'));
        Fase  := Q.FieldByName('SOLIAFase').AsString;

        { Texto do andamento como no SGI: documento ganha o simbolo de
          arquivo e "**"; andamento comum mostra "Fase - Andamento". }
        if Doc then
          Txt := #$2713 + '   ' + TSGIGrid.Glifo(GLIFO_DOC) + '  ' +
            Q.FieldByName('SOLIADesc').AsString + ' **'
        else
        begin
          Txt := Q.FieldByName('SOLIADesc').AsString;
          if ckFaseStatus.Checked and (Fase <> '') then
            Txt := Fase + ' - ' + Txt;
          if (DIni > 0) and (DFim = 0) then
            Txt := #$25CB + ' ' + Txt          // pendente
          else
            Txt := #$2713 + ' ' + Txt;
        end;

        GridAndamentos.Floats[AND_LANC, R] := DLanc;
        if DProx > 0 then GridAndamentos.Floats[AND_PROX, R] := DProx;
        if (DLanc > 0) and (DProx > 0) then
          GridAndamentos.Cells[AND_DIAS, R] := Trunc(DProx) - Trunc(DLanc);
        GridAndamentos.Cells[AND_POR, R]   := Q.FieldByName('OPELogin').AsString;
        GridAndamentos.Cells[AND_DESC, R]  := Txt;
        GridAndamentos.Cells[AND_RESP, R]  := Q.FieldByName('SOLIAResponsavel').AsString;
        GridAndamentos.Cells[AND_GRUPO, R] := Q.FieldByName('SOLIAGrupo').AsString;
        GridAndamentos.Cells[AND_ATRIB, R] := Q.FieldByName('Atribuido').AsString;
        if DIni > 0 then GridAndamentos.Floats[AND_BI_INI, R] := DLanc;
        if DFim > 0 then
        begin
          GridAndamentos.Floats[AND_BI_FIM, R] := DFim;
          GridAndamentos.Cells[AND_BI_DIAS, R] := Max(0, Trunc(DFim) - Trunc(DLanc));
          GridAndamentos.Cells[AND_BI_HORAS, R] := Max(0, Round((DFim - DLanc) * 24));
        end;
        GridAndamentos.Cells[AND_CUSTA, R] := Q.FieldByName('SOLIACustaVinculada').AsString;
        GridAndamentos.Cells[AND_ID, R]    := Cod;

        { Documento: linha inteira verde e em negrito. }
        if Doc then
          for C := 0 to GridAndamentos.ColumnCount - 1 do
          begin
            GridAndamentos.FontColors[C, R] := Cores.Verde;
            GridAndamentos.FontStyles[C, R] := [fsBold];
          end;

        T.Complemento := Q.FieldByName('SOLIAComplemento').AsString;
        T.ObsInterna := Q.FieldByName('SOLIAObsInterna').AsString;
        FTextos.AddOrSetValue(Cod, T);
        Q.Next;
      end;
    finally
      GridAndamentos.EndUpdate;
    end;
    GridAndamentos.AutoSizeColumns(gamAllCells, 12);

    { Opcoes da barra: BI esconde/mostra as colunas de prazo; obs interna
      esconde/mostra os dois quadros de texto embaixo. }
    for C in [AND_BI_INI, AND_BI_FIM, AND_BI_DIAS, AND_BI_HORAS] do
      GridAndamentos.Columns[C].Visible := ckBI.Checked;
    pnHistMemos.Visible := ckObsInterna.Checked;
    pcAbas.Pages[1].Text := Aba(ICO_HISTORICO, Format('Histórico ( F3 )  [%d]', [R]), COR_LARANJA);
    if R > 0 then
      GridAndamentosCellClick(GridAndamentos, 0, 1);
  finally
    Q.Free;
  end;
end;

procedure TfCadastroGeral.GridAndamentosCellClick(Sender: TObject; AColumn, ARow: Integer);
var
  T: TTextoAndamento;
begin
  if (ARow >= 1) and FTextos.TryGetValue(
       StrToIntDef(GridAndamentos.Strings[AND_ID, ARow], 0), T) then
  begin
    mComplemento.Text := T.Complemento;
    mObsInterna.Text := T.ObsInterna;
  end;
end;

procedure TfCadastroGeral.HistOpcaoClick(Sender: TObject);
begin
  if not FCarregando then
    CarregarAndamentos;
end;

procedure TfCadastroGeral.sbHistAtualizarClick(Sender: TObject);
begin
  CarregarAndamentos;
  CarregarCustas;
end;

{ ---------------------------------------------------------------------------
  Historico: custas
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.CarregarCustas;
var
  Q: TFDQuery;
  R: Integer;
  DVenc, DPag: TDateTime;
  Sit: string;
  Valor, TotAberto, TotPago: Double;
begin
  TSGIGrid.Apply(GridCustas, gpDefault, 0, [
    TSGIGrid.Col('ID',          60, caLeft, True),
    TSGIGrid.Col('Custa',      240),
    TSGIGrid.Col('Valor',      110, caRight, True),
    TSGIGrid.Col('Vencimento',  95, caCenter),
    TSGIGrid.Col('Pagamento',   95, caCenter),
    TSGIGrid.Col('Situação',   130, caCenter)         // CUS_SITUACAO
  ], [goColumnSizing]);
  TSGIGrid.SetColumnAligns(GridCustas, [3, 4, 5], caCenter);
  TSGIGrid.SetColumnAligns(GridCustas, [2], caRight);
  FormatarColuna(GridCustas, 2, gdftFloat, '#,##0.00');
  FormatarColuna(GridCustas, 3, gdftDate, 'dd/mm/yyyy');
  FormatarColuna(GridCustas, 4, gdftDate, 'dd/mm/yyyy');
  TSGIGrid.IgualarFonteSelecao(GridCustas);
  PintarMolduraGrid(GridCustas);

  TotAberto := 0;
  TotPago := 0;
  Q := dmDados.Abrir(
    'select r.*, c.CUSCDes from RCOC r join CUSC c on c.CUSCCod = r.CUSCCod ' +
    'where r.SOLICod = ? order by r.RCOCVencimento', [FSOLICod]);
  try
    GridCustas.BeginUpdate;
    try
      GridCustas.RowCount := Q.RecordCount + 1;
      R := 0;
      while not Q.Eof do
      begin
        Inc(R);
        Valor := CampoFloat(Q.FieldByName('RCOCValor'));
        DVenc := CampoData(Q.FieldByName('RCOCVencimento'));
        DPag  := CampoData(Q.FieldByName('RCOCDataPagamento'));
        { Textos que o CorDoChipSituacao ja conhece - mesma etiqueta do
          Monitor de Faturas do SGI. }
        if Q.FieldByName('RCOCPago').AsInteger = 1 then
        begin
          Sit := 'Paga';
          TotPago := TotPago + Valor;
        end
        else
        begin
          if (DVenc > 0) and (DVenc < Date) then
            Sit := 'Vencido'
          else
            Sit := 'Em Aberto';
          TotAberto := TotAberto + Valor;
        end;

        GridCustas.Cells[0, R] := Q.FieldByName('RCOCCod').AsInteger;
        GridCustas.Cells[1, R] := Q.FieldByName('CUSCDes').AsString;
        GridCustas.Floats[2, R] := Valor;
        if DVenc > 0 then GridCustas.Floats[3, R] := DVenc;
        if DPag > 0 then GridCustas.Floats[4, R] := DPag;
        GridCustas.Cells[CUS_SITUACAO, R] := Sit;
        Q.Next;
      end;
    finally
      GridCustas.EndUpdate;
    end;
    GridCustas.AutoSizeColumns(gamAllCells, 12);
    GridCustas.Columns[CUS_SITUACAO].Width :=
      Max(GridCustas.Columns[CUS_SITUACAO].Width, MulDiv(135, GridCustas.CurrentPPI, 96));
    pcHist.Pages[1].Text := Aba(ICO_PAGAMENTO, Format('Custas [%d]', [R]), COR_VERDE);
    lbTotalCustas.Caption := Format('Em aberto: R$ %s      Pago: R$ %s',
      [FormatFloat('#,##0.00', TotAberto), FormatFloat('#,##0.00', TotPago)]);
  finally
    Q.Free;
  end;
end;

procedure TfCadastroGeral.GridCustasBeforeDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
begin
  if (ACell.Row > 0) and (ACell.Column = CUS_SITUACAO) and
     (GridCustas.Strings[ACell.Column, ACell.Row] <> '') then
    ACell.DrawElements := ACell.DrawElements - [gcdText];
end;

{ Custas: o mesmo chip de situacao da consulta. }
procedure TfCadastroGeral.GridCustasAfterDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
begin
  if (ACell.Row > 0) and (ACell.Column = CUS_SITUACAO) then
    TSGIGrid.DesenharChipSituacao(AGraphics, ACell.Rect,
      GridCustas.Strings[ACell.Column, ACell.Row]);
end;

{ ---------------------------------------------------------------------------
  Edicao do processo
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.CampoAlterado(Sender: TObject);
begin
  if not FCarregando then
    SetAlterado(True);
end;

procedure TfCadastroGeral.SetAlterado(AValor: Boolean);
begin
  FAlterado := AValor;
  btnAlterar.Enabled := AValor;
  if AValor then
    lbAviso.Caption := 'Há alterações não gravadas.'
  else
    lbAviso.Caption := '';
end;

function SemMilhar(const S: string): Double;
begin
  Result := StrToFloatDef(StringReplace(S, FormatSettings.ThousandSeparator, '',
    [rfReplaceAll]), 0);
end;

procedure TfCadastroGeral.btnAlterarClick(Sender: TObject);
var
  Susp, Status: Integer;
begin
  if not CamposObrigatoriosOk then
    Exit;
  if Application.MessageBox('Gravar as alterações deste processo?', 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;

  if ckSuspenso.Checked then Susp := 1 else Susp := 0;
  if ckConcluido.Checked then Status := 100 else Status := 0;

  { Processo e campos adicionais numa transacao so'. }
  dmDados.Conexao.StartTransaction;
  try
  dmDados.Executar(
    'update SOLI set SOLICredor = ?, SOLICredorCNPJ = ?, SOLICredorEndereco = ?, ' +
    '  SOLIRegistro = ?, SOLIMatricula = ?, SOLISubtipoBem = ?, SOLIClassifImovel = ?, ' +
    '  SOLICondominio = ?, SOLIEndereco = ?, SOLIComplemento = ?, SOLINumero = ?, ' +
    '  SOLIBairro = ?, SOLICidade = ?, SOLIUF = ?, SOLICEP = ?, SOLIValorAvaliacao = ?, ' +
    '  SOLIQtdParcelas = ?, SOLIPrimeiroVencimento = ?, SOLIValorDeclarado = ?, ' +
    '  SOLIDataContrato = ?, SOLIContrato = ?, SOLINumCliente = ?, CLICod = ?, ' +
    '  IPROCod = ?, FaseCod = ?, OPECod = ?, SOLIPrioridade = ?, SOLITipoContrato = ?, ' +
    '  SOLIValorAtraso = ?, SOLIDiasAtraso = ?, SOLIPrazo = ?, SOLIProtocolo = ?, ' +
    '  SOLIMelhorContato = ?, SOLISuspenso = ?, SOLICancelamento = ?, SOLIStatus = ?, ' +
    '  SOLIExigencia = ?, SOLIObs = ? ' +
    'where SOLICod = ?',
    [edCredor.Text, edCredorCNPJ.Text, edCredorEndereco.Text,
     edRegistro.Text, edMatricula.Text, cbSubtipo.Text, cbClassif.Text,
     Ord(ckCondominio.Checked), edEndereco.Text, edComplemento.Text, edNumero.Text,
     edBairro.Text, edCidade.Text, cbUF.Text, edCEP.Text, SemMilhar(edValorAvaliacao.Text),
     StrToIntDef(edQtdParcelas.Text, 0), FormatDateTime('yyyy-mm-dd', dtPrimeiroVenc.Date),
     SemMilhar(edValorDeclarado.Text),
     FormatDateTime('yyyy-mm-dd', dtDataContrato.Date), edContrato.Text, edNumCliente.Text,
     CodigoDoCombo(cbMensalista),
     CodigoDoCombo(cbProduto), CodigoDoCombo(cbFase), CodigoDoCombo(cbResponsavel),
     cbPrioridade.Text, cbTipoContrato.Text,
     SemMilhar(edValorAtraso.Text), StrToIntDef(edDiasAtraso.Text, 0),
     FormatDateTime('yyyy-mm-dd', dtPrazo.Date), edProtocolo.Text,
     cbMelhorContato.Text, Susp, Ord(ckCancelado.Checked), Status,
     mExigencia.Text, mObs.Text,
     FSOLICod]);
    GravarCamposAdicionais;
    dmDados.Conexao.Commit;
  except
    dmDados.Conexao.Rollback;
    raise;
  end;

  { So' depois do COMMIT. }
  Carregar(FSOLICod);
  fPrincipal.AtualizarConsulta;
end;

{ ---------------------------------------------------------------------------
  Aba Campos adicionais - no SGI: uSGICamposProcesso (os campos vistos pelo
  processo). Aparecem os campos ATIVOS e, mesmo inativos, os que ja' tem
  valor neste processo - senao o dado gravado sumiria da tela.
  O valor mora em SGISOLIValAndaDado: lista na opcao, data em ValorData,
  texto em ValorTexto. Um valor por processo (escopo 1).
  --------------------------------------------------------------------------- }

procedure TfCadastroGeral.RecarregarCamposAdicionais;
begin
  FCarregando := True;
  try
    MontarCamposAdicionais;
  finally
    FCarregando := False;
  end;
end;

procedure TfCadastroGeral.MontarCamposAdicionais;
const
  X_ROTULO = 16;
  LARGURA  = 420;
var
  Q, QO: TFDQuery;
  Campo: TCampoTela;
  L: TLabel;
  Cb: TComboBox;
  Dt: TDateTimePicker;
  Ed: TEdit;
  Y, I, OpcaoAtual: Integer;
  D: TDateTime;

  { Posicao em pixel logico (96 dpi) -> pixel da tela. Controle criado em
    runtime nao passa pela escala do form: sem isto, no 4K a 150% a letra
    cresce e o espaco nao, e o rotulo fica coberto pelo campo. }
  function E(AValor: Integer): Integer;
  begin
    Result := MulDiv(AValor, sbCamposAdicionais.CurrentPPI, 96);
  end;

begin
  while sbCamposAdicionais.ControlCount > 0 do
    sbCamposAdicionais.Controls[0].Free;
  FCampos.Clear;

  Q := dmDados.Abrir(
    'select c.*, d.ValorData, d.ValorTexto, ifnull(d.SGIValAndaCamposOpcaoCod, 0) as OpcaoCod, ' +
    '  (d.SOLICod is not null) as TemValor ' +
    'from SGIValAndaCampos c ' +
    'left join SGISOLIValAndaDado d on d.SGIValAndaCamposCod = c.SGIValAndaCamposCod and d.SOLICod = ? ' +
    'where c.SGIValAndaCamposAtivo = 1 or d.SOLICod is not null ' +
    'order by c.SGIValAndaCamposLabel', [FSOLICod]);
  try
    Y := 12;
    while not Q.Eof do
    begin
      Campo.Cod := Q.FieldByName('SGIValAndaCamposCod').AsInteger;
      Campo.Tipo := Q.FieldByName('SGIValAndaCamposTipo').AsInteger;
      Campo.Rotulo := Q.FieldByName('SGIValAndaCamposLabel').AsString;
      Campo.Obrigatorio := Q.FieldByName('SGIValAndaCamposObrigatorio').AsInteger = 1;

      L := TLabel.Create(Self);
      L.Parent := sbCamposAdicionais;
      L.SetBounds(E(X_ROTULO), E(Y), E(LARGURA), E(17));
      L.Caption := Campo.Rotulo + IfThen(Campo.Obrigatorio, ' *', '') +
        IfThen(Q.FieldByName('SGIValAndaCamposAtivo').AsInteger <> 1, '  (campo inativo)', '');

      case Campo.Tipo of
        2:  // lista
          begin
            Cb := TComboBox.Create(Self);
            Cb.Parent := sbCamposAdicionais;
            Cb.Style := csDropDownList;
            Cb.SetBounds(E(X_ROTULO), E(Y + 20), E(LARGURA), E(25));
            Cb.Items.AddObject('', TObject(NativeInt(0)));
            OpcaoAtual := Q.FieldByName('OpcaoCod').AsInteger;
            { Opcoes ativas, mais a gravada (mesmo inativa). }
            QO := dmDados.Abrir('select SGIValAndaCamposOpcaoCod, SGIValAndaCamposOpcaoDesc ' +
              'from SGIValAndaCamposOpcao where SGIValAndaCamposCod = ? ' +
              'and (SGIValAndaCamposOpcaoAtivo = 1 or SGIValAndaCamposOpcaoCod = ?) ' +
              'order by SGIValAndaCamposOpcaoOrdem', [Campo.Cod, OpcaoAtual]);
            try
              while not QO.Eof do
              begin
                Cb.Items.AddObject(QO.Fields[1].AsString, TObject(NativeInt(QO.Fields[0].AsInteger)));
                QO.Next;
              end;
            finally
              QO.Free;
            end;
            Cb.ItemIndex := 0;
            for I := 0 to Cb.Items.Count - 1 do
              if NativeInt(Cb.Items.Objects[I]) = OpcaoAtual then
                Cb.ItemIndex := I;
            Cb.OnChange := CampoAlterado;
            Campo.Ctl := Cb;
          end;
        3:  // data
          begin
            Dt := TDateTimePicker.Create(Self);
            Dt.Parent := sbCamposAdicionais;
            Dt.SetBounds(E(X_ROTULO), E(Y + 20), E(170), E(25));
            Dt.ShowCheckbox := True;       // desmarcado = sem data
            D := CampoData(Q.FieldByName('ValorData'));
            Dt.Date := System.Math.IfThen(D > 0, D, Date);
            Dt.Checked := D > 0;
            Dt.OnChange := CampoAlterado;
            Campo.Ctl := Dt;
          end;
      else  // texto
        Ed := TEdit.Create(Self);
        Ed.Parent := sbCamposAdicionais;
        Ed.SetBounds(E(X_ROTULO), E(Y + 20), E(LARGURA), E(25));
        Ed.MaxLength := 500;
        Ed.Text := Q.FieldByName('ValorTexto').AsString;
        Ed.OnChange := CampoAlterado;
        Campo.Ctl := Ed;
      end;

      FCampos.Add(Campo);
      Inc(Y, 60);
      Q.Next;
    end;
  finally
    Q.Free;
  end;

  if FCampos.Count = 0 then
    lbCamposInfo.Caption := 'Nenhum campo adicional ativo. Cadastre em "Campos adicionais", na barra lateral.'
  else
    lbCamposInfo.Caption := 'Campos criados pelo usuário (SGIValAndaCampos). Gravam com o Alterar. ' +
      '* = obrigatório.';
  PintarTela(sbCamposAdicionais);
end;

function TfCadastroGeral.CamposObrigatoriosOk: Boolean;
var
  Campo: TCampoTela;
  Vazio: Boolean;
begin
  Result := True;
  for Campo in FCampos do
  begin
    if not Campo.Obrigatorio then
      Continue;
    case Campo.Tipo of
      2: Vazio := TComboBox(Campo.Ctl).ItemIndex <= 0;
      3: Vazio := not TDateTimePicker(Campo.Ctl).Checked;
    else
      Vazio := Trim(TEdit(Campo.Ctl).Text) = '';
    end;
    if Vazio then
    begin
      MostrarAba(pcAbas, pcAbas.Pages.Count - 1);   // aba Campos adicionais
      ShowMessage('Preencha o campo obrigatório "' + Campo.Rotulo + '".');
      Exit(False);
    end;
  end;
end;

{ Grava cada campo: vazio apaga a linha; preenchido faz INSERT ou UPDATE
  (um valor por processo - indice unico SOLICod + campo, como o
  UX_SGISOLIValAndaDado_PorProcesso do SGI). Roda dentro da transacao do
  btnAlterarClick. }
procedure TfCadastroGeral.GravarCamposAdicionais;
var
  Campo: TCampoTela;
  Opcao: Integer;
  VData, VTexto, VOpcao: Variant;
  Vazio: Boolean;
begin
  for Campo in FCampos do
  begin
    VData := Null;
    VTexto := Null;
    VOpcao := Null;
    case Campo.Tipo of
      2:
        begin
          Opcao := NativeInt(TComboBox(Campo.Ctl).Items.Objects[Max(TComboBox(Campo.Ctl).ItemIndex, 0)]);
          Vazio := Opcao <= 0;
          if not Vazio then VOpcao := Opcao;
        end;
      3:
        begin
          Vazio := not TDateTimePicker(Campo.Ctl).Checked;
          if not Vazio then VData := FormatDateTime('yyyy-mm-dd', TDateTimePicker(Campo.Ctl).Date);
        end;
    else
      Vazio := Trim(TEdit(Campo.Ctl).Text) = '';
      if not Vazio then VTexto := Trim(TEdit(Campo.Ctl).Text);
    end;

    if Vazio then
      dmDados.Executar('delete from SGISOLIValAndaDado where SOLICod = ? and SGIValAndaCamposCod = ?',
        [FSOLICod, Campo.Cod])
    else
      dmDados.Executar(
        'insert into SGISOLIValAndaDado (SOLICod, SGIValAndaCamposCod, ValorData, ValorTexto, ' +
        '  SGIValAndaCamposOpcaoCod, OPECod, DtGravacao) values (?, ?, ?, ?, ?, ?, datetime(''now'',''localtime'')) ' +
        'on conflict (SOLICod, SGIValAndaCamposCod) do update set ' +
        '  ValorData = excluded.ValorData, ValorTexto = excluded.ValorTexto, ' +
        '  SGIValAndaCamposOpcaoCod = excluded.SGIValAndaCamposOpcaoCod, ' +
        '  OPECod = excluded.OPECod, DtGravacao = excluded.DtGravacao',
        [FSOLICod, Campo.Cod, VData, VTexto, VOpcao, OPE_LOGADO]);
  end;
end;

end.
