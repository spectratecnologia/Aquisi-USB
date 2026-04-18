unit Preparar_COH;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, StdCtrls, Buttons,structure;

type
  TPrepararCoerencia = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    NomeArquivo1: TEdit;
    NomeArquivo2: TEdit;
    NumPontosFrame: TComboBox;
    TipoJanela: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox2: TGroupBox;
    OpenDialog1: TOpenDialog;
    EditOverlap: TEdit;
    procedure NomeArquivo1DblClick(Sender: TObject);
    procedure NomeArquivo2DblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);

    procedure ChecaOverlap(Sender: TObject);
    procedure EditOverlapKeyPress(Sender: TObject; var Key: Char);

  private

    Overlap:integer;

  public
    { Public declarations }
    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararCoerencia: TPrepararCoerencia;

implementation

uses Rotinas_Uteis;

{$R *.DFM}


procedure TPrepararCoerencia.FormActivate(Sender: TObject);
var s1:string;
begin
  with ParametrosCalculo^ do
  begin
    tipo_entrada:=1;
    tipo_calculo:=403;   { 1:PSD; 2; cross; 3: coerencia }
    infile1:='';
    infile2:='';
    outfile:='';

    Overlap:=Porc_Overlap;
    str(Overlap:4,s1);             EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;       EditOverlap.SelLength:=4;

    NumPontosFrame.ItemIndex:=npt_calculo;
    TipoJanela.ItemIndex:=Tipo_Janela;
  end;
end;

procedure TPrepararCoerencia.NomeArquivo1DblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then NomeArquivo1.Text:=OpenDialog1.FileName;
end;

procedure TPrepararCoerencia.NomeArquivo2DblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.COH';
  if OpenDialog1.Execute then NomeArquivo1.Text:=OpenDialog1.FileName;
end;



function TPrepararCoerencia.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);
  { devo criar o formulario depois }


  
  ParametrosCalculo^:=reg1^;
  showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;


procedure TPrepararCoerencia.ChecaOverlap(Sender: TObject);
var s1:string;
    n1:integer;
begin
  s1:= EditOverlap.Text;
  if Converte_string_inteiro(s1,n1) then
  begin
    if n1>99 then n1:=99 else if n1<0 then n1:=0;
    Overlap:=n1;
    str(Overlap:4,s1);                EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;          EditOverlap.SelLength:=4;
  end;
end;

procedure TPrepararCoerencia.EditOverlapKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaOverlap(Self);{ cr }
end;



end.
