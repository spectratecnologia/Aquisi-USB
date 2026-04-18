unit Sel_Range_blocos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, OleCtrls, Buttons,structure, RealEdit;

type
  TSelRangeBlocos = class(TForm)
    ButtonOk: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    TipoAcao: TRadioGroup;
    BlcInicial: TSEdit;
    BlcFinal: TSEdit;
  private
    { Private declarations }
  public
    { Public declarations }

    Function PrepararParametros(max1:integer; var ini1,fin1:integer; var exclui:boolean):TModalResult;
  end;

var
  SelRangeBlocos: TSelRangeBlocos;

implementation

{$R *.DFM}


Function TSelRangeBlocos.PrepararParametros(max1:integer; var ini1,fin1:integer;var exclui:boolean):TModalResult;
var
  res1:TModalResult;
begin
  BlcInicial.Maximum:=max1;
  BlcFinal.Maximum:=max1;

  showmodal;
  res1:=ModalResult;

  if res1=MrOk then
  begin
    ini1:=BlcInicial.Value;
    fin1:=BlcFinal.Value;
    exclui:=(TipoAcao.ItemIndex=0);
  end;
  PrepararParametros:=res1;
end;

end.
