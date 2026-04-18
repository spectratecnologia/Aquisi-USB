unit paralela_basicas;

interface

const
  SIZE_AD      = 32768;
  SIZE_AD_BYTE = 65536;


type

  vetor_dados_int      = array[1..SIZE_AD] of smallint;       // buffer de dados
  vetor_dados_byte     = array[1..SIZE_AD_BYTE] of byte;
  ptr_vetor_dados_int  = ^vetor_dados_int;
  ptr_vetor_dados_byte = ^vetor_dados_byte;

var
  TesteRodando:boolean;
  Data_Overrun, SalvarDados, Teste_Terminado:boolean;
  pData1 ,pData2 :ptr_vetor_dados_int;
  EmData1:boolean;
  Last_Ponto_Pos,
  Total_Pontos_Teste:integer;
  pos_data_in_byte,                        // bytes amostrados - posicao do ponteiro no buffer
  bytes_pt,
  total_bytes_pt,
  Pontos_Transferidos:integer;   // pontos inteiros amostrados

  SemRack,
  paralela_ok:boolean;
  Multi_Rack,Caixa_Preta:boolean;

  Base_Paralela, status_addr, data_fad, control, data_251:word;


//procedure hex_asc(b1:byte; var c1,c2:char);
//function  asc_hex(c1,c2:char):byte;

//procedure delay_joao(val:integer);

procedure preparar_paralela;
procedure restaurar_paralela;
function  wr_cmd_paralela0(tp_cmd:byte; var s1:string):byte;
procedure limpa_buf_fad;

procedure atualizar_buffer_dados;

//function InPortb(addr:integer):byte;
//function Inportb1(addr:word):byte;


//function ler_ultimo_ponto_int:integer;

implementation

uses WinRt, Classes, Windows, WinRTDriver, WinRtCtl,structure,dialogs, rotinas_Uteis;

function LoadDrv(Device:integer):boolean;  stdcall; external 'winrt_drv_pro.dll' name 'LoadDrv';
function UnloadDrv(Device:integer):boolean;  stdcall; external 'winrt_drv_pro.dll' name 'UnloadDrv';


const
  ACK  = $06;
  NACK = $15;
  STX  = $02;
  ETX  = $03;

type


  TThreadRead = class(TThread)
  private
  protected
    procedure Execute; override;

  end;


var
    WinRTMain,WinRTRead        : tWinrt;

    ThreadRead:TThreadRead;

    hReadEvent:integer;          //= NULL;                 // indicates that the read fifo is half full
    hDriverReadEvent:integer;    //= NULL;                 // driver-accessible indicates that the read fifo is half full

//    hCommandEvent:integer;          //= NULL;                 //
    hDriverCommandEvent:integer;    //= NULL;                 // driver-accessible indicates that the read fifo is half full

//    hDataEvent:integer;          //= NULL;                 // indicates that the read fifo is half full
//    hDriverDataEvent:integer;    //= NULL;                 // driver-accessible indicates that the read fifo is half full


//    Base_Paralela, status_addr, data_fad, control, data_251:word;
    save_lpt_config:byte;

    ack_byte:byte;
    ind_cmd:integer;
    tem_cmd:boolean;
    cmd_buff:array[0..255] of byte;

    pData01,pData02: ^vetor_dados_byte;    // vetor de dados em bytes

    TotalRetornos:integer;
    Lendo_Dados:boolean;

{  para teste da paralela  }

    IndexInput1:integer;    pIndexInput1:pointer;
    LocalByte:byte;         pLocalByte:pointer;
    AuxByte:byte;           pAuxByte:pointer;
{ }

//********************************************************************
//********************************************************************
//********************************************************************

{procedure delay_joao(val:integer);
begin
  if not hardware_present then exit;

  with WinRTMain do
  begin
    clear();
    delay(val);
    DeclEnd;                        // This is the end of the statements
    ProcessBuffer;      // That's it! the actual work is done here
  end;
end;
}

//********************************************************************
//********************************************************************
{procedure hex_asc(b1:byte; var c1,c2:char);
const hex_to_asc : string[16] = ('0123456789ABCDEF');
begin
  c1:=hex_to_asc[((b1 and $f0) shr 4)+1];
  c2:=hex_to_asc[(b1 and $0f) +1];
end;
}

function Inportb1(addr:word):byte;
var b1:byte;
begin
//  addr:=addr+$378;

  asm
    MOV  DX,addr                {  b1:=port[addr]   }
    IN   AL,DX
    MOV  b1,AL
  end;
  Inportb1:=b1;
end;

{
//********************************************************************
//********************************************************************
function asc_hex(c1,c2:char):byte;
var
  i1,i2:byte;
begin
  asc_hex:=$ff;
  if (ord(c1) in [$30..$39]) then i1:=ord(c1)-$30
  else
  begin
    if (ord(c1) in [$41..$46]) then i1:=ord(c1)-$37 else exit;
  end;
  if (ord(c2) in [$30..$39]) then i2:=ord(c2)-$30
  else
  begin
    if (ord(c2) in [$41..$46]) then i2:=ord(c2)-$37  else exit;
  end;
  asc_hex:=16*i1+i2;
end;
}
//********************************************************************
//********************************************************************
function InPortb(addr:integer):byte;
var InpByte:byte;
begin
  WinRTMain.inp([rtfabs,rtfdirect], addr, inpByte);
  InPortb:=InpByte;
end;

//********************************************************************
//********************************************************************

procedure OutPortb(addr:integer; Val:byte);
begin
  WinRTMain.outp([rtfabs,rtfdirect], addr, val);
end;


//********************************************************************
//********************************************************************

function EPP_Int_Pending:boolean;
begin
  EPP_Int_Pending:=(Inportb(status_addr) and $40) = 0;
end;

//********************************************************************
//********************************************************************

function Data_Fad_Pending:boolean;
begin
  Data_Fad_Pending:=(Inportb(status_addr) and $20) <> 0;
end;

//********************************************************************
//********************************************************************

function Data_251_Pending:boolean;
begin
  Data_251_Pending:=(Inportb(status_addr) and $10) <> 0;
end;

//********************************************************************
//********************************************************************

function Aquisition_Error:boolean;
begin
  Aquisition_Error:=(Inportb(status_addr) and $08) = 0;
end;

//********************************************************************
//********************************************************************

procedure EPP_Irq_Enable;
begin
  Outportb(control,(Inportb(control) or $10));
end;

//********************************************************************
//********************************************************************

procedure EPP_Irq_Disable;
begin
  Outportb(control,(Inportb(control) and $ef));
end;


//********************************************************************
//********************************************************************

procedure Set_EPP_Read;
begin
  Outportb(control,(Inportb(control) or $20));
end;

//********************************************************************
//********************************************************************

procedure Set_EPP_write;
begin
  Outportb(control,(Inportb(control) and $df));
end;

//********************************************************************
//********************************************************************

procedure write_epp_byte(add1:word; bt1:byte);
begin
  Outportb(add1,bt1);

  // limpa timeout byte - fundamental

  bt1:=Inportb(status_addr);
  Outportb(status_addr,1);
  Outportb(status_addr,0);
  bt1:=Inportb(status_addr);

end;

//********************************************************************
//********************************************************************

procedure preparar_paralela;
var b1:byte;

    PConfigBuf:tWINRT_FULL_CONFIGURATION;
    PLength:integer;

{ para teste da paralela }

    pb1,p00_const,p01_const,p10_const,p20_const,p30_const:pointer;  { }

    ptr1:pointer;

begin
  if not Com_hardware then exit;

  Paralela_ok:=false;


{
  if not LoadDrv(0) then
  begin
    showmessage('Erro na Leitura do Driver');
    exit;
  end;
}
  // inicializacao das variaveis globais

  Data_Overrun   := false;
  SalvarDados    := false;
  Teste_Terminado:= false;
  TesteRodando   :=false;

  new(pData1);
  new(pData2);
  EmData1:=true;

  ptr1:=pData1;   pData01:=ptr1;
  ptr1:=pData2;   pData02:=ptr1;

  pos_data_in_byte:=0;
  bytes_pt:=0;
  total_bytes_pt:=0;
  Pontos_Transferidos:=0;
  Last_Ponto_Pos:=0;

  SemRack:=true;
  Multi_Rack:=false;


  WinRTMain    := tWinrt.create(0, TRUE);
  WinRTRead  := tWinrt.create(0, TRUE);

  if not WinRtGetFullConfiguration(WinRTMain.handle,PConfigBuf,PLength) then
  begin
    Restaurar_Paralela;
    exit;
  end;

  Base_Paralela    := PConfigBuf.PortStart[0];                              //

  status_addr := Base_Paralela + $01;
  control     := Base_Paralela + $02;
  data_251    := Base_Paralela + $03;
  data_fad    := Base_Paralela + $04;

// inicio do Reset_EPP;

  EPP_Irq_Disable;
  EPP_Irq_Enable;

  b1:=Inportb(control);
  save_lpt_config:=b1;
  b1:=b1 and $f4;

  Outportb(control,b1);
  Outportb(control,b1 and $fb);
  Outportb(control,b1 or  $04);

//  fim do reset epp

//  limpa timeout byte - fundamental

  b1:=Inportb(status_addr);
  Outportb(status_addr,1);
  Outportb(status_addr,0);
  b1:=Inportb(status_addr);

//  fim do limpa timeout byte

  ind_cmd:=0;
  for b1:=1 to 200 do cmd_buff[b1]:=0;

  hReadEvent    :=  WinRTCreateEvent(FALSE, hDriverReadEvent);
//  hCommandEvent :=  WinRTCreateEvent(FALSE, hDriverCommandEvent);


  ThreadRead:=TThreadRead.Create(true);
  ThreadRead.Priority:=tpHighest; // tpHigher;// 	tpNormal; {Lowest;}
  ThreadRead.FreeOnTerminate := True;
  ThreadRead.Resume;

  with WinRTMain do
  begin

    IndexInput1:=0;

    p00_const := DimK(1,$00);            // shadow variable to i
    p01_const := DimK(1,$01);            // shadow variable to i
    p10_const := DimK(1,$10);            // shadow variable to i
    p20_const := DimK(1,$20);            // shadow variable to i
    p30_const := DimK(1,$30);            // shadow variable to i
    pb1       := Dim (1, 1, b1);         // shadow variable to i


    pAuxByte  := Dim (1,1,AuxByte);
    pLocalByte:= Dim (1,1,LocalByte);

    pIndexInput1      := GlobalDim('IndexInput1',4,1,IndexInput1);      // shadow variable

{   }
    InterruptSetup();

        Trace(4, 'Interrupt Setup');

    // code in the InterruptServiceRoutine block is executed
    // each time an interrupt occurs
    InterruptService();

{  para teste da paralela  }

        TraceShadow(4, '     Reading %d', pindexInput1);

        inp( [rtfabs] , Status_addr , pLocalByte^);
        Math(Bitwise_AND, 0, pAuxByte, pLocalByte, p30_const);

            // process as many interrupts as possible
        _While(NOT_EQUAL_TO, 0, pAuxByte, p00_Const);


            Math(Bitwise_AND, 0, pAuxByte, pLocalByte, p10_Const);
            _If(EQUAL_TO, 0, pAuxByte, p10_Const);   // STX

                 ScheduleDeferredProcessing();
                 Math(MOVE_TO,0,pAuxByte,p00_const,nil);

            _ELSE();


                inp( [rtfabs] , data_fad, pLocalByte^);
                Math(Add, 0, pIndexInput1, pIndexInput1, p01_Const);  // go to the next character

                inp( [rtfabs] , Status_addr , pLocalByte^);
                Math(Bitwise_AND, 0, pAuxByte, pLocalByte, p30_const);

            _EndIf();

        _WEnd();      {  }

//       ScheduleDeferredProcessing();

    // code in the deferred routine block is only executed when
    // scheduled by the InterruptServiceRoutine
    InterruptDeferredProcessing();
        // end interrupt processing

        Trace(4, 'Interrupt Defered');
        SetEvent(hDriverReadEvent);

    // done with the statements
    DeclEnd();
        // start the ISR
    SetInterrupt();

  end;

  paralela_ok:=true;

end;


//********************************************************************
//********************************************************************

procedure restaurar_paralela;
begin
  if not paralela_ok then exit;

  WinRTMain.Free;
  WinRTRead.Free;

  dispose(pData1);
  dispose(pData2);

  paralela_ok:=false;
{  SemRackExterno:=true;
  hardware_presente:=false;}
end;

//********************************************************************
//********************************************************************

procedure limpa_buf_251;
var auxb,i1:integer;
begin
  if not paralela_ok then exit;

  set_epp_read;
  i1:=0;
  while Data_251_Pending and (i1<10000) do
  begin
    auxb:=Inportb(Data_251);
    inc(i1);
  end;
end;

//********************************************************************
//********************************************************************

procedure limpa_buf_fad;
var auxb,i1:integer;
begin
  if not paralela_ok then exit;

  set_epp_read;
  i1:=0;
  while Data_fad_Pending and (i1<10000)do
  begin
    auxb:=Inportb(Data_fad);
    inc(i1);
  end;
end;

//********************************************************************
//********************************************************************
//
//               WR_CMD
//  Escreve cmd na EPP, aguardando ACK ou NACK.
//  Se w_rsp=true, espera string de retorno e
//  a armazena em resp_str.
//
//  tp_cmd:  0 - sem ack nem resposta;
//           1 - com ack sem resposta;
//           2 - com ack e resposta  ; espera 500 mseg;
//
//=====================================================================

function wr_cmd_paralela0(tp_cmd:byte; var s1:string):byte;
const
  duracao:array[0..7] of integer = (80,80,80,80,80,80,100,100);  { em decimos de segundo }

var
  i1:integer;
  cks:byte;
  ch1,ch2:char;
  ret1:byte;
  l1:integer;

begin
  wr_cmd_paralela0:=0;

  if not paralela_ok then exit;

//  if semRackExterno then exit;

  limpa_buf_251;
  set_epp_write;

  cks:=0;
  for i1:=1 to length(s1) do cks := cks xor ord(s1[i1]);
    hex_asc(cks,ch1,ch2);
  s1 := #2 + s1 + ch1 + ch2 + #3;

  tem_cmd:=false;
  ack_byte:=0;
  for i1:=1 to length(s1) do write_epp_byte(data_251,ord(s1[i1]));

  if tp_cmd>0 then { comando com ack, devo esperar um tempo maximo }
  begin
    l1:=0;
    repeat
      delay_joao(1);
      inc(l1);
    until (ack_byte<>0) or (l1>duracao[tp_cmd]);
    if l1>duracao[tp_cmd] then ret1:=1  // Wait for ACK
    else
    begin
      if tp_cmd in [1] then { so ack ou nack }
      begin
        if ack_byte=6 then ret1:=0 else ret1:=1;
      end
      else
      begin
        l1:=0;
        repeat
          delay_joao(1);
          inc(l1);
        until tem_cmd or (l1>duracao[tp_cmd]);
        if not tem_cmd then ret1:=1
        else
        begin
          s1:='';
          for i1:=1 to ind_cmd do s1:=s1+chr(cmd_buff[i1]);
          ret1:=0;
        end;
      end;
    end;
  end
  else ret1:=0;
  wr_cmd_paralela0:=ret1;
end;



//********************************************************************
//********************************************************************
function InPortb_Int(addr:integer):byte;
var InpByte:byte;
begin
  WinRTRead.inp([rtfabs,rtfdirect], addr, inpByte);
  InPortb_Int:=InpByte;
end;

//********************************************************************
//********************************************************************

procedure OutPortb_Int(addr:integer; Val:byte);
begin
  WinRTRead.outp([rtfabs,rtfdirect], addr, val);
end;



//*****************************************************************************
//*****************************************************************************
//  Thread de leitura de omandos do controle remoto externo
//*****************************************************************************
//*****************************************************************************

procedure TThreadRead.Execute;
var
  cont1:boolean;
  i1:integer;

  bool1,bool2:boolean;
  b1,b2:byte;

  cnt1:integer;

begin
  cont1:=false;
  ind_cmd:=0;
  for i1:=1 to 255 do cmd_buff[i1]:=0;
  Lendo_Dados:=false;

  TotalRetornos:=0;

  repeat

    WaitForSingleObject(hReadEvent, INFINITE );  // Wait for Input Interrupt

    // se chegou a interrupcao entao vou ler os dados da paralela

    cnt1:=0;

    Lendo_Dados:=true;

    OutPortb_Int(control, InPortb_INt(control) or $20);   {Set_EPP_Read;   {  }

    repeat
      b1:=InPortb_Int(status_addr);
      bool1:= ( b1 and $10) <> 0;  { Data_251_Pending }
      bool2:= ( b1 and $20) <> 0;  { Data_Fad_Pending }

      if bool1 then
      begin
        b1:=InPortb_Int(data_251);
        case b1 of
          STX:ind_cmd:=1;
          ETX:begin
                tem_cmd:=true;
                WinRTRead.SetEvent(hDriverCommandEvent);
              end;
          ACK,NACK:begin
                     ack_byte:=b1;
                     WinRTRead.SetEvent(hDriverCommandEvent);
                   end;
          else
          begin
            cmd_buff[ind_cmd]:=b1;
            if ind_cmd<255 then inc(ind_cmd);
            if b1=255 then bool1:=false;
          end;
        end;
      end;

      if bool2 then
      begin
        b1:=InPortb_Int(data_fad);

        inc(pos_data_in_byte);
//        if EmData1 then pData01^[pos_data_in_byte]:=b1 else pData02^[pos_data_in_byte]:=b1;

        if EmData1 then
        begin
          if odd(pos_data_in_byte) then  pData01^[pos_data_in_byte]:=b1
          else
          begin
            b2:=pData01^[pos_data_in_byte-1];
            pData01^[pos_data_in_byte-1]:=b1;
            pData01^[pos_data_in_byte]:=b2;
          end;
        end
        else
        begin
          pData02^[pos_data_in_byte]:=b1;
          if odd(pos_data_in_byte) then  pData02^[pos_data_in_byte]:=b1
          else
          begin
            b2:=pData02^[pos_data_in_byte-1];
            pData02^[pos_data_in_byte-1]:=b1;
            pData02^[pos_data_in_byte]:=b2;
          end;
        end;

        if pos_data_in_byte>=size_ad_byte then
        begin
          pos_data_in_byte:=0;
          if SalvarDados then Data_Overrun:=true  // ainda nao salvei o buffer
          else SalvarDados:=true;

          EmData1:= not EmData1;
          pos_data_in_byte:=0;
          Last_Ponto_Pos:=0;
        end;

        inc(bytes_pt);
        if bytes_pt>=total_bytes_pt then
        begin
          inc(pontos_transferidos);
          inc(Last_Ponto_Pos);

          bytes_pt:=0;
          Teste_Terminado:= (Pontos_Transferidos >= Total_Pontos_Teste);

          if pos_data_in_byte>(size_ad_byte-total_bytes_pt) then
          begin
            if SalvarDados then Data_Overrun:=true  // ainda nao salvei o buffer
            else SalvarDados:=true;

            EmData1:= not EmData1;
            pos_data_in_byte:=0;
            Last_Ponto_Pos:=0;
          end;
        end;
      end;

      inc(cnt1);

    until not (bool1 or bool2) or (cnt1>20000);

    OutPortb_Int(control, InPortb_Int(control) and $df);  { set_epp_write; {  }

    Lendo_Dados:=false;

  until cont1;
end;


procedure Atualizar_Buffer_dados;
var bool2:boolean;
    b1,b2:byte;
    cnt1:integer;

begin
  if (not paralela_ok) or (SemRack) then exit;

  if not Lendo_Dados then
  begin
    OutPortb_Int(control, InPortb_INt(control) or $20);   {Set_EPP_Read;   {  }

    cnt1:=0;
    repeat
      b1:=InPortb_Int(status_addr);
      bool2:= ( b1 and $20) <> 0;  { Data_Fad_Pending }
      if bool2 then
      begin
        b1:=InPortb_Int(data_fad);

        inc(pos_data_in_byte);

//        if EmData1 then pData01^[pos_data_in_byte]:=b1 else pData02^[pos_data_in_byte]:=b1;

        if EmData1 then
        begin
          if odd(pos_data_in_byte) then  pData01^[pos_data_in_byte]:=b1
          else
          begin
            b2:=pData01^[pos_data_in_byte-1];
            pData01^[pos_data_in_byte-1]:=b1;
            pData01^[pos_data_in_byte]:=b2;
          end;
        end
        else
        begin
          pData02^[pos_data_in_byte]:=b1;
          if odd(pos_data_in_byte) then  pData02^[pos_data_in_byte]:=b1
          else
          begin
            b2:=pData02^[pos_data_in_byte-1];
            pData02^[pos_data_in_byte-1]:=b1;
            pData02^[pos_data_in_byte]:=b2;
          end;
        end;

        if pos_data_in_byte>=size_ad_byte then
        begin
          pos_data_in_byte:=0;
          if SalvarDados then Data_Overrun:=true  // ainda nao salvei o buffer
          else SalvarDados:=true;

          EmData1:= not EmData1;
          pos_data_in_byte:=0;
          Last_Ponto_Pos:=0;
        end;

        inc(bytes_pt);
        if bytes_pt>=total_bytes_pt then
        begin
          inc(pontos_transferidos);
          inc(Last_Ponto_Pos);

          bytes_pt:=0;
          Teste_Terminado:= (Pontos_Transferidos >= Total_Pontos_Teste);

          if pos_data_in_byte>(size_ad_byte-total_bytes_pt) then
          begin
            if SalvarDados then Data_Overrun:=true  // ainda nao salvei o buffer
            else SalvarDados:=true;

            EmData1:= not EmData1;
            pos_data_in_byte:=0;
            Last_Ponto_Pos:=0;
          end;
        end;
      end;
      inc(cnt1);
    until not bool2 or (cnt1>10000) or Teste_Terminado;

    OutPortb_Int(control, InPortb_Int(control) and $df);  { set_epp_write; {  }
  end;

end;

end.
