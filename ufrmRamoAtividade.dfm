inherited frmRamoAtividade: TfrmRamoAtividade
  Caption = 'Cadastro de Ramo de Atividade'
  ExplicitWidth = 1382
  ExplicitHeight = 594
  PixelsPerInch = 96
  TextHeight = 14
  inherited PageControl1: TPageControl
    ActivePage = TabSheet1
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      object Label1: TLabel [0]
        Left = 120
        Top = 40
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 120
        Top = 114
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
        Left = 120
        Top = 64
        DataBinding.DataField = 'idramoatividade'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 120
        Top = 136
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 366
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      inherited cxGrid1: TcxGrid
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idramoatividade: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idramoatividade'
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idramoatividade'
    SQL.Strings = (
      'select * from ramoatividade')
    object TPadraoidramoatividade: TFDAutoIncField
      FieldName = 'idramoatividade'
      Origin = 'idramoatividade'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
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
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        object TPadraoidramoatividade: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idramoatividade'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idramoatividade"]')
        end
        object TPadraodescricao: TfrxMemoView
          Left = 230.551330000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Top = 124.724490000000000000
        Width = 718.110700000000000000
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 230.551330000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
        end
        inherited Line1: TfrxLineView
          Top = 22.677180000000000000
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 291.023810000000000000
        Width = 718.110700000000000000
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
        inherited Line3: TfrxLineView
          Top = 0.236240000000009300
        end
        inherited Line4: TfrxLineView
          Top = 26.015769999999970000
        end
      end
      inherited PageHeader1: TfrxPageHeader
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        inherited Memo8: TfrxMemoView
          Top = 11.338590000000000000
          Memo.UTF8W = (
            '[Date]')
        end
        inherited Memo9: TfrxMemoView
          Top = 34.015770000000010000
          Memo.UTF8W = (
            '[Time]')
        end
        inherited Memo10: TfrxMemoView
          Top = 49.133889999999990000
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
          Top = 49.133889999999990000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Line5: TfrxLineView
          Top = 71.811070000000000000
        end
      end
    end
  end
end
