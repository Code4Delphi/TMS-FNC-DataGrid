unit uConsultaGeral;

{ ----------------------------------------------------------------------------
  CONSULTA GERAL ("Pesquisar") - exemplo no padrao do uConsultaSGI do SGI.

  O que esta tela mostra sobre a TTMSFNCDataGrid:

  1. Montagem pelo configurador: TSGIGrid.Apply(grid, perfil, linhas,
     [TSGIGrid.Col(...)]) - fonte, altura de linha calibrada pela resolucao,
     cores do tema, zebrado, selecao por linha, filtro no cabecalho em PT-BR
     e ordenacao, tudo de uma vez. Nenhuma cor fica no .dfm.
  2. Moldura da grid (PintarMolduraGrid): o Apply nao pinta o fundo livre nem
     as barras do cabecalho/rodape.
  3. Cor da FONTE da linha inteira pela situacao do processo
     (TSGIGrid.CorDaSituacao) - laranja Web, roxo Suspenso, azul Concluido,
     vermelho Cancelado/Em atraso, verde A vencer.
  4. Etiqueta colorida (chip) no lugar do texto nas colunas Situacao e Dias
     na base: OnBeforeDrawCell tira o texto, OnAfterDrawCell desenha.
  5. Coluna de checkbox com "marcar todos" no cabecalho.
  6. Numero e data guardados como valor (FormatarColuna + Floats): ordenacao
     e filtro tratam como numero/data, a tela mostra formatado.
  7. Template de colunas (Normal / Compacto) escondendo colunas.
  8. Resumo por situacao no rodape, clicavel para filtrar.
  9. Menu do botao direito: agrupar por mensalista, abrir, copiar.
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.UITypes, System.Types, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons, Vcl.Menus,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCCustomGrid, VCL.TMSFNCDataGrid,
  VCL.TMSFNCTabSet, VCL.TMSFNCPageControl, System.Rtti, VCL.TMSFNCDataGridConditionalFormatting;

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
    sbExportar: TSpeedButton;
    sbLimparFiltro: TSpeedButton;
    sbPesquisar: TSpeedButton;
    { Conteudo das sub-abas: cada painel vai para dentro de uma pagina do
      TTMSFNCPageControl criado em runtime (CriarAbas). }
    pnAbaDados: TPanel;
    Grid: TTMSFNCDataGrid;
    pnRodape: TPanel;
    lbTotal: TLabel;
    pnResumo: TPanel;
    pmGrid: TPopupMenu;
    miAbrir: TMenuItem;
    miSep1: TMenuItem;
    miAgrupar: TMenuItem;
    miDesagrupar: TMenuItem;
    miSep2: TMenuItem;
    miCopiar: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure sbPesquisarClick(Sender: TObject);
    procedure sbLimparFiltroClick(Sender: TObject);
    procedure sbExportarClick(Sender: TObject);
    procedure cbFiltroPorChange(Sender: TObject);
    procedure cbTemplateChange(Sender: TObject);
    procedure FiltroChange(Sender: TObject);
    procedure edBuscaKeyPress(Sender: TObject; var Key: Char);
    procedure miAbrirClick(Sender: TObject);
    procedure miAgruparClick(Sender: TObject);
    procedure miDesagruparClick(Sender: TObject);
    procedure miCopiarClick(Sender: TObject);
    procedure GridBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
    procedure GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell);
    procedure GridCellDblClick(Sender: TObject; AColumn, ARow: Integer);
  private
    FCarregou: Boolean;
    pcSub: TTMSFNCPageControl;                  // Dados / Logs WEB - BI / Importacao
    FFiltroSit: string;                         // '' = todas
    FContagem: TDictionary<string, Integer>;    // situacao -> qtd
    procedure CarregarCombos;
    procedure ConfigurarGrid;
    procedure AplicarTemplate;
    procedure MontarResumo;
    procedure ResumoClick(Sender: TObject);
    function SOLICodDaLinha(ARow: Integer): Integer;
  public
    procedure Pesquisar;
    procedure AplicarTema;
  end;

implementation

{$R *.dfm}

uses
  System.Math, Vcl.Clipbrd, FireDAC.Comp.Client, Data.DB,
  uDM, uSGIGridConfig, uTemaExemplo, uPrincipal;

const
  { Indice de cada coluna. No SGI a consulta tem 150+ colunas e guarda os
    indices assim - nunca procure coluna pelo texto do cabecalho. }
  COL_ID          = 0;
  COL_SEL         = 1;
  COL_SUBPRODUTO  = 2;
  COL_MENSALISTA  = 3;
  COL_CREDOR      = 4;
  COL_RESPONSAVEL = 5;
  COL_PRIORIDADE  = 6;
  COL_SITUACAO    = 7;
  COL_DEVEDOR     = 8;
  COL_CPF         = 9;
  COL_TELEFONES   = 10;
  COL_CONTRATO    = 11;
  COL_PROTOCOLO   = 12;
  COL_ENDERECO    = 13;
  COL_CIDADE      = 14;
  COL_MATRICULA   = 15;
  COL_VDECLARADO  = 16;
  COL_VATRASO     = 17;
  COL_DIASATRASO  = 18;
  COL_LANCAMENTO  = 19;
  COL_PRAZO       = 20;
  COL_FASE        = 21;
  COL_DIASBASE    = 22;
  COL_ULTANDA     = 23;
  COL_CUSTAS      = 24;

  { Resumo do rodape: situacao (texto da regra) / rotulo do SGI / simbolo. }
  RESUMO_SIT: array[0..6] of string = ('Em Atraso', 'A Vencer', 'Em Dia',
    'Suspenso', 'Cancelado', 'Concluído', 'Web');
  RESUMO_ROT: array[0..6] of string = ('Em atraso', 'Vence hoje', 'A vencer',
    'Suspenso', 'Cancelado', 'Concluído', 'Web');
  RESUMO_SIMB: array[0..6] of Word = ($26A0, $25CB, $2713, $25B2, $2296, $2714, $2295);

  FILTROS: array[0..5] of string = ('Por Mutuário', 'Por CPF/CNPJ', 'Por Contrato',
    'Por Protocolo', 'Por Matrícula', 'Por ID');

{ --------------------------------------------------------------------------- }

procedure TfConsultaGeral.FormCreate(Sender: TObject);
var
  S: string;
begin
  FContagem := TDictionary<string, Integer>.Create;

  cbFiltroPor.Items.Clear;
  for S in FILTROS do
    cbFiltroPor.Items.Add(S);
  cbFiltroPor.ItemIndex := 0;
  lbBusca.Caption := cbFiltroPor.Text;

  cbTemplate.Items.CommaText := '"Normal (todos campos)","Compacto (principais campos)"';
  cbTemplate.ItemIndex := 0;

  ConfigurarBotaoIcone(sbExportar, ICO_EXPORTAR, $00347CF5);      // laranja
  ConfigurarBotaoIcone(sbLimparFiltro, ICO_FILTRO, $0016C7F5);    // amarelo
  ConfigurarBotaoIcone(sbPesquisar, ICO_PESQUISAR, COR_ICONE);    // azul

  { Sub-abas como no SGI. So' a primeira tem conteudo no exemplo. }
  pcSub := CriarAbas(Self, Self, [Aba(ICO_PESQUISAR, 'Dados'),
    Aba(ICO_GRAFICO, 'Logs WEB - BI', COR_VERDE),
    Aba(ICO_DOWNLOAD, 'Importação Custa(s)', COR_LARANJA)],
    [pnAbaDados, nil, nil]);

  CarregarCombos;
  PintarTela(Self);
  ConfigurarGrid;
end;

procedure TfConsultaGeral.FormDestroy(Sender: TObject);
begin
  FContagem.Free;
end;

procedure TfConsultaGeral.FormShow(Sender: TObject);
begin
  if not FCarregou then
  begin
    FCarregou := True;
    Pesquisar;
  end;
end;

procedure TfConsultaGeral.CarregarCombos;

  procedure Carregar(ACombo: TComboBox; const ASQL, ATodos: string);
  var
    Q: TFDQuery;
  begin
    ACombo.Items.Clear;
    ACombo.Items.AddObject(ATodos, TObject(NativeInt(0)));
    Q := dmDados.Abrir(ASQL, []);
    try
      while not Q.Eof do
      begin
        ACombo.Items.AddObject(Q.Fields[1].AsString,
          TObject(NativeInt(Q.Fields[0].AsInteger)));
        Q.Next;
      end;
    finally
      Q.Free;
    end;
    ACombo.ItemIndex := 0;
  end;

begin
  Carregar(cbMensalista, 'select CLICod, CLINome from CLI order by CLINome', '');
  Carregar(cbSubProduto, 'select IPROCod, IPRODesc || ''  ['' || ' +
    '(select count(*) from SOLI s where s.IPROCod = IPRO.IPROCod) || '']'' ' +
    'from IPRO order by IPRODesc', '(Todos)');
  Carregar(cbAtribuido, 'select OPECod, OPENome from OPE order by OPENome', '');
end;

{ ---------------------------------------------------------------------------
  Montagem da grid. Chamado a cada pesquisa (o Apply limpa a grid), igual ao
  CarregarModeloDeGrid do SGI.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.ConfigurarGrid;
var
  I: Integer;
begin
  TSGIGrid.Apply(Grid, gpDefault, 0, [
    TSGIGrid.Col('ID',                    70, caLeft, True),   // COL_ID
    TSGIGrid.Col('Selecionar',            70, caCenter),       // COL_SEL
    TSGIGrid.Col('Sub Produto',          110),
    TSGIGrid.Col('Mensalista',           110),
    TSGIGrid.Col('Credor',               300),
    TSGIGrid.Col('Tarefa / Responsável', 150),
    TSGIGrid.Col('Prioridade',            80, caCenter),
    TSGIGrid.Col('Situação',             110, caCenter),       // COL_SITUACAO
    TSGIGrid.Col('Devedor',              240),
    TSGIGrid.Col('CPF/CNPJ',             130, caLeft,   True),
    TSGIGrid.Col('Telefones',            200),
    TSGIGrid.Col('Contrato(s)',          110, caLeft,   True),
    TSGIGrid.Col('Protocolo',             90, caLeft,   True),
    TSGIGrid.Col('Endereço Imóvel',      260),
    TSGIGrid.Col('Cidade/UF',            130),
    TSGIGrid.Col('Matrícula',             80, caLeft,   True),
    TSGIGrid.Col('V. Declarado',         110, caRight,  True),
    TSGIGrid.Col('V. Atraso',            100, caRight,  True),
    TSGIGrid.Col('Qtd dias em atraso',    90, caCenter, True),
    TSGIGrid.Col('Dt do lançamento',     100, caCenter),
    TSGIGrid.Col('Prazo',                 90, caCenter),
    TSGIGrid.Col('Fase',                 150),
    TSGIGrid.Col('Dias na base',          95, caCenter),       // COL_DIASBASE
    TSGIGrid.Col('Último andamento',     260),
    TSGIGrid.Col('Custas em aberto',     110, caRight,  True)
  ], [goColumnSizing]);

  { O Apply recebe o alinhamento mas quem grava na coluna e' este helper.
    (Normal + Band: sem o Band o alinhamento alterna de linha em linha.) }
  TSGIGrid.SetColumnAligns(Grid, [COL_SEL, COL_SITUACAO, COL_PRIORIDADE,
    COL_DIASATRASO, COL_LANCAMENTO, COL_PRAZO, COL_DIASBASE], caCenter);
  TSGIGrid.SetColumnAligns(Grid, [COL_VDECLARADO, COL_VATRASO, COL_CUSTAS], caRight);

  { Valor guardado como numero / data, mostrado formatado. Assim ordenar por
    "V. Atraso" ordena por valor, e nao como texto ("9" > "10"). }
  for I in [COL_VDECLARADO, COL_VATRASO, COL_CUSTAS] do
    FormatarColuna(Grid, I, gdftFloat, '#,##0.00');
  for I in [COL_LANCAMENTO, COL_PRAZO] do
    FormatarColuna(Grid, I, gdftDate, 'dd/mm/yyyy');

  { Fonte da linha selecionada igual a da normal (senao corta a linha). }
  TSGIGrid.IgualarFonteSelecao(Grid);
  PintarMolduraGrid(Grid);
  AplicarTemplate;
end;

{ Template "Compacto": esconde colunas. No SGI os templates vem do banco
  (SGIGridColuna); aqui sao dois fixos. }
procedure TfConsultaGeral.AplicarTemplate;
var
  I: Integer;
  Compacto: Boolean;
begin
  Compacto := cbTemplate.ItemIndex = 1;
  for I := 0 to Grid.ColumnCount - 1 do
    Grid.Columns[I].Visible := not (Compacto and (I in [COL_TELEFONES,
      COL_PROTOCOLO, COL_ENDERECO, COL_CIDADE, COL_MATRICULA, COL_DIASATRASO,
      COL_LANCAMENTO, COL_ULTANDA, COL_CUSTAS]));
end;

procedure TfConsultaGeral.AplicarTema;
begin
  PintarTela(Self);
  ConfigurarBotaoIcone(sbExportar, ICO_EXPORTAR, $00347CF5);
  ConfigurarBotaoIcone(sbLimparFiltro, ICO_FILTRO, $0016C7F5);
  ConfigurarBotaoIcone(sbPesquisar, ICO_PESQUISAR, COR_ICONE);
  Pesquisar;   // recria a grid: cores das colunas, da fonte e do resumo
end;

{ ---------------------------------------------------------------------------
  Pesquisa. A situacao e' decidida em Delphi (TSGIGrid.SituacaoDoProcesso)
  e nao em SQL, para a cor e o texto sairem da MESMA regra - por isso o
  filtro de situacao e' aplicado aqui, ao preencher.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.Pesquisar;
const
  CAMPO_BUSCA: array[0..5] of string = ('Devedor', 'CPF', 'SOLIContrato',
    'SOLIProtocolo', 'SOLIMatricula', 'cast(SOLICod as text)');
var
  Q: TFDQuery;
  SQL, Busca, Sit: string;
  Params: TList<Variant>;
  Cod, R, C, QtdDias, Qtd: Integer;
  Cor: TColor;
  D: TDateTime;
begin
  Screen.Cursor := crHourGlass;
  Params := TList<Variant>.Create;
  try
    SQL := 'select * from vwConsultaGeral where 1 = 1';

    Cod := NativeInt(cbMensalista.Items.Objects[Max(cbMensalista.ItemIndex, 0)]);
    if Cod > 0 then
    begin
      SQL := SQL + ' and CLICod = ?';
      Params.Add(Cod);
    end;
    Cod := NativeInt(cbSubProduto.Items.Objects[Max(cbSubProduto.ItemIndex, 0)]);
    if Cod > 0 then
    begin
      SQL := SQL + ' and IPROCod = ?';
      Params.Add(Cod);
    end;
    Cod := NativeInt(cbAtribuido.Items.Objects[Max(cbAtribuido.ItemIndex, 0)]);
    if Cod > 0 then
    begin
      SQL := SQL + ' and OPECod = ?';
      Params.Add(Cod);
    end;

    Busca := Trim(edBusca.Text);
    if Busca <> '' then
    begin
      SQL := SQL + ' and ' + CAMPO_BUSCA[Max(cbFiltroPor.ItemIndex, 0)] + ' like ?';
      Params.Add('%' + Busca + '%');
    end;
    SQL := SQL + ' order by SOLICod desc';

    Q := dmDados.Abrir(SQL, Params.ToArray);
    try
      Grid.Ungroup;      // o agrupamento anterior nao pode sobrar
      ConfigurarGrid;
      FContagem.Clear;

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
            situacao (clique no resumo) so' decide o que entra na grid. }
          if FContagem.TryGetValue(Sit, Qtd) then
            FContagem[Sit] := Qtd + 1
          else
            FContagem.Add(Sit, 1);

          if (FFiltroSit <> '') and (Sit <> FFiltroSit) then
          begin
            Q.Next;
            Continue;
          end;

          Inc(R);
          Grid.Cells[COL_ID, R]          := Q.FieldByName('SOLICod').AsInteger;  // numero: ordena 9 < 10
          Grid.AddCheckBox(COL_SEL, R, False);
          Grid.Cells[COL_SUBPRODUTO, R]  := Q.FieldByName('SubProduto').AsString;
          Grid.Cells[COL_MENSALISTA, R]  := Q.FieldByName('Mensalista').AsString;
          Grid.Cells[COL_CREDOR, R]      := Q.FieldByName('Credor').AsString;
          Grid.Cells[COL_RESPONSAVEL, R] := Q.FieldByName('Responsavel').AsString;
          Grid.Cells[COL_PRIORIDADE, R]  := Q.FieldByName('Prioridade').AsString;
          Grid.Cells[COL_SITUACAO, R]    := Sit;
          Grid.Cells[COL_DEVEDOR, R]     := Q.FieldByName('Devedor').AsString;
          Grid.Cells[COL_CPF, R]         := Q.FieldByName('CPF').AsString;
          Grid.Cells[COL_TELEFONES, R]   := Q.FieldByName('Telefones').AsString;
          Grid.Cells[COL_CONTRATO, R]    := Q.FieldByName('SOLIContrato').AsString;
          Grid.Cells[COL_PROTOCOLO, R]   := Q.FieldByName('SOLIProtocolo').AsString;
          Grid.Cells[COL_ENDERECO, R]    := Q.FieldByName('EnderecoImovel').AsString;
          Grid.Cells[COL_CIDADE, R]      := Q.FieldByName('CidadeUF').AsString;
          Grid.Cells[COL_MATRICULA, R]   := Q.FieldByName('SOLIMatricula').AsString;
          Grid.Floats[COL_VDECLARADO, R] := CampoFloat(Q.FieldByName('SOLIValorDeclarado'));
          Grid.Floats[COL_VATRASO, R]    := CampoFloat(Q.FieldByName('SOLIValorAtraso'));
          Grid.Cells[COL_DIASATRASO, R]  := Q.FieldByName('SOLIDiasAtraso').AsInteger;
          D := CampoData(Q.FieldByName('SOLIDataLancamento'));
          if D > 0 then Grid.Floats[COL_LANCAMENTO, R] := D;
          D := CampoData(Q.FieldByName('SOLIPrazo'));
          if D > 0 then Grid.Floats[COL_PRAZO, R] := D;
          Grid.Cells[COL_FASE, R]        := Q.FieldByName('Fase').AsString;
          Grid.Cells[COL_DIASBASE, R]    := CampoInt(Q.FieldByName('DiasNaBase'));
          Grid.Cells[COL_ULTANDA, R]     := Q.FieldByName('UltimoAndamento').AsString;
          Grid.Floats[COL_CUSTAS, R]     := CampoFloat(Q.FieldByName('CustasEmAberto'));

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

      { Largura pelo conteudo, FORA do BeginUpdate. O Apply (goAutoSizeColumns)
        mediu so' o cabecalho, com a grid vazia; aqui mede os dados. As
        colunas de etiqueta tem um minimo, senao o chip corta ("Em Atras").
        ColumnWidths e' pixel fisico: o minimo vai pela escala do monitor. }
      Grid.AutoSizeColumns(gamAllCells, 12);
      Grid.Columns[COL_SITUACAO].Width :=
        Max(Grid.Columns[COL_SITUACAO].Width, MulDiv(135, Grid.CurrentPPI, 96));
      Grid.Columns[COL_DIASBASE].Width :=
        Max(Grid.Columns[COL_DIASBASE].Width, MulDiv(100, Grid.CurrentPPI, 96));

      MontarResumo;
      if FFiltroSit = '' then
        lbTotal.Caption := Format('%d processo(s)', [R])
      else
        lbTotal.Caption := Format('%d processo(s) - só %s', [R, FFiltroSit]);
    finally
      Q.Free;
    end;
  finally
    Params.Free;
    Screen.Cursor := crDefault;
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
  Chips: o Before tira o texto da celula, o After desenha a etiqueta.
  Linha 0 e' o cabecalho; linha de grupo (agrupado) nao tem situacao valida e
  o DesenharChip* devolve False sem desenhar.
  --------------------------------------------------------------------------- }
procedure TfConsultaGeral.GridBeforeDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
var
  Txt: string;
begin
  if ACell.Row <= 0 then
    Exit;
  if (ACell.Column = COL_SITUACAO) or (ACell.Column = COL_DIASBASE) then
  begin
    Txt := Grid.Strings[ACell.Column, ACell.Row];
    if (ACell.Column = COL_SITUACAO) and (TSGIGrid.CorDoChipSituacao(Txt) = clNone) then
      Exit;
    if (ACell.Column = COL_DIASBASE) and (StrToIntDef(Trim(Txt), -1) < 0) then
      Exit;
    ACell.DrawElements := ACell.DrawElements - [gcdText];
  end;
end;

procedure TfConsultaGeral.GridAfterDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
begin
  if ACell.Row <= 0 then
    Exit;
  if ACell.Column = COL_SITUACAO then
    TSGIGrid.DesenharChipSituacao(AGraphics, ACell.Rect,
      Grid.Strings[ACell.Column, ACell.Row])
  else if ACell.Column = COL_DIASBASE then
    TSGIGrid.DesenharChipDias(AGraphics, ACell.Rect,
      Grid.Strings[ACell.Column, ACell.Row]);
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
  Barra de filtros
  --------------------------------------------------------------------------- }

procedure TfConsultaGeral.sbPesquisarClick(Sender: TObject);
begin
  Pesquisar;
end;

procedure TfConsultaGeral.sbLimparFiltroClick(Sender: TObject);
begin
  cbMensalista.ItemIndex := 0;
  cbSubProduto.ItemIndex := 0;
  cbAtribuido.ItemIndex := 0;
  edBusca.Clear;
  FFiltroSit := '';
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
  AplicarTemplate;
end;

procedure TfConsultaGeral.edBuscaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    Pesquisar;
  end;
end;

{ Exporta o que esta' na grid (linhas visiveis depois do filtro, colunas
  visiveis) para CSV na pasta Downloads. No SGI o botao gera Excel pelo
  TTMSFNCDataGridExcelIO / FlexCel; CSV basta para o exemplo. }
procedure TfConsultaGeral.sbExportarClick(Sender: TObject);
var
  SL: TStringList;
  Linha: TStringBuilder;
  R, C: Integer;
  Arq: string;

  function Campo(const S: string): string;
  begin
    Result := '"' + StringReplace(S, '"', '""', [rfReplaceAll]) + '"';
  end;

begin
  SL := TStringList.Create;
  Linha := TStringBuilder.Create;
  try
    for C := 0 to Grid.ColumnCount - 1 do
      if Grid.Columns[C].Visible and (C <> COL_SEL) then
        Linha.Append(Campo(Grid.Columns[C].Header)).Append(';');
    SL.Add(Linha.ToString);
    for R := 1 to Grid.RowCount - 1 do
    begin
      if not Grid.IsRowVisible(R) or not Grid.IsRowNormal(R) then
        Continue;                 // filtrada, ou cabecalho/resumo de grupo
      Linha.Clear;
      for C := 0 to Grid.ColumnCount - 1 do
        if Grid.Columns[C].Visible and (C <> COL_SEL) then
          Linha.Append(Campo(Grid.Strings[C, R])).Append(';');
      SL.Add(Linha.ToString);
    end;
    Arq := IncludeTrailingPathDelimiter(GetEnvironmentVariable('USERPROFILE')) +
      'Downloads\ConsultaGeral_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.csv';
    SL.SaveToFile(Arq, TEncoding.UTF8);
    if FileExists(Arq) then
      ShowMessage('Exportado para ' + Arq)
    else
      ShowMessage('Não foi possível gravar ' + Arq);
  finally
    Linha.Free;
    SL.Free;
  end;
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

procedure TfConsultaGeral.miAgruparClick(Sender: TObject);
begin
  Grid.Group(COL_MENSALISTA);
end;

procedure TfConsultaGeral.miDesagruparClick(Sender: TObject);
begin
  Grid.Ungroup;
end;

procedure TfConsultaGeral.miCopiarClick(Sender: TObject);
var
  F: TTMSFNCDataGridCellCoord;
begin
  F := Grid.FocusedCell;
  if (F.Row >= 1) and (F.Column >= 0) then
    Clipboard.AsText := Grid.Strings[F.Column, F.Row];
end;

end.
