unit uModeloGrid;

{ ----------------------------------------------------------------------------
  MODELOS DE GRID ("Template Grid") - mesmo desenho do SGI.

    SGIGridColuna          catalogo das colunas que a consulta sabe mostrar
                           (modulo 2 = Consulta Geral): descricao, campo da
                           vwConsultaGeral (NomeCampoNoSQL), como mostrar
                           (Objeto), largura do modelo e, se for campo
                           adicional, o SGIValAndaCamposCod.
    SGIGridTemplate        os modelos.
    SGIGridColunaTemplate  quais colunas entram em cada modelo e em que ordem
                           (Ativo 1; 99 = retirada, como o SGI faz ao alterar).
    SGIUsuGridLargura      a largura que o usuario gravou para cada coluna.

  "Template padrao" (indice 0 do combo) nao e' gravado: sao todas as colunas
  do catalogo, na ordem do SGIGridColunaIndex - igual ao CarregarModeloDeGrid
  do uConsultaSGI. ID e Selecionar sao fixas e nao entram no catalogo.

  Campo adicional (SGIValAndaCampos) vira coluna como qualquer outra: o
  catalogo tem uma linha para ele (NomeCampoNoSQL = CAMPO_<cod>) e a consulta
  traz o valor por subconsulta na SGISOLIValAndaDado (SQLCamposAdicionais).
  ---------------------------------------------------------------------------- }

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, Vcl.StdCtrls;

const
  { Usuario "logado" no exemplo (OPECod da tabela OPE). No SGI e' o operador
    do login; aqui e' fixo para a largura por usuario e "minha lista". }
  OPE_LOGADO = 2;
  MODULO_CONSULTA = 2;

type
  TObjetoColuna = (ocTexto, ocInteiro, ocValor, ocData, ocSituacao, ocDias, ocLista);

  TColunaGrid = record
    Cod: Integer;              // SGIGridColunaCod
    Desc: string;              // titulo da coluna
    Objeto: TObjetoColuna;     // como mostrar
    Campo: string;             // campo no SQL (alias da subconsulta para campo adicional)
    Largura: Integer;          // largura do modelo (0 = pelo conteudo), pixel logico
    CampoAdicional: Integer;   // SGIValAndaCamposCod; 0 = coluna normal
  end;

function ObjetoDeTexto(const AObjeto: string): TObjetoColuna;

{ Catalogo do modulo: colunas normais + campos adicionais ATIVOS. }
function CarregarCatalogo: TArray<TColunaGrid>;

{ Colunas do modelo, na ordem. ATemplate = 0 e' o "Template padrao". }
function CarregarColunasDoModelo(ATemplate: Integer): TArray<TColunaGrid>;

{ Combo "Template Grid": indice 0 = padrao; Objects = SGIGridTemplateCod. }
procedure CarregarModelos(ACombo: TComboBox; AManterCod: Integer = -1);

{ Pedaco do SELECT com uma subconsulta por campo adicional do modelo. Lista
  traz tambem a cor da opcao (CAMPO_<cod>_COR), para a etiqueta. }
function SQLCamposAdicionais(const AColunas: TArray<TColunaGrid>;
  const AAlias: string = 'v'): string;

{ Larguras gravadas pelo usuario: SGIGridColunaCod -> largura (pixel logico). }
function CarregarLargurasDoUsuario: TDictionary<Integer, Integer>;
procedure GravarLarguraDoUsuario(AColunaCod, ALargura: Integer);

implementation

uses
  FireDAC.Comp.Client, uDM;

function ObjetoDeTexto(const AObjeto: string): TObjetoColuna;
var
  S: string;
begin
  S := UpperCase(Trim(AObjeto));
  if S = 'INTEIRO' then Result := ocInteiro
  else if S = 'VALOR' then Result := ocValor
  else if S = 'DATA' then Result := ocData
  else if S = 'SITUACAO' then Result := ocSituacao
  else if S = 'DIAS' then Result := ocDias
  else if S = 'LISTA' then Result := ocLista
  else Result := ocTexto;
end;

function LerColunas(const ASQL: string; const AParams: array of Variant): TArray<TColunaGrid>;
var
  Q: TFDQuery;
  L: TList<TColunaGrid>;
  C: TColunaGrid;
begin
  L := TList<TColunaGrid>.Create;
  try
    Q := dmDados.Abrir(ASQL, AParams);
    try
      while not Q.Eof do
      begin
        C.Cod := Q.FieldByName('SGIGridColunaCod').AsInteger;
        C.Desc := Q.FieldByName('SGIGridColunaDesc').AsString;
        C.Objeto := ObjetoDeTexto(Q.FieldByName('SGIGridColunaObjeto').AsString);
        C.Campo := Q.FieldByName('SGIGridColunaNomeCampoNoSQL').AsString;
        C.Largura := Q.FieldByName('SGIGridColunaLargura').AsInteger;
        C.CampoAdicional := Q.FieldByName('SGIValAndaCamposCod').AsInteger;
        L.Add(C);
        Q.Next;
      end;
    finally
      Q.Free;
    end;
    Result := L.ToArray;
  finally
    L.Free;
  end;
end;

const
  SQL_COLUNAS =
    'select c.SGIGridColunaCod, c.SGIGridColunaDesc, c.SGIGridColunaObjeto, ' +
    '       c.SGIGridColunaNomeCampoNoSQL, c.SGIGridColunaLargura, ' +
    '       ifnull(c.SGIValAndaCamposCod, 0) as SGIValAndaCamposCod ' +
    'from SGIGridColuna c ' +
    'left join SGIValAndaCampos f on f.SGIValAndaCamposCod = c.SGIValAndaCamposCod ' +
    'where c.SGIGridColunaModulo = 2 ' +
    '  and (c.SGIValAndaCamposCod is null or f.SGIValAndaCamposAtivo = 1) ';

function CarregarCatalogo: TArray<TColunaGrid>;
begin
  Result := LerColunas(SQL_COLUNAS + 'order by c.SGIGridColunaIndex', []);
end;

function CarregarColunasDoModelo(ATemplate: Integer): TArray<TColunaGrid>;
begin
  if ATemplate <= 0 then
    Exit(CarregarCatalogo);
  Result := LerColunas(
    'select c.SGIGridColunaCod, c.SGIGridColunaDesc, c.SGIGridColunaObjeto, ' +
    '       c.SGIGridColunaNomeCampoNoSQL, c.SGIGridColunaLargura, ' +
    '       ifnull(c.SGIValAndaCamposCod, 0) as SGIValAndaCamposCod ' +
    'from SGIGridColunaTemplate t ' +
    'join SGIGridColuna c on c.SGIGridColunaCod = t.SGIGridColunaCod ' +
    'left join SGIValAndaCampos f on f.SGIValAndaCamposCod = c.SGIValAndaCamposCod ' +
    'where t.SGIGridTemplateCod = ? and t.SGIGridColunaTemplateAtivo = 1 ' +
    '  and (c.SGIValAndaCamposCod is null or f.SGIValAndaCamposAtivo = 1) ' +
    'order by t.SGIGridColunaTemplateIndex', [ATemplate]);
end;

procedure CarregarModelos(ACombo: TComboBox; AManterCod: Integer);
var
  Q: TFDQuery;
  I: Integer;
begin
  if AManterCod < 0 then
    if ACombo.ItemIndex >= 0 then
      AManterCod := NativeInt(ACombo.Items.Objects[ACombo.ItemIndex])
    else
      AManterCod := 0;

  ACombo.Items.Clear;
  ACombo.Items.AddObject('Template padrão (todos os campos)', TObject(NativeInt(0)));
  Q := dmDados.Abrir('select SGIGridTemplateCod, SGIGridTemplateDesc from SGIGridTemplate ' +
    'where SGIGridTemplateModulo = 2 and SGIGridTemplateAtivo = 1 order by SGIGridTemplateDesc', []);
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
  for I := 0 to ACombo.Items.Count - 1 do
    if NativeInt(ACombo.Items.Objects[I]) = AManterCod then
      ACombo.ItemIndex := I;
end;

function SQLCamposAdicionais(const AColunas: TArray<TColunaGrid>; const AAlias: string): string;
var
  C: TColunaGrid;
  Onde, ComOpcao: string;
begin
  Result := '';
  for C in AColunas do
  begin
    if C.CampoAdicional <= 0 then
      Continue;
    { Valor deste processo para este campo (um por processo: escopo 1). }
    Onde := Format('where d.SOLICod = %s.SOLICod and d.SGIValAndaCamposCod = %d',
      [AAlias, C.CampoAdicional]);
    case C.Objeto of
      ocLista:
        begin
          ComOpcao := 'from SGISOLIValAndaDado d join SGIValAndaCamposOpcao o ' +
            'on o.SGIValAndaCamposOpcaoCod = d.SGIValAndaCamposOpcaoCod ' + Onde;
          Result := Result +
            Format(', (select o.SGIValAndaCamposOpcaoDesc %s) as %s', [ComOpcao, C.Campo]) +
            Format(', (select o.SGIValAndaCamposOpcaoCor %s) as %s_COR', [ComOpcao, C.Campo]);
        end;
      ocData:
        Result := Result + Format(', (select d.ValorData from SGISOLIValAndaDado d %s) as %s',
          [Onde, C.Campo]);
    else
      Result := Result + Format(', (select d.ValorTexto from SGISOLIValAndaDado d %s) as %s',
        [Onde, C.Campo]);
    end;
  end;
end;

function CarregarLargurasDoUsuario: TDictionary<Integer, Integer>;
var
  Q: TFDQuery;
begin
  Result := TDictionary<Integer, Integer>.Create;
  Q := dmDados.Abrir('select SGIGridColunaCod, Largura from SGIUsuGridLargura where OPECod = ?',
    [OPE_LOGADO]);
  try
    while not Q.Eof do
    begin
      Result.AddOrSetValue(Q.Fields[0].AsInteger, Q.Fields[1].AsInteger);
      Q.Next;
    end;
  finally
    Q.Free;
  end;
end;

procedure GravarLarguraDoUsuario(AColunaCod, ALargura: Integer);
begin
  dmDados.Executar(
    'insert or replace into SGIUsuGridLargura (OPECod, SGIGridColunaCod, Largura, DtAtualizacao) ' +
    'values (?, ?, ?, datetime(''now'',''localtime''))', [OPE_LOGADO, AColunaCod, ALargura]);
end;

end.
