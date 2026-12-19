object fCadastroGeral: TfCadastroGeral
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Cadastro Geral'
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
  OnResize = FormResize
  OnShow = FormShow
  TextHeight = 15
  object pnCabecalho: TPanel
    Left = 0
    Top = 0
    Width = 1340
    Height = 62
    Align = alTop
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 0
    object pnStatus: TPanel
      Tag = 1
      AlignWithMargins = True
      Left = 4
      Top = 2
      Width = 230
      Height = 58
      Margins.Left = 4
      Margins.Top = 2
      Margins.Bottom = 2
      Align = alLeft
      BevelOuter = bvNone
      Color = clRed
      ParentBackground = False
      ShowCaption = False
      TabOrder = 0
      object lbStatus1: TLabel
        Left = 0
        Top = 6
        Width = 230
        Height = 17
        Alignment = taCenter
        AutoSize = False
        Caption = 'SITUA'#199#195'O'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Consolas'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStatus2: TLabel
        Left = 0
        Top = 24
        Width = 230
        Height = 17
        Alignment = taCenter
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Consolas'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbStatus3: TLabel
        Left = 0
        Top = 42
        Width = 230
        Height = 17
        Alignment = taCenter
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -10
        Font.Name = 'Consolas'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pnInfo: TPanel
      AlignWithMargins = True
      Left = 245
      Top = 3
      Width = 1092
      Height = 56
      Margins.Left = 8
      Align = alClient
      BevelOuter = bvNone
      ShowCaption = False
      TabOrder = 1
      object pnLinha1: TPanel
        Left = 0
        Top = 0
        Width = 1092
        Height = 19
        Align = alTop
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 0
      end
      object pnLinha2: TPanel
        Left = 0
        Top = 19
        Width = 1092
        Height = 19
        Align = alTop
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 1
      end
      object pnLinha3: TPanel
        Left = 0
        Top = 38
        Width = 1092
        Height = 19
        Align = alTop
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 2
      end
    end
  end
  object pnBotoes: TPanel
    Left = 0
    Top = 642
    Width = 1340
    Height = 38
    Align = alBottom
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 1
    object lbAviso: TLabel
      Left = 510
      Top = 11
      Width = 3
      Height = 15
    end
    object btnIncluir: TButton
      Left = 8
      Top = 6
      Width = 100
      Height = 27
      Caption = '+ Incluir'
      Enabled = False
      TabOrder = 0
    end
    object btnAlterar: TButton
      Left = 112
      Top = 6
      Width = 110
      Height = 27
      Caption = #10003' Alterar'
      Enabled = False
      TabOrder = 1
      OnClick = btnAlterarClick
    end
    object btnRequerimento: TButton
      Left = 226
      Top = 6
      Width = 120
      Height = 27
      Caption = 'Requerimento'
      Enabled = False
      TabOrder = 2
    end
    object ckClonar: TCheckBox
      Left = 362
      Top = 10
      Width = 130
      Height = 19
      Caption = 'Clonar cadastro'
      Enabled = False
      TabOrder = 3
    end
  end
  object pcAbas: TTMSFNCPageControl
    Left = 0
    Top = 62
    Width = 1340
    Height = 580
    Align = alClient
    ParentDoubleBuffered = False
    DoubleBuffered = True
    ParentColor = True
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    TabAppearance.Font.Charset = DEFAULT_CHARSET
    TabAppearance.Font.Color = clWindowText
    TabAppearance.Font.Height = -12
    TabAppearance.Font.Name = 'Consolas'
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
    TabSize.Margins.Left = 8.000000000000000000
    TabSize.Margins.Top = 8.000000000000000000
    TabSize.Margins.Right = 8.000000000000000000
    TabSize.Margins.Bottom = 8.000000000000000000
    TabOrder = 2
    TabSize.Height = 34.000000000000000000
    Pages = <
      item
        Text = 'Dados da Intima'#231#227'o - Altera'#231#227'o ( F2 )'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Hist'#243'rico ( F3 )'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Devedor /  Mutu'#225'rio'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Prefeituras - Emiss'#227'o de documentos'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Complemento do Im'#243'vel'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Lista de documentos'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end
      item
        Text = 'Campos adicionais'
        Bitmaps = <>
        DisabledBitmaps = <>
        UseDefaultAppearance = True
      end>
    object pgDados: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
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
        Height = 580
        Align = alClient
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 0
        ParentBackground = False
        object pnDevedoresTopo: TPanel
          Left = 0
          Top = 0
          Width = 1340
          Height = 120
          Align = alTop
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 0
          object pnDevIcone: TPanel
            Left = 0
            Top = 0
            Width = 40
            Height = 120
            Align = alLeft
            BevelOuter = bvNone
            ShowCaption = False
            TabOrder = 0
            object lbDevIcone: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 8
              Width = 34
              Height = 24
              Margins.Top = 8
              Align = alTop
              Alignment = taCenter
              AutoSize = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -20
              Font.Name = 'Segoe MDL2 Assets'
              Font.Style = []
              ParentFont = False
            end
          end
          object GridDevedores: TTMSFNCDataGrid
            Left = 40
            Top = 0
            Width = 1300
            Height = 120
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabOrder = 1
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
            SortIndicatorAppearance.IndexFont.Height = -16
            SortIndicatorAppearance.IndexFont.Name = 'Segoe UI'
            SortIndicatorAppearance.IndexFont.Style = []
            OnCellClick = GridDevedoresCellClick
          end
        end
        object pnLateral: TPanel
          Left = 1050
          Top = 120
          Width = 290
          Height = 460
          Align = alRight
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 1
          object lbExigencia: TLabel
            AlignWithMargins = True
            Left = 6
            Top = 6
            Width = 281
            Height = 15
            Margins.Left = 6
            Margins.Top = 6
            Align = alTop
            Caption = 'Exig'#234'ncia(s) do Cart'#243'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Consolas'
            Font.Style = [fsBold]
            ParentFont = False
            ExplicitWidth = 168
          end
          object pnObsLateral: TPanel
            Left = 0
            Top = 260
            Width = 290
            Height = 200
            Align = alBottom
            BevelOuter = bvNone
            ShowCaption = False
            TabOrder = 1
            object lbObs: TLabel
              AlignWithMargins = True
              Left = 6
              Top = 6
              Width = 281
              Height = 15
              Margins.Left = 6
              Margins.Top = 6
              Align = alTop
              Caption = 'Observa'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Consolas'
              Font.Style = [fsBold]
              ParentFont = False
              ExplicitWidth = 70
            end
            object mObs: TMemo
              Left = 0
              Top = 24
              Width = 290
              Height = 176
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Consolas'
              Font.Style = []
              ParentFont = False
              ScrollBars = ssVertical
              TabOrder = 0
              OnChange = CampoAlterado
            end
          end
          object mExigencia: TMemo
            Left = 0
            Top = 24
            Width = 290
            Height = 236
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Consolas'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssVertical
            TabOrder = 0
            OnChange = CampoAlterado
          end
        end
        object pnDadosMeio: TPanel
          Left = 0
          Top = 120
          Width = 1050
          Height = 460
          Align = alClient
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 2
          object pcDadosSub: TTMSFNCPageControl
            Left = 0
            Top = 0
            Width = 1050
            Height = 470
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            ParentColor = True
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
            TabSize.Margins.Left = 8.000000000000000000
            TabSize.Margins.Top = 8.000000000000000000
            TabSize.Margins.Right = 8.000000000000000000
            TabSize.Margins.Bottom = 8.000000000000000000
            TabOrder = 0
            TabSize.Height = 34.000000000000000000
            Pages = <
              item
                Text = 'Dados'
                Bitmaps = <>
                DisabledBitmaps = <>
                UseDefaultAppearance = True
              end>
            object pgDadosForm: TTMSFNCPageControlContainer
              AlignWithMargins = True
              Left = 0
              Top = 42
              Width = 1050
              Height = 428
              Margins.Left = 0
              Margins.Top = 42
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              ParentDoubleBuffered = False
              DoubleBuffered = True
              TabStop = False
              TabOrder = 0
              PageIndex = 0
              IsActive = True
              object sbDados: TScrollBox
                Left = 0
                Top = 0
                Width = 1050
                Height = 460
                Align = alClient
                BorderStyle = bsNone
                TabOrder = 0
                object lbCredor: TLabel
                  Left = 8
                  Top = 6
                  Width = 106
                  Height = 15
                  Caption = 'Banco / Financeira *'
                end
                object lbCredorCNPJ: TLabel
                  Left = 446
                  Top = 6
                  Width = 27
                  Height = 15
                  Caption = 'CNPJ'
                end
                object lbCredorEndereco: TLabel
                  Left = 624
                  Top = 6
                  Width = 102
                  Height = 15
                  Caption = 'Endere'#231'o do banco'
                end
                object lbCartorioCod: TLabel
                  Left = 1012
                  Top = 6
                  Width = 174
                  Height = 15
                  Caption = 'Cart'#243'rio de Registro do Im'#243'veis *'
                end
                object lbRegistro: TLabel
                  Left = 8
                  Top = 50
                  Width = 99
                  Height = 15
                  Caption = 'Registro do im'#243'vel'
                end
                object lbMatricula: TLabel
                  Left = 206
                  Top = 50
                  Width = 114
                  Height = 15
                  Caption = 'Matr'#237'cula do im'#243'vel *'
                end
                object lbSubtipo: TLabel
                  Left = 304
                  Top = 50
                  Width = 85
                  Height = 15
                  Caption = 'Subtipo do Bem'
                end
                object lbClassif: TLabel
                  Left = 412
                  Top = 50
                  Width = 93
                  Height = 15
                  Caption = 'Classific. Im'#243'vel *'
                end
                object lbEndereco: TLabel
                  Left = 624
                  Top = 50
                  Width = 105
                  Height = 15
                  Caption = 'Endere'#231'o do Im'#243'vel'
                end
                object lbComplemento: TLabel
                  Left = 8
                  Top = 94
                  Width = 77
                  Height = 15
                  Caption = 'Complemento'
                end
                object lbNumero: TLabel
                  Left = 296
                  Top = 94
                  Width = 44
                  Height = 15
                  Caption = 'N'#250'mero'
                end
                object lbBairro: TLabel
                  Left = 394
                  Top = 94
                  Width = 31
                  Height = 15
                  Caption = 'Bairro'
                end
                object lbCidade: TLabel
                  Left = 624
                  Top = 94
                  Width = 45
                  Height = 15
                  Caption = 'Cidade *'
                end
                object lbUF: TLabel
                  Left = 912
                  Top = 94
                  Width = 22
                  Height = 15
                  Caption = 'UF *'
                end
                object lbCEP: TLabel
                  Left = 980
                  Top = 94
                  Width = 21
                  Height = 15
                  Caption = 'CEP'
                end
                object lbValorAvaliacao: TLabel
                  Left = 1088
                  Top = 94
                  Width = 107
                  Height = 15
                  Caption = 'Vlr Avalia'#231#227'o im'#243'vel'
                end
                object lbQtdParcelas: TLabel
                  Left = 8
                  Top = 138
                  Width = 88
                  Height = 15
                  Caption = 'Qtde de Parcelas'
                end
                object lbPrimeiroVenc: TLabel
                  Left = 206
                  Top = 138
                  Width = 77
                  Height = 15
                  Caption = '1'#186' Vencimento'
                end
                object lbValorDeclarado: TLabel
                  Left = 324
                  Top = 138
                  Width = 70
                  Height = 15
                  Caption = 'Vlr Declarado'
                end
                object lbDataContrato: TLabel
                  Left = 472
                  Top = 138
                  Width = 65
                  Height = 15
                  Caption = 'Dt. Contrato'
                end
                object lbContrato: TLabel
                  Left = 624
                  Top = 138
                  Width = 72
                  Height = 15
                  Caption = 'N'#186' Contrato *'
                end
                object lbClausulas: TLabel
                  Left = 8
                  Top = 182
                  Width = 111
                  Height = 15
                  Caption = 'Cl'#225'usulas de outorga'
                end
                object lbOutorgaNenhuma: TLabel
                  Left = 96
                  Top = 202
                  Width = 118
                  Height = 15
                  Caption = 'Nenhuma selecionada'
                end
                object lbNumCliente: TLabel
                  Left = 8
                  Top = 226
                  Width = 109
                  Height = 15
                  Caption = 'N'#186' do Cliente / A'#231#227'o'
                end
                object lbMensalista: TLabel
                  Left = 206
                  Top = 226
                  Width = 56
                  Height = 15
                  Caption = 'Mensalista'
                end
                object lbProduto: TLabel
                  Left = 364
                  Top = 226
                  Width = 66
                  Height = 15
                  Caption = 'Sub produto'
                end
                object lbFase: TLabel
                  Left = 522
                  Top = 226
                  Width = 23
                  Height = 15
                  Caption = 'Fase'
                end
                object lbResponsavel: TLabel
                  Left = 720
                  Top = 226
                  Width = 108
                  Height = 15
                  Caption = 'Tarefa / Respons'#225'vel'
                end
                object lbPrioridade: TLabel
                  Left = 918
                  Top = 226
                  Width = 54
                  Height = 15
                  Caption = 'Prioridade'
                end
                object lbTipoContrato: TLabel
                  Left = 1026
                  Top = 226
                  Width = 74
                  Height = 15
                  Caption = 'Tipo Contrato'
                end
                object lbValorAtraso: TLabel
                  Left = 1234
                  Top = 226
                  Width = 71
                  Height = 15
                  Caption = 'Vlr em Atraso'
                end
                object lbDiasAtraso: TLabel
                  Left = 8
                  Top = 270
                  Width = 99
                  Height = 15
                  Caption = 'Qtd dias em atraso'
                end
                object lbPrazo: TLabel
                  Left = 126
                  Top = 270
                  Width = 29
                  Height = 15
                  Caption = 'Prazo'
                end
                object lbProtocolo: TLabel
                  Left = 244
                  Top = 270
                  Width = 90
                  Height = 15
                  Caption = 'N'#186' Protocolo CRI'
                end
                object lbMelhorContato: TLabel
                  Left = 442
                  Top = 270
                  Width = 82
                  Height = 15
                  Caption = 'Melhor contato'
                end
                object lbSituacaoFlags: TLabel
                  Left = 574
                  Top = 270
                  Width = 112
                  Height = 15
                  Caption = 'Situa'#231#227'o do processo'
                end
                object edCredor: TEdit
                  Left = 8
                  Top = 22
                  Width = 430
                  Height = 23
                  TabOrder = 0
                  OnChange = CampoAlterado
                end
                object edCredorCNPJ: TEdit
                  Left = 446
                  Top = 22
                  Width = 170
                  Height = 23
                  TabOrder = 1
                  OnChange = CampoAlterado
                end
                object edCredorEndereco: TEdit
                  Left = 624
                  Top = 22
                  Width = 380
                  Height = 23
                  TabOrder = 2
                  OnChange = CampoAlterado
                end
                object edCartorioCod: TEdit
                  Left = 1012
                  Top = 22
                  Width = 60
                  Height = 23
                  Alignment = taRightJustify
                  TabOrder = 3
                  OnChange = CampoAlterado
                end
                object edCartorio: TEdit
                  Left = 1076
                  Top = 22
                  Width = 380
                  Height = 23
                  TabOrder = 4
                  OnChange = CampoAlterado
                end
                object edRegistro: TEdit
                  Left = 8
                  Top = 66
                  Width = 190
                  Height = 23
                  TabOrder = 5
                  OnChange = CampoAlterado
                end
                object edMatricula: TEdit
                  Left = 206
                  Top = 66
                  Width = 90
                  Height = 23
                  TabOrder = 6
                  OnChange = CampoAlterado
                end
                object cbSubtipo: TComboBox
                  Left = 304
                  Top = 66
                  Width = 100
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 7
                  OnChange = CampoAlterado
                end
                object cbClassif: TComboBox
                  Left = 412
                  Top = 66
                  Width = 100
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 8
                  OnChange = CampoAlterado
                end
                object ckCondominio: TCheckBox
                  Left = 520
                  Top = 69
                  Width = 100
                  Height = 19
                  Caption = 'Condom'#237'nio'
                  TabOrder = 9
                  OnClick = CampoAlterado
                end
                object edEndereco: TEdit
                  Left = 624
                  Top = 66
                  Width = 832
                  Height = 23
                  TabOrder = 10
                  OnChange = CampoAlterado
                end
                object edComplemento: TEdit
                  Left = 8
                  Top = 110
                  Width = 280
                  Height = 23
                  TabOrder = 11
                  OnChange = CampoAlterado
                end
                object edNumero: TEdit
                  Left = 296
                  Top = 110
                  Width = 90
                  Height = 23
                  TabOrder = 12
                  OnChange = CampoAlterado
                end
                object edBairro: TEdit
                  Left = 394
                  Top = 110
                  Width = 222
                  Height = 23
                  TabOrder = 13
                  OnChange = CampoAlterado
                end
                object edCidade: TEdit
                  Left = 624
                  Top = 110
                  Width = 280
                  Height = 23
                  TabOrder = 14
                  OnChange = CampoAlterado
                end
                object cbUF: TComboBox
                  Left = 912
                  Top = 110
                  Width = 60
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 15
                  OnChange = CampoAlterado
                end
                object edCEP: TEdit
                  Left = 980
                  Top = 110
                  Width = 100
                  Height = 23
                  TabOrder = 16
                  OnChange = CampoAlterado
                end
                object edValorAvaliacao: TEdit
                  Left = 1088
                  Top = 110
                  Width = 140
                  Height = 23
                  Alignment = taRightJustify
                  TabOrder = 17
                  OnChange = CampoAlterado
                end
                object edQtdParcelas: TEdit
                  Left = 8
                  Top = 154
                  Width = 190
                  Height = 23
                  TabOrder = 18
                  OnChange = CampoAlterado
                end
                object dtPrimeiroVenc: TDateTimePicker
                  Left = 206
                  Top = 154
                  Width = 110
                  Height = 23
                  Date = 46369.000000000000000000
                  Time = 0.973078703704231900
                  TabOrder = 19
                  OnChange = CampoAlterado
                end
                object edValorDeclarado: TEdit
                  Left = 324
                  Top = 154
                  Width = 140
                  Height = 23
                  Alignment = taRightJustify
                  TabOrder = 20
                  OnChange = CampoAlterado
                end
                object dtDataContrato: TDateTimePicker
                  Left = 472
                  Top = 154
                  Width = 110
                  Height = 23
                  Date = 46369.000000000000000000
                  Time = 0.973078715280280400
                  TabOrder = 21
                  OnChange = CampoAlterado
                end
                object edContrato: TEdit
                  Left = 624
                  Top = 154
                  Width = 380
                  Height = 23
                  TabOrder = 22
                  OnChange = CampoAlterado
                end
                object pnOutorga: TPanel
                  Tag = 1
                  Left = 8
                  Top = 199
                  Width = 80
                  Height = 21
                  BevelOuter = bvNone
                  Caption = 'Outorga'
                  Color = clTeal
                  ParentBackground = False
                  TabOrder = 23
                end
                object edNumCliente: TEdit
                  Left = 8
                  Top = 242
                  Width = 190
                  Height = 23
                  TabOrder = 24
                  OnChange = CampoAlterado
                end
                object cbMensalista: TComboBox
                  Left = 206
                  Top = 242
                  Width = 150
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 25
                  OnChange = CampoAlterado
                end
                object cbProduto: TComboBox
                  Left = 364
                  Top = 242
                  Width = 150
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 26
                  OnChange = CampoAlterado
                end
                object cbFase: TComboBox
                  Left = 522
                  Top = 242
                  Width = 190
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 27
                  OnChange = CampoAlterado
                end
                object cbResponsavel: TComboBox
                  Left = 720
                  Top = 242
                  Width = 190
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 28
                  OnChange = CampoAlterado
                end
                object cbPrioridade: TComboBox
                  Left = 918
                  Top = 242
                  Width = 100
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 29
                  OnChange = CampoAlterado
                end
                object cbTipoContrato: TComboBox
                  Left = 1026
                  Top = 242
                  Width = 200
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 30
                  OnChange = CampoAlterado
                end
                object edValorAtraso: TEdit
                  Left = 1234
                  Top = 242
                  Width = 140
                  Height = 23
                  Alignment = taRightJustify
                  TabOrder = 31
                  OnChange = CampoAlterado
                end
                object edDiasAtraso: TEdit
                  Left = 8
                  Top = 286
                  Width = 110
                  Height = 23
                  Alignment = taRightJustify
                  TabOrder = 32
                  OnChange = CampoAlterado
                end
                object dtPrazo: TDateTimePicker
                  Left = 126
                  Top = 286
                  Width = 110
                  Height = 23
                  Date = 46369.000000000000000000
                  Time = 0.973078726849053100
                  TabOrder = 33
                  OnChange = CampoAlterado
                end
                object edProtocolo: TEdit
                  Left = 244
                  Top = 286
                  Width = 190
                  Height = 23
                  TabOrder = 34
                  OnChange = CampoAlterado
                end
                object cbMelhorContato: TComboBox
                  Left = 442
                  Top = 286
                  Width = 120
                  Height = 23
                  Style = csDropDownList
                  TabOrder = 35
                  OnChange = CampoAlterado
                end
                object ckSuspenso: TCheckBox
                  Left = 574
                  Top = 289
                  Width = 92
                  Height = 19
                  Caption = 'Suspenso'
                  TabOrder = 36
                  OnClick = CampoAlterado
                end
                object ckCancelado: TCheckBox
                  Left = 670
                  Top = 289
                  Width = 96
                  Height = 19
                  Caption = 'Cancelado'
                  TabOrder = 37
                  OnClick = CampoAlterado
                end
                object ckConcluido: TCheckBox
                  Left = 770
                  Top = 289
                  Width = 100
                  Height = 19
                  Caption = 'Conclu'#237'do'
                  TabOrder = 38
                  OnClick = CampoAlterado
                end
                object pnImoveis: TPanel
                  Left = 8
                  Top = 322
                  Width = 1448
                  Height = 70
                  BevelOuter = bvNone
                  ShowCaption = False
                  TabOrder = 39
                  object lbImoveisTit: TLabel
                    Left = 10
                    Top = 6
                    Width = 112
                    Height = 15
                    Caption = 'Im'#243'veis do contrato'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -12
                    Font.Name = 'Segoe UI'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbImovelPrincipal: TLabel
                    Left = 18
                    Top = 28
                    Width = 107
                    Height = 15
                    Caption = '1 - Im'#243'vel principal'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -12
                    Font.Name = 'Segoe UI'
                    Font.Style = [fsBold]
                    ParentFont = False
                  end
                  object lbImovelDesc: TLabel
                    Left = 18
                    Top = 48
                    Width = 3
                    Height = 15
                  end
                  object pnBadgePrincipal: TPanel
                    Tag = 1
                    Left = 160
                    Top = 27
                    Width = 62
                    Height = 17
                    BevelOuter = bvNone
                    Caption = 'Principal'
                    Color = clTeal
                    ParentBackground = False
                    TabOrder = 0
                  end
                end
              end
            end
          end
        end
      end
    end
    object pgHistorico: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 1
      PageIndex = 1
      IsActive = False
      object pnAbaHistorico: TPanel
        Left = 0
        Top = 0
        Width = 1340
        Height = 580
        Align = alClient
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 0
        ParentBackground = False
        object pcHist: TTMSFNCPageControl
          Left = 0
          Top = 0
          Width = 1340
          Height = 580
          Align = alClient
          ParentDoubleBuffered = False
          DoubleBuffered = True
          ParentColor = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          TabAppearance.Font.Charset = DEFAULT_CHARSET
          TabAppearance.Font.Color = clWindowText
          TabAppearance.Font.Height = -12
          TabAppearance.Font.Name = 'Consolas'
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
          TabSize.Margins.Left = 8.000000000000000000
          TabSize.Margins.Top = 8.000000000000000000
          TabSize.Margins.Right = 8.000000000000000000
          TabSize.Margins.Bottom = 8.000000000000000000
          TabOrder = 0
          TabSize.Height = 34.000000000000000000
          Pages = <
            item
              Text = 'Andamento'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'Custas'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'Acordo'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'Contato com comprador'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'Dados exclu'#237'dos'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'IA Importa Dados'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end
            item
              Text = 'Monitor Andamento Plataforma'
              Bitmaps = <>
              DisabledBitmaps = <>
              UseDefaultAppearance = True
            end>
          object pgAndamento: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 0
            PageIndex = 0
            IsActive = True
            object pnAndamento: TPanel
              Left = 0
              Top = 0
              Width = 1340
              Height = 580
              Align = alClient
              BevelOuter = bvNone
              ShowCaption = False
              TabOrder = 0
              ParentBackground = False
              object pnHistFiltros: TPanel
                Left = 0
                Top = 0
                Width = 1340
                Height = 30
                Align = alTop
                BevelOuter = bvNone
                ShowCaption = False
                TabOrder = 0
                object ckCasoReiniciado: TCheckBox
                  Left = 8
                  Top = 6
                  Width = 120
                  Height = 19
                  Caption = 'Caso Reiniciado'
                  TabOrder = 0
                end
                object ckArquivo: TCheckBox
                  Left = 136
                  Top = 6
                  Width = 260
                  Height = 19
                  Caption = 'Arquivo ( ** Arquivo existente na pasta )'
                  TabOrder = 1
                end
                object ckFaseStatus: TCheckBox
                  Left = 404
                  Top = 6
                  Width = 175
                  Height = 19
                  Caption = 'Fase / Andamento / Status'
                  Checked = True
                  State = cbChecked
                  TabOrder = 2
                  OnClick = HistOpcaoClick
                end
                object ckBI: TCheckBox
                  Left = 586
                  Top = 6
                  Width = 330
                  Height = 19
                  Caption = 'BI - Tempo contabilizado - Demora do retorno cliente'
                  Checked = True
                  State = cbChecked
                  TabOrder = 3
                  OnClick = HistOpcaoClick
                end
                object ckObsInterna: TCheckBox
                  Left = 924
                  Top = 6
                  Width = 270
                  Height = 19
                  Caption = 'Visualizar acompanhamento e obs interna'
                  Checked = True
                  State = cbChecked
                  TabOrder = 4
                  OnClick = HistOpcaoClick
                end
              end
              object pnHistIcones: TPanel
                Left = 1300
                Top = 30
                Width = 40
                Height = 430
                Align = alRight
                BevelOuter = bvNone
                ShowCaption = False
                TabOrder = 1
                object sbHistAtualizar: TSpeedButton
                  Left = 0
                  Top = 0
                  Width = 40
                  Height = 36
                  Hint = 'Atualizar'
                  Align = alTop
                  Flat = True
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = sbHistAtualizarClick
                end
                object sbHistAnexo: TSpeedButton
                  Left = 0
                  Top = 36
                  Width = 40
                  Height = 36
                  Hint = 'Anexos'
                  Align = alTop
                  Flat = True
                  ParentShowHint = False
                  ShowHint = True
                end
                object sbHistTelefone: TSpeedButton
                  Left = 0
                  Top = 72
                  Width = 40
                  Height = 36
                  Hint = 'Ligar'
                  Align = alTop
                  Flat = True
                  ParentShowHint = False
                  ShowHint = True
                end
                object sbHistEmail: TSpeedButton
                  Left = 0
                  Top = 108
                  Width = 40
                  Height = 36
                  Hint = 'E-mail'
                  Align = alTop
                  Flat = True
                  ParentShowHint = False
                  ShowHint = True
                end
              end
              object pnHistMemos: TPanel
                Left = 0
                Top = 460
                Width = 1340
                Height = 120
                Align = alBottom
                BevelOuter = bvNone
                ShowCaption = False
                TabOrder = 2
                object mComplemento: TMemo
                  Left = 0
                  Top = 0
                  Width = 650
                  Height = 120
                  Align = alLeft
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -12
                  Font.Name = 'Consolas'
                  Font.Style = []
                  ParentFont = False
                  ReadOnly = True
                  ScrollBars = ssVertical
                  TabOrder = 0
                end
                object mObsInterna: TMemo
                  Left = 650
                  Top = 0
                  Width = 690
                  Height = 120
                  Align = alClient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -12
                  Font.Name = 'Consolas'
                  Font.Style = []
                  ParentFont = False
                  ReadOnly = True
                  ScrollBars = ssVertical
                  TabOrder = 1
                end
              end
              object GridAndamentos: TTMSFNCDataGrid
                Left = 0
                Top = 30
                Width = 1300
                Height = 430
                Align = alClient
                ParentDoubleBuffered = False
                DoubleBuffered = True
                TabOrder = 3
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
                SortIndicatorAppearance.IndexFont.Height = -16
                SortIndicatorAppearance.IndexFont.Name = 'Segoe UI'
                SortIndicatorAppearance.IndexFont.Style = []
                OnCellClick = GridAndamentosCellClick
              end
            end
          end
          object pgCustasHist: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 1
            PageIndex = 1
            IsActive = False
            object pnCustasHist: TPanel
              Left = 0
              Top = 0
              Width = 1340
              Height = 580
              Align = alClient
              BevelOuter = bvNone
              ShowCaption = False
              TabOrder = 0
              ParentBackground = False
              object pnTotalCustas: TPanel
                Left = 0
                Top = 550
                Width = 1340
                Height = 30
                Align = alBottom
                BevelOuter = bvNone
                ShowCaption = False
                TabOrder = 1
                object lbTotalCustas: TLabel
                  Left = 10
                  Top = 7
                  Width = 3
                  Height = 15
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -12
                  Font.Name = 'Segoe UI'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
              end
              object GridCustas: TTMSFNCDataGrid
                Left = 0
                Top = 0
                Width = 1340
                Height = 550
                Align = alClient
                ParentDoubleBuffered = False
                DoubleBuffered = True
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
                SortIndicatorAppearance.IndexFont.Height = -16
                SortIndicatorAppearance.IndexFont.Name = 'Segoe UI'
                SortIndicatorAppearance.IndexFont.Style = []
                OnAfterDrawCell = GridCustasAfterDrawCell
                OnBeforeDrawCell = GridCustasBeforeDrawCell
              end
            end
          end
          object pgAcordo: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 2
            PageIndex = 2
            IsActive = False
            object lbAvisoAcordo: TLabel
              AlignWithMargins = True
              Left = 16
              Top = 16
              Width = 400
              Height = 15
              Margins.Left = 16
              Margins.Top = 16
              Margins.Right = 16
              Margins.Bottom = 16
              Align = alTop
              Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
            end
          end
          object pgContato: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 3
            PageIndex = 3
            IsActive = False
            object lbAvisoContato: TLabel
              AlignWithMargins = True
              Left = 16
              Top = 16
              Width = 400
              Height = 15
              Margins.Left = 16
              Margins.Top = 16
              Margins.Right = 16
              Margins.Bottom = 16
              Align = alTop
              Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
            end
          end
          object pgExcluidos: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 4
            PageIndex = 4
            IsActive = False
            object lbAvisoExcluidos: TLabel
              AlignWithMargins = True
              Left = 16
              Top = 16
              Width = 400
              Height = 15
              Margins.Left = 16
              Margins.Top = 16
              Margins.Right = 16
              Margins.Bottom = 16
              Align = alTop
              Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
            end
          end
          object pgIA: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 5
            PageIndex = 5
            IsActive = False
            object lbAvisoIA: TLabel
              AlignWithMargins = True
              Left = 16
              Top = 16
              Width = 400
              Height = 15
              Margins.Left = 16
              Margins.Top = 16
              Margins.Right = 16
              Margins.Bottom = 16
              Align = alTop
              Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
            end
          end
          object pgMonitorPlat: TTMSFNCPageControlContainer
            AlignWithMargins = True
            Left = 0
            Top = 42
            Width = 1340
            Height = 538
            Margins.Left = 0
            Margins.Top = 42
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alClient
            ParentDoubleBuffered = False
            DoubleBuffered = True
            TabStop = False
            TabOrder = 6
            PageIndex = 6
            IsActive = False
            object lbAvisoMonitorPlat: TLabel
              AlignWithMargins = True
              Left = 16
              Top = 16
              Width = 400
              Height = 15
              Margins.Left = 16
              Margins.Top = 16
              Margins.Right = 16
              Margins.Bottom = 16
              Align = alTop
              Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
            end
          end
        end
      end
    end
    object pgDevedor: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 2
      PageIndex = 2
      IsActive = False
      object pnAbaDevedor: TPanel
        Left = 0
        Top = 0
        Width = 1340
        Height = 580
        Align = alClient
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 0
        ParentBackground = False
        object pnCards: TPanel
          Left = 0
          Top = 0
          Width = 1340
          Height = 58
          Align = alTop
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 0
        end
        object pnDevForm: TPanel
          Left = 0
          Top = 58
          Width = 1340
          Height = 100
          Align = alTop
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 1
          object lbPessoa: TLabel
            Left = 8
            Top = 6
            Width = 36
            Height = 15
            Caption = 'Pessoa'
          end
          object lbDevCPF: TLabel
            Left = 116
            Top = 6
            Width = 29
            Height = 15
            Caption = 'CPF *'
          end
          object lbDevNome: TLabel
            Left = 294
            Top = 6
            Width = 112
            Height = 15
            Caption = 'Devedor / Mutu'#225'rio *'
          end
          object lbSexo: TLabel
            Left = 702
            Top = 6
            Width = 32
            Height = 15
            Caption = 'Sexo *'
          end
          object lbRG: TLabel
            Left = 780
            Top = 6
            Width = 15
            Height = 15
            Caption = 'RG'
          end
          object lbProfissao: TLabel
            Left = 958
            Top = 6
            Width = 56
            Height = 15
            Caption = 'Profiss'#227'o *'
          end
          object lbDevEmail: TLabel
            Left = 1136
            Top = 6
            Width = 34
            Height = 15
            Caption = 'e-mail'
          end
          object lbNacionalidade: TLabel
            Left = 1424
            Top = 6
            Width = 84
            Height = 15
            Caption = 'Nacionalidade *'
          end
          object lbTipo: TLabel
            Left = 1542
            Top = 6
            Width = 32
            Height = 15
            Caption = 'Tipo *'
          end
          object lbEstCivil: TLabel
            Left = 8
            Top = 50
            Width = 61
            Height = 15
            Caption = 'Estado Civil'
          end
          object lbRegime: TLabel
            Left = 176
            Top = 50
            Width = 40
            Height = 15
            Caption = 'Regime'
          end
          object lbConjuge: TLabel
            Left = 484
            Top = 50
            Width = 45
            Height = 15
            Caption = 'C'#244'njuge'
          end
          object lbDevTelefone: TLabel
            Left = 812
            Top = 50
            Width = 45
            Height = 15
            Caption = 'Telefone'
          end
          object cbPessoa: TComboBox
            Left = 8
            Top = 22
            Width = 100
            Height = 23
            Style = csDropDownList
            TabOrder = 0
          end
          object edDevCPF: TEdit
            Left = 116
            Top = 22
            Width = 170
            Height = 23
            TabOrder = 1
          end
          object edDevNome: TEdit
            Left = 294
            Top = 22
            Width = 400
            Height = 23
            TabOrder = 2
          end
          object cbSexo: TComboBox
            Left = 702
            Top = 22
            Width = 70
            Height = 23
            Style = csDropDownList
            TabOrder = 3
          end
          object edRG: TEdit
            Left = 780
            Top = 22
            Width = 170
            Height = 23
            TabOrder = 4
          end
          object edProfissao: TEdit
            Left = 958
            Top = 22
            Width = 170
            Height = 23
            TabOrder = 5
          end
          object edDevEmail: TEdit
            Left = 1136
            Top = 22
            Width = 280
            Height = 23
            TabOrder = 6
          end
          object cbNacionalidade: TComboBox
            Left = 1424
            Top = 22
            Width = 110
            Height = 23
            Style = csDropDownList
            TabOrder = 7
          end
          object cbTipo: TComboBox
            Left = 1542
            Top = 22
            Width = 110
            Height = 23
            Style = csDropDownList
            TabOrder = 8
          end
          object cbEstCivil: TComboBox
            Left = 8
            Top = 66
            Width = 160
            Height = 23
            Style = csDropDownList
            TabOrder = 9
          end
          object cbRegime: TComboBox
            Left = 176
            Top = 66
            Width = 300
            Height = 23
            Style = csDropDownList
            TabOrder = 10
          end
          object edConjuge: TEdit
            Left = 484
            Top = 66
            Width = 320
            Height = 23
            TabOrder = 11
          end
          object edDevTelefone: TEdit
            Left = 812
            Top = 66
            Width = 150
            Height = 23
            TabOrder = 12
          end
          object btnLimparDev: TButton
            Left = 1300
            Top = 64
            Width = 100
            Height = 27
            Caption = #215' Limpar'
            TabOrder = 13
            OnClick = btnLimparDevClick
          end
          object btnGravarDev: TButton
            Left = 1408
            Top = 64
            Width = 170
            Height = 27
            Caption = #10003' Gravar participante'
            TabOrder = 14
            OnClick = btnGravarDevClick
          end
        end
        object pnEnderecosTit: TPanel
          Left = 0
          Top = 158
          Width = 1340
          Height = 28
          Align = alTop
          BevelOuter = bvNone
          ShowCaption = False
          TabOrder = 2
          object lbEnderecosTit: TLabel
            Left = 10
            Top = 6
            Width = 144
            Height = 15
            Caption = 'Endere'#231'os do participante'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object GridEnderecos: TTMSFNCDataGrid
          Left = 0
          Top = 186
          Width = 1340
          Height = 90
          Align = alTop
          ParentDoubleBuffered = False
          DoubleBuffered = True
          TabOrder = 3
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
          SortIndicatorAppearance.IndexFont.Height = -16
          SortIndicatorAppearance.IndexFont.Name = 'Segoe UI'
          SortIndicatorAppearance.IndexFont.Style = []
        end
      end
    end
    object pgPrefeituras: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 3
      PageIndex = 3
      IsActive = False
      object lbAvisoPrefeituras: TLabel
        AlignWithMargins = True
        Left = 16
        Top = 16
        Width = 400
        Height = 15
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
      end
    end
    object pgComplemento: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 4
      PageIndex = 4
      IsActive = False
      object lbAvisoComplemento: TLabel
        AlignWithMargins = True
        Left = 16
        Top = 16
        Width = 400
        Height = 15
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
      end
    end
    object pgDocumentos: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 5
      PageIndex = 5
      IsActive = False
      object lbAvisoDocumentos: TLabel
        AlignWithMargins = True
        Left = 16
        Top = 16
        Width = 400
        Height = 15
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Caption = 'Esta aba existe no SGI e n'#227'o faz parte do exemplo.'
      end
    end
    object pgCampos: TTMSFNCPageControlContainer
      AlignWithMargins = True
      Left = 0
      Top = 42
      Width = 1340
      Height = 538
      Margins.Left = 0
      Margins.Top = 42
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      ParentDoubleBuffered = False
      DoubleBuffered = True
      TabStop = False
      TabOrder = 6
      PageIndex = 6
      IsActive = False
      object pnAbaCampos: TPanel
        Left = 0
        Top = 0
        Width = 1340
        Height = 580
        Align = alClient
        BevelOuter = bvNone
        ShowCaption = False
        TabOrder = 0
        ParentBackground = False
        object lbCamposInfo: TLabel
          AlignWithMargins = True
          Left = 16
          Top = 10
          Width = 1321
          Height = 15
          Margins.Left = 16
          Margins.Top = 10
          Align = alTop
          Caption = ' '
          ExplicitWidth = 3
        end
        object sbCamposAdicionais: TScrollBox
          Left = 0
          Top = 28
          Width = 1340
          Height = 552
          Align = alClient
          BorderStyle = bsNone
          TabOrder = 0
        end
      end
    end
  end
end
