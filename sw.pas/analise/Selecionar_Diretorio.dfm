object SelecionarDiretorio: TSelecionarDiretorio
  Left = 279
  Top = 140
  Width = 535
  Height = 391
  Caption = 'Selecionar Diretorio para Análise'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object DriveList: TDriveComboBox
    Left = 15
    Top = 15
    Width = 266
    Height = 22
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnChange = DriveListChange
  end
  object DirList: TDirectoryListBox
    Left = 15
    Top = 50
    Width = 266
    Height = 296
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 16
    TabOrder = 1
    OnChange = DirListChange
  end
  object BtnOk: TBitBtn
    Left = 310
    Top = 15
    Width = 86
    Height = 30
    Anchors = [akTop, akRight]
    Caption = '&OK'
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 420
    Top = 15
    Width = 86
    Height = 31
    Anchors = [akTop, akRight]
    Caption = '&Cancelar'
    TabOrder = 3
    Kind = bkCancel
  end
  object FileList: TFileListBox
    Left = 305
    Top = 50
    Width = 201
    Height = 296
    TabStop = False
    Anchors = [akTop, akRight, akBottom]
    ItemHeight = 13
    Mask = '*.RSP'
    TabOrder = 4
  end
end
