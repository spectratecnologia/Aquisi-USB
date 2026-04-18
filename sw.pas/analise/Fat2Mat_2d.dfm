object Fat2Mat2D: TFat2Mat2D
  Left = 149
  Top = 87
  Caption = 'Display bi-dimensional do Rainflow'
  ClientHeight = 412
  ClientWidth = 626
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnResize = FormResize
  DesignSize = (
    626
    412)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 15
    Width = 85
    Height = 13
    Caption = 'Nome do Arquivo:'
  end
  object Label2: TLabel
    Left = 20
    Top = 40
    Width = 89
    Height = 13
    Caption = 'Canal Selecionado'
  end
  object Tabela1: TStringGrid
    Left = 15
    Top = 165
    Width = 531
    Height = 237
    Anchors = [akLeft, akTop, akRight, akBottom]
    ColCount = 10
    DefaultColWidth = 50
    DefaultRowHeight = 15
    RowCount = 20
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial Narrow'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    ParentFont = False
    TabOrder = 0
    OnTopLeftChanged = Tabela1TopLeftChanged
  end
  object BitBtn1: TBitBtn
    Left = 540
    Top = 15
    Width = 76
    Height = 36
    Anchors = [akTop, akRight]
    Cancel = True
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 1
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
  object Panel1: TPanel
    Left = 555
    Top = 334
    Width = 66
    Height = 66
    Anchors = [akRight, akBottom]
    BevelOuter = bvLowered
    TabOrder = 2
    object quad: TStaticText
      Left = 0
      Top = 0
      Width = 21
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clAqua
      ParentColor = False
      TabOrder = 0
      Transparent = False
    end
  end
  object Sel_Arquivo: TEdit
    Left = 115
    Top = 10
    Width = 386
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    ReadOnly = True
    TabOrder = 3
    OnDblClick = Selecionar_Arquivo
  end
  object CanaisSelecionados: TComboBox
    Left = 115
    Top = 35
    Width = 411
    Height = 21
    Style = csDropDownList
    Anchors = [akLeft, akTop, akRight]
    ItemHeight = 13
    TabOrder = 4
    OnChange = CanaisSelecionadosChange
  end
  object BitBtn2: TBitBtn
    Left = 540
    Top = 75
    Width = 75
    Height = 31
    Anchors = [akTop, akRight]
    Caption = '&Imprimir'
    Enabled = False
    TabOrder = 5
  end
  object BitBtn3: TBitBtn
    Left = 540
    Top = 110
    Width = 75
    Height = 31
    Anchors = [akTop, akRight]
    Caption = '&Gerar ASCII'
    Enabled = False
    TabOrder = 6
    Visible = False
  end
  object SelArquivo: TBitBtn
    Left = 501
    Top = 10
    Width = 22
    Height = 21
    Hint = 'Abiri Arquivo de Rainflow'
    Anchors = [akTop, akRight]
    TabOrder = 7
    OnClick = Selecionar_Arquivo
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      04000000000080000000C40E0000C40E00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
      88888000000000008888800333333333088880B033333333308880FB03333333
      330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
      888880BFB0000000888888000888888880008888888888888800888888888088
      8080888888888800088888888888888888888888888888888888}
  end
  object StaticText2: TStaticText
    Left = 15
    Top = 150
    Width = 511
    Height = 17
    Alignment = taCenter
    Anchors = [akLeft, akTop, akRight]
    AutoSize = False
    BorderStyle = sbsSunken
    Caption = 'Picos '
    TabOrder = 8
    Transparent = False
  end
  object GroupBox1: TGroupBox
    Left = 10
    Top = 65
    Width = 516
    Height = 76
    TabOrder = 9
    object Label3: TLabel
      Left = 10
      Top = 10
      Width = 47
      Height = 13
      Caption = 'Dura'#231#227'o :'
    end
    object Label4: TLabel
      Left = 10
      Top = 25
      Width = 79
      Height = 13
      Caption = 'Num.de Bandas:'
    end
    object Label5: TLabel
      Left = 170
      Top = 10
      Width = 72
      Height = 13
      Caption = 'Limite Superior:'
    end
    object Label7: TLabel
      Left = 170
      Top = 25
      Width = 68
      Height = 13
      Caption = 'Limite Inferior :'
    end
    object Label8: TLabel
      Left = 170
      Top = 40
      Width = 67
      Height = 13
      Caption = 'Interv. Banda:'
    end
    object Duracao: TLabel
      Left = 65
      Top = 10
      Width = 41
      Height = 13
      Caption = 'Duracao'
    end
    object NBandas: TLabel
      Left = 95
      Top = 25
      Width = 44
      Height = 13
      Caption = 'NBandas'
    end
    object LSuperior: TLabel
      Left = 250
      Top = 10
      Width = 45
      Height = 13
      Caption = 'LSuperior'
    end
    object LInferior: TLabel
      Left = 250
      Top = 25
      Width = 38
      Height = 13
      Caption = 'LInferior'
    end
    object IntBanda: TLabel
      Left = 250
      Top = 40
      Width = 43
      Height = 13
      Caption = 'IntBanda'
    end
    object Label6: TLabel
      Left = 10
      Top = 40
      Width = 76
      Height = 13
      Caption = 'Total de Ciclos :'
    end
    object TotalCiclos: TLabel
      Left = 95
      Top = 40
      Width = 52
      Height = 13
      AutoSize = False
      Caption = 'TCiclos'
    end
    object LabelRepeticoes: TLabel
      Left = 10
      Top = 55
      Width = 79
      Height = 13
      Caption = 'Repet. Rainflow:'
    end
    object NRepete: TLabel
      Left = 95
      Top = 55
      Width = 41
      Height = 13
      AutoSize = False
      Caption = 'RRainf'
    end
    object LabelDano: TLabel
      Left = 170
      Top = 55
      Width = 59
      Height = 13
      Caption = 'Dano Total :'
      Visible = False
    end
    object DanoTotal: TLabel
      Left = 250
      Top = 55
      Width = 24
      Height = 13
      Caption = 'dano'
    end
    object LbKt: TLabel
      Left = 325
      Top = 10
      Width = 81
      Height = 13
      Caption = 'Fator Escala (Kt):'
    end
    object LbKf: TLabel
      Left = 325
      Top = 25
      Width = 76
      Height = 13
      Caption = 'Corr.Curv.Dano '
    end
    object LbKf2: TLabel
      Left = 405
      Top = 40
      Width = 25
      Height = 13
      Caption = '(Kf2):'
    end
    object LbKf1: TLabel
      Left = 405
      Top = 25
      Width = 25
      Height = 13
      Caption = '(Kf1):'
    end
    object Fator_Kt: TLabel
      Left = 420
      Top = 10
      Width = 40
      Height = 13
      Caption = 'Fator_Kt'
    end
    object Fator_Kf1: TLabel
      Left = 435
      Top = 25
      Width = 46
      Height = 13
      Caption = 'Fator_Kf1'
    end
    object Fator_Kf2: TLabel
      Left = 435
      Top = 40
      Width = 46
      Height = 13
      Caption = 'Fator_Kf2'
    end
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '*.RNF'
    FileName = '*.RNF'
    Filter = 'Arquivos deRainflow|*.RNF'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Title = 'Selecionar Arquivo de Rainflow'
    Left = 5
  end
end
