unit Grafico_Parametros;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TParametrosGerais = class(TForm)
    Botao_OK: TBitBtn;
    Botao_Cancela: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    texto_titulo: TEdit;
    Label2: TLabel;
    Fonte_Titulo: TComboBox;
    GroupBox2: TGroupBox;
    tit_negrito: TCheckBox;
    tit_italico: TCheckBox;
    tit_sublinhado: TCheckBox;
    ColorDialog1: TColorDialog;
    GroupBox6: TGroupBox;
    Label6: TLabel;
    Fonte_Escala: TComboBox;
    Tamanho_Escala: TComboBox;
    GroupBox8: TGroupBox;
    Esc_Italico: TCheckBox;
    Esc_Sublinhado: TCheckBox;
    esc_negrito: TCheckBox;
    Label3: TLabel;
    GroupBox3: TGroupBox;
    CorFundoEscala: TEdit;
    Button0: TButton;
    Visor3: TPanel;
    GroupBox7: TGroupBox;
    CorTexto: TEdit;
    Button1: TButton;
    GroupBox9: TGroupBox;
    Label7: TLabel;
    TituloJanela: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button0Click(Sender: TObject);
    procedure Fonte_TituloChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }



  end;
const
   const_tipo_fonte:array[0..27] of string=('Architecture','Arial','Arial Black','Arial Narrow','AvantGarde Bk BT',
                                      'AvantGarde Md BT','Bookman Old Style','Comic Sans MS','Common Bullets',
                                      'Courier','Courier New','Dom Casual BT','Fences','Fixedsys','Garamond',
                                      'Haethenschweiler','Humanst 521 BT','Impact','Modern','MS Sans Serif',
                                      'MS Serif','MT Extra','News 701 BT','Small Fonts','System','Tahoma','Tecnical','Times New Roman');


var
  ParametrosGerais: TParametrosGerais;
{  texto1,texto2:string;
  negrito_titulo1, negrito_sub1, escala_negrito1:boolean;
  italico_titulo1, italico_sub1, escala_italico1:boolean;
  sublinhado_titulo1, sublinhado_sub1, escala_sublinhado1:boolean;
  cor_titulo, cor_escala:TColor;
  tam_fonte:byte;}

implementation

{uses Form_Fonte1;   }

{$R *.DFM}

procedure TParametrosGerais.FormCreate(Sender: TObject);
var i1:integer;
begin
  ParametrosGerais.Left:=253;
  ParametrosGerais.top:=136;
  For i1:=0 to 27 do
    begin
       Fonte_titulo.Items[i1]:=const_tipo_fonte[i1];
    end;

end;

procedure TParametrosGerais.FormActivate(Sender: TObject);
begin
   texto_titulo.SetFocus;
end;


procedure TParametrosGerais.Button0Click(Sender: TObject);
begin
  colordialog1.execute;
  CorFundoEscala.color:=colordialog1.Color;
end;

procedure TParametrosGerais.Fonte_TituloChange(Sender: TObject);
begin
  Texto_Titulo.Font.Name:=Fonte_titulo.Items.Strings[Fonte_titulo.ItemIndex];
end;


procedure TParametrosGerais.Button1Click(Sender: TObject);
begin
  colordialog1.execute;
  CorTexto.color:=colordialog1.Color;
end;

end.

