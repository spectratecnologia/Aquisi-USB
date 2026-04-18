unit Fat2Mat_elemento_def;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, OleCtrls, CWUIControlsLib_TLB, Structure;

type
  TSelecionarElementoDef = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Label16: TLabel;
    ActEl: TLabel;
    Tabela1: TStringGrid;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Unidade1: TEdit;
    Referencia1: TEdit;
    Descricao1: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cw_b: TCWNumEdit;
    cw_n1: TCWNumEdit;
    cw_k1: TCWNumEdit;
    cw_defm: TCWNumEdit;
    cw_ef: TCWNumEdit;
    cw_c1: TCWNumEdit;
    cw_lf: TCWNumEdit;
    cw_e1: TCWNumEdit;
    cw_dpad: TCWNumEdit;
    check_dano: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Tabela1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
  private
    r_atu,
    el_atu:integer;

    procedure preparar_campos_elemento;
    procedure atualizar_elemento(el1:integer);

  public
    function executar(var nelem:integer):boolean;
  end;

var
  SelecionarElementoDef: TSelecionarElementoDef;

implementation

uses fat2mat_basicas, dialogos_uteis;

{$R *.DFM}


procedure  TSelecionarElementoDef.preparar_campos_elemento;
begin

  with reg_Fat2Mat_arr^.def_arr[r_atu] do
  begin

    Descricao1.text:=descricao;
    Referencia1.Text:=codigo;
    Unidade1.Text:=unid_b;

    cw_E1.Value := E1;
    cw_ef.Value := def_Ef;
    cw_c1.value := c1;
    cw_lf.value := sig_lf;
    cw_b.value  := b1;

    cw_n1.value   := n1;
    cw_k1.value   := k1;
    cw_defm.value := def_max;
    cw_dpad.value := d_padrao;

  end;
end;

procedure TSelecionarElementoDef.atualizar_elemento(el1:integer);
begin
  if (el1=0) then exit;

  with reg_Fat2Mat_arr^.def_arr[r_atu] do
  begin
    descricao   := Descricao1.text;
    codigo      := Referencia1.Text;
    unid_b      := Unidade1.Text;

    E1 := cw_E1.Value;
    def_Ef := cw_ef.Value;
    c1 := cw_c1.value;
    sig_lf := cw_lf.value;
    b1 := cw_b.value;

    n1 := cw_n1.value;
    k1 := cw_k1.value;
    def_max  := cw_defm.value;
    d_padrao := cw_dpad.value;

    Tabela1.Cells[1,r_atu]:=codigo;
    Tabela1.Cells[2,r_atu]:=descricao;
    Tabela1.Cells[3,r_atu]:=unid_b;
  end;
  r_atu:=el1;
end;


function TSelecionarElementoDef.executar(var nelem:integer):boolean;
var i1:integer;
    s1:string;
begin
  executar:=false;
  if nelem=0 then nelem:=1;

  el_atu:=nelem;
  r_atu:=nelem;
  Tabela1.row:=nelem;

  str(el_atu:2,s1);  actEl.Caption:=s1;
  Check_Dano.Checked:=reg_Fat2Mat_head^.forma_exp;

  for i1:=1 to 50 do
    with  reg_Fat2Mat_arr^.sig_arr[i1] do
    begin
      str(i1:2,s1);   Tabela1.Cells[0,i1]:=s1;

      Tabela1.Cells[1,i1]:=codigo;
      Tabela1.Cells[2,i1]:=descricao;
      Tabela1.Cells[3,i1]:=unid_b;

    end;

  Preparar_Campos_elemento;

  ShowModal;

  executar:= true;  // (ModalResult=MrOk);
  reg_Fat2Mat_head^.forma_exp := Check_Dano.Checked;

  nelem:=el_atu;

end;

procedure TSelecionarElementoDef.FormCreate(Sender: TObject);
begin
  Left:=10;
  top:=20;

  Tabela1.Cells[1,0]:='Descrição';
  Tabela1.Cells[2,0]:='Referência';
  Tabela1.Cells[3,0]:='Unidade';
end;

procedure TSelecionarElementoDef.BitBtn3Click(Sender: TObject);
var s1:string;
begin
  el_atu:=r_atu;
  str(el_atu:2,s1);  actEl.Caption:=s1;
end;

procedure TSelecionarElementoDef.BitBtn4Click(Sender: TObject);
var s1:string;
begin
  str(r_atu:2,s1);
  if confirmar_acao('Inicializa o Elemento '+s1+' :',reg_Fat2Mat_arr^.def_arr[r_atu].codigo,
                     reg_Fat2Mat_arr^.def_arr[r_atu].descricao) then
  begin
    inicializar_registro_deformacao(reg_Fat2Mat_arr^.def_arr[r_atu]);
    preparar_campos_elemento;
  end;
end;

procedure TSelecionarElementoDef.BitBtn1Click(Sender: TObject);
begin
  atualizar_elemento(r_atu);
end;

procedure TSelecionarElementoDef.Tabela1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var c1,r1:integer;
begin
  Tabela1.MouseToCell(X, Y, C1, R1);

  atualizar_elemento(r1);
  preparar_campos_elemento;
end;

procedure TSelecionarElementoDef.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  if ACol=1 then
  begin
    atualizar_elemento(ARow);
    preparar_campos_elemento;
  end;

end;

end.

