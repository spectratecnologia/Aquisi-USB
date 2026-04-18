unit Fat2Mat_Kf_Vida;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, CWUIControlsLib_TLB, StdCtrls, Buttons, Grids,Structure;

type
  TPrepararKfVida = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Kf_inicial: TCWNumEdit;
    Kf_Final: TCWNumEdit;
    Pt_Kf: TCWNumEdit;
    Div_grafico: TCWNumEdit;
    GroupBox1: TGroupBox;
    Tabela1: TStringGrid;
    lb_kf1: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Ncic_kf1: TCWNumEdit;
    NCic_kf2: TCWNumEdit;
    Val_Kf1: TCWNumEdit;
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure Tabela1RowMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Kf_inicialValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure Kf_FinalValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure Pt_KfValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure BitBtn1Click(Sender: TObject);
  private
     arr_kf2:arr_32;

     procedure AcertaValoresTabela;
     procedure recalcularTabela;

    { Private declarations }
  public

    function executar(regr:ptr_Fat2Mat_Head):boolean;
  end;

var
  PrepararKfVida: TPrepararKfVida;

implementation

uses Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}

function  TPrepararKfVida.executar(regr:ptr_Fat2Mat_Head):boolean;
var i1:integer;
    s1:string;
begin
  executar:=false;

  NCic_Kf1.Visible:= (regr^.tipo_analise=1);
  lb_kf1  .Visible:= (regr^.tipo_analise=1);

  Kf_Inicial.Value:=regr^.lim_kf2i;
  Kf_Final.Value:=regr^.lim_kf2f;
  pt_Kf.Value:=regr^.tot_pt_kf;
  Div_Grafico.Value:=regr^.nkf_div;
  NCic_Kf1.Value:=regr^.n_kf1;
  NCic_Kf2.Value:=regr^.n_kf2;
  Val_Kf1.Value:=regr^.fator_kf1;

  Tabela1.cells[0,0]:='  Ponto';
  Tabela1.cells[0,1]:='Valor de Kf2';
  arr_kf2:=regr^.val_kf2;
  for i1:=1 to regr^.tot_pt_kf do
  begin
    str(i1:8,s1);  Tabela1.Cells[0,i1]:=s1;
    str(regr^.val_kf2[i1]:8:2,s1); Tabela1.Cells[1,i1]:=s1;
  end;

  tabela1.RowCount:=regr^.tot_pt_kf+1;

  showModal;

  if ModalResult=MrOk then
  begin
    regr^.lim_kf2i:=Kf_Inicial.Value;
    regr^.lim_kf2f:=Kf_Final.Value;
    regr^.tot_pt_kf:=pt_Kf.Value;
    regr^.nkf_div:=Div_Grafico.Value;
    regr^.n_kf1:=NCic_Kf1.Value;
    regr^.n_kf2:=NCic_Kf2.Value;
    regr^.fator_kf1:=Val_Kf1.Value;

    regr^.val_kf2:=arr_kf2;
    executar:=true;
  end;

end;


procedure TPrepararKfVida.Tabela1KeyPress(Sender: TObject; var Key: Char);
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

procedure TPrepararKfVida.AcertaValoresTabela;
var s1:string;
    r1:single;
begin
  s1:=Tabela1.Cells[1,Tabela1.Row];
  if Converte_string_real(s1,r1) then
  begin
    if r1>999 then r1:=999
    else if r1<0.01 then r1:=0.01;
    arr_kf2[Tabela1.row]:=r1;
    str(r1:10:2,s1);
    Tabela1.cells[1,Tabela1.row]:=s1;
  end;
end;


procedure TPrepararKfVida.Tabela1RowMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  AcertaValoresTabela;
end;

procedure TPrepararKfVida.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
 AcertaVAloresTabela;
end;

procedure TPrepararKfVida.RecalcularTabela;
var i1:integer;
    s1:string;
    r1:single;
begin
  if pt_kf.Value>1 then r1:= (Kf_Final.value-Kf_Inicial.Value)/(Pt_Kf.Value-1)
  else r1:=0;
  for i1:=1 to pt_Kf.Value do arr_kf2[i1]:=Kf_Inicial.Value+(i1-1)*r1;

  for i1:=1 to pt_Kf.Value do
  begin
    str(i1:8,s1);  Tabela1.Cells[0,i1]:=s1;
    str(arr_kf2[i1]:8:2,s1); Tabela1.Cells[1,i1]:=s1;
  end;
  Tabela1.RowCount:=pt_kf.Value+1;

end;

procedure TPrepararKfVida.Kf_inicialValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  Kf_Final.Minimum:=value;
  RecalcularTabela;
end;



procedure TPrepararKfVida.Kf_FinalValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  Kf_Inicial.Maximum:=value;
  RecalcularTabela;
end;

procedure TPrepararKfVida.Pt_KfValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  RecalcularTabela;
end;

procedure TPrepararKfVida.BitBtn1Click(Sender: TObject);
begin
  if kf_inicial.Value>=kf_final.Value then mensagem_erro(2100,'Limites de Kf Invalidos.','')
  else ModalResult:=MrOk;
end;

end.
