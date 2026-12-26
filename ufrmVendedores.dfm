inherited frmVendedores: TfrmVendedores
  Caption = 'Cadastro de Vendedores'
  ExplicitWidth = 1382
  ExplicitHeight = 594
  PixelsPerInch = 96
  TextHeight = 14
  inherited PageControl1: TPageControl
    ActivePage = TabSheet1
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      object Label1: TLabel [0]
        Left = 40
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 184
        Top = 8
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 40
        Top = 80
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
      end
      object Label4: TLabel [3]
        Left = 184
        Top = 80
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
      end
      object Label5: TLabel [4]
        Left = 337
        Top = 80
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label6: TLabel [5]
        Left = 42
        Top = 152
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit6
      end
      object Label7: TLabel [6]
        Left = 40
        Top = 224
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 486
        Top = 368
        ExplicitLeft = 486
        ExplicitTop = 368
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 562
        Top = 368
        ExplicitLeft = 562
        ExplicitTop = 368
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 40
        Top = 32
        DataBinding.DataField = 'idvendedores'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 184
        Top = 32
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 361
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 40
        Top = 176
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        TabOrder = 7
        Width = 505
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 40
        Top = 104
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 4
        Width = 121
      end
      object cxDBMaskEdit2: TcxDBMaskEdit
        Left = 184
        Top = 104
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 5
        Width = 121
      end
      object cxDBMaskEdit3: TcxDBMaskEdit
        Left = 337
        Top = 104
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 6
        Width = 121
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 40
        Top = 248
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
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      inherited cxGrid1: TcxGrid
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idvendedores: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idvendedores'
          end
          object cxGrid1DBTableView1nome: TcxGridDBColumn
            Caption = 'Nome '
            DataBinding.FieldName = 'nome'
          end
          object cxGrid1DBTableView1telefone1: TcxGridDBColumn
            Caption = 'Telefone 1'
            DataBinding.FieldName = 'telefone1'
          end
          object cxGrid1DBTableView1telefone2: TcxGridDBColumn
            Caption = 'Telefone 2'
            DataBinding.FieldName = 'telefone2'
          end
          object cxGrid1DBTableView1celular: TcxGridDBColumn
            Caption = 'Celular'
            DataBinding.FieldName = 'celular'
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            Caption = 'Email'
            DataBinding.FieldName = 'email'
          end
          object cxGrid1DBTableView1idusuarios: TcxGridDBColumn
            Caption = 'Usu'#225'rio'
            DataBinding.FieldName = 'idusuarios'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idvendedores'
    SQL.Strings = (
      'select * from vendedores')
    object TPadraoidvendedores: TFDAutoIncField
      FieldName = 'idvendedores'
      Origin = 'idvendedores'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object TPadraonome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 50
    end
    object TPadraotelefone1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone1'
      Origin = 'telefone1'
      Size = 14
    end
    object TPadraotelefone2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone2'
      Origin = 'telefone2'
      Size = 14
    end
    object TPadraocelular: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'celular'
      Origin = 'celular'
      Size = 14
    end
    object TPadraoemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
    object TPadraoidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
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
      inherited MasterData1: TfrxMasterData
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        object TPadraoidvendedores: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idvendedores'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idvendedores"]')
        end
        object TPadraonome: TfrxMemoView
          Left = 98.267780000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'nome'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nome"]')
        end
        object TPadraocelular: TfrxMemoView
          Left = 514.016080000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'celular'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."celular"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 98.267780000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Nome')
        end
        inherited Line1: TfrxLineView
          Top = 22.677180000000000000
        end
        object Memo1: TfrxMemoView
          Left = 514.016080000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Celular')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 291.023810000000000000
        Width = 718.110700000000000000
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
        inherited Line3: TfrxLineView
          Top = 0.236240000000009300
        end
        inherited Line4: TfrxLineView
          Top = 26.015769999999970000
        end
      end
      inherited PageHeader1: TfrxPageHeader
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        inherited Memo8: TfrxMemoView
          Top = 11.338590000000000000
          Memo.UTF8W = (
            '[Date]')
        end
        inherited Memo9: TfrxMemoView
          Top = 34.015770000000010000
          Memo.UTF8W = (
            '[Time]')
        end
        inherited Memo10: TfrxMemoView
          Top = 49.133889999999990000
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo11: TfrxMemoView
          Memo.UTF8W = (
            'Lutha Ferramentas Especiais')
        end
        inherited Memo12: TfrxMemoView
          Top = 34.015770000000010000
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo13: TfrxMemoView
          Top = 49.133889999999990000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Line5: TfrxLineView
          Top = 71.811070000000000000
        end
      end
    end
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
