inherited frmEmpresas: TfrmEmpresas
  Caption = 'Cadastro de Empresas'
  ClientHeight = 661
  ClientWidth = 1184
  OnActivate = FormActivate
  ExplicitWidth = 1200
  ExplicitHeight = 700
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 1184
    ExplicitWidth = 1184
    inherited cxButton1: TcxButton
      Colors.Default = clHighlight
    end
    inherited cxButton13: TcxButton
      Enabled = False
    end
  end
  inherited PageControl1: TPageControl
    Width = 1184
    Height = 598
    ActivePage = TabSheet1
    ExplicitWidth = 1184
    ExplicitHeight = 598
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1176
      ExplicitHeight = 562
      object Label1: TLabel [0]
        Left = 24
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 24
        Top = 67
        Width = 54
        Height = 18
        Caption = 'Fantasia'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 307
        Top = 8
        Width = 80
        Height = 18
        Caption = 'Raz'#227'o Social'
        FocusControl = cxDBTextEdit2
      end
      object Label4: TLabel [3]
        Left = 175
        Top = 8
        Width = 94
        Height = 18
        Caption = 'Data Cadastro'
        FocusControl = cxDBDateEdit1
      end
      object Label5: TLabel [4]
        Left = 24
        Top = 130
        Width = 60
        Height = 18
        Caption = 'Endere'#231'o'
        FocusControl = cxDBTextEdit3
      end
      object Label6: TLabel [5]
        Left = 462
        Top = 130
        Width = 90
        Height = 18
        Caption = 'Complemento'
        FocusControl = cxDBTextEdit5
      end
      object Label7: TLabel [6]
        Left = 607
        Top = 130
        Width = 25
        Height = 18
        Caption = 'Cep'
        FocusControl = cxDBTextEdit6
      end
      object Label8: TLabel [7]
        Left = 24
        Top = 192
        Width = 43
        Height = 18
        Caption = 'Cidade'
      end
      object Label9: TLabel [8]
        Left = 280
        Top = 192
        Width = 37
        Height = 18
        Caption = 'Bairro'
        FocusControl = cxDBTextEdit7
      end
      object Label10: TLabel [9]
        Left = 524
        Top = 192
        Width = 44
        Height = 18
        Caption = 'Estado'
      end
      object Label11: TLabel [10]
        Left = 352
        Top = 67
        Width = 33
        Height = 18
        Caption = 'CNPJ'
        FocusControl = cxDBTextEdit9
      end
      object Label12: TLabel [11]
        Left = 579
        Top = 67
        Width = 117
        Height = 18
        Caption = 'Inscri'#231#227'o Estadual'
        FocusControl = cxDBTextEdit10
      end
      object Label13: TLabel [12]
        Left = 24
        Top = 250
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit11
      end
      object Label15: TLabel [13]
        Left = 24
        Top = 310
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
        FocusControl = cxDBTextEdit13
      end
      object Label16: TLabel [14]
        Left = 216
        Top = 310
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
        FocusControl = cxDBTextEdit14
      end
      object Label17: TLabel [15]
        Left = 404
        Top = 310
        Width = 42
        Height = 18
        Caption = 'Celular'
        FocusControl = cxDBTextEdit15
      end
      object Label18: TLabel [16]
        Left = 604
        Top = 310
        Width = 26
        Height = 18
        Caption = 'FAX'
        FocusControl = cxDBTextEdit16
      end
      object Label19: TLabel [17]
        Left = 745
        Top = 250
        Width = 28
        Height = 18
        Caption = 'OBS'
        FocusControl = cxDBMemo1
      end
      object Label20: TLabel [18]
        Left = 24
        Top = 431
        Width = 85
        Height = 18
        Caption = 'Pasta Icones'
      end
      object Label14: TLabel [19]
        Left = 24
        Top = 487
        Width = 105
        Height = 18
        Caption = 'Pasta Desenhos'
      end
      object Label22: TLabel [20]
        Left = 491
        Top = 431
        Width = 81
        Height = 18
        Caption = 'Pasta CQTT'
      end
      object Label23: TLabel [21]
        Left = 745
        Top = 67
        Width = 31
        Height = 18
        Caption = 'Logo'
      end
      object Label24: TLabel [22]
        Left = 24
        Top = 375
        Width = 114
        Height = 18
        Caption = 'Logo da Empresa'
        FocusControl = cxDBButtonEdit1
      end
      object Label21: TLabel [23]
        Left = 492
        Top = 487
        Width = 81
        Height = 18
        Caption = 'Pasta CQMP'
      end
      object Label25: TLabel [24]
        Left = 491
        Top = 375
        Width = 121
        Height = 18
        Caption = 'Pasta Or'#231'amentos'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 423
        Top = 245
        ExplicitLeft = 423
        ExplicitTop = 245
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 423
        Top = 245
        ExplicitLeft = 423
        ExplicitTop = 245
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 24
        Top = 30
        DataBinding.DataField = 'idempresa'
        DataBinding.DataSource = DSPadrao
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 24
        Top = 89
        DataBinding.DataField = 'fantasia'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 313
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 307
        Top = 30
        DataBinding.DataField = 'razaosocial'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 4
        Width = 581
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 175
        Top = 30
        DataBinding.DataField = 'datacadastro'
        DataBinding.DataSource = DSPadrao
        TabOrder = 5
        Width = 121
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 24
        Top = 152
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 6
        Width = 432
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 462
        Top = 152
        DataBinding.DataField = 'complemento'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Width = 134
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 607
        Top = 152
        DataBinding.DataField = 'cep'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 8
        Width = 121
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 280
        Top = 213
        DataBinding.DataField = 'bairro'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 9
        Width = 233
      end
      object cxDBTextEdit9: TcxDBTextEdit
        Left = 352
        Top = 89
        DataBinding.DataField = 'cnpj'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 10
        Width = 193
      end
      object cxDBTextEdit10: TcxDBTextEdit
        Left = 579
        Top = 89
        DataBinding.DataField = 'ie'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 11
        Width = 149
      end
      object cxDBTextEdit11: TcxDBTextEdit
        Left = 24
        Top = 272
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        TabOrder = 12
        Width = 704
      end
      object cxDBTextEdit13: TcxDBTextEdit
        Left = 24
        Top = 332
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 13
        Width = 121
      end
      object cxDBTextEdit14: TcxDBTextEdit
        Left = 216
        Top = 332
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 14
        Width = 121
      end
      object cxDBTextEdit15: TcxDBTextEdit
        Left = 404
        Top = 332
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 15
        Width = 121
      end
      object cxDBTextEdit16: TcxDBTextEdit
        Left = 600
        Top = 332
        DataBinding.DataField = 'fax'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 16
        Width = 125
      end
      object cxDBMemo1: TcxDBMemo
        Left = 743
        Top = 274
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 17
        Height = 93
        Width = 274
      end
      object cxImage1: TcxImage
        Left = 743
        Top = 89
        Properties.Caption = 'Clique Duas Vezes'
        TabOrder = 18
        OnDblClick = cxImage1DblClick
        Height = 119
        Width = 145
      end
      object Button1: TButton
        Left = 757
        Top = 214
        Width = 116
        Height = 25
        Caption = 'Apagar Imagem'
        TabOrder = 19
        OnClick = Button1Click
      end
      object cxDBButtonEdit1: TcxDBButtonEdit
        Left = 24
        Top = 397
        DataBinding.DataField = 'logotipo'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit1PropertiesButtonClick
        TabOrder = 20
        Width = 451
      end
      object cxDBButtonEdit2: TcxDBButtonEdit
        Left = 24
        Top = 453
        DataBinding.DataField = 'pastaicones'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit2PropertiesButtonClick
        TabOrder = 22
        Width = 451
      end
      object cxDBButtonEdit3: TcxDBButtonEdit
        Left = 24
        Top = 509
        DataBinding.DataField = 'pastadesenho'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit3PropertiesButtonClick
        TabOrder = 24
        Width = 451
      end
      object cxDBButtonEdit4: TcxDBButtonEdit
        Left = 491
        Top = 453
        DataBinding.DataField = 'pastacqtt'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit4PropertiesButtonClick
        TabOrder = 23
        Width = 451
      end
      object cxDBButtonEdit5: TcxDBButtonEdit
        Left = 492
        Top = 509
        DataBinding.DataField = 'pastacqmp'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit5PropertiesButtonClick
        TabOrder = 25
        Width = 451
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 24
        Top = 213
        DataBinding.DataField = 'idcidades'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.KeyFieldNames = 'idcidades'
        Properties.ListColumns = <
          item
            FieldName = 'nomecidade'
          end>
        Properties.ListSource = DSCidades
        TabOrder = 26
        Width = 250
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 523
        Top = 213
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.KeyFieldNames = 'idestados'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstado
        TabOrder = 27
        Width = 205
      end
      object cxDBButtonEdit6: TcxDBButtonEdit
        Left = 491
        Top = 397
        DataBinding.DataField = 'pastaorcamento'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit6PropertiesButtonClick
        TabOrder = 21
        Width = 451
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 577
        Top = 3
        Caption = 'Utilizar Qualidade'
        DataBinding.DataField = 'usaqualidade'
        DataBinding.DataSource = DSPadrao
        Properties.ImmediatePost = True
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        TabOrder = 28
        Width = 143
      end
      object cxDBCheckBox2: TcxDBCheckBox
        Left = 726
        Top = 3
        Caption = 'Utilizar Movimento'
        DataBinding.DataField = 'usamov'
        DataBinding.DataSource = DSPadrao
        Properties.ImmediatePost = True
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        TabOrder = 29
        Width = 162
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitWidth = 1176
      ExplicitHeight = 562
      inherited cxGrid1: TcxGrid
        Width = 1170
        Height = 556
        ExplicitWidth = 1170
        ExplicitHeight = 556
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idempresa: TcxGridDBColumn
            DataBinding.FieldName = 'idempresa'
          end
          object cxGrid1DBTableView1fantasia: TcxGridDBColumn
            DataBinding.FieldName = 'fantasia'
          end
          object cxGrid1DBTableView1razaosocial: TcxGridDBColumn
            DataBinding.FieldName = 'razaosocial'
          end
          object cxGrid1DBTableView1datacadastro: TcxGridDBColumn
            DataBinding.FieldName = 'datacadastro'
          end
          object cxGrid1DBTableView1endereco: TcxGridDBColumn
            DataBinding.FieldName = 'endereco'
          end
          object cxGrid1DBTableView1complemento: TcxGridDBColumn
            DataBinding.FieldName = 'complemento'
          end
          object cxGrid1DBTableView1cep: TcxGridDBColumn
            DataBinding.FieldName = 'cep'
          end
          object cxGrid1DBTableView1idcidades: TcxGridDBColumn
            DataBinding.FieldName = 'idcidades'
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            DataBinding.FieldName = 'bairro'
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            DataBinding.FieldName = 'idestados'
          end
          object cxGrid1DBTableView1cnpj: TcxGridDBColumn
            DataBinding.FieldName = 'cnpj'
          end
          object cxGrid1DBTableView1ie: TcxGridDBColumn
            DataBinding.FieldName = 'ie'
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            DataBinding.FieldName = 'email'
          end
          object cxGrid1DBTableView1telefone1: TcxGridDBColumn
            DataBinding.FieldName = 'telefone1'
          end
          object cxGrid1DBTableView1telefone2: TcxGridDBColumn
            DataBinding.FieldName = 'telefone2'
          end
          object cxGrid1DBTableView1celular: TcxGridDBColumn
            DataBinding.FieldName = 'celular'
          end
          object cxGrid1DBTableView1fax: TcxGridDBColumn
            DataBinding.FieldName = 'fax'
          end
          object cxGrid1DBTableView1obs: TcxGridDBColumn
            DataBinding.FieldName = 'obs'
          end
          object cxGrid1DBTableView1pastaicones: TcxGridDBColumn
            DataBinding.FieldName = 'pastaicones'
          end
          object cxGrid1DBTableView1pastadesenho: TcxGridDBColumn
            DataBinding.FieldName = 'pastadesenho'
          end
          object cxGrid1DBTableView1pastacqmp: TcxGridDBColumn
            DataBinding.FieldName = 'pastacqmp'
          end
          object cxGrid1DBTableView1pastacqtt: TcxGridDBColumn
            DataBinding.FieldName = 'pastacqtt'
          end
        end
      end
    end
  end
  inherited DSPadrao: TDataSource
    Left = 852
    Top = 97
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from empresa')
    Left = 1091
    Top = 328
    object TPadraoidempresa: TFDAutoIncField
      FieldName = 'idempresa'
      Origin = 'idempresa'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraofantasia: TStringField
      FieldName = 'fantasia'
      Origin = 'fantasia'
      Required = True
      Size = 30
    end
    object TPadraorazaosocial: TStringField
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      Required = True
      Size = 50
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
    object TPadraobairro: TStringField
      FieldName = 'bairro'
      Origin = 'bairro'
      Required = True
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
    object TPadraopastaicones: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pastaicones'
      Origin = 'pastaicones'
      Size = 50
    end
    object TPadraopastadesenho: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pastadesenho'
      Origin = 'pastadesenho'
      Size = 50
    end
    object TPadraopastacqmp: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pastacqmp'
      Origin = 'pastacqmp'
      Size = 50
    end
    object TPadraopastacqtt: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pastacqtt'
      Origin = 'pastacqtt'
      Size = 50
    end
    object TPadraologotipo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'logotipo'
      Origin = 'logotipo'
      Size = 100
    end
    object TPadraopastaorcamento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pastaorcamento'
      Origin = 'pastaorcamento'
      Size = 50
    end
    object TPadraousaqualidade: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'usaqualidade'
      Origin = 'usaqualidade'
      Size = 1
    end
    object TPadraousamov: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'usamov'
      Origin = 'usamov'
      Size = 1
    end
  end
  inherited DSRPadrao: TfrxDBDataset
    Left = 1088
    Top = 383
  end
  inherited Relatorio: TfrxReport
    Left = 883
    Top = 233
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Memo.UTF8W = (
            'Nome')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
      end
      inherited PageHeader1: TfrxPageHeader
        inherited Memo8: TfrxMemoView
          Memo.UTF8W = (
            '[Date]')
        end
        inherited Memo9: TfrxMemoView
          Memo.UTF8W = (
            '[Time]')
        end
        inherited Memo10: TfrxMemoView
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo11: TfrxMemoView
          Memo.UTF8W = (
            'Emepel Produtos de Higiene')
        end
        inherited Memo12: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo13: TfrxMemoView
          Memo.UTF8W = (
            'P'#225'gina:')
        end
      end
    end
  end
  inherited Log: TFDQuery
    Left = 839
    Top = 277
  end
  inherited DSLog: TDataSource
    Top = 211
  end
  object OpenPictureDialog1: TOpenPictureDialog
    InitialDir = 'C:\Lutha'
    Left = 806
    Top = 540
  end
  object DSCidades: TDataSource
    AutoEdit = False
    DataSet = Cidades
    Left = 202
    Top = 187
  end
  object Cidades: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from cidades')
    Left = 271
    Top = 189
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
  object DSEstado: TDataSource
    AutoEdit = False
    DataSet = Estado
    Left = 202
    Top = 243
  end
  object Estado: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estados')
    Left = 271
    Top = 245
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
end
