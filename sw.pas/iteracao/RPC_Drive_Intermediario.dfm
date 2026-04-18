object RPCDriveIntermediario: TRPCDriveIntermediario
  Left = 367
  Top = 30
  Caption = 'Configura'#231#227'o da Seq'#252#234'ncia de Itera'#231#227'o'
  ClientHeight = 382
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnCreate = FormCreate
  DesignSize = (
    852
    382)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 18
    Top = 10
    Width = 297
    Height = 13
    Caption = 'Nome da Inversa da Fun'#231#227'o de Transfer'#234'ncia Editada (*.EXP):'
  end
  object Label2: TLabel
    Left = 18
    Top = 60
    Width = 205
    Height = 13
    Caption = 'Nome do Arquivo Desejado Filtrado (*.DES)'
  end
  object BtnEXP: TSpeedButton
    Tag = 4
    Left = 517
    Top = 28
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
    OnClick = BtnFileClick
  end
  object BtnDES: TSpeedButton
    Tag = 5
    Left = 517
    Top = 73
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
    OnClick = BtnFileClick
  end
  object Label9: TLabel
    Left = 560
    Top = 13
    Width = 142
    Height = 13
    Caption = 'Diret'#243'rio dos Arquivos a gerar:'
  end
  object BtnRSP: TSpeedButton
    Tag = 1
    Left = 517
    Top = 122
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
    OnClick = BtnFileClick
  end
  object Label7: TLabel
    Left = 18
    Top = 108
    Width = 215
    Height = 13
    Caption = 'Nome do Ultimo Arquivo de Resposta (*.RSP)'
  end
  object Label10: TLabel
    Left = 18
    Top = 158
    Width = 212
    Height = 13
    Caption = 'Nome do Ultimo Arquivo de Comando (*.DRI)'
  end
  object BtnDRI1: TSpeedButton
    Tag = 2
    Left = 517
    Top = 173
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
    OnClick = BtnFileClick
  end
  object Label12: TLabel
    Left = 18
    Top = 206
    Width = 209
    Height = 13
    Caption = 'Nome do Novo Arquivo de Comando (*.DRI)'
  end
  object Label4: TLabel
    Left = 18
    Top = 256
    Width = 254
    Height = 16
    Caption = 'Peso da Realimenta'#231#227'o do Erro (%):'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object BtnOk: TBitBtn
    Left = 18
    Top = 283
    Width = 119
    Height = 47
    Anchors = [akLeft, akBottom]
    Caption = '&OK'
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
    TabOrder = 2
    OnClick = BtnOkClick
    ExplicitTop = 294
  end
  object BitBtn2: TBitBtn
    Left = 18
    Top = 336
    Width = 119
    Height = 32
    Anchors = [akLeft, akBottom]
    Caption = '&Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 3
    ExplicitTop = 347
  end
  object NomeEXP: TEdit
    Tag = 4
    Left = 18
    Top = 30
    Width = 499
    Height = 21
    ReadOnly = True
    TabOrder = 0
    Text = 'NomeEXP'
    OnDblClick = NomeDlbClick
  end
  object NomeDES: TEdit
    Tag = 5
    Left = 18
    Top = 74
    Width = 499
    Height = 21
    ReadOnly = True
    TabOrder = 1
    Text = 'NomeDES'
    OnDblClick = NomeDlbClick
  end
  object DirListBox: TDirectoryListBox
    Left = 560
    Top = 53
    Width = 273
    Height = 315
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 4
    ExplicitHeight = 337
  end
  object DriveComboBox1: TDriveComboBox
    Left = 560
    Top = 28
    Width = 273
    Height = 19
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 5
    OnChange = DriveComboBox1Change
  end
  object NomeRSP: TEdit
    Tag = 1
    Left = 18
    Top = 123
    Width = 499
    Height = 21
    ReadOnly = True
    TabOrder = 6
    Text = 'NomeRSP'
    OnDblClick = NomeDlbClick
  end
  object NomeDRI1: TEdit
    Tag = 2
    Left = 18
    Top = 174
    Width = 499
    Height = 21
    ReadOnly = True
    TabOrder = 7
    Text = 'NomeDRI1'
    OnDblClick = NomeDlbClick
  end
  object NomeDRI2: TEdit
    Tag = 2
    Left = 18
    Top = 222
    Width = 499
    Height = 21
    TabOrder = 8
    Text = 'NomeDRI2'
    OnDblClick = NomeDlbClick
  end
  object Ganho: TSEdit
    Left = 278
    Top = 253
    Width = 55
    Height = 23
    IncDecValue = 1.000000000000000000
    Maximum = 500.000000000000000000
    Minimum = 1.000000000000000000
    Value = 0.000000000000000000
    TabOrder = 9
    Text = '0'
    DesignSize = (
      55
      23)
  end
  object OpenDialog1: TOpenDialog
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofNoReadOnlyReturn, ofEnableSizing]
    Left = 465
    Top = 260
  end
end
