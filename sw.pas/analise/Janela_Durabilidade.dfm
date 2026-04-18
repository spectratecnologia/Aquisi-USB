object JanelaDurabilidade: TJanelaDurabilidade
  Left = 396
  Top = 134
  Caption = 'C'#225'lculo de Corre'#231#227'o de Pista de Durabilidade'
  ClientHeight = 736
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  DesignSize = (
    852
    736)
  PixelsPerInch = 96
  TextHeight = 13
  object TabPerfil: TTabControl
    Left = 15
    Top = 15
    Width = 726
    Height = 401
    TabOrder = 0
    Tabs.Strings = (
      'Asfalto ( Perfil Suave)'
      'Cal'#231'amento(M'#233'dio)'
      'Terra (severo)')
    TabIndex = 2
    OnChange = TabPerfilChange
    object BoxReferencia: TGroupBox
      Left = 10
      Top = 30
      Width = 706
      Height = 276
      Caption = ' Defini'#231#227'o da Refer'#234'ncia '
      Color = clMoneyGreen
      ParentColor = False
      TabOrder = 0
      DesignSize = (
        706
        276)
      object Label5: TLabel
        Left = 530
        Top = 55
        Width = 91
        Height = 13
        Caption = 'Valor na Rodagem:'
      end
      object BtnReferencia: TSpeedButton
        Left = 556
        Top = 20
        Width = 25
        Height = 21
        Anchors = [akTop, akRight]
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000C40E0000C40E00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          88888000000000008888800333333333088880B033333333308880FB03333333
          330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
          888880BFB0000000888888000888888880008888888888888800888888888088
          8080888888888800088888888888888888888888888888888888}
        OnClick = BtnReferenciaClick
      end
      object LbCanal: TLabel
        Left = 10
        Top = 47
        Width = 35
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Canal  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object Label19: TLabel
        Left = 10
        Top = 25
        Width = 36
        Height = 13
        Caption = 'Arquivo'
      end
      object GroupRMS: TGroupBox
        Left = 10
        Top = 185
        Width = 351
        Height = 81
        Caption = ' RMS Total do Arquivo '
        TabOrder = 5
        object Label1: TLabel
          Left = 10
          Top = 50
          Width = 50
          Height = 13
          Caption = 'Toler'#226'ncia'
        end
        object Label6: TLabel
          Left = 10
          Top = 25
          Width = 51
          Height = 13
          Caption = 'Valor Calc.'
        end
        object ToleranciaRMS: TSEdit
          Tag = 1
          Left = 65
          Top = 45
          Width = 116
          Height = 21
          Hint = 'Valor C'#225'lculado do RMS do Arquivo'
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 2
          IncDecValue = 1.000000000000000000
          Maximum = 999999.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          TabStop = False
          Text = '0,00  '
          OnValueChanged = ToleranciaValueChanged
          DesignSize = (
            116
            21)
        end
        object ValRMS: TStaticText
          Left = 65
          Top = 20
          Width = 116
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          Transparent = False
        end
        object TipoTolerRMS: TRadioGroup
          Tag = 1
          Left = 215
          Top = 14
          Width = 126
          Height = 56
          Caption = 'Tipo de Toler'#226'ncia'
          ItemIndex = 0
          Items.Strings = (
            'Valores Absolutos'
            'Porcentagem (%)')
          TabOrder = 1
          TabStop = True
          OnClick = TipoTolerClick
        end
      end
      object GroupPSD: TGroupBox
        Left = 370
        Top = 80
        Width = 326
        Height = 101
        Caption = 'Definir Regi'#227'o do PSD do Arquivo '
        TabOrder = 6
        object Label3: TLabel
          Left = 15
          Top = 75
          Width = 50
          Height = 13
          Caption = 'Toler'#226'ncia'
        end
        object Label2: TLabel
          Left = 10
          Top = 25
          Width = 54
          Height = 13
          Caption = 'Freq. Inicial'
        end
        object Label4: TLabel
          Left = 15
          Top = 50
          Width = 49
          Height = 13
          Caption = 'Freq. Final'
        end
        object ToleranciaPSD: TSEdit
          Tag = 3
          Left = 70
          Top = 70
          Width = 86
          Height = 21
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 1
          IncDecValue = 1.000000000000000000
          Maximum = 999999.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          TabOrder = 2
          TabStop = False
          Text = '0,00 '
          OnValueChanged = ToleranciaValueChanged
          DesignSize = (
            86
            21)
        end
        object FreqFinal: TSEdit
          Tag = 1
          Left = 70
          Top = 45
          Width = 86
          Height = 21
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 1
          IncDecValue = 1.000000000000000000
          Maximum = 100.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          TabOrder = 1
          TabStop = False
          Text = '0,00 '
          OnValueChanged = FreqValueChanged
          DesignSize = (
            86
            21)
        end
        object FreqInicial: TSEdit
          Left = 70
          Top = 20
          Width = 86
          Height = 21
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 1
          IncDecValue = 1.000000000000000000
          Maximum = 100.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          TabOrder = 0
          TabStop = False
          Text = '0,00 '
          OnValueChanged = FreqValueChanged
          DesignSize = (
            86
            21)
        end
        object TipoTolerPSD: TRadioGroup
          Tag = 3
          Left = 185
          Top = 14
          Width = 131
          Height = 77
          Caption = 'Tipo de Toler'#226'ncia'
          ItemIndex = 0
          Items.Strings = (
            'Valores Absolutos'
            'Porcentagem (%)')
          TabOrder = 3
          TabStop = True
          OnClick = TipoTolerClick
        end
      end
      object GroupRMS_PSD: TGroupBox
        Left = 370
        Top = 185
        Width = 326
        Height = 81
        Caption = ' RMS da Regi'#227'o Selecionada do PSD '
        TabOrder = 7
        object Label7: TLabel
          Left = 10
          Top = 50
          Width = 50
          Height = 13
          Caption = 'Toler'#226'ncia'
        end
        object Label8: TLabel
          Left = 10
          Top = 25
          Width = 48
          Height = 13
          Caption = 'Valor Calc'
        end
        object ToleranciaRMS_PSD: TSEdit
          Tag = 2
          Left = 65
          Top = 45
          Width = 91
          Height = 21
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 2
          IncDecValue = 1.000000000000000000
          Maximum = 999999.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          TabOrder = 0
          Text = '0,00  '
          OnValueChanged = ToleranciaValueChanged
          DesignSize = (
            91
            21)
        end
        object ValRMS_PSD: TStaticText
          Left = 65
          Top = 20
          Width = 91
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          Transparent = False
        end
        object TipoTolerRMS_PSD: TRadioGroup
          Tag = 2
          Left = 185
          Top = 14
          Width = 131
          Height = 56
          Caption = 'Tipo de Toler'#226'ncia'
          ItemIndex = 0
          Items.Strings = (
            'Valores Absolutos'
            'Porcentagem (%)')
          TabOrder = 1
          TabStop = True
          OnClick = TipoTolerClick
        end
      end
      object GroupDano: TGroupBox
        Left = 10
        Top = 80
        Width = 351
        Height = 101
        Caption = ' Dano '
        TabOrder = 4
        object Label9: TLabel
          Left = 10
          Top = 75
          Width = 50
          Height = 13
          Caption = 'Toler'#226'ncia'
        end
        object Label10: TLabel
          Left = 10
          Top = 50
          Width = 51
          Height = 13
          Caption = 'Valor Calc.'
        end
        object Label13: TLabel
          Left = 10
          Top = 20
          Width = 52
          Height = 13
          Caption = 'Curva Fad.'
        end
        object Label14: TLabel
          Left = 185
          Top = 50
          Width = 8
          Height = 13
          Caption = '%'
        end
        object ToleranciaDano: TSEdit
          Left = 65
          Top = 70
          Width = 116
          Height = 21
          SAlignment = taRightJustify
          SButtonVisible = False
          SDecimals = 2
          SSpacingRight = 2
          IncDecValue = 1.000000000000000000
          Maximum = 999999.000000000000000000
          SRangeChecking = True
          Value = 0.000000000000000000
          TabOrder = 1
          TabStop = False
          Text = '0,00  '
          OnValueChanged = ToleranciaValueChanged
          DesignSize = (
            116
            21)
        end
        object ValDano: TStaticText
          Left = 65
          Top = 45
          Width = 116
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
          Transparent = False
        end
        object TipoTolerDano: TRadioGroup
          Left = 215
          Top = 39
          Width = 126
          Height = 56
          Caption = 'Tipo de Toler'#226'ncia'
          ItemIndex = 0
          Items.Strings = (
            'Valores Absolutos'
            'Porcentagem (%)')
          TabOrder = 2
          TabStop = True
          OnClick = TipoTolerClick
        end
        object CurvaFadiga: TStaticText
          Left = 65
          Top = 15
          Width = 231
          Height = 21
          AutoSize = False
          BevelKind = bkSoft
          Caption = 'MMMMMM '
          Color = clWindow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          TabStop = True
          OnDblClick = BtnDanoClick
        end
        object BtnDano: TBitBtn
          Left = 295
          Top = 15
          Width = 45
          Height = 20
          Caption = 'Selec.'
          TabOrder = 4
          TabStop = False
          OnClick = BtnDanoClick
        end
      end
      object Percent: TSEdit
        Left = 625
        Top = 50
        Width = 70
        Height = 21
        SAlignment = taRightJustify
        SButtonVisible = False
        SDecimals = 2
        SSpacingRight = 2
        IncDecValue = 1.000000000000000000
        Maximum = 9999999.000000000000000000
        SRangeChecking = True
        Value = 0.000000000000000000
        TabOrder = 2
        Text = '0,00  '
        OnValueChanged = PercentValueChanged
        DesignSize = (
          70
          21)
      end
      object CanalReferencia: TComboBox
        Left = 50
        Top = 47
        Width = 351
        Height = 21
        ItemHeight = 13
        TabOrder = 1
        OnChange = CanalChange
      end
      object ArquivoReferencia: TStaticText
        Left = 50
        Top = 20
        Width = 506
        Height = 21
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Arquivo de referencia'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        TabStop = True
        OnDblClick = BtnReferenciaClick
      end
      object BtnCalcularRef: TBitBtn
        Left = 605
        Top = 15
        Width = 86
        Height = 25
        Caption = 'Calcular Refer.'
        TabOrder = 3
        OnClick = BtnCalcularRefClick
      end
    end
    object BoxControle: TGroupBox
      Left = 10
      Top = 315
      Width = 706
      Height = 76
      Caption = ' Rodagem de Controle '
      Color = clSkyBlue
      ParentColor = False
      TabOrder = 1
      DesignSize = (
        706
        76)
      object BtnControle: TSpeedButton
        Left = 671
        Top = 20
        Width = 25
        Height = 21
        Anchors = [akTop, akRight]
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000C40E0000C40E00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          88888000000000008888800333333333088880B033333333308880FB03333333
          330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
          888880BFB0000000888888000888888880008888888888888800888888888088
          8080888888888800088888888888888888888888888888888888}
        OnClick = BtnControleClick
      end
      object LbCanal2: TLabel
        Left = 10
        Top = 47
        Width = 35
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Canal  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object Label20: TLabel
        Left = 10
        Top = 25
        Width = 36
        Height = 13
        Caption = 'Arquivo'
      end
      object CanalControle: TComboBox
        Tag = 1
        Left = 50
        Top = 47
        Width = 351
        Height = 21
        ItemHeight = 13
        TabOrder = 1
        OnChange = CanalChange
      end
      object ArquivoControle: TStaticText
        Left = 50
        Top = 20
        Width = 621
        Height = 21
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Arquivo de referencia'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 0
        TabStop = True
        Transparent = False
        OnDblClick = BtnControleClick
      end
      object BtnCalcularData: TBitBtn
        Left = 590
        Top = 45
        Width = 105
        Height = 25
        Caption = 'Calcular Resultados'
        TabOrder = 2
        OnClick = BtnCalcularDataClick
      end
    end
  end
  object GroupResult: TGroupBox
    Left = 15
    Top = 430
    Width = 821
    Height = 286
    Caption = ' Resultados '
    Color = clActiveBorder
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMenuText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 1
    object Label11: TLabel
      Left = 5
      Top = 115
      Width = 61
      Height = 13
      Caption = 'RMS Total'
    end
    object Label15: TLabel
      Left = 10
      Top = 135
      Width = 57
      Height = 13
      Caption = 'RMS PSD'
    end
    object Label16: TLabel
      Left = 35
      Top = 95
      Width = 31
      Height = 13
      Caption = 'Dano'
    end
    object Label17: TLabel
      Left = 40
      Top = 160
      Width = 26
      Height = 13
      Caption = 'PSD'
    end
    object Label18: TLabel
      Left = 10
      Top = 23
      Width = 216
      Height = 13
      Caption = 'Par'#226'metro para avalia'#231#227'o da rodagem'
    end
    object GroupSuave: TGroupBox
      Left = 70
      Top = 50
      Width = 241
      Height = 226
      Caption = 'Asfalto (suave)'
      Color = clMoneyGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 0
      object StaticText15: TStaticText
        Left = 90
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Controle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
        Transparent = False
      end
      object StaticText14: TStaticText
        Left = 5
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Refer'#234'ncia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        Transparent = False
      end
      object RefDano0: TStaticText
        Left = 5
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Transparent = False
      end
      object RefRMS0: TStaticText
        Left = 5
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Transparent = False
      end
      object RefRMS_PSD0: TStaticText
        Left = 5
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Transparent = False
      end
      object ValPSD0: TStaticText
        Left = 5
        Top = 105
        Width = 231
        Height = 21
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'StaticText1'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 3
        Transparent = False
      end
      object ValDano0: TStaticText
        Left = 90
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Transparent = False
      end
      object ValRMS0: TStaticText
        Left = 90
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Transparent = False
      end
      object ValRMS_PSD0: TStaticText
        Left = 90
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Transparent = False
      end
      object StaticText2: TStaticText
        Left = 175
        Top = 22
        Width = 60
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Erro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        Transparent = False
      end
      object ErroDano0: TStaticText
        Left = 175
        Top = 40
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 10
        Transparent = False
      end
      object ErroRMS0: TStaticText
        Left = 175
        Top = 60
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clRed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 11
        Transparent = False
      end
      object ErroRMS_PSD0: TStaticText
        Left = 175
        Top = 80
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 12
        Transparent = False
      end
      object Rodagem: TGroupBox
        Left = 25
        Top = 130
        Width = 191
        Height = 81
        Caption = 'Rodagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        object label30: TLabel
          Left = 10
          Top = 24
          Width = 46
          Height = 16
          Caption = 'Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object TextToler0: TLabel
          Left = 10
          Top = 49
          Width = 55
          Height = 16
          Caption = 'Sugerida'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object NewVal0: TStaticText
          Left = 80
          Top = 45
          Width = 101
          Height = 26
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999,00'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clYellow
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
        object OldVal0: TStaticText
          Left = 80
          Top = 20
          Width = 101
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          Transparent = False
        end
      end
    end
    object GroupMedio: TGroupBox
      Left = 320
      Top = 50
      Width = 241
      Height = 226
      Caption = ' Cal'#231'amento (m'#233'dio) '
      Color = clSkyBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      object StaticText16: TStaticText
        Left = 90
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Controle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
        Transparent = False
      end
      object StaticText17: TStaticText
        Left = 5
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Refer'#234'ncia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        Transparent = False
      end
      object RefDano1: TStaticText
        Left = 5
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Transparent = False
      end
      object RefRMS1: TStaticText
        Left = 5
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Transparent = False
      end
      object RefRMS_PSD1: TStaticText
        Left = 5
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Transparent = False
      end
      object ValPSD1: TStaticText
        Left = 5
        Top = 105
        Width = 231
        Height = 21
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'StaticText1'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 3
        Transparent = False
      end
      object ValDano1: TStaticText
        Left = 90
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Transparent = False
      end
      object ValRMS1: TStaticText
        Left = 90
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Transparent = False
      end
      object ValRMS_PSD1: TStaticText
        Left = 90
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99  '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Transparent = False
      end
      object StaticText7: TStaticText
        Left = 175
        Top = 22
        Width = 60
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Erro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        Transparent = False
      end
      object ErroDano1: TStaticText
        Left = 175
        Top = 40
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 10
        Transparent = False
      end
      object ErroRMS1: TStaticText
        Left = 175
        Top = 60
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 11
        Transparent = False
      end
      object ErroRMS_PSD1: TStaticText
        Left = 175
        Top = 80
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 12
        Transparent = False
      end
      object GroupBox1: TGroupBox
        Left = 25
        Top = 130
        Width = 191
        Height = 81
        Caption = 'Rodagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        object Label21: TLabel
          Left = 10
          Top = 24
          Width = 46
          Height = 16
          Caption = 'Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object TextToler1: TLabel
          Left = 10
          Top = 49
          Width = 55
          Height = 16
          Caption = 'Sugerida'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object NewVal1: TStaticText
          Left = 80
          Top = 45
          Width = 101
          Height = 26
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999,00'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clYellow
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
        object OldVal1: TStaticText
          Left = 80
          Top = 20
          Width = 101
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          Transparent = False
        end
      end
    end
    object GroupSevero: TGroupBox
      Left = 570
      Top = 50
      Width = 241
      Height = 226
      Caption = ' Terra (severo)'
      Color = clSilver
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 2
      object StaticText1: TStaticText
        Left = 90
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Controle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
        Transparent = False
      end
      object StaticText5: TStaticText
        Left = 5
        Top = 22
        Width = 85
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Refer'#234'ncia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        Transparent = False
      end
      object RefDano2: TStaticText
        Left = 5
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Transparent = False
      end
      object RefRMS2: TStaticText
        Left = 5
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Transparent = False
      end
      object RefRMS_PSD2: TStaticText
        Left = 5
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Transparent = False
      end
      object ValPSD2: TStaticText
        Left = 5
        Top = 105
        Width = 231
        Height = 21
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'StaticText1'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 3
        Transparent = False
      end
      object ValDano2: TStaticText
        Left = 90
        Top = 40
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Transparent = False
      end
      object ValRMS2: TStaticText
        Left = 90
        Top = 60
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        Transparent = False
      end
      object ValRMS_PSD2: TStaticText
        Left = 90
        Top = 80
        Width = 85
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '999999.99 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Transparent = False
      end
      object StaticText11: TStaticText
        Left = 175
        Top = 22
        Width = 60
        Height = 18
        Alignment = taCenter
        AutoSize = False
        BevelKind = bkSoft
        Caption = 'Erro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
        Transparent = False
      end
      object ErroDano2: TStaticText
        Left = 175
        Top = 40
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 10
        Transparent = False
      end
      object ErroRMS2: TStaticText
        Left = 175
        Top = 60
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 11
        Transparent = False
      end
      object ErroRMS_PSD2: TStaticText
        Left = 175
        Top = 80
        Width = 60
        Height = 21
        Alignment = taRightJustify
        AutoSize = False
        BevelKind = bkSoft
        Caption = '9999.99 '
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        TabOrder = 12
        Transparent = False
      end
      object GroupBox2: TGroupBox
        Left = 25
        Top = 130
        Width = 191
        Height = 81
        Caption = 'Rodagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        object Label23: TLabel
          Left = 10
          Top = 24
          Width = 46
          Height = 16
          Caption = 'Original'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object TextToler2: TLabel
          Left = 10
          Top = 49
          Width = 55
          Height = 16
          Caption = 'Sugerida'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object NewVal2: TStaticText
          Left = 80
          Top = 45
          Width = 101
          Height = 26
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999,00'
          Color = clBlack
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clYellow
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
          Transparent = False
        end
        object OldVal2: TStaticText
          Left = 80
          Top = 20
          Width = 101
          Height = 21
          Alignment = taRightJustify
          AutoSize = False
          BevelKind = bkSoft
          Caption = '999999.99 '
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
          Transparent = False
        end
      end
    end
    object BtnPrint: TBitBtn
      Left = 725
      Top = 10
      Width = 85
      Height = 25
      Caption = 'Imprimir'
      Enabled = False
      TabOrder = 3
    end
    object ParamAvaliacao: TComboBox
      Left = 235
      Top = 20
      Width = 201
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 4
      Text = 'Dano'
      OnChange = ParamAvaliacaoChange
      Items.Strings = (
        'Dano'
        'RMS Total do Arquivo'
        'RMS da Regi'#227'o do PSD')
    end
  end
  object BtnOk: TBitBtn
    Left = 755
    Top = 40
    Width = 80
    Height = 30
    Anchors = [akTop, akRight]
    TabOrder = 2
    Kind = bkOK
  end
  object BtnLer: TBitBtn
    Left = 755
    Top = 85
    Width = 80
    Height = 30
    Anchors = [akTop, akRight]
    Caption = 'Ler'
    TabOrder = 3
    OnClick = BtnLerClick
  end
  object BtnSalvar: TBitBtn
    Left = 755
    Top = 120
    Width = 80
    Height = 30
    Anchors = [akTop, akRight]
    Caption = 'Salvar'
    TabOrder = 4
    OnClick = BtnSalvarClick
  end
  object BtnLimpar: TBitBtn
    Left = 755
    Top = 385
    Width = 80
    Height = 30
    Anchors = [akTop, akRight]
    Caption = 'Limpar'
    TabOrder = 5
    OnClick = BtnLimparClick
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'RSP'
    FileName = '*.RSP'
    Options = [ofHideReadOnly, ofFileMustExist, ofCreatePrompt, ofNoReadOnlyReturn, ofEnableSizing]
    Left = 775
    Top = 160
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 775
    Top = 195
  end
end
