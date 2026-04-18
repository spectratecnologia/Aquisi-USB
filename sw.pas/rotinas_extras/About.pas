unit About;

interface

uses Windows, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  TAboutBox = class(TForm)
    Panel1: TPanel;
    OKButton: TButton;
    ProgramIcon: TImage;
    ProductName: TLabel;
    Version: TLabel;
    Copyright: TLabel;
    Comments: TLabel;
  private
    { Private declarations }
  public
    procedure executar;
  end;

var
  AboutBox: TAboutBox;

implementation

uses structure;

{$R *.DFM}


procedure TAboutBox.executar;
begin
  case tipo_sistema of
    1:begin
        ProductName.Caption:='RPCPC XP';
        version.Caption:='0.3';
        Copyright.Caption:='Todos os direitos reservados';
      end;
    2:begin
        ProductName.Caption:='AQUISI XP';
        version.Caption:='1.38';
      end;
  end;
  Copyright.Caption:='Todos os direitos reservados';
  Comments.Caption:='';

  ShowMOdal;
  
end;

end.
 
