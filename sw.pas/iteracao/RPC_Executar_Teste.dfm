object RPCExecutarTeste: TRPCExecutarTeste
  Left = 0
  Top = 0
  Caption = 'Executar Teste'
  ClientHeight = 179
  ClientWidth = 661
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label10: TLabel
    Left = 23
    Top = 18
    Width = 103
    Height = 13
    Caption = 'Nome do Arquivo AD:'
  end
  object Label13: TLabel
    Left = 23
    Top = 40
    Width = 103
    Height = 13
    Caption = 'Nome do Arquivo DA:'
  end
  object BtnFile: TSpeedButton
    Left = 615
    Top = 37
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
  object Label1: TLabel
    Left = 315
    Top = 131
    Width = 102
    Height = 13
    Caption = 'Frequ'#234'ncia de Teste:'
  end
  object Label2: TLabel
    Left = 320
    Top = 83
    Width = 95
    Height = 13
    Caption = 'Total de Canais AD:'
  end
  object Label4: TLabel
    Left = 26
    Top = 110
    Width = 85
    Height = 13
    Caption = 'Repeti'#231#245'es do DA'
    Enabled = False
  end
  object Label3: TLabel
    Left = 27
    Top = 80
    Width = 85
    Height = 13
    Caption = 'Dura'#231#227'o do Teste'
  end
  object Label5: TLabel
    Left = 320
    Top = 108
    Width = 95
    Height = 13
    Caption = 'Total de Canais DA:'
  end
  object Label6: TLabel
    Left = 250
    Top = 80
    Width = 17
    Height = 13
    Caption = 'seg'
  end
  object Label7: TLabel
    Left = 475
    Top = 130
    Width = 12
    Height = 13
    Caption = 'Hz'
  end
  object BtnOk: TBitBtn
    Left = 525
    Top = 68
    Width = 116
    Height = 31
    Caption = 'Iniciar Teste'
    ModalResult = 1
    TabOrder = 0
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
    Left = 525
    Top = 108
    Width = 116
    Height = 31
    Caption = '&Cancelar'
    TabOrder = 1
    Kind = bkCancel
  end
  object TEdit_ADname: TEdit
    Left = 132
    Top = 10
    Width = 484
    Height = 21
    TabOrder = 2
  end
  object TEdit_DAname: TEdit
    Left = 132
    Top = 37
    Width = 484
    Height = 21
    TabStop = False
    Enabled = False
    ReadOnly = True
    TabOrder = 3
  end
  object Repet_DA: TSEdit
    Left = 133
    Top = 105
    Width = 108
    Height = 23
    SAlignment = taRightJustify
    SSpacingRight = 1
    IncDecValue = 1.000000000000000000
    Maximum = 99999.000000000000000000
    Minimum = 1.000000000000000000
    SRangeChecking = True
    Value = 1.000000000000000000
    Enabled = False
    TabOrder = 4
    TabStop = False
    Text = '1 '
    OnValueChanged = Repet_DAValueChanged
    DesignSize = (
      108
      23)
  end
  object Duracao: TSEdit
    Left = 132
    Top = 75
    Width = 109
    Height = 23
    SAlignment = taRightJustify
    SSpacingRight = 1
    IncDecValue = 1.000000000000000000
    Value = 0.000000000000000000
    TabOrder = 5
    TabStop = False
    Text = '0 '
    DesignSize = (
      109
      23)
  end
  object Lb_CanaisAD: TStaticText
    Left = 425
    Top = 80
    Width = 46
    Height = 16
    AutoSize = False
    BevelOuter = bvRaised
    Caption = '16 '
    TabOrder = 6
  end
  object Lb_Freq: TStaticText
    Left = 425
    Top = 130
    Width = 51
    Height = 16
    AutoSize = False
    BevelOuter = bvRaised
    Caption = '1024,00'
    TabOrder = 7
  end
  object Lb_CanaisDA: TStaticText
    Left = 425
    Top = 105
    Width = 46
    Height = 16
    AutoSize = False
    BevelOuter = bvRaised
    Caption = '16 '
    TabOrder = 8
  end
  object OpenDialog1: TOpenDialog
    Left = 26
    Top = 130
  end
end
