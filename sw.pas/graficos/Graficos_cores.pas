unit Graficos_cores;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, OleCtrls, Buttons;

type
  TCoresTracados = class(TForm)
    ColorDialog1: TColorDialog;
    BOk_cnf: TBitBtn;
    BCancel_cnf: TBitBtn;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    list_cnf: TListBox;
    GroupBox1: TGroupBox;
    editcor_cnf: TEdit;
    Bcor_cnf: TButton;
    GroupBox2: TGroupBox;
    Editfundo_cnf: TEdit;
    Bfundo_cnf: TButton;
    SelTracado: TComboBox;
    GroupBox4: TGroupBox;
    EditEscalas_cnf: TEdit;
    BEscalas_cnf: TButton;
    GroupBox5: TGroupBox;
    EditFundoEscalas_cnf: TEdit;
    BFEscalas_cnf: TButton;
    CorCurva1: TStaticText;
    CorCurva2: TStaticText;
    CorCurva3: TStaticText;
    CorCurva4: TStaticText;
    CorCurva5: TStaticText;
    CorCurva6: TStaticText;
    CorCurva12: TStaticText;
    CorCurva11: TStaticText;
    CorCurva10: TStaticText;
    CorCurva9: TStaticText;
    CorCurva8: TStaticText;
    CorCurva7: TStaticText;
    CorCurva16: TStaticText;
    CorCurva15: TStaticText;
    CorCurva14: TStaticText;
    CorCurva13: TStaticText;
    procedure AlterarCor(Sender: TObject);
    procedure list_cnfClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ComboEstilo_cnfChange(Sender: TObject);
    procedure Bfundo_cnfClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BEscalas_cnfClick(Sender: TObject);
    procedure BFEscalas_cnfClick(Sender: TObject);
    procedure CorCurvaDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    CorEscalas,
    CorFEscalas,
    CorFundo:TColor;
    CorCurva:array[1..16] of TColor;
    Estilo:array[1..16] of byte;

    procedure acertar_cores;
    procedure AlterarCorCurva(cn1:integer);
  end;



var
  CoresTracados: TCoresTracados;

implementation

{$R *.DFM}

//****************************************************************************************************
//
procedure TCoresTracados.acertar_cores;
var i1:integer;
begin
  for i1:=1 to 16 do
    TStaticText(FindComponent('CorCurva'+IntToStr(i1))).color := CorCurva[i1];
end;

//****************************************************************************************************
//
procedure TCoresTracados.AlterarCorCurva(cn1: integer);
var cl1:TColor;
begin
  if (cn1=0) then cl1:=CorCurva[list_cnf.itemindex+1] else cl1:=CorCurva[cn1];

  colorDialog1.Color:=cl1;
  if colordialog1.execute then
  begin
    cl1:=colorDialog1.Color;
    if (cn1=0) then
    begin
      CorCurva[list_cnf.itemindex+1]:=cl1;
      EditCor_Cnf.Color:=cl1;
    end
    else
    begin
      CorCurva[cn1]:=cl1;
      TStaticText(FindComponent('CorCurva'+IntToStr(cn1))).color := Cl1;
    end;
  end;
end;

//****************************************************************************************************
//
procedure TCoresTracados.AlterarCor(Sender: TObject);
begin
  AlterarCorCurva(0);
end;

//****************************************************************************************************
//
procedure TCoresTracados.CorCurvaDblClick(Sender: TObject);
begin
  AlterarCorCurva((Sender as TStaticText).Tag);
end;

//****************************************************************************************************
//
procedure TCoresTracados.Bfundo_cnfClick(Sender: TObject);
begin
  ColorDialog1.Color:=CorFundo;
  colordialog1.execute;
  CorFundo:=colordialog1.Color;
  EditFundo_Cnf.Color:=colordialog1.Color;
end;

//****************************************************************************************************
//
procedure TCoresTracados.BEscalas_cnfClick(Sender: TObject);
begin
  colorDialog1.Color:=CorEscalas;
  colordialog1.execute;
  Corescalas:=colordialog1.Color;
  EditEscalas_Cnf.Color:=colordialog1.Color;
end;

//****************************************************************************************************
//
procedure TCoresTracados.BFEscalas_cnfClick(Sender: TObject);
begin
  colorDialog1.Color:=CorFEscalas;
  colordialog1.execute;
  CorFEscalas:=colordialog1.Color;
  EditFundoEscalas_Cnf.Color:=colordialog1.Color;
end;

//****************************************************************************************************
//
procedure TCoresTracados.ComboEstilo_cnfChange(Sender: TObject);
begin
  estilo[list_cnf.itemindex+1]:=SelTracado.itemindex
end;

//****************************************************************************************************
//
procedure TCoresTracados.list_cnfClick(Sender: TObject);
var i:byte;
begin
  i:=list_cnf.itemindex+1;
  seltracado.itemindex:=estilo[i];
  editcor_cnf.color:=CorCurva[i];
end;

//****************************************************************************************************
//
procedure TCoresTracados.FormActivate(Sender: TObject);
begin
  list_cnf.itemindex:=0;
  list_cnf.SetFocus;
  SelTracado.itemindex:=estilo[1];
  editcor_cnf.color:=CorCurva[1];
  editfundo_cnf.color:=CorFundo;
  EditEscalas_cnf.Color:=CorEscalas;
  EditFundoEscalas_cnf.Color:=CorFEscalas;
  Acertar_Cores;
end;


//****************************************************************************************************
//
procedure TCoresTracados.FormCreate(Sender: TObject);
begin
 CoresTracados.top:=250;
 CoresTracados.left:=350;
end;



end.
