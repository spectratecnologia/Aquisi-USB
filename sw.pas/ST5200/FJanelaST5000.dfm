object JanelaST5000: TJanelaST5000
  Left = 10
  Top = 10
  Caption = 'ST5000 - V0.01'
  ClientHeight = 794
  ClientWidth = 1121
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnActivate = FormActivate
  OnCreate = FormCreate
  DesignSize = (
    1121
    794)
  PixelsPerInch = 96
  TextHeight = 13
  object GridPanel4: TGridPanel
    Left = 684
    Top = 8
    Width = 266
    Height = 778
    Anchors = [akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvNone
    ColumnCollection = <
      item
        Value = 100.000000000000000000
      end>
    ControlCollection = <>
    RowCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    TabOrder = 9
    OnResize = GridPanelResize
  end
  object GridPanel3: TGridPanel
    Left = 8
    Top = 8
    Width = 670
    Height = 778
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvNone
    ColumnCollection = <
      item
        Value = 100.000000000000000000
      end>
    ControlCollection = <>
    RowCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    TabOrder = 8
    OnResize = GridPanelResize
  end
  object GroupBox1: TGroupBox
    Left = 953
    Top = 8
    Width = 166
    Height = 97
    Anchors = [akTop, akRight]
    Caption = 'Escala vertical'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 18
      Width = 98
      Height = 19
      Caption = 'Canal ativo:'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clLime
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label2: TLabel
      Left = 120
      Top = 18
      Width = 11
      Height = 19
      Caption = 'X'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clLime
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Panel1: TPanel
      Left = 17
      Top = 43
      Width = 120
      Height = 51
      BevelOuter = bvNone
      TabOrder = 0
      object BtnEscalaAuto: TRadioButton
        Tag = 1
        Left = 0
        Top = 0
        Width = 113
        Height = 17
        Caption = 'Autom'#225'tica'
        TabOrder = 0
        OnClick = BtnEscalaClick
      end
      object BtnFEscala: TRadioButton
        Tag = 2
        Left = 0
        Top = 23
        Width = 113
        Height = 17
        Caption = 'Fundo de escala'
        Checked = True
        TabOrder = 1
        TabStop = True
        OnClick = BtnEscalaClick
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 953
    Top = 111
    Width = 165
    Height = 58
    Anchors = [akTop, akRight]
    Caption = 'Escala de tempo'
    TabOrder = 1
    object BtndtMaior: TSpeedButton
      Tag = 1
      Left = 87
      Top = 23
      Width = 66
      Height = 25
      Hint = 'Aumentar a janela de Tempo'
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333003300333333333333333333333333300033000
        3333333333333333333333300033330003333333333333333333330003333330
        0033333333333333333330003333333300033333333333333333000333333333
        3000333333333333333330003333333300033333333333333333330003333330
        0033333333333333333333300033330003333333333333333333333300033000
        3333333333333333333333333003300333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      Layout = blGlyphRight
      NumGlyphs = 2
      OnClick = BtndtMaiorClick
    end
    object BtndtMenor: TSpeedButton
      Left = 14
      Top = 23
      Width = 67
      Height = 25
      Hint = 'Diminuir a janela de Tempo'
      AllowAllUp = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333300333333333333003333333333333333000333333333
        3000333333333333333330003333333300033333333333333333330003333330
        0033333333333333333333300033330003333333333333333333333300033000
        3333333333333333333333300033330003333333333333333333330003333330
        0033333333333333333330003333333300033333333333333333000333333333
        3000333333333333333300333333333333003333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      Layout = blGlyphRight
      NumGlyphs = 2
      OnClick = BtndtMenorClick
    end
  end
  object GroupTeste: TGroupBox
    Left = 953
    Top = 518
    Width = 160
    Height = 207
    Anchors = [akTop, akRight]
    Caption = 'Informa'#231#245'es do Teste'
    Color = clLime
    ParentBackground = False
    ParentColor = False
    TabOrder = 2
    Visible = False
    object Label3: TLabel
      Left = 7
      Top = 22
      Width = 71
      Height = 13
      Caption = 'Canais ativos: '
    end
    object Label4: TLabel
      Left = 7
      Top = 41
      Width = 76
      Height = 13
      Caption = 'Total de canais:'
    end
    object Label5: TLabel
      Left = 7
      Top = 135
      Width = 120
      Height = 13
      Caption = 'Dura'#231#227'o do teste (segs):'
    end
    object Label8: TLabel
      Left = 7
      Top = 60
      Width = 84
      Height = 13
      Caption = 'Arquivo de teste:'
    end
    object Label9: TLabel
      Left = 7
      Top = 98
      Width = 72
      Height = 13
      Caption = 'In'#237'cio do teste:'
    end
    object Label12: TLabel
      Left = 7
      Top = 170
      Width = 94
      Height = 13
      Caption = 'Pontos aquisitados:'
    end
    object CanaisAtivosLabel: TLabel
      Left = 85
      Top = 19
      Width = 72
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'N'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMenuText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TotalCanaisLabel: TLabel
      Left = 96
      Top = 38
      Width = 61
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'N'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object NomeArquivoLabel: TLabel
      Left = 3
      Top = 76
      Width = 154
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'NOME_ARQUIVO.RSP'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DataHoraLabel: TLabel
      Left = 3
      Top = 113
      Width = 154
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'DATA E HORA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DuracaoTesteLabel: TLabel
      Left = 3
      Top = 148
      Width = 154
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PontosAquisitadosLabel: TLabel
      Left = 3
      Top = 181
      Width = 154
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object GroupBox4: TGroupBox
    Left = 953
    Top = 175
    Width = 166
    Height = 337
    Anchors = [akTop, akRight]
    Caption = 'Aquisi'#231#227'o'
    TabOrder = 3
    object DescongelarGraficoBitBtn: TBitBtn
      Left = 10
      Top = 286
      Width = 142
      Height = 25
      Caption = 'Descongelar gr'#225'fico'
      TabOrder = 9
      OnClick = DescongelarGraficoBitBtnClick
    end
    object CongelarGraficoBitBtn: TBitBtn
      Left = 11
      Top = 286
      Width = 142
      Height = 25
      Caption = 'Congelar gr'#225'fico'
      TabOrder = 8
      OnClick = CongelarGraficoBitBtnClick
    end
    object PararTesteBitBtn: TBitBtn
      Left = 11
      Top = 47
      Width = 142
      Height = 25
      Caption = 'Parar teste'
      TabOrder = 0
      OnClick = PararTesteBitBtnClick
    end
    object IniciarTesteBitBtn: TBitBtn
      Left = 16
      Top = 54
      Width = 142
      Height = 25
      Caption = 'Iniciar teste'
      TabOrder = 1
      OnClick = IniciarTesteBitBtnClick
    end
    object ConfigurarCanaisBitBtn: TBitBtn
      Left = 11
      Top = 16
      Width = 142
      Height = 25
      Caption = 'Configurar canais'
      TabOrder = 2
      OnClick = ConfigurarCanaisBitBtnClick
    end
    object PrepararTesteBitBtn: TBitBtn
      Left = 23
      Top = 54
      Width = 142
      Height = 25
      Caption = 'Preparar teste'
      TabOrder = 3
      OnClick = PrepararTesteBitBtnClick
    end
    object LimparDigitaisButton: TButton
      Left = 11
      Top = 255
      Width = 142
      Height = 25
      Caption = 'Limpar digitais'
      TabOrder = 4
      OnClick = LimparDigitaisButtonClick
    end
    object GroupRainflow: TGroupBox
      Left = 10
      Top = 110
      Width = 146
      Height = 139
      Caption = ' Rainflow '
      TabOrder = 5
      object TerminarRainflowButton: TButton
        Left = 10
        Top = 14
        Width = 125
        Height = 25
        Caption = 'Terminar'
        TabOrder = 4
        OnClick = TerminarRainflowButtonClick
      end
      object ZerarRainflowBitBtn: TBitBtn
        Left = 13
        Top = 80
        Width = 123
        Height = 25
        Caption = 'Zerar Matrizes'
        TabOrder = 0
        OnClick = ZerarRainflowBitBtnClick
      end
      object IniciarRainflowButton: TButton
        Left = 10
        Top = 14
        Width = 125
        Height = 25
        Caption = 'Iniciar'
        TabOrder = 1
        OnClick = IniciarRainflowButtonClick
      end
      object BaixaRainflowBitbtn: TBitBtn
        Left = 75
        Top = 45
        Width = 60
        Height = 25
        Caption = 'Ler Matriz'
        TabOrder = 2
        OnClick = BaixaRainflowBitbtnClick
      end
      object FechaRainflowBitbtn: TBitBtn
        Left = 10
        Top = 45
        Width = 60
        Height = 25
        Caption = 'Fechar '
        TabOrder = 3
        OnClick = FechaRainflowBitbtnClick
      end
      object IniciaRainflowCheckbox: TCheckBox
        Left = 11
        Top = 111
        Width = 132
        Height = 17
        Caption = 'Inicia rainflow na aquis.'
        TabOrder = 5
      end
    end
    object BtnCancelar: TBitBtn
      Left = 10
      Top = 80
      Width = 141
      Height = 25
      Caption = 'Cancelar Teste'
      TabOrder = 6
      Kind = bkCancel
    end
    object BtnSair: TBitBtn
      Left = 15
      Top = 85
      Width = 141
      Height = 25
      Caption = 'Sair da Aquisi'#231#227'o'
      TabOrder = 7
      Kind = bkCancel
    end
  end
  object ProximaPaginaBitBtn: TBitBtn
    Left = 953
    Top = 731
    Width = 160
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Pr'#243'xima p'#225'gina de gr'#225'ficos'
    TabOrder = 4
    OnClick = ProximaPaginaBitBtnClick
    NumGlyphs = 2
  end
  object BtnPattern: TBitBtn
    Left = 953
    Top = 762
    Width = 78
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'RNF Pattern'
    TabOrder = 5
    OnClick = BtnPatternClick
  end
  object GridPanel1: TGridPanel
    Left = 8
    Top = 8
    Width = 670
    Height = 778
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvNone
    ColumnCollection = <
      item
        Value = 100.000000000000000000
      end>
    ControlCollection = <>
    RowCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    TabOrder = 6
    OnResize = GridPanelResize
  end
  object GridPanel2: TGridPanel
    Left = 684
    Top = 8
    Width = 266
    Height = 778
    Anchors = [akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvNone
    ColumnCollection = <
      item
        Value = 100.000000000000000000
      end>
    ControlCollection = <>
    RowCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    TabOrder = 7
    OnResize = GridPanelResize
  end
  object BtnRNFStatus: TBitBtn
    Left = 1033
    Top = 762
    Width = 78
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'RNF Status'
    TabOrder = 10
    OnClick = BtnRNFStatusClick
  end
  object XPManifest1: TXPManifest
    Left = 1056
    Top = 8
  end
  object TimerAtualizacaoDeInformacoesDaAquisicao: TTimer
    Enabled = False
    Interval = 500
    OnTimer = TimerAtualizacaoDeInformacoesDaAquisicaoTimer
    Left = 999
    Top = 681
  end
  object MostradoresTimer: TTimer
    Enabled = False
    Interval = 250
    OnTimer = MostradoresTimerTimer
    Left = 928
    Top = 8
  end
  object RainflowSaveDialog: TSaveDialog
    DefaultExt = 'RNF'
    Filter = 'Arquivos de rainflow (*.RNF)|*.RNF'
    Left = 966
    Top = 682
  end
end
