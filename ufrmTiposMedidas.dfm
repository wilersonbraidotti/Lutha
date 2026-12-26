inherited frmTiposMedidas: TfrmTiposMedidas
  Caption = 'Cadastro de Tipos Medidas'
  ClientHeight = 422
  ClientWidth = 826
  ExplicitWidth = 842
  ExplicitHeight = 461
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 826
    ExplicitWidth = 120
  end
  inherited PageControl1: TPageControl
    Width = 826
    Height = 359
    ActivePage = TabSheet1
    ExplicitWidth = 120
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 112
      ExplicitHeight = 428
      object Label1: TLabel [0]
        Left = 104
        Top = 32
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 104
        Top = 96
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 104
        Top = 168
        Width = 49
        Height = 18
        Caption = 'Simbolo'
        FocusControl = cxDBTextEdit2
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 104
        Top = 52
        DataBinding.DataField = 'idtipomedidas'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 104
        Top = 118
        DataBinding.DataField = 'nome'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 288
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 104
        Top = 192
        DataBinding.DataField = 'simbolo'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 121
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 818
      ExplicitHeight = 323
      inherited cxGrid1: TcxGrid
        Width = 812
        Height = 317
        ExplicitWidth = 812
        ExplicitHeight = 317
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idtipomedidas: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idtipomedidas'
            Width = 100
          end
          object cxGrid1DBTableView1nome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
            Width = 253
          end
          object cxGrid1DBTableView1simbolo: TcxGridDBColumn
            Caption = 'S'#237'mbolo'
            DataBinding.FieldName = 'simbolo'
            Width = 81
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    UpdateOptions.AutoIncFields = 'idtipomedidas'
    SQL.Strings = (
      'select * from tipomedidas')
    object TPadraoidtipomedidas: TFDAutoIncField
      FieldName = 'idtipomedidas'
      Origin = 'idtipomedidas'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraonome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
    end
    object TPadraosimbolo: TStringField
      FieldName = 'simbolo'
      Origin = 'simbolo'
      Required = True
      Size = 1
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
        object TPadraoidtipomedidas: TfrxMemoView
          Left = 3.779530000000000000
          Top = 1.779529999999994000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'idtipomedidas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idtipomedidas"]')
        end
        object TPadraonome: TfrxMemoView
          Left = 230.551330000000000000
          Top = 1.779529999999994000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DataField = 'nome'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nome"]')
        end
        object TPadraosimbolo: TfrxMemoView
          Left = 449.764070000000000000
          Top = 1.000000000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          DataField = 'simbolo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."simbolo"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Memo.UTF8W = (
            'Nome')
        end
        object Memo1: TfrxMemoView
          Left = 445.984540000000000000
          Top = 1.000000000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Simbolo')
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
