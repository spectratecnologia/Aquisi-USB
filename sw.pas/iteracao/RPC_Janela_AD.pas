unit RPC_Janela_AD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Grids;

type
  TForm1 = class(TForm)
    BtnOk: TBitBtn;
    GroupAD: TGroupBox;
    TabelaAD1: TStringGrid;
    Panel19: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Bevel2: TBevel;
    Panel10: TPanel;
    Label20: TLabel;
    Label21: TLabel;
    Panel12: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    GroupDA: TGroupBox;
    StringGrid1: TStringGrid;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Bevel1: TBevel;
    Panel2: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Panel3: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    BtnInc: TBitBtn;
    BtnDec: TBitBtn;
    BtnGlobal: TBitBtn;
    DaStep: TRadioGroup;
  private
    procedure Preparar_Janela;
    
  public
    procedure executar;
  end;

var
  Form1: TForm1;

implementation

uses structure;

{$R *.DFM}

{ TForm1 }

procedure TForm1.Preparar_Janela;
var
  aDesc,aUnid:TLabel;
  aVal:TStaticText;
  i1:integer;

begin
  for i1:=1 to 16 do
  begin
    case i1 of
      01:begin   aDesc:=Desc01;   aUnid:=Unid01;   aVal:=Val01;   end;
      02:begin   aDesc:=Desc02;   aUnid:=Unid02;   aVal:=Val02;   end;
      03:begin   aDesc:=Desc03;   aUnid:=Unid03;   aVal:=Val03;   end;
      04:begin   aDesc:=Desc04;   aUnid:=Unid04;   aVal:=Val04;   end;
      05:begin   aDesc:=Desc05;   aUnid:=Unid05;   aVal:=Val05;   end;
      06:begin   aDesc:=Desc06;   aUnid:=Unid06;   aVal:=Val06;   end;
      07:begin   aDesc:=Desc07;   aUnid:=Unid07;   aVal:=Val07;   end;
      08:begin   aDesc:=Desc08;   aUnid:=Unid08;   aVal:=Val08;   end;
      09:begin   aDesc:=Desc09;   aUnid:=Unid09;   aVal:=Val09;   end;
      10:begin   aDesc:=Desc10;   aUnid:=Unid10;   aVal:=Val10;   end;
      11:begin   aDesc:=Desc11;   aUnid:=Unid11;   aVal:=Val11;   end;
      12:begin   aDesc:=Desc12;   aUnid:=Unid12;   aVal:=Val12;   end;
      13:begin   aDesc:=Desc13;   aUnid:=Unid13;   aVal:=Val13;   end;
      14:begin   aDesc:=Desc14;   aUnid:=Unid14;   aVal:=Val14;   end;
      15:begin   aDesc:=Desc15;   aUnid:=Unid15;   aVal:=Val15;   end;
      16:begin   aDesc:=Desc16;   aUnid:=Unid16;   aVal:=Val16;   end;
    end;

    with conf_system^.canais_ad[i1] do
    begin
      aDesc.Enabled:=conf_system^.canais_ad[i1].ativo;
      aUnid.Enabled:=conf_system^.canais_ad[i1].ativo;
      aVal .Enabled:=conf_system^.canais_ad[i1].ativo;
    end;
  end;


end;



procedure TForm1.executar;
begin
  Preparar_Janela;
  ShowModal;
end;


end.
