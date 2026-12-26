inherited frmEstadoCivil: TfrmEstadoCivil
  Caption = 'Cadastro de Estado Civil'
  ExplicitWidth = 1382
  ExplicitHeight = 594
  PixelsPerInch = 96
  TextHeight = 14
  inherited PageControl1: TPageControl
    ActivePage = TabSheet1
    ExplicitTop = 64
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      object Label1: TLabel [0]
        Left = 72
        Top = 40
        Width = 43
        Height = 18
        Caption = 'C'#243'digo'
        FocusControl = cxDBTextEdit1
      end
      object Label2: TLabel [1]
        Left = 72
        Top = 112
        Width = 39
        Height = 18
        Caption = 'Nome'
        FocusControl = cxDBTextEdit2
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        ExplicitHeight = 26
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 72
        Top = 64
        DataBinding.DataField = 'idestadocivil'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 2
        Width = 121
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 72
        Top = 136
        DataBinding.DataField = 'descricao'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 3
        Width = 249
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 1358
      ExplicitHeight = 456
      inherited cxGrid1: TcxGrid
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idestadocivil: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idestadocivil'
            Width = 82
          end
          object cxGrid1DBTableView1descricao: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'descricao'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'select * from estadocivil'
      'order by idestadocivil')
    object TPadraoidestadocivil: TStringField
      FieldName = 'idestadocivil'
      Origin = 'idestadocivil'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 1
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 25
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
        object TPadraoidestadocivil: TfrxMemoView
          Left = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idestadocivil'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."idestadocivil"]')
          ParentFont = False
        end
        object TPadraodescricao: TfrxMemoView
          Left = 230.551330000000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
          ParentFont = False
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
        inherited Line3: TfrxLineView
          Top = 0.236240000000009300
        end
        inherited Line4: TfrxLineView
          Top = 26.015769999999970000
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
