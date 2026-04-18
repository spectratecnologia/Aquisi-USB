unit Multi_Roseta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, OleCtrls, ExtCtrls, RealEdit;

type
  TForm2 = class(TForm)
    Label4: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    TipoRoseta: TComboBox;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DirecaoA: TComboBox;
    DirecaoB: TComboBox;
    DirecaoC: TComboBox;
    DirecaoD: TComboBox;
    UnidTensao: TEdit;
    Edit1: TEdit;
    Label1: TLabel;
    Label11: TLabel;
    NCanais: TLabel;
    ModuloElasticidade: TSEdit;
    SEdit2: TSEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.DFM}

end.
