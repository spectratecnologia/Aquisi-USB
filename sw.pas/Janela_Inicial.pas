unit Janela_Inicial;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, jpeg, ExtCtrls, StdCtrls;

type
  TJanelaInicial = class(TForm)
    ProgressBar1: TProgressBar;
    Image1: TImage;
    Label1: TLabel;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  JanelaInicial: TJanelaInicial;

implementation

{$R *.DFM}

procedure TJanelaInicial.FormActivate(Sender: TObject);
begin
  Top:=100;
  Left:=100;
end;

end.
