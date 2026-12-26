inherited frmRelatOrcamento: TfrmRelatOrcamento
  Caption = 'Relat'#243'rio de Or'#231'amentos'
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
          Caption = 'Vendedor'
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idvendedores'
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      
        'SELECT p.*, c.razaosocial, v.nome nomevendedor, t.razaosocial no' +
        'metransp,'
      '       u.apelido, i.*'#10
      'from orcamento p, clientes c,'
      #10'     vendedores v, transportadora t,'
      #10'     usuarios u, orcamentoitens i'
      #10'where p.idclientes = c.idclientes'#10
      'and p.idvendedor = v.idvendedores'#10
      'and p.idtransportadora = t.idtransportadora'
      #10'and p.idusuarios = u.idusuarios'
      #10'and p.idorcamento = i.idorcamento')
    object TPadraoidorcamento: TFDAutoIncField
      FieldName = 'idorcamento'
      Origin = 'idorcamento'
      ProviderFlags = [pfInWhere, pfInKey]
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
    object TPadraoidpedidos: TStringField
      FieldName = 'idpedidos'
      Origin = 'idpedidos'
      Required = True
      Size = 25
    end
    object TPadraodata: TDateField
      FieldName = 'data'
      Origin = '`data`'
      Required = True
    end
    object TPadraodataprevista: TDateField
      FieldName = 'dataprevista'
      Origin = 'dataprevista'
      Required = True
    end
    object TPadraovalidade: TDateField
      FieldName = 'validade'
      Origin = 'validade'
      Required = True
    end
    object TPadraoidvendedor: TIntegerField
      FieldName = 'idvendedor'
      Origin = 'idvendedor'
      Required = True
    end
    object TPadraonomevendedor: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nomevendedor'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraonitem: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Item'
      FieldName = 'nitem'
      Origin = 'nitem'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraoidpecas: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pe'#231'a'
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object TPadraodescricao: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoidunidades: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Unid'
      FieldName = 'idunidades'
      Origin = 'idunidades'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object TPadraoquantidade: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Quant.'
      FieldName = 'quantidade'
      Origin = 'quantidade'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraovalorunitario: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr. Unit'#225'rio'
      FieldName = 'valorunitario'
      Origin = 'valorunitario'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object TPadraovalortotal_1: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr.Total'
      FieldName = 'valortotal_1'
      Origin = 'valortotal'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object TPadraocontato: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'contato'
      Origin = 'contato'
      Size = 30
    end
    object TPadraoobs: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'obs'
      Origin = 'obs'
      BlobType = ftMemo
    end
    object TPadraototalitens: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'totalitens'
      Origin = 'totalitens'
      Precision = 18
      Size = 2
    end
    object TPadraodesconto: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'desconto'
      Origin = 'desconto'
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
    object TPadraostatus: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'status'
      Origin = '`status`'
      Size = 1
    end
    object TPadraoformapag: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'formapag'
      Origin = 'formapag'
      Size = 40
    end
    object TPadraoprazoentrega: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'prazoentrega'
      Origin = 'prazoentrega'
      Size = 40
    end
    object TPadraomateriaprima: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'materiaprima'
      Origin = 'materiaprima'
      Size = 1
    end
    object TPadraotrattermico: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'trattermico'
      Origin = 'trattermico'
      Size = 1
    end
    object TPadraoembalagem: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'embalagem'
      Origin = 'embalagem'
      Size = 1
    end
    object TPadraotransporte: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'transporte'
      Origin = 'transporte'
      Size = 1
    end
    object TPadraoicms: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'icms'
      Origin = 'icms'
      Size = 1
    end
    object TPadraoipi: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ipi'
      Origin = 'ipi'
      Size = 1
    end
    object TPadraoprecofixo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'precofixo'
      Origin = 'precofixo'
      Size = 1
    end
    object TPadraoprecoreaj: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'precoreaj'
      Origin = 'precoreaj'
      Size = 1
    end
    object TPadraotitanio: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'titanio'
      Origin = 'titanio'
      Size = 1
    end
    object TPadraotipofrete: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tipofrete'
      Origin = 'tipofrete'
      Size = 1
    end
    object TPadraoidtransportadora: TIntegerField
      FieldName = 'idtransportadora'
      Origin = 'idtransportadora'
      Required = True
    end
    object TPadraonometransp: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nometransp'
      Origin = 'razaosocial'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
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
        Top = 423.307360000000000000
        object TPadraonitem: TfrxMemoView
          Left = 2.000000000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataField = 'nitem'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nitem"]')
          WordWrap = False
        end
        object TPadraoidpecas: TfrxMemoView
          Left = 37.795300000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DataField = 'idpecas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idpecas"]')
          WordWrap = False
        end
        object TPadraodescricao: TfrxMemoView
          Left = 207.874150000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
          WordWrap = False
        end
        object TPadraoidunidades: TfrxMemoView
          Left = 438.425480000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataField = 'idunidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idunidades"]')
          WordWrap = False
        end
        object TPadraoquantidade: TfrxMemoView
          Left = 502.677490000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'quantidade'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."quantidade"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraovalorunitario: TfrxMemoView
          Left = 555.590910000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'valorunitario'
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
            '[TPadrao."valorunitario"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraovalortotal_1: TfrxMemoView
          Left = 631.181510000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'valortotal_1'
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
            '[TPadrao."valortotal_1"]')
          ParentFont = False
          WordWrap = False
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
        Fill.BackColor = 14408667
        Top = 506.457020000000000000
        inherited Memo6: TfrxMemoView
          Top = 4.000000000000000000
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Top = 4.000000000000000000
          Memo.UTF8W = (
            '[Line#]')
        end
        inherited Line3: TfrxLineView
          Top = 0.236240000000009300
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Fill.BackColor = 14408667
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 192.756030000000000000
        ParentFont = False
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        Condition = 'TPadrao."idorcamento"'
        object TPadraoidorcamento: TfrxMemoView
          Left = 3.779530000000000000
          Top = 8.000000000000000000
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
            'Or'#231'amento: [TPadrao."idorcamento"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidclientes: TfrxMemoView
          Left = 120.944960000000000000
          Top = 8.000000000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente: [TPadrao."idclientes"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 211.653680000000000000
          Top = 8.000000000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'razaosocial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[TPadrao."razaosocial"]')
          ParentFont = False
        end
        object TPadraoidpedidos: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.677180000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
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
        end
        object TPadraodata: TfrxMemoView
          Left = 211.653680000000000000
          Top = 30.677180000000000000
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
            'Data: [TPadrao."data"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodataprevista: TfrxMemoView
          Left = 332.598640000000000000
          Top = 30.677180000000000000
          Width = 143.622140000000000000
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
        object TPadraovalidade: TfrxMemoView
          Left = 487.559370000000000000
          Top = 30.677180000000000000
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
            'Validade: [TPadrao."validade"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidvendedor: TfrxMemoView
          Left = 3.779530000000000000
          Top = 53.354360000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Vendedor: [TPadrao."idvendedor"]')
          WordWrap = False
        end
        object TPadraonomevendedor: TfrxMemoView
          Left = 128.504020000000000000
          Top = 53.354360000000000000
          Width = 347.716760000000000000
          Height = 18.897650000000000000
          DataField = 'nomevendedor'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."nomevendedor"]')
        end
        object TPadraocontato: TfrxMemoView
          Left = 3.779530000000000000
          Top = 76.031540000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Contato: [TPadrao."contato"]')
        end
        object TPadraoobs: TfrxMemoView
          Left = 257.008040000000000000
          Top = 76.031540000000000000
          Width = 453.543600000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'OBS: [TPadrao."obs"]')
          WordWrap = False
        end
        object TPadraostatus: TfrxMemoView
          Left = 487.559370000000000000
          Top = 53.354360000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Status: [TPadrao."status"]')
          WordWrap = False
        end
        object TPadraototalitens: TfrxMemoView
          Left = 3.779530000000000000
          Top = 98.708720000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tot.itens: [TPadrao."totalitens"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodesconto: TfrxMemoView
          Left = 147.401670000000000000
          Top = 98.708720000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'desconto'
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
            '[TPadrao."desconto"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 90.708720000000000000
          Top = 98.708720000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 260.787570000000000000
          Top = 98.708720000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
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
          Left = 321.260050000000000000
          Top = 98.708720000000000000
          Width = 94.488250000000000000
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
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valortotal"]')
          ParentFont = False
        end
        object TPadraoformapag: TfrxMemoView
          Left = 423.307360000000000000
          Top = 98.708720000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Forma Pag: [TPadrao."formapag"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoprazoentrega: TfrxMemoView
          Left = 3.779530000000000000
          Top = 121.385900000000000000
          Width = 309.921460000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Prazo Entrega: [TPadrao."prazoentrega"]')
        end
        object TPadraonometransp: TfrxMemoView
          Left = 321.260050000000000000
          Top = 121.385900000000000000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Transportadora: [TPadrao."nometransp"]')
          WordWrap = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 566.929500000000000000
          Top = 53.354360000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Usu'#225'rio: [TPadrao."apelido"]')
        end
        object TPadraotrattermico: TfrxMemoView
          Left = 3.779530000000000000
          Top = 144.063080000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Trat T'#233'rmico: [TPadrao."trattermico"]')
          WordWrap = False
        end
        object TPadraomateriaprima: TfrxMemoView
          Left = 102.047310000000000000
          Top = 144.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Mat'#233'ria Prima: [TPadrao."materiaprima"]')
          WordWrap = False
        end
        object TPadraoembalagem: TfrxMemoView
          Left = 196.535560000000000000
          Top = 144.063080000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Embalagem: [TPadrao."embalagem"]')
          WordWrap = False
        end
        object TPadraotransporte: TfrxMemoView
          Left = 291.023810000000000000
          Top = 144.063080000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Transp: [TPadrao."transporte"]')
          WordWrap = False
        end
        object TPadraoicms: TfrxMemoView
          Left = 359.055350000000000000
          Top = 144.063080000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Icms: [TPadrao."icms"]')
          WordWrap = False
        end
        object TPadraoipi: TfrxMemoView
          Left = 415.748300000000000000
          Top = 144.063080000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'IPI: [TPadrao."ipi"]')
          WordWrap = False
        end
        object TPadraoprecofixo: TfrxMemoView
          Left = 468.661720000000000000
          Top = 144.063080000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Pre'#231'o Fixo: [TPadrao."precofixo"]')
          WordWrap = False
        end
        object TPadraoprecoreaj: TfrxMemoView
          Left = 551.811380000000000000
          Top = 144.063080000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Pre'#231'o Reaj: [TPadrao."precoreaj"]')
          WordWrap = False
        end
        object TPadraotitanio: TfrxMemoView
          Left = 638.740570000000000000
          Top = 144.063080000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            'Titanio: [TPadrao."titanio"]')
          WordWrap = False
        end
        object TPadraotipofrete: TfrxMemoView
          Left = 623.622450000000000000
          Top = 30.677180000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tipo Frete: [TPadrao."tipofrete"]')
          ParentFont = False
          WordWrap = False
        end
        object Line2: TfrxLineView
          Left = 1.000000000000000000
          Top = 167.519790000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 170.519790000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Item')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 40.795300000000000000
          Top = 170.519790000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Pe'#231'a')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 207.874150000000000000
          Top = 170.519790000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 438.425480000000000000
          Top = 170.519790000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Unid')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 502.677490000000000000
          Top = 170.519790000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 555.590910000000000000
          Top = 170.519790000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr.Unit')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 631.181510000000000000
          Top = 170.519790000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Total')
          ParentFont = False
        end
        object Line6: TfrxLineView
          Top = 188.196970000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Line7: TfrxLineView
          Left = 3.000000000000000000
          Top = 2.000000000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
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
end
