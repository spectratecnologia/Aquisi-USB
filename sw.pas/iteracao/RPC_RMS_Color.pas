unit RPC_RMS_Color;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,Structure;

type
  TRPC_RMSColor = class(TForm)
    GroupBox1: TGroupBox;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    StaticText10: TStaticText;
    StaticText11: TStaticText;
    StaticText12: TStaticText;
    StaticText13: TStaticText;
    StaticText14: TStaticText;
    StaticText15: TStaticText;
    StaticText16: TStaticText;
    ColorDialog1: TColorDialog;
    StaticText17: TStaticText;
    StaticText18: TStaticText;
    StaticText19: TStaticText;
    StaticText20: TStaticText;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure AlterarCor(Sender: TObject);
    procedure OutrosDblClick(Sender: TObject);
  private
    cl_arr:array[0..3] of TColor;
    reg1:arr_reg_RMS_Plot;

    procedure Atualizar_Cores;
  public
    function executar:boolean;
  end;

var
  RPC_RMSColor: TRPC_RMSColor;

implementation


{$R *.DFM}

{ TRPC_RMSColor }


procedure TRPC_RMSColor.Atualizar_Cores;
begin
  StaticText1.Color:=reg1[ 1].cor;
  StaticText2.Color:=reg1[ 2].cor;
  StaticText3.Color:=reg1[ 3].cor;
  StaticText4.Color:=reg1[ 4].cor;
  StaticText5.Color:=reg1[ 5].cor;
  StaticText6.Color:=reg1[ 6].cor;
  StaticText7.Color:=reg1[ 7].cor;
  StaticText8.Color:=reg1[ 8].cor;
  StaticText9.Color:=reg1[ 9].cor;
  StaticText10.Color:=reg1[10].cor;
  StaticText11.Color:=reg1[11].cor;
  StaticText12.Color:=reg1[12].cor;
  StaticText13.Color:=reg1[13].cor;
  StaticText14.Color:=reg1[14].cor;
  StaticText15.Color:=reg1[15].cor;
  StaticText16.Color:=reg1[16].cor;

  StaticText17.Color:=cl_arr[0];
  StaticText18.Color:=cl_arr[1];
  StaticText19.Color:=cl_arr[2];
  StaticText20.Color:=cl_arr[3];

end;


function TRPC_RMSColor.executar: boolean;
var sv1:arr_reg_RMS_Plot;
begin

  cl_arr[0] :=conf_system^.RMS_fundo;
  cl_arr[1] :=conf_system^.RMS_Grade;
  cl_arr[2] :=conf_system^.RMS_fEscala;
  cl_arr[3] :=conf_system^.RMS_Escala;

  reg1:=conf_system^.RMS_Grafico;

  Atualizar_Cores;

  showmodal;
  if ModalResult=MrOk then
  begin
    conf_system^.RMS_Grafico:=reg1;

    conf_system^.RMS_fundo:=cl_arr[0];
    conf_system^.RMS_Grade:=cl_arr[1];
    conf_system^.RMS_fEscala:=cl_arr[2];
    conf_system^.RMS_Escala:=cl_arr[3];

  end;
  executar:= (ModalResult=MrOk);
end;

procedure TRPC_RMSColor.AlterarCor(Sender: TObject);
var i1:integer;
begin
  i1:=(Sender as TStaticText).tag;
  colorDialog1.Color:=reg1[i1].cor;
  if colordialog1.execute then
  begin
    reg1[i1].cor:=colordialog1.Color;
    Atualizar_Cores;
  end;
end;

procedure TRPC_RMSColor.OutrosDblClick(Sender: TObject);
var i1:integer;
begin
  i1:=(Sender as TStaticText).tag;
  colorDialog1.Color:=cl_arr[i1];
  if colordialog1.execute then
  begin
    cl_arr[i1]:=colordialog1.Color;
    Atualizar_Cores;
  end;
end;

end.
