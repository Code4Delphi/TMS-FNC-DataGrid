unit uDM;

{ ----------------------------------------------------------------------------
  Conexao com o banco de EXEMPLO (SQLite, dados ficticios).

  O arquivo e' procurado em "dados\DBSGI_Exemplo.db" subindo a partir da pasta
  do .exe (o .exe sai em Win32\Debug, entao normalmente fica dois niveis
  acima). Se nao existir, e' criado na hora a partir de dados\criar_banco.sql.
  ---------------------------------------------------------------------------- }

interface

uses
  System.SysUtils, System.Classes, System.IOUtils, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.VCLUI.Wait,
  FireDAC.Comp.UI, FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TdmDados = class(TDataModule)
    Conexao: TFDConnection;
    DriverSQLite: TFDPhysSQLiteDriverLink;
    WaitCursor: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    FPastaDados: string;
    function LocalizarPastaDados: string;
    procedure ExecutarScript(const AArquivo: string);
  public
    procedure Conectar;
    { Apaga o .db e cria de novo pelo criar_banco.sql - as datas voltam a
      ser relativas a hoje. }
    procedure RecriarBanco;

    { Abre uma consulta ja com todos os registros carregados. Quem chama
      libera (try/finally). Parametros na ordem em que aparecem no SQL. }
    function Abrir(const ASQL: string; const AParams: array of Variant): TFDQuery;
    procedure Executar(const ASQL: string; const AParams: array of Variant);

    property PastaDados: string read FPastaDados;
  end;

{ Leitura tolerante de campo: no SQLite uma coluna calculada de view chega
  sem tipo declarado (as vezes como texto). Estas funcoes aceitam os dois. }
function CampoFloat(AField: TField): Double;
function CampoInt(AField: TField): Integer;
function CampoData(AField: TField): TDateTime;   // 0 = vazio

var
  dmDados: TdmDados;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

const
  ARQ_BANCO  = 'DBSGI_Exemplo.db';
  ARQ_SCRIPT = 'criar_banco.sql';

function CampoFloat(AField: TField): Double;
begin
  if AField.IsNull then
    Exit(0);
  if AField.DataType in [ftSmallint, ftInteger, ftWord, ftFloat, ftCurrency,
    ftBCD, ftFMTBcd, ftLargeint, ftLongWord, ftShortint, ftByte, ftExtended,
    ftSingle] then
    Result := AField.AsFloat
  else
    Result := StrToFloatDef(AField.AsString, 0, TFormatSettings.Invariant);
end;

function CampoInt(AField: TField): Integer;
begin
  if AField.IsNull then
    Exit(0);
  if AField.DataType in [ftSmallint, ftInteger, ftWord, ftLargeint, ftLongWord,
    ftShortint, ftByte, ftAutoInc] then
    Result := AField.AsInteger
  else
    Result := Round(StrToFloatDef(AField.AsString, 0, TFormatSettings.Invariant));
end;

function CampoData(AField: TField): TDateTime;
var
  S: string;
  A, M, D, H, N, Seg: Integer;
begin
  Result := 0;
  if AField.IsNull then
    Exit;
  if AField.DataType in [ftDate, ftDateTime, ftTimeStamp] then
    Exit(AField.AsDateTime);
  S := Trim(AField.AsString);       // SQLite grava 'AAAA-MM-DD' ou 'AAAA-MM-DD HH:MM:SS'
  if (Length(S) >= 10) and TryStrToInt(Copy(S, 1, 4), A) and
     TryStrToInt(Copy(S, 6, 2), M) and TryStrToInt(Copy(S, 9, 2), D) then
    TryEncodeDate(A, M, D, Result);
  if (Result > 0) and (Length(S) >= 19) and TryStrToInt(Copy(S, 12, 2), H) and
     TryStrToInt(Copy(S, 15, 2), N) and TryStrToInt(Copy(S, 18, 2), Seg) and
     (H < 24) and (N < 60) and (Seg < 60) then
    Result := Result + EncodeTime(H, N, Seg, 0);
end;

{ TdmDados }

procedure TdmDados.DataModuleCreate(Sender: TObject);
begin
  Conectar;
end;

function TdmDados.LocalizarPastaDados: string;
var
  Pasta: string;
  I: Integer;
begin
  Pasta := ExtractFilePath(ParamStr(0));
  for I := 0 to 4 do
  begin
    if FileExists(TPath.Combine(Pasta, 'dados\' + ARQ_SCRIPT)) then
      Exit(TPath.Combine(Pasta, 'dados'));
    Pasta := ExtractFilePath(ExcludeTrailingPathDelimiter(Pasta));
    if Pasta = '' then
      Break;
  end;
  raise Exception.Create('Pasta "dados" com ' + ARQ_SCRIPT +
    ' nao encontrada acima de ' + ExtractFilePath(ParamStr(0)));
end;

procedure TdmDados.Conectar;
var
  ArqBanco: string;
  Novo: Boolean;
begin
  FPastaDados := LocalizarPastaDados;
  ArqBanco := TPath.Combine(FPastaDados, ARQ_BANCO);
  Novo := not FileExists(ArqBanco);

  Conexao.Close;
  Conexao.Params.Clear;
  Conexao.Params.Add('DriverID=SQLite');
  Conexao.Params.Add('Database=' + ArqBanco);
  Conexao.Params.Add('OpenMode=CreateUTF8');
  Conexao.Params.Add('LockingMode=Normal');
  Conexao.Params.Add('StringFormat=Unicode');
  Conexao.Params.Add('DateTimeFormat=String');
  Conexao.LoginPrompt := False;
  { Sem isto o FireDAC trata '!' e '&' do texto como macro. }
  Conexao.ResourceOptions.MacroCreate := False;
  Conexao.ResourceOptions.MacroExpand := False;
  Conexao.Open;

  if Novo then
    ExecutarScript(TPath.Combine(FPastaDados, ARQ_SCRIPT));
end;

procedure TdmDados.RecriarBanco;
var
  ArqBanco: string;
begin
  Conexao.Close;
  ArqBanco := TPath.Combine(LocalizarPastaDados, ARQ_BANCO);
  if FileExists(ArqBanco) then
    TFile.Delete(ArqBanco);
  Conectar;   // nao achou o .db: cria pelo script
end;

{ Executa o script comando a comando. Cada comando termina com ';' no fim da
  linha (e' assim que o gerar_script.py escreve), e linhas '--' sao
  comentario. Tudo numa transacao so': 3 mil INSERTs em menos de 1 s. }
procedure TdmDados.ExecutarScript(const AArquivo: string);
var
  Linhas: TStringList;
  Cmd: TStringBuilder;
  S: string;
  I: Integer;
begin
  Linhas := TStringList.Create;
  Cmd := TStringBuilder.Create;
  try
    Linhas.LoadFromFile(AArquivo, TEncoding.UTF8);
    Conexao.StartTransaction;
    try
      for I := 0 to Linhas.Count - 1 do
      begin
        S := Linhas[I];
        if (Trim(S) = '') or Trim(S).StartsWith('--') then
          Continue;
        Cmd.AppendLine(S);
        if Trim(S).EndsWith(';') then
        begin
          Conexao.ExecSQL(Cmd.ToString);
          Cmd.Clear;
        end;
      end;
      Conexao.Commit;
    except
      Conexao.Rollback;
      raise;
    end;
  finally
    Cmd.Free;
    Linhas.Free;
  end;
end;

function TdmDados.Abrir(const ASQL: string; const AParams: array of Variant): TFDQuery;
var
  I: Integer;
begin
  Result := TFDQuery.Create(nil);
  try
    Result.Connection := Conexao;
    Result.FetchOptions.Mode := fmAll;
    Result.SQL.Text := ASQL;
    for I := 0 to High(AParams) do
      Result.Params[I].Value := AParams[I];
    Result.Open;
  except
    Result.Free;
    raise;
  end;
end;

procedure TdmDados.Executar(const ASQL: string; const AParams: array of Variant);
begin
  Conexao.ExecSQL(ASQL, AParams);
end;

end.
