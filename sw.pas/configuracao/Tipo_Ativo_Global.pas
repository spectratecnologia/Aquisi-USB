unit Tipo_Ativo_Global;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  TTipoAtivoGlobal = class(TForm)
    Selec1: TRadioGroup;
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    function executar(actv:boolean):byte;
  end;

var
  TipoAtivoGlobal: TTipoAtivoGlobal;

implementation

{$R *.DFM}

{ TTipoAtivoGlobal }

function TTipoAtivoGlobal.executar(actv: boolean): byte;
begin
  executar:=0;
  Selec1.ItemIndex:=1;
  if Actv then Selec1.Caption:=' Ativar ' else Selec1.Caption:='Desativar ';

  ShowModal;

  if ModalResult=MrOk then executar:=Selec1.ItemIndex;

end;

end.
