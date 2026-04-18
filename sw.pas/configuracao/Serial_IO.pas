unit Serial_IO;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons,serial_def,rotinas_uteis;

type
  TSerialIO = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    NumCom: TComboBox;
    Label6: TLabel;
    BRate: TComboBox;
    Bdata: TComboBox;
    Paridade: TComboBox;
    StopB: TComboBox;
    CtrlFluxo: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private    // Private declarations

    x_modem:boolean;


  public     // Public declarations

    regOk:boolean;
    configurar:boolean;

    RegSerial:RegCOMM; // tagTTYINFO;

    function CreateRegCOMM(Num1,tipo1,bRate,bSize,stopB,flow1:integer):boolean;
    function DestroyRegCOMM :boolean;

    function OpenConnection :boolean;
    function SetupConnection:boolean;
    function CloseConnection:boolean;

    function ReadCommByte (var str1:string):integer;
    function WriteCommBlock(cmd1:string):boolean;
    
    function LerRetorno(var str1:string):boolean;

    function LerConfiguracaoSerial(var dcb1:DCB):boolean;
    function AlterarConfiguracaoSerial(config:boolean):boolean;


    function ST9000_Comando(tp1:byte; var cmd1:string):boolean;
    function get_rack_config(rk1:byte):boolean;
    function ST9000_rack_conect:boolean;
    function ST9000_Remoto_Local(Remoto:boolean):boolean;
    function ST9000_Liga_Desliga_Leds(ligar:boolean):boolean;
    function ST9000_Calibracao(chn1,opt1:integer):boolean;
    function ST9000_AutoBalance(chn1:integer): boolean;
    function ST9000_Passo_Zero(chn1,passo:byte):boolean;
    function ST9000_Configurar_Canal(can1:byte):boolean;



    function Comando_MUX(tp1:byte; var cmd1:string):boolean;
    function Lerbuffer(first:boolean; var str1:string):byte;

  end;


var SerialIO:TSerialIO;


implementation

uses structure;

{$R *.DFM}

(*
{********************************************************************
*                                                                   *
* Converte um caracter ASC para Hexadecimal.                        *
*                                                                   *
*********************************************************************}

function asc_hex(c1,c2:char):byte;
var
  i1,i2:byte;
begin
  asc_hex:=$ff;
  if (ord(c1) in [$30..$39]) then i1:=ord(c1)-$30
  else
  begin
    if (ord(c1) in [$41..$46]) then i1:=ord(c1)-$37
    else
      exit;
  end;
  if (ord(c2) in [$30..$39]) then i2:=ord(c2)-$30
  else
  begin
    if (ord(c2) in [$41..$46]) then i2:=ord(c2)-$37
    else
      exit;
  end;
  asc_hex:=16*i1+i2;
end;

procedure hex_asc(b1:byte; var c1,c2:char);
const
  hex_to_asc : string[16] = ('0123456789ABCDEF');

begin
  c1:=hex_to_asc[((b1 and $f0) shr 4)+1];
  c2:=hex_to_asc[(b1 and $0f) +1];
end;

procedure dec_asc(b1:byte;var ch1,ch2:char);
var
  s1:string[2];
begin
  str(b1:2,s1);
  if b1<10 then ch1:='0'
  else ch1:='1';
  ch2:=s1[2];
end;
*)

//---------------------------------------------------------------------------
//  LRESULT NEAR CreateTTYInfo( HWND hWnd )
//
//  Description:
//     Creates the tty information structure and sets
//     menu option availability.  Returns -1 if unsuccessful.
//
//  Parameters:
//     HWND  hWnd
//        Handle to main window.
//
//  Win-32 Porting Issues:
//     - Needed to initialize TERMWND( RegSerial ) for secondary thread.
//     - Needed to create/initialize overlapped structures used in reads &
//       writes to COMM device.
//
//---------------------------------------------------------------------------
function TSerialIO.CreateRegCOMM(Num1,tipo1,bRate,bSize,stopB,flow1:integer):boolean;
begin

  CreateRegCOMM :=True;
  if regOk then exit;

  CreateRegCOMM :=false;
  with RegSerial^ do
  begin
    tipoCOMM :=tipo1;
    idComDev :=0;
    bPort    :=Num1;
    fConnected:=false;
    bByteSize:= bsize;      // 8;
    bFlowCtrl:=flow1;           // hardware

    bParity:= NOPARITY;
    bStopBits := stopB;   //   TWOSTOPBITS;  //ONESTOPBIT;

    dwBaudRate :=bRate;        // CBR_9600;

    osRead.hEvent:= CreateEvent( Nil,    // no security
                                 TRUE,    // explicit reset req
                                 FALSE,   // initial event reset
                                 Nil ) ; // no name :OVERLAPPED;

    if osRead.hEvent=0 then
    begin
      dispose(RegSerial);
      exit;
    end;

    osWrite.hEvent:= CreateEvent( Nil,    // no security
                                  TRUE,    // explicit reset req
                                  FALSE,   // initial event reset
                                  Nil ) ; // no name :OVERLAPPED;

    if osWrite.hEvent=0 then
    begin
      dispose(RegSerial);
      closeHandle(osRead.hEvent);
      exit;  // erro
    end;
  end;
  regOk:=true;
  CreateRegCOMM:=true;
end;


//---------------------------------------------------------------------------
//  BOOL NEAR DestroyTTYInfo( HWND hWnd )
//
//  Description:
//     Destroys block associated with TTY window handle.
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//  Win-32 Porting Issues:
//     - Needed to clean up event objects created during initialization.
//
//---------------------------------------------------------------------------

function TSerialIO.DestroyRegCOMM():boolean;
begin
  DestroyRegCOMM:=true;
  if not regOk then exit; // pointer ja desalocado
 
  with RegSerial^ do
  begin
    if fConnected then CloseConnection();    // force connection closed (if not already closed)

    closeHandle(osRead.hEvent);
    closeHandle(osWrite.hEvent);

    regOk:=false;
  end;
end;

//---------------------------------------------------------------------------
//  BOOL NEAR OpenConnection( HWND hWnd )
//
//  Description:
//     Opens communication port specified in the TTYINFO struct.
//     It also sets the CommState and notifies the window via
//     the fConnected flag in the TTYINFO struct.
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//  Win-32 Porting Issues:
//     - OpenComm() is not supported under Win-32.  Use CreateFile()
//       and setup for OVERLAPPED_IO.
//     - Win-32 has specific communication timeout parameters.
//     - Created the secondary thread for event notification.
//
//---------------------------------------------------------------------------

function GETHINST(hWnd1: HWND):longint;
begin
  GETHINST:= GetWindowLong(hWnd1,GWL_HINSTANCE);
end;

//---------------------------------------------------------------------------
//---------------------------------------------------------------------------
//---------------------------------------------------------------------------
//---------------------------------------------------------------------------
function TSerialIO.OpenConnection( ):boolean;
var
   s1:string;
   szPort:pChar;
   fRetVal :boolean;

   CommTimeOuts:TCOMMTIMEOUTS;

begin
  OpenConnection:=false;
  if not regOk then exit;


  with RegSerial^ do
  begin
    if fconnected then
    begin
      OpenConnection:=true;
      exit;
    end;

    str(bPort:1,s1);

    szPort:=pChar('COM'+s1);

    // open COMM device

     idComDev := CreateFile( szPort, GENERIC_READ or GENERIC_WRITE,
                  0,                    // exclusive access
                  NiL,                 // no security attrs
                  OPEN_EXISTING,
                  FILE_ATTRIBUTE_NORMAL or FILE_FLAG_OVERLAPPED, // overlapped I/O
                  0 );

    if idComDev = INVALID_HANDLE_VALUE then exit;

  // get any early notifications

    SetCommMask( idComDev, EV_RXCHAR ) ;

   // setup device buffers

    SetupComm( idComDev, 4096, 4096 ) ;

      // purge any information in the buffer

    PurgeComm( idComDev, PURGE_TXABORT or PURGE_RXABORT or
                         PURGE_TXCLEAR or PURGE_RXCLEAR ) ;

    // set up for overlapped I/O

    CommTimeOuts.ReadIntervalTimeout := 100; // $FFFFFFFF ;
    CommTimeOuts.ReadTotalTimeoutMultiplier := 20 ; // 0
    CommTimeOuts.ReadTotalTimeoutConstant := 1000 ;
    // CBR_9600 is approximately 1byte/ms. For our purposes, allow
    // double the expected time per character for a fudge factor.
    CommTimeOuts.WriteTotalTimeoutMultiplier := round(2*CBR_9600/dwBaudRate);
    CommTimeOuts.WriteTotalTimeoutConstant := 0 ;
    SetCommTimeouts( idComDev, CommTimeOuts ) ;


    fRetVal := SetupConnection( ) ;

    if (fRetVal) then fConnected:= TRUE
    else
    begin
      fConnected := FALSE ;
      CloseHandle( idComDev) ;
    end;
  end;

   OpenConnection:=fRetVal ;
end;  // end of OpenConnection()

//---------------------------------------------------------------------------
//  BOOL NEAR SetupConnection( HWND hWnd )
//
//  Description:
//     This routines sets up the DCB based on settings in the
//     TTY info structure and performs a SetCommState().
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//  Win-32 Porting Issues:
//     - Win-32 requires a slightly different processing of the DCB.
//       Changes were made for configuration of the hardware handshaking
//       lines.
//
//---------------------------------------------------------------------------

function TSerialIO.SetupConnection( ):boolean;
var
   fRetVal :boolean;
   dcb1 :DCB;
   i1:integer;


begin
  SetupConnection:=false;
  if not regOk then exit;

  dcb1.DCBlength := sizeof( DCB ) ;

  with  RegSerial^ do
  begin

    GetCommState( idComDev, dcb1 ) ;



    dcb1.BaudRate := dwBaudRate;                // ok
    dcb1.ByteSize := bByteSize;                 // ok
    dcb1.Parity   := bParity;                   // ok
    if bStopBits=1 then dcb1.StopBits:=0
    else dcb1.StopBits := bStopBits;                 // ???

   // setup hardware flow control

    case  RegSerial^.bFlowCtrl of
      0:dcb1.Flags:= HIPER_XONXOFF;          // Xon/Xoff
      1:begin                                // Hardware
          case RegSerial^.TipoCOMM of
            0:dcb1.Flags:= HIPER_HARDWARE;  // normal
            1:begin // Spectra
                dcb1.Flags:= (dcb1.Flags and $fff3);  // baixa fOutTxCtsFlow ;  Baixa fOutTxDsrFlow
                dcb1.Flags:= (dcb1.Flags and $ff1f);  // levanta fOutTxDtrFlow; baixa fDsrSensitivity
                                                     // baixa fTxContinue XonXoff
                dcb1.flags:= (dcb1.Flags and $f0ff); // baixa tudo
                dcb1.flags:= (dcb1.Flags and $afff); // levanta RTSControl Toggle w98 e w2000
              end;
          end;
        end;
      2:dcb1.Flags:= HIPER_NENHUM;
    end;

    dcb1.XonChar  := char(ASCII_XON) ;
    dcb1.XoffChar := char(ASCII_XOFF);
    dcb1.XonLim   := 100 ;
    dcb1.XoffLim  := 100 ;
    
    
    fRetVal := SetCommState( idComDev, dcb1 ) ;
    if not fRetVal then
    begin
      i1:=GetLastError;
      fRetVal:=(i1>0);
    end;


  end;
  SetupConnection:=fRetVal;
end;// end of SetupConnection()

//---------------------------------------------------------------------------
//  BOOL NEAR CloseConnection( HWND hWnd )
//
//  Description:
//     Closes the connection to the port.  Resets the connect flag
//     in the TTYINFO struct.
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//  Win-32 Porting Issues:
//     - Needed to stop secondary thread.  SetCommMask() will signal the
//       WaitCommEvent() event and the thread will halt when the
//       CONNECTED() flag is clear.
//     - Use new PurgeComm() API to clear communications driver before
//       closing device.
//
//---------------------------------------------------------------------------

function TSerialIO.CloseConnection():boolean;
begin
  CloseConnection:=true;
  if not regOk then exit;
   // set connected flag to FALSE

  with  RegSerial^ do
  begin
    fConnected := FALSE ;

    // disable event notification and wait for thread
    // to halt

    SetCommMask( idComDev, 0 ) ;

    // drop DTR

    EscapeCommFunction( idComDev, CLRDTR ) ;

    // purge any outstanding reads/writes and close device handle

    PurgeComm( idComDev, PURGE_TXABORT or PURGE_RXABORT or
                         PURGE_TXCLEAR or PURGE_RXCLEAR ) ;

    CloseHandle( idComDev ) ;
  end;
end;  // end of CloseConnection()

//---------------------------------------------------------------------------
//  int NEAR ReadCommBlock( HWND hWnd, LPSTR lpszBlock, int nMaxLength )
//
//  Description:
//     Reads a block from the COM port and stuffs it into
//     the provided buffer.
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//     LPSTR lpszBlock
//        block used for storage
//
//     int nMaxLength
//        max length of block to read
//
//  Win-32 Porting Issues:
//     - ReadComm() has been replaced by ReadFile() in Win-32.
//     - Overlapped I/O has been implemented.
//
//---------------------------------------------------------------------------

function TSerialIO.ReadCommByte( var str1:string):integer;
var
   fReadStat :boolean;
   ComStat1: ComStat ;
   dwErrorFlags:DWord;
   dwLength:DWord;
   dwError:DWord;
   lpszBlock:array [1..1024] of char;
   ior:DWORD;
   i1:integer;

begin
  ReadCommByte:=0;
  str1:='';
  if not regOk then exit;

  with  RegSerial^ do
  begin

   // only try to read number of bytes in queue
    ClearCommError( idComDev, dwErrorFlags, @ComStat1 ) ;
    dwLength:=comStat1.cbInQue;

     if dwLength>1 then dwLength:=1;  // ************** forco a ler 1 byte por vez

    if (dwLength > 0) then
    begin

      fReadStat := ReadFile( idComDev, lpszBlock, dwLength, dwLength, @osRead);

      if (not fReadStat) then
      begin

         ior:=GetLastError();
         if (ior = ERROR_IO_PENDING) then
         begin
//            OutputDebugString("\n\rIO Pending");
            // We have to wait for read to complete.
            // This function will timeout according to the
            // CommTimeOuts.ReadTotalTimeoutConstant variable
            // Every time it times out, check for port errors
            while(not GetOverlappedResult( idComDev, osRead, dwLength, TRUE )) do
            begin
              dwError := GetLastError();
              if(dwError <> ERROR_IO_INCOMPLETE) then
              begin
                  // an error occurred, try to recover
//                  wsprintf( szError, "<CE-%u>", dwError ) ;
//                  WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
                ClearCommError( idComDev, dwErrorFlags, @ComStat1 ) ;
                if (dwErrorFlags > 0) then  // mostro erro depois
                begin
//	          wsprintf( szError, "<CE-%u>", dwErrorFlags ) ;
//	          WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
                end;
                break;
              end;
            end;
         end
         else
         begin
            // some other error occurred
            dwLength := 0 ;
            ClearCommError( idComDev, dwErrorFlags, @ComStat1 ) ;
            if (dwErrorFlags > 0) then
            begin
//              wsprintf( szError, "<CE-%u>", dwErrorFlags ) ;
//              WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
            end;
         end;
      end;
    end;
  end;

  if dwLength>0 then
    for i1:=1 to dwLength do str1:=str1+lpszblock[i1];
    
  ReadCommByte:=dwLength;

end; // end of ReadCommBlock()


//---------------------------------------------------------------------------
//  BOOL NEAR WriteCommBlock( HWND hWnd, BYTE *pByte )
//
//  Description:
//     Writes a block of data to the COM port specified in the associated
//     TTY info structure.
//
//  Parameters:
//     HWND hWnd
//        handle to TTY window
//
//     BYTE *pByte
//        pointer to data to write to port
//
//  Win-32 Porting Issues:
//     - WriteComm() has been replaced by WriteFile() in Win-32.
//     - Overlapped I/O has been implemented.
//
//---------------------------------------------------------------------------

function TSerialIO.WriteCommBlock(cmd1:string):boolean;
type arr1 = array[1..256] of byte;
var
   fWriteStat :boolean;
   dwBytesWritten: DWord;
   dwErrorFlags:DWord;
   dwError:DWord;
   dwBytesSent:DWord;
   ComStat1:ComStat;
   dwBytesToWrite:DWord;
   ior:dWORD;
   i1:integer;
   p2:^arr1;

begin
  WriteCommBlock:=false;
  if not regok then exit;

  dwBytesToWrite:=length(cmd1);
  new(p2);
  for i1:=1 to dwBytesToWrite do p2^[i1]:=ord(cmd1[i1]);

//  WriteCommBlock1(RegSerial ,p1,dwBytesToWrite);

//  dwBytesSent:=0;
  with  RegSerial^ do
  begin
    fWriteStat := WriteFile( idComDev, p2^ , dwBytesToWrite, dwBytesWritten, @osWrite);


   // Note that normally the code will not execute the following
   // because the driver caches write operations. Small I/O requests
   // (up to several thousand bytes) will normally be accepted
   // immediately and WriteFile will return true even though an
   // overlapped operation was specified


   if ( not fWriteStat) then
   begin
      ior:=GetLastError();
      if ior= ERROR_IO_PENDING then
      begin
         // We should wait for the completion of the write operation
         // so we know if it worked or not

         // This is only one way to do this. It might be beneficial to
         // place the write operation in a separate thread
         // so that blocking on completion will not negatively
         // affect the responsiveness of the UI

         // If the write takes too long to complete, this
         // function will timeout according to the
         // CommTimeOuts.WriteTotalTimeoutMultiplier variable.
         // This code logs the timeout but does not retry
         // the write.

         while(not GetOverlappedResult( idComDev,OsWrite, dwBytesWritten, TRUE )) do
         begin
            dwError := GetLastError();
            if(dwError = ERROR_IO_INCOMPLETE) then
               // normal result if not finished
               dwBytesSent :=dwBytesSent + dwBytesWritten
            else
            begin
               // an error occurred, try to recover
//               wsprintf( szError, "<CE-%u>", dwError ) ;
//               WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
               ClearCommError( idComDev, dwErrorFlags, @ComStat1 ) ;
               if (dwErrorFlags > 0) then
               begin
//                  wsprintf( szError, "<CE-%u>", dwErrorFlags ) ;
//                  WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
               end;
               break;
            end;
         end;

{         dwBytesSent:=dwBytesSent + dwBytesWritten;

         if( dwBytesSent != dwBytesToWrite )
             wsprintf(szError,"\nProbable Write Timeout: Total of %ld bytes sent", dwBytesSent);
         else
             wsprintf(szError,"\n%ld bytes written", dwBytesSent);

         OutputDebugString(szError); }

      end
      else
      begin
         // some other error occurred
         ClearCommError( idComDev, dwErrorFlags, @ComStat1 ) ;
         if (dwErrorFlags > 0) then
         begin
//            wsprintf( szError, "<CE-%u>", dwErrorFlags ) ;
//            WriteTTYBlock( hWnd, szError, lstrlen( szError ) ) ;
         end;
         exit;
      end;
    end;
    
  end;

  dispose(p2);
  WriteCommBlock:=true;
end; // end of WriteCommBlock()

//------------------------------------------------------------------------------
//
//
//
//------------------------------------------------------------------------------


function TSerialIO.LerConfiguracaoSerial(var dcb1:DCB):boolean;
begin
  LerConfiguracaoSerial:=false;
  if not RegOk then exit;

  if GetCommState(RegSerial^.idComDev,dcb1) then
    LerConfiguracaoSerial:= true;
end;
//------------------------------------------------------------------------------
//
//
//
//------------------------------------------------------------------------------


function TSerialIO.AlterarConfiguracaoSerial(config:boolean):boolean;

begin
  AlterarConfiguracaoSerial:=false;
  if not RegOk then exit;

  Configurar:=config;

  NumCom.ItemIndex:=RegSerial.bPort-1;
{  case RegSerial.dwBaudRate of
    4800  :BRate.ItemIndex:=0;
    9600  :BRate.ItemIndex:=1;
    19200 :BRate.ItemIndex:=2;
    38400 :BRate.ItemIndex:=3;
    57600 :BRate.ItemIndex:=4;
    115200:BRate.ItemIndex:=5;
  end;

  BData.ItemIndex:=RegSerial.bByteSize-4;
  CtrlFluxo.ItemIndex:=RegSerial.bFlowCtrl;
  Paridade.ItemIndex:=RegSerial.bparity;
  StopB.ItemIndex:=RegSerial.bStopBits-1;
}

  ShowModal;

  if ModalResult=MrOk then
  begin

{
    RegSerial.dwBaudRate:=BaudRateARR [ BRate.ItemIndex ] ;

    RegSerial.bByteSize :=BData.ItemIndex+4;
    RegSerial.bFlowCtrl := CtrlFluxo.ItemIndex;

    RegSerial.bparity:=Paridade.ItemIndex;
    RegSerial.bStopBits:=StopB.ItemIndex+1;

 }
    if config then SetupConnection;

  end;
end;


//------------------------------------------------------------------------------
//
//
//
//------------------------------------------------------------------------------

procedure TSerialIO.FormCreate(Sender: TObject);
begin
  new(RegSerial);
  fillchar(RegSerial^,sizeof(RegSerial^),0);
  RegOk:=false;
end;


//------------------------------------------------------------------------------
//
//
//
//------------------------------------------------------------------------------

procedure TSerialIO.FormDestroy(Sender: TObject);
begin
  dispose(RegSerial);
  RegSerial:=nil;
  RegOk:=false;
end;

//------------------------------------------------------------------------------
//
//
//
//------------------------------------------------------------------------------
procedure TSerialIO.BitBtn1Click(Sender: TObject);
var svCom:byte;
begin
  if (not configurar) or (NumCom.ItemIndex=RegSerial.bPort) then ModalResult:=MrOk
  else
  begin
    svCom:=regSerial.bPort;  // devo restaurar se der algo errado
    CloseConnection;
    RegSerial.bPort:= NumCom.ItemIndex+1;
    if not OpenConnection then // mensagem de erro e restaurar antiga
    begin
      regSerial.bPort:=svcom;  // devo restaurar se der algo errado
      OpenConnection;
      beep;
    end
    else ModalResult:=MrOk;
  end;

end;

//************************************************************************
//
//  Comandos ST9000
//
//
//************************************************************************

function TSerialIO.ST9000_Comando(tp1:byte; var cmd1:string):boolean;
//const  duracao:array[0..7] of word = (5,800,1000,90,90,300,1000,8000);

var i1,i2,i3,mx1,tot1:integer;
    cks:byte;
    ch1,ch2:char;
    s1,s2:string;
    bool1:boolean;

begin
  ST9000_Comando:=false;
  cks:=0;
  for i1:=1 to length(cmd1) do cks:=(cks xor ord(cmd1[i1]));
  hex_asc(cks,ch1,ch2);
  cmd1:=ch_STX+cmd1+ch1+ch2+ch_ETX;

  mx1:=30;

  if WriteCommBlock(cmd1) then
  begin
    i2:=0;
    repeat
      i3:=ReadCommByte(s1);
      if i3=0 then
      begin
        inc(i2);
        delay_joao(1);
      end;
    until (i3>0) or (i2>mx1);

    if i3>0 then
    begin
      if (s1[1]=CH_ACK) then
      begin
        if (tp1=1) then ST9000_Comando:=true
        else
        begin // devo aguardar algum outro retorno
          bool1:=false;
          s2:='';
          tot1:=0;
          repeat
            i2:=0;
            repeat
              i3:=ReadCommByte(s1);
              if i3=0 then
              begin
                inc(i2);
                delay_joao(1);
              end;
            until (i3>0) or (i2>mx1);

            if i3>0 then
            begin
              s2:=s2+s1;
              tot1:=tot1+i3;
              if s1[i3]=ch_ETX then bool1:=true;
            end;
          until (bool1 or (i2>mx1));


          if bool1 and (tot1>4) then
          begin
            cmd1:='';
            for i1:=1 to tot1-4 do cmd1:=cmd1+s2[i1+1];
            ST9000_Comando:=true;
          end;
        end;
      end;
    end;
  end;
end;

//******************************************************************************
//
//******************************************************************************
function TSerialIO.get_rack_config(rk1:byte):boolean;
var
  i1,i2,i3:byte;
  ch1,ch2:char;
  s1:string;

begin
  get_rack_config:=false;
  s1:='I'+'D';  { local  }
  if ST9000_comando(4,s1) then
  begin
    if (s1[1]='I') and (s1[2]='D') then { vou verificar se a configuracao bate com a definida }
    begin
      for i1:=1 to 8 do
      begin
        ch1:=s1[2*i1+1]; ch2:=s1[2*i1+2];  i2:=asc_hex(ch1,ch2);
        case i2 of
          0 :i3:=1; { gage }
          6 :i3:=2; { rvdt }
          else i3:=0; { externo }
        end;

        conf_ST9000^[rk1].canal[2*i1-1].type_chn:=i3;
        conf_ST9000^[rk1].canal[2*i1  ].type_chn:=i3;
      end;
      get_rack_config:=true;
    end;
  end ;
end;


//******************************************************************************
//
//******************************************************************************
function TSerialIO.ST9000_rack_conect:boolean;
var s1:string;
begin
  s1:='RP';
  ST9000_rack_conect:=ST9000_comando(1,s1);
end;

//******************************************************************************
function TSerialIO.ST9000_Remoto_Local(Remoto: boolean): boolean;
var s1:string;
begin
  if Remoto then s1:='RM' else s1:='LC';
  ST9000_Remoto_Local:=ST9000_comando(1,s1);
end;

//******************************************************************************
function TSerialIO.ST9000_Liga_Desliga_Leds(ligar:boolean):boolean;
var s1:string;
begin
  if Ligar then s1:='LL' else s1:='LD';
  ST9000_Liga_Desliga_Leds:=ST9000_Comando(1,s1);
end;

//******************************************************************************
function TSerialIO.ST9000_Calibracao(chn1,opt1:integer): boolean;
const   cal_str:string[3] = ('O+-');      //  aplica calibracao pos, neg e cancela
var s1:string;
    ch1,ch2:char;
begin
  dec_asc(chn1,ch1,ch2);
  s1:='C'+cal_str[opt1+1]+ch1+ch2;
  ST9000_Calibracao:=ST9000_Comando(1,s1);
end;

//******************************************************************************
function TSerialIO.ST9000_AutoBalance(chn1:integer): boolean;
var s1:string;
    ch1,ch2:char;
begin
  dec_asc(chn1,ch1,ch2);
  s1:='ZA'+ch1+ch2+'00';
  ST9000_AutoBalance:=ST9000_Comando(2,s1);
end;

//******************************************************************************
function TSerialIO.ST9000_Passo_Zero(chn1, passo: byte): boolean;
var s1:string;
    ch1,ch2:char;
begin
  dec_asc(chn1,ch1,ch2);
  if passo>0 then s1:='Z+' else s1:='Z-';
  s1:=s1+ch1+ch2+'01';                  // depois alterado para variar o passo
  ST9000_Passo_Zero:=ST9000_Comando(2,s1);
end;


//******************************************************************************
function TSerialIO.ST9000_Configurar_Canal(can1: byte): boolean;
var s1,s2,s3:string;
    ch1,ch2:char;
    i1:integer;

begin
  with conf_system^.canais_ad[can1].canal do  // ST9000^[rk1].canal[chn1] do
  begin
    dec_asc(conf_system^.canais_ad[can1].canal_1,ch1,ch2);           // canal do modulo MUX ST7000
    case type_st9000 of
      1:begin
          if (nGanho<1) or (nGanho>8) then nGanho:=1;
          if (nExcita<1) or (nExcita>8) then nExcita:=1;
          if (nResCalib<1) or (nResCalib>4) then nResCalib:=1;
          
          s1:='CC'+ch1+ch2+chr($30+nganho)+chr($30+nexcita)+chr($30+nResCalib);

          str(nFiltro:4,s2);
          for i1:=1 to 4 do if s2[i1]=' ' then s2[i1]:='0';
        end;
{
      2:begin
          s1:='CC'+ch1+ch2;

          auxi1:=round(ganho_rvdt*410);

          auxi:=auxi1 and $00ff;            auxb2:=auxi;
          auxi:=(auxi1 and $ff00) shr 8;    auxb1:=auxi;

          hex_asc(auxb1,ch1,ch2);            s1:=s1+ch2;
          hex_asc(auxb2,ch1,ch2);            s1:=s1+ch1+ch2;
          str(filt_rvdt:4,s2);
          for i1:=1 to 4 do if s2[i1]=' ' then s2[i1]:='0';
        end;}
    end;

    s3:=unid+'    ';  SetLength(s3,4);
    s1:=s1+s2+'      '+s3+'      ';
  end;
  ST9000_Configurar_Canal:=ST9000_Comando(2,s1);
end;

//************************************************************************
//

function TSerialIO.LerRetorno(var str1:string):boolean;
var i1,i2,i3,tot1,mx1:integer;
    s1,s2:string;
    bool1:boolean;

begin
  LerRetorno:=false;
  str1:='';
  mx1:=100000;

  i2:=0;
  repeat
    i3:=ReadCommByte(s1);
    if i3=0 then inc(i2);
  until (i3>0) or (i2>mx1);

  if (i3>0) then
  begin
    if (s1[1]=CH_ACK) then LerRetorno:=true
    else
    begin   // devo aguardar algum outro retorno
      bool1:=false;
      s2:='';
      tot1:=0;
      repeat
        i2:=0;
        repeat
          i3:=ReadCommByte(s1);
          if i3=0 then inc(i2);
        until (i3>0) or (i2>mx1);

        if i3>0 then
        begin
          s2:=s2+s1;
          tot1:=tot1+i3;
          if (s1[i3]=ch_ETX) then bool1:=true;
        end;
      until (bool1 or (i2>mx1));


      if bool1 and (tot1>4) then
      begin
        str1:='';
        for i1:=1 to tot1-4 do str1:=str1+s2[i1+1];
        LerRetorno:= true;
      end;
    end;
  end;
end;


//************************************************************************
//
//  Comandos ST9000
//
//  tp1=0 - comando sem retorno
//  tp1=1 - comando retorna ACK
//  tp1=2 - comando retorna resposta
//
//
//
//************************************************************************

function TSerialIO.Comando_MUX(tp1:byte; var cmd1:string):boolean;
var i1:integer;
    cks:byte;
    ch1,ch2:char;
    dd0,dd1,rr0,rr1:byte;
    s0,s1:string;
    Erro1:byte;      // 0-ok; 1-erro na escrita; 2-erro na leitura; 3-erro no retorno local; 4-erro na resposta

begin
  Comando_MUX:=false;
  cks:=0;
  for i1:=1 to length(cmd1) do cks:=(cks xor ord(cmd1[i1]));
  hex_asc(cks,ch1,ch2);
  s0:=ch_STX+cmd1+ch1+ch2+ch_ETX;

  erro1:=0;

  if not WriteCommBlock(s0) then erro1:=1
  else
  begin
    if not LerRetorno(s0) then erro1:=2  // leitura do echo local
    else
    begin
      if (s0<>cmd1) then  erro1:=3       // Checando se string de retorno esta ok
      else
      begin
        if not LerRetorno(s1) then erro1:=4  // leitura do retorno
        else
        begin
          if tp1=1 then Comando_Mux:=true
          else
          begin
            dd0:=asc_hex(cmd1[1],cmd1[2]);
            rr0:=asc_hex(cmd1[3],cmd1[4]);
            dd1:=asc_hex(s1[1],s1[2]);
            rr1:=asc_hex(s1[3],s1[4]);

            if (dd0<>rr1) or (dd1<>rr0) then erro1:=5
            else
            begin
              cmd1:='';

              for i1:=5 to length(s1) do cmd1:=cmd1+s1[i1];
            end;
          end;
        end;
      end;
    end;
  end;

end;


//************************************************************************
//

function TSerialIO.Lerbuffer(first:boolean; var str1:string):byte;
var i1,i2,i3,tot1,mx1:integer;
    s1,s2:string;
    bool1:boolean;
    cks:byte;

begin
  LerBuffer:=100;
  mx1:=5000000;

  if first then s1:=ch_NACK else s1:=ch_ACK;
  SerialIO.WriteCommBlock(s1);

  str1:='';
  bool1:=false;
  s2:='';
  tot1:=0;
  repeat
    i2:=0;
    repeat
      i3:=ReadCommByte(s1);
      if i3=0 then inc(i2);
    until (i3>0) or (i2>mx1);

    if i3>0 then
    begin
      s2:=s2+s1;
      inc (tot1); // :=tot1+i3;

      if x_modem then
      begin
        if (tot1>=132) then
        begin
          bool1:=true;
          x_modem:=false;
        end;
      end
      else
      begin
        case s1[i3]  of
          ch_SOH:begin
                   x_modem:=true;
                   s2:=s1;
                   tot1:=1;
                 end;
          ch_ETX:begin
                   bool1:=true;
                   LerBuffer:=101;
                 end;
          ch_EOT:begin
                   bool1:=true;
                   LerBuffer:=ASCII_EOT;
                 end;
        end;
      end;
    end;
  until (bool1 or (i2>mx1));

//  x_modem:=false;

  if bool1 and (tot1>131) then
  begin
    cks:=0;
    for i1:=4 to 132 do cks := cks xor ord(s2[i1]);

    if ((cks=0) and (ord(s2[2])=(ord(s2[3]) xor $ff)))then
    begin                                  //  tudo beleza -> manda bloco p/ buffer
      str1:=s2;
      LerBuffer:=0;
{      s1:=ch_ACK;
      SerialIO.WriteCommBlock(s1);}


    end;
  end;
end;


end.

