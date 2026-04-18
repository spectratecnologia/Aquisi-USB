object Fat2MatResumo: TFat2MatResumo
  Left = 407
  Top = 316
  Anchors = [akLeft, akBottom]
  Caption = 'Resumo do Dano Calculado dos Canais'
  ClientHeight = 307
  ClientWidth = 734
  Color = clBtnFace
  Constraints.MaxWidth = 750
  Constraints.MinHeight = 341
  Constraints.MinWidth = 750
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  DesignSize = (
    734
    307)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 30
    Top = 15
    Width = 39
    Height = 13
    Caption = 'Arquivo:'
  end
  object NArq: TLabel
    Left = 75
    Top = 15
    Width = 24
    Height = 13
    Caption = 'NArq'
  end
  object Label3: TLabel
    Left = 30
    Top = 40
    Width = 74
    Height = 13
    Caption = 'Total de Canais'
  end
  object ncan: TLabel
    Left = 115
    Top = 40
    Width = 24
    Height = 13
    Caption = 'ncan'
  end
  object LbKt: TLabel
    Left = 480
    Top = 259
    Width = 81
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Fator Escala (Kt):'
  end
  object LbKf: TLabel
    Left = 480
    Top = 274
    Width = 76
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Corr.Curv.Dano '
  end
  object Fator_Kt: TLabel
    Left = 575
    Top = 259
    Width = 40
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Fator_Kt'
  end
  object LbKf1: TLabel
    Left = 560
    Top = 274
    Width = 25
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = '(Kf1):'
  end
  object LbKf2: TLabel
    Left = 560
    Top = 289
    Width = 25
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = '(Kf2):'
  end
  object Fator_Kf2: TLabel
    Left = 590
    Top = 289
    Width = 46
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Fator_Kf2'
  end
  object Fator_Kf1: TLabel
    Left = 590
    Top = 274
    Width = 46
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'Fator_Kf1'
  end
  object Label2: TLabel
    Left = 280
    Top = 40
    Width = 110
    Height = 13
    Caption = 'Descri'#231#227'o Equivalente:'
  end
  object Label4: TLabel
    Left = 525
    Top = 40
    Width = 83
    Height = 13
    Caption = 'Fator Equivalente'
  end
  object Label5: TLabel
    Left = 360
    Top = 265
    Width = 89
    Height = 13
    Caption = 'M'#233'todo de C'#225'lculo'
  end
  object LbMetodo: TLabel
    Left = 360
    Top = 280
    Width = 86
    Height = 13
    Caption = 'Goodman Mod.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object BtnImprimir: TBitBtn
    Left = 100
    Top = 264
    Width = 76
    Height = 30
    Anchors = [akLeft, akBottom]
    Caption = '&Imprimir'
    DoubleBuffered = True
    Glyph.Data = {
      F6000000424DF600000000000000760000002800000010000000100000000100
      0400000000008000000000000000000000001000000000000000000000000000
      8000008000000080800080000000800080008080000080808000C0C0C0000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
      00030888888888888880088888888888888000000000000000000F8F8F8F8F8F
      8F8008F8F8F8F8F8F9F00F8F8F8F8F8F8F8000000000000000003330FFFFFFFF
      03333330F0000F0F03333330FFFFFFFF03333330F00F000003333330FFFF0FF0
      33333330F08F0F0333333330FFFF003333333330000003333333}
    ParentDoubleBuffered = False
    TabOrder = 4
    OnClick = BtnImprimirClick
  end
  object BtnASC: TBitBtn
    Left = 180
    Top = 264
    Width = 75
    Height = 30
    Anchors = [akLeft, akBottom]
    Caption = '&Gerar ASCII'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 5
    OnClick = BtnASCClick
  end
  object BtnFechar: TBitBtn
    Left = 20
    Top = 264
    Width = 75
    Height = 30
    Anchors = [akLeft, akBottom]
    Cancel = True
    Caption = 'Fechar'
    DoubleBuffered = True
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    ModalResult = 3
    NumGlyphs = 2
    ParentDoubleBuffered = False
    TabOrder = 3
  end
  object Tabela1: TStringGrid
    Left = 19
    Top = 60
    Width = 707
    Height = 194
    Anchors = [akLeft, akTop, akBottom]
    ColCount = 8
    DefaultColWidth = 78
    DefaultRowHeight = 16
    FixedCols = 7
    RowCount = 11
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected]
    ScrollBars = ssVertical
    TabOrder = 1
    OnDblClick = Alterar_elem
    ColWidths = (
      26
      215
      69
      62
      74
      71
      75
      86)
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
      16)
  end
  object Descri1: TEdit
    Left = 400
    Top = 35
    Width = 101
    Height = 21
    MaxLength = 13
    TabOrder = 0
    Text = 'Descri1'
    OnChange = Descri1Change
  end
  object BitBtn2: TBitBtn
    Left = 650
    Top = 260
    Width = 81
    Height = 31
    Hint = 'Selecionar o elemento da biblioteca para c'#225'culo do Dano'
    Anchors = [akLeft, akBottom]
    Caption = 'Param.Fadiga'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = Alterar_elem
  end
  object BtnRemover: TBitBtn
    Left = 260
    Top = 264
    Width = 91
    Height = 30
    Hint = 'Remover as frames que n'#227'o causam dano'
    Anchors = [akLeft, akBottom]
    Caption = 'Remover Frames'
    DoubleBuffered = True
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
    Visible = False
    OnClick = BtnRemoverClick
  end
  object Val_Equiv: TSEdit
    Left = 620
    Top = 35
    Width = 86
    Height = 18
    SAlignment = taRightJustify
    SDecimals = 3
    SSpacingRight = 2
    IncDecValue = 1.000000000000000000
    Maximum = 9999.000000000000000000
    SRangeChecking = True
    Value = 1.000000000000000000
    TabOrder = 7
    Text = '1,000  '
    OnValueChanged = Val_EquivValueChanged
    DesignSize = (
      86
      18)
  end
end
