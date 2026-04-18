unit RPC_Calcular_FRF;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, RealEdit, FileCtrl;

type
  TRPC_CalcularFRF = class(TForm)
    Label1: TLabel;
    NomeAD: TEdit;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    Label13: TLabel;
    NomeDA: TEdit;
    BtnFile: TSpeedButton;
    Label9: TLabel;
    Label10: TLabel;
    LbFRF: TLabel;
    NomeFRF: TEdit;
    OpenDialog1: TOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BtnFileClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);


  private
    DA_fname:string;
    FRF_fname:string;
    da_nc:integer;
    da_freq:single;

    procedure preparar_campos;
    procedure preparar_Janela;

    function Verificar_arquivos:boolean;
  public

    function executar():boolean;

  end;

var
  RPC_CalcularFRF: TRPC_CalcularFRF;

implementation

uses structure, Rotinas_Uteis, dialogos_uteis, Rack_basicas,
  HBM_Constantes, Mensagem_erro, file_io, RPC_Janela_display, RPC_calculo;

{$R *.DFM}

//**************************************************************************************************
procedure TRPC_CalcularFRF.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=100;
end;


//**************************************************************************************************
procedure TRPC_CalcularFRF.preparar_campos;
var nm1:string;
begin
    nm1:= DA_Fname;
    Limitar_descricao(80,nm1);
    NomeDA.Text:=nm1;
end;

//**************************************************************************************************
procedure TRPC_CalcularFRF.preparar_Janela;
var s1:string;
    i1:integer;
begin
  DA_fname:='';
  FRF_fname:='';

  NomeAD.Text:='';
  NomeDA.Text:='';

  s1:=ExtractFileName(conf_system^.fName);
  NomeAD.Text:=ChangeFileExt(s1,'');

  Preparar_Campos;
end;

//**************************************************************************************************
procedure TRPC_CalcularFRF.FormActivate(Sender: TObject);
begin
  NomeAD.SetFocus;
end;

//**************************************************************************************************
function TRPC_CalcularFRF.Executar():boolean;
var i1:integer;
    s1,AD_Fname:string;
begin
  preparar_janela;

  ShowModal;

  if ModalResult=MrOk then
  begin
    if (ModalResult=MrOk) then
    begin
      AD_Fname:=conf_system^.fName;
      if conf_system^.dirTeste<>'' then AD_Fname:=conf_system^.dirTeste+'\'+AD_Fname;
      if conf_system^.dirTeste<>'' then FRF_Fname:=conf_system^.dirTeste+'\'+FRF_Fname;
      RPCCalculo.Calcular_transf_function (0,DA_Fname,AD_Fname,FRF_Fname);
    end;
  end;
  Executar:= (ModalResult=MrOk);
end;

//**************************************************************************************************
function TRPC_CalcularFRF.Verificar_arquivos: boolean;
var
  bool1:boolean;
  s1,s2:string;
  fh:file;
  i1,tip1:integer;
    hd1:ptr_file_head;
begin
  bool1:=false;
  s1:=ExtractFileName(NomeAD.text);
  s1:= ChangeFileExt(s1,'');
  conf_system^.fName :=s1;

  tiraEspacos(s1);
  if (length(s1)=0) then mensagemErro.executar(3601,'Não foi definido Arquivo de Resposta (A/D)','Favor Verificar!')
  else
  begin
    new(hd1);

    for i1 := 1 to da_nc do
    begin
      str(i1:2,s2); if (i1<10) then s2[1]:='0';
      s1:=conf_system^.fName+s2+'.RSP';
      if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+ s1;
      bool1:=false;
      if reset_file(fh,s1,true) then
      begin
        if  ler_header (true, 1, fh, hd1, s1, tip1) then
        begin
          if (hd1^.nc<>da_nc) or (hd1^.freq_amo<>da_freq) then
            mensagemErro.executar(3701,'Arq: '+s1, 'Imcompativel com o Drive. Favor verificar!')
          else bool1:=true;
        end;
        close_file(fh);
      end;
      if not bool1 then break;
    end;
    dispose(hd1);
  end;

  if bool1  then
  begin
    bool1:=false;
    s1 := ExtractFileName(NomeFRF.text);
    s1 := ChangeFileExt(s1,'');
    tiraEspacos(s1);
    if (length(s1)=0) then mensagemErro.executar(3601,'Não foi definido o Nome da FRF.','Favor Verificar!!!')
    else
    begin
      s1:=ExtractFileName(NomeFRF.text);
      s1:=ChangeFileExt(s1,'');
      FRF_fname:= s1;
      tiraEspacos(s1);
      if (length(s1)=0) then mensagemErro.executar(3601,'Não foi definido Arquivo da Função de Transferencia (FRF)','Favor Verificar!')
      else
      begin
        s1:= FRF_fname+'.FRF';
        if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+ s1;
        if rewrite_file(fh,s1,true) then
        begin
          close_file(fh);
          erase_file(s1);
          bool1:=true;
        end;
      end;
    end;
  end;

  Verificar_arquivos:=bool1;
end;

//**************************************************************************************************
procedure TRPC_CalcularFRF.BtnOKClick(Sender: TObject);
begin
  if not Verificar_arquivos then ModalResult:=Mrnone;

end;

//**************************************************************************************************
procedure TRPC_CalcularFRF.BtnFileClick(Sender: TObject);
var nm1,s1:string;
    fh:file;
    hd1:ptr_file_head;
    tip1,err1:integer;
begin
  Opendialog1.FileName:='*.dri';
  if Opendialog1.Execute() then
  begin
    nm1:= Opendialog1.FileName;
    if reset_file(fh,nm1,true) then
    begin
      new(hd1);
      if  ler_header (true, 1, fh, hd1, nm1, tip1) then
      begin
        da_nc:=hd1^.nc;
        da_freq:=hd1^.freq_amo;
        DA_fname:=nm1;
        nm1:=ExtractFilePath(nm1);
        setlength(nm1,length(nm1)-1);
        conf_system^.dirTeste:=nm1;
      end;
      dispose(hd1);
      close_file(fh);
    end;
  end;

  Preparar_Campos;
end;



end.
