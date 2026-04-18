object ReamostrarArquivo: TReamostrarArquivo
  Left = 730
  Top = 154
  Caption = 'Reamostrar Sinal Temporal'
  ClientHeight = 365
  ClientWidth = 458
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 15
    Width = 166
    Height = 13
    Caption = 'Sinal Temporal a Reamostrar (*.rsp)'
  end
  object BtnArq: TSpeedButton
    Left = 417
    Top = 30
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
    OnClick = BtnArqClick
  end
  object Label14: TLabel
    Left = 195
    Top = 315
    Width = 208
    Height = 13
    Caption = 'Por Favor, aguarde. Reamostrando Arquivo.'
    Visible = False
  end
  object NomeArquivo1: TEdit
    Left = 15
    Top = 30
    Width = 401
    Height = 21
    ReadOnly = True
    TabOrder = 0
    Text = '3434'
    OnDblClick = BtnArqClick
  end
  object BtnOK: TBitBtn
    Left = 15
    Top = 315
    Width = 81
    Height = 30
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
    TabOrder = 1
    OnClick = BtnOKClick
  end
  object BtnCancelar: TBitBtn
    Left = 100
    Top = 315
    Width = 81
    Height = 31
    Caption = '&Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 2
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 60
    Width = 426
    Height = 166
    Caption = 'Dados do Arquivo Selecionado'
    TabOrder = 3
    object Label2: TLabel
      Left = 240
      Top = 35
      Width = 101
      Height = 13
      Caption = 'Dura'#231#227'o do Arquivo :'
    end
    object Label3: TLabel
      Left = 10
      Top = 40
      Width = 93
      Height = 13
      Caption = 'Numero  de Canais:'
    end
    object Label4: TLabel
      Left = 240
      Top = 55
      Width = 94
      Height = 13
      Caption = 'Numero de  Pontos:'
    end
    object Label5: TLabel
      Left = 240
      Top = 15
      Width = 100
      Height = 13
      Caption = 'Taxa de Amostragem'
    end
    object Label6: TLabel
      Left = 10
      Top = 70
      Width = 48
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object DuracaoArquivo: TLabel
      Left = 350
      Top = 35
      Width = 66
      Height = 13
      AutoSize = False
      Caption = ' ----'
    end
    object NumeroPontos: TLabel
      Left = 350
      Top = 55
      Width = 66
      Height = 13
      AutoSize = False
      Caption = ' ----'
    end
    object NumeroCanais: TLabel
      Left = 110
      Top = 40
      Width = 36
      Height = 13
      AutoSize = False
      Caption = ' ----'
    end
    object Label7: TLabel
      Left = 10
      Top = 20
      Width = 116
      Height = 13
      Caption = 'Tipo de Sinal Arquivado:'
    end
    object TipoArquivo: TLabel
      Left = 135
      Top = 20
      Width = 37
      Height = 13
      Caption = 'TipoArq'
    end
    object TaxaArquivo: TLabel
      Left = 350
      Top = 15
      Width = 66
      Height = 13
      AutoSize = False
      Caption = ' ----'
    end
    object Memo1: TMemo
      Left = 10
      Top = 85
      Width = 406
      Height = 71
      Lines.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      MaxLength = 250
      ReadOnly = True
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 15
    Top = 235
    Width = 426
    Height = 71
    Caption = 'Dados do Arquivo a Gerar '
    Color = clSkyBlue
    ParentColor = False
    TabOrder = 4
    object Label8: TLabel
      Left = 10
      Top = 45
      Width = 132
      Height = 13
      Caption = 'Nova Taxa de Amostragem:'
    end
    object Label11: TLabel
      Left = 245
      Top = 45
      Width = 13
      Height = 13
      Caption = 'Hz'
    end
    object Label13: TLabel
      Left = 10
      Top = 20
      Width = 28
      Height = 13
      Caption = 'Nome'
    end
    object NomeArquivo2: TEdit
      Left = 45
      Top = 15
      Width = 371
      Height = 21
      TabOrder = 0
      Text = '3434'
      OnChange = NomeArquivo2Change
    end
    object TaxaAm: TSEdit
      Left = 150
      Top = 40
      Width = 90
      Height = 20
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Value = 0.000000000000000000
      TabOrder = 1
      Text = '0,000  '
      OnValueChanged = TaxaAmValueChanged
      DesignSize = (
        90
        20)
    end
  end
  object crono1: TProgressBar
    Left = 195
    Top = 330
    Width = 246
    Height = 17
    TabOrder = 5
    Visible = False
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Arquivos com sinais de Resposta (*.RSP)|*.RSP'
    Title = 'Selecionar Arquivo a Reamostrar'
    Left = 385
  end
end
