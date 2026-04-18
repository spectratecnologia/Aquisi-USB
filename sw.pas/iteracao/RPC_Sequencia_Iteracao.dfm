object SequenciaIteracao: TSequenciaIteracao
  Left = 367
  Top = 30
  Caption = 'Configura'#231#227'o da Seq'#252#234'ncia de Itera'#231#227'o'
  ClientHeight = 553
  ClientWidth = 884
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
    884
    553)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 15
    Top = 10
    Width = 297
    Height = 13
    Caption = 'Nome da Inversa da Fun'#231#227'o de Transfer'#234'ncia Editada (*.EXP):'
  end
  object Label2: TLabel
    Left = 15
    Top = 55
    Width = 205
    Height = 13
    Caption = 'Nome do Arquivo Desejado Filtrado (*.DES)'
  end
  object BtnEXP: TSpeedButton
    Tag = 4
    Left = 521
    Top = 25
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
    Left = 521
    Top = 69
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
    Left = 600
    Top = 90
    Width = 142
    Height = 13
    Caption = 'Diret'#243'rio dos Arquivos a gerar:'
  end
  object BtnOk: TBitBtn
    Left = 770
    Top = 20
    Width = 101
    Height = 36
    Caption = '&OK'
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
    TabOrder = 2
    OnClick = BtnOkClick
  end
  object BitBtn2: TBitBtn
    Left = 770
    Top = 63
    Width = 101
    Height = 31
    Caption = '&Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 3
  end
  object NomeEXP: TEdit
    Tag = 4
    Left = 15
    Top = 25
    Width = 506
    Height = 21
    ReadOnly = True
    TabOrder = 0
    Text = 'NomeEXP'
    OnDblClick = NomeDlbClick
  end
  object NomeDES: TEdit
    Tag = 5
    Left = 15
    Top = 70
    Width = 506
    Height = 21
    ReadOnly = True
    TabOrder = 1
    Text = 'NomeDES'
    OnDblClick = NomeDlbClick
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 97
    Width = 571
    Height = 444
    Caption = ' Par'#226'metros da Seq'#252#234'ncia de Itera'#231#227'o '
    Color = clGradientInactiveCaption
    ParentBackground = False
    ParentColor = False
    TabOrder = 4
    object Label4: TLabel
      Left = 15
      Top = 68
      Width = 253
      Height = 13
      Caption = 'Arquivo de Resposta a gerar durante itera'#231#227'o (*.RSP)'
    end
    object Label5: TLabel
      Left = 20
      Top = 239
      Width = 98
      Height = 13
      Caption = 'M'#225'ximo de Itera'#231#245'es'
    end
    object Label6: TLabel
      Left = 20
      Top = 205
      Width = 69
      Height = 13
      Caption = 'Itera'#231#227'o Inicial'
    end
    object Label8: TLabel
      Left = 241
      Top = 12
      Width = 298
      Height = 13
      Caption = '* - Arquivos ter'#227'o o numero da itera'#231#227'o acrescentado ao Nome'
    end
    object Label3: TLabel
      Left = 15
      Top = 25
      Width = 207
      Height = 13
      Caption = 'Nome do Arquivo de Comando Inicial(*.DRI)'
    end
    object SpeedButton1: TSpeedButton
      Tag = 2
      Left = 506
      Top = 40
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
    object NomeRSP: TEdit
      Left = 15
      Top = 87
      Width = 356
      Height = 21
      TabOrder = 0
      Text = 'NomeRSP'
    end
    object GroupBox2: TGroupBox
      Left = 15
      Top = 115
      Width = 526
      Height = 71
      Caption = 'Filtro Digital do sinal de Resposta durante Itera'#231#227'o '
      Color = clGradientActiveCaption
      ParentBackground = False
      ParentColor = False
      TabOrder = 1
      object Label11: TLabel
        Left = 19
        Top = 42
        Width = 50
        Height = 13
        Caption = 'Filtro(*.FIL)'
      end
      object BtnFIL: TSpeedButton
        Tag = 6
        Left = 486
        Top = 40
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
      object HabilitaFiltro: TCheckBox
        Left = 10
        Top = 19
        Width = 271
        Height = 17
        Caption = 'Filtrar Digitalmente o sinal de Resposta'
        TabOrder = 0
      end
      object NomeFIL: TEdit
        Tag = 6
        Left = 75
        Top = 40
        Width = 411
        Height = 21
        ReadOnly = True
        TabOrder = 1
        Text = 'NomeFIL'
        OnDblClick = NomeDlbClick
      end
    end
    object NomeDRI: TEdit
      Tag = 2
      Left = 15
      Top = 41
      Width = 491
      Height = 21
      ReadOnly = True
      TabOrder = 2
      Text = 'NomeDRI'
      OnDblClick = NomeDlbClick
    end
    object RecalcularFRF: TCheckBox
      Left = 354
      Top = 234
      Width = 202
      Height = 17
      Caption = 'Recalcular a Fun'#231#227'o de Transfer'#234'ncia'
      TabOrder = 3
      Visible = False
    end
    object MaxItera: TSEdit
      Left = 121
      Top = 234
      Width = 62
      Height = 23
      SAlignment = taRightJustify
      SSpacingLeft = 2
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 99.000000000000000000
      Value = 0.000000000000000000
      TabOrder = 4
      TabStop = False
      Text = '  0  '
      DesignSize = (
        62
        23)
    end
    object IniItera: TSEdit
      Left = 121
      Top = 200
      Width = 62
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 99.000000000000000000
      Value = 0.000000000000000000
      TabOrder = 5
      Text = '0  '
      OnValueChanged = IniIteraValueChanged
      DesignSize = (
        62
        23)
    end
    object TabelaPeso: TStringGrid
      Left = 15
      Top = 286
      Width = 541
      Height = 146
      ColCount = 4
      Ctl3D = False
      DefaultColWidth = 40
      DefaultRowHeight = 17
      FixedCols = 2
      RowCount = 8
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goAlwaysShowEditor]
      ParentCtl3D = False
      ScrollBars = ssNone
      TabOrder = 6
      OnKeyPress = TabelaPesoKeyPress
      OnSelectCell = TabelaPesoSelectCell
      ColWidths = (
        34
        334
        84
        82)
      RowHeights = (
        17
        17
        17
        17
        17
        17
        17
        17)
    end
    object StaticText7: TStaticText
      Left = 385
      Top = 270
      Width = 86
      Height = 17
      Hint = 'Peso da Realimenta'#231#227'o do Canal durante Itera'#231#227'o'
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Peso Realim.(%)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      Transparent = False
    end
    object StaticText2: TStaticText
      Left = 49
      Top = 270
      Width = 337
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Canal do Arquivo do Sinal de Comando (*.DRI)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Transparent = False
    end
    object StaticText1: TStaticText
      Left = 15
      Top = 270
      Width = 36
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Passo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Transparent = False
    end
    object PausaLoop: TCheckBox
      Left = 354
      Top = 204
      Width = 192
      Height = 17
      Caption = 'Pausa no Loop ap'#243's c'#225'lculo do Erro'
      TabOrder = 10
    end
    object StaticText3: TStaticText
      Left = 470
      Top = 270
      Width = 86
      Height = 17
      Hint = 'Limite de Aceita'#231#227'o do RMS do Erro'
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Lim Erro RMS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 11
      Transparent = False
    end
    object PontoIteracao: TRadioGroup
      Left = 195
      Top = 195
      Width = 141
      Height = 61
      Caption = ' Inicio da Itera'#231#227'o '
      Items.Strings = (
        'Executar Drive'
        'Calcular Corre'#231#227'o')
      TabOrder = 12
    end
  end
  object DirListBox: TDirectoryListBox
    Left = 600
    Top = 130
    Width = 271
    Height = 411
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 5
  end
  object DriveComboBox1: TDriveComboBox
    Left = 600
    Top = 105
    Width = 271
    Height = 19
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 6
    OnChange = DriveComboBox1Change
  end
  object OpenDialog1: TOpenDialog
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofNoReadOnlyReturn, ofEnableSizing]
    Left = 560
    Top = 20
  end
end
