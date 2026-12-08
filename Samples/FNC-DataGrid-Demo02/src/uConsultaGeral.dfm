object fConsultaGeral: TfConsultaGeral
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Pesquisar'
  ClientHeight = 680
  ClientWidth = 1340
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnFiltro: TPanel
    Left = 0
    Top = 0
    Width = 1340
    Height = 52
    Align = alTop
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 0
    DesignSize = (
      1340
      52)
    object lbMensalista: TLabel
      Left = 8
      Top = 4
      Width = 56
      Height = 15
      Caption = 'Mensalista'
    end
    object lbSubProduto: TLabel
      Left = 156
      Top = 4
      Width = 66
      Height = 15
      Caption = 'Sub produto'
    end
    object lbFiltroPor: TLabel
      Left = 394
      Top = 4
      Width = 48
      Height = 15
      Caption = 'Filtro por'
    end
    object lbBusca: TLabel
      Left = 522
      Top = 4
      Width = 70
      Height = 15
      Caption = 'Por Mutu'#225'rio'
    end
    object lbAtribuido: TLabel
      Left = 690
      Top = 4
      Width = 76
      Height = 15
      Caption = 'Atribu'#237'do para'
    end
    object lbTemplate: TLabel
      Left = 900
      Top = 4
      Width = 74
      Height = 15
      Anchors = [akTop, akRight]
      Caption = 'Template Grid'
    end
    object sbExportar: TSpeedButton
      Left = 1166
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Exportar o que est'#225' na grid (CSV)'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbExportarClick
    end
    object sbLimparFiltro: TSpeedButton
      Left = 1218
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Limpar os filtros'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbLimparFiltroClick
    end
    object sbPesquisar: TSpeedButton
      Left = 1270
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Pesquisar'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbPesquisarClick
    end
    object cbMensalista: TComboBox
      Left = 8
      Top = 20
      Width = 140
      Height = 23
      Style = csDropDownList
      TabOrder = 0
      OnChange = FiltroChange
    end
    object cbSubProduto: TComboBox
      Left = 156
      Top = 20
      Width = 230
      Height = 23
      Style = csDropDownList
      TabOrder = 1
      OnChange = FiltroChange
    end
    object cbFiltroPor: TComboBox
      Left = 394
      Top = 20
      Width = 120
      Height = 23
      Style = csDropDownList
      TabOrder = 2
      OnChange = cbFiltroPorChange
    end
    object edBusca: TEdit
      Left = 522
      Top = 20
      Width = 160
      Height = 23
      TabOrder = 3
      TextHint = 'Digite e tecle Enter'
      OnKeyPress = edBuscaKeyPress
    end
    object cbAtribuido: TComboBox
      Left = 690
      Top = 20
      Width = 200
      Height = 23
      Style = csDropDownList
      TabOrder = 4
      OnChange = FiltroChange
    end
    object cbTemplate: TComboBox
      Left = 900
      Top = 20
      Width = 250
      Height = 23
      Style = csDropDownList
      Anchors = [akTop, akRight]
      TabOrder = 5
      OnChange = cbTemplateChange
    end
  end
  object pnRodape: TPanel
    Left = 0
    Top = 650
    Width = 1340
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 1
    object lbTotal: TLabel
      AlignWithMargins = True
      Left = 8
      Top = 3
      Width = 69
      Height = 24
      Margins.Left = 8
      Margins.Right = 24
      Align = alLeft
      Caption = '0 processo(s)'
      Layout = tlCenter
      ExplicitHeight = 15
    end
    object pnResumo: TPanel
      Left = 101
      Top = 0
      Width = 1239
      Height = 30
      Align = alClient
      BevelOuter = bvNone
      ShowCaption = False
      TabOrder = 0
    end
  end
  object pnAbaDados: TPanel
    Left = 0
    Top = 52
    Width = 1340
    Height = 598
    Align = alClient
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 2
    Visible = False
    object Grid: TTMSFNCDataGrid
      Left = 0
      Top = 0
      Width = 1340
      Height = 598
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      PopupMenu = pmGrid
      TabOrder = 0
      ShowAcceleratorChar = False
      Footer.Bar.Buttons = <>
      Header.VisualGrouping.Layout.Font.Charset = DEFAULT_CHARSET
      Header.VisualGrouping.Layout.Font.Color = clWindowText
      Header.VisualGrouping.Layout.Font.Height = -12
      Header.VisualGrouping.Layout.Font.Name = 'Segoe UI'
      Header.VisualGrouping.Layout.Font.Style = []
      Header.VisualGrouping.Layout.TextMargins.Left = 3.000000000000000000
      Header.VisualGrouping.Layout.TextMargins.Top = 3.000000000000000000
      Header.VisualGrouping.Layout.TextMargins.Right = 3.000000000000000000
      Header.VisualGrouping.Layout.TextMargins.Bottom = 3.000000000000000000
      Header.Bar.Buttons = <>
      CellAppearance.FilterMatchLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.FilterMatchLayout.Font.Color = clWindowText
      CellAppearance.FilterMatchLayout.Font.Height = -12
      CellAppearance.FilterMatchLayout.Font.Name = 'Segoe UI'
      CellAppearance.FilterMatchLayout.Font.Style = []
      CellAppearance.FilterMatchLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.FilterMatchLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.FilterMatchLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.FilterMatchLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.FilterInverseMatchLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.FilterInverseMatchLayout.Font.Color = clWindowText
      CellAppearance.FilterInverseMatchLayout.Font.Height = -12
      CellAppearance.FilterInverseMatchLayout.Font.Name = 'Segoe UI'
      CellAppearance.FilterInverseMatchLayout.Font.Style = []
      CellAppearance.FilterInverseMatchLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.FilterInverseMatchLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.FilterInverseMatchLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.FilterInverseMatchLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.BandLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.BandLayout.Font.Color = clWindowText
      CellAppearance.BandLayout.Font.Height = -12
      CellAppearance.BandLayout.Font.Name = 'Segoe UI'
      CellAppearance.BandLayout.Font.Style = []
      CellAppearance.BandLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.BandLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.BandLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.BandLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.FixedLayout.Font.Color = clWindowText
      CellAppearance.FixedLayout.Font.Height = -12
      CellAppearance.FixedLayout.Font.Name = 'Segoe UI'
      CellAppearance.FixedLayout.Font.Style = []
      CellAppearance.FixedLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.FixedLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.FixedLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.FixedLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.FixedSelectedLayout.Font.Color = clWindowText
      CellAppearance.FixedSelectedLayout.Font.Height = -12
      CellAppearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
      CellAppearance.FixedSelectedLayout.Font.Style = []
      CellAppearance.FixedSelectedLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.FixedSelectedLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.FixedSelectedLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.FixedSelectedLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.FocusedLayout.Font.Color = clWindowText
      CellAppearance.FocusedLayout.Font.Height = -12
      CellAppearance.FocusedLayout.Font.Name = 'Segoe UI'
      CellAppearance.FocusedLayout.Font.Style = []
      CellAppearance.FocusedLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.FocusedLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.FocusedLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.FocusedLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.GroupLayout.Font.Color = clWindowText
      CellAppearance.GroupLayout.Font.Height = -12
      CellAppearance.GroupLayout.Font.Name = 'Segoe UI'
      CellAppearance.GroupLayout.Font.Style = []
      CellAppearance.GroupLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.GroupLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.GroupLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.GroupLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.NormalLayout.Font.Color = clWindowText
      CellAppearance.NormalLayout.Font.Height = -12
      CellAppearance.NormalLayout.Font.Name = 'Segoe UI'
      CellAppearance.NormalLayout.Font.Style = []
      CellAppearance.NormalLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.NormalLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.NormalLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.NormalLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.SelectedLayout.Font.Color = clWindowText
      CellAppearance.SelectedLayout.Font.Height = -12
      CellAppearance.SelectedLayout.Font.Name = 'Segoe UI'
      CellAppearance.SelectedLayout.Font.Style = []
      CellAppearance.SelectedLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.SelectedLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.SelectedLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.SelectedLayout.TextMargins.Bottom = 3.000000000000000000
      CellAppearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
      CellAppearance.SummaryLayout.Font.Color = clWindowText
      CellAppearance.SummaryLayout.Font.Height = -12
      CellAppearance.SummaryLayout.Font.Name = 'Segoe UI'
      CellAppearance.SummaryLayout.Font.Style = []
      CellAppearance.SummaryLayout.TextMargins.Left = 3.000000000000000000
      CellAppearance.SummaryLayout.TextMargins.Top = 3.000000000000000000
      CellAppearance.SummaryLayout.TextMargins.Right = 3.000000000000000000
      CellAppearance.SummaryLayout.TextMargins.Bottom = 3.000000000000000000
      ConditionalFormatting = <>
      Columns = <>
      FilterActions = <>
      FilterAppearance.Font.Charset = DEFAULT_CHARSET
      FilterAppearance.Font.Color = clWindowText
      FilterAppearance.Font.Height = -12
      FilterAppearance.Font.Name = 'Segoe UI'
      FilterAppearance.Font.Style = []
      SortIndicatorAppearance.IndexFont.Charset = DEFAULT_CHARSET
      SortIndicatorAppearance.IndexFont.Color = -1
      SortIndicatorAppearance.IndexFont.Height = -11
      SortIndicatorAppearance.IndexFont.Name = 'Segoe UI'
      SortIndicatorAppearance.IndexFont.Style = []
      OnAfterDrawCell = GridAfterDrawCell
      OnBeforeDrawCell = GridBeforeDrawCell
      OnCellDblClick = GridCellDblClick
    end
  end
  object pmGrid: TPopupMenu
    Left = 640
    Top = 320
    object miAbrir: TMenuItem
      Caption = 'Abrir cadastro'
      OnClick = miAbrirClick
    end
    object miSep1: TMenuItem
      Caption = '-'
    end
    object miAgrupar: TMenuItem
      Caption = 'Agrupar por mensalista'
      OnClick = miAgruparClick
    end
    object miDesagrupar: TMenuItem
      Caption = 'Desagrupar'
      OnClick = miDesagruparClick
    end
    object miSep2: TMenuItem
      Caption = '-'
    end
    object miCopiar: TMenuItem
      Caption = 'Copiar c'#233'lula'
      OnClick = miCopiarClick
    end
  end
end
