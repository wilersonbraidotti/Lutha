inherited frmRelatEstoque: TfrmRelatEstoque
  Caption = 'Relat'#243'rios de Estoque'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    inherited TabSheet1: TTabSheet
      inherited GroupBox1: TGroupBox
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
        object cxCheckBox1: TcxCheckBox
          Left = 3
          Top = 75
          Caption = 'Estoque Atual > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 14
          Width = 110
        end
        object cxCheckBox4: TcxCheckBox
          Left = 114
          Top = 75
          Caption = 'Estoque Prev > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 15
          Width = 110
        end
        object cxCheckBox5: TcxCheckBox
          Left = 224
          Top = 75
          Caption = 'Estoque Min > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 16
          Width = 106
        end
        object cxCheckBox6: TcxCheckBox
          Left = 331
          Top = 75
          Caption = 'Ped Abertos > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 17
          Width = 106
        end
        object cxCheckBox7: TcxCheckBox
          Left = 436
          Top = 75
          Caption = 'Qtde a Entregar > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 18
          Width = 124
        end
        object cxCheckBox8: TcxCheckBox
          Left = 560
          Top = 75
          Caption = 'Qtde Descartada > 0'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 19
          Width = 128
        end
        object cxCheckBox9: TcxCheckBox
          Left = 688
          Top = 75
          Caption = 'Est Atual < Est Min'
          ParentFont = False
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -11
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 20
          Width = 121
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
    object TPadraoidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 30
    end
    object TPadraoativo: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ativo'
      Origin = 'ativo'
      Size = 1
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
    object TPadraodatacadastro: TDateField
      FieldName = 'datacadastro'
      Origin = 'datacadastro'
      Required = True
    end
    object TPadraoestoqueinicial: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueinicial'
      Origin = 'estoqueinicial'
    end
    object TPadraoestoqueminimo: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueminimo'
      Origin = 'estoqueminimo'
    end
    object TPadraoestoqueatual: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueatual'
      Origin = 'estoqueatual'
    end
    object TPadraoestoqueprevisto: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'estoqueprevisto'
      Origin = 'estoqueprevisto'
    end
    object TPadraovalortotal: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      Precision = 18
      Size = 2
    end
    object TPadraoidmateriais: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmateriais'
      Origin = 'idmateriais'
    end
    object TPadraodescmaterial: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descmaterial'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoidpolegada: TStringField
      FieldName = 'idpolegada'
      Origin = 'idpolegada'
      Required = True
      Size = 8
    end
    object TPadraocomprimento: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'comprimento'
      Origin = 'comprimento'
      Precision = 6
      Size = 3
    end
    object TPadraotratamento: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'tratamento'
      Origin = 'tratamento'
      Size = 1
    end
    object TPadraoimposto: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'imposto'
      Origin = 'imposto'
      Precision = 6
      Size = 2
    end
    object TPadraolucro: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'lucro'
      Origin = 'lucro'
      Precision = 6
      Size = 2
    end
    object TPadraoqtdeproduzida: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
    end
    object TPadraoqtdepedabertos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedabertos'
      Origin = 'qtdepedabertos'
    end
    object TPadraoqtdeaproduzir: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
    end
    object TPadraoqtdeaentregar: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaentregar'
      Origin = 'qtdeaentregar'
    end
    object TPadraoqtdeentregue: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeentregue'
      Origin = 'qtdeentregue'
    end
    object TPadraoqtdedescartada: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartada'
      Origin = 'qtdedescartada'
    end
    object TPadraodultvenda: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'dultvenda'
      Origin = 'dultvenda'
    end
    object TPadraovlrultvenda: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vlrultvenda'
      Origin = 'vlrultvenda'
      Precision = 18
      Size = 2
    end
    object TPadraopdfpeca: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfpeca'
      Origin = 'pdfpeca'
      Size = 100
    end
    object TPadraoidusuarios: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idusuarios'
      Origin = 'idusuarios'
    end
    object TPadraoapelido: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'apelido'
      Origin = 'apelido'
      ProviderFlags = []
      ReadOnly = True
      Size = 25
    end
    object TPadraototalvendas: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'totalvendas'
      Origin = 'totalvendas'
      Precision = 18
      Size = 2
    end
    object TPadraodescricaodet: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'descricaodet'
      Origin = 'descricaodet'
      BlobType = ftMemo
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
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      inherited MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 207.874150000000000000
        Width = 1046.929810000000000000
        object TPadraoidpecas: TfrxMemoView
          Left = 3.779530000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
          DataField = 'idpecas'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idpecas"]')
          WordWrap = False
        end
        object TPadraodescricao: TfrxMemoView
          Left = 139.842610000000000000
          Width = 158.740260000000000000
          Height = 15.118120000000000000
          DataField = 'descricao'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descricao"]')
          WordWrap = False
        end
        object TPadraodescmaterial: TfrxMemoView
          Left = 302.362400000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'descmaterial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."descmaterial"]')
          WordWrap = False
        end
        object TPadraoidpolegada: TfrxMemoView
          Left = 390.409710000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'idpolegada'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Memo.UTF8W = (
            '[TPadrao."idpolegada"]')
          WordWrap = False
        end
        object TPadraoestoqueinicial: TfrxMemoView
          Left = 466.000310000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'estoqueinicial'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."estoqueinicial"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueminimo: TfrxMemoView
          Left = 515.134199999999900000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'estoqueminimo'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."estoqueminimo"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueatual: TfrxMemoView
          Left = 564.268090000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'estoqueatual'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."estoqueatual"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoestoqueprevisto: TfrxMemoView
          Left = 613.401980000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'estoqueprevisto'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."estoqueprevisto"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeproduzida: TfrxMemoView
          Left = 662.535870000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'qtdeproduzida'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdeproduzida"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdepedabertos: TfrxMemoView
          Left = 711.669760000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'qtdepedabertos'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdepedabertos"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaproduzir: TfrxMemoView
          Left = 760.803650000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'qtdeaproduzir'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdeaproduzir"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeaentregar: TfrxMemoView
          Left = 809.937540000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'qtdeaentregar'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdeaentregar"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdeentregue: TfrxMemoView
          Left = 859.071430000000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          DataField = 'qtdeentregue'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdeentregue"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtdedescartada: TfrxMemoView
          Left = 908.205320000000000000
          Width = 49.133860710000000000
          Height = 15.118120000000000000
          DataField = 'qtdedescartada'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[TPadrao."qtdedescartada"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraovalortotal: TfrxMemoView
          Left = 960.000620000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'valortotal'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."valortotal"]')
          ParentFont = False
          WordWrap = False
        end
      end
      inherited ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 124.724490000000000000
        Width = 1046.929810000000000000
        inherited Memo4: TfrxMemoView
          Left = 2.559060000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Memo.UTF8W = (
            'Pe'#231'a')
        end
        inherited Memo5: TfrxMemoView
          Left = 139.842610000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Descri'#231#227'o')
        end
        inherited Line1: TfrxLineView
          Left = 3.779530000000000000
          Top = 22.677180000000000000
          Width = 1046.929133860000000000
        end
        object Memo1: TfrxMemoView
          Left = 302.362400000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Material')
        end
        object Memo2: TfrxMemoView
          Left = 392.071120000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Medida')
        end
        object Memo3: TfrxMemoView
          Left = 464.882189999999700000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Inicial')
        end
        object Memo14: TfrxMemoView
          Left = 514.016079999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Minimo')
        end
        object Memo15: TfrxMemoView
          Left = 563.149969999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Es.Atual')
        end
        object Memo16: TfrxMemoView
          Left = 612.283859999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Previsto')
        end
        object Memo17: TfrxMemoView
          Left = 661.417749999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produzida')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 710.551639999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P.Abertos')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 759.685530000000000000
          Width = 49.133860710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'A Produzir')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 808.819420000000000000
          Width = 49.133860710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'A Entregar')
          ParentFont = False
          WordWrap = False
        end
        object Memo21: TfrxMemoView
          Left = 857.953309999999600000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Entregue')
          ParentFont = False
          WordWrap = False
        end
        object Memo22: TfrxMemoView
          Left = 908.087200000000000000
          Width = 49.133860710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Descartada')
          ParentFont = False
          WordWrap = False
        end
        object Memo23: TfrxMemoView
          Left = 960.000620000000000000
          Width = 83.149630710000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          WordWrap = False
        end
      end
      inherited ReportSummary1: TfrxReportSummary
        Height = 30.236240000000000000
        Top = 287.244280000000000000
        Width = 1046.929810000000000000
        inherited Memo6: TfrxMemoView
          Memo.UTF8W = (
            'Total de Registros:')
        end
        inherited Memo7: TfrxMemoView
          Memo.UTF8W = (
            '[Line#]')
        end
        inherited Line3: TfrxLineView
          Left = 0.936920000000000000
          Top = 0.236240000000009300
          Width = 1046.929133858268000000
        end
        inherited Line4: TfrxLineView
          Left = 2.519790000000000000
          Top = 26.015769999999970000
          Width = 1046.929133858268000000
        end
      end
      inherited PageHeader1: TfrxPageHeader
        Height = 83.149660000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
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
          Left = 998.016390000001900000
          Top = 35.015770000000010000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            '[Page]')
        end
        inherited Memo11: TfrxMemoView
          Left = 92.708720000000000000
          Width = 839.055660000000000000
          Height = 30.236240000000000000
          Memo.UTF8W = (
            'Lutha Ferramentas Especiais')
        end
        inherited Memo12: TfrxMemoView
          Left = 92.708720000000000000
          Top = 34.015770000000010000
          Width = 839.055660000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Titulo')
        end
        inherited Memo13: TfrxMemoView
          Left = 937.543910000002000000
          Top = 35.015770000000010000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        inherited Picture2: TfrxPictureView
          Left = 971.559680000002000000
          Top = 1.000000000000000000
          Width = 71.811070000000000000
          Height = 30.236240000000000000
        end
        inherited Line5: TfrxLineView
          Top = 79.370130000000000000
          Width = 1046.929810000000000000
        end
        inherited Periodo: TfrxMemoView
          Left = 7.559060000000000000
          Top = 56.692949999999990000
          Width = 1035.591220000000000000
          Height = 18.897650000000000000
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
      'order by idpolegada')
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
