unit Regiao_Excluir;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls,Structure;

type
  TRegiaoExcluir = class(TForm)
    PanelRegiao1: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    ListaClip: TListBox;
    BtnRemover: TButton;
    BtnLimpar: TButton;
    BtnCriar: TBitBtn;
    Regiao_ok: TBitBtn;
    BitBtn1: TBitBtn;
    procedure BtnRemoverClick(Sender: TObject);
    procedure BtnLimparClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    regClip:arr_Excluir;
    nClip:integer;
    Alterei:boolean;

    procedure PrepararListaClip;


  public
    function executar(var n1:integer; var reg1:arr_excluir):boolean;
  end;

var
  RegiaoExcluir: TRegiaoExcluir;

implementation

uses Preparar_remover_Tempo, Thread_Controle;

{$R *.DFM}

{ TRegiaoExcluir }

function TRegiaoExcluir.executar(var n1: integer; var reg1: arr_excluir): boolean;
var i1:integer;
    arr1: byte_arr128;
begin
  nClip:=n1;
  RegClip:=reg1;
  Alterei:=false;
  executar:=false;
  PrepararListaClip;

  ShowModal;

  if ((ModalResult in [MrOk,MrYes]) and Alterei) then
  begin
    reg1:=regClip;
    n1:=nClip;
    executar:=true;
  end;

  if (ModalResult=MrYes) and (nClip>0) then
  begin
    for i1:=1 to 20 do
    begin
      PrepararRemoverTempo.dt_Inicial[i1]:=0;
      PrepararRemoverTempo.dt_Final[i1]:=0;
    end;

    for i1:=1 to nClip do
    begin
      PrepararRemoverTempo.dt_Inicial[i1]:=regClip[i1,1];
      PrepararRemoverTempo.dt_Final[i1]:=regClip[i1,2];
    end;
    ThreadControle.Executar_Calculo(1503 , 0,0,0,arr1);  //  MeuFileName:= graficos[1].NomeArquivo; ja fiz antes de chamar a rotina
  end;                                                    
end;


//******************************************************************************
//
procedure TRegiaoExcluir.PrepararListaClip;
var i1:integer;
    s1,s2:string;
begin
  ListaClip.Clear;
  for i1:=1 to nClip do
  begin
    str(regClip[i1,1]:10:3,s1);
    str(regClip[i1,2]:10:3,s2);
    s1:=s1+' -> '+s2;
    ListaClip.Items.Add(s1);
  end;
end;

//******************************************************************************
//
procedure TRegiaoExcluir.BtnRemoverClick(Sender: TObject);
var i1:integer;
begin
  if (ListaClip.ItemIndex>=nClip) or (ListaClip.ItemIndex<0) then exit;

  Alterei:=true;
  
  for i1:=ListaClip.ItemIndex+1 to nclip-1 do
    regclip[i1]:=RegClip[i1+1];

  regClip[nclip,1]:=0;
  RegClip[nclip,2]:=0;
  dec(nClip);

  PrepararListaClip;

end;

//******************************************************************************
//
procedure TRegiaoExcluir.BtnLimparClick(Sender: TObject);
begin
  ListaClip.Clear;
  Alterei:=true;

  nClip:=0;
  fillchar(regClip,sizeof(regClip),0);
end;

//******************************************************************************
//
procedure TRegiaoExcluir.FormActivate(Sender: TObject);
begin
  ListaClip.SetFocus;
end;

end.

