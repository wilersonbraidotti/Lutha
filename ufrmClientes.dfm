inherited frmClientes: TfrmClientes
  Caption = 'Cadastro de Clientes'
  ClientHeight = 646
  ClientWidth = 1021
  ExplicitWidth = 1037
  ExplicitHeight = 685
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 1021
    ExplicitWidth = 1021
  end
  inherited PageControl1: TPageControl
    Width = 1021
    Height = 583
    ExplicitWidth = 1021
    ExplicitHeight = 583
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1013
      ExplicitHeight = 547
      object Label1: TLabel [0]
        Left = 24
        Top = 8
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label3: TLabel [1]
        Left = 464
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
      object Label6: TLabel [4]
        Left = 24
        Top = 392
        Width = 33
        Height = 18
        Caption = 'Email'
        FocusControl = cxDBTextEdit3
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
      object Label10: TLabel [8]
        Left = 24
        Top = 264
        Width = 44
        Height = 18
        Caption = 'Estado'
      end
      object Label11: TLabel [9]
        Left = 499
        Top = 192
        Width = 37
        Height = 18
        Caption = 'Bairro'
      end
      object Label12: TLabel [10]
        Left = 328
        Top = 264
        Width = 33
        Height = 18
        Caption = 'CNPJ'
      end
      object Label13: TLabel [11]
        Left = 499
        Top = 264
        Width = 117
        Height = 18
        Caption = 'Inscri'#231#227'o Estadual'
      end
      object Label14: TLabel [12]
        Left = 24
        Top = 328
        Width = 25
        Height = 18
        Caption = 'CPF'
      end
      object Label15: TLabel [13]
        Left = 168
        Top = 328
        Width = 19
        Height = 18
        Caption = 'RG'
        FocusControl = cxDBTextEdit7
      end
      object Label16: TLabel [14]
        Left = 328
        Top = 328
        Width = 70
        Height = 18
        Caption = 'Telefone 1'
      end
      object Label17: TLabel [15]
        Left = 464
        Top = 328
        Width = 70
        Height = 18
        Caption = 'Telefone 2'
      end
      object Label18: TLabel [16]
        Left = 591
        Top = 328
        Width = 42
        Height = 18
        Caption = 'Celular'
      end
      object Label19: TLabel [17]
        Left = 727
        Top = 328
        Width = 24
        Height = 18
        Caption = 'Fax'
      end
      object Label20: TLabel [18]
        Left = 24
        Top = 128
        Width = 60
        Height = 18
        Caption = 'Endere'#231'o'
        FocusControl = cxDBTextEdit8
      end
      object Label21: TLabel [19]
        Left = 24
        Top = 456
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Label22: TLabel [20]
        Left = 328
        Top = 483
        Width = 33
        Height = 18
        Caption = 'OBS:'
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Top = 384
        ExplicitTop = 384
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 134
        Top = 384
        ExplicitLeft = 134
        ExplicitTop = 384
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 24
        Top = 32
        DataBinding.DataField = 'idclientes'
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
        Left = 464
        Top = 32
        DataBinding.DataField = 'datacadastro'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 5
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 24
        Top = 88
        DataBinding.DataField = 'fantasia'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 6
        Width = 282
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 312
        Top = 88
        DataBinding.DataField = 'razaosocial'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 7
        Width = 534
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 24
        Top = 416
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecLowerCase
        TabOrder = 22
        Width = 824
      end
      object cxDBTextEdit5: TcxDBTextEdit
        Left = 499
        Top = 152
        DataBinding.DataField = 'complemento'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 9
        Width = 347
      end
      object cxDBMaskEdit1: TcxDBMaskEdit
        Left = 24
        Top = 216
        DataBinding.DataField = 'cep'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99999-999'
        TabOrder = 10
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
        TabOrder = 11
        Width = 325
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
        TabOrder = 13
        Width = 282
      end
      object cxDBTextEdit6: TcxDBTextEdit
        Left = 499
        Top = 216
        DataBinding.DataField = 'bairro'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 12
        Width = 347
      end
      object cxDBMaskEdit2: TcxDBMaskEdit
        Left = 328
        Top = 288
        DataBinding.DataField = 'cnpj'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '99.999.999/9999-99'
        TabOrder = 14
        Width = 165
      end
      object cxDBMaskEdit3: TcxDBMaskEdit
        Left = 499
        Top = 288
        DataBinding.DataField = 'ie'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '999.999.999.999'
        TabOrder = 15
        Width = 165
      end
      object cxDBMaskEdit4: TcxDBMaskEdit
        Left = 24
        Top = 352
        DataBinding.DataField = 'cpf'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '999.999.999-99'
        TabOrder = 16
        Width = 121
      end
      object cxDBTextEdit7: TcxDBTextEdit
        Left = 168
        Top = 352
        DataBinding.DataField = 'rg'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 17
        Width = 138
      end
      object cxDBMaskEdit5: TcxDBMaskEdit
        Left = 328
        Top = 352
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 18
        Width = 121
      end
      object cxDBMaskEdit6: TcxDBMaskEdit
        Left = 464
        Top = 352
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 19
        Width = 121
      end
      object cxDBMaskEdit7: TcxDBMaskEdit
        Left = 591
        Top = 352
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 20
        Width = 121
      end
      object cxDBMaskEdit8: TcxDBMaskEdit
        Left = 727
        Top = 352
        DataBinding.DataField = 'fax'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 21
        Width = 121
      end
      object cxDBTextEdit8: TcxDBTextEdit
        Left = 24
        Top = 152
        DataBinding.DataField = 'endereco'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 8
        Width = 469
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
        TabOrder = 23
        Width = 282
      end
      object cxDBMemo1: TcxDBMemo
        Left = 367
        Top = 460
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 24
        Height = 76
        Width = 481
      end
      object cxDBRadioGroup1: TcxDBRadioGroup
        Left = 239
        Top = 3
        Caption = 'Tipo Pessoa'
        DataBinding.DataField = 'tipopessoa'
        DataBinding.DataSource = DSPadrao
        Properties.Columns = 2
        Properties.Items = <
          item
            Caption = 'Fisica'
            Value = 'F'
          end
          item
            Caption = 'Juridica'
            Value = 'J'
          end>
        TabOrder = 4
        Height = 55
        Width = 210
      end
      object Panel3: TPanel
        Left = 598
        Top = 0
        Width = 248
        Height = 86
        Color = 4602342
        ParentBackground = False
        TabOrder = 25
        object Label32: TLabel
          Left = 12
          Top = 6
          Width = 134
          Height = 20
          Caption = 'Pe'#231'as Produzidas:'
          FocusControl = cxDBSpinEdit3
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -16
          Font.Name = 'Product Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label33: TLabel
          Left = 46
          Top = 33
          Width = 100
          Height = 20
          Caption = 'Descartadas:'
          FocusControl = cxDBSpinEdit4
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -16
          Font.Name = 'Product Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label34: TLabel
          Left = 66
          Top = 60
          Width = 80
          Height = 20
          Caption = 'Entregues:'
          FocusControl = cxDBSpinEdit5
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -16
          Font.Name = 'Product Sans'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cxDBSpinEdit3: TcxDBSpinEdit
          Left = 152
          Top = 3
          DataBinding.DataField = 'pecasproduzidas'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          TabOrder = 0
          Width = 89
        end
        object cxDBSpinEdit4: TcxDBSpinEdit
          Left = 152
          Top = 30
          DataBinding.DataField = 'pecasdescartadas'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          TabOrder = 1
          Width = 89
        end
        object cxDBSpinEdit5: TcxDBSpinEdit
          Left = 152
          Top = 57
          DataBinding.DataField = 'pecasentregues'
          DataBinding.DataSource = DSPadrao
          Enabled = False
          TabOrder = 2
          Width = 89
        end
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1013
      ExplicitHeight = 547
      inherited cxGrid1: TcxGrid
        Width = 1007
        Height = 541
        ExplicitWidth = 1007
        ExplicitHeight = 541
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idclientes: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idclientes'
          end
          object cxGrid1DBTableView1ativo: TcxGridDBColumn
            Caption = 'Ativo'
            DataBinding.FieldName = 'ativo'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Width = 56
          end
          object cxGrid1DBTableView1tipopessoa: TcxGridDBColumn
            Caption = 'TP'
            DataBinding.FieldName = 'tipopessoa'
            Width = 31
          end
          object cxGrid1DBTableView1fantasia: TcxGridDBColumn
            Caption = 'Nome Fantasia'
            DataBinding.FieldName = 'fantasia'
            Width = 263
          end
          object cxGrid1DBTableView1razaosocial: TcxGridDBColumn
            Caption = 'Razao Social'
            DataBinding.FieldName = 'razaosocial'
            Width = 415
          end
          object cxGrid1DBTableView1datacadastro: TcxGridDBColumn
            Caption = 'Data Cadastro'
            DataBinding.FieldName = 'datacadastro'
            Width = 112
          end
          object cxGrid1DBTableView1endereco: TcxGridDBColumn
            Caption = 'Endere'#231'o'
            DataBinding.FieldName = 'endereco'
            Width = 420
          end
          object cxGrid1DBTableView1complemento: TcxGridDBColumn
            Caption = 'Complemento'
            DataBinding.FieldName = 'complemento'
            Width = 260
          end
          object cxGrid1DBTableView1cep: TcxGridDBColumn
            Caption = 'Cep'
            DataBinding.FieldName = 'cep'
            Width = 82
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
            Width = 350
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            Caption = 'Bairro'
            DataBinding.FieldName = 'bairro'
            Width = 300
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'Estado'
            DataBinding.FieldName = 'idestados'
            Width = 40
          end
          object cxGrid1DBTableView1cnpj: TcxGridDBColumn
            Caption = 'CNPJ'
            DataBinding.FieldName = 'cnpj'
            Width = 152
          end
          object cxGrid1DBTableView1ie: TcxGridDBColumn
            Caption = 'IE'
            DataBinding.FieldName = 'ie'
            Width = 130
          end
          object cxGrid1DBTableView1cpf: TcxGridDBColumn
            Caption = 'CPF'
            DataBinding.FieldName = 'cpf'
            Width = 130
          end
          object cxGrid1DBTableView1rg: TcxGridDBColumn
            Caption = 'RG'
            DataBinding.FieldName = 'rg'
            Width = 130
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            Caption = 'Email'
            DataBinding.FieldName = 'email'
            Width = 420
          end
          object cxGrid1DBTableView1telefone1: TcxGridDBColumn
            Caption = 'Telefone 1'
            DataBinding.FieldName = 'telefone1'
            Width = 125
          end
          object cxGrid1DBTableView1telefone2: TcxGridDBColumn
            Caption = 'Telefone 2'
            DataBinding.FieldName = 'telefone2'
            Width = 125
          end
          object cxGrid1DBTableView1celular: TcxGridDBColumn
            Caption = 'Celular'
            DataBinding.FieldName = 'celular'
            Width = 125
          end
          object cxGrid1DBTableView1fax: TcxGridDBColumn
            Caption = 'Fax'
            DataBinding.FieldName = 'fax'
            Width = 125
          end
          object cxGrid1DBTableView1obs: TcxGridDBColumn
            Caption = 'OBS'
            DataBinding.FieldName = 'obs'
          end
          object cxGrid1DBTableView1idusuarios: TcxGridDBColumn
            Caption = 'Usu'#225'rios'
            DataBinding.FieldName = 'idusuarios'
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.KeyFieldNames = 'idusuarios'
            Properties.ListColumns = <
              item
                FieldName = 'apelido'
              end>
            Properties.ListSource = DSUsuarios
            Width = 90
          end
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = '&3 - Contatos'
      ImageIndex = 2
      object Label2: TLabel
        Left = 13
        Top = 48
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = NomeCliente
      end
      object Label26: TLabel
        Left = 568
        Top = 48
        Width = 38
        Height = 18
        Caption = 'Cargo'
        FocusControl = cxDBTextEdit12
      end
      object Label27: TLabel
        Left = 569
        Top = 168
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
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
      object cxGrid2: TcxGrid
        AlignWithMargins = True
        Left = 3
        Top = 237
        Width = 1007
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
          DataController.DataSource = DSContatoCli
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
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1013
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
          DataBinding.DataField = 'idclientes'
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
      object NomeCliente: TcxDBTextEdit
        Tag = -1
        Left = 13
        Top = 72
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecUpperCase
        TabOrder = 1
        Width = 549
      end
      object cxDBTextEdit12: TcxDBTextEdit
        Tag = -1
        Left = 568
        Top = 72
        DataBinding.DataField = 'cargo'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 282
      end
      object cxDBLookupComboBox5: TcxDBLookupComboBox
        Left = 569
        Top = 192
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSContatoCli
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
      object cxDBMaskEdit9: TcxDBMaskEdit
        Left = 371
        Top = 131
        DataBinding.DataField = 'celular'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 5
        Width = 121
      end
      object cxDBMaskEdit10: TcxDBMaskEdit
        Left = 196
        Top = 131
        DataBinding.DataField = 'telefone2'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 4
        Width = 121
      end
      object cxDBMaskEdit11: TcxDBMaskEdit
        Left = 13
        Top = 131
        DataBinding.DataField = 'telefone1'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecUpperCase
        Properties.EditMask = '(99)99999-9999'
        TabOrder = 3
        Width = 121
      end
      object cxDBTextEdit13: TcxDBTextEdit
        Left = 13
        Top = 192
        DataBinding.DataField = 'email'
        DataBinding.DataSource = DSContatoCli
        Properties.CharCase = ecLowerCase
        TabOrder = 6
        Width = 550
      end
    end
  end
  inherited DSPadrao: TDataSource
    Left = 948
    Top = 289
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idclientes'
    SQL.Strings = (
      'select * from clientes')
    Left = 403
    Top = 240
    object TPadraoidclientes: TFDAutoIncField
      FieldName = 'idclientes'
      Origin = 'idclientes'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraoativo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ativo'
      Origin = 'ativo'
      Size = 1
    end
    object TPadraotipopessoa: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipopessoa'
      Origin = 'tipopessoa'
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
    object TPadraocpf: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cpf'
      Origin = 'cpf'
      Size = 15
    end
    object TPadraorg: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'rg'
      Origin = 'rg'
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
    object TPadraopecasproduzidas: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pecasproduzidas'
      Origin = 'pecasproduzidas'
    end
    object TPadraopecasdescartadas: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pecasdescartadas'
      Origin = 'pecasdescartadas'
    end
    object TPadraopecasentregues: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pecasentregues'
      Origin = 'pecasentregues'
    end
  end
  inherited AList: TActionList
    Left = 289
    Top = 185
  end
  inherited Relatorio: TfrxReport
    Left = 155
    Top = 184
    Datasets = <
      item
        DataSet = DSRPadrao
        DataSetName = 'TPadrao'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
      inherited MasterData1: TfrxMasterData
        object TPadraoidclientes: TfrxMemoView
          Left = 3.779530000000000000
          Top = 1.779529999999994000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idclientes'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idclientes"]')
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 58.472480000000000000
          Top = 2.000000000000000000
          Width = 385.512060000000000000
          Height = 18.897650000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
        end
        object TPadraocnpj: TfrxMemoView
          Left = 446.764070000000200000
          Top = 2.000000000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'cnpj'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."cnpj"]')
        end
        object TPadraoie: TfrxMemoView
          Left = 594.386210000000100000
          Top = 1.779529999999994000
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
          Left = 56.692950000000010000
          Top = 1.000000000000000000
          Width = 79.370130000000000000
          Memo.UTF8W = (
            'Raz'#227'o Social')
        end
        object Memo1: TfrxMemoView
          Left = 449.764070000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'CNPJ')
        end
        object Memo2: TfrxMemoView
          Left = 597.165740000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Inscri'#231#227'o Estadual')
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
  inherited frxPDFExport1: TfrxPDFExport
    Left = 892
    Top = 443
  end
  inherited frxRTFExport1: TfrxRTFExport
    Left = 207
    Top = 186
  end
  inherited frxSimpleTextExport1: TfrxSimpleTextExport
    Left = 965
    Top = 467
  end
  inherited Log: TFDQuery
    Left = 527
    Top = 197
  end
  inherited DSLog: TDataSource
    Left = 506
    Top = 195
  end
  object DSCidades: TDataSource
    AutoEdit = False
    DataSet = Cidades
    Left = 546
    Top = 139
  end
  object Cidades: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from cidades')
    Left = 591
    Top = 141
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
    Left = 914
    Top = 107
  end
  object Usuarios: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from usuarios')
    Left = 975
    Top = 237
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
    Left = 842
    Top = 371
  end
  object DSContatoCli: TDataSource
    AutoEdit = False
    DataSet = ContatoCli
    Left = 556
    Top = 233
  end
  object ContatoCli: TFDQuery
    OnNewRecord = ContatoCliNewRecord
    MasterSource = DSPadrao
    MasterFields = 'idclientes'
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    UpdateOptions.AutoIncFields = 'idcontatos'
    SQL.Strings = (
      'select * from contatoscli'
      'where idclientes = :idclientes')
    Left = 919
    Top = 221
    ParamData = <
      item
        Name = 'IDCLIENTES'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object ContatoCliidcontatos: TFDAutoIncField
      FieldName = 'idcontatos'
      Origin = 'idcontatos'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object ContatoCliidclientes: TIntegerField
      FieldName = 'idclientes'
      Origin = 'idclientes'
      Required = True
    end
    object ContatoClinome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 50
    end
    object ContatoClicargo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cargo'
      Origin = 'cargo'
      Size = 30
    end
    object ContatoClitelefone1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone1'
      Origin = 'telefone1'
      Size = 14
    end
    object ContatoClitelefone2: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'telefone2'
      Origin = 'telefone2'
      Size = 14
    end
    object ContatoClicelular: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'celular'
      Origin = 'celular'
      Size = 14
    end
    object ContatoCliemail: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
    object ContatoCliidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
  end
end
