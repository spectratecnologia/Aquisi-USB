object RPC_CalcularFRF: TRPC_CalcularFRF
  Left = 445
  Top = 191
  BorderStyle = bsDialog
  Caption = 'Prepara'#231#227'o do Calculo de FRF a partir de arquivosTeste'
  ClientHeight = 211
  ClientWidth = 643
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
    Top = 55
    Width = 304
    Height = 13
    Caption = 'Nome de Arquivo de Aquisi'#231#227'o (A/D) sem numera'#231#227'o (2 digitos):'
  end
  object Label13: TLabel
    Left = 20
    Top = 10
    Width = 177
    Height = 13
    Caption = 'Nome do Arquivo de Comando (D/A):'
  end
  object BtnFile: TSpeedButton
    Left = 600
    Top = 27
    Width = 23
    Height = 21
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -9
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
    Margin = 1
    ParentFont = False
    OnClick = BtnFileClick
  end
  object Label9: TLabel
    Left = 15
    Top = 158
    Width = 240
    Height = 13
    Caption = 'Os arquivos devem estar todos no mesmo diret'#243'rio.'
  end
  object Label10: TLabel
    Left = 15
    Top = 177
    Width = 267
    Height = 13
    Caption = 'A fun'#231#227'o de tranferencia ser'#225' gerada no mesmo diret'#243'rio'
  end
  object LbFRF: TLabel
    Left = 20
    Top = 100
    Width = 240
    Height = 13
    Caption = 'Nome da Fun'#231#227'o de Transfer'#234'ncia a gerar (*.FRF):'
  end
  object NomeAD: TEdit
    Left = 15
    Top = 70
    Width = 326
    Height = 21
    TabOrder = 0
  end
  object BtnOK: TBitBtn
    Left = 532
    Top = 54
    Width = 91
    Height = 41
    Caption = 'OK'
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
    ModalResult = 1
    NumGlyphs = 2
    TabOrder = 1
    OnClick = BtnOKClick
  end
  object BtnCancelar: TBitBtn
    Left = 532
    Top = 111
    Width = 91
    Height = 30
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 2
  end
  object NomeDA: TEdit
    Left = 15
    Top = 27
    Width = 586
    Height = 21
    TabStop = False
    Enabled = False
    ReadOnly = True
    TabOrder = 3
  end
  object NomeFRF: TEdit
    Left = 15
    Top = 115
    Width = 326
    Height = 21
    TabOrder = 4
  end
  object OpenDialog1: TOpenDialog
    Left = 463
    Top = 52
  end
end
