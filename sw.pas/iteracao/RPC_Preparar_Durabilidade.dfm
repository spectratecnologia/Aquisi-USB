object PrepararDurabilidade: TPrepararDurabilidade
  Left = 228
  Top = 124
  BorderStyle = bsDialog
  Caption = 'PrepararDurabilidade'
  ClientHeight = 499
  ClientWidth = 759
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 15
    Width = 78
    Height = 13
    Caption = 'Arq.Durabilidade'
  end
  object SpeedButton1: TSpeedButton
    Left = 615
    Top = 10
    Width = 23
    Height = 22
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
    OnClick = SelArquivoDur
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 40
    Width = 626
    Height = 146
    Caption = ' Par'#226'metros Gerais do Arquivo '
    TabOrder = 0
    object Label2: TLabel
      Left = 9
      Top = 50
      Width = 136
      Height = 13
      Caption = 'Numero Total de Repeti'#231#245'es'
    end
    object Label7: TLabel
      Left = 9
      Top = 75
      Width = 124
      Height = 13
      Caption = 'Repeti'#231#227'o Atual do Teste:'
    end
    object Label8: TLabel
      Left = 9
      Top = 110
      Width = 123
      Height = 13
      Caption = 'Pr'#243'ximo Passo a Executar'
    end
    object CompararRef: TCheckBox
      Left = 10
      Top = 20
      Width = 198
      Height = 17
      Caption = 'Comparar Resposta com Refer'#234'ncia   '
      TabOrder = 0
      OnClick = CompararRefClick
    end
    object GroupBox2: TGroupBox
      Left = 265
      Top = 15
      Width = 346
      Height = 121
      Caption = ' Refer'#234'ncia Equivalente '
      TabOrder = 1
      object Label3: TLabel
        Left = 17
        Top = 20
        Width = 48
        Height = 13
        Caption = 'Descri'#231#227'o'
      end
      object Label4: TLabel
        Left = 18
        Top = 40
        Width = 40
        Height = 13
        Caption = 'Unidade'
      end
      object Label5: TLabel
        Left = 5
        Top = 70
        Width = 189
        Height = 13
        Caption = 'Rela'#231#227'o Refer'#234'ncia Equiv./Tempo(seg)'
      end
      object Label6: TLabel
        Left = 5
        Top = 95
        Width = 192
        Height = 13
        Caption = 'Valor Inicial para Refer'#234'ncia Equivalente'
      end
      object Descricao: TEdit
        Left = 75
        Top = 15
        Width = 256
        Height = 21
        TabOrder = 0
        Text = 'Descricao'
        OnChange = DescricaoChange
      end
      object Unidade: TEdit
        Left = 75
        Top = 40
        Width = 256
        Height = 21
        TabOrder = 1
        Text = 'Unidade'
        OnChange = UnidadeChange
      end
    end
    object TotalPasses: TSEdit
      Left = 155
      Top = 45
      Width = 81
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 999999.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 2
      Text = '1  '
      OnValueChanged = TotalPassesValueChanged
      DesignSize = (
        81
        23)
    end
    object NumPasses: TSEdit
      Left = 155
      Top = 70
      Width = 81
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 999999.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 3
      Text = '1  '
      OnValueChanged = NumPassesValueChanged
      DesignSize = (
        81
        23)
    end
    object Relacao: TSEdit
      Left = 465
      Top = 80
      Width = 121
      Height = 23
      SAlignment = taRightJustify
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 999999.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 4
      Text = '0,000  '
      OnValueChanged = RelacaoValueChanged
      DesignSize = (
        121
        23)
    end
    object ValInicial: TSEdit
      Left = 465
      Top = 105
      Width = 121
      Height = 23
      SAlignment = taRightJustify
      SDecimals = 3
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 999999.000000000000000000
      SRangeChecking = True
      Value = 0.000000000000000000
      TabOrder = 5
      Text = '0,000  '
      OnValueChanged = ValInicialValueChanged
      DesignSize = (
        121
        23)
    end
    object pAtual: TSEdit
      Left = 155
      Top = 105
      Width = 81
      Height = 23
      SAlignment = taRightJustify
      SSpacingRight = 2
      IncDecValue = 1.000000000000000000
      Maximum = 32.000000000000000000
      Minimum = 1.000000000000000000
      SRangeChecking = True
      Value = 1.000000000000000000
      TabOrder = 6
      TabStop = False
      Text = '1  '
      OnValueChanged = pAtualValueChanged
      DesignSize = (
        81
        23)
    end
  end
  object ArqDurabilidade: TEdit
    Left = 105
    Top = 10
    Width = 511
    Height = 21
    ReadOnly = True
    TabOrder = 1
    Text = 'ArqDurabilidade'
    OnDblClick = SelArquivoDur
  end
  object GroupBox3: TGroupBox
    Left = 15
    Top = 195
    Width = 730
    Height = 290
    Caption = ' Seq'#252#234'ncia de Arquivos do Programa de Durabilidade '
    TabOrder = 2
    object TabelaArq: TStringGrid
      Left = 10
      Top = 51
      Width = 710
      Height = 200
      ColCount = 7
      Ctl3D = False
      DefaultColWidth = 40
      DefaultRowHeight = 17
      RowCount = 32
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goAlwaysShowEditor]
      ParentCtl3D = False
      ScrollBars = ssVertical
      TabOrder = 0
      OnDblClick = TabelaArqDblClick
      OnDrawCell = TabelaArqDrawCell
      OnEnter = TabelaArqEnter
      OnExit = TabelaArqExit
      OnKeyPress = TabelaArqKeyPress
      OnSelectCell = TabelaArqSelectCell
      ColWidths = (
        34
        229
        44
        44
        229
        49
        54)
    end
    object StaticText1: TStaticText
      Left = 10
      Top = 35
      Width = 36
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Passo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Transparent = False
    end
    object StaticText2: TStaticText
      Left = 45
      Top = 35
      Width = 231
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Arquivo do Sinal de Controle (*.DRI)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object StaticText3: TStaticText
      Left = 365
      Top = 35
      Width = 231
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Nome do Arquivo Desejado (*.RSP)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Transparent = False
    end
    object StaticText4: TStaticText
      Left = 645
      Top = 35
      Width = 56
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'A'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Transparent = False
    end
    object StaticText5: TStaticText
      Left = 595
      Top = 35
      Width = 51
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Toler.(%)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Transparent = False
    end
    object StaticText6: TStaticText
      Left = 320
      Top = 35
      Width = 46
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Total'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Transparent = False
    end
    object StaticText7: TStaticText
      Left = 275
      Top = 35
      Width = 46
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Atual'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Transparent = False
    end
    object StaticText8: TStaticText
      Left = 275
      Top = 19
      Width = 91
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Repeti'#231#245'es'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Transparent = False
    end
    object StaticText9: TStaticText
      Left = 365
      Top = 19
      Width = 336
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = 'Parametros do Sinal de Refer'#234'ncia '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Transparent = False
    end
    object BtnLimpar: TBitBtn
      Left = 10
      Top = 255
      Width = 80
      Height = 25
      Caption = 'Limpar Lista'
      DoubleBuffered = True
      ParentDoubleBuffered = False
      TabOrder = 10
      OnClick = BtnLimparClick
    end
    object BtnRemover: TBitBtn
      Left = 170
      Top = 255
      Width = 91
      Height = 25
      Caption = 'Remover Linha'
      DoubleBuffered = True
      ParentDoubleBuffered = False
      TabOrder = 11
      OnClick = BtnRemoverClick
    end
    object BtnInserir: TBitBtn
      Left = 90
      Top = 255
      Width = 80
      Height = 25
      Caption = 'Inserir Linha'
      DoubleBuffered = True
      ParentDoubleBuffered = False
      TabOrder = 12
      OnClick = BtnInserirClick
    end
  end
  object BtnOk: TBitBtn
    Left = 658
    Top = 123
    Width = 86
    Height = 31
    Caption = '&OK'
    DoubleBuffered = True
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
    ParentDoubleBuffered = False
    TabOrder = 3
    OnClick = BtnOkClick
  end
  object BtnCancelar: TBitBtn
    Left = 658
    Top = 158
    Width = 86
    Height = 31
    Caption = '&Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 4
  end
  object BtnSalvarComo: TBitBtn
    Left = 659
    Top = 38
    Width = 86
    Height = 30
    Caption = 'Salvar Como'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 5
    OnClick = BtnSalvarComoClick
  end
  object BitBtn1: TBitBtn
    Left = 659
    Top = 68
    Width = 85
    Height = 31
    Hint = 'Inicializar arquivo de durabilidade'
    Caption = 'Inicializar'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
    OnClick = BitBtn1Click
  end
  object BtnSalvar: TBitBtn
    Tag = 2
    Left = 659
    Top = 8
    Width = 86
    Height = 30
    Caption = 'Salvar'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 7
    OnClick = BtnSalvarComoClick
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Arquivo de Durabilidade|*.DUR'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Title = 'Selecionar Arquivo de Durabilidade'
    Left = 280
    Top = 165
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Arquivo de Durabilidade|*.DUR'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofPathMustExist, ofEnableSizing]
    Title = 'Definir Nome do Arquivo de Durabilidade'
    Left = 315
    Top = 165
  end
end
