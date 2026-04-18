object Fat2MatCores: TFat2MatCores
  Left = 223
  Top = 153
  BorderStyle = bsDialog
  Caption = 'Selecionar Cores'
  ClientHeight = 201
  ClientWidth = 278
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 180
    Top = 20
    Width = 75
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 180
    Top = 55
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkCancel
  end
  object GroupBox1: TGroupBox
    Left = 20
    Top = 71
    Width = 145
    Height = 45
    Caption = 'Cor da Grade'
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 2
    object grid_cl: TEdit
      Left = 12
      Top = 20
      Width = 60
      Height = 19
      TabStop = False
      Ctl3D = False
      Enabled = False
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
      OnDblClick = cor_gridClick
    end
    object Btn_grid: TButton
      Left = 75
      Top = 20
      Width = 60
      Height = 19
      Caption = 'Alterar'
      TabOrder = 0
      OnClick = cor_gridClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 20
    Top = 130
    Width = 145
    Height = 51
    Caption = 'Cor de Fundo '
    TabOrder = 3
    object back_cl: TEdit
      Left = 10
      Top = 24
      Width = 60
      Height = 19
      TabStop = False
      Ctl3D = False
      Enabled = False
      ParentCtl3D = False
      TabOrder = 1
    end
    object btn_back: TButton
      Left = 75
      Top = 24
      Width = 60
      Height = 19
      Caption = 'Alterar'
      TabOrder = 0
      OnClick = cor_backClick
    end
  end
  object GroupBox3: TGroupBox
    Left = 20
    Top = 16
    Width = 145
    Height = 45
    Caption = 'Cor da Escala'
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 4
    object Scale_cl: TEdit
      Left = 12
      Top = 20
      Width = 60
      Height = 19
      TabStop = False
      Ctl3D = False
      Enabled = False
      ParentCtl3D = False
      ReadOnly = True
      TabOrder = 1
      OnDblClick = Cor_scaleClick
    end
    object Btn_scale: TButton
      Left = 75
      Top = 20
      Width = 60
      Height = 19
      Caption = 'Alterar'
      TabOrder = 0
      OnClick = Cor_scaleClick
    end
  end
  object ColorDialog1: TColorDialog
    Ctl3D = True
    Left = 198
    Top = 89
  end
end
