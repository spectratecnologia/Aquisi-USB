object SelecionarCanalAD: TSelecionarCanalAD
  Left = 350
  Top = 207
  BorderStyle = bsDialog
  Caption = ' Selecionar Canal AD '
  ClientHeight = 359
  ClientWidth = 266
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label4: TLabel
    Left = 15
    Top = 15
    Width = 76
    Height = 13
    AutoSize = False
    Caption = 'Canais Ativos :'
  end
  object InformaTotalCanais: TLabel
    Left = 95
    Top = 15
    Width = 6
    Height = 13
    Caption = '0'
  end
  object ListaCanais: TListBox
    Left = 15
    Top = 35
    Width = 231
    Height = 281
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = ListaCanaisDblClick
  end
  object BtnOK: TBitBtn
    Left = 15
    Top = 320
    Width = 90
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BtnCancelar: TBitBtn
    Left = 155
    Top = 320
    Width = 90
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
end
