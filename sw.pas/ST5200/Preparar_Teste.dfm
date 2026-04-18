object PrepararTeste: TPrepararTeste
  Left = 445
  Top = 195
  BorderStyle = bsDialog
  Caption = 'Prepara'#231#227'o do Teste'
  ClientHeight = 311
  ClientWidth = 645
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnActivate = FormActivate
  OnCreate = FormCreate
  DesignSize = (
    645
    311)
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
    Left = 20
    Top = 111
    Width = 96
    Height = 13
    Caption = 'Descri'#231#227'o do Teste:'
  end
  object Label4: TLabel
    Left = 125
    Top = 55
    Width = 120
    Height = 13
    Caption = 'Dura'#231#227'o do Teste (segs):'
  end
  object Label6: TLabel
    Left = 120
    Top = 85
    Width = 125
    Height = 13
    Caption = 'Freq. de Amostragem (Hz):'
  end
  object NomeArq: TEdit
    Left = 15
    Top = 23
    Width = 335
    Height = 21
    TabOrder = 0
  end
  object DirListBox: TDirectoryListBox
    Left = 365
    Top = 50
    Width = 266
    Height = 216
    Anchors = [akLeft, akTop, akRight]
    ItemHeight = 16
    TabOrder = 5
  end
  object Descricao: TMemo
    Left = 20
    Top = 130
    Width = 330
    Height = 135
    TabOrder = 3
  end
  object BtnOK: TBitBtn
    Left = 446
    Top = 272
    Width = 86
    Height = 30
    Caption = 'OK'
    TabOrder = 6
    OnClick = BtnOKClick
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
  object BtnCancelar: TBitBtn
    Left = 541
    Top = 272
    Width = 91
    Height = 30
    Caption = 'Cancelar'
    TabOrder = 7
    Kind = bkCancel
  end
  object DriveComboBox1: TDriveComboBox
    Left = 365
    Top = 25
    Width = 266
    Height = 19
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 4
    OnChange = DriveComboBox1Change
  end
  object EditDuracao: TSEdit
    Left = 250
    Top = 50
    Width = 100
    Height = 21
    SAlignment = taRightJustify
    SButtonVisible = False
    SDecimals = 1
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    Maximum = 9999999.000000000000000000
    SRangeChecking = True
    Value = 0.000000000000000000
    TabOrder = 1
    Text = '0,0  '
    DesignSize = (
      100
      21)
  end
  object EditFAmost: TSEdit
    Left = 250
    Top = 80
    Width = 100
    Height = 21
    SAlignment = taRightJustify
    SButtonVisible = False
    SDecimals = 1
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    SRangeChecking = True
    Value = 0.000000000000000000
    TabOrder = 2
    Text = '0,0  '
    DesignSize = (
      100
      21)
  end
end
