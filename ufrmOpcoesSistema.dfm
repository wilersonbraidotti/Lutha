inherited frmOpcoesSistema: TfrmOpcoesSistema
  Caption = 'Cadastro de Op'#231#245'es do Sistema'
  ClientHeight = 498
  ClientWidth = 967
  ExplicitWidth = 983
  ExplicitHeight = 537
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 967
    ExplicitWidth = 967
  end
  inherited PageControl1: TPageControl
    Width = 967
    Height = 435
    ActivePage = TabSheet1
    ExplicitWidth = 967
    ExplicitHeight = 435
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 959
      ExplicitHeight = 399
      object Label1: TLabel [0]
        Left = 42
        Top = 21
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 42
        Top = 96
        Width = 62
        Height = 18
        Caption = 'Descri'#231#227'o'
        FocusControl = cxDBTextEdit1
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 42
        Top = 45
        DataBinding.DataField = 'idopcoesdeacesso'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 42
        Top = 120
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 487
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 959
      ExplicitHeight = 399
      inherited cxGrid1: TcxGrid
        Width = 953
        Height = 393
        ExplicitWidth = 953
        ExplicitHeight = 393
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idopcoesdeacesso: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idopcoesdeacesso'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Width = 520
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idopcoesdeacesso'
    SQL.Strings = (
      'select * from opcoesdeacesso'
      'order by descricao')
    object TPadraoidopcoesdeacesso: TFDAutoIncField
      FieldName = 'idopcoesdeacesso'
      Origin = 'idopcoesdeacesso'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 40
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
        object TPadraoidopcoesdeacesso: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idopcoesdeacesso'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idopcoesdeacesso"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 230.551330000000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Width = 102.047310000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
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
end
