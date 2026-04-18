object TipoAtivoGlobal: TTipoAtivoGlobal
  Left = 201
  Top = 131
  BorderStyle = bsDialog
  ClientHeight = 180
  ClientWidth = 238
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Selec1: TRadioGroup
    Left = 24
    Top = 24
    Width = 185
    Height = 105
    Caption = 'Selec1'
    Items.Strings = (
      'Somente o canal Atual'
      'Todos os canais do M'#243'dulo'
      'Todos os Canais do Sistema')
    TabOrder = 0
  end
  object BtnOk: TBitBtn
    Left = 24
    Top = 136
    Width = 81
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 128
    Top = 136
    Width = 83
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
end
