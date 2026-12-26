inherited frmCidades: TfrmCidades
  Caption = 'Cadastro de Cidades'
  ClientHeight = 526
  ClientWidth = 993
  ExplicitWidth = 1009
  ExplicitHeight = 565
  PixelsPerInch = 96
  TextHeight = 14
  inherited Panel1: TPanel
    Width = 993
    ExplicitWidth = 993
  end
  inherited PageControl1: TPageControl
    Width = 993
    Height = 463
    ActivePage = TabSheet1
    ExplicitWidth = 993
    ExplicitHeight = 463
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 4
      ExplicitWidth = 985
      ExplicitHeight = 427
      object Label1: TLabel [0]
        Left = 113
        Top = 34
        Width = 48
        Height = 18
        Caption = 'C'#243'digo:'
        FocusControl = cxDBSpinEdit1
      end
      object Label2: TLabel [1]
        Left = 43
        Top = 86
        Width = 113
        Height = 18
        Caption = 'Nome da Cidade:'
        FocusControl = cxDBTextEdit1
      end
      object Label3: TLabel [2]
        Left = 112
        Top = 138
        Width = 49
        Height = 18
        Caption = 'Estado:'
      end
      object Label4: TLabel [3]
        Left = 94
        Top = 198
        Width = 68
        Height = 18
        Caption = 'C'#243'd IBGE:'
        FocusControl = cxDBSpinEdit2
      end
      object Label5: TLabel [4]
        Left = 83
        Top = 267
        Width = 76
        Height = 18
        Caption = 'C'#243'd IBGE7:'
        FocusControl = cxDBSpinEdit3
      end
      inherited cxDBTextEdit4: TcxDBTextEdit
        Left = 966
        Top = 31
        TabOrder = 5
        ExplicitLeft = 966
        ExplicitTop = 31
        ExplicitHeight = 26
      end
      inherited cxDBLookupComboBox2: TcxDBLookupComboBox
        Left = 803
        Top = 31
        TabOrder = 6
        ExplicitLeft = 803
        ExplicitTop = 31
        ExplicitHeight = 26
      end
      object cxDBSpinEdit1: TcxDBSpinEdit
        Left = 171
        Top = 31
        DataBinding.DataField = 'idcidades'
        DataBinding.DataSource = DSPadrao
        Enabled = False
        TabOrder = 0
        Width = 131
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Tag = -1
        Left = 171
        Top = 83
        DataBinding.DataField = 'nomecidade'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        TabOrder = 1
        Width = 274
      end
      object cxDBSpinEdit2: TcxDBSpinEdit
        Left = 171
        Top = 195
        DataBinding.DataField = 'ibge'
        DataBinding.DataSource = DSPadrao
        TabOrder = 3
        Width = 131
      end
      object cxDBSpinEdit3: TcxDBSpinEdit
        Left = 171
        Top = 264
        DataBinding.DataField = 'ibge7'
        DataBinding.DataSource = DSPadrao
        TabOrder = 4
        Width = 131
      end
      object cxDBLookupComboBox1: TcxDBLookupComboBox
        Left = 171
        Top = 135
        DataBinding.DataField = 'idestados'
        DataBinding.DataSource = DSPadrao
        Properties.CharCase = ecUpperCase
        Properties.KeyFieldNames = 'idestados'
        Properties.ListColumns = <
          item
            FieldName = 'descricao'
          end>
        Properties.ListSource = DSEstados
        TabOrder = 2
        Width = 274
      end
    end
    inherited TabSheet2: TTabSheet
      ExplicitWidth = 985
      ExplicitHeight = 427
      inherited cxGrid1: TcxGrid
        Width = 979
        Height = 421
        ExplicitWidth = 979
        ExplicitHeight = 421
        inherited cxGrid1DBTableView1: TcxGridDBTableView
          object cxGrid1DBTableView1idcidades: TcxGridDBColumn
            Caption = 'C'#243'digo'
            DataBinding.FieldName = 'idcidades'
          end
          object cxGrid1DBTableView1nomecidade: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nomecidade'
          end
          object cxGrid1DBTableView1idestados: TcxGridDBColumn
            Caption = 'Estado'
            DataBinding.FieldName = 'idestados'
            Width = 71
          end
          object cxGrid1DBTableView1ibge: TcxGridDBColumn
            Caption = 'IBGE'
            DataBinding.FieldName = 'ibge'
            Width = 89
          end
          object cxGrid1DBTableView1ibge7: TcxGridDBColumn
            Caption = 'IBGE7'
            DataBinding.FieldName = 'ibge7'
          end
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    Indexes = <
      item
        Active = True
      end>
    UpdateOptions.AutoIncFields = 'idcidades'
    SQL.Strings = (
      'select * from cidades'
      '')
    object TPadraoidcidades: TFDAutoIncField
      FieldName = 'idcidades'
      Origin = 'idcidades'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraonomecidade: TStringField
      FieldName = 'nomecidade'
      Origin = 'nomecidade'
      Required = True
      Size = 40
    end
    object TPadraoidestados: TStringField
      FieldName = 'idestados'
      Origin = 'idestados'
      Required = True
      Size = 2
    end
    object TPadraoibge: TIntegerField
      FieldName = 'ibge'
      Origin = 'ibge'
      Required = True
    end
    object TPadraoibge7: TIntegerField
      FieldName = 'ibge7'
      Origin = 'ibge7'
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
        object TPadraoidcidades: TfrxMemoView
          Left = 2.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idcidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idcidades"]')
        end
        object TPadraonomecidade: TfrxMemoView
          Left = 55.472480000000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          DataField = 'nomecidade'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nomecidade"]')
        end
        object TPadraoidestados: TfrxMemoView
          Left = 408.189240000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'idestados'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Tahoma'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."idestados"]')
          ParentFont = False
        end
        object TPadraoibge: TfrxMemoView
          Left = 510.236550000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'ibge'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."ibge"]')
        end
        object TPadraoibge7: TfrxMemoView
          Left = 619.842920000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'ibge7'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."ibge7"]')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Left = 55.472480000000000000
          Top = 1.000000000000000000
          Memo.UTF8W = (
            'Cidade')
        end
        object Memo1: TfrxMemoView
          Left = 408.189240000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Estado')
        end
        object Memo2: TfrxMemoView
          Left = 510.236550000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'IBGE')
        end
        object Memo3: TfrxMemoView
          Left = 619.842920000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'IBGE7')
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
  object Estados: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from estados')
    Left = 567
    Top = 421
    object Estadosidestados: TStringField
      FieldName = 'idestados'
      Origin = 'idestados'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object Estadosdescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 25
    end
    object Estadosregiao: TStringField
      FieldName = 'regiao'
      Origin = 'regiao'
      Required = True
      Size = 35
    end
    object Estadosibge: TIntegerField
      FieldName = 'ibge'
      Origin = 'ibge'
      Required = True
    end
  end
  object DSEstados: TDataSource
    AutoEdit = False
    DataSet = Estados
    Left = 626
    Top = 419
  end
end
