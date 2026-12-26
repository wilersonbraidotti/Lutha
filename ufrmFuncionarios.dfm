inherited frmFuncionarios: TfrmFuncionarios
  Caption = 'Cadastro de Funcion'#225'rios'
  ClientHeight = 657
  ClientWidth = 1004
  ExplicitWidth = 1020
  ExplicitHeight = 696
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 1004
    ExplicitWidth = 1004
  end
  inherited PageControl1: TPageControl
    Width = 1004
    Height = 594
    ActivePage = TabSheet1
    ExplicitWidth = 1004
    ExplicitHeight = 594
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 996
      ExplicitHeight = 558
      object Label4: TLabel [0]
        Left = 24
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit2
      end
      object Label5: TLabel [1]
        Left = 163
        Top = 8
        Width = 94
        Height = 18
        Caption = 'Data Cadastro'
        FocusControl = cxDBDateEdit1
      end
      object Label6: TLabel [2]
        Left = 24
        Top = 64
        Width = 45
        Height = 18
        Caption = 'Apelido'
        FocusControl = cxDBTextEdit3
      end
      object Label7: TLabel [3]
        Left = 312
        Top = 64
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = cxDBTextEdit5
      end
      object Label20: TLabel [4]
        Left = 24
        Top = 120
        Width = 60
        Height = 18
        Caption = 'Endere'#231'o'
        FocusControl = cxDBTextEdit8
      end
      object Label8: TLabel [5]
        Left = 499
        Top = 120
        Width = 90
        Height = 18
        Caption = 'Complemento'
        FocusControl = cxDBTextEdit6
      end
      object Label9: TLabel [6]
        Left = 24
        Top = 176
        Width = 25
        Height = 18
        Caption = 'Cep'
      end
      object Label10: TLabel [7]
        Left = 168
        Top = 176
        Width = 43
        Height = 18
        Caption = 'Cidade'
      end
      object Label11: TLabel [8]
        Left = 499
        Top = 176
        Width = 37
        Height = 18
        Caption = 'Bairro'
      end
      object Label12: TLabel [9]
        Left = 24
        Top = 234
        Width = 44
        Height = 18
        Caption = 'Estado'
      end
      object Label16: TLabel [10]
        Left = 24
        Top = 298
        Width = 72
        Height = 18
        Caption = 'Estado Civil'
      end
      object Label17: TLabel [11]
        Left = 328
        Top = 298
        Width = 57
        Height = 18
        Caption = 'Telefone'
      end
      object Label19: TLabel [12]
        Left = 464
        Top = 298
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label22: TLabel [13]
        Left = 24
        Top = 355
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit9
      end
      object Label23: TLabel [14]
        Left = 24
        Top = 478
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Label24: TLabel [15]
        Left = 328
        Top = 493
        Width = 33
        Height = 18
        Caption = 'OBS:'
      end
      object Label25: TLabel [16]
        Left = 464
        Top = 234
        Width = 25
        Height = 18
        Caption = 'CPF'
      end
      object Label32: TLabel [17]
        Left = 600
        Top = 234
        Width = 19
        Height = 18
        Caption = 'RG'
        FocusControl = cxDBTextEdit10
      end
      object Label13: TLabel [18]
        Left = 453
        Top = 8
        Width = 99
        Height = 18
        Caption = 'Data Demiss'#227'o'
      end
      object Label15: TLabel [19]
        Left = 315
        Top = 8
        Width = 98
        Height = 18
        Caption = 'Data Admiss'#227'o'
        FocusControl = cxDBDateEdit3
      end
      object Label33: TLabel [20]
        Left = 328
        Top = 234
        Width = 112
        Height = 18
        Caption = 'Data Nascimento'
        FocusControl = cxDBDateEdit4
      end
      object Label34: TLabel [21]
        Left = 928
        Top = 35
        Width = 29
        Height = 18
        Caption = 'Foto'
      end
      object Label18: TLabel [22]
        Left = 24
        Top = 411
        Width = 29
        Height = 18
        Caption = 'Foto'
        FocusControl = cxDBButtonEdit1
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 1194
        Top = -4
        ExplicitLeft = 1194
        ExplicitTop = -4
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 1170
        Top = 3
        ExplicitLeft = 1170
        ExplicitTop = 3
        ExplicitHeight = 26
      end
      object cxDBSpinEdit2: TcxDBSpinEdit
        Left = 24
        Top = 32
        DataBinding.DataField = 'idfuncionarios'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 163
        Top = 32
        DataBinding.DataField = 'datacadastro'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 3
        Width = 121
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 24
        Top = 88
        DataBinding.DataField = 'apelido'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 6
        Width = 282
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 312
        Top = 88
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Width = 534
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 24
        Top = 144
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 8
        Width = 469
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 499
        Top = 144
        DataBinding.DataField = 'complemento'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 9
        Width = 347
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 24
        Top = 200
        DataBinding.DataField = 'cep'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99999-999'
        TabOrder = 10
        Width = 121
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 168
        Top = 200
        DataBinding.DataField = 'idcidades'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idcidades'
        Properties.ListColumns = <
          item
            FieldName = 'nomecidade'
          end>
        Properties.ListSource = DSCidades
        TabOrder = 11
        Width = 325
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 499
        Top = 200
        DataBinding.DataField = 'bairro'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 12
        Width = 347
      end
      object cxDBLookupComboBox3: TcxDBLookupComboBox
        Left = 24
        Top = 258
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idestados'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstado
        TabOrder = 13
        Width = 282
      end
      object cxDBLookupComboBox5: TcxDBLookupComboBox
        Left = 24
        Top = 322
        DataBinding.DataField = 'estadocivil'
        DataBinding.DataSource = DSPadrao
        Properties.KeyFieldNames = 'idestadocivil'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstadoCivil
        TabOrder = 17
        Width = 282
      end
      object cxDBMaskEdit5: TcxDBMaskEdit
        Left = 328
        Top = 322
        DataBinding.DataField = 'telefone'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 18
        Width = 121
      end
      object cxDBMaskEdit7: TcxDBMaskEdit
        Left = 464
        Top = 322
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 19
        Width = 121
      end
      object cxDBTextEdit9: TcxDBTextEdit
        Left = 24
        Top = 379
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecLowerCase
        TabOrder = 20
        Width = 824
      end
      object cxDBLookupComboBox4: TcxDBLookupComboBox
        Left = 24
        Top = 502
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 22
        Width = 282
      end
      object cxDBMemo1: TcxDBMemo
        Left = 367
        Top = 471
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 23
        Height = 61
        Width = 481
      end
      object cxDBMaskEdit4: TcxDBMaskEdit
        Left = 464
        Top = 258
        DataBinding.DataField = 'cpf'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '999.999.999-99'
        TabOrder = 15
        Width = 121
      end
      object cxDBTextEdit10: TcxDBTextEdit
        Left = 600
        Top = 258
        DataBinding.DataField = 'rg'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 16
        Width = 138
      end
      object cxDBDateEdit3: TcxDBDateEdit
        Tag = -1
        Left = 315
        Top = 32
        DataBinding.DataField = 'admissao'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 121
      end
      object cxDBDateEdit4: TcxDBDateEdit
        Left = 328
        Top = 258
        DataBinding.DataField = 'nascimento'
        DataBinding.DataSource = DSPadrao
        TabOrder = 14
        Width = 121
      end
      object cxImage1: TcxImage
        Left = 877
        Top = 59
        Properties.Caption = 'Clique Duas Vezes'
        TabOrder = 24
        OnDblClick = cxImage1DblClick
        Height = 119
        Width = 145
      end
      object Button1: TButton
        Left = 892
        Top = 184
        Width = 116
        Height = 25
        Caption = 'Apagar Imagem'
        TabOrder = 25
        OnClick = Button1Click
      end
      object cxDBButtonEdit1: TcxDBButtonEdit
        Left = 24
        Top = 437
        DataBinding.DataField = 'foto'
        DataBinding.DataSource = DSPadrao
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = cxDBButtonEdit1PropertiesButtonClick
        TabOrder = 21
        Width = 822
      end
      object cxDBDateEdit2: TcxDBDateEdit
        Tag = -1
        Left = 452
        Top = 32
        DataBinding.DataField = 'demissao'
        DataBinding.DataSource = DSPadrao
        TabOrder = 5
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 996
      ExplicitHeight = 558
      inherited cxGrid1: TcxGrid
        Width = 990
        Height = 552
        ExplicitWidth = 990
        ExplicitHeight = 552
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idfuncionarios: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idfuncionarios'
          end
          object cxGrid1DBTableView1datacadastro: TcxGridDBColumn
            Caption = 'Data Cadastro'
            DataBinding.FieldName = 'datacadastro'
            Width = 104
          end
          object cxGrid1DBTableView1admissao: TcxGridDBColumn
            Caption = 'Admiss'#227'o'
            DataBinding.FieldName = 'admissao'
          end
          object cxGrid1DBTableView1demissao: TcxGridDBColumn
            Caption = 'Demiss'#227'o'
            DataBinding.FieldName = 'demissao'
          end
          object cxGrid1DBTableView1apelido: TcxGridDBColumn
            Caption = 'Apelido'
            DataBinding.FieldName = 'apelido'
          end
          object cxGrid1DBTableView1nome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
          end
          object cxGrid1DBTableView1estadocivil: TcxGridDBColumn
            Caption = 'Estado Civil'
            DataBinding.FieldName = 'estadocivil'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idestadocivil'
            Properties.ListColumns = <
              item
                FieldName = 'descricao'
              end>
            Properties.ListSource = DSEstadoCivil
            Width = 150
          end
          object cxGrid1DBTableView1nascimento: TcxGridDBColumn
            Caption = 'Nascimento'
            DataBinding.FieldName = 'nascimento'
            Width = 100
          end
          object cxGrid1DBTableView1endereco: TcxGridDBColumn
            Caption = 'Endere'#231'o'
            DataBinding.FieldName = 'endereco'
          end
          object cxGrid1DBTableView1complemento: TcxGridDBColumn
            Caption = 'Complemento'
            DataBinding.FieldName = 'complemento'
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            Caption = 'Bairro'
            DataBinding.FieldName = 'bairro'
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
            Width = 270
          end
          object cxGrid1DBTableView1cep: TcxGridDBColumn
            Caption = 'Cep'
            DataBinding.FieldName = 'cep'
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'Estado'
            DataBinding.FieldName = 'idestados'
            Width = 30
          end
          object cxGrid1DBTableView1telefone: TcxGridDBColumn
            Caption = 'Telefone'
            DataBinding.FieldName = 'telefone'
          end
          object cxGrid1DBTableView1celular: TcxGridDBColumn
            Caption = 'Celular'
            DataBinding.FieldName = 'celular'
          end
          object cxGrid1DBTableView1cpf: TcxGridDBColumn
            Caption = 'CPF'
            DataBinding.FieldName = 'cpf'
          end
          object cxGrid1DBTableView1rg: TcxGridDBColumn
            Caption = 'RG'
            DataBinding.FieldName = 'rg'
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            DataBinding.FieldName = 'email'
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
        FocusControl = NomeFuncionario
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
        Left = 585
        Top = 168
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 996
        Height = 41
        Align = alTop
        TabOrder = 0
        object Label1: TLabel
          Left = 8
          Top = 13
          Width = 43
          Height = 18
          Caption = 'C'#243'digo'
          FocusControl = cxDBSpinEdit1
        end
        object Label2: TLabel
          Left = 180
          Top = 13
          Width = 50
          Height = 18
          Caption = 'Apelido:'
          FocusControl = cxDBTextEdit1
        end
        object Label3: TLabel
          Left = 535
          Top = 13
          Width = 44
          Height = 18
          Caption = 'Nome:'
          FocusControl = cxDBTextEdit2
        end
        object cxDBSpinEdit1: TcxDBSpinEdit
          Left = 57
          Top = 10
          DataBinding.DataField = 'idfuncionarios'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          TabOrder = 0
          Width = 114
        end
        object cxDBTextEdit1: TcxDBTextEdit
          Left = 245
          Top = 10
          DataBinding.DataField = 'apelido'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          Properties.CharCase = ecUpperCase
          TabOrder = 1
          Width = 282
        end
        object cxDBTextEdit2: TcxDBTextEdit
          Left = 585
          Top = 10
          DataBinding.DataField = 'nome'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          Properties.CharCase = ecUpperCase
          TabOrder = 2
          Width = 504
        end
      end
      object cxGrid2: TcxGrid
        AlignWithMargins = True
        Left = 3
        Top = 248
        Width = 990
        Height = 307
        Align = alBottom
        TabOrder = 1
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = 'Office2010Blue'
        object cxGridDBTableView1: TcxGridDBTableView
          OnDblClick = cxGrid1DBTableView1DblClick
          OnKeyDown = cxGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          OnCustomDrawCell = cxGrid1DBTableView1CustomDrawCell
          DataController.DataSource = DSContatoFun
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
      object NomeFuncionario: TcxDBTextEdit
        Tag = -1
        Left = 13
        Top = 72
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 549
      end
      object cxDBTextEdit12: TcxDBTextEdit
        Tag = -1
        Left = 568
        Top = 72
        DataBinding.DataField = 'cargo'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 282
      end
      object cxDBMaskEdit11: TcxDBMaskEdit
        Left = 13
        Top = 131
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 4
        Width = 121
      end
      object cxDBMaskEdit10: TcxDBMaskEdit
        Left = 196
        Top = 131
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 5
        Width = 121
      end
      object cxDBMaskEdit9: TcxDBMaskEdit
        Left = 371
        Top = 131
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 6
        Width = 121
      end
      object cxDBTextEdit13: TcxDBTextEdit
        Left = 13
        Top = 192
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSContatoFun
        Properties.CharCase = ecLowerCase
        TabOrder = 7
        Width = 550
      end
      object cxDBLookupComboBox6: TcxDBLookupComboBox
        Left = 585
        Top = 192
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSContatoFun
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 8
        Width = 282
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idfuncionarios'
    SQL.Strings = (
      'select * from funcionarios'
      'where idfuncionarios <> 0')
    object TPadraoidfuncionarios: TFDAutoIncField
      FieldName = 'idfuncionarios'
      Origin = 'idfuncionarios'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraodatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object TPadraonome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 50
    end
    object TPadraoapelido: TStringField
      FieldName = 'apelido'
      Origin = 'apelido'
      Required = True
      Size = 15
    end
    object TPadraoestadocivil: TStringField
      FieldName = 'estadocivil'
      Origin = 'estadocivil'
      Required = True
      Size = 1
    end
    object TPadraonestadocivil: TStringField
      FieldKind = fkLookup
      FieldName = 'nestadocivil'
      LookupDataSet = EstadoCivil
      LookupKeyFields = 'idestadocivil'
      LookupResultField = 'descricao'
      KeyFields = 'estadocivil'
      Size = 25
      Lookup = True
    end
    object TPadraonascimento: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'nascimento'
      Origin = 'nascimento'
    end
    object TPadraoendereco: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'endereco'
      Origin = 'endereco'
      Size = 50
    end
    object TPadraocomplemento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'complemento'
      Origin = 'complemento'
      Size = 30
    end
    object TPadraobairro: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'bairro'
      Origin = 'bairro'
      Size = 35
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
    object TPadraocep: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cep'
      Origin = 'cep'
      Size = 9
    end
    object TPadraoidestados: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idestados'
      Origin = 'idestados'
      Size = 2
    end
    object TPadraotelefone: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone'
      Origin = 'telefone'
      Size = 14
    end
    object TPadraocelular: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'celular'
      Origin = 'celular'
      Size = 14
    end
    object TPadraoadmissao: TDateField
      FieldName = 'admissao'
      Origin = 'admissao'
      Required = True
    end
    object TPadraodemissao: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'demissao'
      Origin = 'demissao'
    end
    object TPadraocpf: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cpf'
      Origin = 'cpf'
      Size = 14
    end
    object TPadraorg: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'rg'
      Origin = 'rg'
      Size = 14
    end
    object TPadraoemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
    object TPadraofoto: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'foto'
      Origin = 'foto'
      Size = 50
    end
    object TPadraoidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
    object TPadraoapelidousuario: TStringField
      FieldKind = fkLookup
      FieldName = 'apelidousuario'
      LookupDataSet = Usuarios
      LookupKeyFields = 'idusuarios'
      LookupResultField = 'apelido'
      KeyFields = 'idusuarios'
      Size = 25
      Lookup = True
    end
    object TPadraoobs: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'obs'
      Origin = 'obs'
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
        object TPadraoidfuncionarios: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idfuncionarios'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idfuncionarios"]')
        end
        object TPadraoapelido: TfrxMemoView
          Left = 86.929190000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataField = 'apelido'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."apelido"]')
        end
        object TPadraonome: TfrxMemoView
          Left = 211.653680000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'nome'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nome"]')
        end
        object TPadraoadmissao: TfrxMemoView
          Left = 619.842920000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'admissao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."admissao"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 86.929190000000000000
          Memo.UTF8W = (
            'Apelido')
        end
        object Memo1: TfrxMemoView
          Left = 211.653680000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Nome')
        end
        object Memo2: TfrxMemoView
          Left = 619.842920000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Admiss'#227'o')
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
  object DSEstadoCivil: TDataSource
    AutoEdit = False
    DataSet = EstadoCivil
    Left = 554
    Top = 179
  end
  object EstadoCivil: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estadocivil')
    Left = 623
    Top = 181
    object EstadoCivilidestadocivil: TStringField
      FieldName = 'idestadocivil'
      Origin = 'idestadocivil'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object EstadoCivildescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 25
    end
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
  object DSEstado: TDataSource
    AutoEdit = False
    DataSet = Estado
    Left = 882
    Top = 283
  end
  object Estado: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estados')
    Left = 727
    Top = 109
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
  object Cidades: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from cidades')
    Left = 799
    Top = 93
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
  object DSCidades: TDataSource
    AutoEdit = False
    DataSet = Cidades
    Left = 970
    Top = 299
  end
  object ContatoFun: TFDQuery
    OnNewRecord = ContatoFunNewRecord
    MasterSource = DSPadrao
    MasterFields = 'idfuncionarios'
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    UpdateOptions.AutoIncFields = 'idcontatos'
    SQL.Strings = (
      'select * from contatosfuncio'
      'where idfuncionarios = :idfuncionarios')
    Left = 679
    Top = 245
    ParamData = <
      item
        Name = 'IDFUNCIONARIOS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object ContatoFunidcontatos: TFDAutoIncField
      FieldName = 'idcontatos'
      Origin = 'idcontatos'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object ContatoFunidfuncionarios: TIntegerField
      FieldName = 'idfuncionarios'
      Origin = 'idfuncionarios'
      Required = True
    end
    object ContatoFunnome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 50
    end
    object ContatoFuncargo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cargo'
      Origin = 'cargo'
      Size = 30
    end
    object ContatoFuntelefone1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone1'
      Origin = 'telefone1'
      Size = 14
    end
    object ContatoFuntelefone2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone2'
      Origin = 'telefone2'
      Size = 14
    end
    object ContatoFuncelular: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'celular'
      Origin = 'celular'
      Size = 14
    end
    object ContatoFunemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
    object ContatoFunidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
  end
  object DSContatoFun: TDataSource
    AutoEdit = False
    DataSet = ContatoFun
    Left = 748
    Top = 241
  end
  object OpenPictureDialog1: TOpenPictureDialog
    InitialDir = 'C:\Lutha\Fotos'
    Left = 334
    Top = 292
  end
end
