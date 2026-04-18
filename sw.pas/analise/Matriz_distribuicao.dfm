object MatrizDistribuicao: TMatrizDistribuicao
  Left = 175
  Top = 67
  BorderStyle = bsDialog
  Caption = 'Matriz de Distribuicao entre 2 Canais'
  ClientHeight = 416
  ClientWidth = 503
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 23
    Top = 10
    Width = 279
    Height = 13
    Caption = 'Sinal Temporal Origem para Calculo (*.rsp, *.drv,*.err , *.cor)'
  end
  object LabelArqEstat: TLabel
    Left = 18
    Top = 55
    Width = 154
    Height = 13
    Caption = 'Nome do Arquivo ASCII a gerar :'
  end
  object Label11: TLabel
    Left = 348
    Top = 10
    Width = 77
    Height = 13
    Caption = 'Total de Canais:'
  end
  object NCanais: TLabel
    Left = 433
    Top = 10
    Width = 18
    Height = 13
    AutoSize = False
    Caption = '      '
  end
  object Label3: TLabel
    Left = 23
    Top = 100
    Width = 48
    Height = 13
    Caption = 'Descri'#231#227'o'
  end
  object AbrirArquivo: TSpeedButton
    Left = 457
    Top = 25
    Width = 23
    Height = 22
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
    OnClick = AbrirArquivoClick
  end
  object BitBtn1: TBitBtn
    Left = 15
    Top = 374
    Width = 86
    Height = 25
    Caption = '&OK'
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
    TabOrder = 0
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 115
    Top = 374
    Width = 86
    Height = 25
    Caption = '&Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 1
  end
  object NomeArquivoTempo: TEdit
    Left = 18
    Top = 25
    Width = 438
    Height = 21
    ReadOnly = True
    TabOrder = 2
    Text = 'NomeArquivoTempo'
    OnDblClick = AbrirArquivoClick
  end
  object NomeArquivoSaida: TEdit
    Left = 18
    Top = 70
    Width = 463
    Height = 21
    TabOrder = 3
    Text = 'NomeArquivoSaida'
  end
  object Memo1: TMemo
    Left = 18
    Top = 115
    Width = 333
    Height = 71
    Lines.Strings = (
      '12345678901234567890123456789012345678901234567890'
      '2'
      '3'
      '4'
      '5')
    TabOrder = 4
  end
  object TipoResultado: TRadioGroup
    Left = 365
    Top = 115
    Width = 116
    Height = 71
    Caption = ' Tipo de Resultados '
    Items.Strings = (
      'Probabilidade (%) '
      'Tempo (segs)')
    TabOrder = 5
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 195
    Width = 466
    Height = 81
    Caption = ' Canal 1 - X '
    TabOrder = 6
    object Label2: TLabel
      Left = 15
      Top = 55
      Width = 41
      Height = 13
      AutoSize = False
      Caption = 'M'#237'nimo'
    end
    object Label4: TLabel
      Left = 185
      Top = 55
      Width = 36
      Height = 13
      Caption = 'M'#225'ximo'
    end
    object Label6: TLabel
      Left = 315
      Top = 55
      Width = 78
      Height = 13
      Caption = 'Total de Bandas'
    end
    object BandaX: TLabel
      Left = 315
      Top = 25
      Width = 31
      Height = 13
      Caption = 'Banda'
    end
    object CanalX: TComboBox
      Tag = 1
      Left = 10
      Top = 19
      Width = 296
      Height = 21
      TabOrder = 0
      OnChange = CanalXYChange
    end
    object MinX: TSEdit
      Tag = 1
      Left = 55
      Top = 50
      Width = 81
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 100.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 1
      Text = '0,000  '
      OnValueChanged = MinValueChanged
      DesignSize = (
        81
        20)
    end
    object MaxX: TSEdit
      Tag = 1
      Left = 225
      Top = 50
      Width = 76
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 100.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 2
      Text = '0,000  '
      OnValueChanged = MaxValueChanged
      DesignSize = (
        76
        20)
    end
    object NX: TSEdit
      Tag = 1
      Left = 405
      Top = 50
      Width = 46
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 128.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 3
      Text = '1  '
      OnValueChanged = NValueChanged
      DesignSize = (
        46
        20)
    end
  end
  object GroupBox2: TGroupBox
    Left = 15
    Top = 285
    Width = 466
    Height = 81
    Caption = ' Canal 2 - Y '
    TabOrder = 7
    object Label9: TLabel
      Left = 320
      Top = 55
      Width = 78
      Height = 13
      Caption = 'Total de Bandas'
    end
    object Label10: TLabel
      Left = 15
      Top = 55
      Width = 41
      Height = 13
      AutoSize = False
      Caption = 'M'#237'nimo'
    end
    object Label12: TLabel
      Left = 185
      Top = 55
      Width = 36
      Height = 13
      Caption = 'M'#225'ximo'
    end
    object BandaY: TLabel
      Left = 315
      Top = 25
      Width = 31
      Height = 13
      Caption = 'Banda'
    end
    object CanalY: TComboBox
      Tag = 2
      Left = 11
      Top = 20
      Width = 295
      Height = 21
      TabOrder = 0
    end
    object MinY: TSEdit
      Tag = 2
      Left = 55
      Top = 50
      Width = 81
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 100.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 1
      TabStop = False
      Text = '0,000  '
      OnValueChanged = MinValueChanged
      DesignSize = (
        81
        20)
    end
    object MaxY: TSEdit
      Tag = 2
      Left = 225
      Top = 50
      Width = 76
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 100.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 2
      TabStop = False
      Text = '0,000  '
      OnValueChanged = MaxValueChanged
      DesignSize = (
        76
        20)
    end
    object NY: TSEdit
      Tag = 2
      Left = 405
      Top = 50
      Width = 46
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 128.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 3
      TabStop = False
      Text = '1  '
      OnValueChanged = NValueChanged
      DesignSize = (
        46
        20)
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 459
    Top = 374
  end
end
