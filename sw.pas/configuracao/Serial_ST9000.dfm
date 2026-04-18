object SerialST9000: TSerialST9000
  Left = 266
  Top = 21
  BorderStyle = bsDialog
  Caption = 'Racks ST9000 - Configura'#231#227'o Geral'
  ClientHeight = 496
  ClientWidth = 545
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
    Left = 450
    Top = 20
    Width = 81
    Height = 31
    TabOrder = 0
    Kind = bkOK
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 10
    Width = 421
    Height = 111
    Caption = ' Rack ST9000  Num. 1 '
    TabOrder = 1
    object Label5: TLabel
      Left = 11
      Top = 23
      Width = 54
      Height = 13
      Caption = 'Porta Serial'
    end
    object Label4: TLabel
      Left = 15
      Top = 85
      Width = 76
      Height = 13
      Caption = 'Ganho do Rack'
    end
    object Label6: TLabel
      Left = 15
      Top = 60
      Width = 76
      Height = 13
      Caption = 'Resistor Calibra.'
    end
    object porta1: TComboBox
      Tag = 1
      Left = 75
      Top = 20
      Width = 91
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = PortaChange
      Items.Strings = (
        'Nenhuma'
        'Com1'
        'Com2'
        'Com3'
        'Com4'
        'Com5'
        'Com6'
        'Com7'
        'Com8')
    end
    object BtnDetectar1: TBitBtn
      Tag = 1
      Left = 310
      Top = 15
      Width = 96
      Height = 31
      Caption = '&Detectar'
      TabOrder = 1
      OnClick = DetectarClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object StatusCom1: TStaticText
      Left = 180
      Top = 20
      Width = 121
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'Desconectado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object Ganho1: TComboBox
      Left = 95
      Top = 80
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Items.Strings = (
        '( 202, 405, 5057, 5779, 6742, 8092, 9194, 10115)'
        '( 200, 500, 1000, 2000, 2500, 4000, 5000, 10000)')
    end
    object Calibra1: TComboBox
      Left = 95
      Top = 55
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
      Items.Strings = (
        '(   99.32, 299.82,   691.88,   991.41 )'
        '( 100.00, 500.00, 1000.00, 2000.00 )')
    end
  end
  object BtnConfigurar: TBitBtn
    Left = 440
    Top = 450
    Width = 81
    Height = 31
    Caption = 'Configurar'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ModalResult = 6
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object GroupBox2: TGroupBox
    Left = 15
    Top = 130
    Width = 421
    Height = 111
    Caption = ' Rack ST9000  Num. 2 '
    TabOrder = 3
    object Label1: TLabel
      Left = 11
      Top = 23
      Width = 54
      Height = 13
      Caption = 'Porta Serial'
    end
    object Label7: TLabel
      Left = 15
      Top = 85
      Width = 76
      Height = 13
      Caption = 'Ganho do Rack'
    end
    object Label8: TLabel
      Left = 15
      Top = 60
      Width = 76
      Height = 13
      Caption = 'Resistor Calibra.'
    end
    object Porta2: TComboBox
      Tag = 2
      Left = 75
      Top = 20
      Width = 91
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = PortaChange
      Items.Strings = (
        'Nenhuma'
        'Com1'
        'Com2'
        'Com3'
        'Com4'
        'Com5'
        'Com6'
        'Com7'
        'Com8')
    end
    object BtnDetectar2: TBitBtn
      Tag = 2
      Left = 310
      Top = 15
      Width = 96
      Height = 31
      Caption = '&Detectar'
      TabOrder = 1
      OnClick = DetectarClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object StatusCom2: TStaticText
      Left = 180
      Top = 20
      Width = 121
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'Desconectado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object Ganho2: TComboBox
      Left = 95
      Top = 80
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Items.Strings = (
        '( 202, 405, 5057, 5779, 6742, 8092, 9194, 10115)'
        '( 200, 500, 1000, 2000, 2500, 4000, 5000, 10000)')
    end
    object Calibra2: TComboBox
      Left = 95
      Top = 55
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
      Items.Strings = (
        '(   99.32, 299.82,   691.88,   991.41 )'
        '( 100.00, 500.00, 1000.00, 2000.00 )')
    end
  end
  object GroupBox3: TGroupBox
    Left = 15
    Top = 250
    Width = 421
    Height = 111
    Caption = ' Rack ST9000  Num. 3 '
    TabOrder = 4
    object Label2: TLabel
      Left = 11
      Top = 23
      Width = 54
      Height = 13
      Caption = 'Porta Serial'
    end
    object Label9: TLabel
      Left = 15
      Top = 85
      Width = 76
      Height = 13
      Caption = 'Ganho do Rack'
    end
    object Label10: TLabel
      Left = 15
      Top = 60
      Width = 76
      Height = 13
      Caption = 'Resistor Calibra.'
    end
    object Porta3: TComboBox
      Tag = 3
      Left = 75
      Top = 20
      Width = 91
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = PortaChange
      Items.Strings = (
        'Nenhuma'
        'Com1'
        'Com2'
        'Com3'
        'Com4'
        'Com5'
        'Com6'
        'Com7'
        'Com8')
    end
    object BtnDetectar3: TBitBtn
      Tag = 3
      Left = 310
      Top = 15
      Width = 96
      Height = 31
      Caption = '&Detectar'
      TabOrder = 1
      OnClick = DetectarClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object StatusCom3: TStaticText
      Left = 180
      Top = 20
      Width = 121
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'Desconectado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object Ganho3: TComboBox
      Left = 95
      Top = 80
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Items.Strings = (
        '( 202, 405, 5057, 5779, 6742, 8092, 9194, 10115)'
        '( 200, 500, 1000, 2000, 2500, 4000, 5000, 10000)')
    end
    object Calibra3: TComboBox
      Left = 95
      Top = 55
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
      Items.Strings = (
        '(   99.32, 299.82,   691.88,   991.41 )'
        '( 100.00, 500.00, 1000.00, 2000.00 )')
    end
  end
  object GroupBox4: TGroupBox
    Left = 15
    Top = 370
    Width = 421
    Height = 111
    Caption = ' Rack ST9000  Num. 4 '
    TabOrder = 5
    object Label3: TLabel
      Left = 11
      Top = 23
      Width = 54
      Height = 13
      Caption = 'Porta Serial'
    end
    object Label11: TLabel
      Left = 15
      Top = 85
      Width = 76
      Height = 13
      Caption = 'Ganho do Rack'
    end
    object Label12: TLabel
      Left = 15
      Top = 58
      Width = 76
      Height = 13
      Caption = 'Resistor Calibra.'
    end
    object Porta4: TComboBox
      Tag = 4
      Left = 75
      Top = 20
      Width = 91
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = PortaChange
      Items.Strings = (
        'Nenhuma'
        'Com1'
        'Com2'
        'Com3'
        'Com4'
        'Com5'
        'Com6'
        'Com7'
        'Com8')
    end
    object BtnDetectar4: TBitBtn
      Tag = 4
      Left = 310
      Top = 15
      Width = 96
      Height = 31
      Caption = '&Detectar'
      TabOrder = 1
      OnClick = DetectarClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object StatusCom4: TStaticText
      Left = 180
      Top = 20
      Width = 121
      Height = 21
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'Desconectado'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Transparent = False
    end
    object Ganho4: TComboBox
      Left = 95
      Top = 80
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 3
      Items.Strings = (
        '( 202, 405, 5057, 5779, 6742, 8092, 9194, 10115)'
        '( 200, 500, 1000, 2000, 2500, 4000, 5000, 10000)')
    end
    object Calibra4: TComboBox
      Left = 95
      Top = 55
      Width = 311
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
      Items.Strings = (
        '(   99.32, 299.82,   691.88,   991.41 )'
        '( 100.00, 500.00, 1000.00, 2000.00 )')
    end
  end
end
