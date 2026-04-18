unit Preparar_ASD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Mask, OleCtrls, Buttons,structure,
  checklst;

type
  TPrepararASD = class(TForm)
    NomeArquivo1: TEdit;
    NomeArquivo2: TEdit;
    NumPontosFrame: TComboBox;
    TipoJanela: TComboBox;
    TipoEspectro: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    label6: TLabel;
    CanaisSelecionados: TCheckListBox;
    Label3: TLabel;
    SelecionarTodosCanais: TButton;
    Button1: TButton;
    TotalCanais: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DtInicial: TEdit;
    DtFinal: TEdit;
    Label9: TLabel;
    EditNoiseFloor: TEdit;
    Label10: TLabel;
    EditOverlap: TEdit;
    AbrirJanela: TCheckBox;
    SpeedButton1: TSpeedButton;
    procedure ChecaArquivo;
    procedure SelecArquivo(Sender: TObject);
    procedure NomeArquivo2DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SelecionarTodosCanaisClick(Sender: TObject);
    procedure CanaisSelecionadosClickCheck(Sender: TObject);

    procedure ChecaNoise(Sender: TObject);
    procedure ChecaOverlap(Sender: TObject);
    procedure ChecaDtInicial(Sender: TObject; var Key: Char);
    procedure EditNoiseFloorKeyPress(Sender: TObject; var Key: Char);
    procedure EditOverlapKeyPress(Sender: TObject; var Key: Char);
    procedure ChecaInicial(Sender: TObject);
    procedure ChecaFinal(Sender: TObject);
    procedure ChecaDtfinal(Sender: TObject; var Key: Char);

  private
    Overlap:integer;
    NoiseFloor:single;
    dt0,dt_ini,dt_fin:single;
    np0:integer;

    function  MontarListaCanais:boolean;
    procedure PrepararJanela;
  public
    { Public declarations }

    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;


  end;

var
  PrepararASD: TPrepararASD;

implementation

uses file_io,dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}

function TPrepararASD.MontarListaCanais:boolean;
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
      cont1:=ler_header(true,1,fl1,h1,infile1,tp1);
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
          CanaisSelecionados.items.Add(s2);
          CanaisSelecionados.Checked[i1-1]:= (tot_sel1=0);
        end;

        if tot_sel1>0 then
        begin
          for i1:=1 to tot_sel1 do
            CanaisSelecionados.Checked[can_sel1[i1]-1]:=true;
        end;

      end;
      dispose(h1);
    end;
  end;
  MontarListaCanais:=cont1;
end;


procedure TPrepararASD.ChecaArquivo;
var fl1:file;
    h1:ptr_file_head;
    tipo1:integer;
    s1:string;

begin
  new(h1);
  with ParametrosCalculo^ do
  begin
    outfile:=ChangeFileExt(infile1,'');
    NumPontosFrame.Enabled:=true;
    EditOverlap.Enabled:=true;
  end;
  dispose(h1);
end;

procedure TPrepararASD.SelecArquivo(Sender: TObject);
var s1:string;

begin
  s1:= ExtractFileExt(NomeArquivo1.Text);
  if (length(s1)=0) then s1:='*.RSP' else s1:='*'+s1;
  OpenDialog1.FileName:=s1;
  if OpenDialog1.Execute then
  begin
    ParametrosCalculo.infile1:=OpenDialog1.FileName;
    checaArquivo;
    NumPontosFrame.ItemIndex:=ParametrosCalculo.npt_calculo-1;
    Overlap:=ParametrosCalculo.Porc_Overlap;

    NomeArquivo1.Text:=ParametrosCalculo.infile1;
    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;
  end;
end;


procedure TPrepararASD.NomeArquivo2DblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.ASD';
  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivo2.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];
end;




procedure TPrepararASD.PrepararJanela;
var  s1:string;

begin
  with ParametrosCalculo^ do
  begin
    tipo_calculo:=401;   { 1:PSD; 2; cross; 3: coerencia }

    ChecaArquivo;

    NomeArquivo1.Text:=infile1;
    NomeArquivo2.Text:=outfile;

    NoiseFloor:=Noise_Floor;
    str(NoiseFloor:10:3,s1);      EditNoiseFloor.Text:=s1;
    EditNoiseFloor.SelStart:=0;   EditNoiseFloor.SelLength:=10;

    Overlap:=Porc_Overlap;
    str(Overlap:4,s1);            EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;      EditOverlap.SelLength:=4;


    NumPontosFrame.ItemIndex:=npt_calculo-1;
    TipoJanela.ItemIndex:=Tipo_Janela-1;
    TipoEspectro.ItemIndex:=Tipo_Espectro-1;

    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;

    AbrirJanela.Checked:=AbreGrafico;

  end;
end;

procedure TPrepararASD.BitBtn1Click(Sender: TObject);
var  i1:integer;
     fl1:file;
     h1:ptr_file_head;
     tp1:integer;
     bool1:boolean;
     s1:string;

begin
  with ParametrosCalculo^ do
  begin
    ModalResult:=0;        { mudo por default }

    s1:= ExtractFileExt(NomeArquivo1.Text);
    if (length(s1)=0) then infile1:=ChangeFileExt(NomeArquivo1.Text,'.RSP')
    else infile1:= NomeArquivo1.Text;

    if not reset_file(fl1,infile1,true) then exit;

    new(h1);
    bool1:=ler_header(true,1,fl1,h1,infile1,tp1);
    close_file(fl1);

    if bool1 then
    begin
      if h1^.np<1024 then
      begin
        mensagem_erro(300,infile1,'Total de pontos do arquivo insuficiente p/ Calculo.');
        bool1:=false;
      end
      else
      begin
        if h1^.np < pt_calc_freq[NumPontosFrame.ItemIndex+1] then
        begin
          mensagem_erro(300,infile1,'Total p/Calculo maior que total de pontos do arquivo.');

          for i1:=4 downto 1 do
            if h1^.np>pt_calc_freq[i1] then
            begin
              NumPontosFrame.ItemIndex:=i1-1;
              break;
            end;
          bool1:=false;
        end;
      end;
    end;

    pt_ini:=round(dt_ini/h1^.dt);
    pt_fin:=round(dt_fin/h1^.dt);

    dispose(h1);
    if not bool1 then exit;

    outfile:=ChangeFileExt(NomeArquivo2.Text,'.ASD');

    if not rewrite_file(fl1,outfile,true) then exit;
    close_file(fl1);
    erase_file(outfile);

    tipo_calculo:=401;   { 1:PSD; 2; cross; 3: coerencia }
    Tipo_Espectro:=TipoEspectro.ItemIndex+1;
    Porc_Overlap:=Overlap;
    Tipo_Janela:=TipoJanela.ItemIndex+1;
    npt_calculo:=NumPontosFrame.ItemIndex+1;
    noise_floor:=NoiseFloor;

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

    ModalResult:=mrOk;
  end;
end;

procedure TPrepararASD.SelecionarTodosCanaisClick(Sender: TObject);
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

procedure TPrepararASD.CanaisSelecionadosClickCheck(Sender: TObject);
var s1:string;
    i0,i1:integer;
begin
  i0:=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
    if CanaisSelecionados.Checked[i1-1] then inc(i0);
  str(i0:4,s1); TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;


function TPrepararASD.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    bool1:boolean;
begin
  new(ParametrosCalculo);

  { devo criar o formulario depois }

  ParametrosCalculo^:=reg1^;

  PrepararJanela;

  bool1:= not ParametrosCalculo^.TodoDiretorio;

  Label1.enabled:=bool1;
  Label2.enabled:=bool1;
  Label3.enabled:=bool1;
  NomeArquivo1.enabled:=bool1;
  NomeArquivo2.enabled:=bool1;
  CanaisSelecionados.visible:=bool1;
  SpeedButton1.enabled:=bool1;
  AbrirJanela.Visible:=bool1;


  // if ParametrosCalculo^.TodoDiretorio then ModalResult:=MrOk else
  showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;

procedure TPrepararASD.ChecaNoise(Sender: TObject);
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

procedure TPrepararASD.ChecaOverlap(Sender: TObject);
var s1:string;
    n1:integer;
begin
  s1:= EditOverlap.Text;
  if Converte_string_inteiro(s1,n1) then
  begin
    if n1>99 then n1:=99 else if n1<0 then n1:=0;
    Overlap:=n1;
    str(Overlap:4,s1);              EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;        EditOverlap.SelLength:=4;
  end;
end;

procedure TPrepararASD.EditNoiseFloorKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaNoise(Self);{ cr }
end;

procedure TPrepararASD.EditOverlapKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaOverlap(Self);{ cr }
end;

procedure TPrepararASD.ChecaInicial(Sender: TObject);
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

procedure TPrepararASD.ChecaFinal(Sender: TObject);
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

procedure TPrepararASD.ChecaDtInicial(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaInicial(Self);{ cr }
end;


procedure TPrepararASD.ChecaDtfinal(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaFinal(Self);{ cr }

end;

end.
