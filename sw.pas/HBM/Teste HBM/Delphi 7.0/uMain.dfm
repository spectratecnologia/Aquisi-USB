object Form1: TForm1
  Left = 192
  Top = 114
  Width = 321
  Height = 233
  Caption = 'HBM Catman ActiveX'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Button3: TButton
    Left = 8
    Top = 48
    Width = 113
    Height = 25
    Caption = 'Create IODefinition'
    TabOrder = 0
    OnClick = Button3Click
  end
  object Button1: TButton
    Left = 8
    Top = 80
    Width = 113
    Height = 25
    Caption = 'Show IODefinition'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 8
    Top = 112
    Width = 113
    Height = 25
    Caption = 'Database Editor'
    TabOrder = 2
    OnClick = Button2Click
  end
  object catman: TcatInterface
    AutoConnect = True
    ConnectKind = ckRunningOrNew
    Left = 24
    Top = 8
  end
end
