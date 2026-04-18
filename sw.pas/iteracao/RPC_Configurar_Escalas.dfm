object RPCConfigurarEscalas: TRPCConfigurarEscalas
  Left = 308
  Top = 185
  Width = 546
  Height = 376
  Caption = 'RPCConfigurarEscalas'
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
    Left = 15
    Top = 15
    Width = 86
    Height = 13
    Caption = 'Linhas do Display:'
  end
  object Label2: TLabel
    Left = 15
    Top = 40
    Width = 90
    Height = 13
    Caption = 'Colunas do Display'
  end
  object tLin: TEdit
    Left = 115
    Top = 10
    Width = 41
    Height = 21
    TabOrder = 0
    Text = 'tLin'
  end
  object tCol: TEdit
    Left = 115
    Top = 35
    Width = 41
    Height = 21
    TabOrder = 1
    Text = 'tCol'
  end
  object CompararRef: TCheckBox
    Left = 175
    Top = 15
    Width = 141
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Comparar com referência'
    TabOrder = 2
  end
  object BitBtn1: TBitBtn
    Left = 435
    Top = 10
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 3
  end
  object BitBtn2: TBitBtn
    Left = 435
    Top = 40
    Width = 75
    Height = 25
    Caption = 'BitBtn2'
    TabOrder = 4
  end
  object Memo1: TMemo
    Left = 105
    Top = 75
    Width = 96
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Canal'
      'Selecionado')
    ParentCtl3D = False
    TabOrder = 5
  end
  object Memo11: TMemo
    Left = 200
    Top = 75
    Width = 66
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Limite'
      'Inferior'
      '')
    ParentCtl3D = False
    TabOrder = 6
  end
  object Memo3: TMemo
    Left = 265
    Top = 75
    Width = 66
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Limite '
      'Superior'
      '')
    ParentCtl3D = False
    TabOrder = 7
  end
  object Memo5: TMemo
    Left = 330
    Top = 75
    Width = 41
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Casas'
      'Decim.')
    ParentCtl3D = False
    TabOrder = 8
  end
  object Memo7: TMemo
    Left = 370
    Top = 75
    Width = 41
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Div. da'
      'Escala')
    ParentCtl3D = False
    TabOrder = 9
  end
  object Memo8: TMemo
    Left = 410
    Top = 75
    Width = 66
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Passo'
      'Escala')
    ParentCtl3D = False
    TabOrder = 10
  end
  object Memo10: TMemo
    Left = 475
    Top = 75
    Width = 41
    Height = 31
    TabStop = False
    Alignment = taCenter
    Color = clBtnFace
    Ctl3D = False
    Enabled = False
    Lines.Strings = (
      'Mostra'
      'Grade')
    ParentCtl3D = False
    TabOrder = 11
  end
  object Tabela1: TStringGrid
    Left = 14
    Top = 105
    Width = 502
    Height = 223
    ColCount = 9
    Ctl3D = False
    DefaultColWidth = 20
    DefaultRowHeight = 16
    FixedCols = 2
    RowCount = 13
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goEditing]
    ParentCtl3D = False
    ScrollBars = ssNone
    TabOrder = 12
    OnDblClick = Tabela1DblClick
  end
  object BtnCores: TBitBtn
    Left = 353
    Top = 10
    Width = 75
    Height = 25
    Caption = 'Cores'
    TabOrder = 13
    Visible = False
  end
  object ColorDialog1: TColorDialog
    Ctl3D = True
    Left = 355
    Top = 40
  end
end
