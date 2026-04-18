object CombinarCanais: TCombinarCanais
  Left = 249
  Top = 116
  Width = 594
  Height = 575
  Caption = 'CombinarCanais'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 10
    Top = 15
    Width = 431
    Height = 81
    Caption = 'Arquivo de Origem  '
    TabOrder = 0
    object BtnAbrir: TSpeedButton
      Left = 393
      Top = 20
      Width = 23
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000C40E0000C40E00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        88888000000000008888800333333333088880B033333333308880FB03333333
        330880BFB0333333333080FBFB000000000080BFBFBFBFB0888880FBFBFBFBF0
        888880BFB0000000888888000888888880008888888888888800888888888088
        8080888888888800088888888888888888888888888888888888}
      Margin = 1
      ParentFont = False
    end
    object Label1: TLabel
      Left = 15
      Top = 45
      Width = 101
      Height = 13
      Caption = 'Duração do Arquivo :'
    end
    object Label3: TLabel
      Left = 15
      Top = 60
      Width = 94
      Height = 13
      Caption = 'Numero de  Pontos:'
    end
    object NumeroPontos: TLabel
      Left = 120
      Top = 60
      Width = 66
      Height = 13
      AutoSize = False
      Caption = '1'
    end
    object DuracaoArquivo: TLabel
      Left = 120
      Top = 45
      Width = 66
      Height = 13
      AutoSize = False
      Caption = '1'
    end
    object Label2: TLabel
      Left = 210
      Top = 45
      Width = 93
      Height = 13
      Caption = 'Numero  de Canais:'
    end
    object Label4: TLabel
      Left = 210
      Top = 60
      Width = 103
      Height = 13
      Caption = 'Taxa de Amostragem:'
    end
    object TaxaAmostragem: TLabel
      Left = 315
      Top = 60
      Width = 61
      Height = 13
      AutoSize = False
      Caption = '1'
    end
    object NumeroCanais: TLabel
      Left = 315
      Top = 45
      Width = 61
      Height = 13
      AutoSize = False
      Caption = '1'
    end
    object NomeArquivo: TEdit
      Left = 15
      Top = 20
      Width = 376
      Height = 21
      ReadOnly = True
      TabOrder = 0
      Text = '3434'
    end
  end
  object GroupBox2: TGroupBox
    Left = 10
    Top = 105
    Width = 561
    Height = 426
    Caption = ' Arquivo a Gerar '
    TabOrder = 1
    object Label5: TLabel
      Left = 10
      Top = 43
      Width = 48
      Height = 13
      Caption = 'Descrição'
    end
    object Memo1: TMemo
      Left = 75
      Top = 40
      Width = 291
      Height = 46
      Lines.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      MaxLength = 250
      TabOrder = 0
    end
    object Edit1: TEdit
      Left = 10
      Top = 15
      Width = 356
      Height = 21
      ReadOnly = True
      TabOrder = 1
      Text = '3434'
    end
    object Tabela1: TStringGrid
      Left = 15
      Top = 102
      Width = 441
      Height = 84
      DefaultColWidth = 30
      DefaultRowHeight = 15
      RowCount = 9
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goEditing, goAlwaysShowEditor]
      ScrollBars = ssVertical
      TabOrder = 2
    end
    object GroupBox3: TGroupBox
      Left = 15
      Top = 195
      Width = 531
      Height = 211
      Caption = ' Formula para cálculo do Canal '
      TabOrder = 3
      object Label6: TLabel
        Left = 10
        Top = 20
        Width = 215
        Height = 13
        Caption = 'Total de Canais a serem utilizados no calculo:'
      end
      object Label7: TLabel
        Left = 113
        Top = 42
        Width = 13
        Height = 37
        Caption = '{'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -32
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 235
        Top = 45
        Width = 7
        Height = 29
        Caption = '/'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 149
        Top = 42
        Width = 7
        Height = 29
        Caption = '['
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 319
        Top = 42
        Width = 7
        Height = 29
        Caption = ']'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 330
        Top = 50
        Width = 7
        Height = 20
        Caption = 'x'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 435
        Top = 50
        Width = 7
        Height = 20
        Caption = 'x'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 149
        Top = 77
        Width = 7
        Height = 29
        Caption = '['
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 235
        Top = 80
        Width = 7
        Height = 29
        Caption = '/'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 319
        Top = 77
        Width = 7
        Height = 29
        Caption = ']'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 330
        Top = 85
        Width = 7
        Height = 20
        Caption = 'x'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 435
        Top = 85
        Width = 7
        Height = 20
        Caption = 'x'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Edit2: TEdit
        Left = 230
        Top = 15
        Width = 121
        Height = 21
        TabOrder = 0
        Text = 'Edit2'
      end
      object ComboBox1: TComboBox
        Left = 10
        Top = 50
        Width = 101
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        Items.Strings = (
          '1/'
          'Raiz Quadrada'
          'Raiz Cúbica'
          'Quadrado'
          'Elevado ao Cubo'
          'Seno'
          'Cosseno'
          'Tangente'
          'ArcSeno'
          'ArcCosseno'
          'ArcTangente'
          'Log10'
          '10^'
          'Ln'
          'e^'
          'Abs'
          'Potência'
          'Derivada'
          'Integral'
          '')
      end
      object Edit3: TEdit
        Left = 160
        Top = 50
        Width = 71
        Height = 21
        TabOrder = 2
        Text = '8888888888'
      end
      object Edit8: TEdit
        Left = 245
        Top = 50
        Width = 71
        Height = 21
        TabOrder = 3
        Text = '888888888'
      end
      object ComboBox11: TComboBox
        Left = 445
        Top = 50
        Width = 76
        Height = 21
        ItemHeight = 13
        TabOrder = 4
        Text = 'ComboBox1'
      end
      object ComboBox2: TComboBox
        Left = 340
        Top = 50
        Width = 91
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 5
        Items.Strings = (
          '1/'
          'Raiz Quadrada'
          'Raiz Cúbica'
          'Quadrado'
          'Elevado ao Cubo'
          'Seno'
          'Cosseno'
          'Tangente'
          'ArcSeno'
          'ArcCosseno'
          'ArcTangente'
          'Log10'
          '10^'
          'Ln'
          'e^'
          'Abs'
          'Potência'
          'Derivada'
          'Integral'
          '')
      end
      object ComboBox3: TComboBox
        Left = 100
        Top = 85
        Width = 46
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 6
        Items.Strings = (
          '+'
          '-'
          'x'
          '/')
      end
      object Edit4: TEdit
        Left = 160
        Top = 85
        Width = 71
        Height = 21
        TabOrder = 7
        Text = '8888888888'
      end
      object Edit5: TEdit
        Left = 245
        Top = 85
        Width = 71
        Height = 21
        TabOrder = 8
        Text = '888888888'
      end
      object ComboBox4: TComboBox
        Left = 340
        Top = 85
        Width = 91
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 9
        Items.Strings = (
          '1/'
          'Raiz Quadrada'
          'Raiz Cúbica'
          'Quadrado'
          'Elevado ao Cubo'
          'Seno'
          'Cosseno'
          'Tangente'
          'ArcSeno'
          'ArcCosseno'
          'ArcTangente'
          'Log10'
          '10^'
          'Ln'
          'e^'
          'Abs'
          'Potência'
          'Derivada'
          'Integral'
          '')
      end
      object ComboBox5: TComboBox
        Left = 445
        Top = 85
        Width = 76
        Height = 21
        ItemHeight = 13
        TabOrder = 10
        Text = 'ComboBox1'
      end
    end
  end
  object BitBtn1: TBitBtn
    Left = 450
    Top = 20
    Width = 81
    Height = 31
    Cancel = True
    Caption = '&OK'
    ModalResult = 1
    TabOrder = 2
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
  object BitBtn2: TBitBtn
    Left = 450
    Top = 65
    Width = 81
    Height = 31
    Caption = 'Cancelar'
    TabOrder = 3
    Kind = bkCancel
  end
  object OpenDialog1: TOpenDialog
    Filter = 
      'Sinal de Resposta|*.RSP|Sinal de Controle (Drive)|*.DRV|Sinal De' +
      'sejado|*.DES|Sinal de Erro|*.ERR|Sinal de Correção|*.COR'
    Left = 400
    Top = 60
  end
end
