object fConsultaGeral: TfConsultaGeral
  Left = 0
  Top = 0
  ActiveControl = Grid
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
      Left = 850
      Top = 4
      Width = 74
      Height = 15
      Anchors = [akTop, akRight]
      Caption = 'Template Grid'
    end
    object sbModeloGrid: TSpeedButton
      Left = 1108
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Criar template para Grid'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbModeloGridClick
    end
    object sbExportar: TSpeedButton
      Left = 1162
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Exportar (Excel / PDF)'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbExportarClick
    end
    object sbFiltro: TSpeedButton
      Left = 1216
      Top = 6
      Width = 46
      Height = 40
      Hint = 'Filtro'
      Anchors = [akTop, akRight]
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbFiltroClick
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
      Width = 150
      Height = 23
      Style = csDropDownList
      TabOrder = 4
      OnChange = FiltroChange
    end
    object cbTemplate: TComboBox
      Left = 850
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
  object pcSub: TTMSFNCPageControl
    Left = 0
    Top = 52
    Width = 1340
    Height = 598
    Align = alClient
    ParentDoubleBuffered = False
    DoubleBuffered = True
    ParentColor = True
    TabOrder = 2
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    TabAppearance.Font.Charset = DEFAULT_CHARSET
    TabAppearance.Font.Color = clWindowText
    TabAppearance.Font.Height = -12
    TabAppearance.Font.Name = 'Segoe UI'
    TabAppearance.Font.Style = []
    TabAppearance.Fill.Color = 16578806
    TabAppearance.DownFill.Color = 15776936
    TabAppearance.DownStroke.Color = 15702829
    TabAppearance.HoverFill.Color = 16380654
    TabAppearance.HoverStroke.Color = 15702829
    TabAppearance.TextSpacing = 0.000000000000000000
    TabAppearance.TextColor = 8026746
    TabAppearance.ActiveTextColor = 4539717
    TabAppearance.HoverTextColor = 8026746
    TabAppearance.DownTextColor = 4539717
    TabAppearance.ShowFocus = False
    TabAppearance.CloseStroke.Width = 2.000000000000000000
    TabAppearance.CloseDownStroke.Width = 2.000000000000000000
    TabAppearance.CloseHoverStroke.Width = 2.000000000000000000
    TabAppearance.BadgeFont.Charset = DEFAULT_CHARSET
    TabAppearance.BadgeFont.Color = clDarkred
    TabAppearance.BadgeFont.Height = -12
    TabAppearance.BadgeFont.Name = 'Segoe UI'
    TabAppearance.BadgeFont.Style = [fsBold]
    ButtonAppearance.CloseIcon.Data = {
      1054544D53464E435356474269746D6170EF0000003C7376672077696474683D
      223234707822206865696768743D2232347078222076696577426F783D223020
      302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
      672F323030302F737667222066696C6C3D226E6F6E65223E3C70617468207374
      726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
      61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
      6422207374726F6B652D77696474683D22322220643D224D3132203132203720
      376D352035203520356D2D352D3520352D356D2D3520352D352035222F3E3C2F
      7376673E}
    ButtonAppearance.InsertIcon.Data = {
      1054544D53464E435356474269746D6170DF0200003C3F786D6C207665727369
      6F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C737667
      20786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73
      76672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F
      72672F313939392F786C696E6B222077696474683D2232347078222068656967
      68743D2232347078222076696577426F783D2230203020323420323422207665
      7273696F6E3D22312E31223E0A3C672069643D227375726661636531223E0A3C
      70617468207374796C653D22207374726F6B653A6E6F6E653B66696C6C2D7275
      6C653A6E6F6E7A65726F3B66696C6C3A7267622830252C30252C3025293B6669
      6C6C2D6F7061636974793A313B2220643D224D203132203620432031322E3431
      3430363220362031322E373520362E3333353933382031322E373520362E3735
      204C2031322E37352031312E3235204C2031372E32352031312E323520432031
      372E3636343036322031312E32352031382031312E3538353933382031382031
      3220432031382031322E3431343036322031372E3636343036322031322E3735
      2031372E32352031322E3735204C2031322E37352031322E3735204C2031322E
      37352031372E323520432031322E37352031372E3636343036322031322E3431
      3430363220313820313220313820432031312E3538353933382031382031312E
      32352031372E3636343036322031312E32352031372E3235204C2031312E3235
      2031322E3735204C20362E37352031322E3735204320362E3333353933382031
      322E373520362031322E3431343036322036203132204320362031312E353835
      39333820362E3333353933382031312E323520362E37352031312E3235204C20
      31312E32352031312E3235204C2031312E323520362E373520432031312E3235
      20362E3333353933382031312E35383539333820362031322036205A204D2031
      32203620222F3E0A3C2F673E0A3C2F7376673E0A}
    ButtonAppearance.TabListIcon.Data = {
      1054544D53464E435356474269746D6170D90000003C7376672077696474683D
      223234707822206865696768743D2232347078222076696577426F783D223020
      302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
      672F323030302F737667223E3C70617468207374726F6B653D2263757272656E
      74436F6C6F7222207374726F6B652D6C696E656361703D22726F756E64222073
      74726F6B652D6C696E656A6F696E3D22726F756E6422207374726F6B652D7769
      6474683D22322220643D226D31372031302D3520352D352D35222066696C6C3D
      226E6F6E65222F3E3C2F7376673E}
    ButtonAppearance.ScrollNextIcon.Data = {
      1054544D53464E435356474269746D6170D80000003C7376672077696474683D
      223234707822206865696768743D2232347078222076696577426F783D223020
      302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
      672F323030302F737667223E3C706174682066696C6C3D226E6F6E6522207374
      726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
      61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
      6422207374726F6B652D77696474683D22322220643D226D3130203720352035
      2D352035222F3E3C2F7376673E}
    ButtonAppearance.ScrollPreviousIcon.Data = {
      1054544D53464E435356474269746D6170D80000003C7376672077696474683D
      223234707822206865696768743D2232347078222076696577426F783D223020
      302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
      672F323030302F737667223E3C706174682066696C6C3D226E6F6E6522207374
      726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
      61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
      6422207374726F6B652D77696474683D22322220643D226D313420372D352035
      20352035222F3E3C2F7376673E}
    TabSize.Height = 34.000000000000000000
    TabSize.Margins.Left = 8.000000000000000000
    TabSize.Margins.Top = 8.000000000000000000
    TabSize.Margins.Right = 8.000000000000000000
    TabSize.Margins.Bottom = 8.000000000000000000
    Pages = <
      item
        Text = 'Dados'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Logs WEB - BI'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Importa'#231#227'o Custa(s)'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end>
    object pgLogs: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 41
      Width = 1340
      Height = 557
      Margins.Left = 0
      Margins.Top = 41
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 1
      PageIndex = 1
      IsActive = False
      object lbAvisoLogs: TLabel
        AlignWithMargins = True
        Left = 16
        Top = 16
        Width = 1308
        Height = 15
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
        ExplicitWidth = 260
      end
    end
    object pgImportacao: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 41
      Width = 1340
      Height = 557
      Margins.Left = 0
      Margins.Top = 41
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 2
      PageIndex = 2
      IsActive = False
      object lbAvisoImportacao: TLabel
        AlignWithMargins = True
        Left = 16
        Top = 16
        Width = 1308
        Height = 15
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
        ExplicitWidth = 260
      end
    end
    object pgConsDados: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 41
      Width = 1340
      Height = 557
      Margins.Left = 0
      Margins.Top = 41
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 0
      PageIndex = 0
      IsActive = True
      object pnAbaDados: TPanel
        Left = 0
        Top = 0
        Width = 1340
        Height = 557
        Align = alClient
        BevelOuter = bvNone
        ParentBackground = False
        ShowCaption = False
        TabOrder = 0
        object Grid: TTMSFNCDataGrid
          Left = 0
          Top = 0
          Width = 1340
          Height = 557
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
    end
  end
  object pnlFiltro: TPanel
    Left = 600
    Top = 56
    Width = 700
    Height = 420
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentBackground = False
    ShowCaption = False
    TabOrder = 3
    Visible = False
    object lbFiltroTitulo: TLabel
      AlignWithMargins = True
      Left = 10
      Top = 6
      Width = 683
      Height = 15
      Margins.Left = 10
      Margins.Top = 6
      Align = alTop
      Caption = 'Filtro da consulta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 94
    end
    object pcFiltro: TTMSFNCPageControl
      Left = 0
      Top = 24
      Width = 696
      Height = 352
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      ParentColor = True
      TabOrder = 1
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      TabAppearance.Font.Charset = DEFAULT_CHARSET
      TabAppearance.Font.Color = clWindowText
      TabAppearance.Font.Height = -12
      TabAppearance.Font.Name = 'Segoe UI'
      TabAppearance.Font.Style = []
      TabAppearance.Fill.Color = 16578806
      TabAppearance.DownFill.Color = 15776936
      TabAppearance.DownStroke.Color = 15702829
      TabAppearance.HoverFill.Color = 16380654
      TabAppearance.HoverStroke.Color = 15702829
      TabAppearance.TextSpacing = 0.000000000000000000
      TabAppearance.TextColor = 8026746
      TabAppearance.ActiveTextColor = 4539717
      TabAppearance.HoverTextColor = 8026746
      TabAppearance.DownTextColor = 4539717
      TabAppearance.ShowFocus = False
      TabAppearance.CloseStroke.Width = 2.000000000000000000
      TabAppearance.CloseDownStroke.Width = 2.000000000000000000
      TabAppearance.CloseHoverStroke.Width = 2.000000000000000000
      TabAppearance.BadgeFont.Charset = DEFAULT_CHARSET
      TabAppearance.BadgeFont.Color = clDarkred
      TabAppearance.BadgeFont.Height = -12
      TabAppearance.BadgeFont.Name = 'Segoe UI'
      TabAppearance.BadgeFont.Style = [fsBold]
      ButtonAppearance.CloseIcon.Data = {
        1054544D53464E435356474269746D6170EF0000003C7376672077696474683D
        223234707822206865696768743D2232347078222076696577426F783D223020
        302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
        672F323030302F737667222066696C6C3D226E6F6E65223E3C70617468207374
        726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
        61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
        6422207374726F6B652D77696474683D22322220643D224D3132203132203720
        376D352035203520356D2D352D3520352D356D2D3520352D352035222F3E3C2F
        7376673E}
      ButtonAppearance.InsertIcon.Data = {
        1054544D53464E435356474269746D6170DF0200003C3F786D6C207665727369
        6F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C737667
        20786D6C6E733D22687474703A2F2F7777772E77332E6F72672F323030302F73
        76672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F
        72672F313939392F786C696E6B222077696474683D2232347078222068656967
        68743D2232347078222076696577426F783D2230203020323420323422207665
        7273696F6E3D22312E31223E0A3C672069643D227375726661636531223E0A3C
        70617468207374796C653D22207374726F6B653A6E6F6E653B66696C6C2D7275
        6C653A6E6F6E7A65726F3B66696C6C3A7267622830252C30252C3025293B6669
        6C6C2D6F7061636974793A313B2220643D224D203132203620432031322E3431
        3430363220362031322E373520362E3333353933382031322E373520362E3735
        204C2031322E37352031312E3235204C2031372E32352031312E323520432031
        372E3636343036322031312E32352031382031312E3538353933382031382031
        3220432031382031322E3431343036322031372E3636343036322031322E3735
        2031372E32352031322E3735204C2031322E37352031322E3735204C2031322E
        37352031372E323520432031322E37352031372E3636343036322031322E3431
        3430363220313820313220313820432031312E3538353933382031382031312E
        32352031372E3636343036322031312E32352031372E3235204C2031312E3235
        2031322E3735204C20362E37352031322E3735204320362E3333353933382031
        322E373520362031322E3431343036322036203132204320362031312E353835
        39333820362E3333353933382031312E323520362E37352031312E3235204C20
        31312E32352031312E3235204C2031312E323520362E373520432031312E3235
        20362E3333353933382031312E35383539333820362031322036205A204D2031
        32203620222F3E0A3C2F673E0A3C2F7376673E0A}
      ButtonAppearance.TabListIcon.Data = {
        1054544D53464E435356474269746D6170D90000003C7376672077696474683D
        223234707822206865696768743D2232347078222076696577426F783D223020
        302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
        672F323030302F737667223E3C70617468207374726F6B653D2263757272656E
        74436F6C6F7222207374726F6B652D6C696E656361703D22726F756E64222073
        74726F6B652D6C696E656A6F696E3D22726F756E6422207374726F6B652D7769
        6474683D22322220643D226D31372031302D3520352D352D35222066696C6C3D
        226E6F6E65222F3E3C2F7376673E}
      ButtonAppearance.ScrollNextIcon.Data = {
        1054544D53464E435356474269746D6170D80000003C7376672077696474683D
        223234707822206865696768743D2232347078222076696577426F783D223020
        302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
        672F323030302F737667223E3C706174682066696C6C3D226E6F6E6522207374
        726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
        61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
        6422207374726F6B652D77696474683D22322220643D226D3130203720352035
        2D352035222F3E3C2F7376673E}
      ButtonAppearance.ScrollPreviousIcon.Data = {
        1054544D53464E435356474269746D6170D80000003C7376672077696474683D
        223234707822206865696768743D2232347078222076696577426F783D223020
        302032342032342220786D6C6E733D22687474703A2F2F7777772E77332E6F72
        672F323030302F737667223E3C706174682066696C6C3D226E6F6E6522207374
        726F6B653D2263757272656E74436F6C6F7222207374726F6B652D6C696E6563
        61703D22726F756E6422207374726F6B652D6C696E656A6F696E3D22726F756E
        6422207374726F6B652D77696474683D22322220643D226D313420372D352035
        20352035222F3E3C2F7376673E}
      TabSize.Height = 34.000000000000000000
      TabSize.Margins.Left = 8.000000000000000000
      TabSize.Margins.Top = 8.000000000000000000
      TabSize.Margins.Right = 8.000000000000000000
      TabSize.Margins.Bottom = 8.000000000000000000
      Pages = <
        item
          Text = 'Filtro normal'
          Bitmaps = <>
          DisabledBitmaps = <>
          UseDefaultAppearance = True
        end
        item
          Text = 'Filtro avan'#231'ado'
          Bitmaps = <>
          DisabledBitmaps = <>
          UseDefaultAppearance = True
        end
        item
          Text = 'Agrupar dados'
          Bitmaps = <>
          DisabledBitmaps = <>
          UseDefaultAppearance = True
        end>
      object pgFiltroAvancado: TTMSFNCPageControlContainer
        AlignWithMargins = True
        Left = 0
        Top = 41
        Width = 696
        Height = 311
        Margins.Left = 0
        Margins.Top = 41
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabStop = False
        TabOrder = 1
        PageIndex = 1
        IsActive = False
        object pnFiltroAvancado: TPanel
          Left = 0
          Top = 0
          Width = 696
          Height = 311
          Align = alClient
          BevelOuter = bvNone
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object lbFSituacao: TLabel
            Left = 12
            Top = 8
            Width = 45
            Height = 15
            Caption = 'Situa'#231#227'o'
          end
          object lbFFase: TLabel
            Left = 222
            Top = 8
            Width = 23
            Height = 15
            Caption = 'Fase'
          end
          object lbFPrioridade: TLabel
            Left = 452
            Top = 8
            Width = 54
            Height = 15
            Caption = 'Prioridade'
          end
          object lbFValor: TLabel
            Left = 452
            Top = 104
            Width = 90
            Height = 15
            Caption = 'V. Atraso de / at'#233
          end
          object lbFCampo: TLabel
            Left = 12
            Top = 186
            Width = 134
            Height = 15
            Caption = 'Campo adicional cont'#233'm'
          end
          object clbFSituacao: TCheckListBox
            Left = 12
            Top = 24
            Width = 200
            Height = 150
            ItemHeight = 17
            TabOrder = 0
          end
          object clbFFase: TCheckListBox
            Left = 222
            Top = 24
            Width = 220
            Height = 150
            ItemHeight = 17
            TabOrder = 1
          end
          object clbFPrioridade: TCheckListBox
            Left = 452
            Top = 24
            Width = 120
            Height = 70
            ItemHeight = 17
            TabOrder = 2
          end
          object edFValorDe: TEdit
            Left = 452
            Top = 120
            Width = 100
            Height = 23
            Alignment = taRightJustify
            TabOrder = 3
          end
          object edFValorAte: TEdit
            Left = 558
            Top = 120
            Width = 100
            Height = 23
            Alignment = taRightJustify
            TabOrder = 4
          end
          object cbFCampo: TComboBox
            Left = 12
            Top = 202
            Width = 250
            Height = 23
            Style = csDropDownList
            TabOrder = 5
          end
          object edFCampoValor: TEdit
            Left = 270
            Top = 202
            Width = 250
            Height = 23
            TabOrder = 6
          end
        end
      end
      object pgFiltroAgrupar: TTMSFNCPageControlContainer
        AlignWithMargins = True
        Left = 0
        Top = 41
        Width = 696
        Height = 311
        Margins.Left = 0
        Margins.Top = 41
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabStop = False
        TabOrder = 2
        PageIndex = 2
        IsActive = False
        object pnFiltroAgrupar: TPanel
          Left = 0
          Top = 0
          Width = 696
          Height = 311
          Align = alClient
          BevelOuter = bvNone
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object lbFAgrupar: TLabel
            Left = 12
            Top = 8
            Width = 323
            Height = 15
            Caption = '[ Agrupar dados ]  marque at'#233' 3 colunas, na ordem dos n'#237'veis'
          end
          object clbFAgrupar: TCheckListBox
            Left = 12
            Top = 26
            Width = 320
            Height = 220
            ItemHeight = 17
            TabOrder = 0
          end
          object ckFTotais: TCheckBox
            Left = 344
            Top = 26
            Width = 330
            Height = 19
            Caption = 'Mostrar totais (quantidade e soma dos valores)'
            Checked = True
            State = cbChecked
            TabOrder = 1
          end
          object btnFAgrupar: TButton
            Left = 344
            Top = 60
            Width = 110
            Height = 27
            Caption = 'Agrupar'
            TabOrder = 2
            OnClick = btnFAgruparClick
          end
          object btnFDesagrupar: TButton
            Left = 460
            Top = 60
            Width = 110
            Height = 27
            Caption = 'Desagrupar'
            TabOrder = 3
            OnClick = btnFAgruparClick
          end
        end
      end
      object pgFiltroNormal: TTMSFNCPageControlContainer
        AlignWithMargins = True
        Left = 0
        Top = 41
        Width = 696
        Height = 311
        Margins.Left = 0
        Margins.Top = 41
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabStop = False
        TabOrder = 0
        PageIndex = 0
        IsActive = True
        object pnFiltroNormal: TPanel
          Left = 0
          Top = 0
          Width = 696
          Height = 311
          Align = alClient
          BevelOuter = bvNone
          ParentBackground = False
          ShowCaption = False
          TabOrder = 0
          object lbFCredor: TLabel
            Left = 12
            Top = 8
            Width = 98
            Height = 15
            Caption = 'Banco / Financeira'
          end
          object lbFCartorio: TLabel
            Left = 352
            Top = 8
            Width = 43
            Height = 15
            Caption = 'Cart'#243'rio'
          end
          object lbFDataIni: TLabel
            Left = 312
            Top = 44
            Width = 56
            Height = 15
            Caption = 'Data in'#237'cio'
          end
          object lbFDataFim: TLabel
            Left = 442
            Top = 44
            Width = 69
            Height = 15
            Caption = 'Data t'#233'rmino'
          end
          object cbFCredor: TComboBox
            Left = 12
            Top = 24
            Width = 330
            Height = 23
            Style = csDropDownList
            TabOrder = 0
          end
          object cbFCartorio: TComboBox
            Left = 352
            Top = 24
            Width = 320
            Height = 23
            Style = csDropDownList
            TabOrder = 1
          end
          object ckFData: TCheckBox
            Left = 12
            Top = 62
            Width = 120
            Height = 19
            Caption = 'Filtro por data'
            TabOrder = 2
          end
          object cbFTipoData: TComboBox
            Left = 140
            Top = 60
            Width = 160
            Height = 23
            Style = csDropDownList
            TabOrder = 3
          end
          object dtFIni: TDateTimePicker
            Left = 312
            Top = 60
            Width = 120
            Height = 23
            Date = 46375.000000000000000000
            Time = 0.429487650464579900
            TabOrder = 4
          end
          object dtFFim: TDateTimePicker
            Left = 442
            Top = 60
            Width = 120
            Height = 23
            Date = 46375.000000000000000000
            Time = 0.429487650464579900
            TabOrder = 5
          end
          object ckFNaoSuspenso: TCheckBox
            Left = 12
            Top = 104
            Width = 300
            Height = 19
            Caption = ' N'#227'o mostrar Suspenso'
            TabOrder = 6
          end
          object ckFNaoCancelado: TCheckBox
            Left = 12
            Top = 128
            Width = 300
            Height = 19
            Caption = ' N'#227'o mostrar cancelado(s)'
            TabOrder = 7
          end
          object ckFSoCancelado: TCheckBox
            Left = 12
            Top = 152
            Width = 300
            Height = 19
            Caption = 'Mostrar somente cancelado(s)'
            TabOrder = 8
          end
          object ckFMinhaLista: TCheckBox
            Left = 352
            Top = 104
            Width = 300
            Height = 19
            Caption = ' Somente minha lista / tarefa'
            TabOrder = 9
          end
          object ckFExigencia: TCheckBox
            Left = 352
            Top = 128
            Width = 300
            Height = 19
            Caption = 'Somente Exig'#234'ncias'
            TabOrder = 10
          end
        end
      end
    end
    object pnFiltroBotoes: TPanel
      Left = 0
      Top = 376
      Width = 696
      Height = 40
      Align = alBottom
      BevelOuter = bvNone
      ShowCaption = False
      TabOrder = 0
      DesignSize = (
        696
        40)
      object btnFiltroPesquisar: TButton
        Left = 10
        Top = 6
        Width = 110
        Height = 27
        Caption = 'Pesquisar'
        TabOrder = 0
        OnClick = btnFiltroPesquisarClick
      end
      object btnFiltroLimpar: TButton
        Left = 126
        Top = 6
        Width = 120
        Height = 27
        Caption = 'Limpar filtros'
        TabOrder = 1
        OnClick = btnFiltroLimparClick
      end
      object btnFiltroFechar: TButton
        Left = 586
        Top = 6
        Width = 100
        Height = 27
        Anchors = [akTop, akRight]
        Caption = 'Fechar'
        TabOrder = 2
        OnClick = btnFiltroFecharClick
      end
    end
  end
  object advPTemplantesGrid: TPanel
    Left = 540
    Top = 56
    Width = 760
    Height = 400
    BevelOuter = bvNone
    BorderStyle = bsSingle
    ParentBackground = False
    ShowCaption = False
    TabOrder = 4
    Visible = False
    object lbTGTitulo: TLabel
      Left = 12
      Top = 8
      Width = 86
      Height = 15
      Caption = 'Modelo de Grid'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbTGCod: TLabel
      Left = 12
      Top = 34
      Width = 39
      Height = 15
      Caption = 'C'#243'digo'
    end
    object lbTGDes: TLabel
      Left = 90
      Top = 34
      Width = 51
      Height = 15
      Caption = 'Descri'#231#227'o'
    end
    object lbTGModelo: TLabel
      Left = 540
      Top = 34
      Width = 116
      Height = 15
      Caption = 'Abrir modelo gravado'
    end
    object lbTGDisp: TLabel
      Left = 12
      Top = 84
      Width = 234
      Height = 15
      Caption = 'Colunas dispon'#237'veis   ('#9733' = campo adicional)'
    end
    object lbTGSel: TLabel
      Left = 406
      Top = 84
      Width = 166
      Height = 15
      Caption = 'Colunas do modelo (na ordem)'
    end
    object eTGCod: TEdit
      Left = 12
      Top = 50
      Width = 70
      Height = 23
      Alignment = taRightJustify
      TabOrder = 0
      TextHint = 'novo'
      OnExit = eTGCodExit
      OnKeyPress = eTGCodKeyPress
    end
    object eTGDes: TEdit
      Left = 90
      Top = 50
      Width = 360
      Height = 23
      TabOrder = 1
    end
    object ckTGAtivo: TCheckBox
      Left = 460
      Top = 52
      Width = 70
      Height = 19
      Caption = 'Ativo'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
    object cbTGModelo: TComboBox
      Left = 540
      Top = 50
      Width = 206
      Height = 23
      Style = csDropDownList
      TabOrder = 15
      OnChange = cbTGModeloChange
    end
    object lstTGDisp: TListBox
      Left = 12
      Top = 100
      Width = 320
      Height = 250
      ItemHeight = 15
      MultiSelect = True
      TabOrder = 3
    end
    object btnTGAdd: TButton
      Left = 342
      Top = 130
      Width = 56
      Height = 27
      Caption = '>'
      TabOrder = 4
      OnClick = btnTGAddClick
    end
    object btnTGAddTodos: TButton
      Left = 342
      Top = 162
      Width = 56
      Height = 27
      Caption = '>>'
      TabOrder = 5
      OnClick = btnTGAddTodosClick
    end
    object btnTGRem: TButton
      Left = 342
      Top = 194
      Width = 56
      Height = 27
      Caption = '<'
      TabOrder = 6
      OnClick = btnTGRemClick
    end
    object btnTGRemTodos: TButton
      Left = 342
      Top = 226
      Width = 56
      Height = 27
      Caption = '<<'
      TabOrder = 7
      OnClick = btnTGRemTodosClick
    end
    object lstTGSel: TListBox
      Left = 406
      Top = 100
      Width = 300
      Height = 250
      ItemHeight = 15
      TabOrder = 8
    end
    object btnTGSobe: TButton
      Left = 714
      Top = 150
      Width = 32
      Height = 27
      Caption = #8593
      TabOrder = 9
      OnClick = btnTGSobeClick
    end
    object btnTGDesce: TButton
      Left = 714
      Top = 186
      Width = 32
      Height = 27
      Caption = #8595
      TabOrder = 10
      OnClick = btnTGDesceClick
    end
    object bTGNovo: TButton
      Left = 12
      Top = 360
      Width = 90
      Height = 27
      Caption = 'Novo'
      TabOrder = 11
      OnClick = bTGNovoClick
    end
    object bIncTG: TButton
      Left = 108
      Top = 360
      Width = 130
      Height = 27
      Caption = 'Incluir / Alterar'
      TabOrder = 12
      OnClick = bIncTGClick
    end
    object bTGExcluir: TButton
      Left = 244
      Top = 360
      Width = 90
      Height = 27
      Caption = 'Excluir'
      TabOrder = 13
      OnClick = bTGExcluirClick
    end
    object bTGFechar: TButton
      Left = 656
      Top = 360
      Width = 90
      Height = 27
      Caption = 'Fechar'
      TabOrder = 14
      OnClick = bTGFecharClick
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
      Caption = 'Agrupar pela coluna selecionada (com totais)'
      OnClick = miAgruparClick
    end
    object miDesagrupar: TMenuItem
      Caption = 'Desagrupar'
      OnClick = miDesagruparClick
    end
    object miSep2: TMenuItem
      Caption = '-'
    end
    object miGravarLarguras: TMenuItem
      Caption = 'Gravar larguras das colunas (meu usu'#225'rio)'
      OnClick = miGravarLargurasClick
    end
    object miLarguraModelo: TMenuItem
      Caption = 'Voltar '#224's larguras do modelo'
      OnClick = miLarguraModeloClick
    end
    object miSep3: TMenuItem
      Caption = '-'
    end
    object miCopiar: TMenuItem
      Caption = 'Copiar c'#233'lula'
      OnClick = miCopiarClick
    end
  end
  object pmExportar: TPopupMenu
    Left = 720
    Top = 320
    object miExcel: TMenuItem
      Caption = 'Exportar para Excel (.xls)'
      OnClick = miExcelClick
    end
    object miPDF: TMenuItem
      Caption = 'Exportar para PDF'
      OnClick = miPDFClick
    end
  end
end
