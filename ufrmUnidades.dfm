inherited frmUnidades: TfrmUnidades
  Caption = 'Cadastro de Unidades'
  ClientHeight = 402
  ClientWidth = 952
  ExplicitWidth = 968
  ExplicitHeight = 441
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 952
    ExplicitWidth = 120
  end
  inherited PageControl1: TPageControl
    Width = 952
    Height = 339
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
        Width = 52
        Height = 18
        Caption = 'Unidade'
        FocusControl = cxDBTextEdit1
      end
      object Label2: TLabel [1]
        Left = 40
        Top = 104
        Width = 62
        Height = 18
        Caption = 'Descri'#231#227'o'
        FocusControl = cxDBTextEdit2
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
        DataBinding.DataField = 'idunidades'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 40
        Top = 128
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 313
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 944
      ExplicitHeight = 303
      inherited cxGrid1: TcxGrid
        Width = 938
        Height = 297
        ExplicitWidth = 938
        ExplicitHeight = 297
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idunidades: TcxGridDBColumn
            Caption = 'Unidade'
            DataBinding.FieldName = 'idunidades'
            Width = 97
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Width = 233
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from unidades'
      'order by idunidades')
    object TPadraoidunidades: TStringField
      FieldName = 'idunidades'
      Origin = 'idunidades'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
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
        object TPadraoidunidades: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idunidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idunidades"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 230.551330000000000000
          Width = 219.212740000000000000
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
            'Unidade')
        end
        inherited Memo5: TfrxMemoView
          Width = 79.370130000000000000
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
