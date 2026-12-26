inherited frmTransportadora: TfrmTransportadora
  Caption = 'Cadastro de Transportadoras'
  ClientHeight = 650
  ExplicitHeight = 689
  PixelsPerInch = 96
  TextHeight = 14
  inherited PageControl1: TPageControl
    Height = 587
    ActivePage = TabSheet1
    inherited TabSheet1: TTabSheet
      object Label1: TLabel [0]
        Left = 24
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label3: TLabel [1]
        Left = 185
        Top = 8
        Width = 94
        Height = 18
        Caption = 'Data Cadastro'
        FocusControl = cxDBDateEdit1
      end
      object Label4: TLabel [2]
        Left = 24
        Top = 64
        Width = 98
        Height = 18
        Caption = 'Nome Fantasia'
        FocusControl = cxDBTextEdit1
      end
      object Label5: TLabel [3]
        Left = 312
        Top = 64
        Width = 80
        Height = 18
        Caption = 'Raz'#227'o Social'
        FocusControl = cxDBTextEdit2
      end
      object Label20: TLabel [4]
        Left = 24
        Top = 128
        Width = 60
        Height = 18
        Caption = 'Endere'#231'o'
        FocusControl = cxDBTextEdit8
      end
      object Label7: TLabel [5]
        Left = 499
        Top = 128
        Width = 90
        Height = 18
        Caption = 'Complemento'
        FocusControl = cxDBTextEdit5
      end
      object Label8: TLabel [6]
        Left = 24
        Top = 192
        Width = 25
        Height = 18
        Caption = 'Cep'
      end
      object Label9: TLabel [7]
        Left = 168
        Top = 192
        Width = 43
        Height = 18
        Caption = 'Cidade'
      end
      object Label11: TLabel [8]
        Left = 499
        Top = 192
        Width = 37
        Height = 18
        Caption = 'Bairro'
      end
      object Label10: TLabel [9]
        Left = 24
        Top = 257
        Width = 44
        Height = 18
        Caption = 'Estado'
      end
      object Label12: TLabel [10]
        Left = 328
        Top = 257
        Width = 33
        Height = 18
        Caption = 'CNPJ'
      end
      object Label13: TLabel [11]
        Left = 499
        Top = 257
        Width = 117
        Height = 18
        Caption = 'Inscri'#231#227'o Estadual'
      end
      object Label16: TLabel [12]
        Left = 24
        Top = 324
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
      end
      object Label17: TLabel [13]
        Left = 184
        Top = 324
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
      end
      object Label18: TLabel [14]
        Left = 343
        Top = 324
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label19: TLabel [15]
        Left = 500
        Top = 324
        Width = 24
        Height = 18
        Caption = 'Fax'
      end
      object Label6: TLabel [16]
        Left = 24
        Top = 392
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit3
      end
      object Label21: TLabel [17]
        Left = 24
        Top = 456
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Label22: TLabel [18]
        Left = 328
        Top = 483
        Width = 33
        Height = 18
        Caption = 'OBS:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 600
        Top = 32
        ExplicitLeft = 600
        ExplicitTop = 32
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 449
        Top = 32
        ExplicitLeft = 449
        ExplicitTop = 32
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 24
        Top = 32
        DataBinding.DataField = 'idtransportadora'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 185
        Top = 32
        DataBinding.DataField = 'datacadastro'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 3
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 24
        Top = 88
        DataBinding.DataField = 'fantasia'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 4
        Width = 282
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 312
        Top = 88
        DataBinding.DataField = 'razaosocial'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 5
        Width = 534
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 24
        Top = 152
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 6
        Width = 469
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 499
        Top = 152
        DataBinding.DataField = 'complemento'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Width = 347
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 24
        Top = 216
        DataBinding.DataField = 'cep'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99999-999'
        TabOrder = 8
        Width = 121
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 168
        Top = 216
        DataBinding.DataField = 'idcidades'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idcidades'
        Properties.ListColumns = <
          item
            FieldName = 'nomecidade'
          end>
        Properties.ListSource = DSCidades
        TabOrder = 9
        Width = 325
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 499
        Top = 216
        DataBinding.DataField = 'bairro'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 10
        Width = 347
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 24
        Top = 281
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idestados'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstado
        TabOrder = 11
        Width = 282
      end
      object cxDBMaskEdit2: TcxDBMaskEdit
        Left = 328
        Top = 281
        DataBinding.DataField = 'cnpj'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99.999.999/9999-99'
        TabOrder = 12
        Width = 165
      end
      object cxDBMaskEdit3: TcxDBMaskEdit
        Left = 499
        Top = 281
        DataBinding.DataField = 'ie'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '999.999.999.999'
        TabOrder = 13
        Width = 165
      end
      object cxDBMaskEdit5: TcxDBMaskEdit
        Left = 24
        Top = 348
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 14
        Width = 121
      end
      object cxDBMaskEdit6: TcxDBMaskEdit
        Left = 184
        Top = 348
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 15
        Width = 121
      end
      object cxDBMaskEdit7: TcxDBMaskEdit
        Left = 343
        Top = 348
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 16
        Width = 121
      end
      object cxDBMaskEdit8: TcxDBMaskEdit
        Left = 500
        Top = 348
        DataBinding.DataField = 'fax'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 17
        Width = 121
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 24
        Top = 416
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecLowerCase
        TabOrder = 18
        Width = 824
      end
      object cxDBLookupComboBox4: TcxDBLookupComboBox
        Left = 24
        Top = 480
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 19
        Width = 282
      end
      object cxDBMemo1: TcxDBMemo
        Left = 367
        Top = 460
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 20
        Height = 76
        Width = 481
      end
    end
    inherited TabSheet2: TTabSheet
      inherited cxGrid1: TcxGrid
        Height = 545
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idtransportadora: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idtransportadora'
          end
          object cxGrid1DBTableView1razaosocial: TcxGridDBColumn
            Caption = 'Razao Social'
            DataBinding.FieldName = 'razaosocial'
          end
          object cxGrid1DBTableView1fantasia: TcxGridDBColumn
            Caption = 'Fantasia'
            DataBinding.FieldName = 'fantasia'
          end
          object cxGrid1DBTableView1datacadastro: TcxGridDBColumn
            Caption = 'Data Cadastro'
            DataBinding.FieldName = 'datacadastro'
            Width = 122
          end
          object cxGrid1DBTableView1endereco: TcxGridDBColumn
            Caption = 'Endere'#231'o'
            DataBinding.FieldName = 'endereco'
          end
          object cxGrid1DBTableView1complemento: TcxGridDBColumn
            Caption = 'Complemento'
            DataBinding.FieldName = 'complemento'
          end
          object cxGrid1DBTableView1cep: TcxGridDBColumn
            Caption = 'Cep'
            DataBinding.FieldName = 'cep'
          end
          object cxGrid1DBTableView1idcidades: TcxGridDBColumn
            Caption = 'Nome Cidade'
            DataBinding.FieldName = 'idcidades'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idcidades'
            Properties.ListColumns = <
              item
                FieldName = 'nomecidade'
              end>
            Properties.ListSource = DSCidades
            Width = 260
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            Caption = 'Bairro'
            DataBinding.FieldName = 'bairro'
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'Estado'
            DataBinding.FieldName = 'idestados'
            Width = 50
          end
          object cxGrid1DBTableView1cnpj: TcxGridDBColumn
            Caption = 'CNPJ'
            DataBinding.FieldName = 'cnpj'
          end
          object cxGrid1DBTableView1ie: TcxGridDBColumn
            Caption = 'IE'
            DataBinding.FieldName = 'ie'
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            Caption = 'Email'
            DataBinding.FieldName = 'email'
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
          object cxGrid1DBTableView1fax: TcxGridDBColumn
            Caption = 'Fax'
            DataBinding.FieldName = 'fax'
          end
          object cxGrid1DBTableView1obs: TcxGridDBColumn
            DataBinding.FieldName = 'obs'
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
    UpdateOptions.AutoIncFields = 'idtransportadora'
    SQL.Strings = (
      'select * from transportadora')
    object TPadraoidtransportadora: TFDAutoIncField
      FieldName = 'idtransportadora'
      Origin = 'idtransportadora'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object TPadraorazaosocial: TStringField
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      Required = True
      Size = 50
    end
    object TPadraofantasia: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'fantasia'
      Origin = 'fantasia'
      Size = 30
    end
    object TPadraodatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object TPadraoendereco: TStringField
      FieldName = 'endereco'
      Origin = 'endereco'
      Required = True
      Size = 50
    end
    object TPadraocomplemento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'complemento'
      Origin = 'complemento'
      Size = 30
    end
    object TPadraocep: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cep'
      Origin = 'cep'
      Size = 9
    end
    object TPadraoidcidades: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idcidades'
      Origin = 'idcidades'
    end
    object TPadraonomecidade: TStringField
      FieldKind = fkLookup
      FieldName = 'nomecidade'
      LookupDataSet = Cidades
      LookupKeyFields = 'idcidades'
      LookupResultField = 'nomecidade'
      KeyFields = 'idcidades'
      Size = 40
      Lookup = True
    end
    object TPadraobairro: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'bairro'
      Origin = 'bairro'
      Size = 35
    end
    object TPadraoidestados: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idestados'
      Origin = 'idestados'
      Size = 2
    end
    object TPadraocnpj: TStringField
      FieldName = 'cnpj'
      Origin = 'cnpj'
      Required = True
      Size = 18
    end
    object TPadraoie: TStringField
      FieldName = 'ie'
      Origin = 'ie'
      Required = True
      Size = 15
    end
    object TPadraoemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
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
    object TPadraofax: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'fax'
      Origin = 'fax'
      Size = 14
    end
    object TPadraoobs: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'obs'
      Origin = 'obs'
      BlobType = ftMemo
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
      inherited MasterData1: TfrxMasterData
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        object TPadraoidtransportadora: TfrxMemoView
          Left = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataField = 'idtransportadora'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idtransportadora"]')
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 52.913420000000000000
          Width = 385.512060000000000000
          Height = 18.897650000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
        end
        object TPadraocnpj: TfrxMemoView
          Left = 445.984540000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'cnpj'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."cnpj"]')
        end
        object TPadraoie: TfrxMemoView
          Left = 593.386210000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataField = 'ie'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."ie"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        inherited Memo4: TfrxMemoView
          Left = 2.559060000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 52.913420000000000000
          Top = 1.000000000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Nome')
        end
        inherited Line1: TfrxLineView
          Top = 22.677180000000000000
        end
        object Memo1: TfrxMemoView
          Left = 445.984540000000000000
          Top = 0.779529999999994100
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'CNPJ')
        end
        object Memo2: TfrxMemoView
          Left = 593.386210000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Inscri'#231#227'o Estadual')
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
  object DSCidades: TDataSource
    AutoEdit = False
    DataSet = Cidades
    Left = 842
    Top = 99
  end
  object Cidades: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from cidades')
    Left = 911
    Top = 101
    object Cidadesidcidades: TFDAutoIncField
      FieldName = 'idcidades'
      Origin = 'idcidades'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Cidadesnomecidade: TStringField
      FieldName = 'nomecidade'
      Origin = 'nomecidade'
      Required = True
      Size = 40
    end
    object Cidadesidestados: TStringField
      FieldName = 'idestados'
      Origin = 'idestados'
      Required = True
      Size = 2
    end
    object Cidadesibge: TIntegerField
      FieldName = 'ibge'
      Origin = 'ibge'
      Required = True
    end
    object Cidadesibge7: TIntegerField
      FieldName = 'ibge7'
      Origin = 'ibge7'
      Required = True
    end
  end
  object Estado: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estados')
    Left = 911
    Top = 157
    object Estadoidestados: TStringField
      FieldName = 'idestados'
      Origin = 'idestados'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object Estadodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 25
    end
    object Estadoregiao: TStringField
      FieldName = 'regiao'
      Origin = 'regiao'
      Required = True
      Size = 35
    end
    object Estadoibge: TIntegerField
      FieldName = 'ibge'
      Origin = 'ibge'
      Required = True
    end
  end
  object DSEstado: TDataSource
    AutoEdit = False
    DataSet = Estado
    Left = 842
    Top = 155
  end
  object DSUsuarios: TDataSource
    AutoEdit = False
    DataSet = Usuarios
    Left = 714
    Top = 187
  end
  object Usuarios: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from usuarios')
    Left = 783
    Top = 189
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
end
