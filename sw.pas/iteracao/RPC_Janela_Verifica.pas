unit RPC_Janela_Verifica;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Grids,structure;

type
  TRPCJanelaVerifica = class(TForm)
    BtnOk: TBitBtn;
    GroupAD: TGroupBox;
    Panel19: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Bevel2: TBevel;
    Panel10: TPanel;
    Label20: TLabel;
    Label21: TLabel;
    Panel12: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    GroupDA: TGroupBox;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Bevel1: TBevel;
    Panel2: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Panel3: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    BtnInc: TBitBtn;
    BtnDec: TBitBtn;
    DaStep: TRadioGroup;
    Timer1: TTimer;
    TabelaDA: TStringGrid;
    TabelaAD: TStringGrid;
    BtnGlobal: TSpeedButton;
    Panel4: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Panel5: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Panel6: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnIncClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    ValDA:single_arr08;

    Aguardando_DAs:boolean;
    DA_Rampeado:boolean;

    procedure Atualizar_Valores_DA;
    procedure Atualizar_Valores_AD(valAD:single_arr128);
    procedure Preparar_Janela;

  public
    procedure executar;
  end;

var
  RPCJanelaVerifica: TRPCJanelaVerifica;

implementation

uses Mensagem_erro, AQPC7_Basicas;


{$R *.DFM}


//******************************************************************************
procedure TRPCJanelaVerifica.FormCreate(Sender: TObject);
const arr1:array[0..5] of integer = (17,69,69,69,55,66);
var i1:integer;
begin
  for i1:=0 to 5 do
  begin
    TabelaDA.ColWidths[i1]:=arr1[i1];
    TabelaAD.ColWidths[i1]:=arr1[i1];
  end;
end;

//******************************************************************************
procedure TRPCJanelaVerifica.Preparar_Janela;
var i1:integer;
    s1:string;

begin
  Panel6.Visible:=false;
  BtnOk.Enabled:=true;
  BtnGlobal.Enabled:=true;
  BtnInc.Enabled:=true;
  BtnDec.Enabled:=true;

  BtnGlobal.Down:=false;
  daStep.ItemIndex:=0;
  for i1:=1 to 16 do
  begin
    str(i1:2,s1);
    TabelaAD.Cells[0,i1-1]:=s1;

    if i1<9 then
    begin
      TabelaDA.Cells[0,i1-1]:=s1;
      with conf_system^.canais_DA[i1] do
      begin
        TabelaDA.Cells[1,i1-1] :=mnemo;
        str(conf_system^.canais_DA[i1].escala_v10:8:2, s1);
        TabelaDA.Cells[2,i1-1] := s1;
        TabelaDA.Cells[3,i1-1] :=unid;
        TabelaDA.Cells[4,i1-1] :='----------';
        TabelaDA.Cells[5,i1-1] :='----------';
      end;
    end;

    with conf_system^.canais_AD[i1] do
    begin
      TabelaAD.Cells[1,i1-1] :=canal.mnemo;
      str(conf_system^.canais_AD[i1].canal.escala_v10:8:2, s1);
      TabelaAD.Cells[2,i1-1] :=s1;
      TabelaAD.Cells[3,i1-1] :=canal.unid;
      TabelaAD.Cells[4,i1-1] :='----------';
      TabelaAD.Cells[5,i1-1] :='----------';
    end;
  end;

  TabelaDA.Row:=0;
  TabelaAD.row:=0;
  tabelaAD.Col:=0;
  Atualizar_Valores_DA;

end;

//******************************************************************************
//
procedure TRPCJanelaVerifica.executar;
var bool1:boolean;
    i1:integer;
begin
  DA_Rampeado:=false;
  Aguardando_DAs:=false;

  for i1:=1 to 8 do ValDA[i1]:=0;

  bool1:=SnapAD_Preparar;

  if bool1 then SnapDA_Preparar(1, ValDA); // programo para 1 volt/seg
  if not bool1 then mensagemErro.executar(3100,'Erro Acessando AQPC7!','Favor verificar a conexão')
  else
  begin
    Preparar_Janela;
    Timer1.Enabled:=true;
    ShowModal;
    Timer1.Enabled:=false;

//    mensagemErro.executar(0,'Por Favor, Aguarde.','Rampeando os DAs para Zero');



    SnapAD_Encerrar;
    SnapDA_Encerrar_Thread;
  end;
end;


//******************************************************************************
//
procedure TRPCJanelaVerifica.Atualizar_Valores_AD(valAD:single_arr128);
var i1:integer;
    s1:string;
begin
  for i1:=1 to 16 do
  begin
    with conf_system^.Canais_AD[i1] do
    begin
      if ativo then
      begin
        str(ValAD[i1]:6:3,s1);   TabelaAD.Cells[4,i1-1] :=s1;
        str(ValAD[i1]*canal.escala_v10/10:8:2,s1); TabelaAD.Cells[5,i1-1] := s1;
      end;
    end;
  end;
end;

//******************************************************************************
//
procedure TRPCJanelaVerifica.Atualizar_Valores_DA;
var i1:integer;
    s1:string;
begin

  for i1:=1 to 8 do
  begin
    with conf_system^.Canais_DA[i1] do
    begin
      if ativo then
      begin
        str(ValDA[i1]:6:3,s1);   TabelaDA.Cells[4,i1-1] :=s1;
        str(ValDA[i1]*escala_v10/10:8:2,s1); TabelaDA.Cells[5,i1-1] := s1;
      end;
    end;
  end;
end;


//******************************************************************************
//
procedure TRPCJanelaVerifica.Timer1Timer(Sender: TObject);
var val1:integer_arr16;
    vet1:single_arr128;
    i1:integer;
begin
  SnapAD_Ler(val1);
  for i1:=1 to 16 do
    vet1[i1]:=val1[i1]/32767*10; // converto para volts

  Atualizar_valores_AD(vet1);

  if Aguardando_DAs then
  begin
    DA_Rampeado:=SnapDA_Estavel;
    if DA_Rampeado then close;
  end;

  if SnapDA_Erro then
  begin
    timer1.Enabled:=false;
    mensagemErro.executar(3101,'Erro Programando Canais de DA.','');

    Aguardando_DAs:=true;
    DA_Rampeado:=true;
    close;
  end;
end;

//******************************************************************************
//
procedure TRPCJanelaVerifica.BtnIncClick(Sender: TObject);
var inc1:single;
    i1:integer;
begin
  if TabelaDA.Row<0 then exit;
  if (Sender as TBitBtn).tag=0 then inc1:=1 else inc1:=-1;

  case DAStep.ItemIndex of  // offset em Volts
    0:inc1:=inc1*0.01;
    1:inc1:=inc1*0.1;
    2:inc1:=inc1*1;
  end;

  if BtnGlobal.Down then
  begin
    for i1:=1 to 8 do
    begin
      if conf_system^.canais_DA[i1].ativo then
      begin
        ValDA[i1]:= ValDA[i1] + inc1;
        if ValDA[i1]<-10 then ValDA[i1]:=-10
        else if ValDA[i1]>10 then ValDA[i1]:=10;
      end;
    end
  end
  else
  begin
    ValDA[TabelaDA.Row+1]:= ValDA[TabelaDA.Row+1] + inc1;
    if ValDA[TabelaDA.Row+1]<-10 then ValDA[TabelaDA.Row+1]:=-10
    else if ValDA[TabelaDA.Row+1]>10 then ValDA[TabelaDA.Row+1]:=10;
  end;

  Seta_DA(ValDA);
  Atualizar_Valores_DA;
end;

//******************************************************************************
procedure TRPCJanelaVerifica.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var i1:integer;
begin
  CanClose:=false;
  if Aguardando_DAs then
  begin
    if DA_Rampeado then CanClose:=true;
  end
  else
  begin
    Panel6.Visible:=true;
    BtnOk.Enabled:=false;
    BtnGlobal.Enabled:=false;
    BtnInc.Enabled:=false;
    BtnDec.Enabled:=false;
    Aguardando_DAs:=true;
    for i1:=1 to 8 do  ValDA[i1]:=0;
    Seta_DA(ValDA);
    Atualizar_Valores_DA;
  end;
end;

end.


