object SelecionarElementoSig: TSelecionarElementoSig
  Left = 260
  Top = 96
  Caption = 'Selecionar Elemento da Biblioteca de Juntas'
  ClientHeight = 580
  ClientWidth = 689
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
  object Tabela1: TStringGrid
    Left = 15
    Top = 10
    Width = 531
    Height = 211
    ColCount = 4
    Ctl3D = False
    DefaultColWidth = 30
    DefaultRowHeight = 18
    RowCount = 51
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Pitch = fpFixed
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentCtl3D = False
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 0
    OnMouseUp = Tabela1MouseUp
    OnSelectCell = Tabela1SelectCell
    ColWidths = (
      43
      77
      278
      109)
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
    Width = 661
    Height = 241
    Caption = ' Elemento '
    TabOrder = 1
    object Label1: TLabel
      Left = 10
      Top = 43
      Width = 55
      Height = 13
      Caption = 'Refer'#234'ncia:'
    end
    object Label2: TLabel
      Left = 10
      Top = 20
      Width = 48
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label3: TLabel
      Left = 11
      Top = 60
      Width = 40
      Height = 13
      Caption = 'Unidade'
    end
    object Label4: TLabel
      Left = 405
      Top = 48
      Width = 133
      Height = 13
      Caption = 'Tens'#227'o de ruptura   [Go,Ge]'
    end
    object Label5: TLabel
      Left = 406
      Top = 70
      Width = 131
      Height = 13
      Caption = 'Inclina'#231#227'o MGD (m)     [Gm]'
    end
    object Label6: TLabel
      Left = 441
      Top = 92
      Width = 93
      Height = 13
      Caption = 'Desvio Padr'#227'o (log)'
    end
    object GroupBox2: TGroupBox
      Left = 10
      Top = 110
      Width = 311
      Height = 121
      Caption = ' Trecho 1 da Curva '
      TabOrder = 6
      object Label7: TLabel
        Left = 10
        Top = 20
        Width = 107
        Height = 13
        Hint = 'N'#250'mero de ciclos para a tens'#227'o limite de fadiga lf1'
        Caption = 'N'#250'mero de Ciclos (n1):'
        ParentShowHint = False
        ShowHint = True
      end
      object Label8: TLabel
        Left = 10
        Top = 45
        Width = 212
        Height = 13
        Caption = 'Tens'#227'o M'#225'xima Lim.Fadiga R=0 ( lf1 )   [Gm]:'
      end
      object Label9: TLabel
        Left = 10
        Top = 70
        Width = 198
        Height = 13
        Caption = 'Amplitude Lim.Fadiga R=-1 ( lf1 )  [Ge,Go]:'
      end
      object Label10: TLabel
        Left = 10
        Top = 95
        Width = 147
        Height = 13
        Caption = 'Inclina'#231#227'o da Curva S.n - ( b1):'
      end
      object cw_n1: TCWNumEdit
        Left = 230
        Top = 15
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 0
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00030005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174032E202003
          000000084343575363616C650000010000000000000000000000000000000000
          0000000000002440000000000000F03F00000000000000000005000000000080
          843E410500000000000000F03F05000000000000001440050000000500000000
          000000F03F05000000000084D79741}
      end
      object CW_r0_lf1: TCWNumEdit
        Left = 230
        Top = 40
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 1
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          00000000000000000500000000E0CF126341}
      end
      object CW_r1_lf1: TCWNumEdit
        Left = 230
        Top = 65
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 2
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          00000000000000000500000000007E842E41}
      end
      object cw_b1: TCWNumEdit
        Left = 230
        Top = 90
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 3
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          000000000000000005000000000000005940}
      end
    end
    object GroupBox3: TGroupBox
      Left = 340
      Top = 110
      Width = 306
      Height = 121
      Caption = ' Trecho 2 da Curva '
      TabOrder = 7
      object Label11: TLabel
        Left = 10
        Top = 20
        Width = 107
        Height = 13
        Hint = 'N'#250'mero de ciclos para a tens'#227'o limite de fadiga lf1'
        Caption = 'N'#250'mero de Ciclos (n2):'
        ParentShowHint = False
        ShowHint = True
      end
      object Label12: TLabel
        Left = 10
        Top = 45
        Width = 212
        Height = 13
        Caption = 'Tens'#227'o M'#225'xima Lim.Fadiga R=0 ( lf2 )   [Gm]:'
      end
      object Label13: TLabel
        Left = 10
        Top = 70
        Width = 198
        Height = 13
        Caption = 'Amplitude Lim.Fadiga R=-1 ( lf2 )  [Ge,Go]:'
      end
      object Label14: TLabel
        Left = 10
        Top = 95
        Width = 147
        Height = 13
        Caption = 'Inclina'#231#227'o da Curva S.n - ( b2):'
      end
      object cw_n2: TCWNumEdit
        Left = 230
        Top = 15
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 0
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00030005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174032E202003
          000000084343575363616C650000010000000000000000000000000000000000
          0000000000002440000000000000F03F000000000000000000050000000000D0
          1263410500000000000000F03F05000000000000001440050000000500000000
          000000F03F05000000000084D79741}
      end
      object cw_r0_lf2: TCWNumEdit
        Left = 230
        Top = 40
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 1
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          00000000000000000500000000E0CF126341}
      end
      object cw_r1_lf2: TCWNumEdit
        Left = 230
        Top = 65
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 2
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          00000000000000000500000000007E842E41}
      end
      object cw_b2: TCWNumEdit
        Left = 230
        Top = 90
        Width = 66
        Height = 21
        ParentFont = False
        TabOrder = 3
        ControlData = {
          00000200D20600002C02000004000000FF000000020000000000010000000A43
          43574E756D456469743E00020005000080080000800300000001000000000000
          000100000001000000000000000200000009434357466F726D6174062E232330
          202003000000084343575363616C650000010000000000000000000000000000
          0000000000000000002440000000000000F03F00000000000000000005000000
          0000000000000500000000000000F03F05000000000000001440050000000500
          000000000000000005000000000000005940}
      end
    end
    object CW_rup: TCWNumEdit
      Left = 545
      Top = 43
      Width = 101
      Height = 19
      ParentFont = False
      TabOrder = 3
      ControlData = {
        00000200700A0000F701000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object Referencia1: TEdit
      Left = 75
      Top = 38
      Width = 206
      Height = 21
      TabOrder = 1
      Text = 'Referencia1'
    end
    object Descricao1: TEdit
      Left = 75
      Top = 15
      Width = 571
      Height = 21
      TabOrder = 0
      Text = 'Descricao1'
    end
    object Unidade1: TEdit
      Left = 76
      Top = 60
      Width = 206
      Height = 21
      TabOrder = 2
      Text = 'Unidade1'
    end
    object CW_mgd: TCWNumEdit
      Left = 546
      Top = 65
      Width = 101
      Height = 19
      ParentFont = False
      TabOrder = 4
      ControlData = {
        00000200700A0000F701000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
    object CW_dpad: TCWNumEdit
      Left = 546
      Top = 87
      Width = 101
      Height = 19
      ParentFont = False
      TabOrder = 5
      ControlData = {
        00000200700A0000F701000004000000FF000000020000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174062E232330
        202003000000084343575363616C650000010000000000000000000000000000
        0000000000000000002440000000000000F03F00000000000000000005000000
        0000000000000500000000000000F03F05000000000000001440050000000500
        000000000000000005000000000000005940}
    end
  end
  object BitBtn1: TBitBtn
    Left = 560
    Top = 10
    Width = 111
    Height = 30
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
    OnClick = BitBtn1Click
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
  object BitBtn3: TBitBtn
    Left = 560
    Top = 140
    Width = 111
    Height = 30
    Caption = 'Selecionar Elemento'
    TabOrder = 3
    OnClick = BitBtn3Click
  end
  object BitBtn4: TBitBtn
    Left = 560
    Top = 190
    Width = 111
    Height = 30
    Caption = 'Limpar Elemento'
    TabOrder = 4
    OnClick = BitBtn4Click
  end
  object check_dano: TCheckBox
    Left = 15
    Top = 475
    Width = 416
    Height = 17
    Caption = 'Dano apresentado sempre em nota'#231#227'o cient'#237'fica'
    TabOrder = 5
  end
  object GroupBox4: TGroupBox
    Left = 15
    Top = 500
    Width = 661
    Height = 66
    Caption = 'Observa'#231#245'es'
    TabOrder = 6
    object Label15: TLabel
      Left = 15
      Top = 20
      Width = 631
      Height = 13
      AutoSize = False
      Caption = 
        'Os par'#226'metros de c'#225'lculo que s'#227'o utilizados por todos os m'#233'todos' +
        ' n'#227'o t'#234'm indica'#231#227'o. '
    end
    object Label18: TLabel
      Left = 15
      Top = 40
      Width = 384
      Height = 13
      Caption = 
        'Caso contr'#225'rio '#233' indicado Ge(Gerber), Go(Goodman) e Gm(Goodman m' +
        'odificado).'
    end
  end
  object GroupBox5: TGroupBox
    Left = 560
    Top = 80
    Width = 111
    Height = 56
    Color = clRed
    ParentColor = False
    TabOrder = 7
    object Label17: TLabel
      Left = 14
      Top = 10
      Width = 77
      Height = 16
      Caption = 'ATEN'#199#194'O:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 10
      Top = 33
      Width = 56
      Height = 13
      Caption = 'Elem.Selec:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ActEl: TLabel
      Left = 74
      Top = 30
      Width = 17
      Height = 16
      Alignment = taRightJustify
      Caption = '00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
end
