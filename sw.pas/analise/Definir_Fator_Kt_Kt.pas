unit Definir_Fator_Kt_Kt;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, CWUIControlsLib_TLB, StdCtrls, Buttons, ExtCtrls;

type
  TDefinirFatorKtKf = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox1: TGroupBox;
    CW_kt: TCWNumEdit;
    GroupBox2: TGroupBox;
    cw_n1: TCWNumEdit;
    CW_n2: TCWNumEdit;
    CW_kf1: TCWNumEdit;
    CW_kf2: TCWNumEdit;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    Label_pt1: TLabel;
    Label4: TLabel;
    Bevel4: TBevel;
    procedure cw_n1ValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure CW_n2ValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
  private
    { Private declarations }
  public
    function executar(x1,y1,tp_analise:integer; var n1,n2:integer; var kt1,kf1,kf2:single):boolean;

  end;

var
  DefinirFatorKtKf: TDefinirFatorKtKf;

implementation


{$R *.DFM}


function TDefinirFatorKtKf.executar(x1,y1,tp_analise:integer; var n1,n2:integer; var kt1,kf1,kf2:single):boolean;
begin
  executar:=false;

  left:=x1-width; if left<0 then left:=10;
  top:=y1-30;
  CW_kt.Value:=kt1;
  CW_n1.Value:=n1;
  CW_n2.Value:=n2;
  CW_kf1.Value:=kf1;
  CW_kf2.Value:=kf2;

  Label_pt1.Enabled:= (tp_analise=1);
  cw_n1.Enabled:= (tp_analise=1);
  cw_kf1.Enabled:= (tp_analise=1);


  ShowModal;
  if ModalResult=MrOk then
  begin
    kt1 := round(CW_kt.Value*1000)/1000;
    n1  := CW_n1.Value;
    n2  := CW_n2.Value;
    kf1 := CW_kf1.Value;
    kf2 := CW_kf2.Value;
  end;
  executar:= (ModalResult=MrOk);
end;

procedure TDefinirFatorKtKf.cw_n1ValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  CW_n2.Minimum:=Value;
end;

procedure TDefinirFatorKtKf.CW_n2ValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  CW_n1.Maximum:=Value;
end;

end.
