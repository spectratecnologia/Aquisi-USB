unit Fat2Mat_Remover_Frames;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, OleCtrls, StdCtrls, Buttons, ExtCtrls, RealEdit;

type




  TFat2MatRemoverFrames = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    NomeArquivo1: TEdit;
    NomeArquivo2: TEdit;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    Label7: TLabel;
    Label4: TLabel;
    ProgressBar1: TProgressBar;
    Timer1: TTimer;
    PtTapper: TSEdit;
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelarClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
  public
    procedure executar(fname:string);
  end;

var
  Fat2MatRemoverFrames: TFat2MatRemoverFrames;

implementation

uses structure, file_io;

{$R *.dfm}

{ TFat2MatRemoverFrames }

type
  T_Thread = class(TThread)
  private
  public
    procedure Execute; override;
  end;

var
  TH1:T_Thread;
  t_ok:boolean;
  crono:integer;

{ T_Thread }


procedure T_Thread.Execute;
//  inherited;
var cont1:boolean;
    Param1:ptr_param_calculo;
    selFrame:array[1..32000] of boolean;   { true - blocos a remover }

begin
  new(Param1);
  InicializarParametros(param1);

  param1^.infile1 :=Fat2MatRemoverFrames.NomeArquivo1.Text;
  param1^.outfile :=Fat2MatRemoverFrames.NomeArquivo2.Text;
  param1^.PontosTapper:= Fat2MatRemoverFrames.PtTapper.Value;
  param1^.tipo_calculo:=502; // remover frames

  cont1:=false;
  t_ok:=true;
  crono:=0;
  repeat
    with param1^ do
    begin




    end;










    sleep(10);
    inc(crono);
  until cont1 or terminated or (crono>100);
  t_ok:=false;
  dispose(Param1);


end;


procedure TFat2MatRemoverFrames.executar(fname:string);
var s1:string;

begin
  NomeArquivo1.text:=FName;
  s1:=ChangeFileExt(fname,'');
  NomeArquivo2.Text:=s1+'a.RSP';
  ProgressBar1.Position:=0;

  Label4.Visible:=true;
  ProgressBar1.visible:=true;

  showModal;

end;


procedure TFat2MatRemoverFrames.BtnOKClick(Sender: TObject);
begin
  t_ok:=false;
  TH1:=T_Thread.Create(true);
  TH1.Priority:=tpNormal;    //  tpHighest; //
  TH1.FreeOnTerminate := True;
  TH1.Resume;

  Timer1.Enabled:=true;

end;

procedure TFat2MatRemoverFrames.BtnCancelarClick(Sender: TObject);
begin
  if t_ok then TH1.Terminate
  else ModalResult:=MrCancel;
end;

procedure TFat2MatRemoverFrames.Timer1Timer(Sender: TObject);
begin
  ProgressBar1.Position:=crono;
  ProgressBar1.Update;
  if not t_ok then
  begin
    ModalResult:=MrOk;
//    close;
    Timer1.Enabled:=false;
  end;
end;

end.
