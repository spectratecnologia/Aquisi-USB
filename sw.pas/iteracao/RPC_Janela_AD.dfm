object Form1: TForm1
  Left = 247
  Top = 177
  BorderStyle = bsDialog
  Caption = 'Display Digital dos Canais de Entrada'
  ClientHeight = 369
  ClientWidth = 653
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object BtnOk: TBitBtn
    Left = 15
    Top = 310
    Width = 75
    Height = 41
    TabOrder = 0
    Kind = bkOK
  end
  object GroupAD: TGroupBox
    Left = 330
    Top = 15
    Width = 306
    Height = 336
    Caption = ' Canais AD '
    TabOrder = 1
    object TabelaAD1: TStringGrid
      Left = 10
      Top = 50
      Width = 286
      Height = 276
      DefaultColWidth = 30
      DefaultRowHeight = 16
      Enabled = False
      FixedCols = 3
      RowCount = 16
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
      ScrollBars = ssNone
      TabOrder = 0
      ColWidths = (
        18
        67
        70
        56
        66)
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
        16)
    end
    object Panel19: TPanel
      Left = 170
      Top = 20
      Width = 124
      Height = 31
      TabOrder = 1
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
    object Panel10: TPanel
      Left = 30
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 2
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
      Left = 100
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 3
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
  end
  object GroupDA: TGroupBox
    Left = 15
    Top = 15
    Width = 306
    Height = 281
    Caption = ' Canais DA (Controle) '
    TabOrder = 2
    object StringGrid1: TStringGrid
      Left = 10
      Top = 50
      Width = 286
      Height = 141
      DefaultColWidth = 30
      DefaultRowHeight = 16
      FixedCols = 3
      RowCount = 8
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goRowSelect]
      ScrollBars = ssNone
      TabOrder = 0
      ColWidths = (
        18
        67
        70
        55
        67)
      RowHeights = (
        16
        16
        16
        16
        16
        16
        16
        16)
    end
    object Panel1: TPanel
      Left = 170
      Top = 20
      Width = 124
      Height = 31
      TabOrder = 1
      object Label1: TLabel
        Left = 1
        Top = 1
        Width = 122
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Valor Colocado '
      end
      object Label2: TLabel
        Left = 1
        Top = 15
        Width = 58
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Volts'
      end
      object Label3: TLabel
        Left = 55
        Top = 15
        Width = 67
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Unid.Eng.'
      end
      object Bevel1: TBevel
        Left = 55
        Top = 15
        Width = 10
        Height = 20
        Shape = bsLeftLine
      end
    end
    object Panel2: TPanel
      Left = 30
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 2
      object Label4: TLabel
        Left = 1
        Top = 1
        Width = 68
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Mnemonico'
      end
      object Label5: TLabel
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
    object Panel3: TPanel
      Left = 100
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 3
      object Label6: TLabel
        Left = 1
        Top = 1
        Width = 68
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'Unidade de'
      end
      object Label7: TLabel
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
    object BtnInc: TBitBtn
      Left = 10
      Top = 205
      Width = 46
      Height = 25
      Hint = 'Incrementar o Valor do Da do Canal selecionado'
      Caption = ' + '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333300003333333333337777333333333333000033
        3333333333777733333333333300003333333333337777333333333333000033
        3333333333777733333333333300003333333333337777333333330000000000
        0033337777777777773333300000000003333337777777777333333300000000
        3333333377777777333333333000000333333333377777733333333333000033
        3333333333777733333333333330033333333333333773333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BtnDec: TBitBtn
      Left = 60
      Top = 205
      Width = 46
      Height = 25
      Hint = 'Decrementar o Valor do Da do Canal selecionado'
      Caption = ' - '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333330033333333333333773333333333333000033
        3333333333777733333333333000000333333333377777733333333300000000
        3333333377777777333333300000000003333337777777777333330000000000
        0033337777777777773333333300003333333333337777333333333333000033
        3333333333777733333333333300003333333333337777333333333333000033
        3333333333777733333333333300003333333333337777333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BtnGlobal: TBitBtn
      Left = 10
      Top = 235
      Width = 96
      Height = 31
      Caption = 'Global'
      TabOrder = 6
    end
    object DaStep: TRadioGroup
      Left = 125
      Top = 200
      Width = 170
      Height = 66
      Caption = ' Passo do DA '
      Items.Strings = (
        '0.1 % do fundo de Escala'
        '1.0 % do fundo de Escala'
        '10. % do fundo de Escala')
      TabOrder = 7
    end
  end
end
