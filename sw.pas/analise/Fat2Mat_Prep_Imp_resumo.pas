unit Fat2Mat_Prep_Imp_resumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TPrepararImpressaoResumo = class(TForm)
    opcao2: TRadioGroup;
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
    centralizatit: TCheckBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    PrinterSetupDialog1: TPrinterSetupDialog;
    procedure BitBtn3Click(Sender: TObject);
    procedure opcao2Click(Sender: TObject);
  private
    { Private declarations }
  public
    function executar(var tit_cent:boolean; var marg1:byte;
                      var tit0,obs1,msg1,msg2,msg3:string):boolean;
  end;

var
  PrepararImpressaoResumo: TPrepararImpressaoResumo;

implementation

{$R *.DFM}


function TPrepararImpressaoResumo.executar(var tit_cent:boolean; var marg1:byte;
                                        var tit0,obs1,msg1,msg2,msg3:string):boolean;
begin
  executar:=false;

  if not PrinterSetupDialog1.Execute then exit;

  Titulo.Text:=tit0;
  obs.Text:=obs1;
  cp1.text:=msg1;
  cp2.text:=msg2;
  cp3.text:=msg3;


  Opcao2.ItemIndex:=marg1;  // ## inicia sem margem

  ShowModal;

  if ModalResult=MrOk then
  begin
    executar:=true;
    marg1:= Opcao2.ItemIndex;   if marg1=1 then inc(marg1);

    tit0 := Titulo.Text;
    obs1 := obs.Text;
    msg1 := cp1.text;
    msg2 := cp2.text;
    msg3 := cp3.text;
  end;
end;



procedure TPrepararImpressaoResumo.BitBtn3Click(Sender: TObject);
begin
  PrinterSetupDialog1.Execute;
end;

procedure TPrepararImpressaoResumo.opcao2Click(Sender: TObject);
begin
  titulo.Enabled        := (opcao2.ItemIndex=1);
  obs.Enabled           := (opcao2.ItemIndex=1);
  cp1.Enabled           := (opcao2.ItemIndex=1);
  cp2.Enabled           := (opcao2.ItemIndex=1);
  cp3.Enabled           := (opcao2.ItemIndex=1);
  centralizatit.Enabled := (opcao2.ItemIndex=1);
  Label1.Enabled        := (opcao2.ItemIndex=1);
  Label2.Enabled        := (opcao2.ItemIndex=1);
  Label3.Enabled        := (opcao2.ItemIndex=1);
  Label4.Enabled        := (opcao2.ItemIndex=1);
  Label5.Enabled        := (opcao2.ItemIndex=1);
end;

end.
