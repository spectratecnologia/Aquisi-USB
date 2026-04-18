object SelecionarCanalLista: TSelecionarCanalLista
  Left = 336
  Top = 295
  Width = 428
  Height = 278
  Caption = 'Selecionar Canal da Lista'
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
  object ListaCanais: TListBox
    Left = 19
    Top = 15
    Width = 382
    Height = 186
    Anchors = [akLeft, akTop, akRight, akBottom]
    DragMode = dmAutomatic
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = ListaCanaisDblClick
  end
  object BitBtn1: TBitBtn
    Left = 35
    Top = 215
    Width = 86
    Height = 25
    Anchors = [akLeft, akBottom]
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 295
    Top = 215
    Width = 85
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
end
