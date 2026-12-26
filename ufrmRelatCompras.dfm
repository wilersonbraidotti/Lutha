inherited frmRelatCompras: TfrmRelatCompras
  Caption = 'Relat'#243'rio de Compras'
  ClientHeight = 441
  ClientWidth = 967
  ExplicitWidth = 983
  ExplicitHeight = 480
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControl
    Width = 967
    Height = 441
    ExplicitWidth = 120
    ExplicitHeight = 0
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 112
      inherited Grid: TcxGrid
        Width = 953
        Height = 241
        ExplicitWidth = 106
      end
      inherited GroupBox1: TGroupBox
        Width = 959
        ExplicitWidth = 112
        inherited cxLookupComboBox2: TcxLookupComboBox
          Properties.KeyFieldNames = 'idmateriais'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
        end
        inherited cxCheckBox2: TcxCheckBox
          Caption = 'Material'
          ExplicitWidth = 86
          Width = 86
        end
        inherited cxLookupComboBox3: TcxLookupComboBox
          Properties.KeyFieldNames = 'idfornecedores'
          Properties.ListColumns = <
            item
              FieldName = 'razaosocial'
            end>
        end
      end
    end
  end
  inherited TPadrao: TFDQuery
    SQL.Strings = (
      
        'SELECT p.*, i.*, f.razaosocial, m.descricao descricaomat, u.apel' +
        'ido'#10
      
        'FROM compras p, comprasitens i, fornecedores f, materiais m'#10', us' +
        'uarios u'
      'where p.idcompras = i.idcompras'
      #10'and p.idfornecedores = f.idfornecedores'
      #10'and i.idmateriais = m.idmateriais'
      'and p.idusuarios = u.idusuarios'
      #10'order by p.idcompras')
    object TPadraoidcompras: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idcompras'
      Origin = 'idcompras'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object TPadraoidfornecedores: TIntegerField
      FieldName = 'idfornecedores'
      Origin = 'idfornecedores'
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
    object TPadraonf: TStringField
      FieldName = 'nf'
      Origin = 'nf'
      Required = True
      Size = 8
    end
    object TPadraoserie: TStringField
      FieldName = 'serie'
      Origin = 'serie'
      Required = True
      Size = 3
    end
    object TPadraodata: TDateField
      FieldName = 'data'
      Origin = '`data`'
      Required = True
    end
    object TPadraototalnf: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'totalnf'
      Origin = 'totalnf'
      Precision = 18
      Size = 2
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
    object TPadraoidmateriais: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'idmateriais'
      Origin = 'idmateriais'
      ProviderFlags = []
      ReadOnly = True
    end
    object TPadraodescricaomat: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricaomat'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object TPadraoidunidades: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'idunidades'
      Origin = 'idunidades'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object TPadraoqtde: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtde'
      ProviderFlags = []
      ReadOnly = True
      Precision = 8
      Size = 2
    end
    object TPadraonrcert: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nrcert'
      Origin = 'nrcert'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object TPadraopdfcqmp: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'pdfcqmp'
      Origin = 'pdfcqmp'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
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
        Height = 18.897650000000000000
        Top = 306.141930000000000000
        object TPadraodescricaomat: TfrxMemoView
          Width = 400.630180000000000000
          Height = 15.118120000000000000
          DataField = 'descricaomat'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."descricaomat"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidunidades: TfrxMemoView
          Left = 408.189240000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          DataField = 'idunidades'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."idunidades"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoqtde: TfrxMemoView
          Left = 480.000310000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'qtde'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[TPadrao."qtde"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraonrcert: TfrxMemoView
          Left = 559.370440000000000000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          DataField = 'nrcert'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[TPadrao."nrcert"]')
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
        Fill.BackColor = 14803425
        Top = 385.512060000000000000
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
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Fill.BackColor = 14803425
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 75.590600000000000000
        ParentFont = False
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        Condition = 'TPadrao."idcompras"'
        KeepTogether = True
        object TPadraoidcompras: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.000000000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'C'#243'd: [TPadrao."idcompras"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoidfornecedores: TfrxMemoView
          Left = 75.590600000000000000
          Top = 3.000000000000000000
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
            'Fornecedor: [TPadrao."idfornecedores"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraorazaosocial: TfrxMemoView
          Left = 196.535560000000000000
          Top = 3.000000000000000000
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
        object TPadraonf: TfrxMemoView
          Left = 3.779530000000000000
          Top = 24.677180000000000000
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
            'Nota Fiscal: [TPadrao."nf"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoserie: TfrxMemoView
          Left = 154.960730000000000000
          Top = 24.677180000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataField = 'serie'
          DataSet = DSRPadrao
          DataSetName = 'TPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[TPadrao."serie"]')
          ParentFont = False
          WordWrap = False
        end
        object TPadraodata: TfrxMemoView
          Left = 196.535560000000000000
          Top = 24.677180000000000000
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
        object TPadraototalnf: TfrxMemoView
          Left = 370.393940000000000000
          Top = 24.677180000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'totalnf'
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
            '[TPadrao."totalnf"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo1: TfrxMemoView
          Left = 313.700990000000000000
          Top = 25.456710000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total NF:')
          ParentFont = False
          WordWrap = False
        end
        object TPadraoapelido: TfrxMemoView
          Left = 476.220780000000000000
          Top = 24.677180000000000000
          Width = 200.315090000000000000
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
        object Line2: TfrxLineView
          Left = 2.779530000000000000
          Top = 45.354360000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 49.133890000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Material')
          ParentFont = False
        end
        object Line6: TfrxLineView
          Left = 3.779530000000000000
          Top = 67.811070000000000000
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          Left = 408.189240000000000000
          Top = 49.133890000000000000
          Width = 49.133890000000000000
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
        object Memo14: TfrxMemoView
          Left = 480.000310000000000000
          Top = 49.133890000000000000
          Width = 71.811070000000000000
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
        object Memo15: TfrxMemoView
          Left = 561.149970000000000000
          Top = 49.133890000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#186' Certificado')
          ParentFont = False
        end
        object Line7: TfrxLineView
          Width = 714.331170000000000000
          Color = clBlack
          Diagonal = True
        end
      end
    end
  end
  inherited Cliente: TFDQuery
    SQL.Strings = (
      'select * from materiais'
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
