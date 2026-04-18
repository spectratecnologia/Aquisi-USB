unit Fat2Mat_sel_elem_lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TSelecionar_Elem_Calculo = class(TForm)
    Lista_elem: TListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    procedure Lista_elemDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    function executar(tp1,el1:integer; desc1:string):integer;
  end;

var
  Selecionar_Elem_Calculo: TSelecionar_Elem_Calculo;

implementation

uses structure;

{$R *.DFM}

{ TSelecionar_Elem_Calculo }

function TSelecionar_Elem_Calculo.executar(tp1,el1: integer; desc1:string): integer;
var i1:integer;
    s1:string;
begin
  executar:=0;

  Label1.Caption:='Canal '+desc1;

  Lista_Elem.Clear;

  for i1:=1 to 50 do
  begin
    str(i1:2,s1);
    if tp1=1 then
      s1:=s1+'-'+reg_Fat2Mat_arr^.sig_arr[i1].codigo+reg_Fat2Mat_arr^.sig_arr[i1].descricao
    else
      s1:=s1+'-'+reg_Fat2Mat_arr^.def_arr[i1].codigo+reg_Fat2Mat_arr^.def_arr[i1].descricao;

    Lista_Elem.Items.add(s1);
  end;

  Lista_Elem.ItemIndex:=el1-1;

  ShowModal;

  if ModalResult=MrOk then executar:= Lista_Elem.ItemIndex+1;

end;

procedure TSelecionar_Elem_Calculo.Lista_elemDblClick(Sender: TObject);
begin
  ModalResult:=MrOk;
end;

end.
