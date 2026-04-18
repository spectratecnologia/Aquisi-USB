unit Sel_Range_criterio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, OleCtrls, CWUIControlsLib_TLB, Buttons,structure;

type
  TSelCriterio = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox1: TGroupBox;
    AbaixoMinOk: TCheckBox;
    AbaixoMaxOK: TCheckBox;
    AbaixoMedOk: TCheckBox;
    AbaixoVarOK: TCheckBox;
    AbaixoRMSOK: TCheckBox;
    AbaixoCrestOK: TCheckBox;
    AbaixoMin: TCWNumEdit;
    AbaixoMax: TCWNumEdit;
    AbaixoMed: TCWNumEdit;
    AbaixoVar: TCWNumEdit;
    AbaixoRMS: TCWNumEdit;
    AbaixoCrest: TCWNumEdit;
    GroupBox2: TGroupBox;
    AcimaMinOK: TCheckBox;
    AcimaMaxOk: TCheckBox;
    AcimaMedOK: TCheckBox;
    AcimaVarOK: TCheckBox;
    AcimaRMSOK: TCheckBox;
    AcimaCrestOK: TCheckBox;
    AcimaMin: TCWNumEdit;
    AcimaMax: TCWNumEdit;
    AcimaMed: TCWNumEdit;
    AcimaVar: TCWNumEdit;
    AcimaRMS: TCWNumEdit;
    AcimaCrest: TCWNumEdit;
    GroupBox3: TGroupBox;
    LbMin: TLabel;
    LbMax: TLabel;
    LbMed: TLabel;
    LbVar: TLabel;
    LbRMS: TLabel;
    LbCrest: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    CanalSelecionado: TComboBox;
    Label1: TLabel;
    procedure CanalSelecionadoChange(Sender: TObject);
  private
    h1:ptr_file_head;

    procedure atualizar_estatisticas_canal;
  public
    { Public declarations }
     Function PrepararParametros ( NomeArquivo:String;
                                   var abaixo_ok,acima_ok:bool_arr6;
                                   var abaixo_val,acima_val:single_arr6; tot_can,tot_np:integer;
                                   var canal1:integer):TModalResult;
  end;

var
  SelCriterio: TSelCriterio;

implementation

uses file_io, dialogos_uteis;

{$R *.DFM}

procedure TSelCriterio.atualizar_estatisticas_canal;
var i1:integer;
    s1:string;
begin
  i1:= CanalSelecionado.ItemIndex+1;
  with h1^.desc_can[i1] do
  begin
    str(stat[1]:12:3,s1); LbMin.caption:=s1;
    str(stat[2]:12:3,s1); LbMax.caption:=s1;
    str(stat[3]:12:3,s1); LbMed.caption:=s1;
    str(stat[4]:12:3,s1); LbVar.caption:=s1;
    str(stat[5]:12:3,s1); LbRMS.caption:=s1;
    str(stat[6]:12:3,s1); LbCrest.caption:=s1;
  end;
end;

Function TSelCriterio.PrepararParametros ( NomeArquivo:string;
                                           var abaixo_ok,acima_ok:bool_arr6;
                                           var abaixo_val,acima_val:single_arr6; tot_can,tot_np:integer;
                                           var Canal1:integer):TModalResult;
var
  res1:TModalResult;
  fl1:file;
  s0:string;
  tp1:integer;
  err1:integer;
  s1,s2,s3:string;
  i1:integer;

begin
  PrepararParametros:=0;

  s0:=NomeArquivo;
  NomeArquivo:=ChangeFileExt(NomeArquivo,'.STA');

  if not reset_file(fl1,NomeArquivo,false) then
  begin
    Mensagem_Erro(400,'Calcular Estatísticas antes de Selecionar Critério.','');
    exit;
  end;

  new(h1);
  err1:=0;
  if not ler_header(true,1,fl1,h1,NomeArquivo,tp1) then err1:=1;

  if err1=0 then
  begin
    if (h1^.nc<>tot_can) then err1:=2;
//    if (h1^.np<>tot_np) then err1:=3;
  end;

  close_file(fl1);
  if err1>0 then
  begin
    case err1 of
      1:Mensagem_Erro(400,'Erro Lendo Cabeçalho das Estatísticas.','');
      2:Mensagem_Erro(400,'Total de Canais do Arquivo de Estatisticas','Diferente do Arquivo no Tempo.');
      3:Mensagem_Erro(400,'Total de Pontos do Arquivo de Estatisticas','Diferente do Arquivo no Tempo.');
    end;
    dispose(h1);
    exit;
  end;

  CanalSelecionado.Clear;
  str(h1^.nc:3,s1); TiraEspacos(s1);
  for i1:= 1 to h1^.nc do
  begin
    str(i1:3,s2); TiraEspacos(s2);
    s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
    s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
    CanalSelecionado.items.Add(s2);
  end;
  CanalSelecionado.ItemIndex:=0;

  AbaixoMinOk.Checked  :=abaixo_ok[1];
  AbaixoMaxOk.Checked  :=abaixo_ok[2];
  AbaixoMedOk.Checked  :=abaixo_ok[3];
  AbaixoVarOk.Checked  :=abaixo_ok[4];
  AbaixoRMSOk.Checked  :=abaixo_ok[5];
  AbaixoCrestOk.Checked:=abaixo_ok[6];

  AbaixoMin.Value  :=abaixo_val[1];
  AbaixoMax.Value  :=abaixo_val[2];
  AbaixoMed.Value  :=abaixo_val[3];
  AbaixoVar.Value  :=abaixo_val[4];
  AbaixoRMS.Value  :=abaixo_val[5];
  AbaixoCrest.Value:=abaixo_val[6];

  AcimaMinOk.Checked  :=Acima_ok[1];
  AcimaMaxOk.Checked  :=Acima_ok[2];
  AcimaMedOk.Checked  :=Acima_ok[3];
  AcimaVarOk.Checked  :=Acima_ok[4];
  AcimaRMSOk.Checked  :=Acima_ok[5];
  AcimaCrestOk.Checked:=Acima_ok[6];

  AcimaMin.value  :=Acima_val[1];
  AcimaMax.value  :=Acima_val[2];
  AcimaMed.value  :=Acima_val[3];
  AcimaVar.value  :=Acima_val[4];
  AcimaRMS.value  :=Acima_val[5];
  AcimaCrest.value:=Acima_val[6];

  Atualizar_Estatisticas_Canal;

  showmodal;
  res1:=ModalResult;

  if res1=MrOk then
  begin
    Abaixo_ok[1]:=AbaixoMinOk.Checked;
    Abaixo_ok[2]:=AbaixoMaxOk.Checked;
    Abaixo_ok[3]:=AbaixoMedOk.Checked;
    Abaixo_ok[4]:=AbaixoVarOk.Checked;
    Abaixo_ok[5]:=AbaixoRMSOk.Checked;
    Abaixo_ok[6]:=AbaixoCrestOk.Checked;

    Abaixo_val[1]:=AbaixoMin.Value  ;
    Abaixo_val[2]:=AbaixoMax.Value  ;
    Abaixo_val[3]:=AbaixoMed.Value  ;
    Abaixo_val[4]:=AbaixoVar.Value  ;
    Abaixo_val[5]:=AbaixoRMS.Value  ;
    Abaixo_val[6]:=AbaixoCrest.Value;

    Acima_ok[1]:=AcimaMinOk.Checked  ;
    Acima_ok[2]:=AcimaMaxOk.Checked  ;
    Acima_ok[3]:=AcimaMedOk.Checked  ;
    Acima_ok[4]:=AcimaVarOk.Checked  ;
    Acima_ok[5]:=AcimaRMSOk.Checked  ;
    Acima_ok[6]:=AcimaCrestOk.Checked;

    Acima_val[1]:=AcimaMin.value  ;
    Acima_val[2]:=AcimaMax.value  ;
    Acima_val[3]:=AcimaMed.value  ;
    Acima_val[4]:=AcimaVar.value  ;
    Acima_val[5]:=AcimaRMS.value  ;
    Acima_val[6]:=AcimaCrest.value;

    Canal1:=CanalSelecionado.ItemIndex+1;

  end;
  PrepararParametros:=res1;

  dispose(h1);
end;


procedure TSelCriterio.CanalSelecionadoChange(Sender: TObject);
begin
  Atualizar_Estatisticas_Canal;
end;

end.
