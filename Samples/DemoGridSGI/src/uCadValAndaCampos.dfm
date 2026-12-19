object fCadValAndaCampos: TfCadValAndaCampos
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'Campos adicionais'
  ClientHeight = 720
  ClientWidth = 1180
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlEdicao: TPanel
    Left = 0
    Top = 0
    Width = 1180
    Height = 152
    Align = alTop
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 0
    object lblRotulo: TLabel
      Left = 16
      Top = 14
      Width = 200
      Height = 15
      Caption = 'R'#243'tulo:'
    end
    object lblTipo: TLabel
      Left = 16
      Top = 46
      Width = 200
      Height = 15
      Caption = 'Tipo:'
    end
    object lblEscopo: TLabel
      Left = 16
      Top = 78
      Width = 200
      Height = 15
      Caption = 'Escopo:'
    end
    object lblAjuda: TLabel
      Left = 16
      Top = 130
      Width = 1140
      Height = 15
      AutoSize = False
      Caption = ' '
    end
    object eRotulo: TEdit
      Left = 90
      Top = 10
      Width = 440
      Height = 23
      TabOrder = 0
    end
    object cbTipo: TComboBox
      Left = 90
      Top = 42
      Width = 440
      Height = 23
      Style = csDropDownList
      TabOrder = 1
      OnChange = cbTipoChange
    end
    object cbEscopo: TComboBox
      Left = 90
      Top = 74
      Width = 440
      Height = 23
      Style = csDropDownList
      TabOrder = 2
    end
    object ckObrigatorio: TCheckBox
      Left = 90
      Top = 106
      Width = 260
      Height = 17
      Caption = 'Obrigat'#243'rio ao gravar o processo'
      TabOrder = 3
    end
    object ckAtivo: TCheckBox
      Left = 360
      Top = 106
      Width = 100
      Height = 17
      Caption = 'Ativo'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
  end
  object pnlBotoes: TPanel
    Left = 0
    Top = 152
    Width = 1180
    Height = 40
    Align = alTop
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 1
    object btnIncluir: TButton
      Left = 16
      Top = 6
      Width = 100
      Height = 27
      Caption = 'Incluir'
      TabOrder = 0
      OnClick = btnIncluirClick
    end
    object btnAlterar: TButton
      Left = 124
      Top = 6
      Width = 100
      Height = 27
      Caption = 'Alterar'
      TabOrder = 1
      OnClick = btnAlterarClick
    end
    object btnLimpar: TButton
      Left = 232
      Top = 6
      Width = 100
      Height = 27
      Caption = 'Limpar'
      TabOrder = 2
      OnClick = btnLimparClick
    end
    object btnFechar: TButton
      Left = 340
      Top = 6
      Width = 100
      Height = 27
      Caption = 'Fechar'
      TabOrder = 3
      OnClick = btnFecharClick
    end
  end
  object stbRodape: TStatusBar
    Left = 0
    Top = 701
    Width = 1180
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object pnlOpcoes: TPanel
    Left = 760
    Top = 192
    Width = 420
    Height = 509
    Align = alRight
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 2
    object lblOpcoes: TLabel
      Left = 12
      Top = 10
      Width = 300
      Height = 15
      Caption = 'Op'#231#245'es da lista (s'#243' para o tipo Lista)'
    end
    object eOpcao: TEdit
      Left = 12
      Top = 34
      Width = 200
      Height = 23
      TextHint = 'Descri'#231#227'o'
      TabOrder = 0
    end
    object eOpcaoCor: TEdit
      Left = 218
      Top = 34
      Width = 70
      Height = 23
      TextHint = '#RRGGBB'
      TabOrder = 1
    end
    object btnOpcaoIncluir: TButton
      Left = 294
      Top = 33
      Width = 55
      Height = 25
      Caption = '+'
      TabOrder = 2
      OnClick = btnOpcaoIncluirClick
    end
    object btnOpcaoExcluir: TButton
      Left = 355
      Top = 33
      Width = 55
      Height = 25
      Caption = '-'
      TabOrder = 3
      OnClick = btnOpcaoExcluirClick
    end
    object grdOpcoes: TTMSFNCDataGrid
      Left = 12
      Top = 66
      Width = 398
      Height = 370
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 4
      OnAfterDrawCell = grdOpcoesAfterDrawCell
      OnBeforeDrawCell = grdOpcoesBeforeDrawCell
    end
  end
  object grdCampos: TTMSFNCDataGrid
    Left = 0
    Top = 192
    Width = 760
    Height = 509
    Align = alClient
    TabOrder = 3
    OnCellClick = grdCamposCellClick
  end
end
