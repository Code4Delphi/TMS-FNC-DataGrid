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
    TabOrder = 0
    BevelOuter = bvNone
    ShowCaption = False
    object sbMenu: TSpeedButton
      Left = 0
      Top = 0
      Width = 44
      Height = 40
      Align = alTop
      Hint = 'Menu'
      Flat = True
      ParentShowHint = False
      ShowHint = True
    end
    object sbConsulta: TSpeedButton
      Left = 0
      Top = 40
      Width = 44
      Height = 40
      Align = alTop
      Hint = 'Pesquisar (Consulta Geral)'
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
      Align = alTop
      Hint = 'Fechar a aba'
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
      Align = alTop
      Hint = 'Tema claro / escuro'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbTemaClick
    end
    object sbRecriarBanco: TSpeedButton
      Left = 0
      Top = 160
      Width = 44
      Height = 40
      Align = alTop
      Hint = 'Recriar o banco de exemplo'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbRecriarBancoClick
    end
    object sbCamposAd: TSpeedButton
      Left = 0
      Top = 200
      Width = 44
      Height = 40
      Align = alTop
      Hint = 'Campos adicionais'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbCamposAdClick
    end
    object sbAjuda: TSpeedButton
      Left = 0
      Top = 600
      Width = 44
      Height = 40
      Align = alBottom
      Hint = 'Ajuda'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbAjudaClick
    end
    object sbSair: TSpeedButton
      Left = 0
      Top = 640
      Width = 44
      Height = 40
      Align = alBottom
      Hint = 'Sair'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = sbSairClick
    end
  end
end
