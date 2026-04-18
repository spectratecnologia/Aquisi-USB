unit config_margens;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, OleCtrls, ExtCtrls, RealEdit;

type
  TCOnfigurar_imprimir_margens = class(TForm)
    bcancel_margem: TBitBtn;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    edit_superior: TSEdit;
    edit_inferior: TSEdit;
    edit_esq: TSEdit;
    edit_direita: TSEdit;
  private
    { Private declarations }
  public
    { Public declarations }
 end;

var
  COnfigurar_imprimir_margens: TCOnfigurar_imprimir_margens;

implementation

{$R *.DFM}


end.
