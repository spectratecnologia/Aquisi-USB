unit Fat2Mat_Prep_impressao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons;

type
  TFat2MatPrepImpressao = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBox2: TGroupBox;
    Rainflow1: TCheckBox;
    Dano1: TCheckBox;
    Combinado1: TCheckBox;
    Opcao1: TRadioGroup;
    PrinterSetupDialog1: TPrinterSetupDialog;
    BitBtn3: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Titulo: TEdit;
    obs: TEdit;
    cp1: TEdit;
    cp2: TEdit;
    cp3: TEdit;
    opcao2: TRadioGroup;
    centralizatit: TCheckBox;
    procedure BitBtn3Click(Sender: TObject);
    procedure opcao2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
  public

    function executar(var tit_cent:boolean;
                      var tip1,canal1,marg1:byte;
                      var tit0,obs1,msg1,msg2,msg3:string):boolean;


  end;

var
  Fat2MatPrepImpressao: TFat2MatPrepImpressao;

implementation

{$R *.DFM}


function TFat2MatPrepImpressao.executar(var tit_cent:boolean;
                                        var tip1,canal1,marg1:byte;
                                        var tit0,obs1,msg1,msg2,msg3:string):boolean;
begin
  executar:=false;

  if not PrinterSetupDialog1.Execute then exit;

  rainflow1.Visible:= (tip1<2);
  dano1.Visible:= (tip1<2);
  combinado1.Visible:= (tip1<2);

  Titulo.Text:=tit0;
  obs.Text:=obs1;
  cp1.text:=msg1;
  cp2.text:=msg2;
  cp3.text:=msg3;


  Opcao1.ItemIndex:=0; //canal1;
  Opcao2.ItemIndex:=marg1;  // ## inicia sem margem

  Rainflow1.checked := (tip1=0);
  dano1.Checked     := (tip1=1);
  Combinado1.Checked:= false;

  ShowModal;

  if ModalResult=MrOk then
  begin
    executar:=true;
    canal1:=Opcao1.ItemIndex;
    marg1:= Opcao2.ItemIndex;   if marg1=1 then inc(marg1);
    tip1:=0;
    if Rainflow1.Checked then tip1:=1;
    if Dano1.Checked then tip1:=tip1+10;
    if combinado1.Checked then tip1:=tip1+100;

    tit0 := Titulo.Text;
    obs1 := obs.Text;
    msg1 := cp1.text;
    msg2 := cp2.text;
    msg3 := cp3.text;


  end;
end;


procedure TFat2MatPrepImpressao.BitBtn3Click(Sender: TObject);
begin
  PrinterSetupDialog1.Execute;
end;

procedure TFat2MatPrepImpressao.opcao2Click(Sender: TObject);
begin
  if opcao2.ItemIndex=1 then
  begin
    titulo.Enabled:=true;
    obs.Enabled:=true;
    cp1.Enabled:=true;
    cp2.Enabled:=true;
    cp3.Enabled:=true;
    centralizatit.Enabled:=true;
    Label1.Enabled:=true;
    Label2.Enabled:=true;
    Label3.Enabled:=true;
    Label4.Enabled:=true;
    Label5.Enabled:=true;
  end
  else
  begin
    titulo.Enabled:=false;
    obs.Enabled:=false;
    cp1.Enabled:=false;
    cp2.Enabled:=false;
    cp3.Enabled:=false;
    centralizatit.Enabled:=false;
    Label1.Enabled:=false;
    Label2.Enabled:=false;
    Label3.Enabled:=false;
    Label4.Enabled:=false;
    Label5.Enabled:=false;
  end;
end;

procedure TFat2MatPrepImpressao.FormCreate(Sender: TObject);
begin
  left:=100;
  top:=100;
end;

end.
