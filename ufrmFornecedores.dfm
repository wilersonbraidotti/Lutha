inherited frmFornecedores: TfrmFornecedores
  Caption = 'Cadastro de Fornecedores'
  ClientHeight = 653
  ClientWidth = 976
  ExplicitTop = -96
  ExplicitWidth = 992
  ExplicitHeight = 692
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 976
    ExplicitWidth = 976
  end
  inherited PageControl1: TPageControl
    Width = 976
    Height = 590
    ActivePage = TabSheet1
    ExplicitWidth = 976
    ExplicitHeight = 590
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 968
      ExplicitHeight = 554
      object Label1: TLabel [0]
        Left = 24
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label4: TLabel [1]
        Left = 24
        Top = 64
        Width = 98
        Height = 18
        Caption = 'Nome Fantasia'
        FocusControl = cxDBTextEdit1
      end
      object Label5: TLabel [2]
        Left = 312
        Top = 64
        Width = 80
        Height = 18
        Caption = 'Raz'#227'o Social'
        FocusControl = cxDBTextEdit2
      end
      object Label20: TLabel [3]
        Left = 24
        Top = 128
        Width = 60
        Height = 18
        Caption = 'Endere'#231'o'
        FocusControl = cxDBTextEdit8
      end
      object Label7: TLabel [4]
        Left = 499
        Top = 128
        Width = 90
        Height = 18
        Caption = 'Complemento'
        FocusControl = cxDBTextEdit5
      end
      object Label8: TLabel [5]
        Left = 24
        Top = 192
        Width = 25
        Height = 18
        Caption = 'Cep'
      end
      object Label9: TLabel [6]
        Left = 168
        Top = 192
        Width = 43
        Height = 18
        Caption = 'Cidade'
      end
      object Label11: TLabel [7]
        Left = 499
        Top = 192
        Width = 37
        Height = 18
        Caption = 'Bairro'
      end
      object Label10: TLabel [8]
        Left = 24
        Top = 264
        Width = 44
        Height = 18
        Caption = 'Estado'
      end
      object Label12: TLabel [9]
        Left = 328
        Top = 264
        Width = 33
        Height = 18
        Caption = 'CNPJ'
      end
      object Label13: TLabel [10]
        Left = 499
        Top = 264
        Width = 117
        Height = 18
        Caption = 'Inscri'#231#227'o Estadual'
      end
      object Label16: TLabel [11]
        Left = 328
        Top = 328
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
      end
      object Label17: TLabel [12]
        Left = 464
        Top = 328
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
      end
      object Label18: TLabel [13]
        Left = 591
        Top = 328
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label19: TLabel [14]
        Left = 727
        Top = 328
        Width = 24
        Height = 18
        Caption = 'Fax'
      end
      object Label6: TLabel [15]
        Left = 24
        Top = 392
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit3
      end
      object Label21: TLabel [16]
        Left = 24
        Top = 456
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Label22: TLabel [17]
        Left = 328
        Top = 483
        Width = 33
        Height = 18
        Caption = 'OBS:'
      end
      object Label2: TLabel [18]
        Left = 24
        Top = 328
        Width = 122
        Height = 18
        Caption = 'Ramo de Atividade'
      end
      object Label3: TLabel [19]
        Left = 251
        Top = 8
        Width = 94
        Height = 18
        Caption = 'Data Cadastro'
        FocusControl = cxDBDateEdit1
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 787
        Top = 32
        ExplicitLeft = 787
        ExplicitTop = 32
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 636
        Top = 32
        ExplicitLeft = 636
        ExplicitTop = 32
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 24
        Top = 32
        DataBinding.DataField = 'idfornecedores'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBCheckBox1: TcxDBCheckBox
        Left = 168
        Top = 32
        Caption = 'Ativo'
        DataBinding.DataField = 'ativo'
        DataBinding.DataSource = DSPadrao
        Properties.ValueChecked = 'S'
        Properties.ValueUnchecked = 'N'
        TabOrder = 3
        Width = 65
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 251
        Top = 32
        DataBinding.DataField = 'datacadastro'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 4
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 24
        Top = 88
        DataBinding.DataField = 'fantasia'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 5
        Width = 282
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 312
        Top = 88
        DataBinding.DataField = 'razaosocial'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 6
        Width = 534
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 24
        Top = 152
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Width = 469
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 499
        Top = 152
        DataBinding.DataField = 'complemento'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 8
        Width = 347
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 24
        Top = 216
        DataBinding.DataField = 'cep'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99999-999'
        TabOrder = 9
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
        TabOrder = 10
        Width = 325
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 499
        Top = 216
        DataBinding.DataField = 'bairro'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 11
        Width = 347
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 24
        Top = 288
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idestados'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstado
        TabOrder = 12
        Width = 282
      end
      object cxDBMaskEdit2: TcxDBMaskEdit
        Left = 328
        Top = 288
        DataBinding.DataField = 'cnpj'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99.999.999/9999-99'
        TabOrder = 13
        Width = 165
      end
      object cxDBMaskEdit3: TcxDBMaskEdit
        Left = 499
        Top = 288
        DataBinding.DataField = 'ie'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '999.999.999.999'
        TabOrder = 14
        Width = 165
      end
      object cxDBMaskEdit5: TcxDBMaskEdit
        Left = 328
        Top = 352
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 16
        Width = 121
      end
      object cxDBMaskEdit6: TcxDBMaskEdit
        Left = 464
        Top = 352
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 17
        Width = 121
      end
      object cxDBMaskEdit7: TcxDBMaskEdit
        Left = 591
        Top = 352
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 18
        Width = 121
      end
      object cxDBMaskEdit8: TcxDBMaskEdit
        Left = 727
        Top = 352
        DataBinding.DataField = 'fax'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 19
        Width = 121
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 24
        Top = 416
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecLowerCase
        TabOrder = 20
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
        TabOrder = 21
        Width = 282
      end
      object cxDBMemo1: TcxDBMemo
        Left = 367
        Top = 460
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 22
        Height = 76
        Width = 481
      end
      object cxDBLookupComboBox5: TcxDBLookupComboBox
        Left = 24
        Top = 352
        DataBinding.DataField = 'idramoatividade'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idramoatividade'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSRamo
        TabOrder = 15
        Width = 282
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 968
      ExplicitHeight = 554
      inherited cxGrid1: TcxGrid
        Width = 962
        Height = 548
        ExplicitWidth = 962
        ExplicitHeight = 548
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idfornecedores: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idfornecedores'
          end
          object cxGrid1DBTableView1ativo: TcxGridDBColumn
            Caption = 'Ativo'
            DataBinding.FieldName = 'ativo'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Width = 55
          end
          object cxGrid1DBTableView1fantasia: TcxGridDBColumn
            Caption = 'Fantasia'
            DataBinding.FieldName = 'fantasia'
          end
          object cxGrid1DBTableView1razaosocial: TcxGridDBColumn
            Caption = 'Razao Social'
            DataBinding.FieldName = 'razaosocial'
          end
          object cxGrid1DBTableView1datacadastro: TcxGridDBColumn
            Caption = 'Data Cadastro'
            DataBinding.FieldName = 'datacadastro'
            Width = 119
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
            Caption = 'Cidade'
            DataBinding.FieldName = 'idcidades'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idcidades'
            Properties.ListColumns = <
              item
                FieldName = 'nomecidade'
              end>
            Properties.ListSource = DSCidades
            Width = 250
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            Caption = 'Bairro'
            DataBinding.FieldName = 'bairro'
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'Estado'
            DataBinding.FieldName = 'idestados'
            Width = 40
          end
          object cxGrid1DBTableView1idramoatividade: TcxGridDBColumn
            Caption = 'Ramo de Atividade'
            DataBinding.FieldName = 'idramoatividade'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idramoatividade'
            Properties.ListColumns = <
              item
                FieldName = 'descricao'
              end>
            Properties.ListSource = DSRamo
            Width = 250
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
            Caption = 'FAX'
            DataBinding.FieldName = 'fax'
          end
          object cxGrid1DBTableView1obs: TcxGridDBColumn
            Caption = 'OBS'
            DataBinding.FieldName = 'obs'
          end
          object cxGrid1DBTableView1idusuarios: TcxGridDBColumn
            Caption = 'Usu'#225'rio'
            DataBinding.FieldName = 'idusuarios'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idusuarios'
            Properties.ListColumns = <
              item
                FieldName = 'apelido'
              end>
            Properties.ListSource = DSUsuarios
          end
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = '&3 - Contatos'
      ImageIndex = 2
      object Label14: TLabel
        Left = 13
        Top = 48
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = NomeFornecedor
      end
      object Label26: TLabel
        Left = 568
        Top = 48
        Width = 38
        Height = 18
        Caption = 'Cargo'
        FocusControl = cxDBTextEdit12
      end
      object Label28: TLabel
        Left = 13
        Top = 107
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
      end
      object Label29: TLabel
        Left = 196
        Top = 107
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
      end
      object Label30: TLabel
        Left = 371
        Top = 107
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label31: TLabel
        Left = 13
        Top = 168
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit13
      end
      object Label27: TLabel
        Left = 569
        Top = 168
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 968
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label23: TLabel
          Left = 8
          Top = 13
          Width = 43
          Height = 18
          Caption = 'C'#243'digo'
          FocusControl = cxDBSpinEdit2
        end
        object Label24: TLabel
          Left = 180
          Top = 13
          Width = 59
          Height = 18
          Caption = 'Fantasia:'
          FocusControl = cxDBTextEdit9
        end
        object Label25: TLabel
          Left = 535
          Top = 13
          Width = 85
          Height = 18
          Caption = 'Raz'#227'o Social:'
          FocusControl = cxDBTextEdit10
        end
        object cxDBSpinEdit2: TcxDBSpinEdit
          Left = 57
          Top = 10
          DataBinding.DataField = 'idfornecedores'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          TabOrder = 0
          Width = 114
        end
        object cxDBTextEdit9: TcxDBTextEdit
          Left = 245
          Top = 10
          DataBinding.DataField = 'fantasia'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          Properties.CharCase = ecUpperCase
          TabOrder = 1
          Width = 282
        end
        object cxDBTextEdit10: TcxDBTextEdit
          Left = 626
          Top = 10
          DataBinding.DataField = 'fantasia'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          Properties.CharCase = ecUpperCase
          TabOrder = 2
          Width = 463
        end
      end
      object NomeFornecedor: TcxDBTextEdit
        Tag = -1
        Left = 13
        Top = 72
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecUpperCase
        TabOrder = 1
        Width = 549
      end
      object cxDBTextEdit12: TcxDBTextEdit
        Tag = -1
        Left = 568
        Top = 72
        DataBinding.DataField = 'cargo'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 282
      end
      object cxDBMaskEdit11: TcxDBMaskEdit
        Left = 13
        Top = 131
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 3
        Width = 121
      end
      object cxDBMaskEdit10: TcxDBMaskEdit
        Left = 196
        Top = 131
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 4
        Width = 121
      end
      object cxDBMaskEdit9: TcxDBMaskEdit
        Left = 371
        Top = 131
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 5
        Width = 121
      end
      object cxDBTextEdit13: TcxDBTextEdit
        Left = 13
        Top = 192
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSContatoFor
        Properties.CharCase = ecLowerCase
        TabOrder = 6
        Width = 550
      end
      object cxDBLookupComboBox6: TcxDBLookupComboBox
        Left = 569
        Top = 192
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSContatoFor
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 7
        Width = 282
      end
      object cxGrid2: TcxGrid
        AlignWithMargins = True
        Left = 3
        Top = 244
        Width = 962
        Height = 307
        Align = alBottom
        TabOrder = 8
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = 'Office2010Blue'
        object cxGridDBTableView1: TcxGridDBTableView
          OnDblClick = cxGrid1DBTableView1DblClick
          OnKeyDown = cxGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
          DataController.DataSource = DSContatoFor
          DataController.Filter.AutoDataSetFilter = True
          DataController.MultiThreadedOptions.Sorting = bTrue
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Clique aqui para adicionar um registro'
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.IncSearch = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.DataRowSizing = True
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados para mostrar'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          OnColumnHeaderClick = cxGrid1DBTableView1ColumnHeaderClick
          object cxGridDBTableView1nome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
            Width = 467
          end
          object cxGridDBTableView1cargo: TcxGridDBColumn
            Caption = 'Cargo'
            DataBinding.FieldName = 'cargo'
            Width = 268
          end
          object cxGridDBTableView1telefone1: TcxGridDBColumn
            Caption = 'Telefone 1'
            DataBinding.FieldName = 'telefone1'
            Width = 135
          end
          object cxGridDBTableView1telefone2: TcxGridDBColumn
            Caption = 'Telefone 2'
            DataBinding.FieldName = 'telefone2'
            Width = 130
          end
          object cxGridDBTableView1celular: TcxGridDBColumn
            Caption = 'Celular'
            DataBinding.FieldName = 'celular'
            Width = 129
          end
          object cxGridDBTableView1email: TcxGridDBColumn
            DataBinding.FieldName = 'email'
          end
          object cxGridDBTableView1idusuarios: TcxGridDBColumn
            Caption = 'Usu'#225'rio'
            DataBinding.FieldName = 'idusuarios'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idusuarios'
            Properties.ListColumns = <
              item
                FieldName = 'apelido'
              end>
            Properties.ListSource = DSUsuarios
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idfornecedores'
    SQL.Strings = (
      'select * from fornecedores')
    object TPadraoidfornecedores: TFDAutoIncField
      FieldName = 'idfornecedores'
      Origin = 'idfornecedores'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraoativo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ativo'
      Origin = 'ativo'
      Size = 1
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
    object TPadraoidramoatividade: TIntegerField
      FieldName = 'idramoatividade'
      Origin = 'idramoatividade'
      Required = True
    end
    object TPadraoramoatividade: TStringField
      FieldKind = fkLookup
      FieldName = 'ramoatividade'
      LookupDataSet = Ramo
      LookupKeyFields = 'idramoatividade'
      LookupResultField = 'descricao'
      KeyFields = 'idramoatividade'
      Size = 50
      Lookup = True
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
        object TPadraoidfornecedores: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idfornecedores'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idfornecedores"]')
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 86.929190000000000000
          Width = 355.275820000000000000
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
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 86.929190000000000000
          Top = 1.000000000000000000
          Memo.UTF8W = (
            'Nome')
        end
        object Memo1: TfrxMemoView
          Left = 445.984540000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'CNPJ')
        end
        object Memo2: TfrxMemoView
          Left = 593.386210000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'IE')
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
            'Lutha Ferramentas Especiais')
        end
        inherited Memo12: TfrxMemoView
          Top = 34.015770000000010000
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
  object ContatoFor: TFDQuery
    OnNewRecord = ContatoForNewRecord
    MasterSource = DSPadrao
    MasterFields = 'idfornecedores'
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    UpdateOptions.AutoIncFields = 'idcontatos'
    SQL.Strings = (
      'select * from contatosfor'
      'where idfornecedores = :idfornecedores')
    Left = 919
    Top = 221
    ParamData = <
      item
        Name = 'IDFORNECEDORES'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object ContatoForidcontatos: TFDAutoIncField
      FieldName = 'idcontatos'
      Origin = 'idcontatos'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object ContatoForidfornecedores: TIntegerField
      FieldName = 'idfornecedores'
      Origin = 'idfornecedores'
      Required = True
    end
    object ContatoFornome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 50
    end
    object ContatoForcargo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cargo'
      Origin = 'cargo'
      Size = 30
    end
    object ContatoFortelefone1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone1'
      Origin = 'telefone1'
      Size = 14
    end
    object ContatoFortelefone2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone2'
      Origin = 'telefone2'
      Size = 14
    end
    object ContatoForcelular: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'celular'
      Origin = 'celular'
      Size = 14
    end
    object ContatoForemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
    object ContatoForidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
  end
  object DSContatoFor: TDataSource
    AutoEdit = False
    DataSet = ContatoFor
    Left = 732
    Top = 249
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
  object DSRamo: TDataSource
    AutoEdit = False
    DataSet = Ramo
    Left = 554
    Top = 179
  end
  object Ramo: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    UpdateOptions.AutoIncFields = 'idramoatividade'
    SQL.Strings = (
      'select * from ramoatividade')
    Left = 623
    Top = 181
    object Ramoidramoatividade: TFDAutoIncField
      FieldName = 'idramoatividade'
      Origin = 'idramoatividade'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Ramodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
  end
end
