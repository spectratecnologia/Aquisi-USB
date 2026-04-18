object ControleAquisicao: TControleAquisicao
  Left = 269
  Top = 344
  Caption = 'ControleAquisicao'
  ClientHeight = 241
  ClientWidth = 410
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 145
    Top = 75
    Width = 32
    Height = 13
    Caption = 'Label1'
  end
  object Label2: TLabel
    Left = 145
    Top = 95
    Width = 32
    Height = 13
    Caption = 'Label2'
  end
  object Label3: TLabel
    Left = 145
    Top = 115
    Width = 32
    Height = 13
    Caption = 'Label3'
  end
  object Label4: TLabel
    Left = 40
    Top = 75
    Width = 82
    Height = 13
    Caption = 'Ptos Transferidos'
    OnClick = Timer1Timer
  end
  object Label5: TLabel
    Left = 40
    Top = 95
    Width = 84
    Height = 13
    Caption = 'pos_data_in_byte'
  end
  object Label6: TLabel
    Left = 40
    Top = 115
    Width = 25
    Height = 13
    Caption = 'nBuff'
  end
  object Label7: TLabel
    Left = 150
    Top = 135
    Width = 32
    Height = 13
    Caption = 'Label7'
  end
  object Label8: TLabel
    Left = 150
    Top = 150
    Width = 32
    Height = 13
    Caption = 'Label8'
  end
  object BitBtn1: TBitBtn
    Left = 330
    Top = 15
    Width = 75
    Height = 25
    Caption = 'Sair'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object BitBtn2: TBitBtn
    Left = 330
    Top = 65
    Width = 75
    Height = 25
    Caption = 'Iniciar'
    TabOrder = 1
    OnClick = BitBtn2Click
  end
  object BitBtn3: TBitBtn
    Left = 330
    Top = 95
    Width = 75
    Height = 25
    Caption = 'Parar'
    TabOrder = 2
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 45
    Top = 20
  end
end
