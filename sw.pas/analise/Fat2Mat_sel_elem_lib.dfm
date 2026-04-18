object Selecionar_Elem_Calculo: TSelecionar_Elem_Calculo
  Left = 339
  Top = 178
  Width = 435
  Height = 321
  Caption = 'Selecionar Elemento p/Cálculo de Dano'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 10
    Top = 10
    Width = 311
    Height = 13
    AutoSize = False
    Caption = 'Label1'
  end
  object Lista_elem: TListBox
    Left = 10
    Top = 30
    Width = 311
    Height = 250
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = Lista_elemDblClick
  end
  object BitBtn1: TBitBtn
    Left = 335
    Top = 30
    Width = 80
    Height = 25
    Anchors = [akTop, akRight]
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 335
    Top = 65
    Width = 80
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Cancelar'
    TabOrder = 2
    Kind = bkCancel
  end
end
