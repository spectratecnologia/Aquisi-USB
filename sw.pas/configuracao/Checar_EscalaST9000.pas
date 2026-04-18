unit Checar_EscalaST9000;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TChecarEscala = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    BitBtn1: TBitBtn;
    Label7: TLabel;
  private
    { Private declarations }
  public


    function executar(cn1:byte; desabilita:boolean):boolean;
  end;

var
  ChecarEscala: TChecarEscala;

implementation

{$R *.DFM}

uses structure,Rack_Basicas,Serial_ST9000;

function TChecarEscala.executar(cn1: byte; desabilita:boolean): boolean;
var
  max_v,gn1:single;
  s1,s2:string;

  rk1:byte;

begin
  executar:=true;


  label7.Visible:=desabilita;

  with conf_system^.canais_ad[cn1].canal do
  begin
    rk1:=nRack_ass;  // ********************************* ACERTAR
    gn1:=ST9000_gain[conf_ST9000^[rk1].tp_ganho,nganho];

    max_v:=4*9.9/(c_bridge[bridge]*ST9000_excit[nExcita]*
           gn1*gage_factor0*1e-6);
    max_v:=max_v*conv_factor;
    if abs(escala_v10-max_v) > (max_v*0.1) then
    begin
      str(rk1:1,s1); str(cn1:2,s2);
      Label2.Caption:='. Rack '+s1+' - Canal '+s2+': '+Nome;

      str(max_v:10:3,s1); Label3.caption:=   '. F.Escala Teorico   :'+s1;
      str(escala_v10:10:3,s1); Label4.caption:= '. F.Escala Encontrado:'+s1;

      showModal;

      if desabilita then
      begin
        escala_v10:=10;
        conf_system^.canais_ad[cn1].ativo:=false;
      end;
      executar:=false;
    end;
  end;
end;

end.


