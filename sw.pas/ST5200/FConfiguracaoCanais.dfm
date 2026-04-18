object ConfiguracaoCanais: TConfiguracaoCanais
  Left = 0
  Top = 0
  Caption = 'Configura'#231#227'o dos canais'
  ClientHeight = 571
  ClientWidth = 672
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 25
    Top = 535
    Width = 181
    Height = 13
    Caption = 'Taxa de Aquisi'#231#227'o do Teste (Hz)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object TabelaAD1: TStringGrid
    Left = 20
    Top = 45
    Width = 548
    Height = 277
    ColCount = 8
    DefaultColWidth = 30
    DefaultRowHeight = 16
    FixedCols = 3
    RowCount = 16
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected]
    ScrollBars = ssNone
    TabOrder = 0
    OnDblClick = TabelaAD1DblClick
    OnDrawCell = TabelaAD1DrawCell
    OnKeyPress = TabelaAD1KeyPress
    OnSelectCell = TabelaAD1SelectCell
    ColWidths = (
      26
      56
      78
      40
      79
      119
      69
      69)
    RowHeights = (
      16
      16
      17
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16)
  end
  object OKBitBtn: TBitBtn
    Left = 580
    Top = 50
    Width = 76
    Height = 30
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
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
  object CancelarBitBtn: TBitBtn
    Left = 580
    Top = 86
    Width = 76
    Height = 30
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
  object LerBitBtn: TBitBtn
    Left = 580
    Top = 252
    Width = 76
    Height = 30
    Hint = 'Ler Arquivo de Configura'#231#227'o'
    Caption = 'Ler Cnf'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = LerBitBtnClick
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
  end
  object SalvarBitBtn: TBitBtn
    Tag = 1
    Left = 580
    Top = 288
    Width = 76
    Height = 30
    Hint = 'Salvar configura'#231#227'o atual em arquivo'
    Caption = 'Salvar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    OnClick = SalvarBitBtnClick
    Glyph.Data = {
      E6040000424DE604000000000000360000002800000014000000140000000100
      180000000000B0040000C40E0000C40E00000000000000000000BFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
      7F000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBF0000FF0000FFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000
      0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000000000
      000000000000000000BFBFBFBFBFBFBFBFBF0000000000000000000000000000
      00BFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFFFFFFF7F00007F00007F00007F00007F0000FFFFFF0000
      00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF
      BFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFFFFFFF7F00007F00007F00007F00007F0000FFFFFF000000BFBFBF00000000
      0000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF0000000000000000
      000000007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF7F00007F
      00007F0000FFFFFF7F7F7F7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF}
  end
  object Panel8: TPanel
    Left = 225
    Top = 15
    Width = 80
    Height = 31
    Color = clSilver
    TabOrder = 5
    DesignSize = (
      80
      31)
    object Label16: TLabel
      Left = 1
      Top = 1
      Width = 78
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Tipo de Sinal'
      ExplicitWidth = 33
    end
    object Label17: TLabel
      Left = 1
      Top = 15
      Width = 78
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'a Amostrar'
      ExplicitWidth = 33
    end
  end
  object Panel9: TPanel
    Left = 185
    Top = 15
    Width = 40
    Height = 31
    Color = clSilver
    TabOrder = 6
    DesignSize = (
      40
      31)
    object Label18: TLabel
      Left = 1
      Top = 1
      Width = 35
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Canal'
      ExplicitWidth = 30
    end
    object Label19: TLabel
      Left = 1
      Top = 15
      Width = 35
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Ativo'
      ExplicitWidth = 30
    end
  end
  object Panel10: TPanel
    Left = 305
    Top = 15
    Width = 120
    Height = 31
    Color = clSilver
    TabOrder = 7
    DesignSize = (
      120
      31)
    object Label20: TLabel
      Left = 1
      Top = 1
      Width = 118
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Mnemonico'
      ExplicitWidth = 68
    end
    object Label21: TLabel
      Left = 1
      Top = 15
      Width = 118
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'do Canal'
      ExplicitWidth = 68
    end
  end
  object Panel12: TPanel
    Left = 425
    Top = 15
    Width = 70
    Height = 31
    Color = clSilver
    TabOrder = 8
    DesignSize = (
      70
      31)
    object Label24: TLabel
      Left = 1
      Top = 1
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Unidade de'
    end
    object Label25: TLabel
      Left = 1
      Top = 15
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Eng.do Canal'
    end
  end
  object Panel13: TPanel
    Left = 495
    Top = 15
    Width = 71
    Height = 31
    Color = clSilver
    TabOrder = 9
    DesignSize = (
      71
      31)
    object Label26: TLabel
      Left = 1
      Top = 1
      Width = 69
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'F.Escala'
      ExplicitWidth = 68
    end
    object Label27: TLabel
      Left = 1
      Top = 15
      Width = 69
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'p/ 10 Volts'
      ExplicitWidth = 68
    end
  end
  object Panel19: TPanel
    Left = 50
    Top = 15
    Width = 135
    Height = 31
    Color = clSilver
    TabOrder = 10
    DesignSize = (
      135
      31)
    object Label38: TLabel
      Left = 1
      Top = 1
      Width = 133
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Valor Medido'
      ExplicitWidth = 122
    end
    object Label39: TLabel
      Left = 1
      Top = 15
      Width = 69
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Volts'
      ExplicitWidth = 58
    end
    object Label40: TLabel
      Left = 55
      Top = 15
      Width = 78
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Unid.Eng.'
      ExplicitWidth = 67
    end
    object Bevel2: TBevel
      Left = 55
      Top = 15
      Width = 10
      Height = 20
      Shape = bsLeftLine
    end
  end
  object Panel26: TPanel
    Left = 20
    Top = 30
    Width = 29
    Height = 16
    Color = clSilver
    TabOrder = 11
    DesignSize = (
      29
      16)
    object Label43: TLabel
      Left = 2
      Top = 1
      Width = 24
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'C'
      ExplicitWidth = 14
    end
  end
  object GroupAuxiliar: TGroupBox
    Left = 20
    Top = 335
    Width = 546
    Height = 191
    Caption = ' Configura'#231#245'es adicionais do Canal '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
    object LabelDesc: TLabel
      Left = 15
      Top = 25
      Width = 46
      Height = 13
      Caption = 'Descri'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LbSensibilidade: TLabel
      Left = 5
      Top = 90
      Width = 111
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Sensibilidade (mV/V)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LabelGanho: TLabel
      Left = 455
      Top = 73
      Width = 60
      Height = 13
      Caption = 'Ganho Prog:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lbFTransdutor: TLabel
      Left = 20
      Top = 60
      Width = 96
      Height = 13
      Alignment = taRightJustify
      Caption = 'F.Escala Transdutor'
      FocusControl = CancelarBitBtn
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LbExcitacao: TLabel
      Left = 220
      Top = 60
      Width = 111
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Excita'#231#227'o da Ponte(V)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LbFatorK: TLabel
      Left = 220
      Top = 90
      Width = 111
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Fator de Multiplica'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LbIGain: TLabel
      Left = 15
      Top = 135
      Width = 30
      Height = 13
      Caption = 'IGain'
    end
    object LboGain: TLabel
      Left = 175
      Top = 135
      Width = 33
      Height = 13
      Caption = 'OGain'
    end
    object LbfGain: TLabel
      Left = 335
      Top = 130
      Width = 31
      Height = 13
      Caption = 'FGain'
    end
    object lb_VIgain: TLabel
      Left = 105
      Top = 135
      Width = 44
      Height = 13
      Caption = 'lb_VIgain'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lb_VOgain: TLabel
      Left = 270
      Top = 135
      Width = 48
      Height = 13
      Caption = 'lb_VOgain'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Lb_vfGain: TLabel
      Left = 475
      Top = 130
      Width = 48
      Height = 13
      Caption = 'Lb_vfGain'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object LbCOffs: TLabel
      Left = 15
      Top = 165
      Width = 29
      Height = 13
      Caption = 'COffs'
    end
    object lbFOffs: TLabel
      Left = 170
      Top = 165
      Width = 38
      Height = 13
      Caption = 'lbFOffs'
    end
    object DescricaoCanal: TEdit
      Left = 65
      Top = 25
      Width = 466
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 0
      Text = 'DescricaoCanal'
      OnExit = DescricaoCanalExit
      OnKeyPress = DescricaoCanalKeyPress
    end
    object LbGanho: TStaticText
      Left = 455
      Top = 89
      Width = 76
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'LbGanho'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      Transparent = False
    end
    object ValFTransdutor: TSEdit
      Tag = 1
      Left = 120
      Top = 55
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Value = 0.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = False
      Text = '0,000  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValSensibilidade: TSEdit
      Tag = 2
      Left = 120
      Top = 85
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Value = 0.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      TabStop = False
      Text = '0,000  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValExcitacao: TSEdit
      Tag = 3
      Left = 335
      Top = 55
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Value = 0.000000000000000000
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      TabStop = False
      Text = '0,000  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValFatorK: TSEdit
      Tag = 4
      Left = 335
      Top = 85
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Value = 0.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      TabStop = False
      Text = '0,000  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValrGage: TSEdit
      Tag = 5
      Left = 125
      Top = 60
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 400.000000000000000000
      Minimum = 100.000000000000000000
      SRangeChecking = True
      Value = 100.000000000000000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = '100,000  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValGageFactor: TSEdit
      Tag = 6
      Left = 125
      Top = 90
      Width = 90
      Height = 23
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 10.000000000000000000
      Minimum = 0.100000001490116100
      SRangeChecking = True
      Value = 0.100000001490116100
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Text = '0,100  '
      OnValueChanged = ValValueChanged
      DesignSize = (
        90
        23)
    end
    object ValIGain: TSEdit
      Left = 50
      Top = 130
      Width = 51
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 8.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 7
      TabStop = False
      Text = '1  '
      OnValueChanged = ValIGainValueChanged
      DesignSize = (
        51
        23)
    end
    object ValOGain: TSEdit
      Tag = 1
      Left = 210
      Top = 130
      Width = 56
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 7.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 8
      TabStop = False
      Text = '1  '
      OnValueChanged = ValIGainValueChanged
      DesignSize = (
        56
        23)
    end
    object ValFgain: TSEdit
      Tag = 2
      Left = 370
      Top = 125
      Width = 100
      Height = 23
      SAlignment = taRightJustify
      SDecimals = 5
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 1.000000000000000000
      Minimum = 0.333333313465118400
      SRangeChecking = True
      Value = 0.333330005407333400
      TabOrder = 9
      TabStop = False
      Text = '0,33333  '
      OnValueChanged = ValIGainValueChanged
      DesignSize = (
        100
        23)
    end
    object val_COffs: TSEdit
      Left = 50
      Top = 159
      Width = 51
      Height = 23
      SAlignment = taRightJustify
      IncDecValue = 1.000000000000000000
      Maximum = 15.000000000000000000
      Minimum = -15.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 11
      TabStop = False
      Text = '0'
      OnValueChanged = val_FOffsValueChanged
      DesignSize = (
        51
        23)
    end
    object val_FOffs: TSEdit
      Tag = 1
      Left = 210
      Top = 160
      Width = 86
      Height = 23
      SAlignment = taRightJustify
      IncDecValue = 1.000000000000000000
      Maximum = 65535.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 12
      TabStop = False
      Text = '0'
      OnValueChanged = val_FOffsValueChanged
      DesignSize = (
        86
        23)
    end
  end
  object FreqEdit: TSEdit
    Left = 210
    Top = 530
    Width = 86
    Height = 23
    SAlignment = taRightJustify
    SButtonVisible = False
    SDecimals = 1
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    SRangeChecking = True
    Value = 0.000000000000000000
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
    Text = '0,0  '
    OnValueChanged = FreqEditValueChanged
    DesignSize = (
      86
      23)
  end
  object BtnABalance: TBitBtn
    Left = 580
    Top = 130
    Width = 75
    Height = 25
    Caption = 'AutoBalance'
    TabOrder = 14
    OnClick = BtnABalanceClick
  end
  object SalvarConfigSaveDialog: TSaveDialog
    DefaultExt = 'INI'
    Filter = 'Arquivos INI|*.INI'
    Left = 582
    Top = 389
  end
  object LerConfigOpenDialog: TOpenDialog
    Filter = 'Arquivos INI|*.INI'
    Left = 582
    Top = 359
  end
  object SnapshotTimer: TTimer
    Enabled = False
    Interval = 300
    OnTimer = SnapshotTimerTimer
    Left = 579
    Top = 326
  end
  object PopupTipo: TPopupMenu
    AutoPopup = False
    Left = 580
    Top = 15
    object SinalAmplif10V1: TMenuItem
      Caption = 'Sinal Ampl. (+/- 10 V)'
      OnClick = TipoTransdutorClick
    end
    object Gage14dePonte1: TMenuItem
      Tag = 1
      Caption = 'Gage 1/4 de Ponte'
      OnClick = TipoTransdutorClick
    end
    object Gage12ponte1: TMenuItem
      Tag = 2
      Caption = 'Gage 1/2 ponte'
      OnClick = TipoTransdutorClick
    end
    object gagePteCompleta1: TMenuItem
      Tag = 3
      Caption = 'Gage Pte Completa'
      OnClick = TipoTransdutorClick
    end
    object TransdutorTipo11: TMenuItem
      Tag = 4
      Caption = 'Transdutor Tipo 1'
      OnClick = TipoTransdutorClick
    end
    object TransdutorTipo21: TMenuItem
      Tag = 5
      Caption = 'Transdutor Tipo 2'
      OnClick = TipoTransdutorClick
    end
    object ermoparTipoJ1: TMenuItem
      Tag = 6
      Caption = 'Termopar Tipo J'
      OnClick = TipoTransdutorClick
    end
    object ermopar1: TMenuItem
      Tag = 7
      Caption = 'Termopar Tipo K'
      OnClick = TipoTransdutorClick
    end
    object Cancelar1: TMenuItem
      Tag = -1
      Caption = 'Cancelar'
      OnClick = TipoTransdutorClick
    end
  end
end
