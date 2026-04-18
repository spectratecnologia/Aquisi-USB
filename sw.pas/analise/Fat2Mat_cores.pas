unit Fat2Mat_cores;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TFat2MatCores = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox1: TGroupBox;
    grid_cl: TEdit;
    Btn_grid: TButton;
    GroupBox2: TGroupBox;
    back_cl: TEdit;
    btn_back: TButton;
    ColorDialog1: TColorDialog;
    GroupBox3: TGroupBox;
    Scale_cl: TEdit;
    Btn_scale: TButton;
    procedure Cor_scaleClick(Sender: TObject);
    procedure cor_gridClick(Sender: TObject);
    procedure cor_backClick(Sender: TObject);
  private
    { Private declarations }
  public
    function executar(var c_bk,c_gr,c_sc:TColor):boolean;
  end;

var
  Fat2MatCores: TFat2MatCores;

implementation

{$R *.DFM}


function TFat2MAtCores.executar(var c_bk,c_gr,c_sc:TColor):boolean;
begin
  executar:=false;
  Scale_cl.Color:=c_sc;
  Grid_cl.Color :=c_gr;
  Back_cl.Color :=c_bk;

  showModal;

  if ModalResult=MrOk then
  begin
    c_sc:=Scale_cl.Color;
    c_gr:=Grid_cl.Color;
    c_bk:=Back_cl.Color;

    executar:=true;
  end;
end;

procedure TFat2MatCores.Cor_scaleClick(Sender: TObject);
begin
  colorDialog1.Color:=Scale_cl.Color;
  if colordialog1.execute then Scale_cl.Color:=colorDialog1.Color;
end;

procedure TFat2MatCores.cor_gridClick(Sender: TObject);
begin
  colorDialog1.Color:=Grid_cl.Color;
  if colordialog1.execute then Grid_cl.Color:=colorDialog1.Color;
end;

procedure TFat2MatCores.cor_backClick(Sender: TObject);
begin
  colorDialog1.Color:=back_cl.Color;
  if colordialog1.execute then Back_cl.Color:=colorDialog1.Color;
end;

end.

