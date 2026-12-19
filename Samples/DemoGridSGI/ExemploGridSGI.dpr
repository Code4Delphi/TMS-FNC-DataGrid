program ExemploGridSGI;

{ ----------------------------------------------------------------------------
  Exemplo de uso da TTMSFNCDataGrid no padrao do SGI Imobill.

  - Banco SQLite com dados FICTICIOS (pasta dados\).
  - Consulta Geral: grid com cor da linha pela situacao, etiqueta (chip)
    colorida na Situacao e no "Dias na base", filtro no cabecalho, ordenacao,
    agrupamento, checkbox de selecao, tema claro/escuro e zoom Ctrl + roda.
  - Cadastro Geral: ficha do processo com abas e grids de devedores,
    andamentos e custas, todas montadas pelo mesmo configurador.

  Toda grid passa por uSGIGridConfig (TSGIGrid) - e' a mesma unit do SGI.
  Requisitos: Delphi 12/13 + TMS FNC UI Pack (DataGrid). FireDAC/SQLite ja
  vem no Delphi.
  ---------------------------------------------------------------------------- }

uses
  Vcl.Forms,
  uDM in 'src\uDM.pas' {dmDados: TDataModule},
  uSGIGridZoom in 'src\uSGIGridZoom.pas',
  uSGIGridConfig in 'src\uSGIGridConfig.pas',
  uTemaExemplo in 'src\uTemaExemplo.pas',
  uTDIExemplo in 'src\uTDIExemplo.pas',
  uPrincipal in 'src\uPrincipal.pas' {fPrincipal},
  uModeloGrid in 'src\uModeloGrid.pas',
  uConsultaGeral in 'src\uConsultaGeral.pas' {fConsultaGeral},
  uCadValAndaCampos in 'src\uCadValAndaCampos.pas' {fCadValAndaCampos},
  uCadastroGeral in 'src\uCadastroGeral.pas' {fCadastroGeral};

{$R *.res}

begin
  ReportMemoryLeaksOnShutdown := True;
  Application.Initialize;
  { Estilo VCL antes de criar qualquer janela, como o SGI. Os .vsf vem da
    pasta "estilos" do projeto; sem ela, o exemplo pinta os paineis a mao. }
  CarregarEstilos;
  DefinirTema(True);
  Application.MainFormOnTaskbar := True;
  Application.Title := 'SGI - Exemplo de grid FNC';
  Application.CreateForm(TdmDados, dmDados);
  Application.CreateForm(TfPrincipal, fPrincipal);
  Application.Run;
end.
