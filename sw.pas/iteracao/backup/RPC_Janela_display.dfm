object RPCJanelaDisplay: TRPCJanelaDisplay
  Left = 239
  Top = 81
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = []
  BorderWidth = 2
  Caption = 'RPCJanelaDisplay'
  ClientHeight = 583
  ClientWidth = 809
  Color = clBtnFace
  Constraints.MinHeight = 520
  Constraints.MinWidth = 700
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object PanelRMS: TPanel
    Left = 370
    Top = 265
    Width = 436
    Height = 161
    BevelInner = bvLowered
    DockSite = True
    DragMode = dmAutomatic
    TabOrder = 3
    object Label11: TLabel
      Left = 257
      Top = 15
      Width = 106
      Height = 13
      Caption = 'Pontos enviados (DA):'
    end
    object lb_PtDA: TLabel
      Left = 367
      Top = 15
      Width = 39
      Height = 13
      Caption = 'lb_PtDA'
    end
    object Label14: TLabel
      Left = 262
      Top = 35
      Width = 71
      Height = 13
      Caption = 'DA_Buff_USB:'
      OnClick = Label14Click
    end
    object lb_DA_Buff_USB: TLabel
      Left = 341
      Top = 35
      Width = 82
      Height = 13
      Caption = 'lb_DA_Buff_USB'
    end
    object Label15: TLabel
      Left = 262
      Top = 50
      Width = 65
      Height = 13
      Caption = 'DA_Buff_File:'
    end
    object lb_DA_Buff_File: TLabel
      Left = 341
      Top = 50
      Width = 76
      Height = 13
      Caption = 'lb_DA_Buff_File'
    end
    object Label17: TLabel
      Left = 262
      Top = 65
      Width = 69
      Height = 13
      Caption = 'DA_Buff_Lido:'
    end
    object lb_DA_Buff_Lido: TLabel
      Left = 341
      Top = 65
      Width = 80
      Height = 13
      Caption = 'lb_DA_Buff_Lido'
    end
    object lb_PtAD: TLabel
      Left = 125
      Top = 15
      Width = 39
      Height = 13
      Caption = 'lb_PtAD'
    end
    object Label9: TLabel
      Left = 10
      Top = 15
      Width = 109
      Height = 13
      Caption = 'Pontos recebidos (AD):'
    end
    object Label5: TLabel
      Left = 15
      Top = 35
      Width = 68
      Height = 13
      Caption = 'AD_Buff_USB'
    end
    object Label12: TLabel
      Left = 15
      Top = 50
      Width = 65
      Height = 13
      Caption = 'AD_Buff_File:'
    end
    object Label16: TLabel
      Left = 15
      Top = 65
      Width = 67
      Height = 13
      Caption = 'AD_Pos_Buff:'
    end
    object lb_AD_Pos_Buff: TLabel
      Left = 94
      Top = 65
      Width = 77
      Height = 13
      Caption = 'lb_AD_pos_Buff'
    end
    object lb_AD_Buff_file: TLabel
      Left = 94
      Top = 50
      Width = 73
      Height = 13
      Caption = 'lb_AD_Buff_file'
    end
    object lb_AD_Buff_USB: TLabel
      Left = 94
      Top = 35
      Width = 82
      Height = 13
      Caption = 'lb_AD_Buff_USB'
    end
    object PanelRampa: TPanel
      Left = 5
      Top = 95
      Width = 426
      Height = 61
      BevelInner = bvLowered
      Color = clRed
      ParentBackground = False
      TabOrder = 0
      Visible = False
      object Label4: TLabel
        Left = 10
        Top = 10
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
      object Label13: TLabel
        Left = 10
        Top = 30
        Width = 161
        Height = 13
        Caption = 'Rampeando DA'#39's para Zero.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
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
    Width = 436
    Height = 261
    BevelInner = bvLowered
    TabOrder = 4
    DesignSize = (
      436
      261)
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
      Top = 220
      Width = 98
      Height = 13
      Anchors = [akLeft, akBottom]
      Caption = 'Dura'#231#227'o do Arquivo:'
    end
    object LbDurac: TLabel
      Left = 113
      Top = 220
      Width = 80
      Height = 13
      Anchors = [akLeft, akBottom]
      Caption = '000000,000 seg '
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
      Top = 222
      Width = 48
      Height = 13
      Alignment = taRightJustify
      Anchors = [akLeft, akBottom]
      AutoSize = False
      Caption = '10 %'
    end
    object Prog1: TProgressBar
      Left = 10
      Top = 235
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
      Height = 71
      Color = clMoneyGreen
      ParentBackground = False
      TabOrder = 1
      object LbPasso: TLabel
        Left = 10
        Top = 10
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
        Top = 30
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
        Top = 50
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
    end
  end
  object BtnEncerrar: TBitBtn
    Left = 488
    Top = 528
    Width = 100
    Height = 37
    Caption = 'Cancelar'
    DoubleBuffered = True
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
    ParentDoubleBuffered = False
    TabOrder = 7
    OnClick = BtnEncerrarClick
  end
  object BtnIniciar: TBitBtn
    Left = 368
    Top = 527
    Width = 116
    Height = 38
    Caption = 'Iniciar'
    DoubleBuffered = True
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
    ParentDoubleBuffered = False
    TabOrder = 2
    OnClick = BtnIniciarClick
  end
  object BtnGrafico: TBitBtn
    Left = 593
    Top = 493
    Width = 100
    Height = 30
    Hint = 'Configurar Gr'#225'ficos'
    Caption = ' Gr'#225'ficos'
    DoubleBuffered = True
    Glyph.Data = {
      36060000424D3606000000000000360000002800000020000000100000000100
      18000000000000060000120B0000120B00000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF
      0000FF0000FFFFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF0000FFFFFF
      FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF0000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFF000000FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFF000000FFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000000000
      00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFF000000FFFF
      FFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000FFFFFF000000FFFF
      FFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFF000000000000000000FFFFFF000000FFFFFF0000000000
      00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF
      0000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    Margin = 5
    NumGlyphs = 2
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = BtnGraficoClick
  end
  object BtnVerifica: TBitBtn
    Left = 368
    Top = 493
    Width = 116
    Height = 30
    Hint = 'Verifica'#231#227'o do Sistema ( DA:Controle e AD:Aquisi'#231#227'o )'
    Caption = 'Verifica'#231#227'o'
    DoubleBuffered = True
    Glyph.Data = {
      36060000424D3606000000000000360000002800000020000000100000000100
      18000000000000060000120B0000120B000000000000000000005A0B1C5A0B1C
      5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B
      1C5A0B1C5A0B1C5A0B1C5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      0000FF0000FF0000FFBFBFBFBFBFBF0000FF0000FF0000FFBFBFBFBFBFBF0000
      FF0000FF0000FFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      0000FF0000FF0000FFBFBFBFBFBFBF0000FF0000FF0000FFBFBFBFBFBFBF0000
      FF0000FF0000FFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      0000FF0000FF0000FFBFBFBFBFBFBF0000FF0000FF0000FFBFBFBFBFBFBF0000
      FF0000FF0000FFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      0000FF0000FF0000FFBFBFBFBFBFBF0000FF0000FF0000FFBFBFBFBFBFBF0000
      FF0000FF0000FFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1C000000
      BFBFBFBFBFBFBFBFBF000000000000BFBFBFBFBFBFBFBFBF000000000000BFBF
      BFBFBFBFBFBFBF0000005A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1C000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF5A0B1C5A0B1C
      5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B1C5A0B
      1C5A0B1C5A0B1C5A0B1C5A0B1CBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
    NumGlyphs = 2
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
    Visible = False
    OnClick = BtnVerificaClick
  end
  object BtnRMS: TBitBtn
    Left = 488
    Top = 493
    Width = 100
    Height = 30
    Caption = 'Janela RMS'
    DoubleBuffered = True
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
    ParentDoubleBuffered = False
    TabOrder = 1
    OnClick = BtnRMSClick
  end
  object BtnSobrep: TBitBtn
    Left = 698
    Top = 493
    Width = 100
    Height = 30
    Hint = 'Configurar Gr'#225'ficos RMS'
    Caption = 'Sobrepor'
    DoubleBuffered = True
    NumGlyphs = 2
    ParentDoubleBuffered = False
    TabOrder = 8
    OnClick = BtnSobrepClick
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 625
    Top = 530
  end
end
