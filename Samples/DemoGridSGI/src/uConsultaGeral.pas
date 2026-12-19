unit uConsultaGeral;

{ ----------------------------------------------------------------------------
  CONSULTA GERAL ("Pesquisar") - exemplo no padrao do uConsultaSGI do SGI.

  O que esta tela mostra sobre a TTMSFNCDataGrid:

  1. Montagem pelo configurador: TSGIGrid.Apply(grid, perfil, linhas,
     [TSGIGrid.Col(...)]) - fonte, altura calibrada pela resolucao, cores do
     tema, zebrado, selecao por linha, filtro no cabecalho em PT-BR e
     ordenacao. Nenhuma cor fica no .dfm.
  2. Colunas pelo MODELO DE GRID (Template Grid), como no SGI: catalogo em
     SGIGridColuna, modelos em SGIGridTemplate / SGIGridColunaTemplate,
     largura por usuario em SGIUsuGridLargura (uModeloGrid). O botao ao lado
     do combo abre o painel "Modelo de Grid" (lista dupla) para criar e
     alterar modelos.
  3. Campos adicionais (SGIValAndaCampos) viram coluna como qualquer outra;
     lista sai como etiqueta na cor da opcao.
  4. Cor da FONTE da linha pela situacao (TSGIGrid.CorDaSituacao) e
     etiquetas (chip) na Situacao e no Dias na base.
  5. O funil abre o painel de filtro flutuante (pnlFiltro), como no SGI:
     abas Filtro normal, Filtro avancado e Agrupar dados.
  6. Agrupar com totais (quantidade e soma dos valores por grupo).
  7. Exportar para Excel (TTMSFNCDataGridExcelIO) e PDF
     (TTMSFNCDataGridPDFIO) - so' componentes da TMS.
  8. Resumo por situacao no rodape, clicavel para filtrar.
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.UITypes, System.Types, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons, Vcl.Menus, Vcl.CheckLst,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCCustomGrid, VCL.TMSFNCDataGrid,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl, uModeloGrid, System.Rtti, VCL.TMSFNCDataGridConditionalFormatting;

type
  TfConsultaGeral = class(TForm)
    pnFiltro: TPanel;
    lbMensalista: TLabel;
    cbMensalista: TComboBox;
    lbSubProduto: TLabel;
    cbSubProduto: TComboBox;
    lbFiltroPor: TLabel;
    cbFiltroPor: TComboBox;
    lbBusca: TLabel;
    edBusca: TEdit;
    lbAtribuido: TLabel;
    cbAtribuido: TComboBox;
    lbTemplate: TLabel;
    cbTemplate: TComboBox;
    sbModeloGrid: TSpeedButton;
    sbExportar: TSpeedButton;
    sbFiltro: TSpeedButton;
    sbPesquisar: TSpeedButton;
    { Sub-abas da consulta (TTMSFNCPageControl no .dfm). }
    pcSub: TTMSFNCPageControl;
    pgConsDados: TTMSFNCPageControlContainer;
    pnAbaDados: TPanel;
    Grid: TTMSFNCDataGrid;
    pgLogs: TTMSFNCPageControlContainer;
    lbAvisoLogs: TLabel;
    pgImportacao: TTMSFNCPageControlContainer;
    lbAvisoImportacao: TLabel;
    pnRodape: TPanel;
    lbTotal: TLabel;
    pnResumo: TPanel;
    pmGrid: TPopupMenu;
    miAbrir: TMenuItem;
    miSep1: TMenuItem;
    miAgrupar: TMenuItem;
    miDesagrupar: TMenuItem;
    miSep2: TMenuItem;
    miGravarLarguras: TMenuItem;
    miLarguraModelo: TMenuItem;
    miSep3: TMenuItem;
    miCopiar: TMenuItem;
    pmExportar: TPopupMenu;
    miExcel: TMenuItem;
    miPDF: TMenuItem;
    { Painel de filtro flutuante (funil) - pnlFiltro do SGI }
    pnlFiltro: TPanel;
    lbFiltroTitulo: TLabel;
    pnFiltroBotoes: TPanel;
    btnFiltroPesquisar: TButton;
    btnFiltroLimpar: TButton;
    btnFiltroFechar: TButton;
    pcFiltro: TTMSFNCPageControl;               // abas do painel de filtro
    pgFiltroNormal: TTMSFNCPageControlContainer;
    pnFiltroNormal: TPanel;
    lbFCredor: TLabel;
    cbFCredor: TComboBox;
    lbFCartorio: TLabel;
    cbFCartorio: TComboBox;
    ckFData: TCheckBox;
    cbFTipoData: TComboBox;
    lbFDataIni: TLabel;
    dtFIni: TDateTimePicker;
    lbFDataFim: TLabel;
    dtFFim: TDateTimePicker;
    ckFNaoSuspenso: TCheckBox;
    ckFNaoCancelado: TCheckBox;
    ckFSoCancelado: TCheckBox;
    ckFMinhaLista: TCheckBox;
    ckFExigencia: TCheckBox;
    pgFiltroAvancado: TTMSFNCPageControlContainer;
    pnFiltroAvancado: TPanel;
    lbFSituacao: TLabel;
    clbFSituacao: TCheckListBox;
    lbFFase: TLabel;
    clbFFase: TCheckListBox;
    lbFPrioridade: TLabel;
    clbFPrioridade: TCheckListBox;
    lbFValor: TLabel;
    edFValorDe: TEdit;
    edFValorAte: TEdit;
    lbFCampo: TLabel;
    cbFCampo: TComboBox;
    edFCampoValor: TEdit;
    pgFiltroAgrupar: TTMSFNCPageControlContainer;
    pnFiltroAgrupar: TPanel;
    lbFAgrupar: TLabel;
    clbFAgrupar: TCheckListBox;
    ckFTotais: TCheckBox;
    btnFAgrupar: TButton;
    btnFDesagrupar: TButton;
    { Painel "Modelo de Grid" flutuante - advPTemplantesGrid do SGI }
    advPTemplantesGrid: TPanel;
    lbTGTitulo: TLabel;
    lbTGCod: TLabel;
    eTGCod: TEdit;
    lbTGDes: TLabel;
    eTGDes: TEdit;
    ckTGAtivo: TCheckBox;
    lbTGModelo: TLabel;
    cbTGModelo: TComboBox;
    bTGNovo: TButton;
    bIncTG: TButton;
    bTGExcluir: TButton;
    bTGFechar: TButton;
    lbTGDisp: TLabel;
    lstTGDisp: TListBox;
    lbTGSel: TLabel;
    lstTGSel: TListBox;
    btnTGAdd: TButton;
    btnTGAddTodos: TButton;
    btnTGRem: TButton;
    btnTGRemTodos: TButton;
    btnTGSobe: TButton;
    btnTGDesce: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure sbPesquisarClick(Sender: TObject);
    procedure sbFiltroClick(Sender: TObject);
    procedure sbExportarClick(Sender: TObject);
    procedure sbModeloGridClick(Sender: TObject);
    procedure cbFiltroPorChange(Sender: TObject);
    procedure cbTemplateChange(Sender: TObject);
    procedure FiltroChange(Sender: TObject);
    procedure edBuscaKeyPress(Sender: TObject; var Key: Char);
    procedure miAbrirClick(Sender: TObject);
    procedure miAgruparClick(Sender: TObject);
    procedure miDesagruparClick(Sender: TObject);
    procedure miGravarLargurasClick(Sender: TObject);
    procedure miLarguraModeloClick(Sender: TObject);
    procedure miCopiarClick(Sender: TObject);
    procedure miExcelClick(Sender: TObject);
    procedure miPDFClick(Sender: TObject);
    procedure btnFiltroPesquisarClick(Sender: TObject);
    procedure btnFiltroLimparClick(Sender: TObject);
    procedure btnFiltroFecharClick(Sender: TObject);
    procedure btnFAgruparClick(Sender: TObject);
    procedure bTGNovoClick(Sender: TObject);
    procedure eTGCodExit(Sender: TObject);
    procedure eTGCodKeyPress(Sender: TObject; var Key: Char);
    procedure cbTGModeloChange(Sender: TObject);
    procedure bIncTGClick(Sender: TObject);
    procedure bTGExcluirClick(Sender: TObject);
    procedure bTGFecharClick(Sender: TObject);
    procedure btnTGAddClick(Sender: TObject);
    procedure btnTGAddTodosClick(Sender: TObject);
    procedure btnTGRemClick(Sender: TObject);
    procedure btnTGRemTodosClick(Sender: TObject);
    procedure btnTGSobeClick(Sender: TObject);
    procedure btnTGDesceClick(Sender: TObject);
    procedure GridBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
    procedure GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell);
    procedure GridCellDblClick(Sender: TObject; AColumn, ARow: Integer);
  private
    FCarregou: Boolean;
    FFiltroSit: string;                         // clique no resumo ('' = todas)
    FContagem: TDictionary<string, Integer>;    // situacao -> qtd
    FColunas: TArray<TColunaGrid>;              // colunas do modelo (grid = 2 + i)
    FCoresLista: TDictionary<string, TColor>;   // 'coluna|opcao' -> cor da etiqueta
    FModeloNoPainel: Integer;                   // modelo carregado no painel (0 = novo)
    FCarregandoModelo: Boolean;
    FExportandoPDF: Boolean;                    // etiquetas desligadas durante o PDF
    procedure CarregarCombos;
    procedure CarregarListasDoFiltro;
    procedure ConfigurarGrid;
    procedure AjustarLarguras;
    procedure MontarResumo;
    procedure ResumoClick(Sender: TObject);
    function SOLICodDaLinha(ARow: Integer): Integer;
    function ColunaDaGrid(ACol: Integer; out AColuna: TColunaGrid): Boolean;
    function ModeloAtual: Integer;
    function FiltroDoPainelAtivo: Boolean;
    procedure AtualizarIconeFiltro;
    procedure Agrupar(const AColunas: TArray<Integer>);
    procedure PosicionarAbaixo(APainel: TPanel; ABotao: TControl);
    { painel Modelo de Grid }
    procedure CarregarPainelModelo(ATemplate: Integer);
    procedure MoverItem(ADe, APara: TListBox; ATodos: Boolean);
    function ArquivoDeSaida(const AExtensao: string): string;
  public
    procedure Pesquisar;
    procedure AplicarTema;
    { Campos adicionais mudaram: recarrega listas que dependem deles. }
    procedure RecarregarCatalogo;
  end;

implementation

{$R *.dfm}

uses
  System.Math, System.StrUtils, Vcl.Clipbrd, FireDAC.Comp.Client, Data.DB,
  VCL.TMSFNCPDFLib, VCL.TMSFNCPDFIO, VCL.TMSFNCDataGridPDFIO,
  VCL.TMSFNCDataGridExcelIO,
  uDM, uSGIGridConfig, uTemaExemplo, uPrincipal;

const
  { Colunas fixas, sempre as duas primeiras (como no SGI). As do modelo
    comecam em COL_PRIMEIRA. }
  COL_ID       = 0;
  COL_SEL      = 1;
  COL_PRIMEIRA = 2;

  { Resumo do rodape: situacao (texto da regra) / rotulo do SGI / simbolo. }
  RESUMO_SIT: array[0..6] of string = ('Em Atraso', 'A Vencer', 'Em Dia',
    'Suspenso', 'Cancelado', 'Concluído', 'Web');
  RESUMO_ROT: array[0..6] of string = ('Em atraso', 'Vence hoje', 'A vencer',
    'Suspenso', 'Cancelado', 'Concluído', 'Web');
  RESUMO_SIMB: array[0..6] of Word = ($26A0, $25CB, $2713, $25B2, $2296, $2714, $2295);

  FILTROS: array[0..5] of string = ('Por Mutuário', 'Por CPF/CNPJ', 'Por Contrato',
    'Por Protocolo', 'Por Matrícula', 'Por ID');

  { Largura padrao (pixel logico) por tipo de coluna, quando o modelo nao diz. }
  LARGURA_OBJETO: array[TObjetoColuna] of Integer = (140, 80, 110, 100, 135, 100, 150);

{ --------------------------------------------------------------------------- }

procedure TfConsultaGeral.FormCreate(Sender: TObject);
var
  S: string;
begin
  FContagem := TDictionary<string, Integer>.Create;
  FCoresLista := TDictionary<string, TColor>.Create;

  cbFiltroPor.Items.Clear;
  for S in FILTROS do
    cbFiltroPor.Items.Add(S);
  cbFiltroPor.ItemIndex := 0;
  lbBusca.Caption := cbFiltroPor.Text;

  CarregarModelos(cbTemplate, 0);

  ConfigurarBotaoIcone(sbModeloGrid, ICO_LISTA, COR_ICONE);
  ConfigurarBotaoIcone(sbExportar, ICO_EXPORTAR, COR_LARANJA);
  ConfigurarBotaoIcone(sbFiltro, ICO_FILTRO, COR_AMARELO);
  ConfigurarBotaoIcone(sbPesquisar, ICO_PESQUISAR, COR_ICONE);

  { Sub-abas e abas do painel de filtro estao no .dfm (pcSub, pcFiltro);
    aqui so' o titulo com icone, as cores do tema e a sincronizacao. }
  PrepararAbas(pcSub, [Aba(ICO_PESQUISAR, 'Dados'),
    Aba(ICO_GRAFICO, 'Logs WEB - BI', COR_VERDE),
    Aba(ICO_DOWNLOAD, 'Importação Custa(s)', COR_LARANJA)]);
  PrepararAbas(pcFiltro, [Aba(ICO_FILTRO, 'Filtro normal', COR_AMARELO),
    Aba(ICO_LISTA, 'Filtro avançado'), Aba(ICO_PESSOAS, 'Agrupar dados', COR_VERDE)]);

  CarregarCombos;
  CarregarListasDoFiltro;
  PintarTela(Self);
end;

procedure TfConsultaGeral.FormDestroy(Sender: TObject);
begin
  FContagem.Free;
  FCoresLista.Free;
end;

procedure TfConsultaGeral.FormShow(Sender: TObject);
begin
  if not FCarregou then
  begin
    FCarregou := True;
    Pesquisar;
  end;
end;

procedure CarregarComboDoBanco(ACombo: TComboBox; const ASQL, ATodos: string);
var
  Q: TFDQuery;
begin
  ACombo.Items.Clear;
  ACombo.Items.AddObject(ATodos, TObject(NativeInt(0)));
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
  ACombo.ItemIndex := 0;
end;

procedure CarregarCheckList(AList: TCheckListBox; const ASQL: string);
var
  Q: TFDQuery;
begin
  AList.Items.Clear;
  Q := dmDados.Abrir(ASQL, []);
  try
    while not Q.Eof do
    begin
      AList.Items.AddObject(Q.Fields[1].AsString, TObject(NativeInt(Q.Fields[0].AsInteger)));
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

procedure TfConsultaGeral.CarregarCombos;
begin
  CarregarComboDoBanco(cbMensalista, 'select CLICod, CLINome from CLI order by CLINome', '');
  CarregarComboDoBanco(cbSubProduto, 'select IPROCod, IPRODesc || ''  ['' || ' +
    '(select count(*) from SOLI s where s.IPROCod = IPRO.IPROCod) || '']'' ' +
    'from IPRO order by IPRODesc', '(Todos)');
  CarregarComboDoBanco(cbAtribuido, 'select OPECod, OPENome from OPE order by OPENome', '');
end;

{ Listas do painel de filtro (no SGI: GarantirListasDoFiltro). }
procedure TfConsultaGeral.CarregarListasDoFiltro;
var
  S: string;
begin
  { Credor nao tem codigo no exemplo: o indice da lista basta. }
  cbFCredor.Items.Clear;
  cbFCredor.Items.Add('Todos');
  var Q := dmDados.Abrir('select distinct SOLICredor from SOLI order by 1', []);
  try
    while not Q.Eof do
    begin
      cbFCredor.Items.Add(Q.Fields[0].AsString);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
  cbFCredor.ItemIndex := 0;

  CarregarComboDoBanco(cbFCartorio, 'select CartorioCod, CartorioNome from CARTORIO order by 2', 'Todos');
  cbFTipoData.Items.CommaText := '"Data do lançamento","Prazo","Data do cadastro"';
  cbFTipoData.ItemIndex := 0;
  dtFIni.Date := Date - 90;
  dtFFim.Date := Date;

  clbFSituacao.Items.Clear;
  for S in RESUMO_SIT do
    clbFSituacao.Items.Add(S);
  CarregarCheckList(clbFFase, 'select FaseCod, FaseDesc from FASE order by FaseCod');
  clbFPrioridade.Items.CommaText := 'Normal,Alta,Urgente';

  RecarregarCatalogo;
end;

procedure TfConsultaGeral.RecarregarCatalogo;
begin
  CarregarComboDoBanco(cbFCampo, 'select SGIValAndaCamposCod, SGIValAndaCamposLabel ' +
    'from SGIValAndaCampos where SGIValAndaCamposAtivo = 1 order by 2', '(nenhum)');
  CarregarModelos(cbTemplate);
end;

function TfConsultaGeral.ModeloAtual: Integer;
begin
  if cbTemplate.ItemIndex < 0 then
    Result := 0
  else
    Result := NativeInt(cbTemplate.Items.Objects[cbTemplate.ItemIndex]);
end;

function TfConsultaGeral.ColunaDaGrid(ACol: Integer; out AColuna: TColunaGrid): Boolean;
begin
  Result := (ACol >= COL_PRIMEIRA) and (ACol - COL_PRIMEIRA <= High(FColunas));
  if Result then
    AColuna := FColunas[ACol - COL_PRIMEIRA];
end;

{ ---------------------------------------------------------------------------
  Montagem da grid pelo modelo. Chamado a cada pesquisa (o Apply limpa a
  grid), igual ao CarregarModeloDeGrid do SGI.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.ConfigurarGrid;
var
  Defs: TArray<TSGIColumnDef>;
  I, C: Integer;
  Alinh: TSGIColumnAlign;
  Centro, Direita: TList<Integer>;
begin
  Grid.Ungroup;     // agrupamento anterior nao pode sobrar (o Apply limpa a grid)
  FColunas := CarregarColunasDoModelo(ModeloAtual);

  SetLength(Defs, COL_PRIMEIRA + Length(FColunas));
  Defs[COL_ID]  := TSGIGrid.Col('ID', 70, caLeft, True);
  Defs[COL_SEL] := TSGIGrid.Col('Selecionar', 70, caCenter);
  Centro := TList<Integer>.Create;
  Direita := TList<Integer>.Create;
  try
    Centro.Add(COL_SEL);
    for I := 0 to High(FColunas) do
    begin
      C := COL_PRIMEIRA + I;
      case FColunas[I].Objeto of
        ocValor:   begin Alinh := caRight;  Direita.Add(C); end;
        ocInteiro, ocData, ocSituacao, ocDias, ocLista:
                   begin Alinh := caCenter; Centro.Add(C); end;
      else
        Alinh := caLeft;
      end;
      Defs[C] := TSGIGrid.Col(FColunas[I].Desc, LARGURA_OBJETO[FColunas[I].Objeto], Alinh,
        FColunas[I].Objeto in [ocValor, ocInteiro]);
    end;

    TSGIGrid.Apply(Grid, gpDefault, 0, Defs, [goColumnSizing]);

    { O Apply recebe o alinhamento mas quem grava na coluna e' este helper
      (Normal + Band: sem o Band o alinhamento alterna de linha em linha). }
    TSGIGrid.SetColumnAligns(Grid, Centro.ToArray, caCenter);
    TSGIGrid.SetColumnAligns(Grid, Direita.ToArray, caRight);
  finally
    Centro.Free;
    Direita.Free;
  end;

  { Valor guardado como numero / data, mostrado formatado: ordenar por valor
    ordena por valor, e nao como texto ("9" > "10"). }
  for I := 0 to High(FColunas) do
    case FColunas[I].Objeto of
      ocValor: FormatarColuna(Grid, COL_PRIMEIRA + I, gdftFloat, '#,##0.00');
      ocData:  FormatarColuna(Grid, COL_PRIMEIRA + I, gdftDate, 'dd/mm/yyyy');
    end;

  { Fonte da linha selecionada igual a da normal (senao corta a linha). }
  TSGIGrid.IgualarFonteSelecao(Grid);
  PintarMolduraGrid(Grid);

  { Lista de colunas da aba "Agrupar dados" acompanha o modelo. }
  clbFAgrupar.Items.Clear;
  for I := 0 to High(FColunas) do
    if FColunas[I].Objeto in [ocTexto, ocSituacao, ocLista] then
      clbFAgrupar.Items.AddObject(FColunas[I].Desc, TObject(NativeInt(COL_PRIMEIRA + I)));
end;

procedure TfConsultaGeral.AplicarTema;
begin
  PintarTela(Self);
  ConfigurarBotaoIcone(sbModeloGrid, ICO_LISTA, COR_ICONE);
  ConfigurarBotaoIcone(sbExportar, ICO_EXPORTAR, COR_LARANJA);
  ConfigurarBotaoIcone(sbPesquisar, ICO_PESQUISAR, COR_ICONE);
  AtualizarIconeFiltro;
  Pesquisar;   // recria a grid: cores das colunas, da fonte e do resumo
end;

{ ---------------------------------------------------------------------------
  Pesquisa. A situacao e' decidida em Delphi (TSGIGrid.SituacaoDoProcesso)
  e nao em SQL, para a cor e o texto sairem da MESMA regra - por isso o
  filtro de situacao e' aplicado aqui, ao preencher.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.Pesquisar;
const
  CAMPO_BUSCA: array[0..5] of string = ('v.Devedor', 'v.CPF', 'v.SOLIContrato',
    'v.SOLIProtocolo', 'v.SOLIMatricula', 'cast(v.SOLICod as text)');
  CAMPO_DATA: array[0..2] of string = ('v.SOLIDataLancamento', 'v.SOLIPrazo',
    'date(v.SOLIDataCadastro)');
var
  Q: TFDQuery;
  SQL, Busca, Sit, Lista, Txt: string;
  Params: TList<Variant>;
  SitsAvancado: TStringList;
  Cod, R, C, I, QtdDias, Qtd: Integer;
  Cor: TColor;
  D: TDateTime;
  V: Double;
  Col: TColunaGrid;
  Campo: TField;

  procedure Lista_In(ACheck: TCheckListBox; const ACampo: string; APorTexto: Boolean);
  var
    J: Integer;
    S: string;
  begin
    S := '';
    for J := 0 to ACheck.Items.Count - 1 do
      if ACheck.Checked[J] then
      begin
        S := S + IfThen(S <> '', ', ', '') + '?';
        if APorTexto then
          Params.Add(ACheck.Items[J])
        else
          Params.Add(NativeInt(ACheck.Items.Objects[J]));
      end;
    if S <> '' then
      SQL := SQL + ' and ' + ACampo + ' in (' + S + ')';
  end;

begin
  Screen.Cursor := crHourGlass;
  Params := TList<Variant>.Create;
  SitsAvancado := TStringList.Create;
  try
    ConfigurarGrid;      // colunas do modelo escolhido (antes do SQL: campos adicionais)

    SQL := 'select v.*' + SQLCamposAdicionais(FColunas) + ' from vwConsultaGeral v where 1 = 1';

    { --- barra de cima --- }
    Cod := NativeInt(cbMensalista.Items.Objects[Max(cbMensalista.ItemIndex, 0)]);
    if Cod > 0 then begin SQL := SQL + ' and v.CLICod = ?'; Params.Add(Cod); end;
    Cod := NativeInt(cbSubProduto.Items.Objects[Max(cbSubProduto.ItemIndex, 0)]);
    if Cod > 0 then begin SQL := SQL + ' and v.IPROCod = ?'; Params.Add(Cod); end;
    Cod := NativeInt(cbAtribuido.Items.Objects[Max(cbAtribuido.ItemIndex, 0)]);
    if Cod > 0 then begin SQL := SQL + ' and v.OPECod = ?'; Params.Add(Cod); end;
    Busca := Trim(edBusca.Text);
    if Busca <> '' then
    begin
      SQL := SQL + ' and ' + CAMPO_BUSCA[Max(cbFiltroPor.ItemIndex, 0)] + ' like ?';
      Params.Add('%' + Busca + '%');
    end;

    { --- painel de filtro: Filtro normal --- }
    if cbFCredor.ItemIndex > 0 then
    begin
      SQL := SQL + ' and v.Credor = ?';
      Params.Add(cbFCredor.Text);
    end;
    Cod := NativeInt(cbFCartorio.Items.Objects[Max(cbFCartorio.ItemIndex, 0)]);
    if Cod > 0 then
    begin
      SQL := SQL + ' and exists (select 1 from SOLI s where s.SOLICod = v.SOLICod and s.CartorioCod = ?)';
      Params.Add(Cod);
    end;
    if ckFData.Checked then
    begin
      SQL := SQL + ' and ' + CAMPO_DATA[Max(cbFTipoData.ItemIndex, 0)] + ' between ? and ?';
      Params.Add(FormatDateTime('yyyy-mm-dd', dtFIni.Date));
      Params.Add(FormatDateTime('yyyy-mm-dd', dtFFim.Date));
    end;
    if ckFNaoSuspenso.Checked then
      SQL := SQL + ' and v.SOLISuspenso not in (1, 99) and v.SOLISuspensaoTemporaria = 0';
    if ckFNaoCancelado.Checked then
      SQL := SQL + ' and v.SOLICancelamento = 0';
    if ckFSoCancelado.Checked then
      SQL := SQL + ' and v.SOLICancelamento = 1';
    if ckFMinhaLista.Checked then
    begin
      SQL := SQL + ' and v.OPECod = ?';
      Params.Add(OPE_LOGADO);
    end;
    if ckFExigencia.Checked then
      SQL := SQL + ' and exists (select 1 from SOLI s where s.SOLICod = v.SOLICod ' +
        'and ifnull(s.SOLIExigencia, '''') <> '''')';

    { --- painel de filtro: Filtro avancado --- }
    Lista_In(clbFFase, 'v.FaseCod', False);
    Lista_In(clbFPrioridade, 'v.Prioridade', True);
    V := StrToFloatDef(edFValorDe.Text, -1);
    if V >= 0 then begin SQL := SQL + ' and v.SOLIValorAtraso >= ?'; Params.Add(V); end;
    V := StrToFloatDef(edFValorAte.Text, -1);
    if V >= 0 then begin SQL := SQL + ' and v.SOLIValorAtraso <= ?'; Params.Add(V); end;
    Cod := NativeInt(cbFCampo.Items.Objects[Max(cbFCampo.ItemIndex, 0)]);
    if (Cod > 0) and (Trim(edFCampoValor.Text) <> '') then
    begin
      { Campo adicional contem o texto - vale para lista (descricao da opcao),
        data (AAAA-MM-DD) e texto. }
      SQL := SQL + ' and exists (select 1 from SGISOLIValAndaDado d ' +
        'left join SGIValAndaCamposOpcao o on o.SGIValAndaCamposOpcaoCod = d.SGIValAndaCamposOpcaoCod ' +
        'where d.SOLICod = v.SOLICod and d.SGIValAndaCamposCod = ? and ' +
        '(ifnull(o.SGIValAndaCamposOpcaoDesc, '''') || '' '' || ifnull(d.ValorTexto, '''') || '' '' || ' +
        'ifnull(d.ValorData, '''')) like ?)';
      Params.Add(Cod);
      Params.Add('%' + Trim(edFCampoValor.Text) + '%');
    end;
    for I := 0 to clbFSituacao.Items.Count - 1 do
      if clbFSituacao.Checked[I] then
        SitsAvancado.Add(clbFSituacao.Items[I]);

    SQL := SQL + ' order by v.SOLICod desc';
    AtualizarIconeFiltro;

    Q := dmDados.Abrir(SQL, Params.ToArray);
    try
      FContagem.Clear;
      FCoresLista.Clear;

      Grid.BeginUpdate;
      try
        Grid.RowCount := Q.RecordCount + 1;   // linha 0 = cabecalho
        Grid.AddCheckBox(COL_SEL, 0, False);  // marcar todos no cabecalho
        R := 0;
        while not Q.Eof do
        begin
          QtdDias := CampoInt(Q.FieldByName('QtdDias'));
          Sit := TSGIGrid.SituacaoDoProcesso(
            Q.FieldByName('SOLIWEB').AsInteger,
            Q.FieldByName('SOLISuspenso').AsInteger,
            Q.FieldByName('SOLIStatus').AsInteger,
            Q.FieldByName('SOLICancelamento').AsInteger,
            Q.FieldByName('SOLISuspensaoTemporaria').AsInteger,
            Q.FieldByName('SOLIDeleted').AsInteger,
            QtdDias);

          { O resumo conta tudo o que a pesquisa trouxe; o filtro de
            situacao (resumo ou painel) so' decide o que entra na grid. }
          if FContagem.TryGetValue(Sit, Qtd) then
            FContagem[Sit] := Qtd + 1
          else
            FContagem.Add(Sit, 1);

          if ((FFiltroSit <> '') and (Sit <> FFiltroSit)) or
             ((SitsAvancado.Count > 0) and (SitsAvancado.IndexOf(Sit) < 0)) then
          begin
            Q.Next;
            Continue;
          end;

          Inc(R);
          Grid.Cells[COL_ID, R] := Q.FieldByName('SOLICod').AsInteger;  // numero: ordena 9 < 10
          Grid.AddCheckBox(COL_SEL, R, False);

          for I := 0 to High(FColunas) do
          begin
            Col := FColunas[I];
            C := COL_PRIMEIRA + I;
            if Col.Objeto = ocSituacao then
            begin
              Grid.Cells[C, R] := Sit;
              Continue;
            end;
            Campo := Q.FindField(Col.Campo);
            if (Campo = nil) or Campo.IsNull then
              Continue;
            case Col.Objeto of
              ocValor:   Grid.Floats[C, R] := CampoFloat(Campo);
              ocInteiro, ocDias: Grid.Cells[C, R] := CampoInt(Campo);
              ocData:
                begin
                  D := CampoData(Campo);
                  if D > 0 then Grid.Floats[C, R] := D;
                end;
              ocLista:
                begin
                  Txt := Campo.AsString;
                  Grid.Cells[C, R] := Txt;
                  { Cor da opcao (#RRGGBB) para a etiqueta. }
                  Lista := Q.FieldByName(Col.Campo + '_COR').AsString;
                  if Lista <> '' then
                    FCoresLista.AddOrSetValue(Format('%d|%s', [C, Txt]), TSGIGrid.CorDeHex(Lista));
                end;
            else
              Grid.Cells[C, R] := Campo.AsString;
            end;
          end;

          { Cor da FONTE da linha inteira - a mesma regra do SGI. }
          Cor := TSGIGrid.CorDaSituacao(Sit);
          for C := 0 to Grid.ColumnCount - 1 do
            Grid.FontColors[C, R] := Cor;

          Q.Next;
        end;
        Grid.RowCount := R + 1;   // tira as linhas que o filtro de situacao pulou
      finally
        Grid.EndUpdate;
      end;

      AjustarLarguras;
      MontarResumo;
      if (FFiltroSit = '') and not FiltroDoPainelAtivo then
        lbTotal.Caption := Format('%d processo(s)', [R])
      else
        lbTotal.Caption := Format('%d processo(s) - filtrado', [R]);
    finally
      Q.Free;
    end;
  finally
    SitsAvancado.Free;
    Params.Free;
    Screen.Cursor := crDefault;
  end;
end;

{ Largura de cada coluna, na ordem do SGI: a que o usuario gravou
  (SGIUsuGridLargura), senao a do modelo (SGIGridColunaLargura), senao pelo
  conteudo. Colunas de etiqueta tem um minimo, senao o chip corta.
  ColumnWidths e' pixel FISICO: tudo passa pela escala do monitor. }
procedure TfConsultaGeral.AjustarLarguras;
var
  Larguras: TDictionary<Integer, Integer>;
  I, C, W, PPI: Integer;
begin
  Grid.AutoSizeColumns(gamAllCells, 12);   // fora do BeginUpdate
  PPI := Grid.CurrentPPI;
  Larguras := CarregarLargurasDoUsuario;
  try
    for I := 0 to High(FColunas) do
    begin
      C := COL_PRIMEIRA + I;
      if Larguras.TryGetValue(FColunas[I].Cod, W) and (W > 0) then
        Grid.Columns[C].Width := MulDiv(W, PPI, 96)
      else if FColunas[I].Largura > 0 then
        Grid.Columns[C].Width := MulDiv(FColunas[I].Largura, PPI, 96);
      case FColunas[I].Objeto of
        ocSituacao: Grid.Columns[C].Width := Max(Grid.Columns[C].Width, MulDiv(135, PPI, 96));
        ocDias:     Grid.Columns[C].Width := Max(Grid.Columns[C].Width, MulDiv(100, PPI, 96));
        ocLista:    Grid.Columns[C].Width := Max(Grid.Columns[C].Width, MulDiv(150, PPI, 96));
      end;
    end;
  finally
    Larguras.Free;
  end;
end;

{ ---------------------------------------------------------------------------
  Resumo do rodape: "Em atraso 62  Vence hoje 129  A vencer 921 ..." com a
  cor de cada situacao. Clique filtra; Total tira o filtro.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.MontarResumo;
var
  I, Qtd, Total: Integer;
  L: TLabel;
  Cor: TColor;

  function NovoItem(const ATexto: string; ACor: TColor; ATag: Integer): TLabel;
  begin
    Result := TLabel.Create(pnResumo);
    Result.Parent := pnResumo;
    Result.AlignWithMargins := True;
    Result.Margins.Left := 8;
    Result.Margins.Right := 8;
    Result.Left := 10000;                 // empilha a direita, na ordem
    Result.Align := alLeft;
    Result.Layout := tlCenter;
    Result.Caption := ATexto;
    Result.Font.Style := [fsBold];
    Result.Cursor := crHandPoint;
    Result.Tag := ATag;
    Result.OnClick := ResumoClick;
    CorDaFonte(Result, ACor);
  end;

begin
  while pnResumo.ControlCount > 0 do
    pnResumo.Controls[0].Free;

  Total := 0;
  for I := 0 to High(RESUMO_SIT) do
  begin
    if not FContagem.TryGetValue(RESUMO_SIT[I], Qtd) then
      Qtd := 0;
    Inc(Total, Qtd);
    if RESUMO_SIT[I] = 'Em Dia' then
      Cor := TSGIGrid.CorDoChipSituacao('A Vencer')   // verde, como no SGI
    else if RESUMO_SIT[I] = 'A Vencer' then
      Cor := CoresTema.Texto
    else if RESUMO_SIT[I] = 'Cancelado' then
      Cor := TSGIGrid.CorDaSituacao('Em Atraso')      // o marrom some no escuro
    else
      Cor := TSGIGrid.CorDaSituacao(RESUMO_SIT[I]);
    L := NovoItem(Char(RESUMO_SIMB[I]) + ' ' + RESUMO_ROT[I] + ' ' + IntToStr(Qtd), Cor, I);
    if FFiltroSit = RESUMO_SIT[I] then
      L.Font.Style := [fsBold, fsUnderline];
  end;
  NovoItem(Char($03A3) + ' Total ' + IntToStr(Total), CoresTema.Destaque, 100);
  NovoItem(Char($2630) + ' Filtro', CoresTema.Texto, 101);
end;

procedure TfConsultaGeral.ResumoClick(Sender: TObject);
var
  T: Integer;
begin
  T := TLabel(Sender).Tag;
  if T = 101 then
  begin
    Grid.Filter.Clear;                  // filtros do cabecalho da grid
    Grid.RemoveFilter;
    Exit;
  end;
  if (T = 100) or (FFiltroSit = RESUMO_SIT[T]) then
    FFiltroSit := ''                    // Total, ou clicou de novo: tira
  else
    FFiltroSit := RESUMO_SIT[T];
  Pesquisar;
end;

{ --------------------------------------------------------------------------- }

function TfConsultaGeral.SOLICodDaLinha(ARow: Integer): Integer;
begin
  Result := 0;
  if (ARow >= 1) and (ARow < Grid.RowCount) then
    { Strings, e nao Cells[...].AsString: a coluna ID guarda Integer (para
      ordenar 9 antes de 10) e TValue.AsString num inteiro da EInvalidCast. }
    Result := StrToIntDef(Trim(Grid.Strings[COL_ID, ARow]), 0);
end;

{ ---------------------------------------------------------------------------
  Etiquetas: o Before tira o texto da celula, o After desenha.
  Linha 0 e' o cabecalho; linha de grupo/total nao tem valor conhecido e
  fica com o desenho padrao.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.GridBeforeDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
var
  Col: TColunaGrid;
  Txt: string;
  Cor: TColor;
begin
  if FExportandoPDF or (ACell.Row <= 0) or not ColunaDaGrid(ACell.Column, Col) then
    Exit;
  Txt := Grid.Strings[ACell.Column, ACell.Row];
  case Col.Objeto of
    ocSituacao:
      if TSGIGrid.CorDoChipSituacao(Txt) = clNone then Exit;
    ocDias:
      if StrToIntDef(Trim(Txt), -1) < 0 then Exit;
    ocLista:
      if not FCoresLista.TryGetValue(Format('%d|%s', [ACell.Column, Txt]), Cor) then Exit;
  else
    Exit;
  end;
  ACell.DrawElements := ACell.DrawElements - [gcdText];
end;

procedure TfConsultaGeral.GridAfterDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
var
  Col: TColunaGrid;
  Txt: string;
  Cor: TColor;
begin
  if FExportandoPDF or (ACell.Row <= 0) or not ColunaDaGrid(ACell.Column, Col) then
    Exit;
  Txt := Grid.Strings[ACell.Column, ACell.Row];
  case Col.Objeto of
    ocSituacao: TSGIGrid.DesenharChipSituacao(AGraphics, ACell.Rect, Txt);
    ocDias:     TSGIGrid.DesenharChipDias(AGraphics, ACell.Rect, Txt);
    ocLista:
      { Cor da opcao gravada no banco (SGIValAndaCamposOpcaoCor), no mesmo
        formato que as etiquetas de situacao recebem. }
      if FCoresLista.TryGetValue(Format('%d|%s', [ACell.Column, Txt]), Cor) then
        TSGIGrid.DesenharBadge(AGraphics, ACell.Rect, Txt, Cor);
  end;
end;

procedure TfConsultaGeral.GridCellDblClick(Sender: TObject; AColumn, ARow: Integer);
var
  Cod: Integer;
begin
  Cod := SOLICodDaLinha(ARow);
  if Cod > 0 then
    fPrincipal.AbrirCadastro(Cod);
end;

{ ---------------------------------------------------------------------------
  Barra de cima
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.sbPesquisarClick(Sender: TObject);
begin
  Pesquisar;
end;

procedure TfConsultaGeral.FiltroChange(Sender: TObject);
begin
  if FCarregou then
    Pesquisar;
end;

procedure TfConsultaGeral.cbFiltroPorChange(Sender: TObject);
begin
  lbBusca.Caption := cbFiltroPor.Text;
  if Trim(edBusca.Text) <> '' then
    Pesquisar;
end;

procedure TfConsultaGeral.cbTemplateChange(Sender: TObject);
begin
  if FCarregou then
    Pesquisar;
  if advPTemplantesGrid.Visible then
    CarregarPainelModelo(ModeloAtual);
end;

procedure TfConsultaGeral.edBuscaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    Pesquisar;
  end;
end;

{ Painel flutuante logo abaixo do botao, alinhado pela direita dele - como o
  AeroButton6Click / AeroButton13Click do SGI. }
procedure TfConsultaGeral.PosicionarAbaixo(APainel: TPanel; ABotao: TControl);
var
  P: TPoint;
begin
  P := ABotao.Parent.ClientToScreen(Point(ABotao.Left + ABotao.Width, ABotao.Top + ABotao.Height));
  P := ScreenToClient(P);
  APainel.Left := Max(4, P.X - APainel.Width);
  APainel.Top := P.Y + 4;
  APainel.BringToFront;
end;

{ ---------------------------------------------------------------------------
  Painel de filtro (funil)
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.sbFiltroClick(Sender: TObject);
begin
  advPTemplantesGrid.Visible := False;
  pnlFiltro.Visible := not pnlFiltro.Visible;
  if pnlFiltro.Visible then
    PosicionarAbaixo(pnlFiltro, sbFiltro);
end;

function TfConsultaGeral.FiltroDoPainelAtivo: Boolean;

  function AlgumMarcado(ACheck: TCheckListBox): Boolean;
  var
    I: Integer;
  begin
    Result := False;
    for I := 0 to ACheck.Items.Count - 1 do
      if ACheck.Checked[I] then
        Exit(True);
  end;

begin
  Result := (cbFCredor.ItemIndex > 0) or (cbFCartorio.ItemIndex > 0) or ckFData.Checked or
    ckFNaoSuspenso.Checked or ckFNaoCancelado.Checked or ckFSoCancelado.Checked or
    ckFMinhaLista.Checked or ckFExigencia.Checked or AlgumMarcado(clbFSituacao) or
    AlgumMarcado(clbFFase) or AlgumMarcado(clbFPrioridade) or (Trim(edFValorDe.Text) <> '') or
    (Trim(edFValorAte.Text) <> '') or ((cbFCampo.ItemIndex > 0) and (Trim(edFCampoValor.Text) <> ''));
end;

{ Funil vermelho enquanto houver filtro do painel aplicado. }
procedure TfConsultaGeral.AtualizarIconeFiltro;
begin
  if FiltroDoPainelAtivo then
  begin
    ConfigurarBotaoIcone(sbFiltro, ICO_FILTRO, COR_VERMELHO);
    sbFiltro.Hint := 'Filtro (há filtro aplicado)';
  end
  else
  begin
    ConfigurarBotaoIcone(sbFiltro, ICO_FILTRO, COR_AMARELO);
    sbFiltro.Hint := 'Filtro';
  end;
end;

procedure TfConsultaGeral.btnFiltroPesquisarClick(Sender: TObject);
begin
  pnlFiltro.Visible := False;
  Pesquisar;
end;

procedure TfConsultaGeral.btnFiltroLimparClick(Sender: TObject);
var
  I: Integer;
begin
  cbFCredor.ItemIndex := 0;
  cbFCartorio.ItemIndex := 0;
  ckFData.Checked := False;
  ckFNaoSuspenso.Checked := False;
  ckFNaoCancelado.Checked := False;
  ckFSoCancelado.Checked := False;
  ckFMinhaLista.Checked := False;
  ckFExigencia.Checked := False;
  for I := 0 to clbFSituacao.Items.Count - 1 do clbFSituacao.Checked[I] := False;
  for I := 0 to clbFFase.Items.Count - 1 do clbFFase.Checked[I] := False;
  for I := 0 to clbFPrioridade.Items.Count - 1 do clbFPrioridade.Checked[I] := False;
  edFValorDe.Clear;
  edFValorAte.Clear;
  cbFCampo.ItemIndex := 0;
  edFCampoValor.Clear;
  FFiltroSit := '';
  Pesquisar;
end;

procedure TfConsultaGeral.btnFiltroFecharClick(Sender: TObject);
begin
  pnlFiltro.Visible := False;
end;

{ ---------------------------------------------------------------------------
  Agrupar com totais
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.Agrupar(const AColunas: TArray<Integer>);
var
  I: Integer;
  Valores: TList<Integer>;
  FormatoValor: TTMSFNCDataGridDataGetColumnCalculationOptionsCallback;
begin
  if Length(AColunas) = 0 then
    Exit;
  Grid.Ungroup;     // Group nao faz nada se a grid ja estiver agrupada

  Grid.Options.Grouping.MergeHeader := True;
  Grid.Options.Grouping.Summary := ckFTotais.Checked;   // antes do Group

  case Length(AColunas) of
    1: Grid.Group(AColunas[0]);
    2: Grid.Group(CreateGroupInfo([AColunas[0]], [AColunas[1]]));
  else
    Grid.Group(CreateGroupInfo([AColunas[0]], [AColunas[1]], [AColunas[2]]));
  end;

  if not ckFTotais.Checked then
    Exit;

  { Totais: quantidade de processos (na coluna ID) e soma de cada coluna de
    valor do modelo. Callback em variavel tipada: inline, o compilador nao
    escolhe a sobrecarga. }
  Grid.GroupCount(COL_ID);
  FormatoValor :=
    procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
    begin
      AOptions.CalculationFormatType := gcfFloat;
      AOptions.CalculationFormat := '#,##0.00';
    end;
  Valores := TList<Integer>.Create;
  try
    for I := 0 to High(FColunas) do
      if FColunas[I].Objeto = ocValor then
        Valores.Add(COL_PRIMEIRA + I);
    if Valores.Count > 0 then
      Grid.GroupSum(Valores.ToArray, FormatoValor);
  finally
    Valores.Free;
  end;
end;

procedure TfConsultaGeral.btnFAgruparClick(Sender: TObject);
var
  I: Integer;
  Cols: TList<Integer>;
begin
  if Sender = btnFDesagrupar then
  begin
    Grid.Ungroup;
    Exit;
  end;
  Cols := TList<Integer>.Create;
  try
    for I := 0 to clbFAgrupar.Items.Count - 1 do
      if clbFAgrupar.Checked[I] and (Cols.Count < 3) then
        Cols.Add(NativeInt(clbFAgrupar.Items.Objects[I]));
    if Cols.Count = 0 then
    begin
      ShowMessage('Marque de 1 a 3 colunas para agrupar.');
      Exit;
    end;
    Agrupar(Cols.ToArray);
    pnlFiltro.Visible := False;
  finally
    Cols.Free;
  end;
end;

procedure TfConsultaGeral.miAgruparClick(Sender: TObject);
var
  Col: TColunaGrid;
begin
  if not ColunaDaGrid(Grid.FocusedCell.Column, Col) then
  begin
    ShowMessage('Clique numa célula da coluna que quer agrupar.');
    Exit;
  end;
  ckFTotais.Checked := True;
  Agrupar([Grid.FocusedCell.Column]);
end;

procedure TfConsultaGeral.miDesagruparClick(Sender: TObject);
begin
  Grid.Ungroup;
end;

{ ---------------------------------------------------------------------------
  Larguras por usuario (SGIUsuGridLargura)
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.miGravarLargurasClick(Sender: TObject);
var
  I: Integer;
begin
  if Application.MessageBox('Gravar as larguras atuais das colunas para o seu usuário?',
    'Atenção', MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;
  for I := 0 to High(FColunas) do
    GravarLarguraDoUsuario(FColunas[I].Cod,
      MulDiv(Round(Grid.Columns[COL_PRIMEIRA + I].Width), 96, Grid.CurrentPPI));
  ShowMessage('Larguras gravadas. Valem para todos os modelos que usam essas colunas.');
end;

procedure TfConsultaGeral.miLarguraModeloClick(Sender: TObject);
begin
  if Application.MessageBox('Apagar as larguras gravadas e voltar às do modelo?',
    'Atenção', MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;
  dmDados.Executar('delete from SGIUsuGridLargura where OPECod = ?', [OPE_LOGADO]);
  Pesquisar;
end;

{ ---------------------------------------------------------------------------
  Exportar (componentes da TMS)
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.sbExportarClick(Sender: TObject);
var
  P: TPoint;
begin
  P := sbExportar.Parent.ClientToScreen(Point(sbExportar.Left, sbExportar.Top + sbExportar.Height));
  pmExportar.Popup(P.X, P.Y);
end;

function TfConsultaGeral.ArquivoDeSaida(const AExtensao: string): string;
begin
  Result := IncludeTrailingPathDelimiter(GetEnvironmentVariable('USERPROFILE')) +
    'Downloads' + PathDelim + 'ConsultaGeral_' + FormatDateTime('yyyymmdd_hhnnss', Now) + AExtensao;
end;

{ Excel: TTMSFNCDataGridExcelIO (UI Pack, sem FlexCel). Gera .xls. Por
  padrao ele pula a linha 0 e a coluna 0; zerando os dois sai o cabecalho e
  o ID. }
procedure TfConsultaGeral.miExcelClick(Sender: TObject);
var
  X: TTMSFNCDataGridExcelIO;
  Arq: string;
begin
  Arq := ArquivoDeSaida('.xls');
  X := TTMSFNCDataGridExcelIO.Create(nil);
  try
    X.DataGrid := Grid;
    X.DataGridStartRow := 0;
    X.DataGridStartCol := 0;
    X.XLSExport(Arq, 'Consulta Geral');
  finally
    X.Free;
  end;
  if FileExists(Arq) then
    TTMSFNCUtils.OpenFile(Arq)
  else
    ShowMessage('Não foi possível gravar ' + Arq);
end;

{ PDF: TTMSFNCDataGridPDFIO (UI Pack + FNC Core). A4 deitado, cabecalho da
  grid repetido em toda pagina, abre no leitor de PDF ao terminar.

  ATENCAO - "Out of memory": o PDF embute a fonte de cada caractere
  (EmbedFonts). As etiquetas desenhadas na grid usam simbolos (sinal de
  alerta, check, estrela...) que a Segoe UI nao tem; para cada um o PDF vai
  atras da fonte de reserva, e com centenas de linhas o processo de 32 bits
  estoura. Por isso, durante o PDF, as celulas saem com o texto normal
  ("Em Atraso"), sem as etiquetas (FExportandoPDF), e os checkboxes nao
  viram imagem (ExportImages). }
procedure TfConsultaGeral.miPDFClick(Sender: TObject);
var
  P: TTMSFNCDataGridPDFIO;
  Arq: string;
begin
  Arq := ArquivoDeSaida('.pdf');
  P := TTMSFNCDataGridPDFIO.Create(nil);
  Screen.Cursor := crHourGlass;
  FExportandoPDF := True;
  try
    P.DataGrid := Grid;
    P.Options.ExportImages := False;
    P.Options.PageSize := TTMSFNCPDFLibPageSize.psA4;
    P.Options.PageOrientation := TTMSFNCPDFLibPageOrientation.poLandscape;
    P.Options.RepeatFixedRows := True;
    P.Options.Header := 'Consulta Geral - ' + cbTemplate.Text;
    P.Options.Footer := 'SGI - exemplo com dados fictícios - ' + FormatDateTime('dd/mm/yyyy hh:nn', Now);
    P.Options.OpenInPDFReader := True;
    P.Information.Title := 'Consulta Geral';
    try
      P.Save(Arq);
    except
      on EOutOfMemory do
      begin
        ShowMessage('A grid ficou grande demais para o PDF. Filtre a consulta ' +
          'ou use "Exportar para Excel".');
        Exit;
      end;
    end;
  finally
    FExportandoPDF := False;
    Screen.Cursor := crDefault;
    P.Free;
    Grid.Invalidate;     // etiquetas de volta na tela
  end;

  if not FileExists(Arq) then
    ShowMessage('Não foi possível gravar ' + Arq);
end;

{ ---------------------------------------------------------------------------
  Menu do botao direito
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.miAbrirClick(Sender: TObject);
var
  Cod: Integer;
begin
  Cod := SOLICodDaLinha(Grid.FocusedCell.Row);
  if Cod > 0 then
    fPrincipal.AbrirCadastro(Cod)
  else
    ShowMessage('Selecione um processo na grid.');
end;

procedure TfConsultaGeral.miCopiarClick(Sender: TObject);
var
  F: TTMSFNCDataGridCellCoord;
begin
  F := Grid.FocusedCell;
  if (F.Row >= 1) and (F.Column >= 0) then
    Clipboard.AsText := Grid.Strings[F.Column, F.Row];
end;

{ ---------------------------------------------------------------------------
  Painel "Modelo de Grid" (advPTemplantesGrid do SGI): codigo, descricao,
  ativo e a lista dupla - disponiveis a esquerda, colunas do modelo na ordem
  a direita. Incluir / Alterar grava em SGIGridTemplate e
  SGIGridColunaTemplate do mesmo jeito que o bIncTGClick do SGI: ao alterar,
  marca tudo com 99 e reativa (1) as que ficaram, com o novo indice.
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.sbModeloGridClick(Sender: TObject);
begin
  pnlFiltro.Visible := False;
  advPTemplantesGrid.Visible := not advPTemplantesGrid.Visible;
  if advPTemplantesGrid.Visible then
  begin
    CarregarPainelModelo(ModeloAtual);
    PosicionarAbaixo(advPTemplantesGrid, sbModeloGrid);
  end;
end;

procedure TfConsultaGeral.CarregarPainelModelo(ATemplate: Integer);
var
  Todas, DoModelo: TArray<TColunaGrid>;
  C: TColunaGrid;
  Usadas: TList<Integer>;
  Q: TFDQuery;

  function Rotulo(const AC: TColunaGrid): string;
  begin
    if AC.CampoAdicional > 0 then
      Result := AC.Desc + '  ' + Char($2605)     // estrela: campo adicional
    else
      Result := AC.Desc;
  end;

begin
  lstTGDisp.Items.Clear;
  lstTGSel.Items.Clear;
  eTGCod.Clear;
  eTGDes.Clear;
  ckTGAtivo.Checked := True;

  { Combo com TODOS os modelos gravados, inclusive inativos (para poder
    reativar). No SGI a escolha e' pelo campo Codigo com pesquisa
    (TNewEditPsqFD + eCodExit); aqui o Codigo tambem carrega ao sair, e o
    combo faz o papel da pesquisa. }
  FCarregandoModelo := True;
  try
    cbTGModelo.Items.Clear;
    cbTGModelo.Items.AddObject('(novo modelo)', TObject(NativeInt(0)));
    Q := dmDados.Abrir('select SGIGridTemplateCod, SGIGridTemplateDesc, SGIGridTemplateAtivo ' +
      'from SGIGridTemplate where SGIGridTemplateModulo = 2 order by SGIGridTemplateDesc', []);
    try
      while not Q.Eof do
      begin
        cbTGModelo.Items.AddObject(Q.Fields[1].AsString +
          IfThen(Q.Fields[2].AsInteger = 1, '', '  (inativo)'),
          TObject(NativeInt(Q.Fields[0].AsInteger)));
        Q.Next;
      end;
    finally
      Q.Free;
    end;
    cbTGModelo.ItemIndex := 0;
    for var K := 0 to cbTGModelo.Items.Count - 1 do
      if NativeInt(cbTGModelo.Items.Objects[K]) = ATemplate then
        cbTGModelo.ItemIndex := K;
  finally
    FCarregandoModelo := False;
  end;

  Todas := CarregarCatalogo;
  if (ATemplate > 0) and (cbTGModelo.ItemIndex <= 0) then
  begin
    ShowMessage(Format('O modelo %d não existe.', [ATemplate]));
    ATemplate := 0;
  end;
  FModeloNoPainel := ATemplate;
  if ATemplate > 0 then
  begin
    eTGCod.Text := IntToStr(ATemplate);
    Q := dmDados.Abrir('select SGIGridTemplateDesc, SGIGridTemplateAtivo from SGIGridTemplate ' +
      'where SGIGridTemplateCod = ?', [ATemplate]);
    try
      eTGDes.Text := Q.Fields[0].AsString;
      ckTGAtivo.Checked := Q.Fields[1].AsInteger = 1;
    finally
      Q.Free;
    end;
    DoModelo := CarregarColunasDoModelo(ATemplate);
  end
  else
    SetLength(DoModelo, 0);   // novo modelo comeca vazio

  Usadas := TList<Integer>.Create;
  try
    for C in DoModelo do
    begin
      lstTGSel.Items.AddObject(Rotulo(C), TObject(NativeInt(C.Cod)));
      Usadas.Add(C.Cod);
    end;
    for C in Todas do
      if not Usadas.Contains(C.Cod) then
        lstTGDisp.Items.AddObject(Rotulo(C), TObject(NativeInt(C.Cod)));
  finally
    Usadas.Free;
  end;
end;

procedure TfConsultaGeral.MoverItem(ADe, APara: TListBox; ATodos: Boolean);
var
  I: Integer;
begin
  for I := ADe.Items.Count - 1 downto 0 do
    if ATodos or ADe.Selected[I] then
    begin
      APara.Items.AddObject(ADe.Items[I], ADe.Items.Objects[I]);
      ADe.Items.Delete(I);
    end;
end;

procedure TfConsultaGeral.btnTGAddClick(Sender: TObject);
begin
  MoverItem(lstTGDisp, lstTGSel, False);
end;

procedure TfConsultaGeral.btnTGAddTodosClick(Sender: TObject);
begin
  MoverItem(lstTGDisp, lstTGSel, True);
end;

procedure TfConsultaGeral.btnTGRemClick(Sender: TObject);
begin
  MoverItem(lstTGSel, lstTGDisp, False);
end;

procedure TfConsultaGeral.btnTGRemTodosClick(Sender: TObject);
begin
  MoverItem(lstTGSel, lstTGDisp, True);
end;

procedure TfConsultaGeral.btnTGSobeClick(Sender: TObject);
var
  I: Integer;
begin
  I := lstTGSel.ItemIndex;
  if I > 0 then
  begin
    lstTGSel.Items.Exchange(I, I - 1);
    lstTGSel.ItemIndex := I - 1;
  end;
end;

procedure TfConsultaGeral.btnTGDesceClick(Sender: TObject);
var
  I: Integer;
begin
  I := lstTGSel.ItemIndex;
  if (I >= 0) and (I < lstTGSel.Items.Count - 1) then
  begin
    lstTGSel.Items.Exchange(I, I + 1);
    lstTGSel.ItemIndex := I + 1;
  end;
end;

{ Digitou o codigo e saiu do campo (ou Enter): carrega o modelo para alterar,
  como o eCodExit do SGI. }
procedure TfConsultaGeral.eTGCodExit(Sender: TObject);
var
  Cod: Integer;
begin
  Cod := StrToIntDef(Trim(eTGCod.Text), 0);
  if (Cod > 0) and (Cod <> FModeloNoPainel) then
    CarregarPainelModelo(Cod);
end;

procedure TfConsultaGeral.eTGCodKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    eTGCodExit(Sender);
  end;
end;

procedure TfConsultaGeral.cbTGModeloChange(Sender: TObject);
begin
  if FCarregandoModelo or (cbTGModelo.ItemIndex < 0) then
    Exit;
  CarregarPainelModelo(NativeInt(cbTGModelo.Items.Objects[cbTGModelo.ItemIndex]));
end;

procedure TfConsultaGeral.bTGNovoClick(Sender: TObject);
begin
  CarregarPainelModelo(0);
  eTGDes.SetFocus;
end;

procedure TfConsultaGeral.bIncTGClick(Sender: TObject);
var
  Cod, I: Integer;
  Q: TFDQuery;
begin
  if Trim(eTGDes.Text) = '' then
  begin
    ShowMessage('Descrição é obrigatório!!!');
    if eTGDes.CanFocus then eTGDes.SetFocus;
    Exit;
  end;
  if lstTGSel.Items.Count = 0 then
  begin
    ShowMessage('Passe pelo menos uma coluna para o modelo.');
    Exit;
  end;
  if Application.MessageBox('Gravar o modelo de grid?', 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;

  Cod := FModeloNoPainel;     // o que esta' carregado (0 = novo)
  dmDados.Conexao.StartTransaction;
  try
    if Cod = 0 then
    begin
      dmDados.Executar('insert into SGIGridTemplate (SGIGridTemplateDesc, SGIGridTemplateAtivo, ' +
        'SGIGridTemplateModulo) values (?, ?, 2)', [Trim(eTGDes.Text), Ord(ckTGAtivo.Checked)]);
      Q := dmDados.Abrir('select last_insert_rowid()', []);
      try
        Cod := Q.Fields[0].AsInteger;
      finally
        Q.Free;
      end;
    end
    else
    begin
      dmDados.Executar('update SGIGridTemplate set SGIGridTemplateDesc = ?, SGIGridTemplateAtivo = ? ' +
        'where SGIGridTemplateCod = ?', [Trim(eTGDes.Text), Ord(ckTGAtivo.Checked), Cod]);
      dmDados.Executar('update SGIGridColunaTemplate set SGIGridColunaTemplateAtivo = 99 ' +
        'where SGIGridTemplateCod = ?', [Cod]);
    end;

    for I := 0 to lstTGSel.Items.Count - 1 do
      dmDados.Executar(
        'insert into SGIGridColunaTemplate (SGIGridTemplateCod, SGIGridColunaCod, ' +
        '  SGIGridColunaTemplateIndex, SGIGridColunaTemplateAtivo) values (?, ?, ?, 1) ' +
        'on conflict (SGIGridTemplateCod, SGIGridColunaCod) do update set ' +
        '  SGIGridColunaTemplateIndex = excluded.SGIGridColunaTemplateIndex, ' +
        '  SGIGridColunaTemplateAtivo = 1',
        [Cod, NativeInt(lstTGSel.Items.Objects[I]), I]);
    dmDados.Conexao.Commit;
  except
    dmDados.Conexao.Rollback;
    raise;
  end;

  { So' depois do COMMIT: recarrega o combo no modelo gravado e pesquisa. }
  CarregarModelos(cbTemplate, Cod);
  CarregarPainelModelo(Cod);  // combo do painel com o nome novo
  Pesquisar;
end;

procedure TfConsultaGeral.bTGExcluirClick(Sender: TObject);
var
  Cod: Integer;
begin
  Cod := FModeloNoPainel;
  if Cod = 0 then
    Exit;
  if Application.MessageBox(PChar('Excluir o modelo "' + eTGDes.Text + '"?'), 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;
  dmDados.Executar('delete from SGIGridColunaTemplate where SGIGridTemplateCod = ?', [Cod]);
  dmDados.Executar('delete from SGIGridTemplate where SGIGridTemplateCod = ?', [Cod]);
  CarregarModelos(cbTemplate, 0);
  CarregarPainelModelo(0);
  Pesquisar;
end;

procedure TfConsultaGeral.bTGFecharClick(Sender: TObject);
begin
  advPTemplantesGrid.Visible := False;
end;

end.
