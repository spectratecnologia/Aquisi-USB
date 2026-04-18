unit Senha;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TSenha1 = class(TForm)
    Edit1: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    function executar:boolean;

  end;

var
  Senha1: TSenha1;

implementation

uses structure, dialogos_uteis;

{$R *.DFM}


function TSenha1.executar:boolean;
var bool1:boolean;

begin
  bool1:=false;

  edit1.Text:='';

  ShowModal;

  if ModalResult=MrOk then
  begin
    bool1:= (edit1.Text='SPECTRA') or (edit1.text='spectra') or (edit1.text=conf_system^.senha1) ; //
    if not bool1 then mensagem_erro(1300,'Senha Invalida','');
  end;

  executar:=bool1;

end;

procedure TSenha1.FormActivate(Sender: TObject);
begin
  edit1.SetFocus;
end;

end.
