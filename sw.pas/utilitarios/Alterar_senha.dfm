object AlterarSenha: TAlterarSenha
  Left = 180
  Top = 189
  BorderStyle = bsDialog
  Caption = 'Alterar Senhas do Sistema'
  ClientHeight = 122
  ClientWidth = 412
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 25
    Top = 20
    Width = 97
    Height = 13
    Caption = 'Digite a senha atual:'
  end
  object Label2: TLabel
    Left = 25
    Top = 50
    Width = 100
    Height = 13
    Caption = 'Digite a nova Senha:'
  end
  object Label3: TLabel
    Left = 25
    Top = 75
    Width = 116
    Height = 13
    Caption = 'Repita a Senha Digitada'
  end
  object Antiga: TEdit
    Left = 150
    Top = 15
    Width = 121
    Height = 21
    MaxLength = 7
    PasswordChar = '#'
    TabOrder = 0
    Text = 'Antiga'
  end
  object Nova1: TEdit
    Left = 150
    Top = 45
    Width = 121
    Height = 21
    MaxLength = 7
    PasswordChar = '#'
    TabOrder = 1
    Text = 'Nova1'
  end
  object Nova2: TEdit
    Left = 150
    Top = 70
    Width = 121
    Height = 21
    MaxLength = 7
    PasswordChar = '#'
    TabOrder = 2
    Text = 'Nova2'
  end
  object BitBtn1: TBitBtn
    Left = 300
    Top = 15
    Width = 91
    Height = 25
    Caption = 'OK'
    Default = True
    TabOrder = 3
    OnClick = BitBtn1Click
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
  object BitBtn2: TBitBtn
    Left = 300
    Top = 45
    Width = 91
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 4
    Kind = bkCancel
  end
end
