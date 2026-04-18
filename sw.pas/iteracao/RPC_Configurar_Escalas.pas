unit RPC_Configurar_Escalas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons;

type
  TRPCConfigurarEscalas = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    tLin: TEdit;
    tCol: TEdit;
    CompararRef: TCheckBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Memo1: TMemo;
    Memo11: TMemo;
    Memo3: TMemo;
    Memo5: TMemo;
    Memo7: TMemo;
    Memo8: TMemo;
    Memo10: TMemo;
    Tabela1: TStringGrid;
    BtnCores: TBitBtn;
    ColorDialog1: TColorDialog;
    procedure FormCreate(Sender: TObject);
    procedure Tabela1DblClick(Sender: TObject);
  private
    nRow,nCol:byte;

    procedure preparar_janela;
  public
    function executar(opt1:byte):boolean;
  end;

var
  RPCConfigurarEscalas: TRPCConfigurarEscalas;

implementation

{$R *.DFM}

function TRPCConfigurarEscalas.executar(opt1:byte):Boolean;
begin
  preparar_janela;

  ShowModal;


  executar:=ModalResult=MrOk;
end;

procedure TRPCConfigurarEscalas.FormCreate(Sender: TObject);
const arrw1:array[1..8] of integer = (69,94,64,64,39,39,64,39);
var i1:integer;
    s1:string;
begin
  for i1:=1 to 8 do Tabela1.ColWidths[i1]:=arrw1[i1];
  Tabela1.Cells[1,0] :='X (Abscissas)';

  for i1:=1 to 9 do
  begin
    str(i1:1,s1);   Tabela1.Cells[1,i1] :='Eixo Y'+s1;//+' (Ordenad.)';
  end;
  top:=50;
  left:=50;

end;

procedure TRPCConfigurarEscalas.preparar_janela;
begin
//
end;

procedure TRPCConfigurarEscalas.Tabela1DblClick(Sender: TObject);
var
  C1,R1: Longint;
  pt1:TPoint;
  n1:integer;
begin
  pt1:=Tabela1.ScreenToClient(Mouse.CursorPos);
  Tabela1.MouseToCell(pt1.X, pt1.Y, C1, R1);

{  with prv_grafico^ do
  begin
    case c1 of
      0:if (r1>1) then
        begin
          ColorDialog1.Color:=CorGrafico[r1-1];
          if ColorDialog1.execute then
          begin
            CorGrafico[r1-1]:=ColorDialog1.Color;
            Tabela1.Cells[0,r1]:='';
          end;
        end;
      2:if r1<>1 then
        begin
          n1:=0;
          if (tp_disp=0) and (r1=0) then exit;
          with axes_xty[tp_disp,r1-1] do
          begin
            if (r1>0) and (ad_ass>0) then // nao sobreposto
            begin
              if (ad_ass<=conf_system^.teste[TesteAtual].TotAD_dig) then n1:=conf_system^.teste[TesteAtual].AD_Dig[ad_ass];
             end;
            if SelecionarCanalAD.executar(n1) then
            begin
              ad_ass:=n1;
              AtualizarLinha(r1);
            end;
          end;
          Acertar_Sequencia_Grafico(true);
        end;
      else AlterarValoresBoolean;
    end;
  end;
}
end;

end.
