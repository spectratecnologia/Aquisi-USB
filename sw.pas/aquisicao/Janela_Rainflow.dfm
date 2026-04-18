object JanelaRainflow: TJanelaRainflow
  Left = 557
  Top = 254
  Caption = 'Configura'#231#227'o do Rainflow em Tempo Real'
  ClientHeight = 203
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object BtnInicializar: TBitBtn
    Left = 20
    Top = 15
    Width = 111
    Height = 25
    Caption = 'Inicializar Matrizes '
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 0
    OnClick = BtnInicializarClick
  end
  object BtnContagem: TBitBtn
    Left = 20
    Top = 50
    Width = 111
    Height = 25
    Caption = 'Iniciar Contagem'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 1
    OnClick = BtnContagemClick
  end
  object BtnPausa: TBitBtn
    Left = 20
    Top = 85
    Width = 111
    Height = 25
    Caption = 'Status do Rainflow'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 2
  end
  object BtnTerminar: TBitBtn
    Left = 20
    Top = 120
    Width = 111
    Height = 25
    Caption = 'Terminar Rainflow'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 3
  end
  object BtnLer: TBitBtn
    Left = 20
    Top = 155
    Width = 111
    Height = 25
    Caption = 'Ler Matrizes'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 4
    OnClick = BtnLerClick
  end
  object SaveDialog1: TSaveDialog
    Options = [ofOverwritePrompt, ofHideReadOnly, ofPathMustExist, ofEnableSizing]
    Title = 'Nome do Arquivo Rainflow a Gerar'
    Left = 145
    Top = 15
  end
end
