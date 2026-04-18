unit Grafico_Grade;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TConfig_Grade = class(TForm)
    BOk_grade: TBitBtn;
    BCancel_grade: TBitBtn;
    ColorDialog1: TColorDialog;
    Mostra_Grade: TRadioGroup;
    Texto_Tracado: TLabel;
    SelTracado: TComboBox;
    GroupBox3: TGroupBox;
    MostraCor: TEdit;
    ButtonCor: TButton;
    GradeSobreGrafico: TCheckBox;
    procedure BCor_gradeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
  end;

  var Config_Grade:TConfig_Grade;


implementation


{$R *.DFM}

procedure TConfig_Grade.BCor_gradeClick(Sender: TObject);
begin
  ColorDialog1.Color:=MostraCor.Color;
  colordialog1.execute;
  MostraCor.color:=colordialog1.Color;
end;


procedure TConfig_Grade.FormCreate(Sender: TObject);
begin
 Config_grade.top:=250;
 Config_grade.left:=350;
end;

end.
