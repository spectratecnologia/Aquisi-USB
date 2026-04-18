object PrepararTeste: TPrepararTeste
  Left = 445
  Top = 191
  BorderStyle = bsDialog
  Caption = 'Prepara'#231#227'o do Teste'
  ClientHeight = 356
  ClientWidth = 645
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  DesignSize = (
    645
    356)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 15
    Top = 10
    Width = 121
    Height = 13
    Caption = 'Nome de Arquivo a gerar:'
  end
  object Label2: TLabel
    Left = 370
    Top = 10
    Width = 87
    Height = 13
    Caption = 'Diret'#243'rio do Teste:'
  end
  object Label3: TLabel
    Left = 15
    Top = 155
    Width = 96
    Height = 13
    Caption = 'Descri'#231#227'o do Teste:'
  end
  object Label4: TLabel
    Left = 15
    Top = 55
    Width = 89
    Height = 13
    Caption = 'Dura'#231#227'o do Teste:'
  end
  object Label5: TLabel
    Left = 15
    Top = 80
    Width = 144
    Height = 13
    Caption = 'Pontos por Frame para An'#225'lise'
  end
  object Label6: TLabel
    Left = 15
    Top = 105
    Width = 77
    Height = 13
    Caption = 'Freq. de Amost.:'
  end
  object Label7: TLabel
    Left = 320
    Top = 55
    Width = 22
    Height = 13
    Caption = 'segs'
  end
  object Label8: TLabel
    Left = 320
    Top = 105
    Width = 13
    Height = 13
    Caption = 'Hz'
  end
  object NomeArq: TEdit
    Left = 20
    Top = 25
    Width = 326
    Height = 21
    TabOrder = 0
  end
  object DirListBox: TDirectoryListBox
    Left = 365
    Top = 50
    Width = 266
    Height = 292
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 8
  end
  object Descricao: TMemo
    Left = 20
    Top = 170
    Width = 331
    Height = 136
    Lines.Strings = (
      'Memo1'
      '23'
      '23'
      '23'
      '23'
      '2323'
      '23'
      '23'
      '90'
      '10')
    TabOrder = 5
  end
  object EditDuracao: TEdit
    Left = 200
    Top = 50
    Width = 111
    Height = 21
    MaxLength = 11
    OEMConvert = True
    TabOrder = 1
    OnDblClick = ChecarDuracao
    OnExit = ChecarDuracao
    OnKeyPress = RealKeyPress
  end
  object PtFrame: TComboBox
    Left = 200
    Top = 75
    Width = 111
    Height = 21
    Style = csDropDownList
    TabOrder = 2
    Items.Strings = (
      '< 1024 >'
      '< 2048 >'
      '< 4096 >'
      '< 8192 >')
  end
  object EditFAmost: TEdit
    Tag = 1
    Left = 200
    Top = 100
    Width = 111
    Height = 21
    MaxLength = 11
    TabOrder = 3
    OnDblClick = ChecarFAmost
    OnExit = ChecarFAmost
    OnKeyPress = RealKeyPress
  end
  object BitBtn1: TBitBtn
    Left = 20
    Top = 315
    Width = 86
    Height = 30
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
    NumGlyphs = 2
    TabOrder = 6
    OnClick = BitBtn1Click
  end
  object BitBtn2: TBitBtn
    Left = 115
    Top = 315
    Width = 91
    Height = 30
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 7
  end
  object DriveComboBox1: TDriveComboBox
    Left = 365
    Top = 25
    Width = 266
    Height = 19
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 9
    OnChange = DriveComboBox1Change
  end
  object Reamostrar: TCheckBox
    Left = 15
    Top = 130
    Width = 296
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Reamostrar Arquivo para corrigir Taxa de Amostragem'
    TabOrder = 4
    OnClick = ReamostrarClick
  end
end
