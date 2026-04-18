unit Selecionar_Canal_Lista;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TSelecionarCanalLista = class(TForm)
    ListaCanais: TListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure ListaCanaisDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    function executar:integer;
  end;

var
  SelecionarCanalLista: TSelecionarCanalLista;

implementation

{$R *.DFM}


function TSelecionarCanalLista.executar:integer;
begin
  executar:=0;

  showModal;
  if ModalResult=MrOk then executar:= ListaCanais.ItemIndex+1;


end;

procedure TSelecionarCanalLista.FormCreate(Sender: TObject);
begin
  top:=150;
  left:=150
end;

procedure TSelecionarCanalLista.ListaCanaisDblClick(Sender: TObject);
begin
  ModalResult:=MrOk;
end;

end.
