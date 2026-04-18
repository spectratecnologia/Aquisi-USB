unit AQPC7_USB;

interface

uses Classes,Windows,Structure; //_Reduzido;

const
  MAX_BUFF_MEM = 64;
  Tamanho_Pacote_AD = 512; //4096;
  Tamanho_Pacote_DA = 512;
  USB_TIMEOUT = 25;

type
  Rec_Cal_AQPC7 = record
    V_Min,         // word que representa -10 V
    V_Zero,        // word que representa 0 V
    V_Max:word;    // word que representa +10V
    K_Neg, K_Pos: single;  // fatores de correção da curva positiva e negativa
  end;

  Reg_Cal_AQPC7 = record
    Cal_DA:array[1..16] of Rec_Cal_AQPC7;
    CAL_AD:array[1..32] of REC_CAL_AQPC7;
  end;

var
  // variaveis dos dados AD ****************************************************
  AD_USB_Erro : integer = 0;                        // indica erro na recepção dos dados AD pela USB
  AD_USB_TH_OK: boolean = false;                    // indica que a TH de recepção está ativa
  AD_buff_OK:boolean = false;                       // indica se o buffer de AD está alocado em memória
  AD_Buff_USB : Cardinal;                           // Buffer sendo preenchido pela TH de AD
  AD_Buff_File: Cardinal;                           // Ultimo buffer AD escrito para disco
  AD_pos_buff : Cardinal;                           // posicao do ultimo ponto lido pelo AD
  AD_Buffer0  : array [1..MAX_BUFF_MEM] of    ptr_ivetor_dados; // buffer de dados recebidos do AD

  Pontos_Recebidos  : Cardinal;                     // total de pontos já recebidos pelo AD  pt*nc
  Pontos_Programados: Cardinal;                     // Pontos programdos para o teste        pt*nc

  // variaveis dos dados DA ****************************************************
  DA_USB_Erro    : integer = 0;                     // indica erro na transmissão dos dados DA pela USB
  DA_USB_TH_OK   : boolean = false;                 // indica que a TH de transmissão está ativa
  DA_buff_OK     : boolean = false;                 // indica se o buffer de DA está alocado em memória
  DA_Buff_USB    : integer;                         // Buffer sendo enviado pela TH de DA - posição no buffer em memória
  DA_Buff_File   : integer;                         // Posição do Ultimo buffer DA lido do disco no vetor em memória
  DA_Buff_Lido   : integer;                         // Ultimo bloco lido do arquivo - incremental e pode ser > 128
  DA_Buffer      : array [1..MAX_BUFF_MEM] of ptr_wvetor_dados; // buffer de dados a serem enviados para DA
  DA_max_pt_buff : integer_arr128;                             // total de pontos válidos no buffer atual do DA - inserido por causa das repetições - oultimo buffer pode acabar no meio.
  DA_Buff_Extra  : boolean;                         // indica se consegui enviar o buffer extra ddde DA
  DA_Buff_Last   : integer;                         // posição do último ponto de DA enviado. Global porque quando aborto preciso saber a posicao atual
  DA_pos_Last    : integer;
  DA_env_Last    :integer;

  Pontos_Enviados    : Cardinal;
  MAx_Pontos_Enviados: Cardinal;


  Teste_Terminado: Boolean = true; // indica que o total de dados esperados pelo AD foram atingidos.


function  USB_Inicializar: Boolean;
procedure USB_Terminar;

function  USB_PedeCalibracao(var Calib: Reg_Cal_AQPC7):boolean;
function  USB_PedeStatus: boolean;
function  USB_FIFO_ACK:boolean;   // após um overrun, é necessário ler o status e enviar um ACK
function  esvazia_FIFO_AD:boolean;

function  USB_Seta_DA (val1: word_arr08):boolean;
function  USB_LeAD   (var val1: integer_arr16):boolean;
function  USB_Pontos_DA:integer;

function  USB_Start_Stop(enable_ad: Boolean; enable_da: Boolean) : Boolean;
{function  USB_FIFO_DAC:integer;
function  USB_
 }
function  Program_Test(AD_ok, DA_ok:boolean; AD_nchn,DA_nchn:integer; freq_amo:single):boolean;
function  Start_Test(AD_ok, DA_ok:boolean):boolean;

procedure terminar_Threads_AD_DA;


implementation

uses Dialogs;

type

  Thread_Receber = class(TThread)
  protected
     procedure Execute; override;
  end;

  Thread_Enviar = class(TThread)
  protected
     procedure Execute; override;
  end;




var
  USB_OK:boolean = false;
  TH_AD : Thread_Receber;
  TH_DA : Thread_Enviar;

  AD_max_pt_buff     : cardinal;                    // maximo indice dos pontos por buffer AD

  Status_FIFO, Overrun_dt, GPO_Fault, Trigger_ext1, Trigger_ext2:boolean;  // variaveis de status da AQPC

function  USBDevice_new(hnd: THandle): Boolean; cdecl; far; external 'usb.dll';
procedure USBDevice_destroy(); cdecl; far; external 'usb.dll';
function  USBDevice_Open(d: UCHAR): Boolean; cdecl; far; external 'usb.dll';
function  USBDevice_DeviceCount(): Integer; cdecl; far; external 'usb.dll';
function  USBDevice_VendorID(): Integer; cdecl; far; external 'usb.dll';
function  USBDevice_ProductID(): Integer; cdecl; far; external 'usb.dll';
function  USBDevice_LastLen(ep: Integer): Integer; cdecl; far; external 'usb.dll';
procedure USBDevice_Close(); cdecl; far; external 'usb.dll';
function  USBEndPoint_XferData(buf: PByte; len: Longint; ep: Integer): Boolean; cdecl; far; external 'usb.dll';
procedure USBEndPoint_SetTimeout(ep: Integer; timeout: Integer); cdecl; far; external 'usb.dll';


//******************************************************************************
function Swap_Word (data_in : word) : word;
var i : integer;
    data_out : word;
begin
   data_out := 0;
   for I := 0 to 15 do
      if ((data_in and (1 shl i)) <> 0 ) then
         data_out := data_out + 1 shl (15 - i);
   result := data_out;
end;

//******************************************************************************
function Hi2(x: Integer): Integer;
begin
     result := (x and $FFFF0000) shr 16;
end;

//******************************************************************************
function Lo2(x: Integer): Integer;
begin
     result := (x and $0000FFFF);
end;

//*********************************************************************************************************************
//*********************************************************************************************************************
// Threads - 8/9/2009 - implementação OK - Testar

//******************************************************************************
procedure Thread_Receber.Execute;
var
    resultado: Boolean;
    tamanho: Integer;
    buf: PByte;

    i1 : Integer;
    num_amostras: Integer;
    w : System.Word;
    pw: System.PWord;

    conta_erro:integer;

begin
  // Variaveis AD globais
  AD_USB_TH_OK:=true;
  AD_USB_Erro:=0;
  AD_Buff_USB := 1;
  AD_Buff_File:=1;
  AD_pos_buff :=1;
  Pontos_recebidos:=0;


  // variaveis locais
  buf := GetMemory(Tamanho_Pacote_AD);

  conta_erro := 0;
  tamanho    :=0;

  while not ((Terminated) or (Teste_Terminado and (tamanho=0))) do
  begin
    resultado := USBEndPoint_XferData(buf,Tamanho_Pacote_AD,3);
    tamanho   := USBDevice_LastLen(3);

    if (not Teste_Terminado) then  // se o teste terminou só estou esvaziando a FIFO do USB até tamanho ser zero
    begin
      if Resultado then
      begin
        if (tamanho > 0) then
        begin
          num_amostras := Trunc(tamanho/2);
          pw := System.PWord(buf);
          for i1 := 1 to num_amostras do
          begin
            w := pw^;
            AD_Buffer0[AD_Buff_USB]^[AD_pos_buff] :=  Swap_Word(Swap(w)) - $8000;  // faço isto para poder usar smallint
            Inc(pw);

            Inc(AD_pos_buff);
            if (AD_pos_buff > AD_Max_Pt_Buff) then
            begin
              AD_pos_buff := 1;
              if( AD_Buff_USB < MAX_BUFF_MEM) then inc(AD_Buff_USB) else AD_Buff_USB:= 1;
              if (AD_Buff_USB = AD_Buff_File) then
              begin
                AD_USB_Erro := 1;
                Self.Terminate;
              end;
            end;

            Inc(Pontos_Recebidos);
            if (Pontos_Programados>0) and (Pontos_Recebidos>=Pontos_Programados) then
            begin
              USB_Start_Stop(false,false);
              Teste_Terminado:=true;
              tamanho:=0;
            end;
          end;

        end
        else sleep(100);    // para nao ficar feito louco lendo se não vem nada

        conta_erro:=0;
      end
      else
      begin
        Inc(conta_erro);
        if (conta_erro> USB_TIMEOUT) then
        begin
          AD_USB_Erro := 2;
          Self.Terminate;
        end
        else sleep(100);
      end;
    end;
  end;
  FreeMemory(buf);
  AD_USB_TH_OK:=false;
end;

//******************************************************************************
procedure Thread_Enviar.Execute;
var 
    resultado: boolean;

    buf: PByte;
    pb : PByte;
    i1 : Integer;
    w : System.Word;
    num_amostras: Integer;
    pos_buff : integer;

begin
  DA_USB_TH_OK:=true;
  DA_USB_Erro :=0;
  DA_Buff_USB :=1;
  DA_Buff_Extra:=false;

  Pontos_Enviados:=0;


  buf := GetMemory(Tamanho_Pacote_DA);

  pos_buff := 1;

  DA_Buff_last := DA_Buff_USB;
  DA_pos_last  := pos_buff;
  Da_env_last:=Pontos_enviados;

  while not ((Terminated) or Teste_Terminado) do
  begin
    num_amostras := Tamanho_Pacote_DA div 2;
    pb := buf;
    for i1 := 1 to num_amostras do
    begin

      w := DA_Buffer[DA_Buff_USB]^[pos_buff];

      if (pontos_enviados>=Max_Pontos_enviados-1) then w:=32765;

      pb^ := Lo(w);
      inc(pb);
      pb^ := Hi(w);
      Inc(pb);

      Inc(pos_buff);
      if (pos_buff > DA_max_pt_buff[DA_Buff_USB]) then
      begin
        if( DA_Buff_USB < MAX_BUFF_MEM) then inc(DA_Buff_USB) else DA_Buff_USB:= 1;
        pos_buff:=1;
      end;

      Inc(Pontos_Enviados);
      if (pontos_enviados>Max_pontos_enviados) then
      begin
        Self.Terminate;
        break;
      end;
    end;

    repeat
      resultado:= USBEndPoint_XferData(buf,Tamanho_Pacote_DA,4);
      if not resultado then sleep(10);    // Buffers DA cheios
    until (resultado or Terminated);

    if resultado then
    begin
      DA_Buff_last := DA_Buff_USB;
      DA_pos_last  := pos_buff;
      DA_env_Last  := Pontos_Enviados;
    end;
  end;

  // ver o que acontece !!!!!!!!!    - gera um saldo de 512 bytes quando leio o ultimo ponto do DA

  resultado:= USBEndPoint_XferData(buf,Tamanho_Pacote_DA,4);
  DA_Buff_Extra:=resultado;

  FreeMemory(buf);
  DA_USB_TH_OK:=false;
end;

//*********************************************************************************************************************
//*********************************************************************************************************************
// Programação USB
//******************************************************************************
function USB_Inicializar : Boolean;
var
  total: Integer;
  i1: Integer;
begin
  if USB_OK then result:=true
  else
  begin

    USBDevice_new(0);
    total := USBDevice_DeviceCount();
    for i1 := 0 to total do
    begin
      USBDevice_Open(i1);   // Open automatically  calls Close(  ) if necessary
      if (USBDevice_VendorID() = $AFFF) and (USBDevice_ProductID() = $0007) then break
      else USBDevice_close();
    end;
    if not ((USBDevice_VendorID() = $AFFF) and (USBDevice_ProductID() = $0007)) then
    begin
      USBDevice_destroy();
      result := False;
    end
    else
    begin
      result := True;
      USBEndPoint_SetTimeout(1,1000);
      USBEndPoint_SetTimeout(2,1000);
      USBEndPoint_SetTimeout(3,1000);
      USBEndPoint_SetTimeout(4,1000);
      USB_OK:=true;
    end;
  end;
end;

//******************************************************************************
procedure USB_Terminar;
var i1:integer;
begin
  if USB_OK then
  begin
    USBDevice_Close();
    USBDevice_destroy();
    USB_OK:=false;
  end;
end;

//******************************************************************************
function  USB_PedeCalibracao(var Calib: Reg_Cal_AQPC7):boolean;
var
   pacote: array[0..64] of Byte;
   prv_Cal: Reg_Cal_AQPC7;
   i0,i1:integer;
   bool1:boolean;
begin
  for i1:=1 to 16 do
    with prv_Cal.Cal_DA[i1] do
    begin
      V_Min := 0;
      V_Zero:= 32767;
      V_Max := 65535;
      K_Neg := 1;
      K_Pos := 1;
    end;

  for i1:=1 to 32 do
    with prv_Cal.Cal_AD[i1] do
    begin
      V_Min := 0;
      V_Zero:= 32767;
      V_Max := 65535;
      K_Neg := 1;
      K_Pos := 1;
    end;

  Calib:=prv_cal;

  if USB_OK then
  begin
    fillchar(pacote,sizeof(pacote),0);
    pacote[0] := $60;
    pacote[1] := $00;   // main memory
    pacote[2] := 16;    // inicio do campo com a data de calibracao
    pacote[3] := 3;
    USBEndPoint_XferData(@pacote, 4, 2);

    pacote[0]:=0;
    USBEndPoint_XferData(@pacote, 4, 1);

    if (pacote[0] = $60) then // li a data s
    begin
      fillchar(pacote,sizeof(pacote),0);
      pacote[0] := $60;
      pacote[1] := $00;   // main memory
      pacote[2] := 19;    // inicio do campo com dados do DA
      pacote[3] := 48-1;
      USBEndPoint_XferData(@pacote, 4, 2);

      pacote[0]:=0;
      USBEndPoint_XferData(@pacote, 48, 1);
      bool1:=(pacote[0] = $60);
      if bool1 then
      begin
        for i1:=0 to 7 do                     // tabela dos DAs
          with prv_cal.Cal_DA[i1+1] do
          begin
            V_Min := pacote[6*i1+1]*256 + pacote[6*i1+2] - 1; // - 5;
            V_Zero:= pacote[6*i1+3]*256 + pacote[6*i1+4];
            V_Max := pacote[6*i1+5]*256 + pacote[6*i1+6] + 2; // + 20;

            K_Neg:= (V_Zero - V_Min ); if bool1 then bool1:=(K_Neg>30000);   if bool1 then K_Neg:=K_Neg/32767; ///K_Neg;
            K_Pos:= (V_Max -  V_Zero); if bool1 then bool1:=(K_Pos>30000);   if bool1 then K_Pos:=K_Pos/32767; ///K_Pos;

           // K_Neg:= (V_Max - V_Min ); if bool1 then bool1:=(K_Neg>30000);   if bool1 then K_Neg:=K_Neg/65535; //32767; ///K_Neg;

            if bool1 then V_Zero:= V_Zero - 0 else break;   // preciso ver com o guga porque ´preciso subtrair
          end;

        i0:=0;
        while (i0<2) and bool1 do
        begin
          fillchar(pacote,sizeof(pacote),0);
          pacote[0] := $60;
          pacote[1] := $00;   // main memory
          pacote[2] := 67 + i0*48;    // inicio do campo com dados do DA
          pacote[3] := 48-1;
          USBEndPoint_XferData(@pacote, 4, 2);

          pacote[0]:=0;
          USBEndPoint_XferData(@pacote, 48, 1);
          if (pacote[0] <> $60) then bool1:=false // Erro na Leitura
          else
          begin
            for i1:=0 to 7 do
              with prv_cal.CAL_AD[ i0*8+i1+1 ] do // tabela dos ADs
              begin
                V_Min := pacote[ 6*i1+1 ]*256 + pacote[ 6*i1+2 ];
                V_Zero:= pacote[ 6*i1+3 ]*256 + pacote[ 6*i1+4 ];
                V_Max := pacote[ 6*i1+5 ]*256 + pacote[ 6*i1+6 ] + 1;

                K_Neg:= (V_Zero - V_Min ); if bool1 then bool1:=(K_Neg>30000);   if bool1 then K_Neg:=K_Neg/32767;
                K_Pos:= (V_Max -  V_Zero); if bool1 then bool1:=(K_Pos>30000);   if bool1 then K_Pos:=K_Pos/32767;

                if bool1 then V_Zero:= V_Zero + 0 else break;   // preciso ver com o guga porque ´preciso subtrair
              end;
          end;
          inc(i0);
        end;

        if bool1 then Calib:=prv_cal;

      end;
    end;
  end;

  USB_PedeCalibracao := true;

end;

//******************************************************************************
function USB_PedeStatus: boolean;
var pacote: array [0..5] of Byte;
begin
  if USB_OK then
  begin
    pacote[0] := $00;
    USBEndPoint_XferData(@pacote, Length(pacote), 2);

    pacote[0]:= 0;
    USBEndPoint_XferData(@pacote, 6, 1);
    if (pacote[0]=0) then
    begin
      Status_FIFO  := (pacote[1]<>0); // Status_FIFO
      Overrun_dt   := (pacote[2]<>0); // dt_overrun
      GPO_Fault    := (pacote[3]<>0); // GPO_fault
      Trigger_ext1 := (pacote[4]<>0); // Trigger externo 1
      Trigger_Ext2 := (pacote[5]<>0); // Trigger externo 2
      Result:=true;
    end
    else Result := false;
  end
  else Result := false;
end;

//******************************************************************************
function USB_FIFO_ACK() : Boolean;         // manda FIFO_ACK
var pacote: array [0..0] of Byte;
begin
  if USB_OK then
  begin
    Status_FIFO  := false;
    Overrun_dt   := false;
    GPO_Fault    := false;
    Trigger_ext1 := false;
    Trigger_Ext2 := false;

    pacote[0] := $24;
    USBEndPoint_XferData(@pacote, Length(pacote), 2);

    pacote[0]:= 0;
    USBEndPoint_XferData(@pacote, 1, 1);
    Result :=  (pacote[0] = $24);
  end
  else Result := false;
end;

//******************************************************************************
function esvazia_FIFO_AD:boolean;
var i1:integer;
    tamanho: Integer;
    buf: PByte;
    resultado: Boolean;
begin
  esvazia_FIFO_AD:=false;
  if USB_Start_Stop(false,false) then
  begin
    buf := GetMemory(Tamanho_Pacote_AD);
    i1:=-1;
    repeat
      sleep(1);
      resultado := USBEndPoint_XferData(buf,Tamanho_Pacote_AD,3);
      tamanho   := USBDevice_LastLen(3);

    until (tamanho=0) or (i1>10);
    FreeMemory(buf);
    esvazia_FIFO_AD := (i1<10);
  end;
end;

//******************************************************************************
function  USB_Seta_DA (val1: word_arr08):boolean;
var
   pacote: array[0..16] of Byte;
   i1:integer;
begin
   if USB_OK then
   begin
     fillchar(pacote, sizeof(pacote),0);
     pacote[0] := $28;
     for i1:=1 to 8 do //
     begin
       pacote [2*i1-1] := Lo(val1[i1]);
       pacote [2*i1  ] := Hi(val1[i1]);
     end;

     USBEndPoint_XferData(@pacote, 17, 2);

     pacote[0]:=0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $28);
   end
   else Result:=false;
end;

//******************************************************************************
function  USB_Pontos_DA:integer;
var
   pacote: array[0..3] of Byte;
   i1:integer;
begin
  Result := -1;
   if USB_OK then
   begin
     fillchar(pacote, sizeof(pacote),0);
     pacote[0] := $29;

     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:=0;
     USBEndPoint_XferData(@pacote, 3, 1);
     if (pacote[0] = $29) then Result:= (pacote[1]*256 + pacote[2]) div 2;
   end;
end;

//******************************************************************************
function  USB_LeAD   (var val1:integer_arr16):boolean;
var
   pacote: array[0..32] of Byte;
   i1,i2:integer;
   bool1:boolean;
   w : Word;

begin
  USB_LeAD:=false;
   if USB_OK then
   begin
     fillchar(pacote, sizeof(pacote),0);
     pacote[0] := $27;
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:=0;
     USBEndPoint_XferData(@pacote, 1, 1);
     if(pacote[0] = $27) then
     begin

       bool1 := USBEndPoint_XferData(@pacote,Tamanho_Pacote_AD,3);
       i2 := USBDevice_LastLen(3);

       for i1:=0 to 15 do //
       begin
         w:= (pacote [2*i1]*256 + pacote [2*i1+1]);
         val1[i1+1] :=  Swap_Word(w);
       end;
       USB_LeAD:=true;
     end;
  end;
end;

//******************************************************************************
function USB_ConfiguraFreqAmost(freq_amostragem: Double) : Boolean;
var
   pacote: array[0..4] of Byte;
   freq: cardinal;
begin
   if USB_OK then
   begin
     freq := Trunc(freq_amostragem*100);        // ATENÇÂO  - CORRIGIR DEPOIS
     pacote[0] := $20;
     pacote[1] := Hi(Hi2(freq));
     pacote[2] := Lo(Hi2(freq));
     pacote[3] := Hi(Lo2(freq));
     pacote[4] := Lo(Lo2(freq));
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:=0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $20);
   end
   else Result:=false;
end;

//******************************************************************************  burst_mode é Burst = true e Single = false
function USB_ConfiguraMode(burst_mode:boolean) : Boolean;
var
   pacote: array [0..1] of Byte;
begin
   if USB_OK then
   begin
     pacote[0] := $23;
     if burst_mode then pacote[1] := 1  else  pacote[1] := 0;
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:= 0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $23);
   end
   else Result:=false;
end;

//******************************************************************************  ultimo_canal varia de 1 a 32
function USB_ConfiguraCanaisAtivosAD(ultimo_canal : integer) : Boolean;
var pacote: array [0..1] of Byte;
begin
   if USB_OK and (ultimo_canal>0) then
   begin
     AD_Max_pt_buff := (32768 div ultimo_canal) * ultimo_canal;

     pacote[0] := $25;
     pacote[1] := ultimo_canal-1;
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:= 0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $25);
   end
   else Result:=false;
end;

//******************************************************************************  ultimo_canal varia de 1 a 16
function USB_ConfiguraCanaisAtivosDA(ultimo_canal : integer) : Boolean;
var pacote: array [0..1] of Byte;
begin
   if USB_OK and (ultimo_canal>0) then
   begin

     pacote[0] := $26;
     pacote[1] := ultimo_canal-1;
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:= 0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $26);
   end
   else Result:=false;
end;

//******************************************************************************
function USB_Start_Stop(enable_ad: Boolean; enable_da: Boolean) : Boolean;
var
   pacote: array [0..2] of Byte;
begin
   if USB_OK then
   begin
     pacote[0] := $21;
     if enable_da then pacote[1] := 1 else pacote[1] := 0;
     if enable_ad then pacote[2] := 1 else pacote[2] := 0;
     USBEndPoint_XferData(@pacote, Length(pacote), 2);

     pacote[0]:= 0;
     USBEndPoint_XferData(@pacote, 1, 1);
     Result := (pacote[0] = $21);
   end
   else Result:=false;
end;

//******************************************************************************
function USB_FIFO_Reset() : Boolean;         // Resseta a FIFO
var pacote: array [0..0] of Byte;
begin
  if USB_OK then
  begin
    pacote[0] := $2A;
    USBEndPoint_XferData(@pacote, Length(pacote), 2);

    pacote[0]:= 0;
    USBEndPoint_XferData(@pacote, 1, 1);
    Result :=  (pacote[0] = $2A);
  end
  else Result := false;
end;


//*********************************************************************************************************************
//*********************************************************************************************************************
// Configuração do teste
//******************************************************************************
function Program_Test(AD_ok, DA_ok:boolean; AD_nchn, DA_nchn:integer; freq_amo:single):boolean;
var bool1:boolean;
    i1:integer;
begin

  esvazia_FIFO_AD();

  bool1:=USB_FIFO_Reset();
  if bool1 then
  begin
    bool1:= USB_FIFO_ACK;
    if bool1 then
      if USB_ConfiguraFreqAmost(freq_amo) then
      begin
        if AD_ok then bool1:=USB_ConfiguraCanaisAtivosAD(AD_nchn);
        if DA_ok and bool1 then bool1:= USB_ConfiguraCanaisAtivosDA(DA_nchn);

        if bool1 then bool1:=USB_ConfiguraMode(true);

        Teste_Terminado:=false;

        if DA_ok and bool1 then
        begin

          TH_DA   := Thread_Enviar.Create(true);
          TH_DA.Priority := tpHighest;
          TH_DA.FreeOnTerminate:=true;
          TH_DA.Resume;
        end;
      end;
  end;
  sleep(10);
  Program_Test:=bool1;
end;

//******************************************************************************
function Start_Test(AD_ok, DA_ok:boolean):boolean;
var bool1:boolean;
    i1:integer;
begin
  bool1 := USB_Start_Stop(AD_ok,DA_ok);
  if bool1 then
  begin

    if AD_ok then
    begin
      TH_AD := Thread_Receber.Create(true);
      TH_AD.Priority := tpTimeCritical;
      TH_AD.FreeOnTerminate:=true;
      TH_AD.Resume;
    end;

  end;

  Start_test:=bool1;
end;

//******************************************************************************
procedure terminar_Threads_AD_DA;
var i1:integer;
begin
   sleep(100);
   if AD_USB_TH_OK then TH_AD.Terminate;
   if DA_USB_TH_OK  then TH_DA.Terminate;

   sleep(100);

   if AD_buff_OK then
     for i1:=1 to MAX_BUFF_MEM do begin dispose(AD_Buffer0[i1]);  AD_Buffer0[i1]:=nil;  end;

   if DA_buff_OK then
     for i1:=1 to MAX_BUFF_MEM do begin dispose(DA_Buffer[i1]);   DA_Buffer[i1]:=nil;   end;

  AD_Buff_ok:=false;
  DA_Buff_OK:=false;

  USB_FIFO_Reset();

end;



end.


