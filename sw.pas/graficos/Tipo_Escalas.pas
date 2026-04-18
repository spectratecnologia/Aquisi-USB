unit Tipo_Escalas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, structure;

type
  TTipoEscalas = class(TForm)
    TipoGrafico: TRadioGroup;
    SelTipoEscala: TRadioGroup;
    BtnOk: TBitBtn;
    BitBtn5: TBitBtn;
  private
  public

    function executar(CanalAtual:byte; var conf1:reg_config_grafico):boolean;

  end;

var
  TipoEscalas: TTipoEscalas;

implementation

{$R *.DFM}


function TTipoEscalas.executar(CanalAtual:byte; var conf1:reg_config_grafico):boolean;
var i1:integer;
begin
  if conf1.EscalaX[1].TipoEscala=0 then
  begin
    if conf1.EscalaY[CanalAtual].TipoEscala=0 then i1:=0
    else i1:=1;
  end
  else
  begin
    if conf1.EscalaY[CanalAtual].TipoEscala=0 then i1:=2
    else i1:=3;
  end;
  SelTipoEscala.ItemIndex:=i1;

  i1:=conf1.Tipo_Grafico-1; if i1<0 then i1:=0;
  TipoGrafico.ItemIndex:=i1;

  TipoGrafico.Visible:=(conf1.tipo_arquivo in [10..19]);
  if (conf1.tipo_arquivo in [10..19]) then width:=340 else width:=200;

  ShowModal;

  if ModalResult=MrOk then
  begin
    if (conf1.tipo_arquivo in [10..19]) then conf1.tipo_grafico:= TipoGrafico.ItemIndex+1;

    if SelTipoEscala.ItemIndex<2 then conf1.EscalaX[1].TipoEscala:=0 else conf1.EscalaX[1].TipoEscala:=1;
    if SelTipoEscala.ItemIndex in [0,2] then conf1.EscalaY[CanalAtual].TipoEscala:=0
        else conf1.EscalaY[CanalAtual].TipoEscala:=1;
  end;

  Executar := (ModalResult=MrOk);

end;



end.


