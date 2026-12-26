inherited frmAjusteEstoque: TfrmAjusteEstoque
  Caption = 'Ajuste de Estoque'
  ClientHeight = 533
  ClientWidth = 1133
  ExplicitWidth = 1149
  ExplicitHeight = 572
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 1133
    ExplicitWidth = 1133
  end
  inherited PageControl1: TPageControl
    Width = 1133
    Height = 470
    ActivePage = TabSheet1
    ExplicitWidth = 1133
    ExplicitHeight = 470
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1125
      ExplicitHeight = 434
      object Label1: TLabel [0]
        Left = 16
        Top = 16
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 168
        Top = 16
        Width = 31
        Height = 18
        Caption = 'Data'
        FocusControl = cxDBDateEdit1
      end
      object Label3: TLabel [2]
        Left = 16
        Top = 160
        Width = 28
        Height = 18
        Caption = 'Tipo'
      end
      object Label4: TLabel [3]
        Left = 108
        Top = 160
        Width = 32
        Height = 18
        Caption = 'Qtde'
        FocusControl = cxDBSpinEdit2
      end
      object Label6: TLabel [4]
        Left = 16
        Top = 88
        Width = 33
        Height = 20
        Caption = 'Pe'#231'a'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Product Sans'
        Font.Style = []
        ParentFont = False
      end
      object Label25: TLabel [5]
        Left = 259
        Top = 88
        Width = 70
        Height = 20
        Caption = 'Descri'#231#227'o'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Product Sans'
        Font.Style = []
        ParentFont = False
      end
      object Label21: TLabel [6]
        Left = 259
        Top = 160
        Width = 48
        Height = 18
        Caption = 'Usu'#225'rio'
      end
      object Label5: TLabel [7]
        Left = 808
        Top = 42
        Width = 92
        Height = 18
        Caption = 'Estoque Inicial'
        FocusControl = cxDBSpinEdit3
      end
      object Label7: TLabel [8]
        Left = 808
        Top = 94
        Width = 89
        Height = 18
        Caption = 'Estoque Atual'
        FocusControl = cxDBSpinEdit4
      end
      object Label8: TLabel [9]
        Left = 808
        Top = 147
        Width = 108
        Height = 18
        Caption = 'Estoque Previsto'
        FocusControl = cxDBSpinEdit5
      end
      object Label9: TLabel [10]
        Left = 16
        Top = 224
        Width = 28
        Height = 18
        Caption = 'OBS'
        FocusControl = cxDBMemo1
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        TabOrder = 8
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        TabOrder = 9
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 16
        Top = 40
        DataBinding.DataField = 'idajusteestoque'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 0
        Width = 121
      end
      object cxDBDateEdit1: TcxDBDateEdit
        Left = 168
        Top = 40
        DataBinding.DataField = 'datajuste'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 1
        Width = 121
      end
      object cxDBSpinEdit2: TcxDBSpinEdit
        Left = 108
        Top = 184
        DataBinding.DataField = 'qtde'
        DataBinding.DataSource = DSPadrao
        Properties.MinValue = 1.000000000000000000
        TabOrder = 5
        Width = 145
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Tag = -1
        Left = 16
        Top = 112
        DataBinding.DataField = 'idpecas'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.GridMode = True
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'idpecas'
        Properties.ListColumns = <
          item
            FieldName = 'idpecas'
          end>
        Properties.ListSource = DSPecas
        TabOrder = 2
        Width = 237
      end
      object cxDBLookupComboBox9: TcxDBLookupComboBox
        Tag = -1
        Left = 259
        Top = 112
        DataBinding.DataField = 'idpecas'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.GridMode = True
        Properties.ImmediatePost = True
        Properties.KeyFieldNames = 'idpecas'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSPecas
        TabOrder = 3
        Width = 509
      end
      object cxDBComboBox1: TcxDBComboBox
        Left = 16
        Top = 184
        DataBinding.DataField = 'maisoumenos'
        DataBinding.DataSource = DSPadrao
        Properties.DropDownListStyle = lsFixedList
        Properties.Items.Strings = (
          '+'
          '-')
        TabOrder = 4
        Width = 73
      end
      object cxDBLookupComboBox5: TcxDBLookupComboBox
        Left = 259
        Top = 184
        DataBinding.DataField = 'idusuarios'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        Properties.KeyFieldNames = 'idusuarios'
        Properties.ListColumns = <
          item
            FieldName = 'apelido'
          end>
        Properties.ListSource = DSUsuarios
        TabOrder = 6
        Width = 282
      end
      object cxDBSpinEdit3: TcxDBSpinEdit
        Left = 808
        Top = 64
        DataBinding.DataField = 'estoqueinicial'
        DataBinding.DataSource = DSPecas
        Enabled = False
        Properties.ReadOnly = False
        TabOrder = 10
        Width = 121
      end
      object cxDBSpinEdit4: TcxDBSpinEdit
        Left = 808
        Top = 115
        DataBinding.DataField = 'estoqueatual'
        DataBinding.DataSource = DSPecas
        Enabled = False
        TabOrder = 11
        Width = 121
      end
      object cxDBSpinEdit5: TcxDBSpinEdit
        Left = 808
        Top = 168
        DataBinding.DataField = 'estoqueprevisto'
        DataBinding.DataSource = DSPecas
        Enabled = False
        TabOrder = 12
        Width = 121
      end
      object cxDBMemo1: TcxDBMemo
        Left = 16
        Top = 248
        DataBinding.DataField = 'obs'
        DataBinding.DataSource = DSPadrao
        TabOrder = 7
        Height = 89
        Width = 525
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1125
      ExplicitHeight = 434
      inherited cxGrid1: TcxGrid
        Width = 1119
        Height = 428
        ExplicitWidth = 1119
        ExplicitHeight = 428
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idajusteestoque: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idajusteestoque'
          end
          object cxGrid1DBTableView1idpecas: TcxGridDBColumn
            Caption = 'Pe'#231'a'
            DataBinding.FieldName = 'idpecas'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
          end
          object cxGrid1DBTableView1datajuste: TcxGridDBColumn
            Caption = 'Data'
            DataBinding.FieldName = 'datajuste'
            Width = 102
          end
          object cxGrid1DBTableView1maisoumenos: TcxGridDBColumn
            Caption = '(+)/(-)'
            DataBinding.FieldName = 'maisoumenos'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object cxGrid1DBTableView1qtde: TcxGridDBColumn
            Caption = 'Qtde'
            DataBinding.FieldName = 'qtde'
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
          object cxGrid1DBTableView1obs: TcxGridDBColumn
            Caption = 'OBS'
            DataBinding.FieldName = 'obs'
            Width = 250
          end
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = '&3 - Ajuste Estoque Filial'
      ImageIndex = 2
      object SpeedButton1: TSpeedButton
        Left = 984
        Top = 40
        Width = 23
        Height = 22
      end
      object cxGrid2: TcxGrid
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1119
        Height = 428
        Align = alClient
        BorderWidth = 10
        TabOrder = 0
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = 'Office2010Blue'
        object cxGridDBTableView2: TcxGridDBTableView
          OnKeyDown = cxGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          OnFocusedItemChanged = cxGridDBTableView2FocusedItemChanged
          DataController.DataSource = DSFilial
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
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados para mostrar'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView2idpecas: TcxGridDBColumn
            Caption = 'C'#243'digo Pe'#231'a'
            DataBinding.FieldName = 'idpecas'
            Options.Editing = False
          end
          object cxGridDBTableView2descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Options.Editing = False
          end
          object cxGridDBTableView2estoqueatual: TcxGridDBColumn
            Caption = 'Estoque Atual'
            DataBinding.FieldName = 'estoqueatual'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 164
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idajusteestoque'
    SQL.Strings = (
      'select * from ajusteestoque')
    object TPadraoidajusteestoque: TFDAutoIncField
      FieldName = 'idajusteestoque'
      Origin = 'idajusteestoque'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraoidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
    object TPadraodatajuste: TDateField
      FieldName = 'datajuste'
      Origin = 'datajuste'
      Required = True
    end
    object TPadraoobs: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'obs'
      Origin = 'obs'
      BlobType = ftMemo
    end
    object TPadraomaisoumenos: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'maisoumenos'
      Origin = 'maisoumenos'
      Size = 1
    end
    object TPadraoqtde: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtde'
    end
    object TPadraoidusuarios: TIntegerField
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
      Required = True
    end
    object TPadraoapelido2: TStringField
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
  inherited DSRPadrao: TfrxDBDataset
    Left = 944
    Top = 375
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
        object TPadraoidajusteestoque: TfrxMemoView
          Left = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataField = 'idajusteestoque'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idajusteestoque"]')
        end
        object TPadraoidpecas: TfrxMemoView
          Left = 56.692950000000010000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DataField = 'idpecas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idpecas"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 302.362400000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
          WordWrap = False
        end
        object TPadraodatajuste: TfrxMemoView
          Left = 600.945270000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'datajuste'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."datajuste"]')
        end
        object TPadraomaisoumenos: TfrxMemoView
          Left = 687.874460000000000000
          Width = 34.015770000000010000
          Height = 18.897650000000000000
          DataField = 'maisoumenos'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."maisoumenos"]')
          ParentFont = False
        end
        object TPadraoqtde: TfrxMemoView
          Left = 733.228820000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataField = 'qtde'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtde"]')
          ParentFont = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 786.142240000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'apelido'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."apelido"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoobs: TfrxMemoView
          Left = 891.969080000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          DataField = 'obs'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."obs"]')
          ParentFont = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Width = 1046.929810000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 61.252010000000000000
          Top = 1.000000000000000000
          Memo.UTF8W = (
            'Pe'#231'a')
        end
        inherited Line1: TfrxLineView
          Width = 1046.929133858268000000
        end
        object Memo1: TfrxMemoView
          Left = 302.362400000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
        end
        object Memo2: TfrxMemoView
          Left = 600.945270000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Data')
        end
        object Memo3: TfrxMemoView
          Left = 687.874460000000000000
          Width = 34.015770000000010000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Tipo')
        end
        object Memo14: TfrxMemoView
          Left = 733.228820000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 786.142240000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            'Usu'#225'rio')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 891.969080000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            'OBS')
          ParentFont = False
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
          Left = 996.016390000001900000
          Top = 49.133890000000010000
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo11: TfrxMemoView
          Width = 831.496600000000000000
          Memo.UTF8W = (
            'Lutha Ferramentas Especiais')
        end
        inherited Memo12: TfrxMemoView
          Width = 831.496600000000000000
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo13: TfrxMemoView
          Left = 935.543910000001900000
          Top = 49.133890000000010000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Picture2: TfrxPictureView
          Left = 958.221090000001900000
        end
        inherited Line5: TfrxLineView
          Width = 1046.929810000000000000
        end
      end
    end
  end
  inherited frxPDFExport1: TfrxPDFExport
    Left = 644
    Top = 163
  end
  inherited frxCSVExport1: TfrxCSVExport
    Left = 772
  end
  inherited frxSimpleTextExport1: TfrxSimpleTextExport
    Left = 653
    Top = 227
  end
  inherited Log: TFDQuery
    Left = 791
    Top = 317
  end
  inherited DSLog: TDataSource
    Left = 898
    Top = 363
  end
  object DSUsuarios: TDataSource
    AutoEdit = False
    DataSet = Usuarios
    Left = 562
    Top = 411
  end
  object Usuarios: TFDQuery
    Active = True
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from usuarios')
    Left = 487
    Top = 413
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
  object Pecas: TFDQuery
    BeforePost = TPadraoBeforePost
    AfterPost = TPadraoAfterPost
    AfterCancel = TPadraoAfterCancel
    BeforeDelete = TPadraoBeforeDelete
    AfterDelete = TPadraoAfterDelete
    OnNewRecord = TPadraoNewRecord
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evRecordCountMode, evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    FetchOptions.RecordCountMode = cmTotal
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from pecas')
    Left = 419
    Top = 360
    object Pecasidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object Pecasativo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ativo'
      Origin = 'ativo'
      Size = 1
    end
    object Pecasdescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
    object Pecasidunidades: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idunidades'
      Origin = 'idunidades'
      Size = 10
    end
    object Pecasdescricaodet: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'descricaodet'
      Origin = 'descricaodet'
      BlobType = ftMemo
    end
    object Pecasidmateriais: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmateriais'
      Origin = 'idmateriais'
    end
    object Pecasidpolegada: TStringField
      FieldName = 'idpolegada'
      Origin = 'idpolegada'
      Required = True
      Size = 8
    end
    object Pecascomprimento: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'comprimento'
      Origin = 'comprimento'
      Precision = 6
      Size = 3
    end
    object Pecastratamento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tratamento'
      Origin = 'tratamento'
      Size = 1
    end
    object Pecasimposto: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'imposto'
      Origin = 'imposto'
      Precision = 6
      Size = 2
    end
    object Pecaslucro: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'lucro'
      Origin = 'lucro'
      Precision = 6
      Size = 2
    end
    object Pecasvalortotal: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      Precision = 18
      Size = 2
    end
    object Pecasestoqueinicial: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueinicial'
      Origin = 'estoqueinicial'
    end
    object Pecasestoqueminimo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueminimo'
      Origin = 'estoqueminimo'
    end
    object Pecasqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
    end
    object Pecasqtdepedabertos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedabertos'
      Origin = 'qtdepedabertos'
    end
    object Pecasqtdeaproduzir: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
    end
    object Pecasqtdeaentregar: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaentregar'
      Origin = 'qtdeaentregar'
    end
    object Pecasqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
    end
    object Pecasqtdedescartada: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartada'
      Origin = 'qtdedescartada'
    end
    object Pecasestoqueprevisto: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueprevisto'
      Origin = 'estoqueprevisto'
    end
    object Pecasestoqueatual: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueatual'
      Origin = 'estoqueatual'
    end
    object Pecasdatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object Pecasdultvenda: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dultvenda'
      Origin = 'dultvenda'
    end
    object Pecasvlrultvenda: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlrultvenda'
      Origin = 'vlrultvenda'
      Precision = 18
      Size = 2
    end
    object Pecaspdfpeca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfpeca'
      Origin = 'pdfpeca'
      Size = 100
    end
    object Pecasidusuarios: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
    end
    object Pecastotalvendas: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'totalvendas'
      Origin = 'totalvendas'
      Precision = 18
      Size = 2
    end
  end
  object DSPecas: TDataSource
    AutoEdit = False
    DataSet = Pecas
    OnStateChange = DSPadraoStateChange
    OnDataChange = DSPadraoDataChange
    Left = 676
    Top = 409
  end
  object DSFilial: TDataSource
    DataSet = Filial
    Left = 282
    Top = 379
  end
  object Filial: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estoquefilial'
      'order by idpecas')
    Left = 207
    Top = 381
    object Filialidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object Filialdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 50
    end
    object Filialestoqueatual: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueatual'
      Origin = 'estoqueatual'
    end
  end
end
