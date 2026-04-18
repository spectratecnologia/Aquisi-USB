unit Combinar_Canais;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons,Structure;

type
  TCombinarCanais = class(TForm)
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    NomeArquivo: TEdit;
    BtnAbrir: TSpeedButton;
    Label1: TLabel;
    Label3: TLabel;
    NumeroPontos: TLabel;
    DuracaoArquivo: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    TaxaAmostragem: TLabel;
    NumeroCanais: TLabel;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Memo1: TMemo;
    Edit1: TEdit;
    Tabela1: TStringGrid;
    GroupBox3: TGroupBox;
    Label6: TLabel;
    Edit2: TEdit;
    ComboBox1: TComboBox;
    Edit3: TEdit;
    Edit8: TEdit;
    ComboBox11: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    ComboBox2: TComboBox;
    ComboBox3: TComboBox;
    Label13: TLabel;
    Edit4: TEdit;
    Label14: TLabel;
    Edit5: TEdit;
    Label15: TLabel;
    Label16: TLabel;
    ComboBox4: TComboBox;
    Label17: TLabel;
    ComboBox5: TComboBox;
    procedure FormActivate(Sender: TObject);
  private
    procedure Preparar_Janela;
  public
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;
  end;

var
  CombinarCanais: TCombinarCanais;

implementation

{$R *.DFM}

function TCombinarCanais.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
begin
  preparar_janela;
  ShowModal;

  DefinirParametros:= ModalResult;

end;

procedure TCombinarCanais.FormActivate(Sender: TObject);
begin
  Preparar_Janela;

end;

procedure TCombinarCanais.Preparar_Janela;
const
  arr_w1  :array[0..4] of integer = (30,35,70,200,70);
  arr_desc:array[0..4] of string = ('Can',' Ativo','Mnemo','Descricao','Unidade');

var i1:integer;

begin
  for i1:=0 to 4 do
  begin
    Tabela1.ColWidths[i1]:=arr_w1[i1];
    Tabela1.Cells[i1,0]:=arr_desc[i1];
  end;



end;

end.
