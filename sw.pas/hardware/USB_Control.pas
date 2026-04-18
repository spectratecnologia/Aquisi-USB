unit USB_Control;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, OleCtrls, USB_Basic, ExtCtrls,
  Structure, OleServer;

{ passei para Structure
const
  MAX_RACKS_POSSIVEIS = 1;

  SIZE_BUFF_AD = 32768;
  SIZE_AD_BYTE = 65536;
  TOTAL_BUFFERS_AD = 128;
}

type

  vetor_dados_int      = array[1..SIZE_BUFF_AD] of smallint;       // buffer de dados
  vetor_dados_byte     = array[1..SIZE_AD_BYTE] of byte;
  ptr_vetor_dados_int  = ^vetor_dados_int;
  ptr_vetor_dados_byte = ^vetor_dados_byte;

  buff_cmd_type = array[0..280] of byte;  // um pouco maior que 256 para colocar os bytes do comando e etc

var

  DriverUSB_ok:boolean;
  AD_Buffer:array[1..TOTAL_BUFFERS_AD] of ptr_vetor_dados_int;       // 1 canal a 256 Hz tenho 1000 segundos em memoria
{ estas variaveis são comuns Aos diversos sistemas de aquisição e foram colocados na Unit Structure como variaveis globais
{ AD_nBuff,              // AD_nbuff-buffer atual de AD

  TesteRodando,
  First_Buffer,
  TesteTerminado:boolean;


  Total_Pontos_Aquisicao:integer;
  Pontos_Transferidos:integer;             // pontos inteiros amostrados

  AD_Save:integer;       // ultimo buffer salvo
  Data_Overrun,
  Last_Ponto_Pos,
}

  pos_data_in_byte:integer;                        // bytes amostrados - posicao do ponteiro no buffer
  bytes_pt,
  total_bytes_pt:integer;
  Limpar_novo_Teste:boolean;
  tot_packet_ad:integer;

  inc_libera:integer;
  USB_liberada:boolean;                     //*** EDU *** para gerenciar fila de comandos pela USB Interrupt

  Terminei_Cmd,
  Terminei_AD:boolean;


  Com_Erro_Global:integer;

  Erro_CMD_USB,
  Erro_AD_USB:byte;


  ind_cmd_in:integer;
  ind_ad_in:integer;
  ind_pk_in:integer;


  erro_seq_ad:integer;                      // indicar do total de erros de seq. do packets de AD
  bloco_erro:integer;
  Novo_Teste:boolean;
  nbuffOver:integer;
  Recomecar_Aquisicao:boolean;

  tot_cmd_out:integer;
  tot_cmd_in:integer;

  total_NACK:integer;

type

  TUSBControl = class(TForm)
    Timer1: TTimer;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    My_N:byte;
  public
    WinRTUSB1:TWinRTUsb;

    procedure Iniciar_USB;

    procedure Start_USB;
    procedure Stop_USB;

    procedure Start_Threads;
    procedure Stop_Threads;

  end;


function  Acertar_Packet_size(n1:integer):integer;

function  Enviar_Comando_USB(rack,tipo:byte; var total_bt:integer; var cmd1:buff_cmd_type):byte;

procedure Encerrar_Driver_USB;

//procedure Abortar_USB;

//function Enviar_ACK_AD(rack:byte; total_bt:integer; cmd1:buff_cmd_type):byte;

var
  USBControl: TUSBControl;

implementation

uses Mensagem_erro;

{$R *.dfm}

const
  TO_READ_INT   = 64;   //230;//
//  TO_READ_BULK  =  512; // 2048; // 64; // 512; //2048; //64;    16384; //
  MAX_READ_BULK  =  8192; // 2048; // 64; // 512; //2048; //64;    16384; //


  // ascii definitions

  CH_STX          = Chr($02);  //  '+';  //
  CH_ETX          = Chr($03);  //  '-';  //
  CH_ACK          = chr($06);
  CH_NACK         = chr($15);
  CCR             = chr($0D);  // => cCR=13;

  ASCII_STX       = $02;
  ASCII_ETX       = $04;
  ASCII_BEL       = $07;
  ASCII_BS        = $08;
  ASCII_LF        = $0A;
  ASCII_CR        = $0D;
  ASCII_XON       = $11;
  ASCII_XOFF      = $13;

  ASCII_ACK       = $06;
  ASCII_NACK      = $15;

  hex_to_asc : string[16] = ('0123456789ABCDEF');



type
  TUSB_CMD = class(TThread)    // Comandos
  private
  public
    procedure Execute; override;
    procedure TratarErro;
  end;

  TUSB_AD = class(TThread)    // Dados de Geraçao e Aquisição - BULK
  private
  public
    procedure Execute; override;
    procedure TratarErro;
  end;


var
  DLL_handle:THandle;
  DLL_Ok:boolean;

  USB_CMD:TUSB_CMD;
  USB_AD:TUSB_AD;


  To_Read_Bulk:integer;  // Variavel para configurar o tamanho do Pacote em funcao da taxa de Aquisição


  Aguardando_Retorno:boolean;

  PararUSB:boolean;

  Retorno_cmd_OK:boolean;

  buff_cmd:buff_cmd_type;
  Total_ret_cmd:integer;


  seq_buff:byte;
  seq_buff_OK:boolean;

  AD_Buffer_bt:array[1..TOTAL_BUFFERS_AD] of ptr_vetor_dados_byte;       // 1 canal a 256 Hz tehno 1000 segundos em memoria


//******************************************************************************
//******************************************************************************
//******************************************************************************
// TUSB_CMD

//******************************************************************************
procedure TUSB_CMD.TratarErro;
begin
  Terminate;
  if not terminei_AD then USB_AD.Terminate;

  if not PararUSB then
  begin
    USBControl.My_N:=0;
    USBControl.Timer1.Enabled:=true;
    PararUSB:=true;
  end;
end;


var buf00:array[0..280] of byte;  //   array[0..128] of byte;//

//******************************************************************************
procedure TUSB_CMD.Execute;
var i1:integer;
    buf0:array[0..280] of byte;  //   array[0..128] of byte;//
    er1,tot1:longword;

begin
  Terminei_CMD:=false;
  tot_cmd_out:=0;
  tot_cmd_in:=0;
  Com_Erro_Global:=0;

  while (not Terminated) do
  begin
    if driverUSB_OK and (not PararUSB) then
    begin
      fillchar(buf0,sizeof(buf0),0);
      tot1:=0;

      er1:= USBControl.WinRTUsb1.BulkTransfer(0,TO_READ_INT,@buf0,tot1);
      er1:=GetLastError;
      if not((er1=0) or (er1=997)) then
      begin
        tot1:=0;
        PararUSB:=true;
      end;

      if (tot1=0) or (tot1>TO_READ_INT) or Terminated then
      begin
        if PararUSB then Synchronize(TratarErro);
      end
      else
      begin
        if (buf0[0]<>buf0[tot1-1]) then
        begin
          inc(Erro_CMD_USB);
          if (Erro_CMD_USB>250) then Erro_CMD_USB:=1;
        end
        else
        begin
          if buf0[0]<>ind_cmd_in then
          begin
            ind_cmd_in:=buf0[0];
          end;

          for i1:= 1 to tot1 do buf00[i1]:=buf0[i1];

          if (buf0[1]=$ff) and (buf0[2]=ord('E')) and (buf0[3]=ord('C')) then // mudou alguma coisa no rack
          begin

          end
          else
          begin
            if seq_buff_OK then    // só continuo a agregar se estiver com sequência OK
            begin
              for i1:=0 to tot1-4 do buff_cmd[i1+Total_ret_cmd]:= buf0[i1+2];
              Total_ret_cmd:=Total_ret_cmd+(tot1-3);

              if (buf0[1]=seq_buff) then inc(seq_buff)    // checagem de consistência de blocos sequenciais
              else
              begin
                if buf0[1]=$ff then
                begin
                  Retorno_Cmd_ok:=true;  // tudo OK na montagem do blocão
                  inc(tot_cmd_in);
                end
                else seq_buff_OK:=false;  // erro
              end;
            end;
          end;
        end;
        inc(ind_cmd_in);
        if (ind_cmd_in>255) then ind_cmd_in:=0;
      end;
    end
    else sleep(10);
  end;
  Terminei_CMD:=true;
end;

//****************************************************************************************************************************
//****************************************************************************************************************************
//****************************************************************************************************************************
// TUSB_AD - dados do AD
//

procedure TUSB_AD.TratarErro;
begin
  Terminate;
  if not terminei_CMD then USB_CMD.Terminate;

  if not PararUSB then
  begin
    USBControl.Timer1.Enabled:=true;
    PararUSB:=true;
  end;
end;


{ $R-}

//******************************************************************************
procedure TUSB_AD.Execute;
var i0,i1,npack:integer;
    buf0,buf1:array[0..MAX_READ_BULK] of byte;

    prv1:buff_cmd_type;
    read_error:byte;
    cod1:integer;
    er1,tot1:longword;

begin
//  inherited;
  Terminei_AD:=false;

  npack:=0;
  total_NACK:=0;
  erro_seq_ad:=0;
  bloco_erro:=0;

  while (not Terminated) and (not PararUSB) do
  begin
    if DriverUSB_OK and (not PararUSB) and TesteRodando then
    begin
      fillchar(buf0,sizeof(buf0),0);
{      try
        tot1:= USBControl.WinRTUSB1.BulkTransfer(2,TO_READ_BULK,buf0[0]);
      except
        tot1:=0;
        PararUSB:=true;
      end;        }


      cod1:=0;
      read_error:=0;
      npack:= (TO_READ_BULK-1) div 64;
      i0:=0;
      repeat
        fillchar(buf1,sizeof(buf1),0);
        {try
          tot1:= USBControl.WinRTUSB1.BulkTransfer(2,64,buf1[0]);
        except
          tot1:=0;
          PararUSB:=true;
          cod1:=GetLastError;
          read_error:=4;
          break;
        end; }

        er1:=USBControl.WinRTUSB1.BulkTransfer(2,64,@buf1,tot1);
        er1:=GetLastError;
        if not((er1=0) or (er1=997)) then
        begin
          tot1:=0;
          PararUSB:=true;
          cod1:=GetLastError;
          read_error:=4;
          break;
        end;

        if tot1=64 then
        begin
          if(buf1[1]=$ff) then read_error:=1          // precisei mandar packet para completar pacotao
          else
          begin
            if (buf1[1]=0) then
            begin
              if(buf1[0]=0) then  // inicio do teste. tenho de ler totdos os packets
              begin
                ind_ad_in:=0;
                ind_pk_in:=0;
                bloco_erro:=0;
                i0:=0;
              end
              else if (i0<>0) then i0:=0;
            end
          end;

          for i1:=0 to 63 do buf0[i0*64+i1]:=buf1[i1];
        end
        else
        begin    //
          read_error:=3;
          break;
        end;
      inc(i0);
      until (i0>npack) or (read_error>0);

      if read_error>2 then  // posso ter desconectado o cabo USB
      begin
        if PararUSB then Synchronize(TratarErro);
      end
      else
      begin
        if TesteTerminado then TesteRodando:=false  // terminei o teste (Aquisicao) e saio da leitura de dados via USB
        else                                        // nao mando ack para nao ter dados na USB- Vai dar overrun na controladora
        begin
          prv1[0]:=$FF;
          prv1[1]:=0;

          if (read_error>0) then prv1[1]:=ASCII_NACK
          else
          begin
            inc(tot_packet_ad);
            if tot_packet_ad>10000 then tot_packet_ad:=0;

            for i0:=0 to npack do
            begin
              if(ind_ad_in=buf0[i0*64]) and (ind_pk_in=buf0[i0*64+1]) then
              begin
                erro_seq_ad:=0;
                prv1[1]:=ASCII_ACK;

                for i1:=1 to 31 do
                begin
                  AD_Buffer_bt[AD_nBuff]^[pos_data_in_byte+1]:=buf0[i0*64+2*i1];
                  AD_Buffer_bt[AD_nBuff]^[pos_data_in_byte+2]:=buf0[i0*64+2*i1+1];

                  pos_data_in_byte:=pos_data_in_byte+2;
                  bytes_pt:=bytes_pt+2;

                  if bytes_pt>=total_bytes_pt then
                  begin
                    inc(pontos_transferidos);
                    inc(Last_Ponto_Pos);

                    bytes_pt:=0;
                    TesteTerminado:= (Pontos_Transferidos >= Total_Pontos_aquisicao);
                    if TesteTerminado then StatusTeste:=3;

                    if pos_data_in_byte>(size_ad_byte-total_bytes_pt) then
                    begin
                      First_Buffer:=false;
                      pos_data_in_byte:=0;
                      inc(AD_nBuff); if AD_nBuff>TOTAL_BUFFERS_AD then AD_nBuff:=1;
                      if (AD_nBuff=AD_Save) then Data_Overrun:=true;
                      Last_Ponto_Pos:=0;
                    end;
                  end;
                end;
                inc(ind_pk_in);
                if (ind_pk_in>=(TO_READ_BULK div 64)) then
                begin
                  ind_pk_in:=0;
                  inc(ind_ad_in);
                  if ind_ad_in>255 then ind_ad_in:=1;
                end;
              end
              else
              begin
                inc(erro_seq_ad);
              end;
            end;
          end;

          // posicao caso queira visualizar buffers

          if (erro_seq_ad>npack) then // tive um total de erros de seq. maior que o packet - Reiniciio aquisicao
          begin
            inc(bloco_erro);
            if bloco_erro>3 then
            begin
              erro_seq_ad:=0;
              Recomecar_Aquisicao:=true;
            end
            else prv1[1]:=ASCII_NACK;

            inc(erro_ad_USB);
            if erro_ad_usb>200 then erro_ad_usb:=1;
          end
          else bloco_erro:=0;

          if (prv1[1]=ASCII_NACK) or (prv1[1]=ASCII_ACK) then
          begin
            if (prv1[1]=ASCII_NACK) then inc(Total_NACK);
            er1:=USBControl.WinRTUSB1.InterruptTransfer(3,2,prv1[0],tot1);
            if not((er1=0) or (er1=997)) then
            begin
              PararUSB:=true;
              cod1:=GetLastError;
            end;

{            try
    //        USBControl.WinRTUSB1.BulkTransfer(5,tot1+1,prv1[0]);
              USBControl.WinRTUSB1.interruptTransfer(3,2,prv1[0]);
            except
              PararUSB:=true;
              cod1:=GetLastError;
            end;     }

          end;

{          if (tot1<>To_Read_bulk) then   // algo aconteceu com o pacote
          begin
            prv1[1]:=ASCII_NACK;
          end
          else
          begin
            if (ind_ad_in=0) and (ind_pk_in=0) then
            begin
              i1:=1;
            end;
            for i0:=0 to npack do
            begin
              if(buf0[i0*64]=0) and (buf0[i0*64+1]=0) then
              begin
                ind_ad_in:=0;
                ind_pk_in:=0;
              end;
              if(ind_ad_in=buf0[i0*64]) and (ind_pk_in=buf0[i0*64+1]) then
              begin
                prv1[1]:=ASCII_ACK;

                for i1:=1 to 31 do
                begin
                  AD_Buffer_bt[AD_nBuff]^[pos_data_in_byte+1]:=buf0[i0*64+2*i1];
                  AD_Buffer_bt[AD_nBuff]^[pos_data_in_byte+2]:=buf0[i0*64+2*i1+1];

                  pos_data_in_byte:=pos_data_in_byte+2;
                  bytes_pt:=bytes_pt+2;

                  if bytes_pt>=total_bytes_pt then
                  begin
                    inc(pontos_transferidos);
                    inc(Last_Ponto_Pos);

                    bytes_pt:=0;
                    TesteTerminado:= (Pontos_Transferidos >= Total_Pontos_aquisicao);

                    if pos_data_in_byte>(size_ad_byte-total_bytes_pt) then
                    begin
                      First_Buffer:=false;
                      pos_data_in_byte:=0;
                      inc(AD_nBuff); if AD_nBuff>TOTAL_BUFFERS_AD then AD_nBuff:=1;
                      if (AD_nBuff=AD_Save) then Data_Overrun:=true;
                      Last_Ponto_pos:=0;
                    end;
                  end;
                end;
                inc(ind_pk_in);
                if (ind_pk_in>=(TO_READ_BULK div 64)) then
                begin
                  ind_pk_in:=0;
                  inc(ind_ad_in);
                  if ind_ad_in>255 then ind_ad_in:=1;
                end;
              end
              else
              begin
                i1:=1;
              end;
            end;
          end;
          if (prv1[1]=ASCII_NACK) or (prv1[1]=ASCII_ACK) then
          begin
            if (prv1[1]=ASCII_NACK) then
            begin
              inc(Total_NACK);
              Recomecar_Aquisicao:=(Total_NACK>3);

              inc(erro_ad_USB);
              if erro_ad_usb>200 then erro_ad_usb:=1;
            end
            else
            begin
              Total_NACK:=0;
            end;
  //    USBControl.WinRTUSB1.BulkTransfer(5,tot1+1,prv1[0]);
            USBControl.WinRTUSB1.interruptTransfer(3,2,prv1[0]);
          end;       }

        end;
      end;
    end
    else sleep(10);
  end;
  Terminei_AD:=true;
end;

{ $R+}
//******************************************************************************
//******************************************************************************
{ TUSBControl }

//******************************************************************************
//

procedure TUSBControl.Iniciar_USB;
var i1:integer;
    i2:Dword;
    ptr1:pointer;
begin
  if driverUSB_ok then exit;

  SetLastError(0);
  DLL_Handle :=LoadLibrary('c:\windows\system32\WinRTUSB.dll');
  i2:=GetLastError;
  DLL_Ok:= (i2=0);
  if not dll_ok then
  begin
    mensagemErro.Executar(i2,'Erro Carregando %system32\WinRTUSB.dll.','Verificar Instalação do sistema .');
  end;

  dll_ok:=true;

  PararUSB:=false;
  DriverUSB_ok:=false;

  // variaveis da aquisicao de Dados

  TesteTerminado:= false;

//  SalvarDados    := 0;
  for i1:=1 to TOTAL_BUFFERS_AD do
  begin
    new(AD_buffer[i1]);
    ptr1:=AD_Buffer[i1];
    AD_Buffer_bt[i1]:= ptr1;
    fillchar(AD_Buffer_bt[i1]^,sizeof(AD_Buffer_bt[i1]^),0);
  end;

  AD_nBuff:=1;
  pos_data_in_byte:=0;

  bytes_pt:=0;
  total_bytes_pt:=1;
  Pontos_Transferidos:=0;
  Last_pontos:=0;
  Satura_pontos:=0;


  Limpar_Novo_Teste:=false;
  TesteRodando:=false;

  Last_Ponto_pos:=0;


  if com_hardware then
  begin
    Start_USB;
    Start_Threads;
  end;
end;

//******************************************************************************
//
procedure TUSBControl.Start_USB;
begin
  if not DriverUSB_ok then
  begin
      driverUSB_OK:= WinRTUSB1.OpenDevice('ST7100D');
//      driverUSB_OK:=true;
      USB_liberada:=driverUSB_OK;
      PararUSB:= not driverUSB_OK;
  end;
end;

//******************************************************************************
//
procedure TUSBControl.Stop_USB;
begin
  if DriverUSB_ok then
  begin
    WinRTUsb1.CloseDevice;
    DriverUSB_OK:=false;
  end;
end;

//******************************************************************************
//
procedure TUSBControl.Start_Threads;
var i1:integer;
begin
//  if not DriverUSB_ok then exit;
  
  for i1:=1 to MAX_RACKS_POSSIVEIS do    // quando tiver mais de 1 rack a detectar
  begin
  end;

  To_Read_Bulk:=64;

  USB_CMD:=TUSB_CMD.Create(true);
  USB_CMD.Priority:=tpnormal; //tpLowest;
  USB_CMD.FreeOnTerminate := True;
  USB_CMD.Resume;

  USB_AD:=TUSB_AD.Create(true);
  USB_AD.Priority:= tpTimeCritical; // tpHighest;  // tpHigher; // tpnormal; //tpLowest;   tpHighest; //
  USB_AD.FreeOnTerminate := True;
  USB_AD.Resume;
end;

//******************************************************************************
//
procedure TUSBControl.Stop_Threads;
begin
//  if not DriverUSB_ok then exit;
  PararUSB:=true;
  if not terminei_CMD then USB_CMD.Terminate;
  if not terminei_AD then USB_AD.Terminate;
end;


//******************************************************************************
//  retorno: 0 - OK ou ACK
//           1 - NACK
//           2 - código de erro -> usa cod_err
//
//  tipo = 0 - comando sem resposta
//         1 - comando ACK ou NACK
//         2 - Comando com retorno
//
//  Prio = 0 - aguarda pois foi o programa principal que pediu comando
//         >0 - exit pois foi a consulta de status
//
//
function Enviar_Comando_USB(rack,tipo:byte; var total_bt:integer; var cmd1:buff_cmd_type):byte;
var i1,l1,tot1:integer;
    prv1:buff_cmd_type;
    seq:byte;
    n1:longword;
    bool1:longword;
begin
  Enviar_Comando_USB:=100;
  if (not DriverUSB_OK)then exit;

  inc(tot_cmd_out);

  //*** EDU ***
  if not USB_liberada then// gerenciador de ordem de envio de comandos
  begin
    inc_libera:=0;
    repeat
      sleep(5);
      inc(inc_libera);
    until USB_liberada or (inc_libera>10);
    if (inc_libera>10) then exit;  // ******************teste
  end;

  USB_liberada:=false;        // peguei a USB para mim, os outros comandos terão que esperar ali no repeat

  Aguardando_Retorno:=(tipo>0);
  Retorno_cmd_ok:=false;

  fillchar(buff_cmd,sizeof(buff_cmd),0);
  Total_Ret_Cmd:=0;
  seq_buff:=0;  seq_buff_OK:=true;

  l1:=total_bt;
  seq:=0;

  while(l1>0) do   // para o caso de ter mais de 1 packet a enviar
  begin
    if l1<64 then
    begin
      prv1[0]:=$FF;
      tot1:=l1;
    end
    else
    begin
      prv1[0]:=seq;
      tot1:=63;
    end;

    for i1:=1 to tot1 do prv1[i1]:=cmd1[seq*63+i1-1];

    bool1:=USBControl.WinRTUSB1.BulkTransfer(1,tot1+1,@prv1,n1);
//    USBControl.WinRTUSB1.BulkTransfer(1,tot1+1,prv1[0]);
//    USBControl.WinRTUSB1.InterruptTransfer(1,tot1+1,prv1[0]);
    inc(seq);
    l1:=l1-tot1;
  end;

  total_bt:=0;

  if tipo>0 then // tenho uma resposta
  begin
    i1:=0;
    repeat
      sleep(1);
      inc(i1);
    until (i1>70) or (Retorno_Cmd_ok) or (not seq_buff_OK);

    if Retorno_Cmd_ok then // Ja recebi resposta ou deu erro de consistência nos blocos
    begin
      if buff_cmd[0]=ASCII_NACK then
      begin
        if buff_cmd[1]>0 then Enviar_Comando_USB:=buff_cmd[1]  // 1
        else Enviar_Comando_USB:=1;
      end
      else
      begin
        if tipo=1 then    // resposta rápida - ACK ou NACK
        begin
          if buff_cmd[0]=ASCII_ACK then Enviar_Comando_USB:=0
          else Enviar_Comando_USB:=100+buff_cmd[1];   // byte 1 tem o codigo de erro (vai aparecer 100+byte -> preciso descontar depois, lá fora dessa function)
        end
        else
        begin
          Total_bt:=Total_ret_cmd;
          cmd1:=buff_cmd;
          Enviar_Comando_USB:=0;
        end;
      end;
    end
    else                   // não recebi resposta: vejo se deu erro de blocão ou timeout
    begin
      if not seq_buff_OK then  // erro de sequência de blocos
      begin

      end
      else                     // timeout
      begin

      end;

      Enviar_Comando_USB:=0; // por enquanto
    end;
  end
  else Enviar_Comando_USB:=0;

  Aguardando_Retorno:=false;
  USB_liberada:=true;        //*** EDU ***
//  sleep(40);
end;

procedure TUSBControl.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  encerrar_Driver_USB;
end;

//******************************************************************************
//31,62,93,124,155,186,217,248,279,310,341,372,403,434,465,496
function Acertar_Packet_size(n1:integer):integer;
var i1:integer;
begin
  Acertar_Packet_size:=0;
  i1:=trunc(2048*n1/20000);
  if i1>512 then i1:=512; //2048 then i1:=2048;
  if i1<31 then i1:=31;
  i1:=i1 div 31;
  To_Read_Bulk:=i1*64;
  Acertar_Packet_size:=i1*31;
end;

//******************************************************************************
procedure Encerrar_Driver_USB;
var i1:integer;
begin
  if not DriverUSB_ok then exit;

  PararUSB:=true;
  USBControl.Stop_Threads;
  sleep(100);

  USBControl.Stop_USB;
  for i1:=1 to TOTAL_BUFFERS_AD do dispose(AD_Buffer[i1]);
end;

{procedure Abortar_USB;
var tot1:integer;
    buf0:array[0..MAX_READ_BULK] of byte;
begin
  fillchar(buf0,sizeof(buf0),0);
  tot1:= USBControl.WinRTUSB1.BulkTransfer(2,0,buf0[0]);
end;   }


begin
  Novo_Teste:=false;
  ind_cmd_in:=0;
  ind_ad_in:=0;
  Erro_CMD_USB:=0;
  Erro_AD_USB:=0;
  nBuffOver:=0;
  DriverUSB_ok:=false;
end.
