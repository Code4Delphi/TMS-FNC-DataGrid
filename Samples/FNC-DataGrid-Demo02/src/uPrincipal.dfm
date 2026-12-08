object fPrincipal: TfPrincipal
  Left = 0
  Top = 0
  Caption = 'SGI'
  ClientHeight = 760
  ClientWidth = 1360
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 15
  object pnLateral: TPanel
    Left = 0
    Top = 0
    Width = 44
    Height = 760
    Align = alLeft
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 0
    object sbMenu: TSpeedButton
      Left = 0
      Top = 0
      Width = 44
      Height = 40
      Hint = 'Menu'
      Align = alTop
      Flat = True
      ParentShowHint = False
      ShowHint = True
    end
    object sbConsulta: TSpeedButton
      Left = 0
      Top = 40
      Width = 44
      Height = 40
      Hint = 'Pesquisar (Consulta Geral)'
      Align = alTop
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbConsultaClick
    end
    object sbFecharAba: TSpeedButton
      Left = 0
      Top = 80
      Width = 44
      Height = 40
      Hint = 'Fechar a aba'
      Align = alTop
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbFecharAbaClick
    end
    object sbTema: TSpeedButton
      Left = 0
      Top = 120
      Width = 44
      Height = 40
      Hint = 'Tema claro / escuro'
      Align = alTop
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbTemaClick
      ExplicitTop = 126
    end
    object sbRecriarBanco: TSpeedButton
      Left = 0
      Top = 160
      Width = 44
      Height = 40
      Hint = 'Recriar o banco de exemplo'
      Align = alTop
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbRecriarBancoClick
    end
    object sbAjuda: TSpeedButton
      Left = 0
      Top = 680
      Width = 44
      Height = 40
      Hint = 'Ajuda'
      Align = alBottom
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbAjudaClick
      ExplicitTop = 600
    end
    object sbSair: TSpeedButton
      Left = 0
      Top = 720
      Width = 44
      Height = 40
      Hint = 'Sair'
      Align = alBottom
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbSairClick
      ExplicitTop = 640
    end
  end
end
