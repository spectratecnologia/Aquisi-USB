object ConfigurarAD1: TConfigurarAD1
  Left = 416
  Top = 256
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Configurar Canais de Entrada (A/D)'
  ClientHeight = 513
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnResize = FormResize
  DesignSize = (
    762
    513)
  PixelsPerInch = 96
  TextHeight = 13
  object CnfST9000: TGroupBox
    Left = 15
    Top = 325
    Width = 556
    Height = 166
    Anchors = [akLeft, akBottom]
    Caption = ' M'#243'dulo ST9000 '
    TabOrder = 21
    object Label9: TLabel
      Left = 10
      Top = 25
      Width = 48
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object Label2: TLabel
      Left = 14
      Top = 50
      Width = 44
      Height = 13
      Caption = 'Val.Gage'
    end
    object Label3: TLabel
      Left = 195
      Top = 50
      Width = 59
      Height = 13
      Caption = 'Gage Factor'
    end
    object Label5: TLabel
      Left = 6
      Top = 100
      Width = 52
      Height = 13
      Caption = 'Tipo Ponte'
    end
    object Label10: TLabel
      Left = 190
      Top = 75
      Width = 65
      Height = 13
      Caption = 'Fator Multiplic'
    end
    object Label11: TLabel
      Left = 365
      Top = 50
      Width = 63
      Height = 13
      Caption = 'Ganho Cond.'
    end
    object Label12: TLabel
      Left = 355
      Top = 75
      Width = 71
      Height = 13
      Caption = 'Volt. Excita'#231#227'o'
    end
    object Label13: TLabel
      Left = 370
      Top = 100
      Width = 56
      Height = 13
      Caption = 'Resit.Calibr.'
    end
    object Label14: TLabel
      Left = 6
      Top = 75
      Width = 52
      Height = 13
      Caption = 'Filtro Canal'
    end
    object Label15: TLabel
      Left = 26
      Top = 125
      Width = 32
      Height = 13
      Caption = 'Crit'#233'rio'
    end
    object Label22: TLabel
      Left = 190
      Top = 125
      Width = 66
      Height = 13
      Caption = 'M'#225'x Estimado'
    end
    object Label23: TLabel
      Left = 180
      Top = 100
      Width = 75
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Bloq. Remoto'
    end
    object Comentario: TLabel
      Left = 10
      Top = 146
      Width = 416
      Height = 13
      AutoSize = False
      Caption = 
        'Aten'#231#227'o: para 1/2 ponte, o valor medido '#233' a m'#233'dia da deforma'#231#227'o ' +
        'dos 2 gages ativos.'
    end
    object DescricaoST9000: TEdit
      Left = 65
      Top = 20
      Width = 476
      Height = 21
      MaxLength = 50
      TabOrder = 0
      Text = 'DescricaoST9000'
    end
    object BtnAtualizaModuloST9000: TBitBtn
      Left = 430
      Top = 120
      Width = 110
      Height = 20
      Hint = 'Atualizar os parametros para todos os canais do Rack'
      Caption = 'Atualiza Rack'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BtnAtualizaModuloClick
    end
    object BtnAtualizaCanaisST9000: TBitBtn
      Left = 430
      Top = 140
      Width = 110
      Height = 20
      Hint = 
        'Atualizar os valores para todos os Canais equivalentes do Sistem' +
        'a'
      Caption = 'Atual.Todos Canais'
      TabOrder = 2
      Visible = False
      OnClick = BtnAtualizaCanaisClick
    end
    object CWGage1: TCWNumEdit
      Tag = 1
      Left = 65
      Top = 45
      Width = 66
      Height = 21
      ParentFont = False
      TabOrder = 3
      OnValueChanged = CWGage1ValueChanged
      ControlData = {
        01000300D20600002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00030005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174042E233020
        03000000084343575363616C6500000100000000000000000000000000000000
        000000000000002440000000000000F03F000000000000000000050000000000
        0000594005000000000000000000050000000000000000000500000005000000
        00000000594005000000000000007940040000001543435742696E64696E6748
        6F6C646572417272617900000000050000001B43435742696E64696E67486F6C
        6465724172726179456469746F7201000000}
    end
    object CWGageFactor: TCWNumEdit
      Tag = 3
      Left = 260
      Top = 45
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 4
      OnValueChanged = CWGage1ValueChanged
      ControlData = {
        010003005F0800002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00030005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174052E232330
        2003000000084343575363616C65000001000000000000000000000000000000
        00000000000000002440000000000000F03F0000000000000000000500000000
        000000F03F0500000000000000F03F0500000000000000144005000000050000
        0000000000000005000000000000005940040000001543435742696E64696E67
        486F6C646572417272617900000000050000001B43435742696E64696E67486F
        6C6465724172726179456469746F7201000000}
    end
    object LstPonte: TComboBox
      Left = 65
      Top = 95
      Width = 111
      Height = 21
      Style = csDropDownList
      TabOrder = 5
      OnChange = LstTipoChange
      Items.Strings = (
        '1/4 Ponte'
        '1/2 Ponte'
        'Pte Completa')
    end
    object CWFiltro: TCWNumEdit
      Tag = 2
      Left = 65
      Top = 70
      Width = 66
      Height = 21
      ParentFont = False
      TabOrder = 6
      OnValueChanged = CWGage1ValueChanged
      ControlData = {
        01000300D20600002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00030005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174022E200300
        0000084343575363616C65000001000000000000000000000000000000000000
        00000000002440000000000000F03F0000000000000000000500000000000000
        4440050000000000000000000500000000000000000005000000050000000000
        0000444005000000000000008940040000001543435742696E64696E67486F6C
        646572417272617900000000050000001B43435742696E64696E67486F6C6465
        724172726179456469746F7201000000}
    end
    object LstExcitacao: TComboBox
      Tag = 4
      Left = 430
      Top = 70
      Width = 111
      Height = 21
      Style = csDropDownList
      TabOrder = 7
      OnChange = LstChange
      Items.Strings = (
        '1 ( 0,25 Volts )'
        '2 ( 0,50 Volts )'
        '3 ( 1,00 Volts )'
        '4 ( 2,00 Volts )'
        '5 ( 3,00 Volts )'
        '6 ( 5,00 Volts )'
        '7 ( 7,50 Volts )'
        '8 ( 10,0 Volts )')
    end
    object LstBloq: TComboBox
      Tag = 2
      Left = 260
      Top = 95
      Width = 81
      Height = 21
      Style = csDropDownList
      TabOrder = 8
      OnChange = LstChange
      Items.Strings = (
        '< NAO >'
        '< SIM >')
    end
    object LstGanho: TComboBox
      Tag = 3
      Left = 430
      Top = 45
      Width = 111
      Height = 21
      Style = csDropDownList
      TabOrder = 9
      OnChange = LstChange
      Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8')
    end
    object LstCriterio: TComboBox
      Tag = 1
      Left = 65
      Top = 120
      Width = 111
      Height = 21
      Hint = 'Definir  crit'#233'rio para c'#225'lculo do fundo de Escala Autom'#225'tico'
      Style = csDropDownList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 10
      OnChange = LstChange
      Items.Strings = (
        'Fixar Excita'#231#227'o'
        'Otimizar Ganho')
    end
    object CWFatorMult: TCWNumEdit
      Tag = 4
      Left = 260
      Top = 70
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 11
      OnValueChanged = CWGage1ValueChanged
      ControlData = {
        010003005F0800002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00020005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174052E232330
        2003000000084343575363616C65000001000000000000000000000000000000
        00000000000000002440000000000000F03F0000000000000000000500000000
        0000000000050000000000000000000500000000000000000005000000050000
        00000000000000050000000000D0126341040000001543435742696E64696E67
        486F6C646572417272617900000000050000001B43435742696E64696E67486F
        6C6465724172726179456469746F7201000000}
    end
    object LstResCalib: TComboBox
      Tag = 5
      Left = 430
      Top = 95
      Width = 111
      Height = 21
      Style = csDropDownList
      TabOrder = 12
      OnChange = LstChange
      Items.Strings = (
        '1'
        '2'
        '3'
        '4')
    end
    object CWMaximo: TCWNumEdit
      Tag = 5
      Left = 260
      Top = 120
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 13
      OnValueChanged = CWMaximoValueChanged
      ControlData = {
        010003005F0800002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00030005000080080000800300000001000000000000
        000100000001000000000000000200000009434357466F726D6174052E232330
        2003000000084343575363616C65000001000000000000000000000000000000
        00000000000000002440000000000000F03F0000000000000000000500000000
        0000000000050000000000000000000500000000000000000005000000050000
        0000000000000005000000000060E34641040000001543435742696E64696E67
        486F6C646572417272617900000000050000001B43435742696E64696E67486F
        6C6465724172726179456469746F7201000000}
    end
  end
  object CnfCanal: TGroupBox
    Left = 15
    Top = 325
    Width = 556
    Height = 166
    Anchors = [akLeft, akBottom]
    Caption = ' M'#243'dulo DC de 4 Canais '
    TabOrder = 20
    object Label1: TLabel
      Left = 0
      Top = 75
      Width = 75
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tipo de Ponte'
    end
    object LbVal1: TLabel
      Left = 255
      Top = 55
      Width = 85
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'LbVal1'
    end
    object LbVal2: TLabel
      Left = 255
      Top = 80
      Width = 85
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'LbVal2'
    end
    object Label4: TLabel
      Left = 10
      Top = 20
      Width = 48
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object LbVal3: TLabel
      Left = 255
      Top = 100
      Width = 85
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Fator Multiplic.'
    end
    object Label6: TLabel
      Left = 0
      Top = 100
      Width = 75
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Voltag.Excita.'
    end
    object Label7: TLabel
      Left = 0
      Top = 50
      Width = 75
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Filtro do Canal'
    end
    object Label8: TLabel
      Left = 0
      Top = 125
      Width = 75
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Bloq. Remoto'
    end
    object Label30: TLabel
      Left = 445
      Top = 30
      Width = 60
      Height = 13
      Caption = 'Ganho Prog:'
    end
    object Label31: TLabel
      Left = 275
      Top = 125
      Width = 67
      Height = 13
      Caption = 'Zero Prog (%):'
    end
    object Label35: TLabel
      Left = 445
      Top = 75
      Width = 33
      Height = 13
      Caption = 'C.Dec.'
    end
    object LstTipo: TComboBox
      Left = 80
      Top = 70
      Width = 161
      Height = 21
      Style = csDropDownList
      TabOrder = 0
      OnChange = LstTipoChange
      Items.Strings = (
        'Transdutor Tipo 1 (mV/Volt)'
        'Gage 1/4 de Ponte'
        'Gage 1/2 Ponte'
        'Gage Ponte Completa'
        'Transdutor Tipo 2 (UE/Volts)')
    end
    object DescricaoCanal: TEdit
      Left = 80
      Top = 20
      Width = 346
      Height = 21
      MaxLength = 50
      TabOrder = 1
      Text = 'DescricaoCanal'
    end
    object LstVExcitacao: TComboBox
      Left = 80
      Top = 95
      Width = 161
      Height = 21
      Style = csDropDownList
      TabOrder = 2
      OnChange = LstVExcitacaoChange
    end
    object LstFiltro: TComboBox
      Left = 80
      Top = 45
      Width = 161
      Height = 21
      Style = csDropDownList
      TabOrder = 3
      OnChange = LstFiltroChange
    end
    object CWVal1: TCWNumEdit
      Left = 345
      Top = 45
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 4
      OnExit = CWVal1Exit
      OnKeyPress = CWVal1KeyPress
      ControlData = {
        010003005F0800002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00020005000080080000800000000001000000000000
        000100000001000000000000000200000009434357466F726D6174052E232330
        2003000000084343575363616C65000001000000000000000000000000000000
        00000000000000002440000000000000F03F0000000000000000000500000000
        0000805B40050000000000000000000500000000000000000005000000050000
        0000000000F03F05000000000000C07740040000001543435742696E64696E67
        486F6C646572417272617900000000050000001B43435742696E64696E67486F
        6C6465724172726179456469746F7201000000}
    end
    object CWVal2: TCWNumEdit
      Left = 345
      Top = 70
      Width = 81
      Height = 21
      ParentFont = False
      TabOrder = 5
      OnExit = CWVal2Exit
      OnKeyPress = CWVal2KeyPress
      ControlData = {
        010003005F0800002C02000004000000FF000100030000000000010000000A43
        43574E756D456469743E00030005000080080000800000000001000000000000
        000100000001000000000000000200000009434357466F726D6174052E232330
        2003000000084343575363616C65000001000000000000000000000000000000
        00000000000000002440000000000000F03F0000000000000000000500000000
        0000000000050000000000000000000500000000000000000005000000050000
        0000000000000005000000000000408F40040000001543435742696E64696E67
        486F6C646572417272617900000000050000001B43435742696E64696E67486F
        6C6465724172726179456469746F7201000000}
    end
    object BtnAtualizaModulo: TBitBtn
      Left = 440
      Top = 125
      Width = 106
      Height = 25
      Hint = 'Atualizar os parametros para todos os canais do M'#243'dulo'
      Caption = 'Atualiza M'#243'dulo'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      OnClick = BtnAtualizaModuloClick
    end
    object BtnAtualizaCanais: TBitBtn
      Left = 440
      Top = 95
      Width = 105
      Height = 25
      Hint = 
        'Atualizar os valores para todos os Canais equivalentes do Sistem' +
        'a'
      Caption = 'Atual.Todos Canais'
      TabOrder = 8
      OnClick = BtnAtualizaCanaisClick
    end
    object BloqRemoto: TComboBox
      Left = 80
      Top = 120
      Width = 161
      Height = 21
      Style = csDropDownList
      TabOrder = 9
      OnChange = BloqRemotoChange
      Items.Strings = (
        '< NAO >'
        '< SIM >')
    end
    object LbGanho: TStaticText
      Left = 445
      Top = 45
      Width = 76
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'LbGanho'
      TabOrder = 10
      Transparent = False
    end
    object CSZero: TSEdit
      Left = 345
      Top = 120
      Width = 81
      Height = 21
      SAlignment = taRightJustify
      SDecimals = 2
      SSpacingRight = 1
      AccelInc = 0.100000001490116100
      IncDecValue = 0.009999999776482582
      Maximum = 100.000000000000000000
      Minimum = -100.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 11
      TabStop = False
      Text = '0,00 '
      OnKeyPress = CSZeroKeyPress
      OnValueChanged = CSZeroValueChanged
      DesignSize = (
        81
        21)
    end
    object LstCDec: TComboBox
      Left = 480
      Top = 70
      Width = 61
      Height = 21
      Style = csDropDownList
      TabOrder = 12
      Items.Strings = (
        '0'
        '1'
        '2'
        '3')
    end
    object CWVal3: TSEdit
      Left = 345
      Top = 94
      Width = 81
      Height = 21
      SAlignment = taRightJustify
      SButtonVisible = False
      SDecimals = 3
      IncDecValue = 1.000000000000000000
      Maximum = 10000000.000000000000000000
      Value = 0.000000000000000000
      TabOrder = 6
      Text = '0,000'
      DesignSize = (
        81
        21)
    end
  end
  object TabelaAD1: TStringGrid
    Left = 15
    Top = 40
    Width = 650
    Height = 276
    Anchors = [akLeft, akTop, akBottom]
    ColCount = 13
    DefaultColWidth = 30
    DefaultRowHeight = 16
    FixedCols = 5
    RowCount = 128
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing]
    TabOrder = 0
    OnColumnMoved = TabelaAD1Moved
    OnDblClick = TabelaAD1DblClick
    OnDrawCell = TabelaAD1DrawCell
    OnKeyPress = TabelaAD1KeyPress
    OnRowMoved = TabelaAD1Moved
    OnSelectCell = TabelaAD1SelectCell
    ColWidths = (
      30
      52
      30
      30
      30
      95
      70
      65
      67
      30
      30
      30
      30)
    RowHeights = (
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16
      16)
  end
  object Panel8: TPanel
    Left = 565
    Top = 10
    Width = 35
    Height = 31
    TabOrder = 1
    DesignSize = (
      35
      31)
    object Label16: TLabel
      Left = 1
      Top = 1
      Width = 33
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Tipo'
    end
    object Label17: TLabel
      Left = 1
      Top = 15
      Width = 33
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Termp'
    end
  end
  object Panel9: TPanel
    Left = 275
    Top = 10
    Width = 35
    Height = 31
    TabOrder = 2
    DesignSize = (
      35
      31)
    object Label18: TLabel
      Left = 1
      Top = 1
      Width = 30
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Canal'
    end
    object Label19: TLabel
      Left = 1
      Top = 15
      Width = 30
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Ativo'
    end
  end
  object Panel10: TPanel
    Left = 310
    Top = 10
    Width = 70
    Height = 31
    TabOrder = 3
    DesignSize = (
      70
      31)
    object Label20: TLabel
      Left = 1
      Top = 1
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Mnemonico'
    end
    object Label21: TLabel
      Left = 1
      Top = 15
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'do Canal'
    end
  end
  object Panel12: TPanel
    Left = 380
    Top = 10
    Width = 70
    Height = 31
    TabOrder = 4
    DesignSize = (
      70
      31)
    object Label24: TLabel
      Left = 1
      Top = 1
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Unidade de'
    end
    object Label25: TLabel
      Left = 1
      Top = 15
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Eng.do Canal'
    end
  end
  object Panel13: TPanel
    Left = 450
    Top = 10
    Width = 70
    Height = 31
    TabOrder = 5
    DesignSize = (
      70
      31)
    object Label26: TLabel
      Left = 1
      Top = 1
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'F.Escala'
    end
    object Label27: TLabel
      Left = 1
      Top = 15
      Width = 68
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'p/ 10 Volts'
    end
  end
  object Panel14: TPanel
    Left = 240
    Top = 10
    Width = 35
    Height = 31
    TabOrder = 6
    DesignSize = (
      35
      31)
    object Label28: TLabel
      Left = 1
      Top = 1
      Width = 33
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Seq.'
    end
    object Label29: TLabel
      Left = 1
      Top = 15
      Width = 33
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Aquisi'
    end
  end
  object Panel16: TPanel
    Left = 600
    Top = 10
    Width = 45
    Height = 31
    Hint = 'Bloquear Comandos Remotos'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
    DesignSize = (
      45
      31)
    object Label32: TLabel
      Left = 1
      Top = 1
      Width = 43
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Offset'
    end
    object Label33: TLabel
      Left = 1
      Top = 15
      Width = 43
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Inicial'
    end
  end
  object Panel19: TPanel
    Left = 115
    Top = 10
    Width = 124
    Height = 31
    TabOrder = 8
    DesignSize = (
      124
      31)
    object Label38: TLabel
      Left = 1
      Top = 1
      Width = 122
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Valor Medido'
    end
    object Label39: TLabel
      Left = 1
      Top = 15
      Width = 58
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Volts'
    end
    object Label40: TLabel
      Left = 55
      Top = 15
      Width = 67
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Unid.Eng.'
    end
    object Bevel2: TBevel
      Left = 55
      Top = 15
      Width = 10
      Height = 20
      Shape = bsLeftLine
    end
  end
  object BitBtn1: TBitBtn
    Left = 675
    Top = 365
    Width = 75
    Height = 25
    Hint = 'Ler Arquivo de Configura'#231#227'o'
    Caption = 'Ler Cnf'
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
    ParentShowHint = False
    ShowHint = True
    TabOrder = 9
    OnClick = LerSalvarConfiguracao
  end
  object BitBtn2: TBitBtn
    Tag = 1
    Left = 675
    Top = 390
    Width = 75
    Height = 25
    Hint = 'Salvar configura'#231#227'o atual em arquivo'
    Caption = 'Salvar'
    Glyph.Data = {
      E6040000424DE604000000000000360000002800000014000000140000000100
      180000000000B0040000C40E0000C40E00000000000000000000BFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
      7F000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFBFBFBF0000FF0000FFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000
      0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000000000
      000000000000000000BFBFBFBFBFBFBFBFBF0000000000000000000000000000
      00BFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFFFFFFF7F00007F00007F00007F00007F0000FFFFFF0000
      00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF
      BFBFBFBFBFBFBFBFBF7F7F7F000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFFFFFFF7F00007F00007F00007F00007F0000FFFFFF000000BFBFBF00000000
      0000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF0000000000000000
      000000007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFF7F00007F
      00007F0000FFFFFF7F7F7F7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
      BFBFBFBFBFBFBFBFBFBF}
    ParentShowHint = False
    ShowHint = True
    TabOrder = 10
    OnClick = LerSalvarConfiguracao
  end
  object BitBtn6: TBitBtn
    Left = 675
    Top = 460
    Width = 75
    Height = 31
    Caption = 'Def Trigger'
    TabOrder = 11
    Visible = False
  end
  object BitBtn7: TBitBtn
    Left = 675
    Top = 120
    Width = 75
    Height = 31
    Caption = 'Escala Graf.'
    TabOrder = 12
    OnClick = BitBtn7Click
  end
  object BitBtn8: TBitBtn
    Left = 675
    Top = 40
    Width = 76
    Height = 30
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
    TabOrder = 13
  end
  object BitBtn9: TBitBtn
    Left = 675
    Top = 75
    Width = 76
    Height = 30
    Caption = 'Cancelar'
    Kind = bkCancel
    NumGlyphs = 2
    TabOrder = 14
  end
  object Panel21: TPanel
    Left = 35
    Top = 24
    Width = 59
    Height = 16
    TabOrder = 15
    DesignSize = (
      59
      16)
    object Label44: TLabel
      Left = 1
      Top = 1
      Width = 57
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Modulo'
    end
  end
  object Panel22: TPanel
    Left = 16
    Top = 24
    Width = 18
    Height = 16
    TabOrder = 16
    DesignSize = (
      18
      16)
    object Label45: TLabel
      Left = 2
      Top = 1
      Width = 13
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'R'
    end
  end
  object GroupSt9000: TGroupBox
    Left = 575
    Top = 325
    Width = 91
    Height = 171
    Anchors = [akLeft, akBottom]
    Caption = '    ST9000     '
    TabOrder = 17
    Visible = False
    object BtnST9000: TBitBtn
      Left = 10
      Top = 15
      Width = 71
      Height = 21
      Hint = 'Configurar Param'#234'tros da Serial de comunica'#231#227'o com Rack ST9000'
      Caption = 'Progr Serial'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BtnST9000Click
    end
    object Stat1: TStaticText
      Left = 10
      Top = 40
      Width = 21
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Transparent = False
    end
    object Stat2: TStaticText
      Left = 10
      Top = 65
      Width = 21
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object Stat3: TStaticText
      Left = 10
      Top = 90
      Width = 21
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '3'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Transparent = False
    end
    object Stat4: TStaticText
      Left = 10
      Top = 115
      Width = 21
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '4'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Transparent = False
    end
    object BtnLeds: TCWButton
      Left = 10
      Top = 140
      Width = 71
      Height = 20
      ParentColor = False
      ParentFont = False
      TabOrder = 5
      OnClick = BtnLedsClick
      ControlData = {
        01000300570700001102000044000000FF01000100030000000000010000000A
        434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
        000000000000030000000A434357456E756D456C7401000000034F6666200100
        00040000000943447261774C69737404000000050000000A434357447261774F
        626A3E0000000800008008000080060000000C43435754657874496D61676500
        0000000090826A03000000000000000000000000070000000A43435744726177
        4F626A3C0000000800008008000080080000000C43435754657874496D616765
        00000000044C65647380016A03000000000000000000000000090000000A4343
        57447261774F626A3E00000008000080080000800A0000000C43435754657874
        496D61676500000000044C656473130000000000000000000000000000000B00
        00000A434357447261774F626A3E0000000F0000800F0000800C0000000C4343
        5750696374496D616765000500000100000001000000020000000F0000800F00
        0080808080008080800002000000000000000000000005000000000000000000
        0D0000000A434357456E756D456C7401000000024F6E1F0100000E0000000943
        447261774C697374040000000F0000000A434357447261774F626A3E00000008
        00008008000080060000000000000000000000100000000A434357447261774F
        626A3E0000000800008008000080080000000000000000000000110000000A43
        4357447261774F626A3C00000008000080080000800A00000000000000000000
        00120000000A434357447261774F626A3E00000000FF000000FF000013000000
        0C43435750696374496D6167650005000001000000010000000200000000FF00
        0000FF0000808080008080800002000000000000000000000005000000000000
        000000140000001543435742696E64696E67486F6C6465724172726179000000
        00150000001B43435742696E64696E67486F6C6465724172726179456469746F
        72010000000C00000000000000000000000100000001000000160000000A4343
        57447261774F626A3E0000000F0000800F000080170000000C43435750696374
        496D6167650005000001000000010000001E0100000F0000800F000080808080
        008080800002000000000000000000000006000000000000000B000000120000
        000000000000000000180000000A434357447261774F626A3E0000000F000080
        0F000080080000000000000000000000190000000A434357447261774F626A3E
        0000000F0000800F0000800A00000000000000000000001A0000000A43435744
        7261774F626A3E000000080000800F000080060000000000000000000000}
    end
    object BtnConecta1: TBitBtn
      Tag = 1
      Left = 35
      Top = 40
      Width = 45
      Height = 21
      Caption = 'Conect'
      TabOrder = 6
      OnMouseUp = BtnConecta1MouseUp
    end
    object BtnConecta2: TBitBtn
      Tag = 2
      Left = 35
      Top = 65
      Width = 45
      Height = 21
      Caption = 'Conect'
      TabOrder = 7
      OnMouseUp = BtnConecta1MouseUp
    end
    object BtnConecta3: TBitBtn
      Tag = 3
      Left = 35
      Top = 90
      Width = 45
      Height = 21
      Caption = 'Conect'
      TabOrder = 8
      OnMouseUp = BtnConecta1MouseUp
    end
    object BtnConecta4: TBitBtn
      Tag = 4
      Left = 36
      Top = 115
      Width = 45
      Height = 21
      Caption = 'Conect'
      TabOrder = 9
      OnMouseUp = BtnConecta1MouseUp
    end
  end
  object Panel26: TPanel
    Left = 95
    Top = 24
    Width = 19
    Height = 16
    TabOrder = 18
    DesignSize = (
      19
      16)
    object Label43: TLabel
      Left = 2
      Top = 1
      Width = 14
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'C'
    end
  end
  object Panel28: TPanel
    Left = 520
    Top = 10
    Width = 45
    Height = 31
    TabOrder = 19
    DesignSize = (
      45
      31)
    object Label51: TLabel
      Left = 1
      Top = 1
      Width = 43
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Tipo de'
    end
    object Label52: TLabel
      Left = 1
      Top = 15
      Width = 43
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Ponte'
    end
  end
  object PanelCalib: TPanel
    Left = 675
    Top = 165
    Width = 76
    Height = 191
    BevelInner = bvLowered
    TabOrder = 22
    object BtnAutoBal: TBitBtn
      Left = 6
      Top = 70
      Width = 65
      Height = 26
      Caption = 'Auto Bal.'
      TabOrder = 0
      OnClick = BtnAutoBalClick
    end
    object BtnGlobal: TCWButton
      Left = 6
      Top = 5
      Width = 65
      Height = 31
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      OnClick = BtnGlobalClick
      ControlData = {
        01000300B80600003403000044000000FF01000100030000000000010000000A
        434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
        000000000000030000000A434357456E756D456C7401000000034F6666200100
        00040000000943447261774C69737404000000050000000A434357447261774F
        626A3E0000000800008008000080060000000C43435754657874496D61676500
        0000000000000000000000000000000000000000070000000A43435744726177
        4F626A3C0000000800008008000080080000000C43435754657874496D616765
        0000000006476C6F62616C13000000000000000000000000000000090000000A
        434357447261774F626A3E00000008000080080000800A0000000C4343575465
        7874496D6167650000000006476C6F62616C1300000000000000000000000000
        00000B0000000A434357447261774F626A3E0000000F0000800F0000800C0000
        000C43435750696374496D616765000500000100000001000000020000000F00
        00800F0000808080800080808000020000000000000000000000050000000000
        000000000D0000000A434357456E756D456C7401000000024F6E1F0100000E00
        00000943447261774C697374040000000F0000000A434357447261774F626A3E
        0000000800008008000080060000000000000000000000100000000A43435744
        7261774F626A3E00000008000080080000800800000000000000000000001100
        00000A434357447261774F626A3C00000008000080080000800A000000000000
        0000000000120000000A434357447261774F626A3E000000FFFF0000FFFF0000
        130000000C43435750696374496D616765000500000100000001000000020000
        00FFFF0000FFFF00008080800080808000020000000000000000000000050000
        00000000000000140000001543435742696E64696E67486F6C64657241727261
        7900000000150000001B43435742696E64696E67486F6C646572417272617945
        6469746F72010000000C00000000000000000000000100000001000000160000
        000A434357447261774F626A3E0000000F0000800F000080170000000C434357
        50696374496D6167650005000001000000010000001E0100000F0000800F0000
        80808080008080800002000000000000000000000006000000000000000B0000
        00120000000000000000000000180000000A434357447261774F626A3E000000
        0F0000800F000080080000000000000000000000190000000A43435744726177
        4F626A3E0000000F0000800F0000800A00000000000000000000001A0000000A
        434357447261774F626A3E000000080000800F00008006000000000000000000
        0000}
    end
    object GroupCalSt9000: TGroupBox
      Left = 5
      Top = 105
      Width = 66
      Height = 81
      Caption = 'ST9000'
      TabOrder = 2
      Visible = False
      object BtnFSAuto: TBitBtn
        Left = 5
        Top = 45
        Width = 55
        Height = 29
        Hint = 'Calcular Fundo de Escala Autom'#225'tico'
        Caption = 'FS Auto '
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = BtnFSAutoClick
      end
      object BtnCalNeg: TCWButton
        Left = 5
        Top = 15
        Width = 55
        Height = 29
        ParentColor = False
        ParentFont = False
        TabOrder = 1
        OnClick = BtnCalNegClick
        ControlData = {
          01000300AF050000FF02000044000000FF01000100030000000000010000000A
          434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
          000000000000030000000A434357456E756D456C7401000000034F6666200100
          00040000000943447261774C69737404000000050000000A434357447261774F
          626A3E0000000800008008000080060000000C43435754657874496D61676500
          00000000C8936903000000000000000000000000070000000A43435744726177
          4F626A3C0000000800008008000080080000000C43435754657874496D616765
          000000000B43616C6962726120282D2913000000000000000000000000000000
          090000000A434357447261774F626A3E00000008000080080000800A0000000C
          43435754657874496D616765000000000B43616C6962726120282D29703F6903
          0000000000000000000000000B0000000A434357447261774F626A3E0000000F
          0000800F0000800C0000000C43435750696374496D6167650005000001000000
          01000000020000000F0000800F00008080808000808080000200000000000000
          00000000050000000000000000000D0000000A434357456E756D456C74010000
          00024F6E1F0100000E0000000943447261774C697374040000000F0000000A43
          4357447261774F626A3E00000008000080080000800600000000000000000000
          00100000000A434357447261774F626A3E000000080000800800008008000000
          0000000000000000110000000A434357447261774F626A3C0000000800008008
          0000800A0000000000000000000000120000000A434357447261774F626A3E00
          000000FF000000FF0000130000000C43435750696374496D6167650005000001
          000000010000000200000000FF000000FF000080808000808080000200000000
          0000000000000005000000000000000000140000001543435742696E64696E67
          486F6C646572417272617900000000150000001B43435742696E64696E67486F
          6C6465724172726179456469746F72010000000C000000000000000000000001
          00000001000000160000000A434357447261774F626A3E0000000F0000800F00
          0080170000000C43435750696374496D6167650005000001000000010000001E
          0100000F0000800F000080808080008080800002000000000000000000000006
          000000000000000B000000120000000000000000000000180000000A43435744
          7261774F626A3E0000000F0000800F0000800800000000000000000000001900
          00000A434357447261774F626A3E0000000F0000800F0000800A000000000000
          00000000001A0000000A434357447261774F626A3E000000080000800F000080
          060000000000000000000000}
      end
    end
    object BtnCalibra: TCWButton
      Left = 6
      Top = 40
      Width = 65
      Height = 25
      ParentColor = False
      ParentFont = False
      TabOrder = 3
      OnClick = BtnCalibraClick
      ControlData = {
        01000300B80600009502000044000000FF01000100030000000000010000000A
        434357426F6F6C65616E3E0A0000050000800200000007434357456E756D0200
        000000000000030000000A434357456E756D456C7401000000034F6666200100
        00040000000943447261774C69737404000000050000000A434357447261774F
        626A3E0000000800008008000080060000000C43435754657874496D61676500
        0000000020FB1201000000000000000000000000070000000A43435744726177
        4F626A3C0000000800008008000080080000000C43435754657874496D616765
        000000000B43616C6962726120282B2900000000000000000000000000000000
        090000000A434357447261774F626A3E00000008000080080000800A0000000C
        43435754657874496D616765000000000B43616C6962726120282B2934341301
        0000000000000000000000000B0000000A434357447261774F626A3E0000000F
        0000800F0000800C0000000C43435750696374496D6167650005000001000000
        01000000020000000F0000800F00008080808000808080000200000000000000
        00000000050000000000000000000D0000000A434357456E756D456C74010000
        00024F6E1F0100000E0000000943447261774C697374040000000F0000000A43
        4357447261774F626A3E00000008000080080000800600000000000000000000
        00100000000A434357447261774F626A3E000000080000800800008008000000
        0000000000000000110000000A434357447261774F626A3C0000000800008008
        0000800A0000000000000000000000120000000A434357447261774F626A3E00
        000000FF000000FF0000130000000C43435750696374496D6167650005000001
        000000010000000200000000FF000000FF000080808000808080000200000000
        0000000000000005000000000000000000140000001543435742696E64696E67
        486F6C646572417272617900000000150000001B43435742696E64696E67486F
        6C6465724172726179456469746F72010000000C000000000000000000000001
        00000001000000160000000A434357447261774F626A3E0000000F0000800F00
        0080170000000C43435750696374496D6167650005000001000000010000001E
        0100000F0000800F000080808080008080800002000000000000000000000006
        000000000000000B000000120000000000000000000000180000000A43435744
        7261774F626A3E0000000F0000800F0000800800000000000000000000001900
        00000A434357447261774F626A3E0000000F0000800F0000800A000000000000
        00000000001A0000000A434357447261774F626A3E000000080000800F000080
        060000000000000000000000}
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
    Left = 730
    Top = 5
  end
  object OpenDialog1: TOpenDialog
    Left = 675
    Top = 420
  end
  object SaveDialog1: TSaveDialog
    Left = 705
    Top = 420
  end
  object PopupTermopar: TPopupMenu
    AutoPopup = False
    Left = 670
    Top = 5
    object TipoJ1: TMenuItem
      Caption = 'Tipo J'
      OnClick = SelecionarTipoTermopar
    end
    object TipoK1: TMenuItem
      Tag = 1
      Caption = 'Tipo K'
      OnClick = SelecionarTipoTermopar
    end
    object TipoR1: TMenuItem
      Tag = 2
      Caption = 'Tipo R'
      OnClick = SelecionarTipoTermopar
    end
    object TipoS1: TMenuItem
      Tag = 3
      Caption = 'Tipo S'
      OnClick = SelecionarTipoTermopar
    end
    object TipoT1: TMenuItem
      Tag = 4
      Caption = 'Tipo T'
      OnClick = SelecionarTipoTermopar
    end
    object Cancelar4: TMenuItem
      Caption = 'Cancelar'
    end
  end
  object PopupTipo: TPopupMenu
    AutoPopup = False
    Left = 700
    Top = 5
    object Gage14dePonte1: TMenuItem
      Tag = 1
      Caption = 'Gage 1/4 de Ponte'
      OnClick = SelecionarTipoTransdutor
    end
    object Gage12ponte1: TMenuItem
      Tag = 2
      Caption = 'Gage 1/2 ponte'
      OnClick = SelecionarTipoTransdutor
    end
    object gagePteCompleta1: TMenuItem
      Tag = 3
      Caption = 'Gage Pte Completa'
      OnClick = SelecionarTipoTransdutor
    end
    object TransdutorTipo11: TMenuItem
      Caption = 'Transdutor Tipo 1'
      OnClick = SelecionarTipoTransdutor
    end
    object TransdutorTipo21: TMenuItem
      Tag = 4
      Caption = 'Transdutor Tipo 2'
      OnClick = SelecionarTipoTransdutor
    end
    object Cancelar1: TMenuItem
      Tag = -1
      Caption = 'Cancelar'
    end
  end
end
