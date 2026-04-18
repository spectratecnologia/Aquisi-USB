unit io_bas;
{$I-}

interface

uses Dialogs;


function  rewrite_file(var fl1:file; fname:string; echo1:boolean):boolean;
function  reset_file(var fl1:file; fname:string; echo1:boolean):boolean;
procedure close_file(var fl1:file);

function  erase_file  (fname:string):boolean;
function  rename_file (fname1,fname2:string):boolean;
function  seek_file(var fl1:file;lpos:longint;fname:string;echo1:boolean):boolean;
function  close_open_file(var fl1:file; fname:string):boolean;


implementation

uses Mensagem_Erro, Dialogos_Uteis,Graphics,SysUtils;

var Total_arquivos_Abertos:integer;


//*****************************************************************************************
//*****************************************************************************************
procedure close_file(var fl1:file);
var ior:integer;
begin
//  watch_dog_low;
  CloseFile(fl1);
  ior:=ioresult; { desprezo ioresult }
  if (ior=0) then dec(total_arquivos_abertos);
end;

//*****************************************************************************************
//*****************************************************************************************
function rewrite_file(var fl1:file; fname:string; echo1:boolean):boolean;
var ior:integer;
    s1:string;
begin
//  watch_dog_low;
  rewrite_file:=false;
  s1:=ChangeFileExt(fname,'');
  if (s1='') or (s1=' ') or (length(s1)=0) then
  begin
    if echo1 then MensagemErro.Executar(100,'Nome do Arquivo não foi definido','');
  end
  else
  begin
    assignFile(fl1,fname);
    reset(fl1,1);
    if (ioresult=0) then
    begin
      Close_File(fl1);
      if echo1 then
        if confirmar_acao(0,fname+' existe.','','Sobrescreve o arquivo existente?')<>2 then exit
        else inc(total_arquivos_abertos);      {## restauro o dec(total) feito pelo Close_file}
    end;

  //  watch_dog_low;

    rewrite(fl1,1);              ior:=ioresult;
    if (ior<>0) and echo1 then MensagemErro.Executar(ior,'Erro Acessando Arquivo: "'+fname+'"','');
    rewrite_file:= (ior=0);
    if ior=0 then inc(total_arquivos_abertos);
  end;
end;

//*****************************************************************************************
//*****************************************************************************************
function reset_file(var fl1:file; fname:string; echo1:boolean):boolean;
var
  ior:integer;
  s1:string;
begin
//  watch_dog_low;
  s1:=ChangeFileExt(fname,'');
  if (s1='') or (s1=' ') or (length(s1)=0) then
  begin
    if echo1 then MensagemErro.Executar(100,'Nome do Arquivo não foi definido','');
    reset_file:= false;
  end
  else
  begin
    assignFile(fl1,fname);
    reset(fl1,1);                ior:=ioresult;
    if (ior<>0) and echo1 then MensagemErro.Executar(ior,'Erro Abrindo Arquivo: "'+ fname+'"','');
    reset_file:= (ior=0);
    if ior=0 then inc(total_arquivos_abertos);
  end;
//  watch_dog_low;

end;

//*****************************************************************************************
//*****************************************************************************************
function erase_file(fname:string):boolean;
var fl1:file;
begin
//  watch_dog_low;
  assignFile(fl1,fname);
  erase(fl1);
  erase_file:= (ioresult=0);
end;

//*****************************************************************************************
//*****************************************************************************************
function rename_file(fname1,fname2:string):boolean;
var fl1:file;
begin
//  watch_dog_low;
  assign(fl1,fname1);
  rename(fl1,fname2);
  rename_file:=ioresult=0;
end;

//*****************************************************************************************
//*****************************************************************************************
function seek_file(var fl1:file;lpos:longint;fname:string;echo1:boolean):boolean;
var ior:integer;
begin
  seek(fl1,lpos);  ior:=ioresult;
  if (ior<>0) and echo1 then mensagemErro.executar(ior,fname,'');
  seek_file:=(ior=0);
end;

//*****************************************************************************************
//*****************************************************************************************
function close_open_file(var fl1:file; fname:string):boolean;
var ior:integer;
begin
  close(fl1);     ior:=ioresult;
  if (ior=0) then
  begin
    reset(fl1,1); ior:=ioresult;
  end;
  if ior<>0 then MensagemErro.Executar(ior,fname,'');
  close_open_file:=(ior=0);
end;

begin
   total_arquivos_abertos:=0;
end.
