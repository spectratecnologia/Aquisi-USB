object Form2: TForm2
  Left = 183
  Top = 158
  Caption = 'Parametros para c'#225'lculo de Roseta'
  ClientHeight = 276
  ClientWidth = 564
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label4: TLabel
    Left = 405
    Top = 55
    Width = 73
    Height = 13
    Caption = 'Tipo de Roseta'
  end
  object Label5: TLabel
    Left = 150
    Top = 215
    Width = 94
    Height = 13
    Caption = 'Unidade de Tens'#227'o'
  end
  object Label2: TLabel
    Left = 410
    Top = 100
    Width = 113
    Height = 13
    Caption = 'M'#243'dulo de Elasticidade:'
  end
  object Label6: TLabel
    Left = 410
    Top = 145
    Width = 111
    Height = 13
    Caption = 'Coeficiente de Poisson:'
  end
  object Label1: TLabel
    Left = 15
    Top = 10
    Width = 140
    Height = 13
    Caption = 'Sinal Temporal de Refer'#234'ncia'
  end
  object Label11: TLabel
    Left = 260
    Top = 10
    Width = 77
    Height = 13
    Caption = 'Total de Canais:'
  end
  object NCanais: TLabel
    Left = 345
    Top = 10
    Width = 18
    Height = 13
    AutoSize = False
    Caption = '      '
  end
  object TipoRoseta: TComboBox
    Left = 405
    Top = 70
    Width = 146
    Height = 21
    TabOrder = 0
    Text = 'Selecionar Tipo de Roseta'
    Items.Strings = (
      'Retangular de 3 Gages'
      'Delta de 3 Gages'
      'Retangular de 4 Gages'
      'Delta de 4 Gages')
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 60
    Width = 346
    Height = 121
    Caption = 'Associar Canais para o C'#225'lculo da Roseta '
    TabOrder = 1
    object Label7: TLabel
      Left = 10
      Top = 20
      Width = 46
      Height = 13
      Caption = 'Dire'#231#227'o a'
    end
    object Label8: TLabel
      Left = 10
      Top = 45
      Width = 46
      Height = 13
      Caption = 'Dire'#231#227'o b'
    end
    object Label9: TLabel
      Left = 10
      Top = 70
      Width = 46
      Height = 13
      Caption = 'Dire'#231#227'o c'
    end
    object Label10: TLabel
      Left = 10
      Top = 95
      Width = 46
      Height = 13
      Caption = 'Dire'#231#227'o d'
    end
    object DirecaoA: TComboBox
      Left = 60
      Top = 15
      Width = 281
      Height = 21
      TabOrder = 0
    end
    object DirecaoB: TComboBox
      Left = 60
      Top = 40
      Width = 281
      Height = 21
      TabOrder = 1
    end
    object DirecaoC: TComboBox
      Left = 60
      Top = 65
      Width = 281
      Height = 21
      TabOrder = 2
    end
    object DirecaoD: TComboBox
      Left = 60
      Top = 90
      Width = 281
      Height = 21
      TabOrder = 3
    end
  end
  object UnidTensao: TEdit
    Left = 150
    Top = 230
    Width = 121
    Height = 21
    MaxLength = 10
    TabOrder = 2
  end
  object Edit1: TEdit
    Left = 15
    Top = 25
    Width = 346
    Height = 21
    TabOrder = 3
    Text = 'Edit1'
  end
  object ModuloElasticidade: TSEdit
    Left = 410
    Top = 120
    Width = 106
    Height = 23
    SAlignment = taRightJustify
    SButtonVisible = False
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    Maximum = 1000000000.000000000000000000
    SRangeChecking = True
    Value = 21000.000000000000000000
    TabOrder = 4
    Text = '21000  '
    DesignSize = (
      106
      23)
  end
  object SEdit2: TSEdit
    Left = 410
    Top = 165
    Width = 100
    Height = 23
    SAlignment = taRightJustify
    SButtonVisible = False
    SDecimals = 2
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    Maximum = 1.000000000000000000
    SRangeChecking = True
    Value = 0.300000011920929000
    TabOrder = 5
    Text = '0,30  '
    DesignSize = (
      100
      23)
  end
end
