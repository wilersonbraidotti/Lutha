inherited frmMateriais: TfrmMateriais
  Caption = 'Cadastro de Materiais'
  ClientHeight = 496
  ClientWidth = 987
  ExplicitWidth = 1003
  ExplicitHeight = 535
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 987
    ExplicitWidth = 987
  end
  inherited PageControl1: TPageControl
    Width = 987
    Height = 433
    ActivePage = TabSheet1
    ExplicitWidth = 987
    ExplicitHeight = 433
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 979
      ExplicitHeight = 397
      object Label1: TLabel [0]
        Left = 87
        Top = 16
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 240
        Top = 16
        Width = 62
        Height = 18
        Caption = 'Descri'#231#227'o'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 87
        Top = 88
        Width = 52
        Height = 18
        Caption = 'Unidade'
      end
      object Label4: TLabel [3]
        Left = 240
        Top = 88
        Width = 56
        Height = 18
        Caption = 'Valor KG'
        FocusControl = cxDBCurrencyEdit1
      end
      object Label5: TLabel [4]
        Left = 390
        Top = 88
        Width = 57
        Height = 18
        Caption = 'Valor MP'
        FocusControl = cxDBCurrencyEdit2
      end
      object Label6: TLabel [5]
        Left = 87
        Top = 168
        Width = 132
        Height = 18
        Caption = 'Data Ultima Compra'
        FocusControl = cxDBDateEdit1
      end
      object Label7: TLabel [6]
        Left = 240
        Top = 168
        Width = 133
        Height = 18
        Caption = 'Valor Ultima Compra'
        FocusControl = cxDBCurrencyEdit3
      end
      object Label8: TLabel [7]
        Left = 87
        Top = 240
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 769
        Top = 384
        ExplicitLeft = 769
        ExplicitTop = 384
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 600
        Top = 392
        ExplicitLeft = 600
        ExplicitTop = 392
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 88
        Top = 40
        DataBinding.DataField = 'idmateriais'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 240
        Top = 40
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 417
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 240
        Top = 112
        DataBinding.DataField = 'valorkg'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 121
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 390
        Top = 112
        DataBinding.DataField = 'valormp'
        DataBinding.DataSource = DSPadrao
        TabOrder = 5
        Width = 121
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 87
        Top = 192
        DataBinding.DataField = 'udatacompra'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 6
        Width = 121
      end
      object cxDBCurrencyEdit3: TcxDBCurrencyEdit
        Left = 240
        Top = 192
        DataBinding.DataField = 'vlrultcompra'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 7
        Width = 121
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 87
        Top = 264
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 8
        Width = 185
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 88
        Top = 112
        DataBinding.DataField = 'idunidades'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idunidades'
        Properties.ListColumns = <
          item
            FieldName = 'idunidades'
          end>
        Properties.ListSource = DSUnidades
        TabOrder = 9
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 979
      ExplicitHeight = 397
      inherited cxGrid1: TcxGrid
        Width = 973
        Height = 391
        ExplicitWidth = 973
        ExplicitHeight = 391
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idmateriais: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idmateriais'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
          end
          object cxGrid1DBTableView1idunidades: TcxGridDBColumn
            Caption = 'Unidade'
            DataBinding.FieldName = 'idunidades'
          end
          object cxGrid1DBTableView1valorkg: TcxGridDBColumn
            Caption = 'Valor KG'
            DataBinding.FieldName = 'valorkg'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = 'R$ ,0.00;-R$ ,0.00'
            HeaderAlignmentHorz = taRightJustify
          end
          object cxGrid1DBTableView1valormp: TcxGridDBColumn
            Caption = 'Valor MP'
            DataBinding.FieldName = 'valormp'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = 'R$ ,0.00;-R$ ,0.00'
            HeaderAlignmentHorz = taRightJustify
          end
          object cxGrid1DBTableView1udatacompra: TcxGridDBColumn
            Caption = 'Ultima Compra'
            DataBinding.FieldName = 'udatacompra'
            Width = 125
          end
          object cxGrid1DBTableView1vlrultcompra: TcxGridDBColumn
            Caption = 'Valor U.Compra'
            DataBinding.FieldName = 'vlrultcompra'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = 'R$ ,0.00;-R$ ,0.00'
            HeaderAlignmentHorz = taRightJustify
          end
          object cxGrid1DBTableView1apelido: TcxGridDBColumn
            Caption = 'Usu'#225'rio'
            DataBinding.FieldName = 'apelido'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idmateriais'
    SQL.Strings = (
      'select * from materiais')
    object TPadraoidmateriais: TFDAutoIncField
      FieldName = 'idmateriais'
      Origin = 'idmateriais'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
    object TPadraoidunidades: TStringField
      FieldName = 'idunidades'
      Origin = 'idunidades'
      Required = True
      Size = 10
    end
    object TPadraovalorkg: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valorkg'
      Origin = 'valorkg'
      Precision = 18
      Size = 2
    end
    object TPadraovalormp: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valormp'
      Origin = 'valormp'
      Precision = 18
      Size = 2
    end
    object TPadraoudatacompra: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'udatacompra'
      Origin = 'udatacompra'
    end
    object TPadraovlrultcompra: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlrultcompra'
      Origin = 'vlrultcompra'
      Precision = 18
      Size = 2
    end
    object TPadraoidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
    object TPadraoapelido: TStringField
      FieldKind = fkLookup
      FieldName = 'apelido'
      LookupDataSet = Usuarios
      LookupKeyFields = 'idusuarios'
      LookupResultField = 'apelido'
      KeyFields = 'idusuarios'
      Size = 25
      Lookup = True
    end
  end
  inherited Relatorio: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 256
      inherited MasterData1: TfrxMasterData
        Width = 1046.929810000000000000
        object TPadraoidmateriais: TfrxMemoView
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idmateriais'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idmateriais"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 52.913420000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
        object TPadraoidunidades: TfrxMemoView
          Left = 461.102660000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idunidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idunidades"]')
        end
        object TPadraovalorkg: TfrxMemoView
          Left = 548.031849999999900000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valorkg"]')
          ParentFont = False
        end
        object TPadraovalormp: TfrxMemoView
          Left = 653.858690000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valormp"]')
          ParentFont = False
        end
        object TPadraoudatacompra: TfrxMemoView
          Left = 752.126470000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'udatacompra'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."udatacompra"]')
          ParentFont = False
        end
        object TPadraovlrultcompra: TfrxMemoView
          Left = 839.055660000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'vlrultcompra'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."vlrultcompra"]')
          ParentFont = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 941.102970000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'apelido'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."apelido"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Width = 1046.929810000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 55.692950000000010000
          Top = 1.000000000000000000
          Memo.UTF8W = (
            'Nome')
        end
        inherited Line1: TfrxLineView
          Width = 1046.929133860000000000
        end
        object Memo1: TfrxMemoView
          Left = 461.102660000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Unidades')
        end
        object Memo2: TfrxMemoView
          Left = 548.031849999999900000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor KG')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 653.858690000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor MP')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 752.126470000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Ult.Compra')
        end
        object Memo15: TfrxMemoView
          Left = 839.055660000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'V.U.Compra')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 941.102970000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Apelido')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Width = 1046.929810000000000000
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
        inherited Line3: TfrxLineView
          Width = 1046.929133858268000000
        end
        inherited Line4: TfrxLineView
          Width = 1046.929133858268000000
        end
      end
      inherited PageHeader1: TfrxPageHeader
        Width = 1046.929810000000000000
        inherited Memo8: TfrxMemoView
          Memo.UTF8W = (
            '[Date]')
        end
        inherited Memo9: TfrxMemoView
          Memo.UTF8W = (
            '[Time]')
        end
        inherited Memo10: TfrxMemoView
          Left = 996.016390000000000000
          Top = 45.354360000000000000
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo11: TfrxMemoView
          Width = 835.276130000000000000
          Memo.UTF8W = (
            'Lutha Ferramentas Especiais')
        end
        inherited Memo12: TfrxMemoView
          Width = 835.276130000000000000
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo13: TfrxMemoView
          Left = 935.543910000000000000
          Top = 45.354360000000000000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Picture2: TfrxPictureView
          Left = 958.221090000000000000
          Top = 3.779530000000001000
        end
        inherited Line5: TfrxLineView
          Width = 1046.929810000000000000
        end
      end
    end
  end
  object Unidades: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from unidades')
    Left = 319
    Top = 301
    object Unidadesidunidades: TStringField
      FieldName = 'idunidades'
      Origin = 'idunidades'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object Unidadesdescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
    end
  end
  object DSUnidades: TDataSource
    AutoEdit = False
    DataSet = Unidades
    Left = 386
    Top = 299
  end
  object Usuarios: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from usuarios')
    Left = 319
    Top = 365
    object Usuariosidusuarios: TFDAutoIncField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Usuariosnome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 45
    end
    object Usuariosapelido: TStringField
      FieldName = 'apelido'
      Origin = 'apelido'
      Required = True
      Size = 25
    end
    object Usuariossenha: TStringField
      FieldName = 'senha'
      Origin = 'senha'
      Required = True
    end
    object Usuariostema: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tema'
      Origin = 'tema'
      Size = 30
    end
  end
  object DSUsuarios: TDataSource
    AutoEdit = False
    DataSet = Usuarios
    Left = 386
    Top = 363
  end
end
