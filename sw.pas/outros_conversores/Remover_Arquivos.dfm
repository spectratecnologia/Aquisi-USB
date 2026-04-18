object RemoverArquivos: TRemoverArquivos
  Left = 273
  Top = 213
  BorderStyle = bsDialog
  Caption = 'Remover Arquivos da Lista '
  ClientHeight = 105
  ClientWidth = 422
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
    Left = 20
    Top = 20
    Width = 156
    Height = 13
    Caption = 'Posi'#231#227'o (Arquivo) Inicial a Limpar'
  end
  object Label2: TLabel
    Left = 20
    Top = 45
    Width = 154
    Height = 13
    Caption = 'Posi'#231#227'o (Arquivo) Final a Limpar:'
  end
  object BitBtn1: TBitBtn
    Left = 305
    Top = 15
    Width = 96
    Height = 31
    Caption = 'OK'
    Default = True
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
    Left = 305
    Top = 55
    Width = 96
    Height = 31
    Caption = 'Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 1
  end
  object PtInicial: TEdit
    Left = 190
    Top = 20
    Width = 96
    Height = 21
    TabOrder = 2
    Text = 'PtInicial'
    OnKeyPress = PtFinalKeyPress
  end
  object PtFinal: TEdit
    Left = 190
    Top = 45
    Width = 96
    Height = 21
    TabOrder = 3
    Text = 'PtFinal'
    OnKeyPress = PtFinalKeyPress
  end
end
