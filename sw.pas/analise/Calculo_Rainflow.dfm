object CalculoRainflow: TCalculoRainflow
  Left = 146
  Top = 153
  Width = 406
  Height = 120
  Caption = 'Calculando Rainflow de Arquivo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 15
    Width = 39
    Height = 13
    Caption = 'Arquivo:'
  end
  object ArqName: TLabel
    Left = 65
    Top = 15
    Width = 44
    Height = 13
    Caption = 'ArqName'
  end
  object LbPorc: TLabel
    Left = 180
    Top = 65
    Width = 14
    Height = 13
    Caption = 'lbp'
  end
  object ProgressBar: TProgressBar
    Left = 20
    Top = 40
    Width = 351
    Height = 16
    TabOrder = 0
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 325
    Top = 5
  end
end
