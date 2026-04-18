unit form_configurar_impr;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TConfigurar_imprimir = class(TForm)
    Label1: TLabel;
    edit_titulo: TEdit;
    Label2: TLabel;
    edit_subtitulo: TEdit;
    Label3: TLabel;
    edit_folha: TEdit;
    Label4: TLabel;
    edit_data: TEdit;
    Label5: TLabel;
    edit_elaborador: TEdit;
    Label7: TLabel;
    edit_comentario: TEdit;
    button_ok: TBitBtn;
    GroupBox1: TGroupBox;
    edit_obs1: TEdit;
    edit_obs2: TEdit;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edit_obs3: TEdit;
    GroupBox2: TGroupBox;
    OpenDialog1: TOpenDialog;
    edit_bitmap: TEdit;
    Button1: TButton;
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;


var
  Configurar_imprimir: TConfigurar_imprimir;

implementation

{$R *.DFM}

procedure TConfigurar_imprimir.FormActivate(Sender: TObject);
begin
  edit_titulo.SetFocus;

end;


procedure TConfigurar_imprimir.FormCreate(Sender: TObject);
begin
  edit_titulo.MaxLength:=50;
  edit_subtitulo.maxlength:=50;
  edit_folha.MaxLength:=8;
  edit_data.maxlength:=10;
  edit_elaborador.maxlength:=15;
  Edit_obs1.MaxLength:=70;
  edit_obs2.MaxLength:=70;
  edit_obs3.MaxLength:=70;
  edit_comentario.MaxLength:=120;
end;

procedure TConfigurar_imprimir.RadioButton1Click(Sender: TObject);
begin
  with opendialog1 do
  begin
    filename:='*.bmp';
    if Execute then edit_bitmap.Text:=filename;
  end;
end;

procedure TConfigurar_imprimir.Button1Click(Sender: TObject);
begin
  with opendialog1 do
  begin
    filename:='*.bmp';
    if Execute then edit_bitmap.Text:=filename;
  end;
end;

end.
