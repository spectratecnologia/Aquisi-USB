object JanelaAquisicao: TJanelaAquisicao
  Left = 372
  Top = 109
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderWidth = 2
  Caption = 'Digitaliza'#231#227'o de Sinais'
  ClientHeight = 642
  ClientWidth = 753
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCanResize = FormCanResize
  OnCreate = FormCreate
  OnResize = FormResize
  DesignSize = (
    753
    642)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 639
    Top = 425
    Width = 84
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Arquivo do Teste:'
  end
  object NomeArquivo: TLabel
    Left = 644
    Top = 440
    Width = 76
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'NomeArquivo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 639
    Top = 460
    Width = 75
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'In'#237'cio do Teste:'
  end
  object DataInicio: TLabel
    Left = 639
    Top = 475
    Width = 29
    Height = 16
    Anchors = [akTop, akRight]
    Caption = 'Data'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 639
    Top = 500
    Width = 89
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Dura'#231#227'o do Teste:'
  end
  object LbDuracao: TLabel
    Left = 634
    Top = 515
    Width = 116
    Height = 34
    Anchors = [akTop, akRight]
    Caption = '00:00:00'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -29
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LbPorc: TLabel
    Left = 639
    Top = 550
    Width = 109
    Height = 37
    Anchors = [akTop, akRight]
    Caption = 'LbPorc'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Label8: TLabel
    Left = 638
    Top = 385
    Width = 67
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Canais Ativos:'
  end
  object LbTotA: TLabel
    Left = 708
    Top = 382
    Width = 25
    Height = 16
    Anchors = [akTop, akRight]
    Caption = '123'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label9: TLabel
    Left = 638
    Top = 405
    Width = 62
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Total Canais:'
  end
  object LbTotC: TLabel
    Left = 708
    Top = 402
    Width = 25
    Height = 16
    Anchors = [akTop, akRight]
    Caption = '123'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LbPontos: TLabel
    Left = 670
    Top = 605
    Width = 70
    Height = 13
    Alignment = taRightJustify
    Anchors = [akTop, akRight]
    AutoSize = False
    Caption = '000000000'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Label12: TLabel
    Left = 640
    Top = 605
    Width = 28
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Atu.:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Label13: TLabel
    Left = 640
    Top = 620
    Width = 25
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Prog:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object LbProg: TLabel
    Left = 670
    Top = 620
    Width = 70
    Height = 13
    Alignment = taRightJustify
    Anchors = [akTop, akRight]
    AutoSize = False
    Caption = '000000000'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object Label17: TLabel
    Left = 640
    Top = 590
    Width = 81
    Height = 13
    Caption = 'Pontos do Teste:'
    Visible = False
  end
  object PanelTemporal: TPanel
    Left = 0
    Top = 0
    Width = 608
    Height = 641
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 12
    object Grafico1: TStrip
      Left = 1
      Top = 1
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 0
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F52B81E85EB51C83F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000100000000000000244000000000008056C0010003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        00000000000000000000092B383838382E3939395C8FC2F5285CEF3F0AD7A370
        3D0AB73F010001000000000100FFFFFF00000000000000244000000000000024
        C00500000000000000244000000000000024C001000000000000000100000000
        00000000000000000000F03F0A00000000000000000001000100000001000000
        0000000000000000010000007B14AE47E17A843F00000000000000F03F000001
        000000}
    end
    object Grafico2: TStrip
      Tag = 1
      Left = 1
      Top = 71
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 1
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F52B81E85EB51C83F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        000000000000000000000A2B38383838382E3939395C8FC2F5285CEF3F9A9999
        999999B93F010001000000000100FFFFFF000000000000002440000000000000
        24C00500000000000000244000000000000024C0010000000000000001000000
        0000000000000000000000F03F0A000000000000000000010001000000010000
        000000000000000000010000007B14AE47E17A843F00000000000000F03F0000
        01000000}
    end
    object Grafico3: TStrip
      Tag = 2
      Left = 1
      Top = 141
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 2
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        000000000000000000000A2B38383838382E3838385C8FC2F5285CEF3F9A9999
        999999B93F010001000000000100FFFFFF000000000000002440000000000000
        24C00500000000000000244000000000000024C0010000000000000001000000
        0000000000000000000000F03F0A000000000000000000010001000000010000
        000000000000000000010000007B14AE47E17A843F00000000000000F03F0000
        01000000}
    end
    object Grafico4: TStrip
      Tag = 3
      Left = 1
      Top = 211
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 3
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        00000000000000000000092B383838382E3838385C8FC2F5285CEF3F9A999999
        9999B93F010001000000000100FFFFFF00000000000000244000000000000024
        C00500000000000000244000000000000024C001000000000000000100000000
        00000000000000000000F03F0A00000000000000000001000100000001000000
        0000000000000000010000007B14AE47E17A843F00000000000000F03F000001
        000000}
    end
    object Grafico5: TStrip
      Tag = 4
      Left = 1
      Top = 281
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 4
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        00000000000000000000092B383838382E3838385C8FC2F5285CEF3F9A999999
        9999B93F010001000000000100FFFFFF00000000000000244000000000000024
        C00500000000000000244000000000000024C001000000000000000100000000
        00000000000000000000F03F0A00000000000000000001000100000001000000
        0000000000000000010000007B14AE47E17A843F00000000000000F03F000001
        000000}
    end
    object Grafico6: TStrip
      Tag = 5
      Left = 1
      Top = 351
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 5
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        00000000000000000000092B383838382E3838385C8FC2F5285CEF3F9A999999
        9999B93F010001000000000100FFFFFF00000000000000244000000000000024
        C00500000000000000244000000000000024C001000000000000000100000000
        00000000000000000000F03F0A00000000000000000001000100000001000000
        0000000000000000010000007B14AE47E17A843F00000000000000F03F000001
        000000}
    end
    object Grafico7: TStrip
      Tag = 6
      Left = 1
      Top = 421
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 6
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        00000A4D4D4D4D4D4D4D4D4D4D295C8FC2F528BC3F9A9999999999B93F000001
        000000000000000000000A2B38383838382E3838385C8FC2F5285CEF3F9A9999
        999999B93F010001000000000100FFFFFF000000000000002440000000000000
        24C00500000000000000244000000000000024C0010000000000000001000000
        0000000000000000000000F03F0A000000000000000000010001000000010000
        000000000000000000010000007B14AE47E17A843F00000000000000F03F0000
        01000000}
    end
    object Grafico8: TStrip
      Tag = 7
      Left = 1
      Top = 491
      Width = 603
      Height = 70
      DataBindings = <>
      TabOrder = 7
      OnDblClick = GraficoDblClick
      OnClick = Grafico1Click
      ControlData = {
        0600020000000100523E00003C07000047000000000F000080FF010000020001
        000000010000000000000000000100009A9999999999B93F0AD7A3703D0AC73F
        AE47E17A14AEEF3FCDCCCCCCCCCCEC3F0100000000C0C0C000000452E30B918F
        CE119DE300AA004BB8516C7400006C0000000100000058000000000000000000
        0000FFFFFFFFFFFFFFFF0000000000000000786900004C4F000020454D460000
        01006C0000000200000001000000000000000000000000000000000400000003
        00000E010000CB0000000E000000140000000000000010000000140000000000
        00000300000000000000244000000000008056C0000003000000000000000000
        0000000024400500000000000000244090010000000000000000000001000000
        0000000000007B14AE47E17A843F010000000000000000000000000000344000
        00000F0000000000000059C000000000000000009A9999999999B93F00000000
        00005940FF000000000000000B25493A254D3A25532025700825493A254D2025
        700825493A254D20257008256D2F25642F25790625622C20257902255908256D
        2F25642F25790101010000020000000100000352E30B918FCE119DE300AA004B
        B851010000009001444201000D4D532053616E73205365726966020000000000
        0000094D4E454D4F4D4D4D4D295C8FC2F528BC3F9A9999999999B93F00000100
        0000000000000000000A2B38383838382E3838385C8FC2F5285CEF3F9A999999
        9999B93F010001000000000100FFFFFF00000000000000244000000000000024
        C00500000000000000244000000000000024C001000000000000000100000000
        00000000000000000000F03F0A00000000000000000001000100000001000000
        0000000000000000010000007B14AE47E17A843F00000000000000F03F000001
        000000}
    end
  end
  object PanelDigital: TPanel
    Left = 0
    Top = 0
    Width = 608
    Height = 641
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvLowered
    BevelOuter = bvLowered
    TabOrder = 13
    DesignSize = (
      608
      641)
    object Panel01: TPanel
      Left = 2
      Top = 2
      Width = 150
      Height = 95
      Anchors = [akLeft, akTop, akRight, akBottom]
      TabOrder = 0
      DesignSize = (
        150
        95)
      object DigDescricao01: TLabel
        Left = 5
        Top = 3
        Width = 126
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel01: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor01: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade01: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts01: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel01: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel1: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel2: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label4: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = False
        end
        object Label5: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          Transparent = False
        end
        object MinVal01: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal01: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat01: TStaticText
        Left = 134
        Top = 5
        Width = 10
        Height = 10
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = ' '
        TabOrder = 2
      end
    end
    object Panel02: TPanel
      Left = 152
      Top = 2
      Width = 150
      Height = 70
      TabOrder = 1
      DesignSize = (
        150
        70)
      object DigDescricao02: TLabel
        Left = 5
        Top = 3
        Width = 126
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel02: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor02: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade02: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts02: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel02: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel3: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel4: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label6: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal02: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal02: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat02: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 10
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
      end
    end
    object Panel03: TPanel
      Left = 302
      Top = 2
      Width = 150
      Height = 70
      TabOrder = 2
      DesignSize = (
        150
        70)
      object DigDescricao03: TLabel
        Left = 5
        Top = 3
        Width = 126
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel03: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor03: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade03: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts03: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel03: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel5: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel6: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label10: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal03: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal03: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat03: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 10
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel04: TPanel
      Left = 452
      Top = 2
      Width = 150
      Height = 70
      TabOrder = 3
      DesignSize = (
        150
        70)
      object DigDescricao04: TLabel
        Left = 5
        Top = 3
        Width = 126
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel04: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor04: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade04: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts04: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel04: TPanel
        Left = 28
        Top = 29
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel7: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel8: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label14: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label15: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal04: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal04: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat04: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 10
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel05: TPanel
      Left = 2
      Top = 72
      Width = 150
      Height = 70
      TabOrder = 4
      DesignSize = (
        150
        70)
      object DigDescricao05: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel05: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor05: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade05: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts05: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel05: TPanel
        Left = 41
        Top = 31
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel9: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel10: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label18: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label19: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal05: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal05: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat05: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel06: TPanel
      Left = 152
      Top = 72
      Width = 150
      Height = 70
      TabOrder = 5
      DesignSize = (
        150
        70)
      object DigDescricao06: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel06: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor06: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade06: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts06: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel06: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel11: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel12: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label22: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label23: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal06: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal06: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat06: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel07: TPanel
      Left = 302
      Top = 72
      Width = 150
      Height = 70
      TabOrder = 6
      DesignSize = (
        150
        70)
      object DigDescricao07: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel07: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor07: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade07: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts07: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel07: TPanel
        Left = 39
        Top = 35
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel13: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel14: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label26: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal07: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal07: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat07: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel08: TPanel
      Left = 452
      Top = 72
      Width = 150
      Height = 70
      TabOrder = 7
      DesignSize = (
        150
        70)
      object DigDescricao08: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel08: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor08: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade08: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts08: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel08: TPanel
        Left = 39
        Top = 33
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel15: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel16: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label30: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal08: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal08: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat08: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel13: TPanel
      Left = 2
      Top = 212
      Width = 150
      Height = 70
      TabOrder = 8
      DesignSize = (
        150
        70)
      object DigDescricao13: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel13: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor13: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade13: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts13: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel13: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel25: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel26: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label50: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label51: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal13: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal13: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat13: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel14: TPanel
      Left = 152
      Top = 212
      Width = 150
      Height = 70
      TabOrder = 9
      DesignSize = (
        150
        70)
      object DigDescricao14: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel14: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor14: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade14: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts14: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel14: TPanel
        Left = 36
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel27: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel28: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label54: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label55: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal14: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal14: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat14: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel15: TPanel
      Left = 302
      Top = 212
      Width = 150
      Height = 70
      TabOrder = 10
      DesignSize = (
        150
        70)
      object DigDescricao15: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel15: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor15: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade15: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts15: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel15: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel29: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel30: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label58: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label59: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal15: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal15: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat15: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel16: TPanel
      Left = 452
      Top = 212
      Width = 150
      Height = 70
      TabOrder = 11
      DesignSize = (
        150
        70)
      object DigDescricao16: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel16: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor16: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade16: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts16: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel16: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel31: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel32: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label62: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label63: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal16: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal16: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat16: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel09: TPanel
      Left = 2
      Top = 142
      Width = 150
      Height = 70
      TabOrder = 12
      DesignSize = (
        150
        70)
      object DigDescricao09: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel09: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor09: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade09: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts09: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel09: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel17: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel18: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label34: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label35: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal09: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal09: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat09: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel10: TPanel
      Left = 152
      Top = 142
      Width = 150
      Height = 70
      TabOrder = 13
      DesignSize = (
        150
        70)
      object DigDescricao10: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel10: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor10: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade10: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts10: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel10: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel19: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel20: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label38: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label39: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal10: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal10: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat10: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel11: TPanel
      Left = 302
      Top = 142
      Width = 150
      Height = 70
      TabOrder = 14
      DesignSize = (
        150
        70)
      object DigDescricao11: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel11: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor11: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade11: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts11: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel11: TPanel
        Left = 42
        Top = 35
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel21: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel22: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label42: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label43: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal11: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal11: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat11: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel12: TPanel
      Left = 452
      Top = 142
      Width = 150
      Height = 70
      TabOrder = 15
      DesignSize = (
        150
        70)
      object DigDescricao12: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel12: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor12: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade12: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts12: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel12: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel23: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel24: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label46: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label47: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal12: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal12: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat12: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel29: TPanel
      Left = 2
      Top = 492
      Width = 150
      Height = 70
      TabOrder = 16
      DesignSize = (
        150
        70)
      object DigDescricao29: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel29: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor29: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade29: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts29: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel29: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel57: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel58: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label114: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label115: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal29: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal29: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat29: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel25: TPanel
      Left = 2
      Top = 422
      Width = 150
      Height = 70
      TabOrder = 17
      DesignSize = (
        150
        70)
      object DigDescricao25: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel25: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor25: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade25: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts25: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel25: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel49: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel50: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label98: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label99: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal25: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal25: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat25: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel21: TPanel
      Left = 2
      Top = 352
      Width = 150
      Height = 70
      TabOrder = 18
      DesignSize = (
        150
        70)
      object DigDescricao21: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel21: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor21: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade21: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts21: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel21: TPanel
        Left = 41
        Top = 31
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel41: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel42: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label82: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label83: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal21: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal21: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat21: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel17: TPanel
      Left = 2
      Top = 282
      Width = 150
      Height = 70
      TabOrder = 19
      DesignSize = (
        150
        70)
      object DigDescricao17: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel17: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor17: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade17: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts17: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel17: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel33: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel34: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label66: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label67: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal17: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal17: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat17: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel18: TPanel
      Left = 152
      Top = 282
      Width = 150
      Height = 70
      TabOrder = 20
      DesignSize = (
        150
        70)
      object DigDescricao18: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel18: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor18: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade18: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts18: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel18: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel35: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel36: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label70: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label71: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal18: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal18: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat18: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel19: TPanel
      Left = 302
      Top = 282
      Width = 150
      Height = 70
      TabOrder = 21
      DesignSize = (
        150
        70)
      object DigDescricao19: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel19: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor19: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade19: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts19: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel19: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel37: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel38: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label74: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label75: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal19: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal19: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat19: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel20: TPanel
      Left = 452
      Top = 282
      Width = 150
      Height = 70
      TabOrder = 22
      DesignSize = (
        150
        70)
      object DigDescricao20: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel20: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor20: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade20: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts20: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel20: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel39: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel40: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label78: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label79: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal20: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal20: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat20: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel24: TPanel
      Left = 452
      Top = 352
      Width = 150
      Height = 70
      TabOrder = 23
      DesignSize = (
        150
        70)
      object DigDescricao24: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel24: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor24: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade24: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts24: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel24: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel47: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel48: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label94: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label95: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal24: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal24: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat24: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel32: TPanel
      Left = 452
      Top = 492
      Width = 150
      Height = 70
      TabOrder = 24
      DesignSize = (
        150
        70)
      object DigDescricao32: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel32: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor32: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade32: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts32: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel32: TPanel
        Left = 36
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel63: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel64: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label126: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label127: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal32: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal32: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat32: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel31: TPanel
      Left = 302
      Top = 492
      Width = 150
      Height = 70
      TabOrder = 25
      DesignSize = (
        150
        70)
      object DigDescricao31: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel31: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor31: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade31: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts31: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel31: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel61: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel62: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label122: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label123: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal31: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal31: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat31: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel27: TPanel
      Left = 302
      Top = 422
      Width = 150
      Height = 70
      TabOrder = 26
      DesignSize = (
        150
        70)
      object DigDescricao27: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel27: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor27: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade27: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts27: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel27: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel53: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel54: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label106: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label107: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal27: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal27: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat27: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel23: TPanel
      Left = 302
      Top = 352
      Width = 150
      Height = 70
      TabOrder = 27
      DesignSize = (
        150
        70)
      object DigDescricao23: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel23: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor23: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade23: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts23: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel23: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel45: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel46: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label90: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label91: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal23: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal23: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat23: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel22: TPanel
      Left = 152
      Top = 352
      Width = 150
      Height = 70
      TabOrder = 28
      DesignSize = (
        150
        70)
      object DigDescricao22: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel22: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor22: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade22: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts22: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel22: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel43: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel44: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label86: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label87: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal22: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal22: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat22: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel26: TPanel
      Left = 152
      Top = 422
      Width = 150
      Height = 70
      TabOrder = 29
      DesignSize = (
        150
        70)
      object DigDescricao26: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel26: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor26: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade26: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts26: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel26: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel51: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel52: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label102: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label103: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal26: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal26: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat26: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel30: TPanel
      Left = 152
      Top = 492
      Width = 150
      Height = 70
      TabOrder = 30
      DesignSize = (
        150
        70)
      object DigDescricao30: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel30: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor30: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade30: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 13
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object DigVolts30: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel30: TPanel
        Left = 41
        Top = 26
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel59: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel60: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label118: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label119: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal30: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal30: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat30: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
    object Panel28: TPanel
      Left = 452
      Top = 422
      Width = 150
      Height = 70
      TabOrder = 31
      DesignSize = (
        150
        70)
      object DigDescricao28: TLabel
        Left = 5
        Top = 3
        Width = 131
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao1'
        Transparent = False
        OnClick = DescricaoCanalClick
      end
      object DigPanel28: TPanel
        Left = 3
        Top = 18
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        BiDiMode = bdLeftToRight
        Color = clBlack
        ParentBiDiMode = False
        ParentBackground = False
        TabOrder = 0
        object DigValor28: TLabel
          Left = 2
          Top = 15
          Width = 136
          Height = 32
          Alignment = taRightJustify
          AutoSize = False
          Caption = '+8888.00'
          Color = clBlack
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigUnidade28: TLabel
          Left = 53
          Top = 2
          Width = 85
          Height = 11
          Alignment = taRightJustify
          AutoSize = False
          Caption = '8888888888'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindow
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = False
        end
        object DigVolts28: TStaticText
          Left = 2
          Top = 2
          Width = 50
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSunken
          Caption = '+10.00 V '
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
      end
      object LimPanel28: TPanel
        Left = 41
        Top = 33
        Width = 144
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 1
        DesignSize = (
          144
          49)
        object Bevel55: TBevel
          Left = 0
          Top = 10
          Width = 143
          Height = 11
          Shape = bsBottomLine
          Style = bsRaised
        end
        object Bevel56: TBevel
          Left = 71
          Top = 0
          Width = 11
          Height = 50
          Shape = bsLeftLine
        end
        object Label110: TLabel
          Left = 20
          Top = 5
          Width = 35
          Height = 13
          Caption = 'M'#237'nimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label111: TLabel
          Left = 90
          Top = 5
          Width = 36
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'M'#225'ximo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MinVal28: TLabel
          Left = 1
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object MaxVal28: TLabel
          Left = 73
          Top = 25
          Width = 69
          Height = 16
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          Caption = '+8888.888'
          Font.Charset = ANSI_CHARSET
          Font.Color = clYellow
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object CalStat28: TStaticText
        Left = 135
        Top = 5
        Width = 10
        Height = 11
        Anchors = [akTop, akRight]
        AutoSize = False
        BorderStyle = sbsSingle
        TabOrder = 2
        Transparent = False
      end
    end
  end
  object ScrollBar1: TScrollBar
    Left = 609
    Top = 1
    Width = 16
    Height = 641
    Cursor = crHandPoint
    Anchors = [akTop, akRight, akBottom]
    Kind = sbVertical
    LargeChange = 2
    Max = 96
    PageSize = 0
    TabOrder = 14
    OnChange = ScrollBar1Change
  end
  object BtnConfigurar: TBitBtn
    Left = 630
    Top = 0
    Width = 120
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '&Configurar Canais'
    TabOrder = 0
    OnClick = BtnConfigurarClick
  end
  object BtnFreq: TBitBtn
    Left = 630
    Top = 25
    Width = 120
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '&Freq'#252#234'ncia do Teste'
    TabOrder = 1
    OnClick = BtnFreqClick
  end
  object BtnPreparar: TBitBtn
    Left = 630
    Top = 50
    Width = 120
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '&Preparar Teste'
    Default = True
    TabOrder = 2
    OnClick = BtnPrepararClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object BtnTerminar: TBitBtn
    Left = 630
    Top = 80
    Width = 120
    Height = 36
    Anchors = [akTop, akRight]
    Cancel = True
    Caption = '&Terminar'
    TabOrder = 3
    OnClick = BtnTerminarClick
    Glyph.Data = {
      F2010000424DF201000000000000760000002800000024000000130000000100
      0400000000007C01000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
      3333333333388F3333333333000033334224333333333333338338F333333333
      0000333422224333333333333833338F33333333000033422222243333333333
      83333338F3333333000034222A22224333333338F33F33338F33333300003222
      A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
      38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
      2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
      0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
      333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
      33333A2224A2233333333338F338F83300003333333333A2224A333333333333
      8F338F33000033333333333A222433333333333338F338F30000333333333333
      A224333333333333338F38F300003333333333333A223333333333333338F8F3
      000033333333333333A3333333333333333383330000}
    NumGlyphs = 2
  end
  object BtnMaisGrf: TBitBtn
    Left = 630
    Top = 155
    Width = 60
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '( &+ ) Graf.'
    TabOrder = 6
    OnClick = BtnMaisGrfClick
  end
  object BtnMenosGrf: TBitBtn
    Left = 690
    Top = 155
    Width = 60
    Height = 25
    Anchors = [akTop, akRight]
    Caption = '( &- )  Graf.'
    TabOrder = 7
    OnClick = BtnMenosGrfClick
  end
  object BtnTempo: TBitBtn
    Left = 630
    Top = 130
    Width = 60
    Height = 25
    Hint = 'Apresentar os valores dos canais em gr'#225'ficos'
    Anchors = [akTop, akRight]
    Caption = '&Gr'#225'fico'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    OnClick = AlterarDisplay
  end
  object BtnDigital: TBitBtn
    Tag = 1
    Left = 630
    Top = 185
    Width = 60
    Height = 25
    Hint = 'Apresentar os valores dos canais em paineis digitais'
    Anchors = [akTop, akRight]
    Caption = '&Digital'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 8
    OnClick = AlterarDisplay
  end
  object BtnMaximos: TBitBtn
    Tag = 2
    Left = 690
    Top = 185
    Width = 60
    Height = 25
    Hint = 'Apresentar os M'#237'nimos e M'#225'ximos dos canais em paineis digitais'
    Anchors = [akTop, akRight]
    Caption = '&M'#225'ximos'
    TabOrder = 9
    OnClick = AlterarDisplay
  end
  object CondGroup: TGroupBox
    Left = 634
    Top = 215
    Width = 116
    Height = 131
    Anchors = [akTop, akRight]
    Caption = ' Condicionadores '
    TabOrder = 10
    object BtnGlobal: TToggle
      Left = 5
      Top = 15
      Width = 106
      Height = 25
      DataBindings = <>
      TabOrder = 0
      OnClick = BtnGlobalClick
      ControlData = {
        0600020006000200F50A000095020000450000000F000080000352E30B918FCE
        119DE300AA004BB851010000009001E04101000D4D532053616E732053657269
        6601C0C0C0000200000002000000C800000001C0C0C0000D4174697661722047
        6C6F62616C00000000000452E30B918FCE119DE300AA004BB8516C7400006C00
        000001000000580000000000000000000000FFFFFFFFFFFFFFFF000000000000
        0000786900004C4F000020454D46000001006C00000002000000010000000000
        0000000000000000000000040000000300000E010000CB0000000E0000001400
        0000000000001000000014000000000000000000FF00000C476C6F62616C2041
        7469766F00000000000452E30B918FCE119DE300AA004BB8516C740000000000
        00000000000000000000000000000452E30B918FCE119DE300AA004BB8516C74
        000000000000000000000000000000}
    end
    object BtnAutoBal: TBitBtn
      Left = 5
      Top = 70
      Width = 106
      Height = 25
      Caption = 'AutoBalance'
      TabOrder = 1
      OnClick = BtnAutoBalClick
    end
    object BtnCalNeg: TCWButton
      Left = 5
      Top = 100
      Width = 106
      Height = 25
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      ControlData = {
        00000200F50A00009502000044000000FF01000000020000000000010000000A
        434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
        000000000000030000000A434357456E756D456C7401000000034F6666200100
        00040000000943447261774C69737404000000050000000A434357447261774F
        626A3E0000000800008008000080060000000C43435754657874496D61676500
        0000000038816903000000000000000000000000070000000A43435744726177
        4F626A3C0000000800008008000080080000000C43435754657874496D616765
        000000001143616C696220282D29202053543930303080016A03000000000000
        000000000000090000000A434357447261774F626A3E00000008000080080000
        800A0000000C43435754657874496D616765000000001043616C696220282D29
        20535439303030130000000000000000000000000000000B0000000A43435744
        7261774F626A3E0000000F0000800F0000800C0000000C43435750696374496D
        616765000500000100000001000000020000000F0000800F0000800000000000
        000000050000000000000000000D0000000A434357456E756D456C7401000000
        024F6E1F0100000E0000000943447261774C697374040000000F0000000A4343
        57447261774F626A3E0000000800008008000080060000000000000000000000
        100000000A434357447261774F626A3E00000008000080080000800800000000
        00000000000000110000000A434357447261774F626A3C000000080000800800
        00800A0000000000000000000000120000000A434357447261774F626A3E0000
        0000FF000000FF0000130000000C43435750696374496D616765000500000100
        0000010000000200000000FF000000FF00000000000000000000050000000000
        000000000C00000000000000000000000100000001000000140000000A434357
        447261774F626A3E0000000F0000800F000080150000000C4343575069637449
        6D6167650005000001000000010000001E0100000F0000800F00008000000000
        0000000006000000000000000B00000012000000000000000000000016000000
        0A434357447261774F626A3E0000000F0000800F000080080000000000000000
        000000170000000A434357447261774F626A3E0000000F0000800F0000800A00
        00000000000000000000180000000A434357447261774F626A3E000000080000
        800F000080060000000000000000000000}
    end
    object BtnCalibra: TCWButton
      Left = 5
      Top = 40
      Width = 106
      Height = 26
      ParentColor = False
      ParentFont = False
      TabOrder = 3
      OnClick = BtnCalibraClick
      ControlData = {
        00000200F50A0000B002000044000000FF01000000020000000000010000000A
        434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
        000000000000030000000A434357456E756D456C7401000000034F6666200100
        00040000000943447261774C69737404000000050000000A434357447261774F
        626A3E0000000800008008000080060000000C43435754657874496D61676500
        0000000038816903000000000000000000000000070000000A43435744726177
        4F626A3C0000000800008008000080080000000C43435754657874496D616765
        000000000E43616C69627261E7E36F20282B2900000000000000000000000000
        000000090000000A434357447261774F626A3E00000008000080080000800A00
        00000C43435754657874496D616765000000000E43616C69627261E7E36F2028
        2B29000000000000000000000000000000000B0000000A434357447261774F62
        6A3E0000000F0000800F0000800C0000000C43435750696374496D6167650005
        00000100000001000000020000000F0000800F00008000000000000000000500
        00000000000000000D0000000A434357456E756D456C7401000000024F6E1F01
        00000E0000000943447261774C697374040000000F0000000A43435744726177
        4F626A3E0000000800008008000080060000000000000000000000100000000A
        434357447261774F626A3E000000080000800800008008000000000000000000
        0000110000000A434357447261774F626A3C00000008000080080000800A0000
        000000000000000000120000000A434357447261774F626A3E00000000FF0000
        00FF0000130000000C43435750696374496D6167650005000001000000010000
        000200000000FF000000FF00000000000000000000050000000000000000000C
        00000000000000000000000100000001000000140000000A434357447261774F
        626A3E0000000F0000800F000080150000000C43435750696374496D61676500
        05000001000000010000001E0100000F0000800F000080000000000000000006
        000000000000000B000000120000000000000000000000160000000A43435744
        7261774F626A3E0000000F0000800F0000800800000000000000000000001700
        00000A434357447261774F626A3E0000000F0000800F0000800A000000000000
        0000000000180000000A434357447261774F626A3E000000080000800F000080
        060000000000000000000000}
    end
  end
  object BtnRainflow: TBitBtn
    Left = 633
    Top = 350
    Width = 116
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Configurar Rainflow'
    TabOrder = 11
    Visible = False
    OnClick = BtnRainflowClick
  end
  object BtnEscalas: TBitBtn
    Left = 690
    Top = 130
    Width = 60
    Height = 25
    Hint = 'Definir as escalas dos gr'#225'ficos'
    Anchors = [akTop, akRight]
    Caption = '&Escalas'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = BtnEscalasClick
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 120
    OnTimer = Timer1Timer
    Left = 720
    Top = 465
  end
end
