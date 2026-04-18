unit Confirmar_Descricao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,Structure;

type
  TConfirmarDescricao = class(TForm)
    Label3: TLabel;
    Descricao: TMemo;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    function executar(var desc1:arr_string10):boolean;
  end;

var
  ConfirmarDescricao: TConfirmarDescricao;

implementation

{$R *.DFM}

{ TForm2 }

function TConfirmarDescricao.executar(var desc1: arr_string10): boolean;
var i1:integer;
begin

  for i1:=1 to 10 do Descricao.lines[i1-1]:=desc1[i1];

  ShowModal;

  if ModalResult=MrOk then
    for i1:=1 to 10 do desc1[i1]:=Descricao.lines[i1-1];

  executar:= (ModalResult=MrOk);
end;

end.
