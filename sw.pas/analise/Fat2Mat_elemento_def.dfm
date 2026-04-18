object SelecionarElementoDef: TSelecionarElementoDef
  Left = 275
  Top = 114
  Width = 612
  Height = 507
  Caption = 'Selecionar Elemento da Biblioteca de Materiais'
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
  object Label16: TLabel
    Left = 475
    Top = 120
    Width = 59
    Height = 13
    Caption = 'Elem.Selec.:'
  end
  object ActEl: TLabel
    Left = 545
    Top = 120
    Width = 37
    Height = 16
    Alignment = taRightJustify
    Caption = 'ActEl'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 475
    Top = 10
    Width = 111
    Height = 30
    TabOrder = 2
    OnClick = BitBtn1Click
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 475
    Top = 45
    Width = 111
    Height = 30
    Caption = 'Cancelar'
    TabOrder = 3
    Visible = False
    Kind = bkCancel
  end
  object BitBtn3: TBitBtn
    Left = 475
    Top = 140
    Width = 111
    Height = 30
    Caption = 'Selecionar Elemento'
    TabOrder = 4
    OnClick = BitBtn3Click
  end
  object BitBtn4: TBitBtn
    Left = 475
    Top = 190
    Width = 111
    Height = 30
    Caption = 'Limpar Elemento'
    TabOrder = 5
    OnClick = BitBtn4Click
  end
  object Tabela1: TStringGrid
    Left = 15
    Top = 10
    Width = 436
    Height = 211
    ColCount = 4
    Ctl3D = False
    DefaultColWidth = 30
    DefaultRowHeight = 18
    RowCount = 21
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Pitch = fpFixed
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing, goAlwaysShowEditor]
    ParentCtl3D = False
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 0
    OnMouseUp = Tabela1MouseUp
    OnSelectCell = Tabela1SelectCell
    ColWidths = (
      43
      77
      198
      95)
    RowHeights = (
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18)
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 230
    Width = 571
    Height = 216
    Caption = 'GroupBox1'
    TabOrder = 1
    object Label2: TLabel
      Left = 10
      Top = 20
      Width = 48
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label1: TLabel
      Left = 10
      Top = 41
      Width = 55
      Height = 13
      Caption = 'Refer'#234'ncia:'
    end
    object Label3: TLabel
      Left = 10
      Top = 60
      Width = 40
      Height = 13
      Caption = 'Unidade'
    end
    object Label4: TLabel
      Left = 455
      Top = 90
      Width = 15
      Height = 13
      Caption = 'n1:'
    end
    object Label5: TLabel
      Left = 455
      Top = 115
      Width = 15
      Height = 13
      Caption = 'k1:'
    end
    object Label6: TLabel
      Left = 10
      Top = 90
      Width = 191
      Height = 13
      Caption = 'M'#243'dulo de elasticidade do material ( E1 )'
    end
    object Label7: TLabel
      Left = 10
      Top = 115
      Width = 187
      Height = 13
      Caption = 'Coeficiente de ductilidade a fadiga ( ef )'
    end
    object Label8: TLabel
      Left = 10
      Top = 140
      Width = 182
      Height = 13
      Caption = 'Expoente de ductilidade a fadiga ( c1 )'
    end
    object Label9: TLabel
      Left = 10
      Top = 165
      Width = 151
      Height = 13
      Caption = 'Tens'#227'o limite de Fadiga ( sig_lf )'
    end
    object Label10: TLabel
      Left = 10
      Top = 190
      Width = 195
      Height = 13
      Caption = 'Inclina'#231#227'o da reta de fadiga el'#225'stica ( b ):'
    end
    object Label11: TLabel
      Left = 410
      Top = 140
      Width = 61
      Height = 13
      Caption = 'Def. m'#225'xima:'
    end
    object Label12: TLabel
      Left = 395
      Top = 165
      Width = 76
      Height = 13
      Caption = 'Desvio Padr'#227'o :'
    end
    object Unidade1: TEdit
      Left = 75
      Top = 58
      Width = 236
      Height = 21
      TabOrder = 2
      Text = 'Unidade1'
    end
    object Referencia1: TEdit
      Left = 75
      Top = 37
      Width = 236
      Height = 21
      TabOrder = 1
      Text = 'Referencia1'
    end
    object Descricao1: TEdit
      Left = 75
      Top = 15
      Width = 476
      Height = 21
      TabOrder = 0
      Text = 'Descricao1'
    end
    object cw_b: TCWNumEdit
      Left = 205
      Top = 185
      Width = 101
      Height = 21
      ParentFont = False
      TabOrder = 7
      ControlData = {
        00000200700A00002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_n1: TCWNumEdit
      Left = 475
      Top = 85
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 8
      ControlData = {
        000002005F0800002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174032E202003
        000000084343575363616C650000010000000000000000000000000000000000
        0000000000002440000000000000F03F00000000000000000005000000000000
        0000000500000000000000F03F05000000000000001440050000000500000000
        000000000005000000000000005940}
    end
    object cw_k1: TCWNumEdit
      Left = 475
      Top = 110
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 9
      ControlData = {
        000002005F0800002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_defm: TCWNumEdit
      Left = 475
      Top = 135
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 10
      ControlData = {
        000002005F0800002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_ef: TCWNumEdit
      Left = 205
      Top = 110
      Width = 101
      Height = 21
      ParentFont = False
      TabOrder = 4
      ControlData = {
        00000200700A00002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_c1: TCWNumEdit
      Left = 205
      Top = 135
      Width = 101
      Height = 21
      ParentFont = False
      TabOrder = 5
      ControlData = {
        00000200700A00002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_lf: TCWNumEdit
      Left = 205
      Top = 160
      Width = 101
      Height = 21
      ParentFont = False
      TabOrder = 6
      ControlData = {
        00000200700A00002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_e1: TCWNumEdit
      Left = 205
      Top = 85
      Width = 101
      Height = 21
      ParentFont = False
      TabOrder = 3
      ControlData = {
        00000200700A00002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object cw_dpad: TCWNumEdit
      Left = 475
      Top = 160
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 11
      ControlData = {
        000002005F0800002C02000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
  end
  object check_dano: TCheckBox
    Left = 20
    Top = 450
    Width = 416
    Height = 17
    Caption = 'Dano apresentado sempre em nota'#231#227'o cient'#237'fica'
    TabOrder = 6
  end
end
