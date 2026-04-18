unit Preparar_CRO_FTR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, StdCtrls, Buttons,structure, checklst;

type
  TPrepararCRO_FTR = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    label6: TLabel;
    NomeArquivo1: TEdit;
    NomeArquivo3: TEdit;
    NumPontosFrame: TComboBox;
    TipoJanela: TComboBox;
    TipoEspectro: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label3: TLabel;
    NomeArquivo2: TEdit;
    Label7: TLabel;
    CanaisSelecionados1: TCheckListBox;
    CanaisSelecionados2: TCheckListBox;
    Label8: TLabel;
    Label9: TLabel;
    SelTodos1: TButton;
    DesmTodos1: TButton;
    Label10: TLabel;
    TotalCanais1: TLabel;
    TotalCanais2: TLabel;
    SelTodos2: TButton;
    DesmTodos2: TButton;
    AbrirJanela: TCheckBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    DtInicial: TEdit;
    DtFinal: TEdit;
    EditNoiseFloor: TEdit;
    EditOverlap: TEdit;
    procedure FormActivate(Sender: TObject);
    procedure NomeArquivo1DblClick(Sender: TObject);
    procedure NomeArquivo3DblClick(Sender: TObject);
    procedure SelTodos1Click(Sender: TObject);
    procedure SelTodos2Click(Sender: TObject);

    procedure ChecaNoise(Sender: TObject);
    procedure ChecaOverlap(Sender: TObject);
    procedure EditNoiseFloorKeyPress(Sender: TObject; var Key: Char);
    procedure EditOverlapKeyPress(Sender: TObject; var Key: Char);

    procedure ChecaInicial(Sender: TObject);
    procedure ChecaFinal(Sender: TObject);
    procedure ChecaDtInicial(Sender: TObject; var Key: Char);
    procedure ChecaDtfinal(Sender: TObject; var Key: Char);

  private
    Overlap:integer;
    NoiseFloor:single;
    dt0,dt_ini,dt_fin:single;
    np0:integer;

    function  MontarListaCanais(n1:byte):boolean;
  public
    { Public declarations }

    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;


  end;

var
  PrepararCRO_FTR: TPrepararCRO_FTR;

implementation

uses file_io,Dialogos_Uteis, Rotinas_Uteis;

{$R *.DFM}

function TPrepararCRO_FTR.MontarListaCanais(n1:byte):boolean;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1:integer;
  cont1:boolean;
  s1,s2,s3,nm1:string;

begin
  with ParametrosCalculo^ do
  begin
    if n1=1 then nm1:=infile1 else nm1:=infile2;
    cont1:=reset_file(fl1,nm1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,2,fl1,h1,nm1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        dt0:=h1^.dt;
        np0:=h1^.np;

        dt_ini:=pt_ini*dt0;
        dt_fin:=pt_fin*dt0;

        if (dt_fin>(np0*dt0)) or (dt_fin=0) then dt_fin:=np0*dt0;
        if (dt_ini<0) or (dt_ini>=dt_fin) then dt_ini:=0;

        str(dt_ini:10:3,s1);   dtInicial.Text:=s1;
        str(dt_fin:10:3,s1);   dtFinal.Text:=s1;

        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i1:= 1 to h1^.nc do
        begin
          str(i1:3,s2); TiraEspacos(s2);
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
          if n1=1 then
          begin
            CanaisSelecionados1.items.Add(s2);
            CanaisSelecionados1.Checked[i1-1]:=false;
          end
          else
          begin
            CanaisSelecionados2.items.Add(s2);
            CanaisSelecionados2.Checked[i1-1]:=false;
          end;
        end;
      end;
      dispose(h1);
    end;
  end;
  MontarListaCanais:=cont1;
end;

procedure TPrepararCRO_FTR.FormActivate(Sender: TObject);
var  i0,i1:integer;
     s1:string;

begin
  with ParametrosCalculo^ do
  begin
    tipo_entrada:=1;
    tipo_calculo:=401;   { 1:PSD; 2; cross; 3: coerencia ; 4- f_transferencia}

    outfile:=ChangeFileExt(infile1,'');

    infile2:=infile1;
    NomeArquivo1.Text:=infile1;
    NomeArquivo2.Text:=infile2;
    NomeArquivo3.Text:=outfile;

    NoiseFloor:=Noise_Floor;
    str(NoiseFloor:10:3,s1);       EditNoiseFloor.Text:=s1;
    EditNoiseFloor.SelStart:=0;    EditNoiseFloor.SelLength:=10;

    Overlap:=Porc_Overlap;
    str(Overlap:4,s1);             EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;       EditOverlap.SelLength:=4;


    NumPontosFrame.ItemIndex:=npt_calculo-1;
    TipoJanela.ItemIndex:=Tipo_Janela-1;
    TipoEspectro.ItemIndex:=Tipo_Espectro-1;

    CanaisSelecionados1.Clear;
    CanaisSelecionados2.Clear;
    CanaisSelecionados1.Enabled:=MontarListaCanais(1);
    CanaisSelecionados2.Enabled:=MontarListaCanais(2);

    CanaisSelecionados1.Checked[0]:=true;
    CanaisSelecionados2.Checked[0]:=false;


    i0:=0;
    for i1:=1 to CanaisSelecionados1.Items.Count do
      if CanaisSelecionados1.Checked[i1-1] then inc(i0);
    str(i0:4,s1); TiraEspacos(s1);
    TotalCanais1.Caption:=s1;

    i0:=0;
    for i1:=1 to CanaisSelecionados2.Items.Count do
      if CanaisSelecionados2.Checked[i1-1] then inc(i0);
    str(i0:4,s1); TiraEspacos(s1);
    TotalCanais2.Caption:=s1;

  end;
end;

procedure TPrepararCRO_FTR.NomeArquivo1DblClick(Sender: TObject);
var arq1:boolean;
    s1:string;

begin
  Arq1:=(sender as TEdit).name=NomeArquivo1.name;

  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    with ParametrosCalculo^ do
    begin
      if arq1 then
      begin
        infile1:=OpenDialog1.FileName;
        s1:=ExtractFileExt(infile1);
        if length(s1)=0 then infile1:=infile1+'.RSP';
        NomeArquivo1.Text:=infile1;
        CanaisSelecionados1.Clear;
        CanaisSelecionados1.Enabled:=MontarListaCanais(1);
        str(CanaisSelecionados1.Items.Count:4,s1); TiraEspacos(s1);
        TotalCanais1.Caption:=s1;
        NomeArquivo1.Text:=infile1;
      end
      else
      begin
        infile2:=OpenDialog1.FileName;
        s1:=ExtractFileExt(infile2);
        if length(s1)=0 then infile2:=infile2+'.RSP';
        NomeArquivo2.Text:=infile2;
        CanaisSelecionados2.Clear;
        CanaisSelecionados2.Enabled:=MontarListaCanais(2);
        str(CanaisSelecionados2.Items.Count:4,s1); TiraEspacos(s1);
        TotalCanais2.Caption:=s1;
        NomeArquivo2.Text:=infile2;
      end;
    end;
  end;
end;

procedure TPrepararCRO_FTR.NomeArquivo3DblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.CRO';
  if OpenDialog1.Execute then NomeArquivo3.Text:=OpenDialog1.FileName;
end;



procedure TPrepararCRO_FTR.SelTodos1Click(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).name=SelTodos1.name;
  for i1:=1 to CanaisSelecionados1.Items.Count do
     CanaisSelecionados1.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados1.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais1.Caption:=s1;
end;

procedure TPrepararCRO_FTR.SelTodos2Click(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).name=SelTodos2.name;
  for i1:=1 to CanaisSelecionados2.Items.Count do
     CanaisSelecionados2.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados2.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais2.Caption:=s1;
end;


function TPrepararCRO_FTR.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);

  { devo criar o formulario depois }

  ParametrosCalculo^:=reg1^;
  showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;

procedure TPrepararCRO_FTR.ChecaNoise(Sender: TObject);
var s1:string;
    r1:single;
begin
  s1:= EditNoiseFloor.Text;
  if Converte_string_real(s1,r1) then
  begin
    if r1>999 then r1:=999 else if r1<-999 then r1:=-999;
    NoiseFloor:=r1;
    str(NoiseFloor:10:3,s1);          EditNoiseFloor.Text:=s1;
    EditNoiseFloor.SelStart:=0;       EditNoiseFloor.SelLength:=10;
  end;
end;

procedure TPrepararCRO_FTR.ChecaOverlap(Sender: TObject);
var s1:string;
    n1:integer;
begin
  s1:= EditOverlap.Text;
  if Converte_string_inteiro(s1,n1) then
  begin
    if n1>99 then n1:=99 else if n1<0 then n1:=0;
    Overlap:=n1;
    str(Overlap:4,s1);                EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;          EditOverlap.SelLength:=4;
  end;
end;

procedure TPrepararCRO_FTR.EditNoiseFloorKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaNoise(Self);{ cr }
end;

procedure TPrepararCRO_FTR.EditOverlapKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaOverlap(Self);{ cr }
end;

procedure TPrepararCRO_FTR.ChecaInicial(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= DtInicial.Text;
  if Converte_string_Real(s1,n1) then
  begin
    if (n1>=dt_fin) or (n1<0) then n1:=0;
    dt_ini:=n1;
    str(dt_ini:10:3,s1);
    DtInicial.Text:=s1;
    DtInicial.SelStart:=0;
    DtInicial.SelLength:=10;
  end;
end;

procedure TPrepararCRO_FTR.ChecaFinal(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= DtFinal.Text;
  if Converte_string_real(s1,n1) then
  begin
    if n1>(dt0*np0) then n1:=(dt0*np0) else if n1<dt_ini then n1:=dt_ini;
    dt_fin:=n1;
    str(dt_fin:10:3,s1);
    DtFinal.Text:=s1;
    DtFinal.SelStart:=0;
    DtFinal.SelLength:=10;
  end;

end;

procedure TPrepararCRO_FTR.ChecaDtInicial(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaInicial(Self);{ cr }
end;


procedure TPrepararCRO_FTR.ChecaDtfinal(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaFinal(Self);{ cr }

end;

end.
