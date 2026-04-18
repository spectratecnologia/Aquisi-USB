unit Fat2Mat_elemento_sig;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, OleCtrls, CWUIControlsLib_TLB,Structure;

type
  TSelecionarElementoSig = class(TForm)
    Tabela1: TStringGrid;
    GroupBox1: TGroupBox;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cw_n1: TCWNumEdit;
    CW_r0_lf1: TCWNumEdit;
    CW_r1_lf1: TCWNumEdit;
    cw_b1: TCWNumEdit;
    GroupBox3: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    cw_n2: TCWNumEdit;
    cw_r0_lf2: TCWNumEdit;
    cw_r1_lf2: TCWNumEdit;
    cw_b2: TCWNumEdit;
    CW_rup: TCWNumEdit;
    Referencia1: TEdit;
    Descricao1: TEdit;
    Unidade1: TEdit;
    CW_mgd: TCWNumEdit;
    CW_dpad: TCWNumEdit;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    check_dano: TCheckBox;
    GroupBox4: TGroupBox;
    Label15: TLabel;
    Label18: TLabel;
    GroupBox5: TGroupBox;
    Label17: TLabel;
    Label16: TLabel;
    ActEl: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Tabela1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    r_atu,
    el_atu:integer;
    is_first:boolean;

    procedure preparar_campos_elemento;
    procedure atualizar_elemento(el1:integer);

  public
    function executar(var nelem:integer):boolean;
  end;

var
  SelecionarElementoSig: TSelecionarElementoSig;

implementation

uses fat2mat_basicas, dialogos_uteis;

{$R *.DFM}


procedure  TSelecionarElementoSig.preparar_campos_elemento;
begin

  with reg_Fat2Mat_arr^.sig_arr[r_atu] do
  begin

    Descricao1.text:=descricao;
    Referencia1.Text:=codigo;
    Unidade1.Text:=unid_b;

    cw_rup.Value:= sig_rup;
    cw_mgd.Value:= mgd_slope_m;
    cw_dpad.value:= d_padrao;

    cw_n1.value      := n_cicles1;
    cw_r0_lf1.value  := sig_lf1;
    cw_r1_lf1.value  := sig_gd_lf1;
    cw_b1.value      := sn_slope_b1;

    cw_n2.value      := n_cicles2;
    cw_r0_lf2.value  := sig_lf2;
    cw_r1_lf2.value  := sig_gd_lf2;
    cw_b2.value      := sn_slope_b2;

  end;
end;

procedure TSelecionarElementoSig.atualizar_elemento(el1:integer);
begin
  if (el1=0) then exit;

  with reg_Fat2Mat_arr^.sig_arr[r_atu] do
  begin
   descricao   := Descricao1.text;
   codigo      := Referencia1.Text;
   unid_b      := Unidade1.Text;

   sig_rup     := cw_rup.Value;
   mgd_slope_m := cw_mgd.Value;
   d_padrao    := cw_dpad.value;

   n_cicles1   := cw_n1.value    ;
   sig_lf1     := cw_r0_lf1.value;
   sig_gd_lf1  := cw_r1_lf1.value;
   sn_slope_b1 := cw_b1.value    ;

   n_cicles2   := cw_n2.value    ;
   sig_lf2     := cw_r0_lf2.value;
   sig_gd_lf2  := cw_r1_lf2.value;
   sn_slope_b2 := cw_b2.value    ;

   Tabela1.Cells[1,r_atu]:=codigo;
   Tabela1.Cells[2,r_atu]:=descricao;
   Tabela1.Cells[3,r_atu]:=unid_b;
  end;
  r_atu:=el1;
end;

function TSelecionarElementoSig.executar( var nelem:integer):boolean;
var i1:integer;
    s1:string;
begin
  executar:=false;
  if nelem=0 then nelem:=1;
  el_atu:=nelem;
  r_atu:=nelem;

  is_first:=true;
  Tabela1.row:=nelem;
  is_first:=false;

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


procedure TSelecionarElementoSig.FormCreate(Sender: TObject);
begin
  left:=10;
  top:=20;

  Tabela1.Cells[1,0]:='Descrição';
  Tabela1.Cells[2,0]:='Referência';
  Tabela1.Cells[3,0]:='Unidade';
end;

procedure TSelecionarElementoSig.BitBtn3Click(Sender: TObject);
var s1:string;
begin
  el_atu:=r_atu;
  str(el_atu:2,s1);  actEl.Caption:=s1;
end;

procedure TSelecionarElementoSig.BitBtn4Click(Sender: TObject);
var s1:string;
begin
  str(r_atu:2,s1);
  if confirmar_acao('Inicializa o Elemento '+s1+' :',reg_Fat2Mat_arr^.sig_arr[r_atu].codigo,
                     reg_Fat2Mat_arr^.sig_arr[r_atu].descricao) then
  begin
    inicializar_registro_tensao(reg_Fat2Mat_arr^.sig_arr[r_atu]);
    preparar_campos_elemento;
  end;

end;

procedure TSelecionarElementoSig.BitBtn1Click(Sender: TObject);
begin
  atualizar_elemento(r_atu);
end;

procedure TSelecionarElementoSig.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  if is_first then exit;
  if ACol=1 then
  begin
    atualizar_elemento(ARow);
    preparar_campos_elemento;
  end;
end;

procedure TSelecionarElementoSig.Tabela1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var c1,r1:integer;
begin
  Tabela1.MouseToCell(X, Y, C1, R1);

  atualizar_elemento(r1);
  preparar_campos_elemento;

end;

end.


