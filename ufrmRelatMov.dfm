inherited frmRelatMov: TfrmRelatMov
  Caption = 'Relat'#243'rio de Movimento'
  ClientHeight = 441
  ClientWidth = 1004
  ExplicitWidth = 1020
  ExplicitHeight = 480
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    Width = 1004
    Height = 441
    ExplicitWidth = 120
    ExplicitHeight = 0
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 112
      inherited Grid: TcxGrid
        Width = 990
        Height = 241
        ExplicitWidth = 106
      end
      inherited GroupBox1: TGroupBox
        Width = 996
        ExplicitWidth = 112
        inherited DataI: TcxDateEdit
          ExplicitHeight = 26
        end
        inherited DataF: TcxDateEdit
          ExplicitHeight = 26
        end
        inherited cxLookupComboBox2: TcxLookupComboBox
          Properties.KeyFieldNames = 'idclientes'
          Properties.ListColumns = <
            item
              FieldName = 'razaosocial'
            end>
          TabOrder = 9
          ExplicitHeight = 26
        end
        inherited cxCheckBox2: TcxCheckBox
          TabOrder = 8
          ExplicitHeight = 26
        end
        inherited cxCheckBox3: TcxCheckBox
          Caption = 'Funcionario'
          TabOrder = 10
          ExplicitHeight = 26
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idfuncionarios'
          Properties.ListColumns = <
            item
              FieldName = 'apelido'
            end>
          TabOrder = 11
          ExplicitHeight = 26
        end
        inherited GeraRelat: TcxButton
          TabOrder = 12
        end
        inherited TipoRelatorio: TcxComboBox
          ExplicitHeight = 26
        end
        inherited FecharJanela: TcxButton
          TabOrder = 13
        end
        inherited EscolheOrdem: TcxComboBox
          ExplicitHeight = 26
        end
        inherited OrdemASC: TRadioButton
          TabOrder = 14
        end
        inherited OrdemDESC: TRadioButton
          TabOrder = 15
        end
        object cxCheckBox1: TcxCheckBox
          Left = 3
          Top = 75
          Caption = 'Maquina'
          TabOrder = 6
          OnClick = cxCheckBox1Click
          Width = 86
        end
        object cxLookupComboBox1: TcxLookupComboBox
          Left = 138
          Top = 75
          Properties.CaseSensitiveSearch = True
          Properties.CharCase = ecUpperCase
          Properties.ClearKey = 46
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsFixedList
          Properties.DropDownRows = 15
          Properties.DropDownWidth = 411
          Properties.ImmediateDropDownWhenActivated = True
          Properties.ImmediatePost = True
          Properties.KeyFieldNames = 'idmaquinas'
          Properties.ListColumns = <
            item
              FieldName = 'nome'
            end>
          Properties.ListOptions.CaseInsensitive = True
          Properties.ListOptions.SyncMode = True
          Properties.ListSource = DSMaq
          TabOrder = 7
          Visible = False
          Width = 634
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      
        'SELECT m.*, m1.nome nomemaquina, f.apelido funcionario, u.apelid' +
        'o apelido,'
      
        '       p.idpecas, p.descricao,p.dataentregue,p.dataprevista, p.i' +
        'dclientes,'
      
        '       c.razaosocial,p.qtdeaproduzir, p.qtdepedido, p.qtdeproduz' +
        'ida, p.qtdeentregue'#10
      
        'from movimento m, maquinas m1, funcionarios f, usuarios u, pedid' +
        'ositens p, clientes c'#10
      'where m1.idmaquinas = m.idmaquinas'
      #10'and m.idfuncionarios = f.idfuncionarios'
      #10'and m.idusuarios = u.idusuarios'#10
      'and m.idordemservico = p.idordemservico'
      #10'and p.idclientes = c.idclientes')
    object TPadraoidordemservico: TIntegerField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object TPadraoetapa: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'etapa'
      Origin = 'etapa'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object TPadraoidmaquinas: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmaquinas'
      Origin = 'idmaquinas'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object TPadraonomemaquina: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nomemaquina'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 35
    end
    object TPadraodata: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'data'
      Origin = '`data`'
    end
    object TPadraohorainicial: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'horainicial'
      Origin = 'horainicial'
    end
    object TPadraohorafinal: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'horafinal'
      Origin = 'horafinal'
    end
    object TPadraotempoprevisto: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'tempoprevisto'
      Origin = 'tempoprevisto'
    end
    object TPadraotemporealizado: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'temporealizado'
      Origin = 'temporealizado'
    end
    object TPadraodiferenca: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'diferenca'
      Origin = 'diferenca'
    end
    object TPadraoidfuncionarios: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idfuncionarios'
      Origin = 'idfuncionarios'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object TPadraofuncionario: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'funcionario'
      Origin = 'apelido'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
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
    object TPadraoapelido: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'apelido'
      Origin = 'apelido'
      ProviderFlags = []
      ReadOnly = True
      Size = 25
    end
    object TPadraoidpecas: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object TPadraodescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraodataentregue: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dataentregue'
      Origin = 'dataentregue'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraodataprevista: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dataprevista'
      Origin = 'dataprevista'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoidclientes: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idclientes'
      Origin = 'idclientes'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraorazaosocial: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoqtdeaproduzir: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdepedido: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedido'
      Origin = 'qtdepedido'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
      ProviderFlags = []
      ReadOnly = True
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
        Height = 109.606370000000000000
        object TPadraoidclientes: TfrxMemoView
          Left = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Cliente: [TPadrao."idclientes"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 79.370130000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaproduzir: TfrxMemoView
          Left = 374.173469999999800000
          Width = 86.929190000000010000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'A Produzir: [TPadrao."qtdeaproduzir"]')
          WordWrap = False
        end
        object TPadraoqtdepedido: TfrxMemoView
          Left = 464.882189999999900000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Pedido: [TPadrao."qtdepedido"]')
          WordWrap = False
        end
        object TPadraoqtdeproduzida: TfrxMemoView
          Left = 548.031850000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Produzida: [TPadrao."qtdeproduzida"]')
          WordWrap = False
        end
        object TPadraoqtdeentregue: TfrxMemoView
          Left = 634.961040000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Entregue: [TPadrao."qtdeentregue"]')
          WordWrap = False
        end
        object TPadraoidpecas: TfrxMemoView
          Left = 3.779530000000000000
          Top = 19.897650000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Pe'#231'a: [TPadrao."idpecas"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodescricao: TfrxMemoView
          Left = 173.858380000000000000
          Top = 20.677179999999990000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodataprevista: TfrxMemoView
          Left = 442.205010000000000000
          Top = 19.897650000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Dt.Prevista: [TPadrao."dataprevista"]')
          WordWrap = False
        end
        object TPadraodataentregue: TfrxMemoView
          Left = 581.047620000000100000
          Top = 19.897650000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Dt.Entregue: [TPadrao."dataentregue"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraofuncionario: TfrxMemoView
          Left = 3.779530000000000000
          Top = 40.574829999999990000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Funcion'#225'rio: [TPadrao."funcionario"]')
          WordWrap = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 302.362400000000000000
          Top = 40.574829999999990000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Usu'#225'rio: [TPadrao."apelido"]')
        end
        object TPadraoqtde: TfrxMemoView
          Left = 517.795610000000000000
          Top = 40.574829999999990000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Quantidade: [TPadrao."qtde"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidordemservico: TfrxMemoView
          Left = 3.779530000000000000
          Top = 61.252009999999970000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'OS: [TPadrao."idordemservico"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoetapa: TfrxMemoView
          Left = 86.929190000000010000
          Top = 61.252009999999970000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Etapa: [TPadrao."etapa"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraonomemaquina: TfrxMemoView
          Left = 162.519790000000000000
          Top = 61.252009999999970000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Maquina: [TPadrao."nomemaquina"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodata: TfrxMemoView
          Left = 517.795610000000000000
          Top = 61.252009999999970000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data: [TPadrao."data"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraohorainicial: TfrxMemoView
          Left = 3.779530000000000000
          Top = 82.929190000000010000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hora Inicial: [TPadrao."horainicial"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraohorafinal: TfrxMemoView
          Left = 124.724490000000000000
          Top = 82.929190000000010000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hora Final: [TPadrao."horafinal"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraotempoprevisto: TfrxMemoView
          Left = 238.110390000000000000
          Top = 82.929190000000010000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Previsto: [TPadrao."tempoprevisto"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraotemporealizado: TfrxMemoView
          Left = 359.055350000000000000
          Top = 82.929190000000010000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Realizado: [TPadrao."temporealizado"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodiferenca: TfrxMemoView
          Left = 483.779840000000000000
          Top = 82.929190000000010000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Diferen'#231'a: [TPadrao."diferenca"]')
          ParentFont = False
          WordWrap = False
        end
        object Line2: TfrxLineView
          Left = 2.779530000000000000
          Top = 105.826840000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Visible = False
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
        Top = 377.953000000000000000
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
        inherited Periodo: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  inherited Fornec: TFDQuery
    SQL.Strings = (
      'select * from funcionarios'
      'order by apelido')
  end
  inherited Relatorio2: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao2
        DataSetName = 'TPadrao2'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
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
        inherited Periodo: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  inherited Relatorio3: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao3
        DataSetName = 'TPadrao3'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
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
        inherited Periodo: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  inherited Relatorio4: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao4
        DataSetName = 'TPadrao4'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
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
        inherited Periodo: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  inherited Relatorio5: TfrxReport
    Datasets = <
      item
        DataSet = DSRPadrao5
        DataSetName = 'TPadrao5'
      end>
    Variables = <>
    Style = <>
    inherited Page1: TfrxReportPage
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
        inherited Periodo: TfrxMemoView
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  object DSMaq: TDataSource
    AutoEdit = False
    DataSet = Maq
    OnStateChange = DSPadraoStateChange
    Left = 193
    Top = 376
  end
  object Maq: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from maquinas'
      'order by nome'
      '')
    Left = 251
    Top = 375
    object Maqidmaquinas: TFDAutoIncField
      FieldName = 'idmaquinas'
      Origin = 'idmaquinas'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Maqnome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 35
    end
    object Maqvalorhora: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valorhora'
      Origin = 'valorhora'
      Precision = 18
      Size = 2
    end
  end
end
