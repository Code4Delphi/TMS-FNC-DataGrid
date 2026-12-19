unit uSGIGridConfig;

{
  ============================================================================
  uSGIGridConfig - Configurador Centralizado de Grids SGI
  ============================================================================
  Autor.: Romilson Pereira Cardoso
  Data..: 2026

  HISTÓRICO DE CORREÇÕES:

  2026-04 (bug cores parciais em dark mode):
    ApplyColorsToColumns passou a ser a ÚLTIMA operação dentro do
    BeginUpdate/EndUpdate, sempre após AutoSizeColumns, pois o grid pode
    criar colunas internamente durante AutoSize.

  2026-04 (header global não configurado):
    Apply agora configura TANTO o CellAppearance.* (global) QUANTO as
    Columns[I].Appearance.* (por coluna). Elimina blocos "if bTemaDark"
    duplicados nos forms.

  2026-04 (calibração automática por resolução do monitor):
    Análise de 59 usuários em produção revelou que 85.5% rodam em FullHD.
    Agora RowHeight, HeaderHeight, FontSize e FontScale são calculados
    automaticamente com base na largura do monitor onde a aplicação está.

  2026-04 (funções de debug para caption):
    Adicionadas DescricaoMonitor e DescricaoCalibracao para exibir no
    caption do form principal, facilitando validação remota via screenshot.

  2026-04 (suporte a grids com colunas dinâmicas):
    Adicionados ApplyAndGetColumnMap, AddDynamicColumn e AddDynamicColumns
    para grids que combinam colunas fixas + colunas vindas de query.

  2026-04 (cores de seleção legíveis):
    Seleção agora usa paleta dessaturada (estilo Office 365):
      - Light: fundo azul-claro + texto original preservado (mantém cores
               dos dados: roxo/Suspenso, verde/Vence hoje, etc. legíveis)
      - Dark:  fundo azul-aço médio + branco (alto contraste)
    Também aplica gradiente completo (ColorTo, ColorMirror, ColorMirrorTo)
    para evitar que o VCL Style sobrescreva com azul padrão do Windows.

  2026-06 (performance — CarregarModeloDeGrid 12s → < 100ms):
    AddDynamicColumn tinha BeginUpdate/EndUpdate interno que conflitava
    com o BeginUpdate externo do loop, causando N× pause/resume no grid.
    Além disso, FromProfile + ApplyColorsForTheme eram recriados a cada
    coluna (N× desnecessário).
    Correções:
      - AddDynamicColumn: removido BeginUpdate/EndUpdate interno
      - AddDynamicColumn: novo overload com ASettings pré-calculado
      - BuildSettings: método público que encapsula FromProfile +
        ApplyColorsForTheme para uso externo sem expor ApplyColorsForTheme
      - TSGIGridSettings.Compacto/Financeiro/Leitura/Relatorio:
        removidas chamadas redundantes a DetectarMonitor (Default já chama)

  2026-10 (escala do SGI e zoom com Ctrl + roda):
    Fonte, altura de linha e largura de coluna do perfil passam por NaEscala /
    LarguraNaEscala antes de ir para a grid: multiplicadas pela escala da
    janela (uScaleManager) e pelo zoom que o usuario deu nela (uSGIGridZoom).
    Sem isso a grid voltava ao tamanho do perfil a cada Apply. Escala e zoom
    em 100% = os mesmos numeros de antes.

  2026-10 (zebrado, linhas da grade, cabecalho e foco):
    - goZebrado estava em todos os perfis e as cores da BandLayout eram
      aplicadas, mas Options.Banding.Enabled nasce False no componente e nem
      o .dfm nem este configurador o ligava: a faixa alternada nunca apareceu.
      ApplyOptionsToGrid agora liga/desliga pelo goZebrado.
    - CorLinha existia nos settings e nunca era aplicada: o Stroke de cada
      layout ficava no quase-branco do .dfm ($F3F3F3), que no tema escuro
      riscava a grade de claro. Agora vai para todos os layouts (grid e
      colunas), no tom do tema.
    - HeaderHeight era calibrado por resolucao e nunca aplicado: o cabecalho
      saia com a altura da linha de dados. Agora vai para RowHeights[0].
    - Selecao por linha virou o padrao (goSelecaoLinha entrou nos perfis
      Default e Relatorio), como na grid de andamentos do cadastro: a linha
      inteira ganha a cor de selecao e a celula em foco uma cor propria, mais
      forte, para se ver em que coluna se esta. Com goMultiSelect junto o modo
      e gsmRowRange (Shift seleciona varias linhas); sem ele, gsmSingleRow.
      CorSelecaoFundo e CorFocusFundo deixaram de ser iguais por isso.
      Nenhuma tela lia a selecao em faixa de celulas (gsmCellRange).

  2026-10 (preferencia da grid por usuario - tabela SGIUsuGridPref):
    Uma preferencia por usuario, lida no login (uMenu chama
    CarregarPrefUsuario) e sobreposta ao perfil em AplicarPrefUsuario, no fim
    do ApplyColorsForTheme - que e' o ponto por onde todo Apply/RefreshTheme/
    BuildSettings passa. Assim vale para toda grid montada por aqui, sem
    mexer em tela nenhuma. Zebrado (e a forca da faixa), tamanho da letra,
    altura da linha, selecao por linha ou por celula, paleta da selecao,
    linhas da grade e paginacao. Quem nao configurou fica no padrao do
    perfil, com uma excecao: o zebrado passou a nascer DESLIGADO (a pessoa
    liga na tela se quiser). Tela: uSGIGridPrefUsuario, que mexe em
    PrefUsuario para a previa e grava com SalvarPrefUsuario.

  ----------------------------------------------------------------------------
  COPIA PARA O PROJETO DE EXEMPLO (ExemploGridSGI)
  E' a mesma unit do SGI, sem alteracao de logica. So' o uses da interface foi
  enxugado: no SGI ele carregava Raize (RzTabs), TMS VCL UI Pack (AdvOffice*,
  HTMLStatusBar), WebBrowser etc., que esta unit nao usa. Aqui ficou so' o
  TMS FNC UI Pack + FireDAC, que e' o que o exemplo exige.
  ----------------------------------------------------------------------------
  ============================================================================
}

interface

uses
  System.SysUtils, System.Classes, System.UITypes, System.Math,
  System.Types, System.Character, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.GraphUtil,   // ColorRGBToHLS / ColorHLSToRGB - usados em CorLegivelNoTema
  Winapi.Windows,
  VCL.TMSFNCTypes,
  VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData,
  VCL.TMSFNCDataGridBase,
  VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCDataGrid,
  VCL.TMSFNCCustomGrid,
  VCL.TMSFNCDataGridDatabaseAdapter,
  VCL.TMSFNCUtils, VCL.TMSFNCCustomControl,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Param, FireDAC.DApt.Intf,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

const
  { Codepoints, nao caracteres. Dois motivos: varios fontes do SGI estao em
    ANSI 1252, que nao comporta esses simbolos; e os acima de $FFFF (o clipe,
    por exemplo) nao cabem num Char de 16 bits e precisam de par substituto,
    que a funcao Glifo monta. }
  GLIFO_OK       = $2714;   // check
  GLIFO_ERRO     = $2716;   // x
  GLIFO_ALERTA   = $26A0;   // triangulo de aviso
  GLIFO_INFO     = $2139;   // i
  GLIFO_BLOQUEIO = $26D4;   // proibido
  GLIFO_RELOGIO  = $23F3;   // ampulheta
  GLIFO_ANEXO    = $1F4CE;  // clipe de papel
  GLIFO_DOC      = $1F4C4;  // folha
  GLIFO_EMAIL    = $2709;   // envelope
  GLIFO_ESTEIRA  = $21B3;   // seta que desce e dobra - o ramo pendurado

type
  TSGIGridProfile = (
    gpDefault, gpCompacto, gpFinanceiro, gpLeitura, gpRelatorio
  );

  TSGIGridOption = (
    goZebrado, goFiltroLocalizado, goSortEnabled, goAutoSizeColumns,
    goColumnDragging, goTouchScrolling, goShowSelection, goMultiSelect,
    goReadOnly, goStretching, goFilterEnabled,
    { Destaca a LINHA inteira, e a celula em foco por cima dela com a cor de
      foco. Para grid de consulta, em que o usuario procura um registro e nao
      um campo, e o que se espera - e o que a grid de andamentos do cadastro
      ja fazia. Desde 2026-10 esta nos perfis Default e Relatorio; quem
      precisar de selecao por celula passa o perfil sem ela. }
    goSelecaoLinha,

    { Arrastar a divisa da coluna com o mouse para alargar ou estreitar na hora.
      A consulta liga isso no proprio .dfm (Options.Mouse.ColumnSizing) desde
      sempre; o uSGIGridConfig nunca tocou na propriedade, entao toda grid
      configurada por aqui nasceu SEM - e quem trabalha em monitor menor nao
      tinha como encolher uma coluna larga para ver o resto.
      Opt-in pelo mesmo motivo do goSelecaoLinha: ligar por padrao mexeria em
      todas as telas ja migradas de uma vez. }
    goColumnSizing
  );
  TSGIGridOptions = set of TSGIGridOption;

  TSGIColumnAlign = (caLeft, caCenter, caRight);

  { Linhas da grade: todas as bordas, so' a de baixo (visual de painel) ou
    nenhuma nas celulas de dados (o cabecalho mantem a de baixo). }
  TSGILinhasGrade = (lgTodas, lgHorizontais, lgNenhuma);

  { Cores da selecao. psAzul e' a paleta do tema (ApplyColorsForTheme); as
    outras existem para quem enxerga mal o azul-aco sobre o fundo escuro ou
    o azul-claro sobre o branco. }
  TSGIPaletaSelecao = (psAzul, psAltoContraste, psVerde, psCinza);

  { Preferencia da grid por usuario (tabela SGIUsuGridPref). Uma so' por
    usuario; vale para toda grid montada pelo TSGIGrid. Os inteiros sao os
    mesmos da tabela, para gravar e ler sem traducao. }
  TSGIGridPrefUsuario = record
    Zebrado: Boolean;
    ZebraForca: Integer;        // 1 suave, 2 media, 3 forte
    TamanhoFonte: Integer;      // -1 menor, 0 padrao, 1 maior, 2 muito maior (pontos somados)
    AlturaLinha: Integer;       // -1 mais baixa, 0 padrao, 1 mais alta, 2 muito mais alta (15% por degrau)
    SelecaoLinha: Boolean;      // True = linha inteira; False = so' a celula
    Paleta: TSGIPaletaSelecao;
    LinhasGrade: TSGILinhasGrade;
    Paginacao: Boolean;
    class function Padrao: TSGIGridPrefUsuario; static;
  end;

  { Significado, nao cor. Quem decide o tom e CorStatus, que olha o tema - e
    assim "Erro" fica o mesmo vermelho no monitor de custas, no envio de e-mail
    e na validacao de minuta. }
  TSGIStatusVisual = (
    svOk,        // concluido, conforme, pago
    svAtencao,   // pendente, aguardando, vence hoje
    svErro,      // falhou, impeditiva, vencido
    svNeutro,    // cancelado, ignorado, sem efeito
    svInfo       // informativo, em andamento
  );

  TSGIResCategory = (
    rc4K, rcQHD, rcFullHD, rcHDPlus, rcHD, rcBaixa
  );

  TSGIResCalibracao = record
    FontSize: Integer;
    FontScale: Double;
    RowHeight: Integer;
    HeaderHeight: Integer;
  end;

  TSGIColumnDef = record
    Name: string;
    Width: Integer;
    Align: TSGIColumnAlign;
    UseNumericFont: Boolean;
    Visible: Boolean;
    class function Create(const AName: string; AWidth: Integer = 0;
      AAlign: TSGIColumnAlign = caLeft; ANumeric: Boolean = False;
      AVisible: Boolean = True): TSGIColumnDef; static;
  end;

  TSGIGridSettings = record
    FontName: string;
    FontSize: Integer;
    FontScale: Double;
    FontNumName: string;
    FontNumSize: Integer;
    RowHeight: Integer;
    HeaderHeight: Integer;
    CorFundo: TColor;
    CorFundoAlternada: TColor;
    CorTexto: TColor;
    CorTextoHeader: TColor;
    CorFundoHeader: TColor;
    CorSelecaoFundo: TColor;
    CorSelecaoTexto: TColor;
    CorFocusFundo: TColor;
    CorFocusTexto: TColor;
    CorLinha: TColor;
    CorFiltroMatch: TColor;
    Options: TSGIGridOptions;
    LinhasGrade: TSGILinhasGrade;
    Paginacao: Boolean;

    class function Default: TSGIGridSettings; static;
    class function Compacto: TSGIGridSettings; static;
    class function Financeiro: TSGIGridSettings; static;
    class function Leitura: TSGIGridSettings; static;
    class function Relatorio: TSGIGridSettings; static;
    class function FromProfile(AProfile: TSGIGridProfile): TSGIGridSettings; static;
  end;

  TSGIGrid = class
  private
    class var FDarkMode: Boolean;
    class var FCorFundoCustom: TColor;
    class var FUseCustomCorFundo: Boolean;
    class var FDefaultProfile: TSGIGridProfile;
    class var FPrefUsuario: TSGIGridPrefUsuario;

    class var FCalibracaoDetectada: Boolean;
    class var FCategoriaMonitor: TSGIResCategory;
    class var FLarguraDetectada: Integer;
    class var FAlturaDetectada: Integer;

    class procedure DetectarMonitor; static;
    class function CalibracaoParaCategoria(ACategoria: TSGIResCategory;
      APerfil: TSGIGridProfile): TSGIResCalibracao; static;

    class procedure ApplyColorsForTheme(var ASettings: TSGIGridSettings); static;
    class procedure ApplyLocalizationPTBR(AGrid: TTMSFNCDataGrid); static;
    class procedure AplicarCorLinha(ALayout: TTMSFNCDataGridCellLayout;
      ACor: TColor; const ASides: TTMSFNCGraphicsSides); static;
    class function SidesDaGrade(ALinhas: TSGILinhasGrade;
      ACabecalho: Boolean): TTMSFNCGraphicsSides; static;
    class procedure AplicarPrefUsuario(var ASettings: TSGIGridSettings); static;
    class procedure ApplyOptionsToGrid(AGrid: TTMSFNCDataGrid;
      const ASettings: TSGIGridSettings); static;
    class procedure ApplyCellAppearanceColors(AGrid: TTMSFNCDataGrid;
      const ASettings: TSGIGridSettings); static;
    class procedure ApplyColorsToColumns(AGrid: TTMSFNCDataGrid;
      const ASettings: TSGIGridSettings); overload; static;

    { Fonte, linha e largura do perfil no tamanho desta grid: a escala do SGI
      (uScaleManager) vezes o zoom do Ctrl + roda (uSGIGridZoom). Toda rotina
      que grava tamanho na grid passa por aqui - senao cada Apply devolveria a
      grid ao tamanho do perfil. Com escala e zoom em 100% nada muda. }
    class function NaEscala(AGrid: TTMSFNCDataGrid;
      const ASettings: TSGIGridSettings): TSGIGridSettings; static;
    class function LarguraNaEscala(AGrid: TTMSFNCDataGrid; ALargura: Integer): Integer; static;

    class function AlignToGrid(AAlign: TSGIColumnAlign): TTMSFNCGraphicsTextAlign; static;
  public

    class procedure ApplyColorsToSingleColumn(AGrid: TTMSFNCDataGrid;
      AColIndex: Integer; const ASettings: TSGIGridSettings;
      AUseNumericFont: Boolean = False); static;

    { COR DA LINHA DE UM PROCESSO - a regra que a consulta usa para pintar a
      fonte: web laranja, baixado verde/azul, cancelado vermelho, suspenso
      roxo, atrasado vermelho, em dia verde.

      Mora aqui, e nao na consulta, desde 11/09/2026: o painel gerencial
      precisa da MESMA cor, e duas copias de uma regra de cor divergem sem
      ninguem notar - a tela nova mostraria cancelado em branco e so' quem
      conhece as duas perceberia. A consulta delega para ca.

      E' funcao pura dos sete campos, todos projetados pela vwConsultaGeral,
      justamente para nao depender do TDados da consulta.
      AQtdDias e' a coluna "dia" da view (DATEDIFF ate' o prazo: negativo em
      atraso, zero no dia). }
    class function CorDaLinhaProcesso(
      ASOLIWEB, ASOLISuspenso, ASOLIStatus, ASOLICancelamento,
      ASuspensaoTemporaria, ASOLIDeleted, AQtdDias: Integer): TColor; static;

    { SITUACAO DO PROCESSO em uma palavra - Web, Suspenso, Concluido,
      Cancelado, Em Atraso, A Vencer, Em Dia.

      Gemea da CorDaLinhaProcesso: mesmos sete campos, MESMA ordem de condicoes.
      As duas tem de andar juntas - se a cor disser cancelado e o texto disser
      em atraso, a linha se contradiz na cara de quem le. Por isso vieram para
      ca no mesmo movimento. }
    { A cor da fonte a partir da SITUACAO ja resolvida. Segue o DarkMode.
      Existe para quem tem o texto mas nao os sete campos - o Excel do painel
      le a coluna Situacao da grid - e, de quebra, e' o que faz cor e texto
      nunca divergirem: a CorDaLinhaProcesso passou a chamar esta. }
    class function CorDaSituacao(const ATexto: string): TColor; static;

    class function SituacaoDoProcesso(
      ASOLIWEB, ASOLISuspenso, ASOLIStatus, ASOLICancelamento,
      ASuspensaoTemporaria, ASOLIDeleted, AQtdDias: Integer): string; static;

    { Desenha a situacao como etiqueta colorida no lugar do texto da celula.
      Chamar do OnAfterDrawCell; o OnBeforeDrawCell precisa tirar gcdText da
      celula, senao o texto normal aparece por baixo da etiqueta.
      Devolve False quando ATexto nao e' uma situacao conhecida - ai a celula
      segue o desenho padrao. }
    { A cor de fundo da etiqueta de situacao, sem desenhar nada.
      Existe porque a etiqueta precisa sair tambem FORA da grid - no Excel do
      painel gerencial, por exemplo, onde nao ha TTMSFNCGraphics. Devolve
      clNone quando o texto nao e uma situacao conhecida.
      Os valores sao BGR, que e como TColor e TTMSFNCGraphicsColor guardam. }
    class function CorDoChipSituacao(const ATexto: string): TColor; static;

    class function DesenharChipSituacao(AGraphics: TTMSFNCGraphics;
      const ARect: TRectF; const ATexto: string): Boolean; static;

    { A mesma etiqueta para a coluna de DIAS NA BASE, onde a cor vem da faixa:
      ate 90 verde, ate 120 azul, ate 180 amarelo, acima disso vermelho. }
    class function DesenharChipDias(AGraphics: TTMSFNCGraphics;
      const ARect: TRectF; const ATexto: string): Boolean; static;

    class procedure Apply(AGrid: TTMSFNCDataGrid; AProfile: TSGIGridProfile;
      AColumnCount: Integer; AInitialRows: Integer;
      const AHeaders: array of string;
      AExtraOptions: TSGIGridOptions = []); overload;

    class procedure Apply(AGrid: TTMSFNCDataGrid; AProfile: TSGIGridProfile;
      AInitialRows: Integer; const AColumns: array of TSGIColumnDef;
      AExtraOptions: TSGIGridOptions = []); overload;

    class procedure ApplyCustom(AGrid: TTMSFNCDataGrid;
      ASettings: TSGIGridSettings; AColumnCount: Integer;
      AInitialRows: Integer; const AHeaders: array of string);

    class function ApplyAndGetColumnMap(AGrid: TTMSFNCDataGrid;
      AProfile: TSGIGridProfile;
      AInitialRows: Integer;
      const AColumns: array of TSGIColumnDef;
      AExtraOptions: TSGIGridOptions = []): TDictionary<string, Integer>; static;

    // [2026-06] BuildSettings — encapsula FromProfile + ApplyColorsForTheme
    // Use este método quando precisar de LSettings fora da unit (ex: loops em forms)
    // Evita expor ApplyColorsForTheme diretamente como public
    class function BuildSettings(AProfile: TSGIGridProfile): TSGIGridSettings; static;

    // AddDynamicColumn — versão original (uso avulso, fora de loops)
    class function AddDynamicColumn(AGrid: TTMSFNCDataGrid;
      const AHeader: string;
      AProfile: TSGIGridProfile = gpDefault;
      AUseNumericFont: Boolean = False): Integer; overload; static;   // << adicionar overload

    // [2026-06] AddDynamicColumn — overload com LSettings pré-calculado
    // Use dentro de loops para evitar recriar FromProfile + ApplyColorsForTheme N×
    // O chamador é responsável pelo BeginUpdate/EndUpdate externo
    class function AddDynamicColumn(AGrid: TTMSFNCDataGrid;
      const AHeader: string;
      const ASettings: TSGIGridSettings;
      AUseNumericFont: Boolean = False): Integer; overload; static;   // << já tem overload

    class function AddDynamicColumns(AGrid: TTMSFNCDataGrid;
      const AHeaders: array of string;
      AProfile: TSGIGridProfile = gpDefault;
      AUseNumericFont: Boolean = False): TDictionary<string, Integer>; static;

    { Linha selecionada/focada com a mesma fonte (nome e tamanho) da linha
      normal. O Apply so ajusta Normal/Band/Fixed; Selected e Focused ficam
      na fonte padrao do componente, maior - e o AutoSizeGrid mede pela
      normal, entao a linha selecionada sai cortada. Chamar DEPOIS de criar
      todas as colunas (inclusive as dinamicas), antes do AutoSizeGrid.
      Opt-in de proposito: ligar dentro do Apply mudaria todas as telas. }
    class procedure IgualarFonteSelecao(AGrid: TTMSFNCDataGrid;
      AProfile: TSGIGridProfile = gpDefault); static;

    class procedure ApplyColumnColors(AGrid: TTMSFNCDataGrid;
      AProfile: TSGIGridProfile = gpDefault); overload;

    class procedure RefreshTheme(AGrid: TTMSFNCDataGrid;
      AProfile: TSGIGridProfile = gpDefault); overload; static;

    { Mesma coisa, mas com settings ja prontos - para quem precisa do tema
      com alguma opcao alterada (ex.: sem goZebrado). Use TSGIGrid.BuildSettings
      para montar, que ele ja resolve as cores de tema claro/escuro. }
    class procedure RefreshTheme(AGrid: TTMSFNCDataGrid;
      const ASettings: TSGIGridSettings); overload; static;

    { ---------------------------------------------------------------------
      Paleta semantica e primitivas de desenho de celula
      ---------------------------------------------------------------------
      As primitivas sao chamadas de dentro do OnAfterDrawCell do proprio form:
      a unit define COMO se desenha (formato, margem, arredondamento) e o form
      decide QUANDO e com que significado. De proposito nao instalamos handler
      no grid por aqui - telas como o uConsultaSGI ja usam esse evento para
      outras coisas e seriam sobrescritas.

      ATENCAO AS CORES: TTMSFNCGraphicsColor e AARRGGBB (alpha na frente, RGB
      na ordem natural). TColor do VCL e BGR e nao tem alpha. Trocar um pelo
      outro nao da erro de compilacao - da cor errada. Use CorFNC para
      converter.
      --------------------------------------------------------------------- }
    class function CorStatus(AStatus: TSGIStatusVisual): TTMSFNCGraphicsColor; static;

    { Mesma paleta em TColor, para TAdvStringGrid (FontColors/Colors) e para
      qualquer codigo VCL. Os tons sao os mesmos de CorStatus. }
    class function CorStatusVCL(AStatus: TSGIStatusVisual): TColor; static;

    { Deixa uma cor ARBITRARIA legivel sobre o fundo do tema escuro.

      Serve para cor que vem do BANCO, escolhida a mao pelo usuario num
      color combo pensando no tema claro - navy, marrom, verde escuro. Sobre
      o fundo escuro essas cores somem. Aqui a MATIZ e' preservada e so' a
      luminosidade sobe ate' um piso legivel, entao o significado que o
      usuario deu a cor continua valendo.

      Cor sem saturacao (preto, cinza, branco) nao tem matiz para preservar:
      volta como ACorPadraoTema, que e' o texto normal da grid.

      No tema claro devolve a cor como veio. }
    class function CorLegivelNoTema(ACor: TColor; ADark: Boolean;
      ACorPadraoTema: TColor = clWhite): TColor; static;

    { Converte '#RRGGBB' (padrao web, como fica gravado no banco) para TColor.
      Devolve clNone quando o texto esta vazio ou fora do formato - o chamador
      usa isso para saber que a cor nao foi cadastrada.

      Mesma logica que estava solta no uCadCusCO (HexParaTColor); veio para ca
      quando o monitor de custas passou a precisar dela tambem. }
    class function CorDeHex(const AHex: string): TColor; static;

    { Caminho inverso: TColor -> '#RRGGBB', para gravar no banco. Devolve
      string vazia quando a cor nao vale (clNone), que e' o que o cadastro usa
      para gravar NULL em vez de uma cor inventada. }
    class function HexDeCor(ACor: TColor): string; static;
    class function CorFNC(ACor: TColor; AAlpha: Byte = 255): TTMSFNCGraphicsColor; static;

    class procedure DesenharBadge(AGraphics: TTMSFNCGraphics;
      const ARect: TRectF; const ATexto: string;
      ACor: TTMSFNCGraphicsColor); static;

    class procedure DesenharBarra(AGraphics: TTMSFNCGraphics;
      const ARect: TRectF; APercentual: Double;
      ACor: TTMSFNCGraphicsColor); static;

    { Monta o caractere a partir do codepoint - ver as constantes GLIFO_*. }
    class function Glifo(ACodigo: Cardinal): string; static;

    class procedure DesenharGlifo(AGraphics: TTMSFNCGraphics;
      const ARect: TRectF; const AGlifo: string;
      ACor: TTMSFNCGraphicsColor; AEscala: Double = 1.0); static;

    class procedure ResetarCalibracao; static;
    class function CategoriaMonitorAtual: TSGIResCategory; static;

    class function DescricaoMonitor: string; static;
    class function DescricaoCalibracao(APerfil: TSGIGridProfile = gpDefault): string; static;

    class procedure SetNumericColumns(AGrid: TTMSFNCDataGrid;
      const AColumns: array of Integer);
    class procedure SetColumnWidths(AGrid: TTMSFNCDataGrid;
      const AWidths: array of Integer);
    class procedure SetColumnAligns(AGrid: TTMSFNCDataGrid;
      const AColumns: array of Integer; AAlign: TSGIColumnAlign);
    class procedure HideColumns(AGrid: TTMSFNCDataGrid;
      const AColumns: array of Integer);
    class procedure ApplyLocalization(AGrid: TTMSFNCDataGrid);

    class procedure SetupHeaderBar(AGrid: TTMSFNCDataGrid; ASize: Integer;
      const AControls: array of TControl; ACorFundo: TColor = clNone);
    class procedure SetupFooterBar(AGrid: TTMSFNCDataGrid; ASize: Integer;
      const AControls: array of TControl; ACorFundo: TColor = clNone);

    { Ctrl+C com selecao por linha copia so a celula em foco. Sem isto o FNC
      copia a linha inteira (gsmSingleRow/gsmRowRange) - era o "copiei o
      pedido e veio a linha toda". Com varias linhas marcadas (Shift) segue
      copiando as linhas. O Apply ja liga; grid montada fora do configurador
      (cadastro) chama direto. Nao passa por cima de OnBeforeCopyToClipboard
      que a tela ja tenha. }
    class procedure LigarCopiaCelula(AGrid: TTMSFNCDataGrid); static;

    class property DarkMode: Boolean read FDarkMode write FDarkMode;
    class property DefaultProfile: TSGIGridProfile
      read FDefaultProfile write FDefaultProfile;

    { Preferencia do usuario logado. Escrever aqui muda na hora o que o
      proximo Apply/RefreshTheme produz - e' o que a tela de configuracao usa
      para a previa, restaurando o valor gravado se a pessoa nao salvar. }
    class property PrefUsuario: TSGIGridPrefUsuario
      read FPrefUsuario write FPrefUsuario;
    { Le a linha do usuario em SGIUsuGridPref. Sem linha, tabela ausente ou
      erro: fica no Padrao e devolve False - o login nunca para por isto. }
    class function CarregarPrefUsuario(AConn: TFDCustomConnection;
      AOpeCod: Integer): Boolean; static;
    { INSERT ou UPDATE da linha do usuario e passa a valer no processo. }
    class procedure SalvarPrefUsuario(AConn: TFDCustomConnection;
      AOpeCod: Integer; const APref: TSGIGridPrefUsuario); static;

    class procedure SetCorFundoCustom(ACor: TColor);
    class procedure ClearCorFundoCustom;

    class function Col(const AName: string; AWidth: Integer = 0;
      AAlign: TSGIColumnAlign = caLeft; ANumeric: Boolean = False;
      AVisible: Boolean = True): TSGIColumnDef;

    class constructor Create;
  end;

implementation

uses
  Vcl.Clipbrd, uSGIGridZoom;

type
  { O evento pede metodo de objeto; uma instancia so serve a todas as grids. }
  TCopiaCelula = class
    procedure AntesDeCopiar(Sender: TObject; var ACanExecute: Boolean);
  end;

var
  FCopiaCelula: TCopiaCelula;

{ Sender e' o renderer interno (Root), nao a TTMSFNCDataGrid - por isso tudo
  aqui le dele. }
procedure TCopiaCelula.AntesDeCopiar(Sender: TObject; var ACanExecute: Boolean);
var
  R: TTMSFNCDataGridRenderer;
  C: TTMSFNCDataGridCellCoord;
begin
  if not (Sender is TTMSFNCDataGridRenderer) then Exit;
  R := TTMSFNCDataGridRenderer(Sender);

  if not (R.Options.Selection.Mode in [
    TTMSFNCDataGridSelectionMode.gsmSingleRow,
    TTMSFNCDataGridSelectionMode.gsmRowRange]) then Exit;
  if R.Selection.StartCell.Row <> R.Selection.StopCell.Row then Exit;

  C := R.FocusedCell;
  if (C.Row < 0) or (C.Column < 0) then Exit;

  { Strings converte qualquer valor (Integer, Floats, data) para texto;
    Cells[...].AsString da EInvalidCast quando a celula nao guarda string. }
  Clipboard.AsText := R.Strings[C.Column, C.Row];
  ACanExecute := False;
end;

{ TSGIColumnDef }

class function TSGIColumnDef.Create(const AName: string; AWidth: Integer;
  AAlign: TSGIColumnAlign; ANumeric: Boolean; AVisible: Boolean): TSGIColumnDef;
begin
  Result.Name := AName;
  Result.Width := AWidth;
  Result.Align := AAlign;
  Result.UseNumericFont := ANumeric;
  Result.Visible := AVisible;
end;

{ TSGIGrid - Detecção e calibração por resolução }

class procedure TSGIGrid.DetectarMonitor;
var
  LMonitor: TMonitor;
begin
  if FCalibracaoDetectada then Exit;

  FLarguraDetectada := 1920;
  FAlturaDetectada  := 1080;

  try
    if Assigned(Screen) and (Screen.MonitorCount > 0) then
    begin
      if Assigned(Application) and (Application.MainFormHandle <> 0) then
      begin
        LMonitor := Screen.MonitorFromWindow(Application.MainFormHandle);
        if Assigned(LMonitor) then
        begin
          FLarguraDetectada := LMonitor.Width;
          FAlturaDetectada  := LMonitor.Height;
        end
        else
        begin
          FLarguraDetectada := Screen.Monitors[0].Width;
          FAlturaDetectada  := Screen.Monitors[0].Height;
        end;
      end
      else
      begin
        FLarguraDetectada := Screen.Monitors[0].Width;
        FAlturaDetectada  := Screen.Monitors[0].Height;
      end;
    end;
  except
    FLarguraDetectada := 1920;
    FAlturaDetectada  := 1080;
  end;

  if FLarguraDetectada >= 3840 then
    FCategoriaMonitor := rc4K
  else if FLarguraDetectada >= 2560 then
    FCategoriaMonitor := rcQHD
  else if FLarguraDetectada >= 1920 then
    FCategoriaMonitor := rcFullHD
  else if FLarguraDetectada >= 1600 then
    FCategoriaMonitor := rcHDPlus
  else if FLarguraDetectada >= 1366 then
    FCategoriaMonitor := rcHD
  else
    FCategoriaMonitor := rcBaixa;

  FCalibracaoDetectada := True;
end;

class function TSGIGrid.CalibracaoParaCategoria(ACategoria: TSGIResCategory;
  APerfil: TSGIGridProfile): TSGIResCalibracao;
begin
  if ACategoria = rc4K then
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 9; Result.FontScale := 1.2;
          Result.RowHeight := 45; Result.HeaderHeight := 50;
        end;
      gpCompacto:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 36; Result.HeaderHeight := 42;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 9; Result.FontScale := 1.15;
          Result.RowHeight := 40; Result.HeaderHeight := 48;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 8; Result.FontScale := 1.1;
          Result.RowHeight := 32; Result.HeaderHeight := 38;
        end;
    end;
  end
  else if ACategoria = rcQHD then
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 9; Result.FontScale := 1.1;
          Result.RowHeight := 38; Result.HeaderHeight := 44;
        end;
      gpCompacto:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 30; Result.HeaderHeight := 36;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 9; Result.FontScale := 1.05;
          Result.RowHeight := 34; Result.HeaderHeight := 40;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 28; Result.HeaderHeight := 34;
        end;
    end;
  end
  else if ACategoria = rcFullHD then
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 32; Result.HeaderHeight := 38;
        end;
      gpCompacto:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 24; Result.HeaderHeight := 30;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 30; Result.HeaderHeight := 36;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 22; Result.HeaderHeight := 28;
        end;
    end;
  end
  else if ACategoria = rcHDPlus then
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 28; Result.HeaderHeight := 34;
        end;
      gpCompacto:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 22; Result.HeaderHeight := 28;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 9; Result.FontScale := 1.0;
          Result.RowHeight := 26; Result.HeaderHeight := 32;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 20; Result.HeaderHeight := 26;
        end;
    end;
  end
  else if ACategoria = rcHD then
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 26; Result.HeaderHeight := 32;
        end;
      gpCompacto:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 20; Result.HeaderHeight := 26;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 24; Result.HeaderHeight := 30;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 18; Result.HeaderHeight := 24;
        end;
    end;
  end
  else
  begin
    case APerfil of
      gpDefault, gpLeitura:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 22; Result.HeaderHeight := 28;
        end;
      gpCompacto:
        begin
          Result.FontSize := 7; Result.FontScale := 1.0;
          Result.RowHeight := 18; Result.HeaderHeight := 24;
        end;
      gpFinanceiro:
        begin
          Result.FontSize := 8; Result.FontScale := 1.0;
          Result.RowHeight := 22; Result.HeaderHeight := 28;
        end;
      gpRelatorio:
        begin
          Result.FontSize := 7; Result.FontScale := 1.0;
          Result.RowHeight := 16; Result.HeaderHeight := 22;
        end;
    end;
  end;
end;

{ TSGIGridSettings }

class function TSGIGridSettings.Default: TSGIGridSettings;
var
  LCalib: TSGIResCalibracao;
begin
  Result := System.Default(TSGIGridSettings);

  TSGIGrid.DetectarMonitor;
  LCalib := TSGIGrid.CalibracaoParaCategoria(
    TSGIGrid.FCategoriaMonitor, gpDefault);

  Result.FontName     := 'Segoe UI';
  Result.FontSize     := LCalib.FontSize;
  Result.FontScale    := LCalib.FontScale;
  Result.FontNumName  := 'Consolas';
  Result.FontNumSize  := LCalib.FontSize;
  Result.RowHeight    := LCalib.RowHeight;
  Result.HeaderHeight := LCalib.HeaderHeight;

  Result.Options := [
    goZebrado, goFiltroLocalizado, goSortEnabled,
    goAutoSizeColumns, goShowSelection, goMultiSelect, goFilterEnabled,
    goSelecaoLinha
  ];
  Result.LinhasGrade := lgTodas;
  Result.Paginacao   := False;
end;

class function TSGIGridSettings.Compacto: TSGIGridSettings;
var
  LCalib: TSGIResCalibracao;
begin
  // [2026-06] Default já chama DetectarMonitor — removida chamada redundante
  Result := Default;
  LCalib := TSGIGrid.CalibracaoParaCategoria(TSGIGrid.FCategoriaMonitor, gpCompacto);
  Result.FontSize     := LCalib.FontSize;
  Result.FontNumSize  := LCalib.FontSize;
  Result.FontScale    := LCalib.FontScale;
  Result.RowHeight    := LCalib.RowHeight;
  Result.HeaderHeight := LCalib.HeaderHeight;
end;

class function TSGIGridSettings.Financeiro: TSGIGridSettings;
var
  LCalib: TSGIResCalibracao;
begin
  // [2026-06] Default já chama DetectarMonitor — removida chamada redundante
  Result := Default;
  LCalib := TSGIGrid.CalibracaoParaCategoria(TSGIGrid.FCategoriaMonitor, gpFinanceiro);
  Result.FontName     := 'Consolas';
  Result.FontSize     := LCalib.FontSize;
  Result.FontNumSize  := LCalib.FontSize;
  Result.FontScale    := LCalib.FontScale;
  Result.RowHeight    := LCalib.RowHeight;
  Result.HeaderHeight := LCalib.HeaderHeight;
end;

class function TSGIGridSettings.Leitura: TSGIGridSettings;
begin
  // [2026-06] Default já chama DetectarMonitor — removida chamada redundante
  Result := Default;
  Result.Options := Result.Options + [goReadOnly] - [goMultiSelect, goColumnDragging];
end;

class function TSGIGridSettings.Relatorio: TSGIGridSettings;
var
  LCalib: TSGIResCalibracao;
begin
  // [2026-06] Default já chama DetectarMonitor — removida chamada redundante
  Result := Default;
  LCalib := TSGIGrid.CalibracaoParaCategoria(TSGIGrid.FCategoriaMonitor, gpRelatorio);
  Result.FontSize     := LCalib.FontSize;
  Result.FontNumSize  := LCalib.FontSize;
  Result.FontScale    := LCalib.FontScale;
  Result.RowHeight    := LCalib.RowHeight;
  Result.HeaderHeight := LCalib.HeaderHeight;
  Result.Options      := [goZebrado, goAutoSizeColumns, goReadOnly, goFiltroLocalizado,
                          goSelecaoLinha];
end;

class function TSGIGridSettings.FromProfile(AProfile: TSGIGridProfile): TSGIGridSettings;
begin
  case AProfile of
    gpDefault:    Result := Default;
    gpCompacto:   Result := Compacto;
    gpFinanceiro: Result := Financeiro;
    gpLeitura:    Result := Leitura;
    gpRelatorio:  Result := Relatorio;
  else
    Result := Default;
  end;
end;

{ TSGIGrid - Privados }

class function TSGIGrid.AlignToGrid(AAlign: TSGIColumnAlign): TTMSFNCGraphicsTextAlign;
begin
  case AAlign of
    caLeft:   Result := gtaLeading;
    caCenter: Result := gtaCenter;
    caRight:  Result := gtaTrailing;
  else
    Result := gtaLeading;
  end;
end;

class procedure TSGIGrid.ApplyColorsForTheme(var ASettings: TSGIGridSettings);
begin
  if FUseCustomCorFundo then
    ASettings.CorFundo := FCorFundoCustom;

  if FDarkMode then
  begin
    if not FUseCustomCorFundo then
      ASettings.CorFundo := $00302520;
    ASettings.CorFundoAlternada := $00382E28;
    ASettings.CorTexto          := $00F0F0F0;
    ASettings.CorTextoHeader    := $00FFFFFF;
    ASettings.CorFundoHeader    := $00403530;
    ASettings.CorSelecaoFundo   := $00664428;   // linha: azul-aco
    ASettings.CorSelecaoTexto   := $00FFFFFF;
    ASettings.CorFocusFundo     := $00D77800;   // celula em foco: azul forte
    ASettings.CorFocusTexto     := $00FFFFFF;
    ASettings.CorLinha          := $00483E38;
    ASettings.CorFiltroMatch    := $0000AA00;
  end
  else
  begin
    if not FUseCustomCorFundo then
      ASettings.CorFundo := clWindow;
    ASettings.CorFundoAlternada := $00F5F5F5;
    ASettings.CorTexto          := clWindowText;
    ASettings.CorTextoHeader    := clWindowText;
    ASettings.CorFundoHeader    := $00E8E8E8;
    ASettings.CorSelecaoFundo   := $00F0D5B8;   // linha: azul-claro, texto original
    ASettings.CorSelecaoTexto   := clWindowText;
    ASettings.CorFocusFundo     := $00D77800;   // celula em foco: azul forte
    ASettings.CorFocusTexto     := clWhite;
    ASettings.CorLinha          := $00E4E4E4;   // discreta sobre o branco
    ASettings.CorFiltroMatch    := $0000CC00;
  end;

  { Por ultimo, para que a escolha do usuario ganhe do perfil e do tema. }
  AplicarPrefUsuario(ASettings);
end;

{ TSGIGridPrefUsuario }

class function TSGIGridPrefUsuario.Padrao: TSGIGridPrefUsuario;
begin
  Result := System.Default(TSGIGridPrefUsuario);
  Result.Zebrado      := False;
  Result.ZebraForca   := 2;
  Result.TamanhoFonte := 0;
  Result.AlturaLinha  := 0;
  Result.SelecaoLinha := True;
  Result.Paleta       := psAzul;
  Result.LinhasGrade  := lgTodas;
  Result.Paginacao    := False;
end;

class constructor TSGIGrid.Create;
begin
  FPrefUsuario := TSGIGridPrefUsuario.Padrao;
end;

class procedure TSGIGrid.AplicarPrefUsuario(var ASettings: TSGIGridSettings);
var
  P: TSGIGridPrefUsuario;
  LFator: Double;
begin
  P := FPrefUsuario;

  { Zebrado: a preferencia manda nos dois sentidos. O nivel 1 e' a faixa que
    o perfil sempre teve; 2 e 3 afastam mais do fundo. }
  if P.Zebrado then
    ASettings.Options := ASettings.Options + [goZebrado]
  else
    ASettings.Options := ASettings.Options - [goZebrado];
  if FDarkMode then
    case P.ZebraForca of
      1:   ASettings.CorFundoAlternada := $00382E28;
      3:   ASettings.CorFundoAlternada := $004C423C;
    else   ASettings.CorFundoAlternada := $00403630;
    end
  else
    case P.ZebraForca of
      1:   ASettings.CorFundoAlternada := $00F5F5F5;
      3:   ASettings.CorFundoAlternada := $00E0E0E0;
    else   ASettings.CorFundoAlternada := $00ECECEC;
    end;

  if P.TamanhoFonte <> 0 then
  begin
    ASettings.FontSize    := EnsureRange(ASettings.FontSize + P.TamanhoFonte, 6, 16);
    ASettings.FontNumSize := EnsureRange(ASettings.FontNumSize + P.TamanhoFonte, 6, 16);
  end;

  if P.AlturaLinha <> 0 then
  begin
    LFator := 1 + 0.15 * P.AlturaLinha;
    ASettings.RowHeight    := Round(ASettings.RowHeight * LFator);
    ASettings.HeaderHeight := Round(ASettings.HeaderHeight * LFator);
  end;

  if P.SelecaoLinha then
    ASettings.Options := ASettings.Options + [goSelecaoLinha]
  else
    ASettings.Options := ASettings.Options - [goSelecaoLinha];

  case P.Paleta of
    psAltoContraste:
      begin
        ASettings.CorSelecaoFundo := $0000FFFF;   // amarelo
        ASettings.CorSelecaoTexto := clBlack;
        ASettings.CorFocusFundo   := $00800000;   // azul-marinho
        ASettings.CorFocusTexto   := clWhite;
      end;
    psVerde:
      if FDarkMode then
      begin
        ASettings.CorSelecaoFundo := $00305030;
        ASettings.CorSelecaoTexto := clWhite;
        ASettings.CorFocusFundo   := $0050A050;
        ASettings.CorFocusTexto   := clWhite;
      end
      else
      begin
        ASettings.CorSelecaoFundo := $00D0F0D0;
        ASettings.CorSelecaoTexto := clWindowText;
        ASettings.CorFocusFundo   := $00208020;
        ASettings.CorFocusTexto   := clWhite;
      end;
    psCinza:
      if FDarkMode then
      begin
        ASettings.CorSelecaoFundo := $00606060;
        ASettings.CorSelecaoTexto := clWhite;
      end
      else
      begin
        ASettings.CorSelecaoFundo := $00E0E0E0;
        ASettings.CorSelecaoTexto := clWindowText;
      end;
    { psAzul: fica o que o tema definiu acima. }
  end;

  ASettings.LinhasGrade := P.LinhasGrade;
  ASettings.Paginacao   := P.Paginacao;
end;

class function TSGIGrid.CarregarPrefUsuario(AConn: TFDCustomConnection;
  AOpeCod: Integer): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  FPrefUsuario := TSGIGridPrefUsuario.Padrao;
  if (AConn = nil) or (not AConn.Connected) or (AOpeCod <= 0) then Exit;

  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := AConn;
      Q.SQL.Text :=
        'SELECT Zebrado, ZebraForca, TamanhoFonte, AlturaLinha, SelecaoLinha, ' +
        'Paleta, LinhasGrade, Paginacao ' +
        'FROM SGIUsuGridPref WHERE OPECod = ' + IntToStr(AOpeCod);
      Q.Open;
      if Q.Eof then Exit;

      FPrefUsuario.Zebrado      := Q.FieldByName('Zebrado').AsInteger = 1;
      FPrefUsuario.ZebraForca   := EnsureRange(Q.FieldByName('ZebraForca').AsInteger, 1, 3);
      FPrefUsuario.TamanhoFonte := EnsureRange(Q.FieldByName('TamanhoFonte').AsInteger, -1, 2);
      FPrefUsuario.AlturaLinha  := EnsureRange(Q.FieldByName('AlturaLinha').AsInteger, -1, 2);
      FPrefUsuario.SelecaoLinha := Q.FieldByName('SelecaoLinha').AsInteger = 1;
      FPrefUsuario.Paleta       := TSGIPaletaSelecao(EnsureRange(
        Q.FieldByName('Paleta').AsInteger, 0, Ord(High(TSGIPaletaSelecao))));
      FPrefUsuario.LinhasGrade  := TSGILinhasGrade(EnsureRange(
        Q.FieldByName('LinhasGrade').AsInteger, 0, Ord(High(TSGILinhasGrade))));
      FPrefUsuario.Paginacao    := Q.FieldByName('Paginacao').AsInteger = 1;
      Result := True;
    except
      { Tabela ainda nao criada nesta base (script grid_pref_usuario_01) ou
        banco indisponivel: segue no padrao, sem caixa de mensagem no login. }
      FPrefUsuario := TSGIGridPrefUsuario.Padrao;
    end;
  finally
    Q.Free;
  end;
end;

class procedure TSGIGrid.SalvarPrefUsuario(AConn: TFDCustomConnection;
  AOpeCod: Integer; const APref: TSGIGridPrefUsuario);
var
  Q: TFDQuery;
  sCod: string;
  function B(AValor: Boolean): string;
  begin
    if AValor then Result := '1' else Result := '0';
  end;
begin
  sCod := IntToStr(AOpeCod);
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    Q.SQL.Text :=
      'IF EXISTS (SELECT 1 FROM SGIUsuGridPref WHERE OPECod = ' + sCod + ') ' +
      'UPDATE SGIUsuGridPref SET ' +
      '  Zebrado = '      + B(APref.Zebrado) +
      ', ZebraForca = '   + IntToStr(APref.ZebraForca) +
      ', TamanhoFonte = ' + IntToStr(APref.TamanhoFonte) +
      ', AlturaLinha = '  + IntToStr(APref.AlturaLinha) +
      ', SelecaoLinha = ' + B(APref.SelecaoLinha) +
      ', Paleta = '       + IntToStr(Ord(APref.Paleta)) +
      ', LinhasGrade = '  + IntToStr(Ord(APref.LinhasGrade)) +
      ', Paginacao = '    + B(APref.Paginacao) +
      ', DtAtualizacao = GETDATE() ' +
      'WHERE OPECod = ' + sCod + ' ' +
      'ELSE ' +
      'INSERT INTO SGIUsuGridPref (OPECod, Zebrado, ZebraForca, TamanhoFonte, ' +
      '  AlturaLinha, SelecaoLinha, Paleta, LinhasGrade, Paginacao) VALUES (' +
      sCod + ', ' + B(APref.Zebrado) + ', ' + IntToStr(APref.ZebraForca) + ', ' +
      IntToStr(APref.TamanhoFonte) + ', ' + IntToStr(APref.AlturaLinha) + ', ' +
      B(APref.SelecaoLinha) + ', ' + IntToStr(Ord(APref.Paleta)) + ', ' +
      IntToStr(Ord(APref.LinhasGrade)) + ', ' + B(APref.Paginacao) + ')';
    Q.ExecSQL;
    FPrefUsuario := APref;
  finally
    Q.Free;
  end;
end;

class function TSGIGrid.SidesDaGrade(ALinhas: TSGILinhasGrade;
  ACabecalho: Boolean): TTMSFNCGraphicsSides;
begin
  case ALinhas of
    lgHorizontais: Result := [gsBottom];
    lgNenhuma:     if ACabecalho then Result := [gsBottom] else Result := [];
  else
    Result := [gsLeft, gsTop, gsRight, gsBottom];
  end;
end;

class procedure TSGIGrid.ApplyLocalizationPTBR(AGrid: TTMSFNCDataGrid);
begin
  with AGrid.Options.Localization do
  begin
    FilterAllText                    := '(Todos)';
    FilterClearButtonHint            := 'Limpar Filtro';
    FilterEditPrompt                 := 'Filtrar';
    FilterEmptyText                  := '(Vazio)';
    FilterNotEmptyText               := '(Não Vazio)';
    FilterSortButtonAscendingHint    := 'Ordenar Crescente';
    FilterSortButtonAscendingText    := 'Ordenar Crescente';
    FilterSortButtonDescendingHint   := 'Ordenar Decrescente';
    FilterSortButtonDescendingText   := 'Ordenar Decrescente';
    FilterTypeButtonHint             := 'Tipo de Filtro';
    FilterTypeContainsText           := 'Contém';
    FilterTypeEmptyText              := 'Vazio';
    FilterTypeEndsWithText           := 'Termina com';
    FilterTypeEqualText              := 'Igual a';
    FilterTypeLargerOrEqualThanText  := 'Maior ou igual a';
    FilterTypeLargerThanText         := 'Maior que';
    FilterTypeNotContainsText        := 'Não contém';
    FilterTypeNotEmptyText           := 'Não Vazio';
    FilterTypeNotEqualText           := 'Diferente de';
    FilterTypeSmallerOrEqualThanText := 'Menor ou igual a';
    FilterTypeSmallerThanText        := 'Menor que';
    FilterTypeStartsWithText         := 'Começa com';
  end;
end;

class function TSGIGrid.NaEscala(AGrid: TTMSFNCDataGrid;
  const ASettings: TSGIGridSettings): TSGIGridSettings;
var
  LFator: Double;
begin
  Result := ASettings;
  LFator := TSGIGridZoom.Fator(AGrid);
  if SameValue(LFator, 1.0, 0.001) then Exit;

  Result.FontSize     := Max(6, Round(ASettings.FontSize * LFator));
  Result.FontNumSize  := Max(6, Round(ASettings.FontNumSize * LFator));
  Result.RowHeight    := Round(ASettings.RowHeight * LFator);
  Result.HeaderHeight := Round(ASettings.HeaderHeight * LFator);
end;

class function TSGIGrid.LarguraNaEscala(AGrid: TTMSFNCDataGrid; ALargura: Integer): Integer;
begin
  Result := Round(ALargura * TSGIGridZoom.Fator(AGrid));
end;

class procedure TSGIGrid.ApplyOptionsToGrid(AGrid: TTMSFNCDataGrid;
  const ASettings: TSGIGridSettings);
var
  LS: TSGIGridSettings;
begin
  LS := NaEscala(AGrid, ASettings);

  // AdaptToStyle deixa o VCL Style mandar na cor das celulas e ignorar o que
  // e definido aqui — inclusive a cor da fonte do cabecalho, que dependendo
  // do tema ativo sai igual ao fundo e o texto "some". Como o TSGIGrid define
  // toda a paleta (fundo, texto, header, selecao, zebrado), o style nao tem o
  // que acrescentar. Mesmo motivo do AdaptToStyle := False em uCadSGI e
  // uConsultaSGI.
  AGrid.AdaptToStyle := False;

  AGrid.GlobalFont.Name  := ASettings.FontName;
  AGrid.GlobalFont.Size  := LS.FontSize;
  AGrid.GlobalFont.Scale := ASettings.FontScale;
  AGrid.DefaultRowHeight := LS.RowHeight;

  AGrid.Options.Sorting.Enabled                     := goSortEnabled in ASettings.Options;
  AGrid.Options.Column.Stretching.Enabled           := goStretching in ASettings.Options;
  AGrid.Options.Mouse.ColumnDragging                := goColumnDragging in ASettings.Options;
  AGrid.Options.Mouse.ColumnSizing                  := goColumnSizing in ASettings.Options;
  AGrid.Options.Mouse.TouchScrolling                := goTouchScrolling in ASettings.Options;
  AGrid.Options.Selection.ShowSelectionInFixedCells := goShowSelection in ASettings.Options;

  { Ordem importa: linha inteira ganha do multiseleção, que ganha da célula.
    Linha + multiseleção = faixa de linhas (Shift), o modo da grid de
    andamentos do cadastro; linha sozinha = uma linha só. }
  if goSelecaoLinha in ASettings.Options then
  begin
    if goMultiSelect in ASettings.Options then
      AGrid.Options.Selection.Mode := TTMSFNCDataGridSelectionMode.gsmRowRange
    else
      AGrid.Options.Selection.Mode := TTMSFNCDataGridSelectionMode.gsmSingleRow;
  end
  else if goMultiSelect in ASettings.Options then
  begin
    AGrid.Options.Selection.Mode := TTMSFNCDataGridSelectionMode.gsmCellRange;
    AGrid.Options.Mouse.FixedCellSelection := [
      gfcsAll, gfcsRow, gfcsColumn, gfcsRowRange,
      gfcsColumnRange, gfcsDisjunctRow, gfcsDisjunctColumn
    ];
  end
  else
    AGrid.Options.Selection.Mode := TTMSFNCDataGridSelectionMode.gsmSingleCell;

  LigarCopiaCelula(AGrid);

  AGrid.Options.Filtering.Enabled := goFilterEnabled in ASettings.Options;

  { Filtro em mais de uma coluna acumula (E). Sem isto o FNC faz Filter.Clear
    a cada escolha no dropdown e o filtro da coluna anterior se desfaz -
    pedido de usuaria no monitor de custas em 26/11. A lista da segunda coluna
    ja vem so' com os valores das linhas que sobraram do primeiro filtro. }
  if AGrid.Options.Filtering.Enabled then
    AGrid.Options.Filtering.MultiColumn := True;

  if goFiltroLocalizado in ASettings.Options then
    ApplyLocalizationPTBR(AGrid);

  AGrid.Fill.Color := ASettings.CorFundo;

  { Sem isto a BandLayout nunca e usada: o componente nasce com Banding
    desligado e o .dfm nao mexe nisso. }
  AGrid.Options.Banding.Enabled := goZebrado in ASettings.Options;

  { Cabecalho um pouco mais alto que a linha de dados, como a calibracao por
    resolucao sempre previu. Grid que chama AutoSizeGrid depois recalcula as
    alturas e passa por cima - e o comportamento dela, nao deste ponto. }
  if (AGrid.FixedRowCount > 0) and (AGrid.RowCount > 0) then
    AGrid.RowHeights[0] := LS.HeaderHeight;

  { Paginacao do proprio componente: a pagina e' o que cabe na tela e o
    rodape ganha os botoes de navegacao. So' mostra o rodape quando liga,
    para nao esconder o rodape de quem o usa para outra coisa (SetupFooterBar). }
  AGrid.Paging                := ASettings.Paginacao;
  AGrid.Footer.Paging.Visible := ASettings.Paginacao;
  AGrid.Footer.Paging.PageInfoFormat     := 'Página %d de %d';
  AGrid.Footer.Paging.PageSelectorFormat := 'Página %d';
  if ASettings.Paginacao then
    AGrid.Footer.Visible := True;
end;

{ Cor das linhas da grade. Cada layout desenha a propria borda com o seu
  Stroke (Layout.Sides); o valor vinha do .dfm e nunca era trocado por tema. }
class procedure TSGIGrid.AplicarCorLinha(ALayout: TTMSFNCDataGridCellLayout;
  ACor: TColor; const ASides: TTMSFNCGraphicsSides);
begin
  ALayout.Stroke.Color := ACor;
  ALayout.Sides        := ASides;
end;

class procedure TSGIGrid.ApplyCellAppearanceColors(AGrid: TTMSFNCDataGrid;
  const ASettings: TSGIGridSettings);
var
  LS: TSGIGridSettings;
begin
  LS := NaEscala(AGrid, ASettings);

  AGrid.CellAppearance.FixedLayout.Font.Color         := ASettings.CorTextoHeader;
  AGrid.CellAppearance.FixedLayout.Font.Name          := ASettings.FontName;
  AGrid.CellAppearance.FixedLayout.Font.Size          := LS.FontSize;
  AGrid.CellAppearance.FixedLayout.Font.Style         := [fsBold];
  AGrid.CellAppearance.FixedLayout.Fill.Color         := ASettings.CorFundoHeader;
  AGrid.CellAppearance.FixedLayout.Fill.ColorTo       := ASettings.CorFundoHeader;
  AGrid.CellAppearance.FixedLayout.Fill.ColorMirror   := ASettings.CorFundoHeader;
  AGrid.CellAppearance.FixedLayout.Fill.ColorMirrorTo := ASettings.CorFundoHeader;

  AGrid.CellAppearance.NormalLayout.Font.Color         := ASettings.CorTexto;
  AGrid.CellAppearance.NormalLayout.Font.Name          := ASettings.FontName;
  AGrid.CellAppearance.NormalLayout.Font.Size          := LS.FontSize;
  AGrid.CellAppearance.NormalLayout.Fill.Color         := ASettings.CorFundo;
  AGrid.CellAppearance.NormalLayout.Fill.ColorTo       := ASettings.CorFundo;
  AGrid.CellAppearance.NormalLayout.Fill.ColorMirror   := ASettings.CorFundo;
  AGrid.CellAppearance.NormalLayout.Fill.ColorMirrorTo := ASettings.CorFundo;

  if goZebrado in ASettings.Options then
  begin
    AGrid.CellAppearance.BandLayout.Fill.Color         := ASettings.CorFundoAlternada;
    AGrid.CellAppearance.BandLayout.Fill.ColorTo       := ASettings.CorFundoAlternada;
    AGrid.CellAppearance.BandLayout.Fill.ColorMirror   := ASettings.CorFundoAlternada;
    AGrid.CellAppearance.BandLayout.Fill.ColorMirrorTo := ASettings.CorFundoAlternada;
  end
  else
  begin
    AGrid.CellAppearance.BandLayout.Fill.Color         := ASettings.CorFundo;
    AGrid.CellAppearance.BandLayout.Fill.ColorTo       := ASettings.CorFundo;
    AGrid.CellAppearance.BandLayout.Fill.ColorMirror   := ASettings.CorFundo;
    AGrid.CellAppearance.BandLayout.Fill.ColorMirrorTo := ASettings.CorFundo;
  end;
  AGrid.CellAppearance.BandLayout.Font.Color := ASettings.CorTexto;
  AGrid.CellAppearance.BandLayout.Font.Name  := ASettings.FontName;
  AGrid.CellAppearance.BandLayout.Font.Size  := LS.FontSize;

  // Linha de cabecalho do grupo e linha de total, quando a grid esta agrupada.
  // Ficavam de fora daqui, entao mantinham o claro padrao do componente e
  // apareciam brancas no tema escuro - defeito que so aparecia depois que
  // alguem agrupava, por isso passou tanto tempo despercebido.
  // O grupo usa a cor do cabecalho fixo de proposito: e' cabecalho, e assim
  // fica coerente com o topo da grid em qualquer tema.
  AGrid.CellAppearance.GroupLayout.Fill.Color         := ASettings.CorFundoHeader;
  AGrid.CellAppearance.GroupLayout.Fill.ColorTo       := ASettings.CorFundoHeader;
  AGrid.CellAppearance.GroupLayout.Fill.ColorMirror   := ASettings.CorFundoHeader;
  AGrid.CellAppearance.GroupLayout.Fill.ColorMirrorTo := ASettings.CorFundoHeader;
  AGrid.CellAppearance.GroupLayout.Font.Color         := ASettings.CorTextoHeader;
  AGrid.CellAppearance.GroupLayout.Font.Name          := ASettings.FontName;
  AGrid.CellAppearance.GroupLayout.Font.Size          := LS.FontSize;
  AGrid.CellAppearance.GroupLayout.Font.Style         := [fsBold];

  AGrid.CellAppearance.SummaryLayout.Fill.Color         := ASettings.CorFundoHeader;
  AGrid.CellAppearance.SummaryLayout.Fill.ColorTo       := ASettings.CorFundoHeader;
  AGrid.CellAppearance.SummaryLayout.Fill.ColorMirror   := ASettings.CorFundoHeader;
  AGrid.CellAppearance.SummaryLayout.Fill.ColorMirrorTo := ASettings.CorFundoHeader;
  AGrid.CellAppearance.SummaryLayout.Font.Color         := ASettings.CorTextoHeader;
  AGrid.CellAppearance.SummaryLayout.Font.Name          := ASettings.FontName;
  AGrid.CellAppearance.SummaryLayout.Font.Size          := LS.FontSize;

  AGrid.CellAppearance.SelectedLayout.Fill.Color         := ASettings.CorSelecaoFundo;
  AGrid.CellAppearance.SelectedLayout.Fill.ColorTo       := ASettings.CorSelecaoFundo;
  AGrid.CellAppearance.SelectedLayout.Fill.ColorMirror   := ASettings.CorSelecaoFundo;
  AGrid.CellAppearance.SelectedLayout.Fill.ColorMirrorTo := ASettings.CorSelecaoFundo;
  AGrid.CellAppearance.SelectedLayout.Font.Color         := ASettings.CorSelecaoTexto;

  AGrid.CellAppearance.FocusedLayout.Fill.Color         := ASettings.CorFocusFundo;
  AGrid.CellAppearance.FocusedLayout.Fill.ColorTo       := ASettings.CorFocusFundo;
  AGrid.CellAppearance.FocusedLayout.Fill.ColorMirror   := ASettings.CorFocusFundo;
  AGrid.CellAppearance.FocusedLayout.Fill.ColorMirrorTo := ASettings.CorFocusFundo;
  AGrid.CellAppearance.FocusedLayout.Font.Color         := ASettings.CorFocusTexto;

  AGrid.CellAppearance.FilterMatchLayout.Fill.Color := ASettings.CorFundo;
  AGrid.CellAppearance.FilterMatchLayout.Font.Color := ASettings.CorFiltroMatch;

  AplicarCorLinha(AGrid.CellAppearance.NormalLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.CellAppearance.BandLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.CellAppearance.FixedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.CellAppearance.FixedSelectedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.CellAppearance.GroupLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.CellAppearance.SummaryLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.CellAppearance.SelectedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.CellAppearance.FocusedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.CellAppearance.FilterMatchLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
end;

class procedure TSGIGrid.ApplyColorsToColumns(AGrid: TTMSFNCDataGrid;
  const ASettings: TSGIGridSettings);
var
  I: Integer;
  LS: TSGIGridSettings;
begin
  LS := NaEscala(AGrid, ASettings);

  for I := 0 to AGrid.Columns.Count - 1 do
  begin
    AGrid.Columns[I].Appearance.NormalLayout.Fill.Color := ASettings.CorFundo;
    AGrid.Columns[I].Appearance.NormalLayout.Font.Color := ASettings.CorTexto;
    AGrid.Columns[I].Appearance.NormalLayout.Font.Name  := ASettings.FontName;
    AGrid.Columns[I].Appearance.NormalLayout.Font.Size  := LS.FontSize;

    if goZebrado in ASettings.Options then
      AGrid.Columns[I].Appearance.BandLayout.Fill.Color := ASettings.CorFundoAlternada
    else
      AGrid.Columns[I].Appearance.BandLayout.Fill.Color := ASettings.CorFundo;
    AGrid.Columns[I].Appearance.BandLayout.Font.Color := ASettings.CorTexto;
    AGrid.Columns[I].Appearance.BandLayout.Font.Name  := ASettings.FontName;
    AGrid.Columns[I].Appearance.BandLayout.Font.Size  := LS.FontSize;

    AGrid.Columns[I].Appearance.FixedLayout.Fill.Color := ASettings.CorFundoHeader;
    AGrid.Columns[I].Appearance.FixedLayout.Font.Color := ASettings.CorTextoHeader;
    AGrid.Columns[I].Appearance.FixedLayout.Font.Name  := ASettings.FontName;
    AGrid.Columns[I].Appearance.FixedLayout.Font.Size  := LS.FontSize;
    AGrid.Columns[I].Appearance.FixedLayout.Font.Style := [fsBold];

    AGrid.Columns[I].Appearance.SelectedLayout.Fill.Color         := ASettings.CorSelecaoFundo;
    AGrid.Columns[I].Appearance.SelectedLayout.Fill.ColorTo       := ASettings.CorSelecaoFundo;
    AGrid.Columns[I].Appearance.SelectedLayout.Fill.ColorMirror   := ASettings.CorSelecaoFundo;
    AGrid.Columns[I].Appearance.SelectedLayout.Fill.ColorMirrorTo := ASettings.CorSelecaoFundo;
    AGrid.Columns[I].Appearance.SelectedLayout.Font.Color         := ASettings.CorSelecaoTexto;

    AGrid.Columns[I].Appearance.FocusedLayout.Fill.Color         := ASettings.CorFocusFundo;
    AGrid.Columns[I].Appearance.FocusedLayout.Fill.ColorTo       := ASettings.CorFocusFundo;
    AGrid.Columns[I].Appearance.FocusedLayout.Fill.ColorMirror   := ASettings.CorFocusFundo;
    AGrid.Columns[I].Appearance.FocusedLayout.Fill.ColorMirrorTo := ASettings.CorFocusFundo;
    AGrid.Columns[I].Appearance.FocusedLayout.Font.Color         := ASettings.CorFocusTexto;

    AGrid.Columns[I].Appearance.FilterMatchLayout.Fill.Color := ASettings.CorFundo;
    AGrid.Columns[I].Appearance.FilterMatchLayout.Font.Color := ASettings.CorFiltroMatch;

    { Mexer em Columns[I].Appearance adiciona gcsAppearance a' coluna e a
      partir dai e ELA que manda, nao o CellAppearance da grid - por isso a
      cor da linha tem que ir aqui tambem. }
    AplicarCorLinha(AGrid.Columns[I].Appearance.NormalLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, False));
    AplicarCorLinha(AGrid.Columns[I].Appearance.BandLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, False));
    AplicarCorLinha(AGrid.Columns[I].Appearance.FixedLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, True));
    AplicarCorLinha(AGrid.Columns[I].Appearance.FixedSelectedLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, True));
    AplicarCorLinha(AGrid.Columns[I].Appearance.GroupLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, True));
    AplicarCorLinha(AGrid.Columns[I].Appearance.SummaryLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, True));
    AplicarCorLinha(AGrid.Columns[I].Appearance.SelectedLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, False));
    AplicarCorLinha(AGrid.Columns[I].Appearance.FocusedLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, False));
    AplicarCorLinha(AGrid.Columns[I].Appearance.FilterMatchLayout, ASettings.CorLinha,
      SidesDaGrade(ASettings.LinhasGrade, False));
  end;
end;

class procedure TSGIGrid.ApplyColorsToSingleColumn(AGrid: TTMSFNCDataGrid;
  AColIndex: Integer; const ASettings: TSGIGridSettings;
  AUseNumericFont: Boolean);
var
  LFontName: string;
  LFontSize: Integer;
  LS: TSGIGridSettings;
begin
  if (AColIndex < 0) or (AColIndex >= AGrid.Columns.Count) then Exit;

  LS := NaEscala(AGrid, ASettings);
  if AUseNumericFont then
  begin
    LFontName := ASettings.FontNumName;
    LFontSize := LS.FontNumSize;
  end
  else
  begin
    LFontName := ASettings.FontName;
    LFontSize := LS.FontSize;
  end;

  AGrid.Columns[AColIndex].Appearance.NormalLayout.Fill.Color := ASettings.CorFundo;
  AGrid.Columns[AColIndex].Appearance.NormalLayout.Font.Color := ASettings.CorTexto;
  AGrid.Columns[AColIndex].Appearance.NormalLayout.Font.Name  := LFontName;
  AGrid.Columns[AColIndex].Appearance.NormalLayout.Font.Size  := LFontSize;

  if goZebrado in ASettings.Options then
    AGrid.Columns[AColIndex].Appearance.BandLayout.Fill.Color := ASettings.CorFundoAlternada
  else
    AGrid.Columns[AColIndex].Appearance.BandLayout.Fill.Color := ASettings.CorFundo;
  AGrid.Columns[AColIndex].Appearance.BandLayout.Font.Color := ASettings.CorTexto;
  AGrid.Columns[AColIndex].Appearance.BandLayout.Font.Name  := LFontName;
  AGrid.Columns[AColIndex].Appearance.BandLayout.Font.Size  := LFontSize;

  AGrid.Columns[AColIndex].Appearance.FixedLayout.Fill.Color := ASettings.CorFundoHeader;
  AGrid.Columns[AColIndex].Appearance.FixedLayout.Font.Color := ASettings.CorTextoHeader;
  AGrid.Columns[AColIndex].Appearance.FixedLayout.Font.Name  := ASettings.FontName;
  AGrid.Columns[AColIndex].Appearance.FixedLayout.Font.Size  := LS.FontSize;
  AGrid.Columns[AColIndex].Appearance.FixedLayout.Font.Style := [fsBold];

  AGrid.Columns[AColIndex].Appearance.SelectedLayout.Fill.Color         := ASettings.CorSelecaoFundo;
  AGrid.Columns[AColIndex].Appearance.SelectedLayout.Fill.ColorTo       := ASettings.CorSelecaoFundo;
  AGrid.Columns[AColIndex].Appearance.SelectedLayout.Fill.ColorMirror   := ASettings.CorSelecaoFundo;
  AGrid.Columns[AColIndex].Appearance.SelectedLayout.Fill.ColorMirrorTo := ASettings.CorSelecaoFundo;
  AGrid.Columns[AColIndex].Appearance.SelectedLayout.Font.Color         := ASettings.CorSelecaoTexto;

  AGrid.Columns[AColIndex].Appearance.FocusedLayout.Fill.Color         := ASettings.CorFocusFundo;
  AGrid.Columns[AColIndex].Appearance.FocusedLayout.Fill.ColorTo       := ASettings.CorFocusFundo;
  AGrid.Columns[AColIndex].Appearance.FocusedLayout.Fill.ColorMirror   := ASettings.CorFocusFundo;
  AGrid.Columns[AColIndex].Appearance.FocusedLayout.Fill.ColorMirrorTo := ASettings.CorFocusFundo;
  AGrid.Columns[AColIndex].Appearance.FocusedLayout.Font.Color         := ASettings.CorFocusTexto;

  AGrid.Columns[AColIndex].Appearance.FilterMatchLayout.Fill.Color := ASettings.CorFundo;
  AGrid.Columns[AColIndex].Appearance.FilterMatchLayout.Font.Color := ASettings.CorFiltroMatch;

  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.NormalLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.BandLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.FixedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.FixedSelectedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.GroupLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.SummaryLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, True));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.SelectedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.FocusedLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
  AplicarCorLinha(AGrid.Columns[AColIndex].Appearance.FilterMatchLayout, ASettings.CorLinha,
    SidesDaGrade(ASettings.LinhasGrade, False));
end;

// ---------------------------------------------------------------------------
// Ordem das condicoes E' a regra. Um processo cancelado E em atraso e
// cancelado, nao atrasado - quem vier antes ganha. Extraido de
// TfConsultaSGI.GetCorLinha sem mudar uma linha da logica.
// ---------------------------------------------------------------------------
class function TSGIGrid.CorDaSituacao(const ATexto: string): TColor;
begin
  if ATexto = 'Web' then
    Result := clWebOrange

  else if ATexto = 'Suspenso' then
  begin
    if DarkMode then Result := $00FF80C0 else Result := clPurple;
  end

  else if ATexto = 'Concluído' then
  begin
    if DarkMode then Result := clLime else Result := clNavy;
  end

  else if ATexto = 'Cancelado' then
  begin
    if DarkMode then Result := $008080FF else Result := clMaroon;
  end

  else if ATexto = 'Em Atraso' then
  begin
    if DarkMode then Result := $008080FF else Result := clRed;
  end

  else if ATexto = 'A Vencer' then
  begin
    if DarkMode then Result := clLime else Result := clGreen;
  end

  { Faturas (Monitor de Faturas): a linha inteira segue a situacao da fatura,
    como a consulta faz com o processo. 'Aberta' cai no padrao abaixo. }
  else if ATexto = 'Paga' then
  begin
    if DarkMode then Result := clLime else Result := clGreen;
  end

  else if ATexto = 'Parcial' then
    Result := clWebOrange

  else if ATexto = 'Atrasada' then
  begin
    if DarkMode then Result := $008080FF else Result := clRed;
  end

  else   { Em Dia / Aberta }
  begin
    if DarkMode then Result := clWhite else Result := clBlack;
  end;
end;

// ---------------------------------------------------------------------------
// UMA cascata, nao duas. Ate 13/09/2026 esta funcao repetia condicao por
// condicao o que a SituacaoDoProcesso ja decidia, e manter as duas em sincronia
// era disciplina - bastava alguem mexer numa para a linha passar a se
// contradizer, com cor de cancelado e texto de em atraso. Agora a situacao
// decide, e a cor vem dela.
// ---------------------------------------------------------------------------
class function TSGIGrid.CorDaLinhaProcesso(
  ASOLIWEB, ASOLISuspenso, ASOLIStatus, ASOLICancelamento,
  ASuspensaoTemporaria, ASOLIDeleted, AQtdDias: Integer): TColor;
begin
  Result := CorDaSituacao(SituacaoDoProcesso(
    ASOLIWEB, ASOLISuspenso, ASOLIStatus, ASOLICancelamento,
    ASuspensaoTemporaria, ASOLIDeleted, AQtdDias));
end;

// ---------------------------------------------------------------------------
// Mesma cascata da CorDaLinhaProcesso, palavra por palavra. Se uma mudar, a
// outra muda junto - e' o mesmo julgamento dito de duas formas.
// ---------------------------------------------------------------------------
class function TSGIGrid.SituacaoDoProcesso(
  ASOLIWEB, ASOLISuspenso, ASOLIStatus, ASOLICancelamento,
  ASuspensaoTemporaria, ASOLIDeleted, AQtdDias: Integer): string;
begin
  if ASOLIWEB = 1 then
    Result := 'Web'
  else if ASOLISuspenso = 99 then
    Result := 'Suspenso'
  else if ASOLIStatus = 100 then
    Result := 'Concluído'
  else if ASOLICancelamento = 1 then
    Result := 'Cancelado'
  else if (ASOLISuspenso = 1) or (ASuspensaoTemporaria = 1) then
    Result := 'Suspenso'
  else if (ASOLIDeleted = 1) or (AQtdDias < 0) then
    Result := 'Em Atraso'
  else if AQtdDias = 0 then
    Result := 'A Vencer'
  else
    Result := 'Em Dia';
end;

// ---------------------------------------------------------------------------
// As cores estao em BGR porque e' assim que o TTMSFNCGraphics as recebe - o
// comentario ao lado de cada uma e' o RGB equivalente, que e' como elas foram
// escolhidas.
// ---------------------------------------------------------------------------
class function TSGIGrid.CorDoChipSituacao(const ATexto: string): TColor;
begin
  { BGR, com o RGB equivalente ao lado - foi assim que as cores foram
    escolhidas, e e assim que o TTMSFNCGraphics as recebe. }
  if      ATexto = 'Web'       then Result := $001673F9   // laranja  F97316
  else if ATexto = 'Suspenso'  then Result := $00F755A8   // roxo     A855F7
  else if ATexto = 'Concluído' then Result := $00AF401E   // azul     1E40AF
  else if ATexto = 'Cancelado' then Result := $001B1B99   // marrom   991B1B
  else if ATexto = 'Em Atraso' then Result := $004444EF   // vermelho EF4444
  else if ATexto = 'A Vencer'  then Result := $005EC522   // verde    22C55E
  else if ATexto = 'Em Dia'    then Result := $00514137   // cinza    374151
  { Faturas: situacao e situacao do pagamento (Monitor de Faturas) }
  else if ATexto = 'Paga'             then Result := $004AA316   // verde    16A34A
  else if ATexto = 'Parcial'          then Result := $000B9EF5   // ambar    F59E0B
  else if ATexto = 'Atrasada'         then Result := $004444EF   // vermelho EF4444
  else if ATexto = 'Aberta'           then Result := $00514137   // cinza    374151
  else if ATexto = 'Em Aberto'        then Result := $00514137   // cinza    374151
  else if ATexto = 'Pagto no prazo'   then Result := $005EC522   // verde    22C55E
  else if ATexto = 'Pagto com atraso' then Result := $000B9EF5   // ambar    F59E0B
  else if ATexto = 'Vencido'          then Result := $004444EF   // vermelho EF4444
  else Result := clNone;
end;

class function TSGIGrid.DesenharChipSituacao(AGraphics: TTMSFNCGraphics;
  const ARect: TRectF; const ATexto: string): Boolean;
var
  r: TRectF;
  cFundo: TTMSFNCGraphicsColor;
  cFonte: TTMSFNCGraphicsColor;
  sSimbolo: string;
begin
  Result := True;
  cFonte := gcWhite;

  { A cor sai da CorDoChipSituacao - uma tabela so' para a tela e para o Excel.
    Aqui fica o que e' do DESENHO: o simbolo na frente do texto. }
  cFundo := CorDoChipSituacao(ATexto);
  if cFundo = clNone then Exit(False);

  if      ATexto = 'Web'       then sSimbolo := #$2295
  else if ATexto = 'Suspenso'  then sSimbolo := #$25B2
  else if ATexto = 'Concluído' then sSimbolo := #$2714
  else if ATexto = 'Cancelado' then sSimbolo := #$2296
  else if ATexto = 'Em Atraso' then sSimbolo := #$26A0
  else if ATexto = 'A Vencer'  then sSimbolo := #$2714
  { faturas }
  else if ATexto = 'Paga'             then sSimbolo := #$2714
  else if ATexto = 'Pagto no prazo'   then sSimbolo := #$2714
  else if ATexto = 'Parcial'          then sSimbolo := #$25B2
  else if ATexto = 'Pagto com atraso' then sSimbolo := #$25B2
  else if ATexto = 'Atrasada'         then sSimbolo := #$26A0
  else if ATexto = 'Vencido'          then sSimbolo := #$26A0
  else sSimbolo := #$2605;

  AGraphics.Stroke.Kind := gskNone;
  r := ARect;
  InflateRectEx(r, -5, -5);

  AGraphics.Fill.Color := cFundo;
  AGraphics.DrawRoundRectangle(r);
  AGraphics.Font.Color := cFonte;
  AGraphics.DrawText(r, sSimbolo + ' ' + ATexto, False, gtaCenter, gtaCenter);
end;

class function TSGIGrid.DesenharChipDias(AGraphics: TTMSFNCGraphics;
  const ARect: TRectF; const ATexto: string): Boolean;
var
  r: TRectF;
  nDias: Integer;
  cFundo, cFonte: TTMSFNCGraphicsColor;
  sSimbolo: string;
begin
  Result := False;
  if Trim(ATexto) = '' then Exit;
  if not TryStrToInt(Trim(ATexto), nDias) then Exit;

  cFonte := gcWhite;

  if nDias <= 90 then
  begin
    cFundo := $0022C55E;  sSimbolo := #$2605;                  // verde
  end
  else if nDias <= 120 then
  begin
    cFundo := $00D97706;  sSimbolo := #$2605;                  // azul
  end
  else if nDias <= 180 then
  begin
    cFundo := $0000B4D8;  sSimbolo := #$26A0;                  // amarelo
    cFonte := $00001A6B;  // texto escuro: branco no amarelo nao se le
  end
  else
  begin
    cFundo := $004444EF;  sSimbolo := #$26A0;                  // vermelho
  end;

  AGraphics.Stroke.Kind := gskNone;
  r := ARect;
  InflateRectEx(r, -5, -5);

  AGraphics.Fill.Color := cFundo;
  AGraphics.DrawRoundRectangle(r);
  AGraphics.Font.Color := cFonte;
  AGraphics.DrawText(r, sSimbolo + ' ' + ATexto, False, gtaCenter, gtaCenter);
  Result := True;
end;

{ Métodos públicos }

// [2026-06] BuildSettings — encapsula FromProfile + ApplyColorsForTheme
// Use quando precisar de LSettings fora da unit, especialmente em loops,
// para evitar recriar o record e reaplicar tema N× por coluna
class function TSGIGrid.BuildSettings(AProfile: TSGIGridProfile): TSGIGridSettings;
begin
  Result := TSGIGridSettings.FromProfile(AProfile);
  ApplyColorsForTheme(Result);
end;

class procedure TSGIGrid.Apply(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile; AColumnCount: Integer; AInitialRows: Integer;
  const AHeaders: array of string; AExtraOptions: TSGIGridOptions);
var
  LSettings: TSGIGridSettings;
  I: Integer;
begin
  LSettings := TSGIGridSettings.FromProfile(AProfile);
  LSettings.Options := LSettings.Options + AExtraOptions;
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    AGrid.Clear;
    AGrid.ColumnCount := AColumnCount;
    AGrid.RowCount := AInitialRows + 1;

    for I := 0 to High(AHeaders) do
      if I < AGrid.Columns.Count then
        AGrid.Columns[I].Header := AHeaders[I];

    ApplyOptionsToGrid(AGrid, LSettings);
    ApplyCellAppearanceColors(AGrid, LSettings);

    if goAutoSizeColumns in LSettings.Options then
      AGrid.AutoSizeColumns;

    ApplyColorsToColumns(AGrid, LSettings);
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.Apply(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile; AInitialRows: Integer;
  const AColumns: array of TSGIColumnDef; AExtraOptions: TSGIGridOptions);
var
  LSettings: TSGIGridSettings;
  I: Integer;
begin
  LSettings := TSGIGridSettings.FromProfile(AProfile);
  LSettings.Options := LSettings.Options + AExtraOptions;
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    AGrid.Clear;
    AGrid.ColumnCount := Length(AColumns);
    AGrid.RowCount := AInitialRows + 1;

    ApplyOptionsToGrid(AGrid, LSettings);
    ApplyCellAppearanceColors(AGrid, LSettings);

    for I := 0 to High(AColumns) do
    begin
      if I < AGrid.Columns.Count then
      begin
        AGrid.Columns[I].Header  := AColumns[I].Name;
        AGrid.Columns[I].Visible := AColumns[I].Visible;
        if AColumns[I].Width > 0 then
          AGrid.Columns[I].Width := LarguraNaEscala(AGrid, AColumns[I].Width);
      end;
    end;

    if goAutoSizeColumns in LSettings.Options then
      AGrid.AutoSizeColumns;

    ApplyColorsToColumns(AGrid, LSettings);

    for I := 0 to High(AColumns) do
    begin
      if (I < AGrid.Columns.Count) and AColumns[I].UseNumericFont then
      begin
        AGrid.Columns[I].Appearance.NormalLayout.Font.Name := LSettings.FontNumName;
        AGrid.Columns[I].Appearance.NormalLayout.Font.Size := NaEscala(AGrid, LSettings).FontNumSize;
        AGrid.Columns[I].Appearance.BandLayout.Font.Name   := LSettings.FontNumName;
        AGrid.Columns[I].Appearance.BandLayout.Font.Size   := NaEscala(AGrid, LSettings).FontNumSize;
      end;
    end;
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.ApplyCustom(AGrid: TTMSFNCDataGrid;
  ASettings: TSGIGridSettings; AColumnCount: Integer;
  AInitialRows: Integer; const AHeaders: array of string);
var
  I: Integer;
begin
  ApplyColorsForTheme(ASettings);

  AGrid.BeginUpdate;
  try
    AGrid.Clear;
    AGrid.ColumnCount := AColumnCount;
    AGrid.RowCount := AInitialRows + 1;

    for I := 0 to High(AHeaders) do
      if I < AGrid.Columns.Count then
        AGrid.Columns[I].Header := AHeaders[I];

    ApplyOptionsToGrid(AGrid, ASettings);
    ApplyCellAppearanceColors(AGrid, ASettings);

    if goAutoSizeColumns in ASettings.Options then
      AGrid.AutoSizeColumns;

    ApplyColorsToColumns(AGrid, ASettings);
  finally
    AGrid.EndUpdate;
  end;
end;

class function TSGIGrid.ApplyAndGetColumnMap(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile; AInitialRows: Integer;
  const AColumns: array of TSGIColumnDef;
  AExtraOptions: TSGIGridOptions): TDictionary<string, Integer>;
var
  LSettings: TSGIGridSettings;
  I: Integer;
begin
  Result := TDictionary<string, Integer>.Create;

  LSettings := TSGIGridSettings.FromProfile(AProfile);
  LSettings.Options := LSettings.Options + AExtraOptions;
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    AGrid.Clear;
    AGrid.ColumnCount := Length(AColumns);
    AGrid.RowCount := AInitialRows + 1;

    ApplyOptionsToGrid(AGrid, LSettings);
    ApplyCellAppearanceColors(AGrid, LSettings);

    for I := 0 to High(AColumns) do
    begin
      if I < AGrid.Columns.Count then
      begin
        AGrid.Columns[I].Header  := AColumns[I].Name;
        AGrid.Columns[I].Visible := AColumns[I].Visible;
        if AColumns[I].Width > 0 then
          AGrid.Columns[I].Width := LarguraNaEscala(AGrid, AColumns[I].Width);
        Result.AddOrSetValue(AColumns[I].Name, I);
      end;
    end;

    if goAutoSizeColumns in LSettings.Options then
      AGrid.AutoSizeColumns;

    ApplyColorsToColumns(AGrid, LSettings);

    for I := 0 to High(AColumns) do
    begin
      if (I < AGrid.Columns.Count) and AColumns[I].UseNumericFont then
      begin
        AGrid.Columns[I].Appearance.NormalLayout.Font.Name := LSettings.FontNumName;
        AGrid.Columns[I].Appearance.NormalLayout.Font.Size := NaEscala(AGrid, LSettings).FontNumSize;
        AGrid.Columns[I].Appearance.BandLayout.Font.Name   := LSettings.FontNumName;
        AGrid.Columns[I].Appearance.BandLayout.Font.Size   := NaEscala(AGrid, LSettings).FontNumSize;
      end;
    end;
  finally
    AGrid.EndUpdate;
  end;
end;

// [2026-06] AddDynamicColumn — versão original (uso avulso, fora de loops)
// SEM BeginUpdate/EndUpdate interno — o TMS FNC lida internamente quando
// chamado avulso; quando em loop, o BeginUpdate externo já protege
class function TSGIGrid.AddDynamicColumn(AGrid: TTMSFNCDataGrid;
  const AHeader: string; AProfile: TSGIGridProfile;
  AUseNumericFont: Boolean): Integer;
var
  LSettings: TSGIGridSettings;
begin
  LSettings := TSGIGridSettings.FromProfile(AProfile);
  ApplyColorsForTheme(LSettings);

  Result := AGrid.ColumnCount;
  AGrid.ColumnCount := Result + 1;
  AGrid.Columns[Result].Header := AHeader;
  ApplyColorsToSingleColumn(AGrid, Result, LSettings, AUseNumericFont);
end;

// [2026-06] AddDynamicColumn — overload com LSettings pré-calculado
// Use este dentro de loops com BeginUpdate/EndUpdate externo
// FromProfile + ApplyColorsForTheme ficam fora do loop no chamador
class function TSGIGrid.AddDynamicColumn(AGrid: TTMSFNCDataGrid;
  const AHeader: string; const ASettings: TSGIGridSettings;
  AUseNumericFont: Boolean): Integer;
begin
  // Sem BeginUpdate — responsabilidade do chamador
  Result := AGrid.ColumnCount;
  AGrid.ColumnCount := Result + 1;
  AGrid.Columns[Result].Header := AHeader;
  ApplyColorsToSingleColumn(AGrid, Result, ASettings, AUseNumericFont);
end;

class function TSGIGrid.AddDynamicColumns(AGrid: TTMSFNCDataGrid;
  const AHeaders: array of string; AProfile: TSGIGridProfile;
  AUseNumericFont: Boolean): TDictionary<string, Integer>;
var
  LSettings: TSGIGridSettings;
  I, LStartIdx, LCount: Integer;
begin
  Result := TDictionary<string, Integer>.Create;
  LCount := Length(AHeaders);
  if LCount = 0 then Exit;

  LSettings := TSGIGridSettings.FromProfile(AProfile);
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    LStartIdx := AGrid.ColumnCount;
    AGrid.ColumnCount := LStartIdx + LCount;

    for I := 0 to LCount - 1 do
    begin
      AGrid.Columns[LStartIdx + I].Header := AHeaders[I];
      Result.AddOrSetValue(AHeaders[I], LStartIdx + I);
    end;

    for I := LStartIdx to AGrid.ColumnCount - 1 do
      ApplyColorsToSingleColumn(AGrid, I, LSettings, AUseNumericFont);
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.IgualarFonteSelecao(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile);
var
  LSettings: TSGIGridSettings;
  I: Integer;
begin
  LSettings := NaEscala(AGrid, BuildSettings(AProfile));

  AGrid.CellAppearance.SelectedLayout.Font.Name := LSettings.FontName;
  AGrid.CellAppearance.SelectedLayout.Font.Size := LSettings.FontSize;
  AGrid.CellAppearance.FocusedLayout.Font.Name  := LSettings.FontName;
  AGrid.CellAppearance.FocusedLayout.Font.Size  := LSettings.FontSize;

  for I := 0 to AGrid.ColumnCount - 1 do
  begin
    AGrid.Columns[I].Appearance.SelectedLayout.Font.Name := LSettings.FontName;
    AGrid.Columns[I].Appearance.SelectedLayout.Font.Size := LSettings.FontSize;
    AGrid.Columns[I].Appearance.FocusedLayout.Font.Name  := LSettings.FontName;
    AGrid.Columns[I].Appearance.FocusedLayout.Font.Size  := LSettings.FontSize;
  end;
end;

class procedure TSGIGrid.ApplyColumnColors(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile);
var
  LSettings: TSGIGridSettings;
begin
  LSettings := TSGIGridSettings.FromProfile(AProfile);
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    ApplyColorsToColumns(AGrid, LSettings);
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.RefreshTheme(AGrid: TTMSFNCDataGrid;
  AProfile: TSGIGridProfile);
var
  LSettings: TSGIGridSettings;
begin
  LSettings := TSGIGridSettings.FromProfile(AProfile);
  ApplyColorsForTheme(LSettings);

  AGrid.BeginUpdate;
  try
    AGrid.Fill.Color := LSettings.CorFundo;
    ApplyCellAppearanceColors(AGrid, LSettings);
    ApplyColorsToColumns(AGrid, LSettings);
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.RefreshTheme(AGrid: TTMSFNCDataGrid;
  const ASettings: TSGIGridSettings);
begin
  { Nao chama ApplyColorsForTheme: os settings ja vem resolvidos de
    BuildSettings. Serve para reaplicar o tema em grid cujas colunas foram
    criadas por terceiros (TTMSFNCDataGridDatabaseAdapter, carga dinamica)
    preservando ajustes que o chamador fez no set de opcoes. }
  AGrid.BeginUpdate;
  try
    AGrid.Fill.Color := ASettings.CorFundo;
    ApplyCellAppearanceColors(AGrid, ASettings);
    ApplyColorsToColumns(AGrid, ASettings);
  finally
    AGrid.EndUpdate;
  end;
end;

class function TSGIGrid.CorFNC(ACor: TColor; AAlpha: Byte): TTMSFNCGraphicsColor;
var
  R, G, B: Byte;
begin
  { TColor e $00BBGGRR; TTMSFNCGraphicsColor e $AARRGGBB. Sem essa troca o
    vermelho vira azul e ninguem percebe ate ver na tela. }
  R := ACor and $FF;
  G := (ACor shr 8) and $FF;
  B := (ACor shr 16) and $FF;
  Result := TTMSFNCGraphicsColor((AAlpha shl 24) or (R shl 16) or (G shl 8) or B);
end;

class function TSGIGrid.CorStatus(AStatus: TSGIStatusVisual): TTMSFNCGraphicsColor;
begin
  { Duas paletas: no tema escuro as cores sao mais claras e menos saturadas,
    senao o texto branco por cima do badge nao se le. Mesmo criterio do
    ApplyColorsForTheme. }
  if FDarkMode then
    case AStatus of
      svOk:      Result := $FF4CAF50;
      svAtencao: Result := $FFE0A030;
      svErro:    Result := $FFE05252;
      svNeutro:  Result := $FF808080;
      svInfo:    Result := $FF4A90D9;
    else
      Result := $FF808080;
    end
  else
    case AStatus of
      svOk:      Result := $FF2E9E4F;
      svAtencao: Result := $FFD08A1E;
      svErro:    Result := $FFCD3524;
      svNeutro:  Result := $FF9E9E9E;
      svInfo:    Result := $FF2F6FB5;
    else
      Result := $FF9E9E9E;
    end;
end;

class function TSGIGrid.CorStatusVCL(AStatus: TSGIStatusVisual): TColor;
begin
  { TColor e $00BBGGRR - os pares estao invertidos em relacao ao literal de
    CorStatus, que e $AARRGGBB. Escrito assim, na mao, para nao depender de
    conversao em tempo de execucao num caminho chamado dentro de laco de grid. }
  if FDarkMode then
    case AStatus of
      svOk:      Result := TColor($50AF4C);
      svAtencao: Result := TColor($30A0E0);
      svErro:    Result := TColor($5252E0);
      svNeutro:  Result := TColor($808080);
      svInfo:    Result := TColor($D9904A);
    else
      Result := TColor($808080);
    end
  else
    case AStatus of
      svOk:      Result := TColor($4F9E2E);
      svAtencao: Result := TColor($1E8AD0);
      svErro:    Result := TColor($2435CD);
      svNeutro:  Result := TColor($9E9E9E);
      svInfo:    Result := TColor($B56F2F);
    else
      Result := TColor($9E9E9E);
    end;
end;

class function TSGIGrid.CorDeHex(const AHex: string): TColor;
var
  s: string;
begin
  Result := clNone;
  s := Trim(AHex);
  if (s <> '') and (s[1] = '#') then Delete(s, 1, 1);
  if Length(s) <> 6 then Exit;
  try
    { TColor e' BGR: os pares do hex web (RRGGBB) entram invertidos. }
    Result := StringToColor('$' + Copy(s, 5, 2) + Copy(s, 3, 2) + Copy(s, 1, 2));
  except
    Result := clNone;
  end;
end;

class function TSGIGrid.HexDeCor(ACor: TColor): string;
var
  LRGB: Integer;
begin
  if ACor = clNone then
    Exit('');

  { ColorToRGB resolve cor de sistema para RGB real; depois a inversao dos
    pares, porque TColor e' BGR e o hex web e' RRGGBB. }
  LRGB := ColorToRGB(ACor);
  Result := Format('#%.2x%.2x%.2x',
    [LRGB and $FF, (LRGB shr 8) and $FF, (LRGB shr 16) and $FF]);
end;

class function TSGIGrid.CorLegivelNoTema(ACor: TColor; ADark: Boolean;
  ACorPadraoTema: TColor): TColor;
const
  { Escala do ColorRGBToHLS e' 0..240, nao 0..255.

    LUM_MINIMA 150 (62%) foi escolhido medindo contraste sobre o fundo do
    tema escuro: navy puro tem luminosidade 60 e fica ilegivel; vermelho
    puro tem 120 e ja passa. Com o piso em 150 o navy vira um azul claro
    legivel e o vermelho quase nao se mexe.

    SAT_MINIMA 40 separa "cor" de "tom de cinza". Abaixo disso nao ha matiz
    para preservar - clarear so' produziria outro cinza. }
  LUM_MINIMA = 150;
  SAT_MINIMA = 40;
var
  H, L, S: Word;
begin
  Result := ACor;

  if not ADark then
    Exit;

  { ColorToRGB resolve as cores de sistema (clWindowText, clBtnText...) para
    RGB real - sem isso o HLS sairia do valor simbolico, nao da cor. }
  ColorRGBToHLS(ColorToRGB(ACor), H, L, S);

  if S < SAT_MINIMA then
    Exit(ACorPadraoTema);

  if L >= LUM_MINIMA then
    Exit(ACor);

  Result := TColor(ColorHLSToRGB(H, LUM_MINIMA, S));
end;

class procedure TSGIGrid.DesenharBadge(AGraphics: TTMSFNCGraphics;
  const ARect: TRectF; const ATexto: string; ACor: TTMSFNCGraphicsColor);
var
  R: TRectF;
begin
  if Trim(ATexto) = '' then
    Exit;

  R := ARect;
  { Folga para o badge nao encostar na borda da celula. Vertical maior que a
    horizontal: pilula larga e baixa le melhor que quadrada. }
  InflateRectEx(R, -8, -6);
  if (R.Right <= R.Left) or (R.Bottom <= R.Top) then
    Exit;

  AGraphics.Stroke.Kind := gskNone;
  AGraphics.Fill.Kind   := gfkSolid;
  AGraphics.Fill.Color  := ACor;
  AGraphics.DrawRoundRectangle(R);

  AGraphics.Font.Color := gcWhite;
  AGraphics.DrawText(R, ATexto, False, gtaCenter, gtaCenter);
end;

class procedure TSGIGrid.DesenharBarra(AGraphics: TTMSFNCGraphics;
  const ARect: TRectF; APercentual: Double; ACor: TTMSFNCGraphicsColor);
var
  R, RBarra: TRectF;
  LLargura: Single;
begin
  R := ARect;
  InflateRectEx(R, -6, -8);
  if (R.Right <= R.Left) or (R.Bottom <= R.Top) then
    Exit;

  if APercentual < 0 then APercentual := 0;
  if APercentual > 100 then APercentual := 100;

  AGraphics.Stroke.Kind := gskNone;
  AGraphics.Fill.Kind   := gfkSolid;

  { Trilho: a mesma cor com alpha baixo, para a barra e o fundo combinarem
    sozinhos sem precisar de uma segunda cor por chamada. }
  AGraphics.Fill.Color := (ACor and $00FFFFFF) or $30000000;
  AGraphics.DrawRoundRectangle(R, 3);

  LLargura := R.Width * (APercentual / 100);
  { Um tico de barra mesmo em zero: barra invisivel parece celula vazia, e a
    diferenca entre "zero" e "sem dado" importa. }
  if LLargura < 4 then
    LLargura := 4;

  RBarra := R;
  RBarra.Right := RBarra.Left + LLargura;

  AGraphics.Fill.Color := ACor;
  AGraphics.DrawRoundRectangle(RBarra, 3);
end;

class function TSGIGrid.Glifo(ACodigo: Cardinal): string;
begin
  { ConvertFromUtf32 resolve sozinho o par substituto dos codepoints acima de
    $FFFF. Escrever o simbolo direto no fonte so funcionaria em unit UTF-8, e
    boa parte do SGI esta em ANSI 1252. }
  try
    Result := ConvertFromUtf32(ACodigo);
  except
    Result := '';
  end;
end;

class procedure TSGIGrid.DesenharGlifo(AGraphics: TTMSFNCGraphics;
  const ARect: TRectF; const AGlifo: string; ACor: TTMSFNCGraphicsColor;
  AEscala: Double);
var
  LTamanhoOriginal: Integer;
begin
  if Trim(AGlifo) = '' then
    Exit;

  { Font.Size e Integer: guardar em Single e devolver direto nao compila, e a
    multiplicacao pela escala precisa de Round. }
  LTamanhoOriginal := AGraphics.Font.Size;
  try
    AGraphics.Font.Color := ACor;
    if AEscala <> 1.0 then
      AGraphics.Font.Size := Round(LTamanhoOriginal * AEscala);

    AGraphics.DrawText(ARect, AGlifo, False, gtaCenter, gtaCenter);
  finally
    { Restaura: o TTMSFNCGraphics e o mesmo objeto para as celulas seguintes,
      e uma fonte aumentada aqui vazaria para o resto da linha. }
    AGraphics.Font.Size := LTamanhoOriginal;
  end;
end;

class procedure TSGIGrid.ResetarCalibracao;
begin
  FCalibracaoDetectada := False;
  FLarguraDetectada := 0;
  FAlturaDetectada := 0;
end;

class function TSGIGrid.CategoriaMonitorAtual: TSGIResCategory;
begin
  DetectarMonitor;
  Result := FCategoriaMonitor;
end;

class function TSGIGrid.DescricaoMonitor: string;
var
  LCategoria: string;
begin
  DetectarMonitor;

  case FCategoriaMonitor of
    rc4K:     LCategoria := '4K';
    rcQHD:    LCategoria := 'QHD';
    rcFullHD: LCategoria := 'FullHD';
    rcHDPlus: LCategoria := 'HD+';
    rcHD:     LCategoria := 'HD';
    rcBaixa:  LCategoria := 'Baixa';
  else
    LCategoria := '?';
  end;

  Result := Format('%d×%d %s', [FLarguraDetectada, FAlturaDetectada, LCategoria]);
end;

class function TSGIGrid.DescricaoCalibracao(APerfil: TSGIGridProfile): string;
var
  LCalib: TSGIResCalibracao;
  LScaleTxt: string;
begin
  DetectarMonitor;
  LCalib := CalibracaoParaCategoria(FCategoriaMonitor, APerfil);

  if SameValue(LCalib.FontScale, 1.0, 0.01) then
    LScaleTxt := ''
  else
    LScaleTxt := Format('×%.1f', [LCalib.FontScale]);

  Result := Format('%dpx/%dpt%s', [
    LCalib.RowHeight,
    LCalib.FontSize,
    LScaleTxt
  ]);
end;

class procedure TSGIGrid.SetNumericColumns(AGrid: TTMSFNCDataGrid;
  const AColumns: array of Integer);
var
  I, ColIdx: Integer;
  LSettings: TSGIGridSettings;
begin
  LSettings := NaEscala(AGrid, TSGIGridSettings.Default);

  AGrid.BeginUpdate;
  try
    for I := Low(AColumns) to High(AColumns) do
    begin
      ColIdx := AColumns[I];
      if (ColIdx >= 0) and (ColIdx < AGrid.Columns.Count) then
      begin
        AGrid.Columns[ColIdx].Appearance.NormalLayout.Font.Name := LSettings.FontNumName;
        AGrid.Columns[ColIdx].Appearance.NormalLayout.Font.Size := LSettings.FontNumSize;
        AGrid.Columns[ColIdx].Appearance.BandLayout.Font.Name   := LSettings.FontNumName;
        AGrid.Columns[ColIdx].Appearance.BandLayout.Font.Size   := LSettings.FontNumSize;
      end;
    end;
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.SetColumnWidths(AGrid: TTMSFNCDataGrid;
  const AWidths: array of Integer);
var
  I: Integer;
begin
  AGrid.BeginUpdate;
  try
    for I := 0 to High(AWidths) do
      if I < AGrid.Columns.Count then
        AGrid.Columns[I].Width := LarguraNaEscala(AGrid, AWidths[I]);
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.SetColumnAligns(AGrid: TTMSFNCDataGrid;
  const AColumns: array of Integer; AAlign: TSGIColumnAlign);
var
  I, ColIdx: Integer;
begin
  AGrid.BeginUpdate;
  try
    for I := Low(AColumns) to High(AColumns) do
    begin
      ColIdx := AColumns[I];
    end;
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.HideColumns(AGrid: TTMSFNCDataGrid;
  const AColumns: array of Integer);
var
  I, ColIdx: Integer;
begin
  AGrid.BeginUpdate;
  try
    for I := Low(AColumns) to High(AColumns) do
    begin
      ColIdx := AColumns[I];
      if (ColIdx >= 0) and (ColIdx < AGrid.Columns.Count) then
        AGrid.Columns[ColIdx].Visible := False;
    end;
  finally
    AGrid.EndUpdate;
  end;
end;

class procedure TSGIGrid.ApplyLocalization(AGrid: TTMSFNCDataGrid);
begin
  ApplyLocalizationPTBR(AGrid);
end;

class procedure TSGIGrid.SetupHeaderBar(AGrid: TTMSFNCDataGrid; ASize: Integer;
  const AControls: array of TControl; ACorFundo: TColor);
begin
  AGrid.Header.Visible := True;
  AGrid.Header.Bar.Visible := True;
  AGrid.Header.Bar.Size := ASize;

  if ACorFundo <> clNone then
  begin
    AGrid.Header.Bar.Fill.Color := ACorFundo;
    AGrid.Header.Fill.Color     := ACorFundo;
  end;
end;

class procedure TSGIGrid.SetupFooterBar(AGrid: TTMSFNCDataGrid; ASize: Integer;
  const AControls: array of TControl; ACorFundo: TColor);
begin
  AGrid.Footer.Visible := True;
  AGrid.Footer.Bar.Visible := True;
  AGrid.Footer.Bar.Size := ASize;

  if ACorFundo <> clNone then
    AGrid.Footer.Bar.Fill.Color := ACorFundo;
end;

class procedure TSGIGrid.SetCorFundoCustom(ACor: TColor);
begin
  FCorFundoCustom := ACor;
  FUseCustomCorFundo := True;
end;

class procedure TSGIGrid.ClearCorFundoCustom;
begin
  FUseCustomCorFundo := False;
end;

class function TSGIGrid.Col(const AName: string; AWidth: Integer;
  AAlign: TSGIColumnAlign; ANumeric: Boolean;
  AVisible: Boolean): TSGIColumnDef;
begin
  Result := TSGIColumnDef.Create(AName, AWidth, AAlign, ANumeric, AVisible);
end;

class procedure TSGIGrid.LigarCopiaCelula(AGrid: TTMSFNCDataGrid);
begin
  if not Assigned(AGrid) then Exit;
  if Assigned(AGrid.OnBeforeCopyToClipboard) then Exit;
  AGrid.OnBeforeCopyToClipboard := FCopiaCelula.AntesDeCopiar;
end;

initialization
  FCopiaCelula := TCopiaCelula.Create;
  TSGIGrid.FDarkMode := False;
  TSGIGrid.FUseCustomCorFundo := False;
  TSGIGrid.FDefaultProfile := gpDefault;
  TSGIGrid.FCalibracaoDetectada := False;
  TSGIGrid.FLarguraDetectada := 0;
  TSGIGrid.FAlturaDetectada := 0;

finalization
  FCopiaCelula.Free;

end.
