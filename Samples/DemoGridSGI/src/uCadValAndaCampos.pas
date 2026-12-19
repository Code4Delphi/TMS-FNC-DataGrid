unit uCadValAndaCampos;

{ ----------------------------------------------------------------------------
  CAMPOS ADICIONAIS - copia enxuta da tela "Campos por andamento"
  (uCadValAndaCampos) do SGI, com os mesmos nomes de tabela e de componente.

  Campo novo NAO vira coluna na SOLI: o cadastro e' uma linha em
  SGIValAndaCampos e o valor de cada processo vai para SGISOLIValAndaDado
  (Tipo 2 lista, 3 data, 4 texto). Sem coluna, sem componente na tela, sem
  SQL escrito a mao - campo novo vira cadastro.

  No exemplo:
    - escopo e' sempre "por processo" (um valor por processo);
    - ao incluir, o campo tambem entra no catalogo da consulta
      (SGIGridColuna, NomeCampoNoSQL = CAMPO_<cod>), entao ja pode ser posto
      num modelo de grid e aparece na aba "Campos adicionais" do cadastro;
    - excluir = desmarcar Ativo (o valor gravado continua no banco);
    - ficam de fora o que no SGI depende de andamento (Objeto, SQL Update,
      Faixas, documento e os vinculos com andamentos).
  ---------------------------------------------------------------------------- }

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCCustomGrid, VCL.TMSFNCDataGrid;

type
  TfCadValAndaCampos = class(TForm)
    pnlEdicao: TPanel;
    lblRotulo: TLabel;
    eRotulo: TEdit;
    lblTipo: TLabel;
    cbTipo: TComboBox;
    lblEscopo: TLabel;
    cbEscopo: TComboBox;
    ckObrigatorio: TCheckBox;
    ckAtivo: TCheckBox;
    lblAjuda: TLabel;
    pnlBotoes: TPanel;
    btnIncluir: TButton;
    btnAlterar: TButton;
    btnLimpar: TButton;
    btnFechar: TButton;
    stbRodape: TStatusBar;
    pnlOpcoes: TPanel;
    lblOpcoes: TLabel;
    eOpcao: TEdit;
    eOpcaoCor: TEdit;
    btnOpcaoIncluir: TButton;
    btnOpcaoExcluir: TButton;
    grdOpcoes: TTMSFNCDataGrid;
    grdCampos: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbTipoChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnOpcaoIncluirClick(Sender: TObject);
    procedure btnOpcaoExcluirClick(Sender: TObject);
    procedure grdCamposCellClick(Sender: TObject; AColumn, ARow: Integer);
    procedure grdOpcoesBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
    procedure grdOpcoesAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics;
      ACell: TTMSFNCDataGridCell);
  private
    FCodigoEmEdicao: Integer;
    FCarregou: Boolean;
    procedure ConfigurarGrids;
    procedure CarregarGrid;
    procedure CarregarOpcoes;
    procedure PrepararNovo;
    procedure Editar(ACod: Integer);
    function TipoSelecionado: Integer;
    function Validar: Boolean;
    procedure Rodape(const ATexto: string);
  public
    procedure AplicarTema;
  end;

implementation

{$R *.dfm}

uses
  System.Math, System.StrUtils, FireDAC.Comp.Client, uDM, uSGIGridConfig, uTemaExemplo,
  uModeloGrid, uPrincipal;

const
  TIPO_LISTA = 2;
  TIPO_DATA  = 3;
  TIPO_TEXTO = 4;
  OBJETO_DO_TIPO: array[TIPO_LISTA..TIPO_TEXTO] of string = ('LISTA', 'DATA', 'TEXTO');
  NOME_DO_TIPO: array[TIPO_LISTA..TIPO_TEXTO] of string = ('Lista de opções', 'Data', 'Texto');

  OPC_COR = 2;   // coluna da cor na grdOpcoes

procedure TfCadValAndaCampos.FormCreate(Sender: TObject);
begin
  cbTipo.Items.Clear;
  cbTipo.Items.AddObject(NOME_DO_TIPO[TIPO_LISTA], TObject(NativeInt(TIPO_LISTA)));
  cbTipo.Items.AddObject(NOME_DO_TIPO[TIPO_DATA], TObject(NativeInt(TIPO_DATA)));
  cbTipo.Items.AddObject(NOME_DO_TIPO[TIPO_TEXTO], TObject(NativeInt(TIPO_TEXTO)));
  cbEscopo.Items.Clear;
  cbEscopo.Items.Add('Por processo - o último vale');
  cbEscopo.ItemIndex := 0;
  cbEscopo.Enabled := False;   // no exemplo so' existe o escopo por processo
  PintarTela(Self);
  ConfigurarGrids;
end;

procedure TfCadValAndaCampos.FormShow(Sender: TObject);
begin
  if FCarregou then
    Exit;
  FCarregou := True;
  CarregarGrid;
  PrepararNovo;
end;

procedure TfCadValAndaCampos.AplicarTema;
begin
  PintarTela(Self);
  ConfigurarGrids;
  CarregarGrid;
  CarregarOpcoes;
end;

procedure TfCadValAndaCampos.ConfigurarGrids;
begin
  TSGIGrid.Apply(grdCampos, gpDefault, 1,
    [TSGIGrid.Col('Código',      70,  caRight, True),
     TSGIGrid.Col('Rótulo',      260, caLeft),
     TSGIGrid.Col('Tipo',        140, caLeft),
     TSGIGrid.Col('Escopo',      120, caLeft),
     TSGIGrid.Col('Obrigatório', 90,  caCenter),
     TSGIGrid.Col('Ativo',       60,  caCenter),
     TSGIGrid.Col('Processos',   90,  caRight, True)],
    [goColumnSizing]);
  TSGIGrid.SetColumnAligns(grdCampos, [0, 6], caRight);
  TSGIGrid.SetColumnAligns(grdCampos, [4, 5], caCenter);
  PintarMolduraGrid(grdCampos);

  TSGIGrid.Apply(grdOpcoes, gpDefault, 1,
    [TSGIGrid.Col('Código',    70,  caRight, True),
     TSGIGrid.Col('Descrição', 220, caLeft),
     TSGIGrid.Col('Cor',       90,  caCenter),
     TSGIGrid.Col('Ordem',     60,  caRight, True)],
    [goColumnSizing]);
  TSGIGrid.SetColumnAligns(grdOpcoes, [0, 3], caRight);
  TSGIGrid.SetColumnAligns(grdOpcoes, [OPC_COR], caCenter);
  PintarMolduraGrid(grdOpcoes);
end;

procedure TfCadValAndaCampos.Rodape(const ATexto: string);
begin
  stbRodape.SimpleText := ATexto;
end;

procedure TfCadValAndaCampos.CarregarGrid;
var
  Q: TFDQuery;
  R, Tipo: Integer;
begin
  Q := dmDados.Abrir(
    'select c.*, (select count(*) from SGISOLIValAndaDado d ' +
    '  where d.SGIValAndaCamposCod = c.SGIValAndaCamposCod) as Processos ' +
    'from SGIValAndaCampos c order by c.SGIValAndaCamposLabel', []);
  try
    grdCampos.BeginUpdate;
    try
      grdCampos.RowCount := Q.RecordCount + 1;
      R := 0;
      while not Q.Eof do
      begin
        Inc(R);
        Tipo := Q.FieldByName('SGIValAndaCamposTipo').AsInteger;
        grdCampos.Cells[0, R] := Q.FieldByName('SGIValAndaCamposCod').AsInteger;
        grdCampos.Cells[1, R] := Q.FieldByName('SGIValAndaCamposLabel').AsString;
        if (Tipo >= TIPO_LISTA) and (Tipo <= TIPO_TEXTO) then
          grdCampos.Cells[2, R] := NOME_DO_TIPO[Tipo];
        grdCampos.Cells[3, R] := 'Por processo';
        grdCampos.Cells[4, R] := IfThen(Q.FieldByName('SGIValAndaCamposObrigatorio').AsInteger = 1, 'Sim', '');
        grdCampos.Cells[5, R] := IfThen(Q.FieldByName('SGIValAndaCamposAtivo').AsInteger = 1, 'Sim', 'Não');
        grdCampos.Cells[6, R] := CampoInt(Q.FieldByName('Processos'));
        { Inativo em cinza: continua na lista, porque o valor gravado existe. }
        if Q.FieldByName('SGIValAndaCamposAtivo').AsInteger <> 1 then
          for var C := 0 to grdCampos.ColumnCount - 1 do
            grdCampos.FontColors[C, R] := clGray;
        Q.Next;
      end;
    finally
      grdCampos.EndUpdate;
    end;
    grdCampos.AutoSizeColumns(gamAllCells, 12);
    Rodape(Format('%d campo(s)', [R]));
  finally
    Q.Free;
  end;
end;

procedure TfCadValAndaCampos.CarregarOpcoes;
var
  Q: TFDQuery;
  R: Integer;
begin
  grdOpcoes.RowCount := 1;
  if FCodigoEmEdicao <= 0 then
    Exit;
  Q := dmDados.Abrir('select * from SGIValAndaCamposOpcao where SGIValAndaCamposCod = ? ' +
    'and SGIValAndaCamposOpcaoAtivo = 1 order by SGIValAndaCamposOpcaoOrdem', [FCodigoEmEdicao]);
  try
    grdOpcoes.BeginUpdate;
    try
      grdOpcoes.RowCount := Q.RecordCount + 1;
      R := 0;
      while not Q.Eof do
      begin
        Inc(R);
        grdOpcoes.Cells[0, R] := Q.FieldByName('SGIValAndaCamposOpcaoCod').AsInteger;
        grdOpcoes.Cells[1, R] := Q.FieldByName('SGIValAndaCamposOpcaoDesc').AsString;
        grdOpcoes.Cells[OPC_COR, R] := Q.FieldByName('SGIValAndaCamposOpcaoCor').AsString;
        grdOpcoes.Cells[3, R] := Q.FieldByName('SGIValAndaCamposOpcaoOrdem').AsInteger;
        Q.Next;
      end;
    finally
      grdOpcoes.EndUpdate;
    end;
  finally
    Q.Free;
  end;
end;

{ A coluna Cor mostra a etiqueta na propria cor - e' assim que a opcao vai
  aparecer na grid da consulta. }
procedure TfCadValAndaCampos.grdOpcoesBeforeDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell; var ACanDraw: Boolean);
begin
  if (ACell.Row > 0) and (ACell.Column = OPC_COR) and
     (TSGIGrid.CorDeHex(grdOpcoes.Strings[OPC_COR, ACell.Row]) <> clNone) then
    ACell.DrawElements := ACell.DrawElements - [gcdText];
end;

procedure TfCadValAndaCampos.grdOpcoesAfterDrawCell(Sender: TObject;
  AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
var
  Cor: TColor;
begin
  if (ACell.Row <= 0) or (ACell.Column <> OPC_COR) then
    Exit;
  Cor := TSGIGrid.CorDeHex(grdOpcoes.Strings[OPC_COR, ACell.Row]);
  if Cor <> clNone then
    TSGIGrid.DesenharBadge(AGraphics, ACell.Rect, grdOpcoes.Strings[OPC_COR, ACell.Row], Cor);
end;

function TfCadValAndaCampos.TipoSelecionado: Integer;
begin
  if cbTipo.ItemIndex < 0 then
    Result := 0
  else
    Result := NativeInt(cbTipo.Items.Objects[cbTipo.ItemIndex]);
end;

procedure TfCadValAndaCampos.PrepararNovo;
begin
  FCodigoEmEdicao := 0;
  eRotulo.Clear;
  cbTipo.ItemIndex := 0;
  ckObrigatorio.Checked := False;
  ckAtivo.Checked := True;
  btnIncluir.Enabled := True;
  btnAlterar.Enabled := False;
  CarregarOpcoes;
  cbTipoChange(nil);
  Rodape('Novo campo. Depois de incluir, cadastre as opções (se for lista).');
end;

procedure TfCadValAndaCampos.Editar(ACod: Integer);
var
  Q: TFDQuery;
  I: Integer;
begin
  Q := dmDados.Abrir('select * from SGIValAndaCampos where SGIValAndaCamposCod = ?', [ACod]);
  try
    if Q.IsEmpty then
      Exit;
    FCodigoEmEdicao := ACod;
    eRotulo.Text := Q.FieldByName('SGIValAndaCamposLabel').AsString;
    for I := 0 to cbTipo.Items.Count - 1 do
      if NativeInt(cbTipo.Items.Objects[I]) = Q.FieldByName('SGIValAndaCamposTipo').AsInteger then
        cbTipo.ItemIndex := I;
    ckObrigatorio.Checked := Q.FieldByName('SGIValAndaCamposObrigatorio').AsInteger = 1;
    ckAtivo.Checked := Q.FieldByName('SGIValAndaCamposAtivo').AsInteger = 1;
  finally
    Q.Free;
  end;
  btnIncluir.Enabled := False;
  btnAlterar.Enabled := True;
  CarregarOpcoes;
  cbTipoChange(nil);
  Rodape(Format('Editando o campo %d.', [ACod]));
end;

procedure TfCadValAndaCampos.grdCamposCellClick(Sender: TObject; AColumn, ARow: Integer);
begin
  if ARow >= 1 then
    Editar(StrToIntDef(grdCampos.Strings[0, ARow], 0));
end;

{ Opcoes so' fazem sentido para lista; o texto de ajuda diz onde o valor
  vai parar, como no SGI. }
procedure TfCadValAndaCampos.cbTipoChange(Sender: TObject);
var
  Lista: Boolean;
begin
  Lista := TipoSelecionado = TIPO_LISTA;
  eOpcao.Enabled := Lista and (FCodigoEmEdicao > 0);
  eOpcaoCor.Enabled := eOpcao.Enabled;
  btnOpcaoIncluir.Enabled := eOpcao.Enabled;
  btnOpcaoExcluir.Enabled := eOpcao.Enabled;
  case TipoSelecionado of
    TIPO_LISTA: lblAjuda.Caption := 'Lista: o processo grava a opção escolhida ' +
      '(SGISOLIValAndaDado.SGIValAndaCamposOpcaoCod). A cor da opção vira a etiqueta na grid.';
    TIPO_DATA: lblAjuda.Caption := 'Data: grava em SGISOLIValAndaDado.ValorData.';
  else
    lblAjuda.Caption := 'Texto: grava em SGISOLIValAndaDado.ValorTexto (até 500 caracteres).';
  end;
end;

function TfCadValAndaCampos.Validar: Boolean;
begin
  Result := False;
  if Trim(eRotulo.Text) = '' then
  begin
    ShowMessage('Rótulo é obrigatório!!!');
    if eRotulo.CanFocus then eRotulo.SetFocus;
    Exit;
  end;
  if TipoSelecionado = 0 then
  begin
    ShowMessage('Escolha o tipo.');
    Exit;
  end;
  Result := True;
end;

procedure TfCadValAndaCampos.btnIncluirClick(Sender: TObject);
var
  Cod: Integer;
  Q: TFDQuery;
begin
  if not Validar then
    Exit;
  if Application.MessageBox(PChar('Incluir o campo "' + Trim(eRotulo.Text) + '"?'), 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;

  dmDados.Conexao.StartTransaction;
  try
    dmDados.Executar('insert into SGIValAndaCampos (SGIValAndaCamposLabel, SGIValAndaCamposTipo, ' +
      'SGIValAndaCamposEscopo, SGIValAndaCamposObrigatorio, SGIValAndaCamposAtivo) values (?, ?, 1, ?, ?)',
      [Trim(eRotulo.Text), TipoSelecionado, Ord(ckObrigatorio.Checked), Ord(ckAtivo.Checked)]);
    Q := dmDados.Abrir('select last_insert_rowid()', []);
    try
      Cod := Q.Fields[0].AsInteger;
    finally
      Q.Free;
    end;
    { O campo entra no catalogo da consulta: ja' pode ir para um modelo. }
    dmDados.Executar('insert into SGIGridColuna (SGIGridColunaDesc, SGIGridColunaIndex, ' +
      'SGIGridColunaObjeto, SGIGridColunaNomeCampoNoSQL, SGIGridColunaModulo, SGIValAndaCamposCod) ' +
      'values (?, ?, ?, ?, 2, ?)',
      [Trim(eRotulo.Text), 100 + Cod, OBJETO_DO_TIPO[TipoSelecionado], 'CAMPO_' + IntToStr(Cod), Cod]);
    dmDados.Conexao.Commit;
  except
    dmDados.Conexao.Rollback;
    raise;
  end;

  { So' depois do COMMIT. }
  CarregarGrid;
  Editar(Cod);
  fPrincipal.AvisarCamposAlterados;
  if TipoSelecionado = TIPO_LISTA then
    Rodape('Campo incluído. Cadastre as opções da lista à direita.')
  else
    Rodape('Campo incluído. Já pode ser posto num modelo de grid.');
end;

procedure TfCadValAndaCampos.btnAlterarClick(Sender: TObject);
var
  Q: TFDQuery;
  TipoAntigo, Qtd: Integer;
begin
  if (FCodigoEmEdicao <= 0) or not Validar then
    Exit;

  { Trocar o tipo de um campo com valor gravado misturaria data, texto e
    opcao na mesma coluna - o SGI bloqueia pelo mesmo motivo. }
  Q := dmDados.Abrir('select SGIValAndaCamposTipo, (select count(*) from SGISOLIValAndaDado d ' +
    'where d.SGIValAndaCamposCod = c.SGIValAndaCamposCod) from SGIValAndaCampos c ' +
    'where c.SGIValAndaCamposCod = ?', [FCodigoEmEdicao]);
  try
    TipoAntigo := Q.Fields[0].AsInteger;
    Qtd := CampoInt(Q.Fields[1]);
  finally
    Q.Free;
  end;
  if (TipoAntigo <> TipoSelecionado) and (Qtd > 0) then
  begin
    ShowMessage(Format('Este campo já tem valor em %d processo(s): o tipo não pode mudar.', [Qtd]));
    Exit;
  end;

  if Application.MessageBox(PChar('Alterar o campo "' + Trim(eRotulo.Text) + '"?'), 'Atenção',
    MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;

  dmDados.Conexao.StartTransaction;
  try
    dmDados.Executar('update SGIValAndaCampos set SGIValAndaCamposLabel = ?, SGIValAndaCamposTipo = ?, ' +
      'SGIValAndaCamposObrigatorio = ?, SGIValAndaCamposAtivo = ? where SGIValAndaCamposCod = ?',
      [Trim(eRotulo.Text), TipoSelecionado, Ord(ckObrigatorio.Checked), Ord(ckAtivo.Checked),
       FCodigoEmEdicao]);
    dmDados.Executar('update SGIGridColuna set SGIGridColunaDesc = ?, SGIGridColunaObjeto = ? ' +
      'where SGIValAndaCamposCod = ?',
      [Trim(eRotulo.Text), OBJETO_DO_TIPO[TipoSelecionado], FCodigoEmEdicao]);
    dmDados.Conexao.Commit;
  except
    dmDados.Conexao.Rollback;
    raise;
  end;

  CarregarGrid;
  fPrincipal.AvisarCamposAlterados;
  Rodape('Campo alterado.');
end;

procedure TfCadValAndaCampos.btnLimparClick(Sender: TObject);
begin
  PrepararNovo;
end;

procedure TfCadValAndaCampos.btnFecharClick(Sender: TObject);
begin
  fPrincipal.FecharForm(Self);
end;

procedure TfCadValAndaCampos.btnOpcaoIncluirClick(Sender: TObject);
var
  Cor: string;
  CorGravar: Variant;
begin
  if FCodigoEmEdicao <= 0 then
    Exit;
  if Trim(eOpcao.Text) = '' then
  begin
    ShowMessage('Digite a descrição da opção.');
    Exit;
  end;
  Cor := Trim(eOpcaoCor.Text);
  if (Cor <> '') and (TSGIGrid.CorDeHex(Cor) = clNone) then
  begin
    ShowMessage('Cor no formato #RRGGBB, por exemplo #22C55E.');
    Exit;
  end;
  if Cor = '' then
    CorGravar := Null          // sem cor: a etiqueta sai no texto normal
  else
    CorGravar := UpperCase(Cor);
  dmDados.Executar('insert into SGIValAndaCamposOpcao (SGIValAndaCamposCod, SGIValAndaCamposOpcaoDesc, ' +
    'SGIValAndaCamposOpcaoOrdem, SGIValAndaCamposOpcaoCor) values (?, ?, ' +
    '(select ifnull(max(SGIValAndaCamposOpcaoOrdem), 0) + 1 from SGIValAndaCamposOpcao ' +
    ' where SGIValAndaCamposCod = ?), ?)',
    [FCodigoEmEdicao, Trim(eOpcao.Text), FCodigoEmEdicao, CorGravar]);
  eOpcao.Clear;
  eOpcaoCor.Clear;
  CarregarOpcoes;
  fPrincipal.AvisarCamposAlterados;
end;

{ Opcao em uso nao some do banco: fica inativa, e o processo que a tem
  continua mostrando. Sem uso, apaga. }
procedure TfCadValAndaCampos.btnOpcaoExcluirClick(Sender: TObject);
var
  Cod, Uso: Integer;
  Q: TFDQuery;
begin
  if grdOpcoes.FocusedCell.Row < 1 then
    Exit;
  Cod := StrToIntDef(grdOpcoes.Strings[0, grdOpcoes.FocusedCell.Row], 0);
  if Cod = 0 then
    Exit;
  if Application.MessageBox(PChar('Excluir a opção "' + grdOpcoes.Strings[1, grdOpcoes.FocusedCell.Row] + '"?'),
    'Atenção', MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) <> IDYES then
    Exit;
  Q := dmDados.Abrir('select count(*) from SGISOLIValAndaDado where SGIValAndaCamposOpcaoCod = ?', [Cod]);
  try
    Uso := CampoInt(Q.Fields[0]);
  finally
    Q.Free;
  end;
  if Uso > 0 then
  begin
    dmDados.Executar('update SGIValAndaCamposOpcao set SGIValAndaCamposOpcaoAtivo = 0 ' +
      'where SGIValAndaCamposOpcaoCod = ?', [Cod]);
    Rodape(Format('Opção em uso em %d processo(s): ficou inativa.', [Uso]));
  end
  else
  begin
    dmDados.Executar('delete from SGIValAndaCamposOpcao where SGIValAndaCamposOpcaoCod = ?', [Cod]);
    Rodape('Opção excluída.');
  end;
  CarregarOpcoes;
  fPrincipal.AvisarCamposAlterados;
end;

end.
