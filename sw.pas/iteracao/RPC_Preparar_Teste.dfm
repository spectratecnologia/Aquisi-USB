object RPC_PrepararTeste: TRPC_PrepararTeste
  Left = 445
  Top = 191
  BorderStyle = bsDialog
  Caption = 'Prepara'#231#227'o do Teste'
  ClientHeight = 584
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
  DesignSize = (
    643
    584)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 55
    Width = 214
    Height = 13
    Caption = 'Nome de Arquivo de Aquisi'#231#227'o a gerar (A/D):'
  end
  object Label2: TLabel
    Left = 365
    Top = 55
    Width = 142
    Height = 13
    Caption = 'Diret'#243'rio dos Arquivos a gerar:'
  end
  object Label3: TLabel
    Left = 20
    Top = 270
    Width = 195
    Height = 13
    Caption = 'Descri'#231#227'o do Arquivo de Aquisi'#231#227'o (A/D)'
  end
  object Label4: TLabel
    Left = 20
    Top = 150
    Width = 89
    Height = 13
    Caption = 'Dura'#231#227'o do Teste:'
  end
  object Label5: TLabel
    Left = 20
    Top = 240
    Width = 83
    Height = 13
    Caption = 'Pontos por Frame'
  end
  object Label6: TLabel
    Left = 20
    Top = 180
    Width = 77
    Height = 13
    Caption = 'Freq. de Amost.:'
  end
  object Label7: TLabel
    Left = 235
    Top = 150
    Width = 22
    Height = 13
    Caption = 'segs'
  end
  object Label8: TLabel
    Left = 235
    Top = 175
    Width = 13
    Height = 13
    Caption = 'Hz'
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
    Left = 20
    Top = 542
    Width = 581
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 
      '. Se n'#227'o for definido o nome do arquivo de aquisi'#231#227'o (A/D), ser'#225 +
      ' feita apenas a gera'#231#227'o com o Arquivo de comando (D/A).'
    ExplicitTop = 502
  end
  object Label10: TLabel
    Left = 20
    Top = 557
    Width = 476
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 
      '. Se n'#227'o for definido o nome do arquivo de comando (D/A), ser'#225' f' +
      'eita uma aquisi'#231#227'o de dados (A/D).'
    ExplicitTop = 517
  end
  object Label11: TLabel
    Left = 20
    Top = 522
    Width = 58
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Observa'#231#227'o'
    ExplicitTop = 482
  end
  object Label12: TLabel
    Left = 20
    Top = 210
    Width = 87
    Height = 13
    Caption = 'Repeti'#231#245'es do DA'
    Enabled = False
  end
  object Label14: TLabel
    Left = 155
    Top = 435
    Width = 160
    Height = 13
    Caption = 'Total de Canais AD Configurados:'
  end
  object Label15: TLabel
    Left = 155
    Top = 460
    Width = 159
    Height = 13
    Caption = 'Total de Canais DA configurados:'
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
  object DirListBox: TDirectoryListBox
    Left = 360
    Top = 100
    Width = 264
    Height = 411
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 5
  end
  object Descricao: TMemo
    Left = 15
    Top = 285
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
    TabOrder = 2
  end
  object PtFrame: TComboBox
    Left = 120
    Top = 235
    Width = 111
    Height = 21
    Style = csDropDownList
    TabOrder = 1
    Items.Strings = (
      '< 1024 >'
      '< 2048 >'
      '< 4096 >'
      '< 8192 >')
  end
  object BtnOK: TBitBtn
    Left = 15
    Top = 430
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
    TabOrder = 3
    OnClick = BtnOKClick
  end
  object BtnCancelar: TBitBtn
    Left = 15
    Top = 480
    Width = 91
    Height = 30
    Caption = 'Cancelar'
    Kind = bkCancel
    TabOrder = 4
  end
  object DriveComboBox1: TDriveComboBox
    Left = 360
    Top = 70
    Width = 264
    Height = 19
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 6
    OnChange = DriveComboBox1Change
  end
  object NomeDA: TEdit
    Left = 15
    Top = 27
    Width = 586
    Height = 21
    TabStop = False
    Enabled = False
    ReadOnly = True
    TabOrder = 7
  end
  object Duracao: TSEdit
    Left = 120
    Top = 145
    Width = 110
    Height = 23
    SAlignment = taRightJustify
    SDecimals = 3
    SSpacingRight = 1
    IncDecValue = 1.000000000000000000
    Maximum = 9999999.000000000000000000
    Value = 0.000000000000000000
    TabOrder = 8
    TabStop = False
    Text = '0,000 '
    OnValueChanged = Atualizar_TotalPt
    DesignSize = (
      110
      23)
  end
  object Repet_DA: TSEdit
    Left = 120
    Top = 205
    Width = 110
    Height = 23
    SAlignment = taRightJustify
    SSpacingRight = 1
    IncDecValue = 1.000000000000000000
    Maximum = 99999.000000000000000000
    Minimum = 1.000000000000000000
    SRangeChecking = True
    Value = 1.000000000000000000
    Enabled = False
    TabOrder = 9
    TabStop = False
    Text = '1 '
    OnValueChanged = Repet_DAValueChanged
    DesignSize = (
      110
      23)
  end
  object FAmostr: TSEdit
    Left = 120
    Top = 175
    Width = 110
    Height = 23
    SAlignment = taRightJustify
    SDecimals = 2
    SSpacingRight = 1
    IncDecValue = 1.000000000000000000
    Maximum = 5000.000000000000000000
    Minimum = 100.000000000000000000
    Value = 0.000000000000000000
    TabOrder = 10
    Text = '0,00 '
    OnValueChanged = Atualizar_TotalPt
    DesignSize = (
      110
      23)
  end
  object Lb_CanaisAD: TStaticText
    Left = 320
    Top = 435
    Width = 16
    Height = 16
    AutoSize = False
    BevelOuter = bvRaised
    Caption = '16 '
    TabOrder = 11
  end
  object Lb_CanaisDA: TStaticText
    Left = 320
    Top = 460
    Width = 16
    Height = 16
    AutoSize = False
    BevelOuter = bvRaised
    Caption = '16 '
    TabOrder = 12
  end
  object NomeFRF: TEdit
    Left = 15
    Top = 115
    Width = 326
    Height = 21
    TabOrder = 13
  end
  object OpenDialog1: TOpenDialog
    Left = 311
    Top = 140
  end
end
