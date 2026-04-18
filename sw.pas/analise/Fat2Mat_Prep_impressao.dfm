object Fat2MatPrepImpressao: TFat2MatPrepImpressao
  Left = 278
  Top = 185
  BorderStyle = bsDialog
  Caption = 'Parâmetros para Impressão'
  ClientHeight = 369
  ClientWidth = 520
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
  object BitBtn1: TBitBtn
    Left = 405
    Top = 20
    Width = 96
    Height = 31
    Caption = 'Imprimir'
    ModalResult = 1
    TabOrder = 0
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
      0003377777777777777308888888888888807F33333333333337088888888888
      88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
      8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
      8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
      03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
      03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
      33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
      33333337FFFF7733333333300000033333333337777773333333}
    NumGlyphs = 2
  end
  object BitBtn2: TBitBtn
    Left = 405
    Top = 145
    Width = 96
    Height = 31
    Caption = 'Cancelar'
    TabOrder = 1
    Kind = bkCancel
  end
  object GroupBox2: TGroupBox
    Left = 15
    Top = 15
    Width = 356
    Height = 161
    Caption = 'Opções de Impressão '
    TabOrder = 2
    object Rainflow1: TCheckBox
      Left = 15
      Top = 89
      Width = 231
      Height = 17
      Caption = 'Imprimir página com gráfico do Rainflow'
      TabOrder = 0
    end
    object Dano1: TCheckBox
      Left = 15
      Top = 109
      Width = 226
      Height = 17
      Caption = 'Imprimir página com gráfico do Dano'
      TabOrder = 1
    end
    object Combinado1: TCheckBox
      Left = 15
      Top = 129
      Width = 311
      Height = 17
      Caption = 'Imprimir Gráfico do Rainflow e do Dano na mesma Página'
      TabOrder = 2
    end
    object Opcao1: TRadioGroup
      Left = 10
      Top = 20
      Width = 156
      Height = 61
      Items.Strings = (
        'Imprimir Canal Atual'
        'Imprimir Todos os Canais')
      TabOrder = 3
    end
    object opcao2: TRadioGroup
      Left = 225
      Top = 20
      Width = 111
      Height = 61
      Caption = 'Tipo de Margem'
      Items.Strings = (
        'Nenhuma'
        'Completa')
      TabOrder = 4
      OnClick = opcao2Click
    end
  end
  object BitBtn3: TBitBtn
    Left = 405
    Top = 55
    Width = 96
    Height = 31
    Caption = 'Propriedades...'
    TabOrder = 3
    OnClick = BitBtn3Click
  end
  object GroupBox1: TGroupBox
    Left = 15
    Top = 195
    Width = 486
    Height = 156
    Caption = 'Cabeçalho'
    TabOrder = 4
    object Label1: TLabel
      Left = 15
      Top = 25
      Width = 28
      Height = 13
      Caption = 'Título'
    end
    object Label2: TLabel
      Left = 15
      Top = 50
      Width = 58
      Height = 13
      Caption = 'Observação'
    end
    object Label3: TLabel
      Left = 15
      Top = 75
      Width = 42
      Height = 13
      Caption = 'Campo 1'
    end
    object Label4: TLabel
      Left = 15
      Top = 100
      Width = 42
      Height = 13
      Caption = 'Campo 2'
    end
    object Label5: TLabel
      Left = 15
      Top = 125
      Width = 42
      Height = 13
      Caption = 'Campo 3'
    end
    object Titulo: TEdit
      Left = 80
      Top = 20
      Width = 386
      Height = 21
      Enabled = False
      MaxLength = 48
      TabOrder = 0
    end
    object obs: TEdit
      Left = 80
      Top = 45
      Width = 386
      Height = 21
      MaxLength = 80
      TabOrder = 1
    end
    object cp1: TEdit
      Left = 80
      Top = 70
      Width = 241
      Height = 21
      MaxLength = 28
      TabOrder = 2
    end
    object cp2: TEdit
      Left = 80
      Top = 95
      Width = 241
      Height = 21
      MaxLength = 28
      TabOrder = 3
    end
    object cp3: TEdit
      Left = 80
      Top = 120
      Width = 241
      Height = 21
      MaxLength = 28
      TabOrder = 4
    end
    object centralizatit: TCheckBox
      Left = 360
      Top = 120
      Width = 111
      Height = 21
      Caption = 'Título Centralizado'
      TabOrder = 5
    end
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 405
    Top = 95
  end
end
