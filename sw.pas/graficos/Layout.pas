unit Layout;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls;

type
  TDef_Layout = class(TForm)
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
  private
    { Private declarations }
  public
    function executar(var lin,col:integer):boolean;
  end;

var
  Def_Layout: TDef_Layout;

implementation

{$R *.DFM}

{ TDef_Layout }

function TDef_Layout.executar(var lin, col: integer): boolean;
begin
  Showmodal;
end;

end.
