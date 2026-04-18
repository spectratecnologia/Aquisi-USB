object Senha1: TSenha1
  Left = 192
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Op'#231#227'o de Acesso Controlado'
  ClientHeight = 135
  ClientWidth = 432
  Color = clRed
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 35
    Top = 25
    Width = 359
    Height = 16
    Caption = 'Aten'#231#227'o, a op'#231#227'o selecionada '#233' de acesso restrito.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 35
    Top = 50
    Width = 192
    Height = 16
    Caption = 'Digite a senha para acesso'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Edit1: TEdit
    Left = 35
    Top = 80
    Width = 191
    Height = 21
    MaxLength = 7
    PasswordChar = '*'
    TabOrder = 0
    Text = 'Edit1'
  end
  object BitBtn1: TBitBtn
    Left = 260
    Top = 75
    Width = 75
    Height = 30
    TabOrder = 1
    Kind = bkOK
  end
end
