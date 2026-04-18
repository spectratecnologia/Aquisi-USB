unit Preparar_Teste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, FileCtrl, Buttons;

type
  TPrepararTeste = class(TForm)
    Label1: TLabel;
    NomeArq: TEdit;
    DirListBox: TDirectoryListBox;
    Label2: TLabel;
    Descricao: TMemo;
    Label3: TLabel;
    Label4: TLabel;
    EditDuracao: TEdit;
    Label5: TLabel;
    PtFrame: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    EditFAmost: TEdit;
    Label8: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DriveComboBox1: TDriveComboBox;
    Reamostrar: TCheckBox;
    procedure RealKeyPress(Sender: TObject; var Key: Char);
    procedure ChecarFAmost(Sender: TObject);
    procedure ChecarDuracao(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DriveComboBox1Change(Sender: TObject);
    procedure ReamostrarClick(Sender: TObject);


  private

    freq_amo,duracao,max_freq:single;

    procedure Checa_FAmostragem(r1:single);
    procedure Checa_Duracao;

  public

    function executar:boolean;


  end;

var
  PrepararTeste: TPrepararTeste;

implementation

uses structure, Rotinas_Uteis, dialogos_uteis, Rack_basicas,
  HBM_Constantes;

{$R *.DFM}

//**************************************************************************************************
//
function TPrepararTeste.Executar:boolean;
var i1,tot1:integer;
    s1,s2:string;
begin

  freq_amo:=conf_system^.freq_amost;
  
  Duracao:=conf_system^.dur_teste;

  tot1:=0;
  for i1:=1 to Total_Canais_Detectados do
    if conf_system^.canais_ad[i1].ativo then inc(tot1);

  if tot1>0 then
  begin
    max_freq:=MAX_FREQ_AMOSTRAGEM/tot1;
    if freq_Amo>max_freq then Freq_amo:=trunc(max_freq);
  end
  else max_freq:=MAX_FREQ_AMOSTRAGEM;

  Checa_FAmostragem(freq_amo);

  s1:=ExtractFileName(conf_system^.fName);
  NomeArq.Text:=ChangeFileExt(s1,'');

  for i1:=1 to 10 do Descricao.lines[i1-1]:=conf_system^.descricao[i1];

  PtFrame.ItemIndex:=conf_system^.npt_frame-1;
  str(freq_amo:10:3,s1);    EditFAmost.Text:=s1;
  str(duracao:10:3,s1);     EditDuracao.Text:=s1;

  if Aquisicao_Spectra then conf_system^.Reamostrar_Arq:=false;
  Reamostrar.Checked:=conf_system^.Reamostrar_Arq;
  Reamostrar.Visible:=not Aquisicao_Spectra;

  ShowModal;

  if ModalResult=MrOk then
  begin
    conf_system^.freq_amost:=freq_amo;
    conf_system^.dur_teste:=duracao;
    conf_system^.npt_frame:=PtFrame.ItemIndex+1;
    for i1:=1 to 10 do conf_system^.descricao[i1]:=Descricao.Lines[i1-1];

    s1:=ExtractFileName(NomeArq.text);
    conf_system^.fName:= ChangeFileExt(s1,'')+'.RSP';
    conf_system^.dirTeste:=DirListBox.Directory;
    conf_system^.Reamostrar_Arq:=Reamostrar.Checked;
  end;

  Executar:= (ModalResult=MrOk);
end;

//**************************************************************************************************
//
procedure TPrepararTeste.Checa_FAmostragem(r1:single);
var i1:integer;
    s1:string;
    r2:double;
begin
  if r1>MAX_FREQ then r1:=MAX_FREQ
  else if r1<MIN_FREQ_AMOSTRAGEM then r1:=MIN_FREQ_AMOSTRAGEM;

  if (not Aquisicao_Spectra) and (not Reamostrar.Checked) then // recalcular Freq. de Amostragem
  begin
    for i1:=1 to TOT_SAMPLE_RATE do
      if r1<=VALID_SAMPLE_RATE[i1] then
      begin
        r1:=VALID_SAMPLE_RATE[i1];
        break;
      end;
  end;

  freq_amo:=r1;
  str(freq_amo:10:3,s1);
  EditFAmost.Text:=s1;
  EditFAmost.SelStart:=0;
  EditFamost.SelLength:=10;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.Checa_Duracao;
var s1:string;
    r1:single;
begin
  s1:= EditDuracao.Text;
  if Converte_string_real(s1,r1) then
  begin
    if r1>500000 then r1:=500000
    else if r1<0 then r1:=0;
    duracao:=r1;
    str(duracao:10:3,s1);
    EditDuracao.Text:=s1;
    EditDuracao.SelStart:=0;
    EditDuracao.SelLength:=10;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.ChecarFAmost(Sender: TObject);
var r1:single;
    s1:string;
begin
  s1:= EditFAmost.Text;
  if Converte_string_real(s1,r1) then Checa_FAmostragem(r1);
end;

//**************************************************************************************************
//
procedure TPrepararTeste.RealKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.'])) and (ord(key)>31) then key:=#0
  else
    if ord(key)=13 then  //  cr
    begin
      if (Sender as TEdit).tag = 1 then ChecarFAmost(self) //Checa_FAmostragem
      else  Checa_duracao;
    end;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.ChecarDuracao(Sender: TObject);
begin
  Checa_Duracao;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.BitBtn1Click(Sender: TObject);
var s1:string;
    err1:integer;

begin
  s1:= NomeArq.Text;  TiraEspacos(s1);

  err1:=0;
  if s1='' then err1:=1;

  if err1>0 then
  begin
    case err1 of
      1: Mensagem_erro(1300,'Nome de Arquivo Invalido.','');
    end;
  end
  else
    ModalResult:=MrOk;

end;

//**************************************************************************************************
//
procedure TPrepararTeste.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=100;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.FormActivate(Sender: TObject);
begin
  NomeArq.SetFocus;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

//**************************************************************************************************
//
procedure TPrepararTeste.ReamostrarClick(Sender: TObject);
begin
  Checa_FAmostragem(freq_amo);
end;

end.
