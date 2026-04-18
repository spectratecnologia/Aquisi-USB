object RPCPrepararSistema: TRPCPrepararSistema
  Left = 0
  Top = 0
  Caption = 'Prepara'#231#227'o/Configura'#231#227'o do Sistema '
  ClientHeight = 451
  ClientWidth = 765
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object TabPreparar: TPageControl
    Left = 15
    Top = 15
    Width = 736
    Height = 371
    ActivePage = Tab3
    TabOrder = 0
    object Tab1: TTabSheet
      Caption = '    Configura'#231#227'o dos Canais de Controle (D/A)    '
      object PanelDA: TPanel
        Left = 0
        Top = 0
        Width = 728
        Height = 343
        Align = alClient
        Color = clGradientInactiveCaption
        ParentBackground = False
        TabOrder = 0
        object Panel1: TPanel
          Left = 375
          Top = 195
          Width = 321
          Height = 31
          BevelInner = bvLowered
          Caption = 'Panel1'
          TabOrder = 0
          object ListBox1: TListBox
            Left = 2
            Top = 2
            Width = 317
            Height = 27
            Align = alClient
            ItemHeight = 13
            TabOrder = 0
            Visible = False
            OnDblClick = ListBox1DblClick
            OnExit = ListBox1Exit
          end
        end
        object TabelaDA: TStringGrid
          Left = 15
          Top = 15
          Width = 684
          Height = 173
          ColCount = 8
          Ctl3D = False
          DefaultColWidth = 30
          DefaultRowHeight = 18
          RowCount = 17
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Pitch = fpFixed
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goAlwaysShowEditor]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssNone
          TabOrder = 1
          OnDblClick = TabelaDADblClick
          OnKeyPress = TabelaDAKeyPress
          OnSelectCell = TabelaDASelectCell
          ColWidths = (
            30
            38
            75
            215
            81
            84
            68
            83)
        end
      end
    end
    object Tab2: TTabSheet
      Caption = '    Configura'#231#227'o dos Canais de Aquisi'#231#227'o (A/D)    '
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object PanelAD: TPanel
        Left = 0
        Top = 0
        Width = 728
        Height = 343
        Align = alClient
        Color = clMoneyGreen
        ParentBackground = False
        TabOrder = 0
        object TabelaAD: TStringGrid
          Left = 10
          Top = 10
          Width = 601
          Height = 325
          ColCount = 7
          Ctl3D = False
          DefaultColWidth = 30
          DefaultRowHeight = 18
          RowCount = 33
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Pitch = fpFixed
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goEditing, goAlwaysShowEditor]
          ParentCtl3D = False
          ParentFont = False
          ScrollBars = ssNone
          TabOrder = 0
          OnDblClick = TabelaADDblClick
          OnKeyPress = TabelaADKeyPress
          OnSelectCell = TabelaADSelectCell
          ColWidths = (
            30
            40
            75
            207
            81
            84
            52)
        end
      end
    end
    object Tab3: TTabSheet
      Caption = '    Configura'#231#227'o dos Parametros do Teste    '
      ImageIndex = 2
      object PanelFreq: TPanel
        Left = 0
        Top = 0
        Width = 728
        Height = 343
        Align = alClient
        Color = clGradientActiveCaption
        ParentBackground = False
        TabOrder = 0
        object Label1: TLabel
          Left = 15
          Top = 20
          Width = 158
          Height = 13
          Caption = 'Freq'#252#234'ncia de Amostragem (Hz):'
        end
        object Label2: TLabel
          Left = 15
          Top = 50
          Width = 164
          Height = 13
          Caption = 'Pontos por Frame para Simula'#231#227'o:'
        end
        object FAmost: TSEdit
          Left = 185
          Top = 16
          Width = 86
          Height = 23
          SAlignment = taRightJustify
          SDecimals = 2
          SSpacingRight = 2
          IncDecValue = 1.000000000000000000
          Maximum = 5000.000000000000000000
          Minimum = 100.000000000000000000
          Value = 0.000000000000000000
          TabOrder = 0
          TabStop = False
          Text = '0,00  '
          OnValueChanged = FAmostValueChanged
          DesignSize = (
            86
            23)
        end
        object ComboBox1: TComboBox
          Left = 185
          Top = 45
          Width = 86
          Height = 21
          Style = csDropDownList
          TabOrder = 1
          OnChange = ComboBox1Change
          Items.Strings = (
            '< 1024 >'
            '< 2048 >'
            '< 4096 >')
        end
        object Panel2: TPanel
          Left = 15
          Top = 75
          Width = 261
          Height = 86
          BevelOuter = bvLowered
          TabOrder = 2
          object Label3: TLabel
            Left = 10
            Top = 5
            Width = 124
            Height = 13
            Caption = 'Tamanho da Frame (seg):'
          end
          object Label4: TLabel
            Left = 10
            Top = 20
            Width = 137
            Height = 13
            Caption = 'Incremento no Tempo (seg):'
          end
          object Label5: TLabel
            Left = 10
            Top = 35
            Width = 89
            Height = 13
            Caption = 'Numero de Linhas:'
          end
          object Label6: TLabel
            Left = 10
            Top = 50
            Width = 134
            Height = 13
            Caption = 'Freq'#252#234'ncia de Nyquist (Hz):'
          end
          object Label7: TLabel
            Left = 10
            Top = 65
            Width = 155
            Height = 13
            Caption = 'Incremento em Freq'#252#234'ncia (Hz):'
          end
          object frame_size: TLabel
            Left = 180
            Top = 5
            Width = 52
            Height = 13
            Caption = 'FrameSize '
          end
          object time_inc: TLabel
            Left = 180
            Top = 20
            Width = 39
            Height = 13
            Caption = 'time_inc'
          end
          object nLinhas: TLabel
            Left = 180
            Top = 35
            Width = 36
            Height = 13
            Caption = 'nLinhas'
          end
          object Freq_Nyq: TLabel
            Left = 180
            Top = 50
            Width = 47
            Height = 13
            Caption = 'Freq_Nyq'
          end
          object freq_inc: TLabel
            Left = 180
            Top = 65
            Width = 39
            Height = 13
            Caption = 'freq_inc'
          end
        end
      end
    end
  end
  object BtnOK: TBitBtn
    Left = 15
    Top = 400
    Width = 110
    Height = 36
    Caption = '&OK'
    DoubleBuffered = True
    Kind = bkOK
    ParentDoubleBuffered = False
    TabOrder = 1
    OnClick = BtnOKClick
  end
  object BtnCancelar: TBitBtn
    Left = 135
    Top = 400
    Width = 110
    Height = 36
    Caption = 'Cancelar'
    DoubleBuffered = True
    Kind = bkCancel
    ParentDoubleBuffered = False
    TabOrder = 2
  end
end
