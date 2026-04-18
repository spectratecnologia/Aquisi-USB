unit Remover_Arquivos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, OleCtrls, structure;

type
  TRemoverArquivos = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    PtInicial: TEdit;
    PtFinal: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure PtFinalKeyPress(Sender: TObject; var Key: Char);
  private
  public
    function executar(var ini1,fin1:integer):boolean;
  end;

var
  RemoverArquivos: TRemoverArquivos;

implementation

uses dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}





function TRemoverArquivos.executar(var ini1,fin1:integer):boolean;
var s1:string;

begin
  executar:=false;
  str(ini1:3,s1);   PtInicial.text:=s1;
  str(fin1:3,s1);   PtFinal.Text:=s1;

  ShowModal;

  if ModalResult=MrOk then
  begin
   if Converte_string_inteiro( PtInicial.text,ini1) then
     if Converte_string_inteiro( PtFinal.text,fin1) then Executar:=true;
  end;
end;


procedure TRemoverArquivos.BitBtn1Click(Sender: TObject);
begin
  if confirmar_acao('Remover Arquivos Definidos da Lista?','','Remover Arquivos?') then
    ModalResult:=MrOk;
end;

procedure TRemoverArquivos.PtFinalKeyPress(Sender: TObject; var Key: Char);
begin
  if ord(key)>31 then
    if not (key in ['0'..'9']) then key:=#0;
end;

end.
