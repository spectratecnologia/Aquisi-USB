unit Mensagem_erro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  Tmensagemerro = class(TForm)
    Image1: TImage;
    texto: TLabel;
    BitBtn1: TBitBtn;
    texto2: TLabel;
    texto1: TLabel;
  private
    { Private declarations }
  public
    procedure executar(ior:integer; s1,s2:string);
  end;

var
  MensagemErro: Tmensagemerro;

implementation

{$R *.DFM}

procedure Tmensagemerro.executar(ior:integer;s1,s2:string);
var s0:string;
begin
  if ior>0 then
  begin
    str(ior:4,s0);
    s0:='Codigo de Erro: '+s0;
  end
  else s0:='';
  texto.Caption:=s0;
  texto1.Caption:=s1;
  texto2.caption:=s2;
  if visible then exit;
  showmodal;
end;

end.
