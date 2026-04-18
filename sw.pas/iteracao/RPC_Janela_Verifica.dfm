object RPCJanelaVerifica: TRPCJanelaVerifica
  Left = 317
  Top = 148
  BorderStyle = bsDialog
  Caption = 'Verifica'#231#227'o Geral do Sistema'
  ClientHeight = 369
  ClientWidth = 795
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
  object BtnOk: TBitBtn
    Left = 15
    Top = 310
    Width = 75
    Height = 41
    Kind = bkOK
    TabOrder = 1
  end
  object GroupAD: TGroupBox
    Left = 405
    Top = 15
    Width = 376
    Height = 336
    Caption = ' Canais AD '
    TabOrder = 2
    object Panel19: TPanel
      Left = 240
      Top = 20
      Width = 124
      Height = 31
      TabOrder = 0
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
    object Panel10: TPanel
      Left = 30
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 1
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
      Left = 170
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 2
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
    object TabelaAD: TStringGrid
      Left = 10
      Top = 50
      Width = 356
      Height = 276
      TabStop = False
      ColCount = 6
      DefaultRowHeight = 16
      Enabled = False
      FixedCols = 4
      RowCount = 16
      FixedRows = 0
      ScrollBars = ssNone
      TabOrder = 3
      ColWidths = (
        19
        67
        69
        69
        56
        66)
    end
    object Panel5: TPanel
      Left = 100
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 4
      DesignSize = (
        70
        31)
      object Label10: TLabel
        Left = 1
        Top = 1
        Width = 68
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'F.Escala'
      end
      object Label11: TLabel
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
  end
  object GroupDA: TGroupBox
    Left = 15
    Top = 15
    Width = 376
    Height = 281
    Caption = ' Canais DA (Controle) '
    TabOrder = 0
    object BtnGlobal: TSpeedButton
      Left = 10
      Top = 235
      Width = 96
      Height = 31
      AllowAllUp = True
      GroupIndex = 1
      Caption = ' Global'
    end
    object Panel1: TPanel
      Left = 240
      Top = 20
      Width = 124
      Height = 31
      TabOrder = 4
      DesignSize = (
        124
        31)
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
      TabOrder = 5
      DesignSize = (
        70
        31)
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
      Left = 170
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 6
      DesignSize = (
        70
        31)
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
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BtnIncClick
    end
    object BtnDec: TBitBtn
      Tag = 1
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
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BtnIncClick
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
      TabOrder = 3
    end
    object TabelaDA: TStringGrid
      Left = 10
      Top = 50
      Width = 356
      Height = 141
      ColCount = 6
      DefaultRowHeight = 16
      FixedCols = 4
      RowCount = 8
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
      ScrollBars = ssNone
      TabOrder = 0
      ColWidths = (
        18
        68
        68
        70
        55
        67)
    end
    object Panel4: TPanel
      Left = 100
      Top = 20
      Width = 70
      Height = 31
      TabOrder = 7
      DesignSize = (
        70
        31)
      object Label8: TLabel
        Left = 1
        Top = 1
        Width = 68
        Height = 13
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'F.Escala'
      end
      object Label9: TLabel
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
  end
  object Panel6: TPanel
    Left = 105
    Top = 300
    Width = 281
    Height = 61
    BevelInner = bvLowered
    Color = clRed
    ParentBackground = False
    TabOrder = 3
    object Label12: TLabel
      Left = 10
      Top = 10
      Width = 123
      Height = 13
      Caption = 'Por Favor, Aguarde !!'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 10
      Top = 30
      Width = 161
      Height = 13
      Caption = 'Rampeando DA'#39's para Zero.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindow
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 300
    OnTimer = Timer1Timer
    Left = 5
    Top = 300
  end
end
