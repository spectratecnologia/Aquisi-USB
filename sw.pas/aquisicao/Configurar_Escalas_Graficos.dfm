object ConfigurarEscalasGraficos: TConfigurarEscalasGraficos
  Left = 288
  Top = 167
  Width = 700
  Height = 332
  Caption = 'Configurar Escalas dos Graficos de Aquisi'#231#227'o'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCanResize = FormCanResize
  OnCreate = FormCreate
  OnResize = FormResize
  DesignSize = (
    692
    298)
  PixelsPerInch = 96
  TextHeight = 13
  object Tabela1: TStringGrid
    Left = 10
    Top = 45
    Width = 586
    Height = 244
    Anchors = [akLeft, akTop, akBottom]
    ColCount = 7
    DefaultColWidth = 30
    DefaultRowHeight = 16
    FixedCols = 5
    RowCount = 128
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goEditing]
    TabOrder = 0
    OnColumnMoved = Tabela1ColumnMoved
    OnKeyPress = Tabela1KeyPress
    OnRowMoved = Tabela1RowMoved
    OnSelectCell = Tabela1SelectCell
    ColWidths = (
      30
      52
      30
      30
      30
      95
      70)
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
  object Panel10: TPanel
    Left = 40
    Top = 15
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
    Left = 285
    Top = 15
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
  object Panel13: TPanel
    Left = 355
    Top = 15
    Width = 70
    Height = 31
    TabOrder = 3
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
  object Panel1: TPanel
    Left = 110
    Top = 15
    Width = 176
    Height = 31
    TabOrder = 4
    DesignSize = (
      176
      31)
    object Label1: TLabel
      Left = 1
      Top = 16
      Width = 174
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Descri'#231#227'o do Canal'
    end
  end
  object Panel2: TPanel
    Left = 425
    Top = 15
    Width = 75
    Height = 31
    TabOrder = 5
    DesignSize = (
      75
      31)
    object Label2: TLabel
      Left = 1
      Top = 1
      Width = 73
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'M'#225'ximo'
    end
    object Label3: TLabel
      Left = 1
      Top = 15
      Width = 73
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'do Display'
    end
  end
  object Panel3: TPanel
    Left = 500
    Top = 15
    Width = 75
    Height = 31
    TabOrder = 6
    DesignSize = (
      75
      31)
    object Label4: TLabel
      Left = 1
      Top = 1
      Width = 73
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'M'#237'nimo'
    end
    object Label5: TLabel
      Left = 1
      Top = 15
      Width = 73
      Height = 13
      Alignment = taCenter
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'do Display'
    end
  end
  object BitBtn8: TBitBtn
    Left = 607
    Top = 15
    Width = 76
    Height = 30
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 7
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
  object BitBtn9: TBitBtn
    Left = 607
    Top = 50
    Width = 76
    Height = 30
    Caption = 'Cancelar'
    TabOrder = 8
    Kind = bkCancel
  end
end
