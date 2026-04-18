unit Preparar_Estat;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Mask, OleCtrls, Buttons,structure,checklst, RealEdit;

type
  TPrepararEstatisticas = class(TForm)
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    Label2: TLabel;
    text_pt_calculo: TLabel;
    CanaisSelecionados: TCheckListBox;
    Label3: TLabel;
    SelecionarTodosCanais: TButton;
    Button1: TButton;
    TotalCanais: TLabel;
    text_int_calculo: TStaticText;
    BtnParametros: TBitBtn;
    Label4: TLabel;
    Taxa: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    AbrirJanela: TCheckBox;
    num_pt_calculo: TSEdit;
    Interv_dt_calculo: TSEdit;
    DtInicial: TSEdit;
    DtFinal: TSEdit;
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SelecionarTodosCanaisClick(Sender: TObject);
    procedure CanaisSelecionadosClickCheck(Sender: TObject);
    procedure Interv_dt_calculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure num_pt_calculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure DtFinalValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure DtInicialValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
//    total_canais:integer;
    arq_dt:single;
    dt_ini,dt_fin:single;
    np0:integer;

    function  MontarListaCanais:boolean;
    procedure PrepararJanela;
    { Private declarations }
  public
    { Public declarations }

    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;


  end;

var
  PrepararEstatisticas: TPrepararEstatisticas;

implementation

uses file_io,dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}

function TPrepararEstatisticas.MontarListaCanais:boolean;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1:integer;
  cont1:boolean;
  s1,s2,s3:string;

begin
  with ParametrosCalculo^ do
  begin
    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,6,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        np0:=h1^.np;
        arq_dt:=h1^.dt;

        dt_ini:=pt_ini*h1^.dt;
        dt_fin:=pt_fin*h1^.dt;

        if (dt_fin>(np0*h1^.dt)) or (dt_fin=0) then dt_fin:=np0*h1^.dt;
        if (dt_ini<0) or (dt_ini>=dt_fin) then dt_ini:=0;

        dtInicial.Value:=dt_ini;
        dtFinal.Value:=dt_fin;

        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i1:= 1 to h1^.nc do
        begin
          str(i1:3,s2); TiraEspacos(s2);
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
          CanaisSelecionados.items.Add(s2);
          CanaisSelecionados.Checked[i1-1]:=(tot_sel1=0);
        end;

        if tot_sel1>0 then
        begin
          for i1:=1 to tot_sel1 do
            CanaisSelecionados.Checked[can_sel1[i1]-1]:=true;
        end;
      end;
      total_canais:=h1^.nc;
      dispose(h1);
    end;
  end;
  MontarListaCanais:=cont1;
end;


procedure TPrepararEstatisticas.NomeArquivoTempoDblClick(Sender: TObject);
var s1,ext1:string;
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    with ParametrosCalculo^ do
    begin
      infile1:=ChangeFileExt(OpenDialog1.FileName,'');

      ext1:=ExtractFileExt(OpenDialog1.FileName);
      if length(ext1)=0 then ext1:='.RSP';

      infile1:=infile1+ext1;
      NomeArquivoTempo.Text:=infile1;
    end;
    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;
  end;
end;


procedure TPrepararEstatisticas.NomeArquivoSaidaDblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.ASD';
  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];
end;




procedure TPrepararEstatisticas.PrepararJanela;
var  p1:array [0..255] of char;
     p2:pChar;
     s1:string;

begin

  with ParametrosCalculo^ do
  begin
    tipo_entrada:=1;
    tipo_calculo:=410;
    Total_Canais:=0;
    arq_dt:=0;

    outfile:=ChangeFileExt(infile1,'');
    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;

    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;

    npt_calculo:=1024;
    Num_Pt_Calculo.Value:=npt_calculo;
    Interv_dt_Calculo.Value:=Num_pt_Calculo.Value*arq_dt;
    if arq_dt=0 then s1:=''
    else
    begin
      str(1/arq_dt:10:1,s1); s1:=s1+' Hz';
    end;
    taxa.Caption:=s1;
    AbrirJanela.Checked:=AbreGrafico;
  end;
end;

procedure TPrepararEstatisticas.BitBtn1Click(Sender: TObject);
var  ext1:string;
     i1:integer;
     fl1:file;
     h1:ptr_file_head;
     tp1:integer;
     bool1:boolean;

begin
  with ParametrosCalculo^ do
  begin
    ModalResult:=0;        { mudo por default }


    infile1:=NomeArquivoTempo.Text;
    ext1:=ExtractFileExt(infile1);
    if length(ext1)=0 then infile1:=infile1+'.RSP';

    if not reset_file(fl1,infile1,true) then exit;

    new(h1);
    bool1:=ler_header(true,1,fl1,h1,infile1,tp1);
    close_file(fl1);

//    pt_ini:=0;
//    pt_fin:=h1^.np;

    pt_ini:=round(dt_ini/h1^.dt);
    pt_fin:=round(dt_fin/h1^.dt);


    dispose(h1);
    if not bool1 then exit;


    outfile:=ChangeFileExt(NomeArquivoSaida.Text,'.STA');
    if not rewrite_file(fl1,outfile,true) then exit;
    close_file(fl1);
    erase_file(outfile);

    tipo_calculo:=410;
    npt_calculo:=Num_Pt_Calculo.Value;

    tot_sel1:=0;
    tot_sel2:=0;
    for i1:=1 to CanaisSelecionados.Items.Count do
      if CanaisSelecionados.Checked[i1-1] then
      begin
        inc(tot_sel1);
        can_sel1[tot_sel1]:=i1;
      end;

    all_file1:=true;

    AbreGrafico:=AbrirJanela.Checked;

    if tot_sel1=0 then ModalResult:=MrCancel else ModalResult:=mrOk;
  end;
end;

procedure TPrepararEstatisticas.SelecionarTodosCanaisClick(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).name=SelecionarTodosCanais.name;
  for i1:=1 to CanaisSelecionados.Items.Count do
     CanaisSelecionados.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;

procedure TPrepararEstatisticas.CanaisSelecionadosClickCheck(Sender: TObject);
var s1:string;
    i0,i1:integer;
begin
  i0:=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
    if CanaisSelecionados.Checked[i1-1] then inc(i0);
  str(i0:4,s1); TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;


function TPrepararEstatisticas.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);

  { devo criar o formulario depois }

  ParametrosCalculo^:=reg1^;

  PrepararJanela;

  if ParametrosCalculo^.TodoDiretorio then ModalResult:=MrOk else showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;

procedure TPrepararEstatisticas.Interv_dt_calculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
    num_pt_calculo.Value:=value/arq_dt;
end;

procedure TPrepararEstatisticas.num_pt_calculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
    Interv_dt_calculo.Value:=value*arq_dt;
end;

procedure TPrepararEstatisticas.DtFinalValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var n1:single;
begin
  n1:=DtFinal.Value;
  if n1>(arq_dt*np0) then n1:=(arq_dt*np0) else if n1<dt_ini then n1:=dt_ini;
  dt_fin:=n1;
  dtFinal.Value:=n1;

end;

procedure TPrepararEstatisticas.DtInicialValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var n1:single;
begin
  n1:=DtInicial.Value;
  if (n1>=dt_fin) or (n1<0) then n1:=0;
  dt_ini:=n1;
  DtInicial.Value:=n1;

end;

end.


