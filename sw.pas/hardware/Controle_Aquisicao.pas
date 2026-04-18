unit Controle_Aquisicao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls,Structure, StdCtrls, Buttons;

type
  TControleAquisicao = class(TForm)
    Timer1: TTimer;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private

  public

    procedure Preparar_Seq_AD(tAD:byte; AD_Dig:integer_arr128);
    procedure Ler_Seq_AD     (var tAD:byte;var AD_Dig:integer_arr128);
    procedure Ler_Dados_AD   (var dat1:single_arr128);

    procedure Iniciar_Consulta_AD;
    procedure Terminar_Consulta_AD;

    procedure executar;

  end;


var
  ind_consulta:integer;
  conta2:integer;

  ControleAquisicao: TControleAquisicao;

implementation

uses Rack_basicas, USB_Control; // paralela_basicas;

{$R *.DFM}

{ TControleAquisicao }

type
  TAD_Thread = class(TThread)
  private
  public

    procedure Execute; override;
  end;

var
  ADT1:TAD_Thread;
  Th_ok:boolean;

  AD_Total:integer;
  AD_Seq:integer_arr128;
  AD_Dados:single_arr128;





//************ rotinas de Threads ****************************************************************
procedure TAD_Thread.Execute;
var i1,n1,cn0:integer;
    bool1:boolean;
    AD_int:integer_arr128;
    ADR:single_arr128;

begin
  th_ok:=false;
  bool1:=true;
  repeat
    sleep(100);

    if not Terminated then
    begin
      if USB_Liberada and (AD_Total>0) then
      begin
        try     {bool1:=}ler_valores_ad(n1,AD_int);
        except  bool1:=false;
        end;

        if bool1 and (n1=AD_Total) then // dados OK
        begin
          fillchar(ADR,sizeof(ADR),0);
          for i1:=1 to n1 do
          begin
            cn0:=AD_Seq[i1];
            if (cn0>0) and (cn0<129) then ADR[cn0]:=AD_int[i1]/32768;
          end;
          AD_Dados:=ADR;
        end;
      end;
    end;

  until (not bool1) or terminated;

  th_ok:=true;
end;


//*************************************************************************************************************
procedure TControleAquisicao.Preparar_Seq_AD(tAD: byte; AD_Dig: integer_arr128);
begin
  AD_Total:=tAD;
  AD_Seq:=AD_Dig;
  Configurar_AD_Digital(AD_Total,AD_Seq);
end;

//*************************************************************************************************************
procedure TControleAquisicao.Ler_Seq_AD(var tAD: byte;var AD_Dig: integer_arr128);
begin
  AD_Dig:=AD_Seq;
  tAD:=AD_Total;
end;

//*************************************************************************************************************
procedure TControleAquisicao.Ler_dados_AD(var dat1: single_arr128);
begin
  dat1:=AD_Dados;
end;



//*************************************************************************************************************
procedure TControleAquisicao.Iniciar_Consulta_AD;
begin
  if th_ok then
  begin
    AD_Total:=0;

    ADT1:=TAD_Thread.Create(true);
    ADT1.Priority:=tpNormal;
    ADT1.FreeOnTerminate := True;

    ADT1.Resume;
  end;
end;

//*************************************************************************************************************
procedure TControleAquisicao.Terminar_Consulta_AD;
var ind1:integer;
begin
  ADT1.Terminate;

  ind1:=0;
  while (not th_ok) or (ind1<10) do
  begin
    inc(ind1);
    sleep(10);
  end;
end;



//*************************************************************************************************************
//*************************************************************************************************************
//*************************************************************************************************************
procedure TControleAquisicao.FormCreate(Sender: TObject);
begin
  th_OK:=true;
  AD_Total:=0;
  fillchar(AD_Seq,   sizeof(AD_Seq),0);
  fillchar(AD_Dados, sizeof(AD_Dados),0);
end;

//*************************************************************************************************************
procedure TControleAquisicao.Timer1Timer(Sender: TObject);
var s1:string;
begin
  str(Pontos_Transferidos:5,s1);        Label1.Caption:=s1;
  str(Pos_data_in_byte:5,s1);           Label2.Caption:=s1;
  str(AD_nBuff:5,s1);                      Label3.Caption:=s1;


  str(AD_Dados[1]:10:3,s1);                 Label7.Caption:=s1;
  str(AD_Dados[2]:10:3,s1);                 Label8.Caption:=s1;

end;

//*************************************************************************************************************
procedure TControleAquisicao.executar;
begin
  Timer1.enabled:=true;
  showmodal;
  Timer1.enabled:=false;
end;


//*************************************************************************************************************
procedure TControleAquisicao.BitBtn2Click(Sender: TObject);
begin
  Iniciar_Aquisicao(conf_system^.freq_amost,0);
end;



//*************************************************************************************************************
procedure TControleAquisicao.FormDestroy(Sender: TObject);
begin
  if not th_ok then Terminar_Consulta_AD;
end;






end.


