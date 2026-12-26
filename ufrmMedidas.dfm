inherited frmMedidas: TfrmMedidas
  Caption = 'Cadastro de Medidas'
  ClientHeight = 432
  ClientWidth = 769
  ExplicitWidth = 785
  ExplicitHeight = 471
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 769
    ExplicitWidth = 120
  end
  inherited PageControl1: TPageControl
    Width = 769
    Height = 369
    ActivePage = TabSheet1
    ExplicitWidth = 120
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 112
      ExplicitHeight = 428
      object Label1: TLabel [0]
        Left = 40
        Top = 40
        Width = 58
        Height = 18
        Caption = 'Polegada'
        FocusControl = cxDBTextEdit1
      end
      object Label2: TLabel [1]
        Left = 40
        Top = 106
        Width = 24
        Height = 18
        Caption = 'MM'
        FocusControl = cxDBCurrencyEdit1
      end
      object Label3: TLabel [2]
        Left = 40
        Top = 171
        Width = 31
        Height = 18
        Caption = 'Peso'
        FocusControl = cxDBCurrencyEdit2
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 40
        Top = 64
        DataBinding.DataField = 'idpolegada'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 121
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 40
        Top = 128
        DataBinding.DataField = 'mm'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 121
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 40
        Top = 192
        DataBinding.DataField = 'peso'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      inherited cxGrid1: TcxGrid
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idpolegada: TcxGridDBColumn
            Caption = 'Polegada'
            DataBinding.FieldName = 'idpolegada'
            Width = 87
          end
          object cxGrid1DBTableView1mm: TcxGridDBColumn
            Caption = 'MM'
            DataBinding.FieldName = 'mm'
            Width = 87
          end
          object cxGrid1DBTableView1peso: TcxGridDBColumn
            Caption = 'Peso'
            DataBinding.FieldName = 'peso'
            Width = 89
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from medidas')
    object TPadraoidpolegada: TStringField
      FieldName = 'idpolegada'
      Origin = 'idpolegada'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 8
    end
    object TPadraomm: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'mm'
      Origin = 'mm'
      Precision = 8
      Size = 2
    end
    object TPadraopeso: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'peso'
      Origin = 'peso'
      Precision = 8
      Size = 2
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
        object TPadraoidpolegada: TfrxMemoView
          Left = 151.181200000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'idpolegada'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idpolegada"]')
        end
        object TPadraomm: TfrxMemoView
          Left = 313.700990000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'mm'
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
            '[TPadrao."mm"]')
          ParentFont = False
        end
        object TPadraopeso: TfrxMemoView
          Left = 483.779840000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'peso'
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
            '[TPadrao."peso"]')
          ParentFont = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Left = 149.960730000000000000
          Top = 1.779529999999994000
          Width = 68.031540000000010000
          Memo.UTF8W = (
            'Polegada')
        end
        inherited Memo5: TfrxMemoView
          Left = 313.700990000000000000
          Width = 71.811070000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'MM')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 483.779840000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Peso')
          ParentFont = False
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
end
