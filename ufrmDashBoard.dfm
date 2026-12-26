object frmDashboard: TfrmDashboard
  Left = 0
  Top = 0
  Caption = 'DASHBOARD'
  ClientHeight = 661
  ClientWidth = 1350
  Color = 15661809
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Product Sans'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1350
    Height = 49
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 12
      Width = 46
      Height = 17
      Caption = 'Periodo:'
    end
    object Label2: TLabel
      Left = 187
      Top = 12
      Width = 7
      Height = 17
      Caption = 'a'
    end
    object DataI: TcxDateEdit
      Left = 60
      Top = 9
      Properties.MinDate = 36526.000000000000000000
      TabOrder = 0
      TextHint = 'Data Inicial'
      Width = 121
    end
    object DataF: TcxDateEdit
      Left = 200
      Top = 9
      TabOrder = 1
      TextHint = 'Data Final'
      Width = 121
    end
    object Processar: TButton
      Left = 327
      Top = 9
      Width = 82
      Height = 25
      Caption = 'Processar'
      TabOrder = 2
      OnClick = ProcessarClick
    end
    object FecharJanela: TcxButton
      AlignWithMargins = True
      Left = 1215
      Top = 4
      Width = 131
      Height = 41
      Hint = 'Fechar Janela'
      Align = alRight
      Caption = '&Fechar Janela'
      OptionsImage.Glyph.Data = {
        36100000424D3610000000000000360000002800000020000000200000000100
        2000000000000010000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0001000000010000000200000004000000050000000600000007000000070000
        0006000000050000000400000002000000010000000100000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000001000000010000
        0003000000060000000B0000001000000015000000180000001A0000001A0000
        001800000016000000110000000C000000070000000400000001000000010000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000010000000100000003000000070000
        000E0000001706031B4D0F084595180B69D11A0B6FD91E0E87FF1E0D87FF180A
        6ED9170968D10F06449606021B4F000000190000001000000008000000040000
        0001000000010000000000000000000000000000000000000000000000000000
        000000000000000000000000000100000001000000040000000B000000150B06
        2E6B1C0F76E11F148FFF1C199AFF1A1EA4FF1A1FA5FF1823ACFF1822ACFF191E
        A5FF1A1DA3FF1B1899FF1D118DFF1A0C75E20A052C6D000000180000000D0000
        0005000000010000000100000000000000000000000000000000000000000000
        0000000000000000000100000001000000050000000D040311361C0F6ECF2119
        96FF1D21A8FF1C27B2FF1E2AB4FF202DBAFF212DBAFF232FBDFF232FBCFF202D
        B9FF202CB9FF1E2AB6FF1B26B0FF1B1FA5FF1E1492FF180B6AD10402103A0000
        0010000000060000000100000001000000000000000000000000000000000000
        00000000000000000001000000050000000E0A062455241788F02022A5FF202B
        B5FF2231BBFF2432BDFF2533BDFF2533BDFF2533BEFF2533BEFF2433BEFF2532
        BEFF2432BEFF2433BDFF2532BDFF222EBAFF1E2AB3FF1E1EA1FF1D1181F10804
        225A000000120000000600000001000000000000000000000000000000000000
        000000000000000000040000000C0A072553281C93FA2329ADFF2532BCFF2735
        BFFF2735C1FF2836BFFF2836C1FF2836C0FF2836C2FF2836C0FF2836C0FF2836
        C0FF2736C0FF2736C0FF2736BFFF2635BFFF2635BEFF2230BAFF1F25A9FF2114
        8BFA080523590000001000000005000000010000000000000000000000000000
        0000000000020000000906041638281E8CEE262FB2FF2935C0FF2A38C1FF2B38
        C2FF2A39C3FF2B39C2FF2A3AC2FF2B3AC3FF2C3AC3FF2C3AC3FF2C3AC3FF2B3A
        C3FF2B39C3FF2B3AC3FF2939C2FF2A38C2FF2938C2FF2837C0FF2634BFFF2228
        AEFF211585EF0503143E0000000C000000030000000100000000000000000000
        00010000000500000010241B77CB2B2EAFFF2C3BC2FF2D3BC4FF2E3DC4FF2D3D
        C4FF3140C5FF4556CFFF4F5ED2FF4454CEFF303FC7FF2F3EC5FF2F3EC5FF303F
        C6FF4453CEFF4D5DD3FF4555CFFF303FC5FF2C3CC3FF2D3BC4FF2B3AC3FF2A38
        C1FF2526A8FF1D1270D000000016000000070000000100000000000000000000
        00020000000A110D3465312BA5FF3040C4FF2F3FC5FF2F40C6FF3041C6FF3344
        C7FF4B5ACFFF434ABBFF3D41B2FF444CBDFF4A5AD0FF3344C8FF3344C9FF495A
        D1FF4249BAFF393BACFF3E44B6FF4958CDFF3343C7FF2F3FC5FF2E3EC5FF2E3D
        C5FF2E3CC2FF29219AFF0D08306B0000000E0000000300000001000000010000
        00040000000F2C2489DD323BBBFF3344C8FF3243C8FF3244C8FF3444C9FF4B5A
        CFFF4046B6FF9597D4FFE8E8F6FF8081CBFF4147B8FF4D5ED3FF4D5FD3FF3E45
        B7FF7E80C9FFE7E8F5FF9293D0FF3A3EB0FF4959CEFF3244C7FF3142C7FF3041
        C7FF3243C7FF2C35B6FF24187EDF000000160000000700000001000000020000
        00070E0C294E3A36ACFF3A4AC9FF3546C9FF3646CAFF3648C9FF3748CBFF4349
        B9FF9597D4FFF9F4F1FFF5ECE6FFF9F5F4FF8182CBFF4046B7FF3F45B6FF7F81
        C9FFF9F5F3FFF4EBE5FFF9F4F1FF9192D0FF3C41B3FF3648C9FF3546CAFF3445
        C9FF3344C8FF3747C7FF2F29A1FF0B0827570000000B00000002000000020000
        00091F1A59924044BBFF3E4ECCFF384ACCFF394CCBFF3A4CCCFF3B4DCCFF3B3E
        AFFFE3DADCFFE7D9D1FFF4EAE4FFF4EBE4FFF9F5F4FF7F81C9FF7F80C8FFF9F5
        F4FFF4E9E2FFF4E9E2FFF3E8E1FFE9E2E5FF3233A6FF3A4CCCFF384BCBFF384A
        CAFF3748CAFF3A4CCBFF373AB2FF181252980000000E00000003000000020000
        000B2F2882C6444FC7FF3D50CEFF3C4ECDFF3C50CFFF3D50CFFF3D51CFFF3B43
        B8FF6E68AFFFD6C2BBFFE9DAD2FFF4EBE5FFF4EBE5FFF9F6F5FFF9F6F4FFF4EA
        E4FFF4EAE3FFF4EAE3FFE5D6D0FF6A64ADFF343BB1FF3E50CEFF3C4FCDFF3B4D
        CDFF3A4DCCFF3C4ECDFF3F48C0FF251D77CA0000001100000004000000030000
        000C3A36A2EC4958CEFF4052D0FF3F52D0FF4053D0FF4054D1FF4155D1FF4255
        D1FF3940B4FF6D66AEFFD7C2BCFFE9DBD3FFF6ECE6FFF6ECE5FFF4ECE5FFF4EB
        E5FFF6EBE5FFE7D8D1FF6A63ABFF3339AEFF4054CFFF4054D0FF3F52D0FF3E52
        CFFF3D50CFFF3E50CFFF4554CBFF2F2694ED0000001300000005000000030000
        000C423CAFFA5061D5FF4154D1FF4256D1FF4356D2FF4357D2FF4458D3FF4559
        D3FF465AD2FF3E43B5FF6D67AFFFE9DAD4FFF7EDE9FFF6EDE9FFF6EDE8FFF6ED
        E6FFF4EBE5FF706AB4FF393EB1FF4559D1FF4459D3FF4358D2FF4357D2FF4256
        D1FF4054D0FF3F53D0FF4C60D3FF362CA0FA0000001300000005000000030000
        000B4541B1FA5B6DDAFF4557D3FF4559D3FF465AD4FF465BD4FF475CD4FF4A5F
        D5FF687ADDFF464BB6FF7A79C1FFF5EFE9FFF7F0E9FFF6EFE9FFF6EFE9FFF6EF
        E9FFF4ECE7FF7977BFFF3F43B1FF6578DCFF4A5ED5FF475BD4FF465AD4FF4559
        D3FF4357D2FF4356D1FF576BD8FF3830A4FA0000001200000005000000020000
        000A433FABEC6576DAFF485ED5FF475CD5FF485DD5FF5468D9FF687BDDFF8496
        E5FF5255BAFF8080C7FFFAF8F7FFF7F0EBFFF7F1EBFFF7F0EBFFF7F0EAFFF7F0
        EAFFF7F0EAFFFAF7F7FF7A7AC3FF4549B2FF7789E0FF5D70DBFF5063D8FF485D
        D5FF465BD4FF475BD4FF6372D8FF38309DED0000001100000004000000020000
        000839378FC56F7DDAFF4E63D9FF5167D8FF7084E1FF7C8FE4FF7D90E4FF5A5F
        BFFF7D7CC5FFFAF8F7FFF8F2EFFFF8F1EDFFF8F2ECFFE9DDD8FFDECEC8FFEADE
        D8FFF7F0EBFFF7F0EBFFFAF8F7FF7775C0FF4D51B6FF6B7FDFFF687CDEFF5F73
        DBFF4E62D6FF4D62D7FF6A77D5FF302B84C80000000E00000003000000010000
        00062A28668F747DD6FF6F83E1FF8092E4FF8295E5FF8295E5FF8295E6FF3A3B
        A9FFE8E2E7FFEDE3DEFFF9F2EFFFF8F3EFFFE8DDD9FF6F68ADFF6D65A9FFD8C6
        BFFFEADFD8FFF8F2ECFFF7F1ECFFEDE9EEFF2F2D9EFF6F84E2FF6E81E0FF6B7F
        DFFF677BDEFF6376DDFF6C73CFFF23205F940000000B00000003000000010000
        0004151430486F72D1FF9FB0EDFF8699E6FF879AE7FF879AE7FF889BE8FF4E53
        B7FF8179B0FFDCCBC4FFEADFDCFFE7DBD7FF6F68ADFF494DB3FF484CB3FF6C64
        A9FFD8C7C0FFE7DCD7FFEBDFD9FF7E75B0FF4245B0FF7589E2FF7287E2FF7083
        E2FF6C80E0FF889BE8FF5F5FC4FF11102D4E0000000700000002000000000000
        0002000000075757AEDAA8B5EBFF90A3E9FF8D9FE9FF8EA0E9FF8EA0E9FF8696
        E4FF4649B0FF7E75ADFFC3B1B7FF6D66ABFF4A4FB4FF8799E6FF8698E6FF474C
        B1FF6B64A9FFC2B0B6FF796FAAFF3A3CA8FF7587DEFF7A8EE5FF778BE3FF7489
        E3FF768AE3FF99A5E5FF4643A0DC0000000E0000000400000001000000000000
        0001000000042324455B7E82D9FFB0C1F2FF92A5EAFF93A5EBFF93A5EBFF93A5
        EBFF8A9AE4FF4F54B6FF3534A2FF565CBBFF8D9FE8FF8FA2EBFF8EA1EAFF899C
        E7FF5157B9FF2E2C9CFF454AB0FF7C8EE1FF8295E7FF7F92E6FF7C90E5FF798D
        E5FF9EB0EDFF6C6ECBFF1C1B4061000000080000000200000000000000000000
        000000000002000000065455A2C6A8B2E9FFA8B9F0FF97AAECFF98AAECFF98AA
        ECFF98AAECFF97AAECFF97A9ECFF96A9ECFF95A8ECFF94A7ECFF93A6EBFF91A4
        EBFF8FA3EAFF8DA0EAFF8B9FEAFF899CE9FF859AE8FF8397E8FF8194E6FF93A5
        EBFF9CA5E3FF464497C80000000C000000040000000100000000000000000000
        000000000001000000030F0F1C286B6EC5ECBDCAF2FFACBEF1FF9DAFEDFF9DAF
        EEFF9DAFEDFF9DAFEDFF9BAEEDFF9AADEDFF9AACEDFF99ABEDFF97AAEDFF96A9
        ECFF94A7ECFF91A5EBFF8FA3EAFF8CA0EAFF8A9EEAFF879BE9FF99ACEDFFB2C0
        EEFF5C5CBBED0C0C1A2D00000006000000020000000000000000000000000000
        00000000000000000001000000041D1D3646787BD5F9BFCBF2FFBCCCF5FFA1B4
        EFFFA1B3EFFFA1B3EFFFA0B3EEFF9FB1EFFF9EB1EFFF9DAFEEFF9BAEEEFF9AAD
        EEFF98ABEDFF95A9ECFF93A6ECFF90A4EBFF8EA1EAFFACBEF2FFB6C3EFFF696B
        CBFA1818324A0000000700000002000000000000000000000000000000000000
        0000000000000000000000000001000000041D1E36457074CBEEB0BAEEFFD0E0
        F9FFB5C6F3FFA5B7F0FFA5B7F0FFA3B6F0FFA3B5EFFFA1B4EFFF9FB2EFFF9EB0
        EEFF9CAEEEFF99ACEDFF97ABEDFFA6B9F0FFC7D8F7FFA8B1E9FF6466C4EE1A1A
        334A000000070000000200000001000000000000000000000000000000000000
        000000000000000000000000000000000001000000030E0F1A235E60AAC89196
        E4FFC4D0F4FFD7E7FBFFC7D7F7FFB8C8F4FFB3C4F3FFA6B8F0FFA4B7F0FFAFC0
        F2FFB1C2F2FFC0D1F6FFD2E3FAFFBFCCF2FF888EDEFF5556A6CA0D0D19280000
        0006000000020000000100000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000100000002000000052728
        4656686CBCDA878CE1FFAAB2ECFFC4D1F4FFCAD6F6FFDDECFCFFDCECFCFFC8D5
        F5FFC1CEF3FFA5AEEAFF8085DEFF6163B7DA2526475B00000007000000040000
        0002000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000001000000010000
        000300000004161728323E3F6E825F61A9C56366B2CE797EDBFC787CDAFC6064
        B1CF5C5EA9C63A3D6D8415162734000000060000000400000002000000010000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0001000000010000000200000003000000040000000500000005000000050000
        0005000000040000000400000003000000020000000100000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000001000000010000000100000001000000010000
        0001000000010000000100000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      OptionsImage.ImageIndex = 9
      SpeedButtonOptions.CanBeFocused = False
      TabOrder = 3
      TabStop = False
      OnClick = FecharJanelaClick
    end
  end
  object PanelPedidos: TPanel
    Left = 5
    Top = 54
    Width = 201
    Height = 188
    Color = 11206655
    ParentBackground = False
    TabOrder = 1
    object Shape7: TShape
      Left = 143
      Top = 165
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape6: TShape
      Left = 143
      Top = 142
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape5: TShape
      Left = 143
      Top = 119
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape4: TShape
      Left = 143
      Top = 96
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape3: TShape
      Left = 143
      Top = 73
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape2: TShape
      Left = 143
      Top = 52
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Label3: TLabel
      Left = 8
      Top = 31
      Width = 40
      Height = 17
      Caption = 'Aberto'
    end
    object Shape1: TShape
      Left = 143
      Top = 31
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object S1: TLabel
      Left = 143
      Top = 31
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object Label4: TLabel
      Left = 8
      Top = 53
      Width = 64
      Height = 17
      Caption = 'Movimento'
    end
    object Label5: TLabel
      Left = 8
      Top = 75
      Width = 59
      Height = 17
      Caption = 'Qualidade'
    end
    object Label6: TLabel
      Left = 8
      Top = 97
      Width = 97
      Height = 17
      Caption = 'Entregue Parcial:'
    end
    object Label7: TLabel
      Left = 8
      Top = 119
      Width = 114
      Height = 17
      Caption = 'Fechado e Entregue'
    end
    object Label8: TLabel
      Left = 8
      Top = 141
      Width = 119
      Height = 17
      Caption = 'Fechado em Estoque'
    end
    object Label9: TLabel
      Left = 8
      Top = 164
      Width = 122
      Height = 17
      Caption = 'Fechado pelo Usu'#225'rio'
    end
    object S2: TLabel
      Left = 143
      Top = 52
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object S3: TLabel
      Left = 143
      Top = 73
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object S4: TLabel
      Left = 143
      Top = 96
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object S5: TLabel
      Left = 143
      Top = 119
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object S6: TLabel
      Left = 143
      Top = 142
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object S7: TLabel
      Left = 143
      Top = 165
      Width = 50
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 199
      Height = 24
      Align = alTop
      Caption = 'OS por Status'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel3: TPanel
    Left = 211
    Top = 54
    Width = 201
    Height = 188
    Color = 11206655
    ParentBackground = False
    TabOrder = 2
    object Shape14: TShape
      Left = 143
      Top = 31
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape8: TShape
      Left = 143
      Top = 165
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape9: TShape
      Left = 143
      Top = 142
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape10: TShape
      Left = 143
      Top = 119
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape11: TShape
      Left = 143
      Top = 96
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape12: TShape
      Left = 143
      Top = 73
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Shape13: TShape
      Left = 143
      Top = 52
      Width = 50
      Height = 17
      Brush.Color = 8454016
      Shape = stRoundRect
    end
    object Label10: TLabel
      Left = 8
      Top = 31
      Width = 71
      Height = 17
      Caption = 'Qtde Pedido'
    end
    object Label12: TLabel
      Left = 8
      Top = 53
      Width = 90
      Height = 17
      Caption = 'Qtde a Produzir'
    end
    object Label13: TLabel
      Left = 8
      Top = 75
      Width = 89
      Height = 17
      Caption = 'Qtde Produzida'
    end
    object Label14: TLabel
      Left = 8
      Top = 97
      Width = 100
      Height = 17
      Caption = 'Qtde Descartada'
    end
    object Label15: TLabel
      Left = 8
      Top = 119
      Width = 93
      Height = 17
      Caption = 'Qtde a Entregar'
    end
    object Label16: TLabel
      Left = 8
      Top = 141
      Width = 85
      Height = 17
      Caption = 'Qtde Entregue'
    end
    object Label17: TLabel
      Left = 8
      Top = 164
      Width = 79
      Height = 17
      Caption = 'Saldo Entrega'
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 199
      Height = 24
      Align = alTop
      Caption = 'Produ'#231#227'o'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object P1: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 29
      DataBinding.DataField = 'p1'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P2: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 50
      DataBinding.DataField = 'p2'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P3: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 71
      DataBinding.DataField = 'p3'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P4: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 94
      DataBinding.DataField = 'p4'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P5: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 118
      DataBinding.DataField = 'p5'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P6: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 140
      DataBinding.DataField = 'p6'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
    object P7: TcxDBLabel
      AlignWithMargins = True
      Left = 144
      Top = 164
      DataBinding.DataField = 'p7'
      DataBinding.DataSource = DSStatusQ
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Product Sans'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
      Height = 20
      Width = 48
      AnchorX = 168
    end
  end
  object Panel5: TPanel
    Left = 4
    Top = 248
    Width = 304
    Height = 209
    Color = 11206655
    ParentBackground = False
    TabOrder = 3
    object Panel6: TPanel
      Left = 1
      Top = 1
      Width = 302
      Height = 24
      Align = alTop
      Caption = 'A Produzir'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 25
      Width = 302
      Height = 183
      Align = alClient
      DataSource = DSAProduzir
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'idordemservico'
          Title.Caption = 'OS'
          Width = 46
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'idpecas'
          Title.Caption = 'Pe'#231'a'
          Width = 152
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtde'
          Title.Caption = 'Qtde'
          Width = 62
          Visible = True
        end>
    end
  end
  object Panel7: TPanel
    Left = 310
    Top = 248
    Width = 405
    Height = 209
    Color = 11206655
    ParentBackground = False
    TabOrder = 4
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 403
      Height = 24
      Align = alTop
      Caption = 'A Entregar'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 25
      Width = 403
      Height = 183
      Align = alClient
      DataSource = DSAEntregar
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      OnDblClick = DBGrid2DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'idordemservico'
          Title.Caption = 'OS'
          Width = 46
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'idpecas'
          Title.Caption = 'Pe'#231'a'
          Width = 146
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtde'
          Title.Caption = 'Qtde'
          Width = 62
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'dataprevista'
          Title.Caption = 'Dt.Prevista'
          Visible = True
        end>
    end
  end
  object Panel9: TPanel
    Left = 717
    Top = 248
    Width = 312
    Height = 209
    Color = 11206655
    ParentBackground = False
    TabOrder = 5
    object Panel10: TPanel
      Left = 1
      Top = 1
      Width = 310
      Height = 24
      Align = alTop
      Caption = 'Em Produ'#231#227'o'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 25
      Width = 310
      Height = 183
      Align = alClient
      DataSource = DSProducao
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      OnDblClick = DBGrid3DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'idordemservico'
          Title.Caption = 'OS'
          Width = 46
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'idpecas'
          Title.Caption = 'Pe'#231'a'
          Width = 154
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtde'
          Title.Caption = 'Qtde'
          Width = 62
          Visible = True
        end>
    end
  end
  object Panel11: TPanel
    Left = 1032
    Top = 248
    Width = 309
    Height = 209
    Color = 11206655
    ParentBackground = False
    TabOrder = 6
    object Panel12: TPanel
      Left = 1
      Top = 1
      Width = 307
      Height = 24
      Align = alTop
      Caption = 'Em Qualidade'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object DBGrid4: TDBGrid
      Left = 1
      Top = 25
      Width = 307
      Height = 183
      Align = alClient
      DataSource = DSQualidade
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      OnDblClick = DBGrid4DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'idordemservico'
          Title.Caption = 'OS'
          Width = 46
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'idpecas'
          Title.Caption = 'Pe'#231'a'
          Width = 157
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtde'
          Title.Caption = 'Qtde'
          Width = 62
          Visible = True
        end>
    end
  end
  object Panel13: TPanel
    Left = 4
    Top = 460
    Width = 589
    Height = 194
    Color = 11206655
    ParentBackground = False
    TabOrder = 7
    object Panel14: TPanel
      Left = 1
      Top = 1
      Width = 587
      Height = 32
      Align = alTop
      Caption = 'Maquinas'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object DBGrid5: TDBGrid
      Left = 1
      Top = 33
      Width = 587
      Height = 160
      Align = alClient
      DataSource = DSMaquinas
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'nome'
          Title.Caption = 'Maquina'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'realizado'
          Title.Caption = 'OS Realizadas'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'pendente'
          Title.Caption = 'OS Pendentes'
          Visible = True
        end>
    end
  end
  object Panel15: TPanel
    Left = 596
    Top = 459
    Width = 746
    Height = 194
    Color = 11206655
    ParentBackground = False
    TabOrder = 8
    object Panel16: TPanel
      Left = 1
      Top = 1
      Width = 744
      Height = 32
      Align = alTop
      Caption = 'Pe'#231'as'
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Product Sans'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      object Button1: TButton
        Left = 615
        Top = 3
        Width = 75
        Height = 25
        Caption = 'Pesquisar'
        TabOrder = 0
        OnClick = Button1Click
      end
      object Edit1: TEdit
        Left = 448
        Top = 3
        Width = 153
        Height = 25
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Product Sans'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
    end
    object DBGrid6: TDBGrid
      Left = 1
      Top = 33
      Width = 744
      Height = 160
      Align = alClient
      DataSource = DSPecas
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Product Sans'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'idpecas'
          Title.Caption = 'Pe'#231'a'
          Width = 194
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtdepedido'
          Title.Caption = 'Qtde Pedido'
          Width = 89
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtdeaproduzir'
          Title.Caption = 'A Produzir'
          Width = 78
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtdeproduzida'
          Title.Caption = 'Produzida'
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'saldo'
          Title.Caption = 'Saldo'
          Width = 62
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'saldoentrega'
          Title.Caption = 'A Entregar'
          Width = 83
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'qtdedescartada'
          Title.Caption = 'Descartada'
          Width = 88
          Visible = True
        end>
    end
  end
  object DBChart1: TDBChart
    Left = 418
    Top = 55
    Width = 463
    Height = 187
    Title.Text.Strings = (
      'Gr'#225'fico de Qtde Produzida por M'#234's')
    Legend.Visible = False
    TabOrder = 9
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      28
      15
      28)
    ColorPaletteIndex = 13
    object Series1: TBarSeries
      Marks.Style = smsValue
      DataSource = Grafico
      XLabelsSource = 'mes'
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'qtdeproduzida'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'qtdeproduzida'
    end
  end
  object DBChart2: TDBChart
    Left = 887
    Top = 55
    Width = 455
    Height = 187
    Title.Text.Strings = (
      'Gr'#225'fico de Vendas por M'#234's')
    Legend.Visible = False
    TabOrder = 10
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      28
      15
      28)
    ColorPaletteIndex = 13
    object BarSeries1: TBarSeries
      Marks.Style = smsValue
      DataSource = Grafico
      XLabelsSource = 'mes'
      XValues.Name = 'X'
      XValues.Order = loAscending
      XValues.ValueSource = 'valortotal'
      YValues.Name = 'Bar'
      YValues.Order = loNone
      YValues.ValueSource = 'valortotal'
    end
  end
  object Status: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select p.status, count(*) qtde from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'group by p.status')
    Left = 759
    Top = 75
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Statusstatus: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'status'
      Origin = '`status`'
      Size = 1
    end
    object Statusqtde: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtde'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object StatusQ: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      
        'select sum(p.qtdepedido) p1,sum(p.qtdeaproduzir) p2,sum(p.qtdepr' +
        'oduzida) p3,'
      
        '       sum(p.qtdedescartada) p4,sum(p.qtdeaentregar) p5,sum(p.qt' +
        'deentregue) p6,'
      '       sum(p.saldoentrega) p7'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      '')
    Left = 823
    Top = 75
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object StatusQp1: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p1'
      Origin = 'p1'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp2: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p2'
      Origin = 'p2'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp3: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p3'
      Origin = 'p3'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp4: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p4'
      Origin = 'p4'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp5: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p5'
      Origin = 'p5'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp6: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p6'
      Origin = 'p6'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object StatusQp7: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'p7'
      Origin = 'p7'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
  end
  object DSStatusQ: TDataSource
    DataSet = StatusQ
    Left = 648
    Top = 8
  end
  object AProduzir: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      
        'select p.idordemservico, p.idpecas, (p.qtdeaproduzir - p.qtdepro' +
        'duzida) qtde'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'and (p.qtdeaproduzir - p.qtdeproduzida) > 0')
    Left = 831
    Top = 131
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object AProduziridordemservico: TFDAutoIncField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object AProduziridpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object AProduzirqtde: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtde'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object DSAProduzir: TDataSource
    DataSet = AProduzir
    Left = 632
    Top = 8
  end
  object AEntregar: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      
        'select p.idordemservico, p.idpecas, p.saldoentrega qtde, p.datap' +
        'revista'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'and p.saldoentrega > 0'
      'order by p.dataprevista desc')
    Left = 887
    Top = 131
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object AEntregaridordemservico: TFDAutoIncField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object AEntregaridpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object AEntregarqtde: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'saldoentrega'
    end
    object AEntregardataprevista: TDateField
      FieldName = 'dataprevista'
      Origin = 'dataprevista'
      Required = True
    end
  end
  object DSAEntregar: TDataSource
    DataSet = AEntregar
    Left = 640
    Top = 8
  end
  object Producao: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select p.idordemservico, p.idpecas, p.qtdeaproduzir qtde'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'and p.status = '#39'M'#39)
    Left = 751
    Top = 131
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Producaoidordemservico: TFDAutoIncField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Producaoidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object Producaoqtde: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtdeaproduzir'
    end
  end
  object DSProducao: TDataSource
    DataSet = Producao
    Left = 704
  end
  object DSQualidade: TDataSource
    DataSet = Qualidade
    Left = 768
  end
  object Qualidade: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select p.idordemservico, p.idpecas, p.qtdeaproduzir qtde'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'and p.status = '#39'Q'#39)
    Left = 903
    Top = 75
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Qualidadeidordemservico: TFDAutoIncField
      FieldName = 'idordemservico'
      Origin = 'idordemservico'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Qualidadeidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object Qualidadeqtde: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtde'
      Origin = 'qtdeaproduzir'
    end
  end
  object Maquinas: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select m.idmaquinas, m.nome,'#10
      
        '       ifnull((SELECT count(*) from movimento m1, pedidos p, ped' +
        'idositens p1 where p1.idordemservico = m1.idordemservico and p1.' +
        'idpedidos = p.idpedidos and p.datapedido >= :DATAI and p.dataped' +
        'ido <= :DATAF and m1.temporealizado <> '#39'00:00:00'#39' and m1.idmaqui' +
        'nas = m.idmaquinas group by idmaquinas ),0) realizado,'#10
      
        '       ifnull((SELECT count(*) from movimento m1, pedidos p, ped' +
        'idositens p1 where p1.idordemservico = m1.idordemservico and p1.' +
        'idpedidos = p.idpedidos and p.datapedido >= :DATAI and p.dataped' +
        'ido <= :DATAF and m1.temporealizado = '#39'00:00:00'#39' and m1.idmaquin' +
        'as = m.idmaquinas group by idmaquinas ),0) pendente'
      #10'from maquinas m'#10
      'order by m.idmaquinas')
    Left = 959
    Top = 75
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Maquinasidmaquinas: TFDAutoIncField
      FieldName = 'idmaquinas'
      Origin = 'idmaquinas'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object Maquinasnome: TStringField
      FieldName = 'nome'
      Origin = 'nome'
      Required = True
      Size = 35
    end
    object Maquinasrealizado: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'realizado'
      Origin = 'realizado'
      ProviderFlags = []
      ReadOnly = True
    end
    object Maquinaspendente: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'pendente'
      Origin = 'pendente'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object DSMaquinas: TDataSource
    DataSet = Maquinas
    Left = 776
    Top = 8
  end
  object Pecas: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      'select p.idpecas, sum(p.qtdeaproduzir) qtdeaproduzir,'
      '                  sum(p.qtdeproduzida) qtdeproduzida,'
      
        '                  (sum(p.qtdeaproduzir)-sum(p.qtdeproduzida)) sa' +
        'ldo,'
      '                  sum(p.saldoentrega) saldoentrega,'
      '                  sum(p.qtdedescartada) qtdedescartada,'
      '                  sum(p.qtdepedido) qtdepedido'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'group by p.idpecas')
    Left = 975
    Top = 131
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Pecasidpecas: TStringField
      FieldName = 'idpecas'
      Origin = 'idpecas'
      Required = True
      Size = 30
    end
    object Pecasqtdeaproduzir: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeaproduzir'
      Origin = 'qtdeaproduzir'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object Pecasqtdeproduzida: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object Pecassaldo: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'saldo'
      Origin = 'saldo'
      ProviderFlags = []
      ReadOnly = True
      Precision = 33
      Size = 0
    end
    object Pecassaldoentrega: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'saldoentrega'
      Origin = 'saldoentrega'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object Pecasqtdedescartada: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtdedescartada'
      Origin = 'qtdedescartada'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object Pecasqtdepedido: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtdepedido'
      Origin = 'qtdepedido'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
  end
  object DSPecas: TDataSource
    DataSet = Pecas
    Left = 840
    Top = 8
  end
  object Grafico: TFDQuery
    Connection = frmLutha.FDCon
    Transaction = frmLutha.FDTransaction1
    FetchOptions.AssignedValues = [evAutoFetchAll]
    FetchOptions.AutoFetchAll = afTruncate
    UpdateOptions.AssignedValues = [uvFetchGeneratorsPoint, uvGeneratorName]
    UpdateOptions.FetchGeneratorsPoint = gpImmediate
    SQL.Strings = (
      
        'select date_format(p1.datapedido, '#39'%b/%y'#39') mes, sum(p.qtdeproduz' +
        'ida) qtdeproduzida,'
      '                    sum(p.valortotal) valortotal'
      'from pedidositens p, pedidos p1'
      'where p.idpedidos = p1.idpedidos'
      'and p1.datapedido >= :DATAI'
      'and p1.datapedido <= :DATAF'
      'group by date_format(p1.datapedido, '#39'%b/%y'#39')'
      'order by p1.datapedido')
    Left = 1031
    Top = 99
    ParamData = <
      item
        Name = 'DATAI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATAF'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object Graficomes: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'mes'
      Origin = 'mes'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object Graficoqtdeproduzida: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'qtdeproduzida'
      Origin = 'qtdeproduzida'
      ProviderFlags = []
      ReadOnly = True
      Precision = 32
      Size = 0
    end
    object Graficovalortotal: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valortotal'
      Origin = 'valortotal'
      ProviderFlags = []
      ReadOnly = True
      Precision = 40
      Size = 2
    end
  end
  object DSGrafico: TDataSource
    DataSet = Grafico
    Left = 896
    Top = 8
  end
end
