unit Preparar_Teste;
//**************************************************************************************************
// Altera os valores pertinentes da Conf_system

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl, ExtCtrls, RealEdit;

type
  TPrepararTeste = class(TForm)
    Label1: TLabel;
    NomeArq: TEdit;
    DirListBox: TDirectoryListBox;
    Label2: TLabel;
    Descricao: TMemo;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    DriveComboBox1: TDriveComboBox;
    EditDuracao: TSEdit;
    EditFAmost: TSEdit;
    procedure BtnOKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DriveComboBox1Change(Sender: TObject);
    procedure FormActivate(Sender: TObject);

  private
    function Preparar_Janela:boolean;

  public
    function executar:boolean;

  end;

var
  PrepararTeste: TPrepararTeste;

implementation

uses structure_reduzido, Rotinas_Uteis, dialogos_uteis, IO_BAS, Mensagem_erro, UGlobais;

{$R *.DFM}

procedure TPrepararTeste.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=100;
end;


procedure TPrepararTeste.FormActivate(Sender: TObject);
begin
  NomeArq.SetFocus;
end;


function TPrepararTeste.Preparar_Janela:boolean;
var i1:integer;
    s1:string;
begin
  if (ContaCanaisAtivos()=0) then mensagemErro.executar( 2200,'Não Foi selecionado nenhum canal para Teste','Favor Verificar!')
  else
  begin

//    Total_Canais_Ativos:=4;

    EditFAmost.Minimum := MIN_FREQ_AMOSTRAGEM;
    EditFAmost.Maximum := MAX_FREQ_AMOSTRAGEM/ContaCanaisAtivos(); // Total_Canais_Ativos;
    EditFAmost.Value   := conf_system^.freq_amost;

    EditDuracao.Value  := conf_system^.dur_teste;

    s1:=ExtractFileName(conf_system^.fName);
    NomeArq.Text:=ChangeFileExt(s1,'');

    for i1:=1 to 10 do Descricao.lines[i1-1]:=conf_system^.descricao[i1];

  end;
  Preparar_Janela:=(ContaCanaisAtivos()>0); // (Total_Canais_Ativos>0);
end;


function TPrepararTeste.Executar:boolean;
var i1:integer;
    s1:string;
    fl1:file;
begin
  executar:=false;

  if not Preparar_Janela then exit;

  ShowModal;

  if ModalResult=MrOk then
  begin
    conf_system^.freq_amost := EditFAmost.Value;
    conf_system^.dur_teste  := EditDuracao.Value;
    for i1:=1 to 10 do conf_system^.descricao[i1]:=Descricao.Lines[i1-1];

    s1:=ExtractFileName(NomeArq.text);
    conf_system^.fName:= ChangeFileExt(s1,'')+'.RSP';
    conf_system^.dirTeste:=DirListBox.Directory;
    s1:=conf_system^.dirTeste;
    setcurrentdirectory(PChar(s1));
    if rewrite_file(fl1,conf_system^.fName,true) then
    begin
      close_file(fl1);
      erase_file(conf_system^.fName);
    end
    else

  end;
  Executar:= (ModalResult=MrOk);
end;


procedure TPrepararTeste.BtnOKClick(Sender: TObject);
var s1:string;
    fl1:file;
begin
  s1:= NomeArq.Text;  TiraEspacos(s1);

  if Length(s1)=0 then MensagemErro.executar(1300,'Nome de Arquivo Invalido.','')
  else
  begin
    conf_system^.fName:= ChangeFileExt(s1,'')+'.RSP';
    conf_system^.dirTeste:=DirListBox.Directory;
    s1:=conf_system^.dirTeste;
    setcurrentdirectory(PChar(s1));
    s1:=ExtractFileName(NomeArq.text);
    if rewrite_file(fl1,s1,true) then
    begin
      close_file(fl1);
      erase_file(conf_system^.fName);
      ModalResult:=MrOk;
    end;
  end;
end;


procedure TPrepararTeste.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

end.
