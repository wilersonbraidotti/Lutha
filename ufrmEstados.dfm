inherited frmEstados: TfrmEstados
  Caption = 'Cadastro de Estados'
  ClientHeight = 446
  ClientWidth = 970
  ExplicitLeft = 8
  ExplicitTop = 8
  ExplicitWidth = 986
  ExplicitHeight = 485
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 970
    ExplicitWidth = 970
  end
  inherited PageControl1: TPageControl
    Width = 970
    Height = 383
    ActivePage = TabSheet1
    ExplicitWidth = 970
    ExplicitHeight = 383
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 962
      ExplicitHeight = 347
      object Label1: TLabel [0]
        Left = 122
        Top = 40
        Width = 49
        Height = 18
        Caption = 'Estado:'
        FocusControl = cxDBTextEdit1
      end
      object Label2: TLabel [1]
        Left = 104
        Top = 88
        Width = 67
        Height = 18
        Caption = 'Descri'#231#227'o:'
        FocusControl = cxDBTextEdit2
      end
      object Label3: TLabel [2]
        Left = 123
        Top = 144
        Width = 48
        Height = 18
        Caption = 'Regi'#227'o:'
        FocusControl = cxDBTextEdit3
      end
      object Label4: TLabel [3]
        Left = 133
        Top = 203
        Width = 38
        Height = 18
        Caption = 'IBGE:'
        FocusControl = cxDBSpinEdit1
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 177
        Top = 37
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 42
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 177
        Top = 85
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 272
      end
      object cxDBTextEdit3: TcxDBTextEdit
        Left = 177
        Top = 141
        DataBinding.DataField = 'regiao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 4
        Width = 272
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 177
        Top = 200
        DataBinding.DataField = 'ibge'
        DataBinding.DataSource = DSPadrao
        TabOrder = 5
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitWidth = 962
      ExplicitHeight = 347
      inherited cxGrid1: TcxGrid
        Width = 956
        Height = 341
        ExplicitWidth = 956
        ExplicitHeight = 341
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idestados'
            Width = 75
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
          end
          object cxGrid1DBTableView1regiao: TcxGridDBColumn
            Caption = 'Regi'#227'o'
            DataBinding.FieldName = 'regiao'
          end
          object cxGrid1DBTableView1ibge: TcxGridDBColumn
            Caption = 'IBGE'
            DataBinding.FieldName = 'ibge'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    IndexFieldNames = 'idestados'
    SQL.Strings = (
      'select * from estados')
    object TPadraoidestados: TStringField
      FieldName = 'idestados'
      Origin = 'idestados'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 25
    end
    object TPadraoregiao: TStringField
      FieldName = 'regiao'
      Origin = 'regiao'
      Required = True
      Size = 35
    end
    object TPadraoibge: TIntegerField
      FieldName = 'ibge'
      Origin = 'ibge'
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
        object TPadraoidestados: TfrxMemoView
          Left = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idestados'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idestados"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 128.504020000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
        object TPadraoregiao: TfrxMemoView
          Left = 340.157700000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          DataField = 'regiao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."regiao"]')
        end
        object TPadraoibge: TfrxMemoView
          Left = 631.181510000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'ibge'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."ibge"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 128.504020000000000000
          Width = 60.472480000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o'
            '')
        end
        object Memo1: TfrxMemoView
          Left = 343.937230000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Regi'#227'o')
        end
        object Memo2: TfrxMemoView
          Left = 631.181510000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'IBGE')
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
