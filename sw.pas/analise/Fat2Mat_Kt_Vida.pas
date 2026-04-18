unit Fat2Mat_Kt_Vida;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, CWUIControlsLib_TLB, StdCtrls, Buttons, Grids, Structure;

type
  TPrepararKtVida = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Kt_inicial: TCWNumEdit;
    Kt_Final: TCWNumEdit;
    Pt_Kt: TCWNumEdit;
    Div_grafico: TCWNumEdit;
    GroupBox1: TGroupBox;
    Tabela1: TStringGrid;
    procedure Kt_inicialValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure Kt_FinalValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure Pt_KtValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure Tabela1RowMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
     arr_kt:arr_32;
     procedure AcertaValoresTabela;
     procedure recalcularTabela;

  public
    function executar(regr:ptr_Fat2Mat_Head):boolean;
  end;

var
  PrepararKtVida: TPrepararKtVida;

implementation

uses Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}


function  TPrepararKtVida.executar(regr:ptr_Fat2Mat_head):boolean;
var i1:integer;
    s1:string;
begin
  executar:=false;

  Kt_Inicial.Value  := regr^.lim_kt1;
  Kt_Final.Value    := regr^.lim_kt2;
  Pt_Kt.Value       := regr^.tot_pt_kt;
  Div_Grafico.Value := regr^.nkt_div;

  Tabela1.cells[0,0]:='  Ponto';
  Tabela1.cells[0,1]:='Valor de Kt';
  arr_kt:=regr^.val_kt;
  for i1:=1 to regr^.tot_pt_kt do
  begin
    str(i1:8,s1);  Tabela1.Cells[0,i1]:=s1;
    str(regr^.val_kt[i1]:10:2,s1); Tabela1.Cells[1,i1]:=s1;
  end;

  tabela1.RowCount:=regr^.tot_pt_kt+1;

  showModal;

  if ModalResult=MrOk then
  begin
    regr^.lim_kt1:=Kt_Inicial.Value;
    regr^.lim_kt2:=Kt_Final.Value;
    regr^.tot_pt_kt:=Pt_Kt.Value;
    regr^.nkt_div:=Div_Grafico.Value;
    regr^.val_kt:=arr_kt;
    executar:=true;
  end;

end;


procedure TPrepararKtVida.RecalcularTabela;
var i1:integer;
    s1:string;
    r1:single;
begin
  if pt_kt.Value>1 then r1:= (Kt_Final.value-Kt_Inicial.Value)/(Pt_Kt.Value-1)
  else r1:=0;
  for i1:=1 to pt_Kt.Value do arr_kt[i1]:=Kt_Inicial.Value+(i1-1)*r1;

  for i1:=1 to pt_Kt.Value do
  begin
    str(i1:8,s1);  Tabela1.Cells[0,i1]:=s1;
    str(arr_kt[i1]:8:2,s1); Tabela1.Cells[1,i1]:=s1;
  end;
  Tabela1.RowCount:=pt_kt.Value+1;
end;


procedure TPrepararKtVida.Kt_inicialValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  Kt_Final.Minimum:=value;
  RecalcularTabela;
end;

procedure TPrepararKtVida.Kt_FinalValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  Kt_Inicial.Maximum:=value;
  RecalcularTabela;
end;

procedure TPrepararKtVida.Pt_KtValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  RecalcularTabela;
end;

procedure TPrepararKtVida.Tabela1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=true;
  if (key in ['0'..'9',',','.','+']) then
  begin
    if length(tabela1.cells[1,Tabela1.Row])>9 then key:=#0
    else bool1:=false;
  end
  else
    if (ord(key)>31) then key:=#0 else bool1:=false;
  if bool1 then beep;
end;

procedure TPrepararKtVida.AcertaValoresTabela;
var s1:string;
    r1:single;
begin
  s1:=Tabela1.Cells[1,Tabela1.Row];
  if Converte_string_real(s1,r1) then
  begin
    if r1>999 then r1:=999
    else if r1<0.01 then r1:=0.01;
    arr_kt[Tabela1.row]:=r1;
    str(r1:10:2,s1);
    Tabela1.cells[1,Tabela1.row]:=s1;
  end;
end;

procedure TPrepararKtVida.Tabela1RowMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  AcertaValoresTabela;
end;

procedure TPrepararKtVida.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  AcertaValoresTabela;
end;

procedure TPrepararKtVida.BitBtn1Click(Sender: TObject);
begin
  if kt_inicial.Value>=kt_final.Value then mensagem_erro(2100,'Limites de Kt Invalidos.','')
  else ModalResult:=MrOk;

end;

end.
