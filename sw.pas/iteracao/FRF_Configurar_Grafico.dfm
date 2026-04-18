object FRFConfigurarGraficos: TFRFConfigurarGraficos
  Left = 185
  Top = 136
  BorderStyle = bsDialog
  Caption = 'FRFConfigurarGraficos'
  ClientHeight = 460
  ClientWidth = 752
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
  object BtnOk: TBitBtn
    Left = 650
    Top = 15
    Width = 86
    Height = 31
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 5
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
    Left = 650
    Top = 55
    Width = 86
    Height = 31
    Caption = 'Cancelar'
    TabOrder = 6
    Kind = bkCancel
  end
  object GroupBox1: TGroupBox
    Left = 260
    Top = 10
    Width = 201
    Height = 111
    Caption = ' Condições do Trigger '
    TabOrder = 1
    object Label2: TLabel
      Left = 9
      Top = 48
      Width = 87
      Height = 13
      Caption = 'Valor para Trigger:'
    end
    object Label3: TLabel
      Left = 9
      Top = 78
      Width = 92
      Height = 13
      Caption = 'Condição p/Trigger'
    end
    object TriggerAtivo: TCheckBox
      Left = 5
      Top = 20
      Width = 118
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Trigger em Y1 Ativo'
      TabOrder = 0
      OnClick = TriggerAtivoClick
    end
    object CondTrigger: TComboBox
      Left = 105
      Top = 75
      Width = 86
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = CondTriggerChange
      Items.Strings = (
        'Subindo'
        'Descendo')
    end
    object ValTrigger: TEdit
      Left = 105
      Top = 45
      Width = 86
      Height = 21
      MaxLength = 12
      TabOrder = 2
      OnExit = ValTriggerExit
      OnKeyPress = Real_KeyPress
    end
  end
  object GroupBox2: TGroupBox
    Left = 10
    Top = 10
    Width = 241
    Height = 111
    Caption = ' Parametros Gerais de Configuração'
    TabOrder = 0
    object Label5: TLabel
      Left = 9
      Top = 87
      Width = 150
      Height = 13
      Caption = 'Tempo p/Limpar Gráf. XY (seg.)'
      Visible = False
    end
    object Label1: TLabel
      Left = 9
      Top = 68
      Width = 148
      Height = 13
      Caption = 'Pontos p/Alisamento do gráfico'
    end
    object Label4: TLabel
      Left = 15
      Top = 40
      Width = 31
      Height = 13
      Caption = 'Linhas'
    end
    object Label6: TLabel
      Left = 120
      Top = 40
      Width = 38
      Height = 13
      Caption = 'Colunas'
    end
    object Sobrepor: TCheckBox
      Left = 10
      Top = 15
      Width = 221
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Sobrepor gráficos '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = SobreporClick
    end
    object DtLimpar: TEdit
      Left = 165
      Top = 85
      Width = 66
      Height = 19
      MaxLength = 6
      TabOrder = 1
      Visible = False
      OnExit = DtLimparExit
      OnKeyPress = Real_KeyPress
    end
    object PtAlisa: TEdit
      Tag = 1
      Left = 165
      Top = 60
      Width = 66
      Height = 19
      MaxLength = 3
      TabOrder = 2
      Text = 'WWW'
      OnExit = PtAlisaExit
      OnKeyPress = Integer_KeyPress
    end
    object tLin: TEdit
      Left = 50
      Top = 35
      Width = 31
      Height = 19
      Hint = 'Número de gráficos na vertical'
      TabOrder = 3
      Text = 'tLin'
      OnKeyPress = tLinKeyPress
    end
    object tCol: TEdit
      Left = 165
      Top = 35
      Width = 66
      Height = 19
      Hint = 'Número de gráficos na Vertical'
      TabOrder = 4
      Text = 'tCol'
      OnKeyPress = tColKeyPress
    end
  end
  object TabControl: TTabControl
    Left = 10
    Top = 130
    Width = 731
    Height = 316
    TabHeight = 20
    TabOrder = 2
    Tabs.Strings = (
      'Gráfico modo X.t'
      'Gráfico modo X.Y - 1'
      'Gráfico modo X.Y - 2'
      'Gráfico modo X.Y - 3'
      'Gráfico modo X.Y - 4'
      'Gráfico modo X.Y - 5')
    TabIndex = 0
    TabWidth = 121
    OnChange = TabControlChange
    object Tabela1: TStringGrid
      Left = 9
      Top = 65
      Width = 712
      Height = 241
      ColCount = 13
      Ctl3D = False
      DefaultColWidth = 20
      DefaultRowHeight = 16
      FixedCols = 2
      RowCount = 14
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goEditing]
      ParentCtl3D = False
      ScrollBars = ssNone
      TabOrder = 0
      OnDblClick = Tabela1DblClick
      OnDrawCell = Tabela1DrawCell
      OnExit = Tabela1Exit
      OnKeyPress = Tabela1KeyPress
      OnSelectCell = Tabela1SelectCell
    end
    object Memo1: TMemo
      Left = 100
      Top = 35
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
      TabOrder = 1
    end
    object Memo2: TMemo
      Left = 600
      Top = 35
      Width = 61
      Height = 31
      TabStop = False
      Alignment = taCenter
      Color = clBtnFace
      Ctl3D = False
      Enabled = False
      Lines.Strings = (
        'Geração'
        'da Escala')
      ParentCtl3D = False
      TabOrder = 2
    end
    object Memo3: TMemo
      Left = 260
      Top = 35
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
      TabOrder = 3
    end
    object Memo4: TMemo
      Left = 560
      Top = 35
      Width = 41
      Height = 31
      TabStop = False
      Alignment = taCenter
      Color = clBtnFace
      Ctl3D = False
      Enabled = False
      Lines.Strings = (
        'Mostra'
        'Faixas')
      ParentCtl3D = False
      TabOrder = 4
    end
    object Memo5: TMemo
      Left = 325
      Top = 35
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
      TabOrder = 5
    end
    object Memo6: TMemo
      Left = 470
      Top = 35
      Width = 51
      Height = 31
      TabStop = False
      Alignment = taCenter
      Color = clBtnFace
      Ctl3D = False
      Enabled = False
      Lines.Strings = (
        'Fator de '
        'Divisão')
      ParentCtl3D = False
      TabOrder = 6
    end
    object Memo7: TMemo
      Left = 365
      Top = 35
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
      TabOrder = 7
    end
    object Memo8: TMemo
      Left = 405
      Top = 35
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
      TabOrder = 8
    end
    object Memo9: TMemo
      Left = 660
      Top = 35
      Width = 61
      Height = 31
      TabStop = False
      Alignment = taCenter
      Color = clBtnFace
      Ctl3D = False
      Enabled = False
      Lines.Strings = (
        'Tipo de'
        'Escala'
        '')
      ParentCtl3D = False
      TabOrder = 9
    end
    object Memo10: TMemo
      Left = 520
      Top = 35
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
      TabOrder = 10
    end
    object Memo11: TMemo
      Left = 195
      Top = 35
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
      TabOrder = 11
    end
  end
  object BtnCores: TBitBtn
    Left = 555
    Top = 15
    Width = 75
    Height = 25
    Caption = 'Cores'
    TabOrder = 3
    Visible = False
  end
  object BtnModo: TBitBtn
    Left = 555
    Top = 85
    Width = 75
    Height = 25
    Caption = 'BtnModo'
    TabOrder = 4
    Visible = False
    OnClick = BtnModoClick
  end
  object ColorDialog1: TColorDialog
    Ctl3D = True
    Left = 555
    Top = 45
  end
end
