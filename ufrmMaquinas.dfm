inherited frmMaquinas: TfrmMaquinas
  Caption = 'Cadastro de Maquinas'
  ClientHeight = 409
  ClientWidth = 828
  ExplicitWidth = 844
  ExplicitHeight = 448
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 828
    ExplicitWidth = 120
  end
  inherited PageControl1: TPageControl
    Width = 828
    Height = 346
    ActivePage = TabSheet1
    ExplicitWidth = 120
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 820
      ExplicitHeight = 310
      object Label1: TLabel [0]
        Left = 48
        Top = 48
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 48
        Top = 114
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 48
        Top = 179
        Width = 68
        Height = 18
        Caption = 'Valor Hora'
        FocusControl = cxDBCurrencyEdit1
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 48
        Top = 72
        DataBinding.DataField = 'idmaquinas'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 48
        Top = 136
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 273
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 48
        Top = 200
        DataBinding.DataField = 'valorhora'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 112
      ExplicitHeight = 428
      inherited cxGrid1: TcxGrid
        Width = 814
        Height = 304
        ExplicitWidth = 106
        ExplicitHeight = 422
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idmaquinas: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idmaquinas'
          end
          object cxGrid1DBTableView1nome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
          end
          object cxGrid1DBTableView1valorhora: TcxGridDBColumn
            Caption = 'Valor Hora'
            DataBinding.FieldName = 'valorhora'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = 'R$ ,0.00;-R$ ,0.00'
            HeaderAlignmentHorz = taRightJustify
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idmaquinas'
    SQL.Strings = (
      'select * from maquinas')
    object TPadraoidmaquinas: TFDAutoIncField
      FieldName = 'idmaquinas'
      Origin = 'idmaquinas'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraonome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 35
    end
    object TPadraovalorhora: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valorhora'
      Origin = 'valorhora'
      Precision = 18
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
        object TPadraoidmaquinas: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idmaquinas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."idmaquinas"]')
          ParentFont = False
        end
        object TPadraonome: TfrxMemoView
          Left = 230.551330000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          DataField = 'nome'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."nome"]')
          ParentFont = False
        end
        object TPadraovalorhora: TfrxMemoView
          Left = 540.472790000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'valorhora'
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
            '[TPadrao."valorhora"]')
          ParentFont = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Width = 83.149660000000000000
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Memo.UTF8W = (
            'Nome')
        end
        object Memo1: TfrxMemoView
          Left = 540.472790000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Hora')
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
        inherited Line4: TfrxLineView
          Top = 26.015769999999980000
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
end
