object RPCJanelaDisplay: TRPCJanelaDisplay
  Left = 239
  Top = 81
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = []
  BorderWidth = 2
  ClientHeight = 574
  ClientWidth = 913
  Color = clBtnFace
  Constraints.MinHeight = 520
  Constraints.MinWidth = 700
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnResize = FormResize
  DesignSize = (
    913
    574)
  PixelsPerInch = 96
  TextHeight = 13
  object PanelGrf: TPanel
    Left = 0
    Top = 0
    Width = 365
    Height = 565
    BevelInner = bvLowered
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Panel01: TPanel
      Left = 3
      Top = 3
      Width = 179
      Height = 69
      TabOrder = 0
      object DigDescricao01: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel01: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor01: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel02: TPanel
      Left = 183
      Top = 3
      Width = 179
      Height = 69
      TabOrder = 1
      object DigDescricao02: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel02: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor02: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel03: TPanel
      Left = 3
      Top = 73
      Width = 179
      Height = 69
      TabOrder = 2
      object DigDescricao03: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel03: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor03: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel04: TPanel
      Left = 183
      Top = 73
      Width = 179
      Height = 69
      TabOrder = 3
      object DigDescricao04: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel04: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor04: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel05: TPanel
      Left = 3
      Top = 143
      Width = 179
      Height = 69
      TabOrder = 4
      object DigDescricao05: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel05: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor05: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel06: TPanel
      Left = 183
      Top = 143
      Width = 179
      Height = 69
      TabOrder = 5
      object DigDescricao06: TLabel
        Left = 10
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel06: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor06: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel07: TPanel
      Left = 3
      Top = 213
      Width = 179
      Height = 69
      TabOrder = 6
      object DigDescricao07: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel07: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor07: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel08: TPanel
      Left = 183
      Top = 213
      Width = 179
      Height = 69
      TabOrder = 7
      object DigDescricao08: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel08: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor08: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel09: TPanel
      Left = 3
      Top = 283
      Width = 179
      Height = 69
      TabOrder = 8
      object DigDescricao09: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel09: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor09: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel10: TPanel
      Left = 183
      Top = 283
      Width = 179
      Height = 69
      TabOrder = 9
      object DigDescricao10: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel10: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor10: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel11: TPanel
      Left = 3
      Top = 353
      Width = 179
      Height = 69
      TabOrder = 10
      object DigDescricao11: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel11: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor11: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel12: TPanel
      Left = 183
      Top = 353
      Width = 179
      Height = 69
      TabOrder = 11
      object DigDescricao12: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel12: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor12: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel13: TPanel
      Left = 3
      Top = 423
      Width = 179
      Height = 69
      TabOrder = 12
      object DigDescricao13: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel13: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor13: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel14: TPanel
      Left = 183
      Top = 423
      Width = 179
      Height = 69
      TabOrder = 13
      object DigDescricao14: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel14: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor14: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel15: TPanel
      Left = 3
      Top = 493
      Width = 179
      Height = 69
      TabOrder = 14
      object DigDescricao15: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel15: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor15: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
    object Panel16: TPanel
      Left = 183
      Top = 493
      Width = 179
      Height = 69
      TabOrder = 15
      object DigDescricao16: TLabel
        Left = 5
        Top = 3
        Width = 166
        Height = 13
        AutoSize = False
        Caption = 'DigDescricao01'
        Transparent = False
      end
      object DigPanel16: TPanel
        Left = 3
        Top = 18
        Width = 173
        Height = 49
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        ParentBackground = False
        TabOrder = 0
        object DigValor16: TLabel
          Left = 2
          Top = 15
          Width = 164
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
          Width = 113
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
    end
  end
  object PanelMsg: TPanel
    Left = 370
    Top = 0
    Width = 536
    Height = 216
    BevelInner = bvLowered
    TabOrder = 3
    DesignSize = (
      536
      216)
    object Label1: TLabel
      Left = 15
      Top = 25
      Width = 140
      Height = 13
      Caption = 'Sinal de Controle (DRI) :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Titulo: TLabel
      Left = 5
      Top = 5
      Width = 174
      Height = 16
      Alignment = taCenter
      Caption = 'Fun'#231#227'o de Transfer'#234'ncia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LbDRI: TLabel
      Left = 20
      Top = 40
      Width = 85
      Height = 13
      Caption = '. Arquivo de Drive'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 15
      Top = 55
      Width = 145
      Height = 13
      Caption = 'Sinal de Resposta (RSP):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LbRSP: TLabel
      Left = 20
      Top = 70
      Width = 105
      Height = 13
      Caption = '. Arquivo de Resposta'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 180
      Width = 98
      Height = 13
      Anchors = [akLeft, akBottom]
      Caption = 'Dura'#231#227'o do Arquivo:'
      ExplicitTop = 200
    end
    object LbDurac: TLabel
      Left = 113
      Top = 180
      Width = 80
      Height = 13
      Anchors = [akLeft, akBottom]
      Caption = '000000,000 seg '
      ExplicitTop = 200
    end
    object Label8: TLabel
      Left = 15
      Top = 85
      Width = 178
      Height = 13
      Caption = 'Fun'#231#227'o de Transfer'#234'ncia (FRF)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LbFRF: TLabel
      Left = 20
      Top = 100
      Width = 80
      Height = 13
      Caption = '. Arquivo de FRF'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object LbPerc: TLabel
      Left = 373
      Top = 182
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Anchors = [akLeft, akBottom]
      AutoSize = False
      Caption = '10 %'
      ExplicitTop = 202
    end
    object Prog1: TProgressBar
      Left = 10
      Top = 195
      Width = 416
      Height = 17
      Anchors = [akLeft, akBottom]
      Step = 1
      TabOrder = 0
    end
    object PanelInfo: TPanel
      Left = 10
      Top = 120
      Width = 416
      Height = 56
      Color = clMoneyGreen
      ParentBackground = False
      TabOrder = 1
      object LbPasso: TLabel
        Left = 10
        Top = 5
        Width = 82
        Height = 13
        Caption = 'Passo 1 de 42'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LbArquivo: TLabel
        Left = 10
        Top = 20
        Width = 91
        Height = 13
        Caption = 'Arquivo 1 de 12'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object LbRepete: TLabel
        Left = 10
        Top = 35
        Width = 106
        Height = 13
        Caption = 'Repeti'#231#227'o 5 de 12'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object PanelEquiv: TPanel
        Left = 226
        Top = 5
        Width = 185
        Height = 46
        BevelOuter = bvLowered
        Color = clSkyBlue
        ParentBackground = False
        TabOrder = 0
        object Lb_DescEq: TLabel
          Left = 5
          Top = 5
          Width = 171
          Height = 13
          AutoSize = False
          Caption = 'Lb_DescEq'
        end
        object Lb_ValEq: TLabel
          Left = 5
          Top = 25
          Width = 171
          Height = 13
          AutoSize = False
          Caption = 'Lb_ValEq'
        end
      end
    end
  end
  object BtnEncerrar: TBitBtn
    Left = 488
    Top = 530
    Width = 100
    Height = 35
    Anchors = [akLeft, akBottom]
    Caption = 'Cancelar'
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
    TabOrder = 5
    OnClick = BtnEncerrarClick
  end
  object BtnIniciar: TBitBtn
    Left = 368
    Top = 530
    Width = 116
    Height = 35
    Anchors = [akLeft, akBottom]
    Caption = 'Iniciar'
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
    TabOrder = 2
    OnClick = BtnIniciarClick
  end
  object BtnContinuar: TBitBtn
    Left = 750
    Top = 530
    Width = 156
    Height = 35
    Hint = 'Verifica'#231#227'o do Sistema ( DA:Controle e AD:Aquisi'#231#227'o )'
    Anchors = [akRight, akBottom]
    Caption = 'Continuar Itera'#231#227'o'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
      33333333333F8888883F33330000324334222222443333388F3833333388F333
      000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
      F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
      223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
      3338888300003AAAAAAA33333333333888888833333333330000333333333333
      333333333333333333FFFFFF000033333333333344444433FFFF333333888888
      00003A444333333A22222438888F333338F3333800003A2243333333A2222438
      F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
      22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
      33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
      3333333333338888883333330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    Visible = False
    OnClick = BtnContinuarClick
  end
  object BtnRMS: TBitBtn
    Left = 593
    Top = 535
    Width = 128
    Height = 30
    Anchors = [akLeft, akBottom]
    Caption = 'Gr'#225'fico RMS Erro'
    Glyph.Data = {
      36060000424D3606000000000000360000002800000020000000100000000100
      18000000000000060000120B0000120B00000000000000000000BFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF408700BFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBF666666BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1C5A0B1C
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF408700408700408700BFBFBF5A0B1C5A0B
      1C5A0B1CBFBFBFBFBFBF666666666666BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF66
      6666666666666666BFBFBF666666666666666666BFBFBFBFBFBFBFBFBF5A0B1C
      5A0B1CBFBFBFBFBFBFBFBFBF408700408700BFBFBF4087004087005A0B1CBFBF
      BF5A0B1C5A0B1CBFBFBFBFBFBF666666666666BFBFBFBFBFBFBFBFBF66666666
      6666BFBFBF666666666666666666BFBFBF666666666666BFBFBFBFBFBFBFBFBF
      5A0B1CBFBFBFBFBFBF0000FF408700BFBFBFBFBFBF5A0B1C5A0B1C408700BFBF
      BFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBF666666BFBFBFBFBFBF666666666666BF
      BFBFBFBFBF666666666666666666BFBFBFBFBFBF666666BFBFBFBFBFBFBFBFBF
      5A0B1C0000FF0000FF4087000000FF0000FF0000FF5A0B1CBFBFBF408700BFBF
      BFBFBFBF5A0B1C5A0B1CBFBFBFBFBFBF66666666666666666666666666666666
      6666666666666666BFBFBF666666BFBFBFBFBFBF666666666666BFBFBF0000FF
      0000FF0000FFBFBFBF408700BFBFBFBFBFBF0000FF0000FFBFBFBF4087004087
      00408700BFBFBF0000FFBFBFBF666666666666666666BFBFBF666666BFBFBFBF
      BFBF666666666666BFBFBF666666666666666666BFBFBF6666660000FF0000FF
      BFBFBF5A0B1C5A0B1C408700BFBFBFBFBFBF5A0B1C0000FF0000FFBFBFBFBFBF
      BF408700BFBFBF0000FF666666666666BFBFBF666666666666666666BFBFBFBF
      BFBF666666666666666666BFBFBFBFBFBF666666BFBFBF6666660000FFBFBFBF
      BFBFBF408700408700BFBFBFBFBFBFBFBFBF5A0B1CBFBFBF0000FF0000FFBFBF
      BF4087000000FF0000FF666666BFBFBFBFBFBF666666666666BFBFBFBFBFBFBF
      BFBF666666BFBFBF666666666666BFBFBF666666666666666666BFBFBFBFBFBF
      BFBFBF4087005A0B1C5A0B1CBFBFBF5A0B1C5A0B1CBFBFBFBFBFBF0000FF0000
      FF0000FF408700BFBFBFBFBFBFBFBFBFBFBFBF666666666666666666BFBFBF66
      6666666666BFBFBFBFBFBF666666666666666666666666BFBFBFBFBFBF408700
      408700408700BFBFBF5A0B1C5A0B1C5A0B1CBFBFBFBFBFBFBFBFBFBFBFBF0000
      FFBFBFBF408700408700BFBFBF666666666666666666BFBFBF66666666666666
      6666BFBFBFBFBFBFBFBFBFBFBFBF666666BFBFBF666666666666408700408700
      BFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBF408700666666666666BFBFBFBFBFBFBFBFBFBFBFBF666666BF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF666666BFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
    NumGlyphs = 2
    TabOrder = 1
    OnClick = BtnRMSClick
  end
  object PanelAviso: TPanel
    Left = 370
    Top = 472
    Width = 536
    Height = 54
    BevelInner = bvLowered
    Color = clRed
    ParentBackground = False
    TabOrder = 6
    Visible = False
    object LabelRed1: TLabel
      Left = 10
      Top = 5
      Width = 123
      Height = 13
      Caption = 'Por Favor, Aguarde !!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelRed2: TLabel
      Left = 10
      Top = 25
      Width = 229
      Height = 20
      Caption = 'Rampeando DA'#39's para Zero.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object TabRPC: TPageControl
    Left = 370
    Top = 225
    Width = 536
    Height = 246
    ActivePage = TabSheet3
    TabOrder = 7
    object TabRealim: TTabSheet
      Caption = 'Valores de Realimenta'#231#227'o'
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel24: TPanel
        Left = 0
        Top = 5
        Width = 525
        Height = 211
        Color = clSkyBlue
        ParentBackground = False
        TabOrder = 0
        object TabelaRealim: TStringGrid
          Left = 5
          Top = 25
          Width = 516
          Height = 156
          ColCount = 7
          Ctl3D = True
          DefaultColWidth = 30
          DefaultRowHeight = 18
          FixedCols = 5
          RowCount = 8
          FixedRows = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Pitch = fpFixed
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssNone
          TabOrder = 0
          OnKeyPress = TabelaRealimKeyPress
          OnSelectCell = TabelaRealimSelectCell
          ColWidths = (
            23
            114
            74
            74
            74
            73
            73)
          RowHeights = (
            18
            18
            18
            18
            18
            18
            18
            18)
        end
        object Panel25: TPanel
          Left = 145
          Top = 6
          Width = 75
          Height = 20
          Caption = 'Unid.Engenh.'
          Color = clSilver
          ParentBackground = False
          TabOrder = 4
        end
        object Panel26: TPanel
          Left = 30
          Top = 6
          Width = 115
          Height = 20
          Caption = 'Mnemonico'
          Color = clSilver
          ParentBackground = False
          TabOrder = 3
        end
        object Panel27: TPanel
          Left = 220
          Top = 6
          Width = 75
          Height = 20
          Caption = 'Realm Atu %'
          Color = clSilver
          ParentBackground = False
          TabOrder = 5
        end
        object Panel28: TPanel
          Left = 295
          Top = 6
          Width = 75
          Height = 20
          Caption = 'Lim RMS Atu'
          Color = clSilver
          ParentBackground = False
          TabOrder = 6
        end
        object Panel29: TPanel
          Left = 370
          Top = 6
          Width = 75
          Height = 20
          Caption = 'Realim %'
          ParentBackground = False
          TabOrder = 7
        end
        object Panel30: TPanel
          Left = 445
          Top = 6
          Width = 75
          Height = 20
          Caption = 'Lim RMS'
          ParentBackground = False
          TabOrder = 8
        end
        object CheckPausa: TCheckBox
          Left = 25
          Top = 185
          Width = 281
          Height = 17
          Caption = 'Pausa Itera'#231#227'o ap'#243's Calcular RMS do Erro.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = CheckPausaClick
        end
        object BtnAtualizaItera: TButton
          Left = 370
          Top = 180
          Width = 150
          Height = 25
          Caption = 'Atualizar Valores Realim'
          TabOrder = 2
          OnClick = BtnAtualizaIteraClick
        end
      end
    end
    object TabERR: TTabSheet
      Caption = 'RMS do Erro da Resposta'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 213
      object Panel3: TPanel
        Left = 0
        Top = 5
        Width = 525
        Height = 206
        Color = clSkyBlue
        ParentBackground = False
        TabOrder = 0
        object TabelaErro: TStringGrid
          Left = 5
          Top = 5
          Width = 517
          Height = 193
          ColCount = 102
          Ctl3D = True
          DefaultColWidth = 69
          DefaultRowHeight = 18
          FixedCols = 3
          RowCount = 9
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Pitch = fpFixed
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssHorizontal
          TabOrder = 0
          ColWidths = (
            23
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69
            69)
          RowHeights = (
            18
            18
            18
            18
            18
            18
            18
            18
            18)
        end
      end
    end
    object TabDrive: TTabSheet
      Caption = 'RMS do Drive'
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel9: TPanel
        Left = 0
        Top = 5
        Width = 525
        Height = 206
        Color = clSkyBlue
        ParentBackground = False
        TabOrder = 0
        object TabelaDrive: TStringGrid
          Left = 5
          Top = 5
          Width = 517
          Height = 193
          ColCount = 102
          Ctl3D = True
          DefaultColWidth = 30
          DefaultRowHeight = 18
          FixedCols = 3
          RowCount = 9
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Pitch = fpFixed
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssHorizontal
          TabOrder = 0
          ColWidths = (
            23
            68
            69
            69
            69
            69
            69
            68
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30
            30)
          RowHeights = (
            18
            18
            18
            18
            18
            18
            18
            18
            18)
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Debug'
      ImageIndex = 2
      object PanelRMS: TPanel
        Left = 2
        Top = 6
        Width = 419
        Height = 155
        BevelInner = bvLowered
        Color = clMoneyGreen
        DockSite = True
        DragMode = dmAutomatic
        ParentBackground = False
        TabOrder = 0
        object Label11: TLabel
          Left = 297
          Top = 15
          Width = 54
          Height = 13
          Caption = 'Pontos DA:'
        end
        object lb_PtDA: TLabel
          Left = 355
          Top = 15
          Width = 39
          Height = 13
          Caption = 'lb_PtDA'
        end
        object Label14: TLabel
          Left = 297
          Top = 35
          Width = 50
          Height = 13
          Caption = 'Buff_USB:'
        end
        object lb_DA_USB: TLabel
          Left = 355
          Top = 35
          Width = 57
          Height = 13
          Caption = 'lb_DA_USB'
        end
        object Label15: TLabel
          Left = 297
          Top = 55
          Width = 44
          Height = 13
          Caption = 'Buff_File:'
        end
        object lb_DA_File: TLabel
          Left = 355
          Top = 55
          Width = 51
          Height = 13
          Caption = 'lb_DA_File'
        end
        object Label17: TLabel
          Left = 297
          Top = 70
          Width = 48
          Height = 13
          Caption = 'Buff_Lido:'
        end
        object lb_DA_Lido: TLabel
          Left = 355
          Top = 70
          Width = 55
          Height = 13
          Caption = 'lb_DA_Lido'
        end
        object lb_PtAD: TLabel
          Left = 70
          Top = 16
          Width = 39
          Height = 13
          Caption = 'lb_PtAD'
        end
        object Label9: TLabel
          Left = 10
          Top = 15
          Width = 54
          Height = 13
          Caption = 'Pontos AD:'
        end
        object Label5: TLabel
          Left = 10
          Top = 35
          Width = 47
          Height = 13
          Caption = 'Buff_USB'
        end
        object Label12: TLabel
          Left = 10
          Top = 55
          Width = 44
          Height = 13
          Caption = 'Buff_File:'
        end
        object Label16: TLabel
          Left = 10
          Top = 70
          Width = 46
          Height = 13
          Caption = 'Pos_Buff:'
        end
        object lb_AD_Pos: TLabel
          Left = 70
          Top = 70
          Width = 52
          Height = 13
          Caption = 'lb_AD_pos'
        end
        object lb_AD_file: TLabel
          Left = 70
          Top = 55
          Width = 48
          Height = 13
          Caption = 'lb_AD_file'
        end
        object lb_AD_USB: TLabel
          Left = 70
          Top = 35
          Width = 57
          Height = 13
          Caption = 'lb_AD_USB'
        end
        object Label6: TLabel
          Left = 145
          Top = 15
          Width = 61
          Height = 13
          Caption = 'Pontos DES:'
        end
        object lb_ptDES: TLabel
          Left = 210
          Top = 16
          Width = 46
          Height = 13
          Caption = 'lb_PtDES'
        end
        object Label10: TLabel
          Left = 145
          Top = 35
          Width = 47
          Height = 13
          Caption = 'Buff_USB'
        end
        object lb_DES_USB: TLabel
          Left = 210
          Top = 35
          Width = 64
          Height = 13
          Caption = 'lb_DES_USB'
        end
        object Label19: TLabel
          Left = 145
          Top = 55
          Width = 44
          Height = 13
          Caption = 'Buff_File:'
        end
        object lb_DES_file: TLabel
          Left = 210
          Top = 55
          Width = 55
          Height = 13
          Caption = 'lb_DES_file'
        end
        object Label21: TLabel
          Left = 145
          Top = 70
          Width = 48
          Height = 13
          Caption = 'Buff_Lido:'
        end
        object lb_DES_lido: TLabel
          Left = 210
          Top = 70
          Width = 58
          Height = 13
          Caption = 'lb_DES_lido'
        end
        object Label7: TLabel
          Left = 145
          Top = 90
          Width = 43
          Height = 13
          Caption = 'AD_Buff:'
        end
        object Label18: TLabel
          Left = 145
          Top = 105
          Width = 49
          Height = 13
          Caption = 'DES_Pos:'
        end
        object Lb_AD_Buff: TLabel
          Left = 210
          Top = 90
          Width = 58
          Height = 13
          Caption = 'Lb_AD_Buff'
        end
        object lb_DES_Pos: TLabel
          Left = 210
          Top = 105
          Width = 59
          Height = 13
          Caption = 'lb_DES_pos'
        end
        object Label23: TLabel
          Left = 145
          Top = 120
          Width = 55
          Height = 13
          Caption = 'DES_AD_p'
        end
        object lb_Des_AD_Pos: TLabel
          Left = 210
          Top = 120
          Width = 80
          Height = 13
          Caption = 'lb_DES_AD_pos'
        end
      end
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 870
    Top = 5
  end
end
