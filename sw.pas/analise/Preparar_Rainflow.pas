unit Preparar_Rainflow;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst, Buttons,structure, Grids, OleCtrls;

type
  TPrepararRainflow = class(TForm)
    Label1: TLabel;
    LabelArqEstat: TLabel;
    Label3: TLabel;
    TotalCanais: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    CanaisSelecionados: TCheckListBox;
    SelecionarTodosCanais: TButton;
    BtnDesmarcar: TButton;
    OpenDialog1: TOpenDialog;
    procedure SelecionarCanaisClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure NomeArquivoTempoChange(Sender: TObject);
    procedure NomeArquivoSaidaChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    function MontarListaCanais:boolean;
  public
    { Public declarations }
    ParametrosCalculo:ptr_param_calculo;

    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararRainflow: TPrepararRainflow;

implementation

uses dialogos_uteis, file_io, conf_f_escala_bandas;

{$R *.DFM}


function TPrepararRainflow.MontarListaCanais:boolean;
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
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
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
      dispose(h1);
    end;
  end;
  MontarListaCanais:=cont1;
end;



procedure TPrepararRainflow.FormActivate(Sender: TObject);
var s1:string;

begin
  with ParametrosCalculo^ do
  begin
    outfile:=ChangeFileExt(infile1,'');

    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;

    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;
  end;
end;



procedure TPrepararRainflow.NomeArquivoTempoChange(Sender: TObject);
var s1:string;
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    with ParametrosCalculo^ do
    begin
      infile1:=OpenDialog1.FileName;
      s1:=extractFileExt(infile1);
      if length(s1)=0 then infile1:=infile1+'.RSP';
      NomeArquivoTempo.Text:=infile1;
    end;
    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;
  end;

end;

procedure TPrepararRainflow.NomeArquivoSaidaChange(Sender: TObject);
begin
  OpenDialog1.FileName:='*.RNF';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];

end;

procedure TPrepararRainflow.BitBtn1Click(Sender: TObject);
var  p1:array [0..255] of char;
     p2:pChar;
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
    outfile:=NomeArquivoSaida.Text;

    infile1:=ChangeFileExt(infile1,'.RSP');
    outfile:=ChangeFileExt(outfile,'.RNF');

    if not reset_file(fl1,infile1,true) then exit;

    new(h1);
    bool1:=ler_header(true,0,fl1,h1,infile1,tp1);
    close_file(fl1);

    pt_ini:=0;
    pt_fin:=h1^.np;

    dispose(h1);
    if not bool1 then exit;

    if not rewrite_file(fl1,outfile,true) then exit;
    close_file(fl1);
    erase_file(outfile);

    tot_sel1:=0;
    tot_sel2:=0;
    for i1:=1 to CanaisSelecionados.Items.Count do
      if CanaisSelecionados.Checked[i1-1] then
      begin
        inc(tot_sel1);
        can_sel1[tot_sel1]:=i1;
      end;
    all_file1:=true;

    if tot_sel1=0 then ModalResult:=MrCancel else ModalResult:=mrOk;
  end;

end;



procedure TPrepararRainflow.SelecionarCanaisClick(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).tag=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
     CanaisSelecionados.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais.Caption:=s1;

end;

function TPrepararRainflow.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    pt1:TPoint;
begin
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;

  { devo criar o formulario depois }

  showmodal;

  m1 := ModalResult;
  if m1=MrOk then
  begin
    pt1.x:=top;   pt1.y:=left;  pt1:= clientToScreen(pt1);
    reg1^.Mult_Rainflow:=false;

    m1:=ConfigurarFEscalaBandas.DefinirParametros(ParametrosCalculo);
    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }
end;

end.
