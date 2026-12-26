inherited frmRelatEntrega: TfrmRelatEntrega
  Caption = 'Relat'#243'rio de Entrega'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    inherited TabSheet1: TTabSheet
      inherited GroupBox1: TGroupBox
        inherited cxLookupComboBox2: TcxLookupComboBox
          Properties.KeyFieldNames = 'idclientes'
          Properties.ListColumns = <
            item
              FieldName = 'razaosocial'
            end>
        end
        inherited cxCheckBox3: TcxCheckBox
          Caption = 'Forma Entrega'
          ExplicitWidth = 122
          Width = 122
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idformaentrega'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      
        'SELECT m.*, u.apelido apelido, f.descricao descricaoforma,'#10' p.id' +
        'pecas idpecasos, p.descricao,'
      
        '       p.dataentregue,p.dataprevista, p.idclientes idclientesos,' +
        ' c.razaosocial,'#10' p.qtdeaproduzir,'
      
        '       p.qtdepedido, p.qtdeproduzida qtdeproduzidaos, p.qtdeentr' +
        'egue qtdeentregueos'
      
        #10'from entrega m, usuarios u, pedidositens p, clientes c, formaen' +
        'trega f'
      #10'where m.idusuarios = u.idusuarios'
      #10'and m.idordemservico = p.idordemservico'
      #10'and p.idclientes = c.idclientes'
      #10'and f.idformaentrega = m.idformaentrega')
    object TPadraoidordemservico: TIntegerField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object TPadraonf: TStringField
      FieldName = 'nf'
      Origin = 'nf'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object TPadraoserie: TStringField
      FieldName = 'serie'
      Origin = 'serie'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 3
    end
    object TPadraodataentrega: TDateField
      FieldName = 'dataentrega'
      Origin = 'dataentrega'
      Required = True
    end
    object TPadraodatadig: TDateField
      FieldName = 'datadig'
      Origin = 'datadig'
      Required = True
    end
    object TPadraodescricaoforma: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricaoforma'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object TPadraoqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
    end
    object TPadraoqtdetotal: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdetotal'
      Origin = 'qtdetotal'
    end
    object TPadraoqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
    end
    object TPadraoqtdeentreguep: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentreguep'
      Origin = 'qtdeentreguep'
    end
    object TPadraosaldo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'saldo'
      Origin = 'saldo'
    end
    object TPadraocustoentrega: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'custoentrega'
      Origin = 'custoentrega'
      Precision = 18
      Size = 2
    end
    object TPadraoapelido: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'apelido'
      Origin = 'apelido'
      ProviderFlags = []
      ReadOnly = True
      Size = 25
    end
    object TPadraoidclientes: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idclientes'
      Origin = 'idclientes'
    end
    object TPadraorazaosocial: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'razaosocial'
      Origin = 'razaosocial'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object TPadraovalortotal: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      Precision = 18
      Size = 2
    end
    object TPadraoidpecasos: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idpecasos'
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
    object TPadraoqtdeproduzidaos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzidaos'
      Origin = 'qtdeproduzida'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoqtdeentregueos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregueos'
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
        Height = 147.401670000000000000
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        object TPadraoidordemservico: TfrxMemoView
          Left = 3.779530000000000000
          Top = 7.559059999999988000
          Width = 71.811070000000000000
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
        object TPadraonf: TfrxMemoView
          Left = 83.149660000000000000
          Top = 7.559059999999988000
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
            'Nota Fiscal: [TPadrao."nf"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoserie: TfrxMemoView
          Left = 219.212740000000000000
          Top = 7.559059999999988000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'S'#233'rie: [TPadrao."serie"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodatadig: TfrxMemoView
          Left = 3.779530000000000000
          Top = 120.944960000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data Dig: [TPadrao."datadig"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodataentrega: TfrxMemoView
          Left = 430.866420000000000000
          Top = 7.559059999999988000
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
            'Data Entrega: [TPadrao."dataentrega"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodescricaoforma: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000010000
          Width = 343.937230000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Forma Entrega: [TPadrao."descricaoforma"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdetotal: TfrxMemoView
          Left = 661.417750000000000000
          Top = 7.559059999999988000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtdetotal"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproduzida: TfrxMemoView
          Left = 661.417750000000000000
          Top = 30.236240000000010000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtdeproduzida"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeentregue: TfrxMemoView
          Left = 661.417750000000000000
          Top = 52.913419999999970000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtdeentregue"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeentreguep: TfrxMemoView
          Left = 661.417750000000000000
          Top = 75.590600000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtdeentreguep"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraosaldo: TfrxMemoView
          Left = 661.417750000000000000
          Top = 98.267780000000010000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."saldo"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraocustoentrega: TfrxMemoView
          Left = 423.307360000000000000
          Top = 30.236240000000010000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataField = 'custoentrega'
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
            '[TPadrao."custoentrega"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo1: TfrxMemoView
          Left = 351.496290000000000000
          Top = 30.236240000000010000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Custo: ')
          ParentFont = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 3.779530000000000000
          Top = 52.913419999999970000
          Width = 207.874150000000000000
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
        end
        object TPadraovalortotal: TfrxMemoView
          Left = 423.307360000000000000
          Top = 53.692949999999990000
          Width = 139.842610000000000000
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
        end
        object Memo2: TfrxMemoView
          Left = 351.496290000000000000
          Top = 53.692949999999990000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr.Total: ')
          ParentFont = False
        end
        object TPadraoidclientes: TfrxMemoView
          Left = 3.779530000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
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
          Left = 86.929190000000000000
          Top = 75.590600000000000000
          Width = 476.220780000000000000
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
        end
        object TPadraoidpecas: TfrxMemoView
          Left = 3.779530000000000000
          Top = 98.267780000000010000
          Width = 238.110390000000000000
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
        end
        object TPadraodescricao: TfrxMemoView
          Left = 249.448980000000000000
          Top = 98.267780000000010000
          Width = 313.700990000000000000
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
        object TPadraodataprevista: TfrxMemoView
          Left = 287.244280000000000000
          Top = 7.559059999999988000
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
            'Data Prevista: [TPadrao."dataprevista"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaproduzir: TfrxMemoView
          Left = 177.637910000000000000
          Top = 120.944960000000000000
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
            'Qtde a Produzir: [TPadrao."qtdeaproduzir"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdepedido: TfrxMemoView
          Left = 313.700990000000000000
          Top = 120.944960000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Pedido: [TPadrao."qtdepedido"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproduzidaos: TfrxMemoView
          Left = 430.866420000000000000
          Top = 120.944960000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Qtde Produzida: [TPadrao."qtdeproduzidaos"]')
          ParentFont = False
          WordWrap = False
        end
        object Line2: TfrxLineView
          Left = 2.000000000000000000
          Top = 143.622140000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          Left = 566.929499999999900000
          Top = 7.559059999999988000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde TT:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 566.929499999999900000
          Top = 30.236240000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Produzida:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 566.929499999999900000
          Top = 52.913419999999970000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Entregue(E):')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 566.929499999999900000
          Top = 75.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Entregue(P):')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 566.929499999999900000
          Top = 98.267780000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo:')
          ParentFont = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 124.724490000000000000
        Visible = False
        Width = 718.110700000000000000
        inherited Memo4: TfrxMemoView
          Left = 2.559060000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'C'#243'digo')
        end
        inherited Memo5: TfrxMemoView
          Memo.UTF8W = (
            'Nome')
        end
        inherited Line1: TfrxLineView
          Top = 22.677180000000000000
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Top = 415.748300000000000000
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
          Top = 34.015770000000010000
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
          Top = 34.015770000000010000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Line5: TfrxLineView
          Top = 79.370130000000000000
          Width = 714.331170000000000000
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
      'select * from formaentrega'
      'order by descricao')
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
