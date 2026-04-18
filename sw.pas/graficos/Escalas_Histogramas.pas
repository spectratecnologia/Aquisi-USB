unit Escalas_Histogramas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, OleCtrls, ExtCtrls, RealEdit;

type
  TConfigurarEscalasHistogramas = class(TForm)
    TipoHisto: TRadioGroup;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    TipoTracado1: TComboBox;
    TotalBandas: TSEdit;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ConfigurarEscalasHistogramas: TConfigurarEscalasHistogramas;

implementation

{$R *.DFM}

procedure TConfigurarEscalasHistogramas.FormCreate(Sender: TObject);
begin
  top:=80;
  left:=80;
end;

end.
