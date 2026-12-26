inherited frmRelatVendas: TfrmRelatVendas
  Caption = 'Relatorio de Pedidos de Venda'
  ClientHeight = 531
  ClientWidth = 1005
  OnShow = FormShow
  ExplicitWidth = 1021
  ExplicitHeight = 570
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    Width = 1005
    Height = 531
    ExplicitWidth = 120
    ExplicitHeight = 0
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 112
      inherited Grid: TcxGrid
        Width = 991
        Height = 331
        ExplicitWidth = 106
      end
      inherited GroupBox1: TGroupBox
        Width = 997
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
          Caption = 'Vendedor'
          TabOrder = 10
          ExplicitHeight = 26
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idvendedores'
          TabOrder = 11
          ExplicitHeight = 26
        end
        inherited GeraRelat: TcxButton
          TabOrder = 13
        end
        inherited TipoRelatorio: TcxComboBox
          ExplicitHeight = 26
        end
        inherited FecharJanela: TcxButton
          TabOrder = 12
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
          Caption = 'Pe'#231'as'
          TabOrder = 6
          OnClick = cxCheckBox1Click
          Width = 72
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
          Properties.KeyFieldNames = 'idpecas'
          Properties.ListColumns = <
            item
              FieldName = 'idpecas'
            end>
          Properties.ListOptions.CaseInsensitive = True
          Properties.ListOptions.SyncMode = True
          Properties.ListSource = DSPecas
          TabOrder = 7
          Visible = False
          Width = 279
        end
        object cxCheckBox4: TcxCheckBox
          Left = 423
          Top = 75
          Caption = 'Status'
          TabOrder = 16
          OnClick = cxCheckBox4Click
          Width = 72
        end
        object cxComboBox1: TcxComboBox
          Left = 512
          Top = 74
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'A Aberto'
            'M Movimento'
            'Q Qualidade'
            'P Entregue Parcial'
            'E Fechado e Entregue'
            'X Fechado em Estoque'
            'Z Fechado pelo Usu'#225'rio')
          TabOrder = 17
          Visible = False
          Width = 260
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      
        'SELECT pi.*, p.datapedido, p.dataentrega, v.nome vendedor, c.raz' +
        'aosocial,'
      
        '       p.obs obsp, p.qtdeitens, p.valortotal valortotalp, p.qtde' +
        'pedidos, p.qtdeproduzida qtdeproduzidap,'
      
        '       p.qtdedescartada qtdedescartadap, p.qtdeentregue qtdeentr' +
        'eguep, p.qtdeaentregar qtdeaentregarp,'
      #10'       p.saldoentrega saldoentregap, p.orcamento, u.apelido,'
      #10'       case pi.status'
      #10'       when '#39'A'#39' then '#39'Aberto'#39#10
      '       when '#39'M'#39' then '#39'Movimento'#39
      #10'       when '#39'Q'#39' then '#39'Qualidade'#39#10
      '       when '#39'P'#39' then '#39'Entregue Parcial'#39#10
      '       when '#39'E'#39' then '#39'Fechado e Entregue'#39
      #10'       when '#39'X'#39' then '#39'Fechado em Estoque'#39
      #10'       when '#39'Z'#39' then '#39'Fechado pelo Usu'#225'rio'#39
      #10'       end descstatus'
      
        #10'FROM pedidositens pi, pedidos p, vendedores v, usuarios u, clie' +
        'ntes c'
      #10'where p.idpedidos = pi.idpedidos'
      #10'and v.idvendedores = p.idvendedores'
      #10'and pi.idusuarios = u.idusuarios'
      #10'and p.idclientes = c.idclientes')
    object TPadraoidordemservico: TFDAutoIncField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object TPadraoidpedidos: TStringField
      FieldName = 'idpedidos'
      Origin = 'idpedidos'
      Required = True
      Size = 25
    end
    object TPadraodatapedido: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'datapedido'
      Origin = 'datapedido'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraodataprevista: TDateField
      FieldName = 'dataprevista'
      Origin = 'dataprevista'
      Required = True
    end
    object TPadraodataentregue: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dataentregue'
      Origin = 'dataentregue'
    end
    object TPadraostatus: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'status'
      Origin = '`status`'
      Size = 1
    end
    object TPadraodescstatus: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descstatus'
      Origin = 'descstatus'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraovendedor: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'vendedor'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoidclientes: TIntegerField
      FieldName = 'idclientes'
      Origin = 'idclientes'
      Required = True
    end
    object TPadraorazaosocial: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoitem: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'item'
      Origin = 'item'
    end
    object TPadraoidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object TPadraodescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
    object TPadraoidunidades: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idunidades'
      Origin = 'idunidades'
      Size = 10
    end
    object TPadraoqtdepedido: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedido'
      Origin = 'qtdepedido'
    end
    object TPadraovalorunitario: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valorunitario'
      Origin = 'valorunitario'
      Precision = 18
      Size = 2
    end
    object TPadraovalortotal: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      Precision = 18
      Size = 2
    end
    object TPadraoestoqueatual: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueatual'
      Origin = 'estoqueatual'
    end
    object TPadraoqtdeaproduzir: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
    end
    object TPadraoqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
    end
    object TPadraoqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
    end
    object TPadraosaldo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'saldo'
      Origin = 'saldo'
    end
    object TPadraosaldoentrega: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'saldoentrega'
      Origin = 'saldoentrega'
    end
    object TPadraoqtdeproducao: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproducao'
      Origin = 'qtdeproducao'
    end
    object TPadraoqtdeminima: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeminima'
      Origin = 'qtdeminima'
    end
    object TPadraoqtdeestoque: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeestoque'
      Origin = 'qtdeestoque'
    end
    object TPadraoqtdemovimento: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdemovimento'
      Origin = 'qtdemovimento'
    end
    object TPadraoqtdedescartada: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartada'
      Origin = 'qtdedescartada'
    end
    object TPadraoqtdeaentregar: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaentregar'
      Origin = 'qtdeaentregar'
    end
    object TPadraoobs: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'obs'
      Origin = 'obs'
      BlobType = ftMemo
    end
    object TPadraopdfcqmp: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfcqmp'
      Origin = 'pdfcqmp'
      Size = 80
    end
    object TPadraodataentrega: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dataentrega'
      Origin = 'dataentrega'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraopdfcqtt: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfcqtt'
      Origin = 'pdfcqtt'
      Size = 80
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
    object TPadraoobsp: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'obsp'
      Origin = 'obs'
      ProviderFlags = []
      ReadOnly = True
      BlobType = ftMemo
    end
    object TPadraoqtdeitens: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeitens'
      Origin = 'qtdeitens'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraovalortotalp: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotalp'
      Origin = 'valortotal'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object TPadraoqtdepedidos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedidos'
      Origin = 'qtdepedidos'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeproduzidap: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzidap'
      Origin = 'qtdeproduzida'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdedescartadap: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartadap'
      Origin = 'qtdedescartada'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeentreguep: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentreguep'
      Origin = 'qtdeentregue'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeaentregarp: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaentregarp'
      Origin = 'qtdeaentregar'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraosaldoentregap: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'saldoentregap'
      Origin = 'saldoentrega'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoorcamento: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'orcamento'
      Origin = 'orcamento'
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
        Height = 177.637910000000000000
        object Line2: TfrxLineView
          Left = 2.779530000000000000
          Top = 172.637910000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object TPadraodatapedido: TfrxMemoView
          Left = 2.000000000000000000
          Top = 3.779529999999994000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Pedido: [TPadrao."datapedido"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodataprevista: TfrxMemoView
          Left = 136.063080000000000000
          Top = 3.779529999999994000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Prevista: [TPadrao."dataprevista"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodataentregue: TfrxMemoView
          Left = 279.685220000000000000
          Top = 3.779529999999994000
          Width = 136.063080000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Data Entregue: [TPadrao."dataentregue"]')
          WordWrap = False
        end
        object TPadraoidordemservico: TfrxMemoView
          Left = 429.086890000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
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
        object TPadraoidpedidos: TfrxMemoView
          Left = 510.236550000000000000
          Top = 3.779529999999994000
          Width = 204.094620000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Pedido: [TPadrao."idpedidos"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodescstatus: TfrxMemoView
          Left = 2.000000000000000000
          Top = 20.897650000000000000
          Width = 188.976500000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status: [TPadrao."descstatus"]')
          ParentFont = False
        end
        object TPadraovendedor: TfrxMemoView
          Left = 194.756030000000000000
          Top = 21.677179999999990000
          Width = 309.921460000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Vendedor: [TPadrao."vendedor"]')
        end
        object TPadraoidclientes: TfrxMemoView
          Left = 2.000000000000000000
          Top = 40.795300000000000000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Cliente: [TPadrao."idclientes"]')
          WordWrap = False
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 96.488250000000000000
          Top = 40.795300000000000000
          Width = 408.189240000000000000
          Height = 15.118120000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
        end
        object TPadraoitem: TfrxMemoView
          Left = 510.236550000000000000
          Top = 20.897650000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Item: [TPadrao."item"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 510.236550000000000000
          Top = 39.795300000000000000
          Width = 204.094620000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Usu'#225'rio: [TPadrao."apelido"]')
        end
        object TPadraoorcamento: TfrxMemoView
          Left = 600.945270000000000000
          Top = 20.897650000000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Or'#231'amento: [TPadrao."orcamento"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidpecas: TfrxMemoView
          Left = 2.000000000000000000
          Top = 60.472480000000010000
          Width = 185.196970000000000000
          Height = 15.118120000000000000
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
          Left = 192.756030000000000000
          Top = 60.472480000000010000
          Width = 309.921460000000000000
          Height = 15.118120000000000000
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
        object TPadraoidunidades: TfrxMemoView
          Left = 510.236550000000000000
          Top = 60.472480000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'idunidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[TPadrao."idunidades"]')
          ParentFont = False
        end
        object TPadraoqtdepedido: TfrxMemoView
          Left = 597.165740000000000000
          Top = 60.472480000000010000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Pedido: [TPadrao."qtdepedido"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraovalorunitario: TfrxMemoView
          Left = 75.590600000000000000
          Top = 79.370130000000010000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          DataField = 'valorunitario'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valorunitario"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo1: TfrxMemoView
          Left = 2.000000000000000000
          Top = 79.370130000000010000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vlr.Unit'#225'rio: ')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 192.756030000000000000
          Top = 79.370130000000010000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vlr.Total:')
          ParentFont = False
        end
        object TPadraovalortotal: TfrxMemoView
          Left = 253.228510000000000000
          Top = 79.370130000000010000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          DataField = 'valortotal'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valortotal"]')
          ParentFont = False
        end
        object TPadraoqtdeaproduzir: TfrxMemoView
          Left = 374.173470000000000000
          Top = 79.370130000000010000
          Width = 128.504020000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde a Produzir: [TPadrao."qtdeaproduzir"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproduzida: TfrxMemoView
          Left = 510.236550000000000000
          Top = 79.370130000000010000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Produzida: [TPadrao."qtdeproduzida"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeentregue: TfrxMemoView
          Left = 2.779530000000000000
          Top = 98.047309999999990000
          Width = 109.606370000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde Entregue: [TPadrao."qtdeentregue"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraosaldo: TfrxMemoView
          Left = 120.944960000000000000
          Top = 98.047309999999990000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Saldo: [TPadrao."saldo"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraosaldoentrega: TfrxMemoView
          Left = 207.874150000000000000
          Top = 98.047309999999990000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Saldo Entrega: [TPadrao."saldoentrega"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproducao: TfrxMemoView
          Left = 336.378170000000000000
          Top = 98.047309999999990000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Produ'#231#227'o: [TPadrao."qtdeproducao"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeminima: TfrxMemoView
          Left = 461.102660000000000000
          Top = 98.047309999999990000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Minima: [TPadrao."qtdeminima"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeestoque: TfrxMemoView
          Left = 566.929499999999900000
          Top = 98.047309999999990000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Deixar em Estoque: [TPadrao."qtdeestoque"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdemovimento: TfrxMemoView
          Left = 2.779530000000000000
          Top = 116.724490000000000000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Ult Qtde Movimento: [TPadrao."qtdemovimento"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdedescartada: TfrxMemoView
          Left = 151.181200000000000000
          Top = 117.165430000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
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
        object TPadraoqtdeaentregar: TfrxMemoView
          Left = 287.244280000000000000
          Top = 117.165430000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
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
        object TPadraoobs: TfrxMemoView
          Left = 415.748300000000000000
          Top = 117.165430000000000000
          Width = 298.582870000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'OBS: [TPadrao."obs"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraopdfcqmp: TfrxMemoView
          Left = 2.779530000000000000
          Top = 135.063080000000000000
          Width = 710.551640000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'CQMP: [TPadrao."pdfcqmp"]')
          ParentFont = False
        end
        object TPadraopdfcqtt: TfrxMemoView
          Left = 2.779530000000000000
          Top = 154.181200000000000000
          Width = 710.551640000000000000
          Height = 15.118120000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'CQTT: [TPadrao."pdfcqtt"]')
          ParentFont = False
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
        Top = 445.984540000000000000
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
          Top = 34.015770000000010000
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
          Top = 34.015770000000010000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Periodo: TfrxMemoView
          Top = 56.692949999999990000
          Memo.UTF8W = (
            'Titulo')
        end
      end
    end
  end
  inherited Fornec: TFDQuery
    SQL.Strings = (
      'select * from vendedores'
      'order by nome')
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
  object DSPecas: TDataSource
    AutoEdit = False
    DataSet = Pecas
    Left = 153
    Top = 250
  end
  object Pecas: TFDQuery
    Connection = frmLutha.FDCon
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select * from pecas'
      'order by idpecas')
    Left = 211
    Top = 249
    object Pecasidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object Pecasativo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ativo'
      Origin = 'ativo'
      Size = 1
    end
    object Pecasdescricao: TStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Required = True
      Size = 50
    end
    object Pecasidunidades: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idunidades'
      Origin = 'idunidades'
      Size = 10
    end
    object Pecasdescricaodet: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'descricaodet'
      Origin = 'descricaodet'
      BlobType = ftMemo
    end
    object Pecasidmateriais: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmateriais'
      Origin = 'idmateriais'
    end
    object Pecasidpolegada: TStringField
      FieldName = 'idpolegada'
      Origin = 'idpolegada'
      Required = True
      Size = 8
    end
    object Pecascomprimento: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'comprimento'
      Origin = 'comprimento'
      Precision = 6
      Size = 3
    end
    object Pecastratamento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tratamento'
      Origin = 'tratamento'
      Size = 1
    end
    object Pecasimposto: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'imposto'
      Origin = 'imposto'
      Precision = 6
      Size = 2
    end
    object Pecaslucro: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'lucro'
      Origin = 'lucro'
      Precision = 6
      Size = 2
    end
    object Pecasvalortotal: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      Precision = 18
      Size = 2
    end
    object Pecasestoqueinicial: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueinicial'
      Origin = 'estoqueinicial'
    end
    object Pecasestoqueminimo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueminimo'
      Origin = 'estoqueminimo'
    end
    object Pecasqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
    end
    object Pecasqtdepedabertos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedabertos'
      Origin = 'qtdepedabertos'
    end
    object Pecasqtdeaproduzir: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
    end
    object Pecasqtdeaentregar: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaentregar'
      Origin = 'qtdeaentregar'
    end
    object Pecasqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
    end
    object Pecasqtdedescartada: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartada'
      Origin = 'qtdedescartada'
    end
    object Pecasestoqueprevisto: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueprevisto'
      Origin = 'estoqueprevisto'
    end
    object Pecasestoqueatual: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueatual'
      Origin = 'estoqueatual'
    end
    object Pecasdatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object Pecasdultvenda: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dultvenda'
      Origin = 'dultvenda'
    end
    object Pecasvlrultvenda: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlrultvenda'
      Origin = 'vlrultvenda'
      Precision = 18
      Size = 2
    end
    object Pecaspdfpeca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfpeca'
      Origin = 'pdfpeca'
      Size = 100
    end
    object Pecasidusuarios: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
    end
    object Pecastotalvendas: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'totalvendas'
      Origin = 'totalvendas'
      Precision = 18
      Size = 2
    end
  end
end
