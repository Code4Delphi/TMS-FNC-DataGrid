object dmDados: TdmDados
  OnCreate = DataModuleCreate
  Height = 200
  Width = 420
  object Conexao: TFDConnection
    Params.Strings = (
      'DriverID=SQLite')
    LoginPrompt = False
    Left = 48
    Top = 32
  end
  object DriverSQLite: TFDPhysSQLiteDriverLink
    Left = 160
    Top = 32
  end
  object WaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 288
    Top = 32
  end
end
