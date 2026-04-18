object InterfaceHBM: TInterfaceHBM
  Left = 333
  Top = 218
  BorderStyle = bsDialog
  Caption = 'Interface HBM'
  ClientHeight = 263
  ClientWidth = 539
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = PrepararTab
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Equipamento: TTabControl
    Left = 10
    Top = 15
    Width = 256
    Height = 196
    OwnerDraw = True
    TabOrder = 0
    Tabs.Strings = (
      'M'#243'dulo 1'
      'M'#243'dulo 2'
      'M'#243'dulo 3'
      'M'#243'dulo 4')
    TabIndex = 0
    OnChange = PrepararTab
    OnDrawTab = EquipamentoDrawTab
    object Label1: TLabel
      Left = 145
      Top = 65
      Width = 98
      Height = 13
      Caption = 'Nome de Referencia'
    end
    object Label2: TLabel
      Left = 145
      Top = 95
      Width = 101
      Height = 13
      Caption = 'Tipo do Equipamento'
    end
    object Label3: TLabel
      Left = 145
      Top = 125
      Width = 69
      Height = 13
      Caption = 'Interface Ativa'
    end
    object Label4: TLabel
      Left = 145
      Top = 150
      Width = 46
      Height = 13
      Caption = 'Endere'#231'o'
    end
    object NomeReferencia: TEdit
      Left = 10
      Top = 60
      Width = 126
      Height = 21
      MaxLength = 15
      TabOrder = 0
      Text = 'NomeReferencia'
      OnChange = NomeReferenciaChange
    end
    object DeviceType: TComboBox
      Left = 10
      Top = 90
      Width = 126
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = DeviceTypeChange
    end
    object InterfaceType: TComboBox
      Left = 10
      Top = 120
      Width = 126
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
      OnChange = InterfaceTypeChange
    end
    object Address: TMaskEdit
      Left = 10
      Top = 145
      Width = 126
      Height = 21
      TabOrder = 3
      OnChange = AddressChange
    end
    object ModuloAtivo: TCheckBox
      Left = 12
      Top = 172
      Width = 89
      Height = 17
      Caption = 'M'#243'dulo Ativo'
      TabOrder = 4
      OnClick = ModuloAtivoClick
    end
  end
  object BtnOK: TBitBtn
    Left = 280
    Top = 14
    Width = 91
    Height = 31
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 1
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
    Left = 280
    Top = 54
    Width = 91
    Height = 31
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
  object BtnVerificar: TBitBtn
    Left = 10
    Top = 214
    Width = 128
    Height = 37
    Caption = '&Verificar Conex'#227'o'
    TabOrder = 3
    OnClick = BtnVerificarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
      33333333333F8888883F33330000324334222222443333388F3833333388F333
      000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
      F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
      223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
      3338888300003AAAAAAA33333333333888888833333333330000333333333333
      333333333333333333FFFFFF000033333333333344444433FFFF333333888888
      00003A444333333A22222438888F333338F3333800003A2243333333A2222438
      F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
      22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
      33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
      3333333333338888883333330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object StatusCon: TStaticText
    Left = 145
    Top = 230
    Width = 121
    Height = 21
    Hint = 'Status da Conex'#227'o'
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'N'#227'o Verificado'
    Color = clMedGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
  end
  object BtnListar: TBitBtn
    Left = 275
    Top = 180
    Width = 96
    Height = 31
    Caption = '&Listar Canais'
    TabOrder = 5
    OnClick = BtnListarClick
    Kind = bkHelp
  end
  object BtnStart: TBitBtn
    Left = 280
    Top = 130
    Width = 56
    Height = 25
    Caption = 'Start'
    TabOrder = 6
    OnClick = BtnStartClick
  end
  object ValText: TStaticText
    Left = 275
    Top = 225
    Width = 96
    Height = 21
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'ValText'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
  end
  object BtnStop: TBitBtn
    Left = 280
    Top = 155
    Width = 56
    Height = 21
    Caption = 'Stop'
    TabOrder = 8
    OnClick = BtnStopClick
  end
  object BtnPreparar: TBitBtn
    Left = 280
    Top = 90
    Width = 75
    Height = 25
    Caption = 'Preparar'
    TabOrder = 9
    OnClick = BtnPrepararClick
  end
  object BtnDialog: TBitBtn
    Left = 345
    Top = 130
    Width = 30
    Height = 30
    Caption = 'BtnDialog'
    TabOrder = 10
    OnClick = BtnDialogClick
  end
  object text1: TStaticText
    Left = 430
    Top = 100
    Width = 58
    Height = 17
    Alignment = taRightJustify
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'text1'
    TabOrder = 11
  end
  object Text2: TStaticText
    Left = 430
    Top = 125
    Width = 58
    Height = 17
    Alignment = taRightJustify
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'text2'
    TabOrder = 12
  end
  object Text3: TStaticText
    Left = 430
    Top = 145
    Width = 58
    Height = 17
    Alignment = taRightJustify
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'text3'
    TabOrder = 13
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 50
    OnTimer = Timer1Timer
    Left = 235
    Top = 210
  end
  object TimerCmd: TTimer
    Interval = 100
    Left = 150
    Top = 215
  end
end
