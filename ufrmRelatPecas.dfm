inherited frmRelatPecas: TfrmRelatPecas
  Caption = 'Relat'#243'rio de Pecas'
  ClientHeight = 515
  ClientWidth = 975
  ExplicitWidth = 991
  ExplicitHeight = 554
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    Width = 975
    Height = 515
    ExplicitWidth = 951
    ExplicitHeight = 472
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 943
      ExplicitHeight = 441
      inherited Grid: TcxGrid
        Width = 961
        Height = 315
        ExplicitWidth = 937
        ExplicitHeight = 272
      end
      inherited GroupBox1: TGroupBox
        Width = 967
        ExplicitWidth = 943
        inherited Label2: TLabel
          Left = 782
          Width = 63
          Caption = 'Cadastro:'
          ExplicitLeft = 782
          ExplicitWidth = 63
        end
        inherited DataI: TcxDateEdit
          ExplicitHeight = 26
        end
        inherited DataF: TcxDateEdit
          ExplicitHeight = 26
        end
        inherited cxLookupComboBox2: TcxLookupComboBox
          Properties.KeyFieldNames = 'idmateriais'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
          ExplicitHeight = 26
        end
        inherited cxCheckBox2: TcxCheckBox
          Caption = 'Material'
          ExplicitWidth = 86
          ExplicitHeight = 26
          Width = 86
        end
        inherited cxCheckBox3: TcxCheckBox
          Caption = 'Medida'
          ExplicitHeight = 26
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idpolegada'
          Properties.ListColumns = <
            item
              FieldName = 'idpolegada'
            end>
          ExplicitHeight = 26
        end
        inherited TipoRelatorio: TcxComboBox
          ExplicitHeight = 26
        end
        inherited EscolheOrdem: TcxComboBox
          ExplicitHeight = 26
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      'SELECT p.*, m.descricao descmaterial, u.apelido'
      #10'from pecas p, materiais m, usuarios u'
      #10'where m.idmateriais = p.idmateriais'
      'and u.idusuarios = p.idusuarios')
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
        Height = 185.196970000000000000
        object TPadraoidpecas: TfrxMemoView
          Left = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DataField = 'idpecas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[TPadrao."idpecas"]')
          ParentFont = False
        end
        object TPadraodescricao: TfrxMemoView
          Left = 249.448980000000000000
          Width = 464.882190000000000000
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
        end
        object TPadraoativo: TfrxMemoView
          Left = 4.779530000000000000
          Top = 20.897650000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ativo: [TPadrao."ativo"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidunidades: TfrxMemoView
          Left = 60.472480000000000000
          Top = 20.897650000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Unidade: [TPadrao."idunidades"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodescmaterial: TfrxMemoView
          Left = 170.078850000000000000
          Top = 20.897650000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Material: [TPadrao."descmaterial"]')
          ParentFont = False
        end
        object TPadraoidpolegada: TfrxMemoView
          Left = 574.488560000000000000
          Top = 20.897650000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Medida: [TPadrao."idpolegada"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraocomprimento: TfrxMemoView
          Left = 3.779530000000000000
          Top = 41.574830000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Comprimento: [TPadrao."comprimento"]')
          WordWrap = False
        end
        object TPadraotratamento: TfrxMemoView
          Left = 170.078850000000000000
          Top = 41.574830000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Tratamento Termico: [TPadrao."tratamento"]')
          WordWrap = False
        end
        object TPadraoimposto: TfrxMemoView
          Left = 306.141930000000000000
          Top = 41.574830000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Imposto: [TPadrao."imposto"]')
          WordWrap = False
        end
        object TPadraolucro: TfrxMemoView
          Left = 377.953000000000000000
          Top = 41.574830000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Lucro: [TPadrao."lucro"]')
          WordWrap = False
        end
        object TPadraovalortotal: TfrxMemoView
          Left = 634.961040000000000000
          Top = 41.574830000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'valortotal'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valortotal"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo1: TfrxMemoView
          Left = 574.488560000000000000
          Top = 41.574830000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Vlr Pe'#231'a:')
        end
        object TPadraoestoqueinicial: TfrxMemoView
          Left = 3.779530000000000000
          Top = 64.252010000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Estoque Inicial: [TPadrao."estoqueinicial"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueminimo: TfrxMemoView
          Left = 139.842610000000000000
          Top = 64.252010000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Estoque Minimo: [TPadrao."estoqueminimo"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproduzida: TfrxMemoView
          Left = 283.464750000000000000
          Top = 64.252010000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Produzida: [TPadrao."qtdeproduzida"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdepedabertos: TfrxMemoView
          Left = 434.645950000000000000
          Top = 64.252010000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Ped Abertos: [TPadrao."qtdepedabertos"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaproduzir: TfrxMemoView
          Left = 574.488560000000000000
          Top = 64.252010000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde a Produzir: [TPadrao."qtdeaproduzir"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaentregar: TfrxMemoView
          Left = 3.779530000000000000
          Top = 86.929190000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde a Entregar: [TPadrao."qtdeaentregar"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeentregue: TfrxMemoView
          Left = 139.842610000000000000
          Top = 86.929190000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Entregue: [TPadrao."qtdeentregue"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdedescartada: TfrxMemoView
          Left = 283.464750000000000000
          Top = 86.929190000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Descartada: [TPadrao."qtdedescartada"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueatual: TfrxMemoView
          Left = 434.645950000000000000
          Top = 86.929190000000000000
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
            'Estoque Atual: [TPadrao."estoqueatual"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueprevisto: TfrxMemoView
          Left = 574.488560000000000000
          Top = 86.929190000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Estoque Previsto: [TPadrao."estoqueprevisto"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodatacadastro: TfrxMemoView
          Left = 3.779530000000000000
          Top = 109.606370000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Data Cadastro: [TPadrao."datacadastro"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodultvenda: TfrxMemoView
          Left = 166.299320000000000000
          Top = 109.606370000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Data Ult Venda: [TPadrao."dultvenda"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraovlrultvenda: TfrxMemoView
          Left = 411.968770000000000000
          Top = 109.606370000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'vlrultvenda'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."vlrultvenda"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 332.598640000000000000
          Top = 109.606370000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Vlr Ult.Venda:')
          WordWrap = False
        end
        object TPadraototalvendas: TfrxMemoView
          Left = 574.488560000000000000
          Top = 109.606370000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataField = 'totalvendas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."totalvendas"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 517.795610000000000000
          Top = 109.606370000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'TT Venda:')
          WordWrap = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 442.205010000000000000
          Top = 41.574830000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Usu'#225'rio: [TPadrao."apelido"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodescricaodet: TfrxMemoView
          Left = 66.472480000000000000
          Top = 131.842610000000000000
          Width = 646.299630000000000000
          Height = 41.574830000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricaodet"]')
          WordWrap = False
        end
        object Line2: TfrxLineView
          Left = 2.779530000000000000
          Top = 181.417440000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Top = 132.283550000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Desc.Det:')
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        inherited Memo4: TfrxMemoView
          Memo.UTF8W = (
            'Pe'#231'a')
        end
        inherited Memo5: TfrxMemoView
          Left = 249.448980000000000000
          Width = 64.252010000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 453.543600000000000000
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
  inherited Cliente: TFDQuery
    SQL.Strings = (
      'select * from materiais'
      'order by descricao')
  end
  inherited Fornec: TFDQuery
    SQL.Strings = (
      'select * from medidas'
      'order by idpolegada'
      '')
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
end
