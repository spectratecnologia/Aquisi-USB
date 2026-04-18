unit Selecionar_CanalAD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TSelecionarCanalAD = class(TForm)
    ListaCanais: TListBox;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    Label4: TLabel;
    InformaTotalCanais: TLabel;
    procedure ListaCanaisDblClick(Sender: TObject);
  private
    procedure preparar_janela(cn1:integer);
  public
    function executar(var n1:integer):boolean;
  end;

var
  SelecionarCanalAD: TSelecionarCanalAD;

implementation

uses Structure;

{$R *.DFM}

{ TSelecionarCanalAD }

procedure TSelecionarCanalAD.preparar_janela(cn1: integer);
var i1,i2,n1:integer;
    s1:string;
begin

  ListaCanais.Items.Clear;
  ListaCanais.Items.Add(' Não Selecionar Canal');

  n1:=0;  i2:=0;
  for i1:=1 to MAX_CANAIS_AD do
  begin
    with conf_system^.Canais_AD[i1] do
    begin
      if ativo then
      begin
        if i1=cn1 then i2:=i1;
        str(i1:3,s1);
        ListaCanais.Items.Add('( AD '+s1+') - '+Canal.mnemo+' ['+Canal.unid+']');
        inc(n1);
      end;
    end;
  end;
  str(n1:3,s1);  InformaTotalCanais.Caption:=s1;
  ListaCanais.ItemIndex:=i2;
end;


function TSelecionarCanalAD.executar(var n1: integer): boolean;
begin
  executar:=false;

  Preparar_janela(n1);

  ShowModal;

  if ModalResult=MrOk then
  begin
    n1:=ListaCanais.ItemIndex;
    executar:=true;
  end;
end;


procedure TSelecionarCanalAD.ListaCanaisDblClick(Sender: TObject);
begin
  ModalResult:=MrOk;
end;

end.
