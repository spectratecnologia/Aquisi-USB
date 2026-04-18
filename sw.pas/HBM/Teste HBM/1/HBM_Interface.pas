//* *********************************************************************
//* INTERFAC.H
//* Project: HBM Driver DLL
//* Purpose: define constants for the interface base functions
//* Heiko Hofmann 12.10.93
//* Ported to 32-Bit: Ho 24.11.95
//* *********************************************************************
unit HBM_Interface;

interface

type
  HBM_IO = object

	procedure AOWrite(Chan:integer; Voltage:double);
	procedure DIORead(Chan:integer; var State:variant);
	procedure DIOWrite(Chan:integer; State:integer);
//	VARIANT GetReadblock(Chan:smallint; VARIANT* Vbuf);
	procedure InitializeChannel(Chan:smallint);
	procedure LoadDeviceSetup(DIndex:smallint; FileName:WideString);
	procedure Clear();
	procedure ConnectChannel(Chan, Source, HWType, HWSlot, HWSubSlot, Port, Bit, Signal, ScaleType, SRGroup:smallint; dt:single; FORMULA:WideString);
	procedure SetReadblockSize(Chan, BlockSize:smallint);
//	procedure WriteChannelData(Chan, StartIndex, Count:integer; VARIANT* Vbuf);
//	VARIANT ReadblockSize(Chan:smallInt);
	procedure CloseDevice(DIndex:SmallInt);
	procedure OpenDevice(DIndex:SmallInt);
//	procedure Command(Cmd, NofChans:smallInt; VARIANT* ChanList, VARIANT* ParList);
//	procedure CreateOnlineComputation(Chan, CompType:smallInt; FORMULA:WideString; FuncCode, NofParams:SmallInt; VARIANT* Param);
	procedure LoadChannelSetup(Chan:SmallInt;  FileName:WideString);
//	procedure CreateDevice(Name:WideString; DevType, Port:SmallInt; Baudrate:Integer; Parity, DataBits, StopBits:SmallInt; RecvBuf:integer; const VARIANT& Address:Variant; Timeout:integer; const VARIANT& SampleRate);
	function  GetChannelFromName(strName:WideString):variant;
	procedure SaveDeviceSetup(DevIndex:smallint; FileName:WideString);
//	procedure GetChannelProperty( Chan, PropIndex:smallInt; VARIANT* PropVal);
//	procedure SetChannelProperty(const VARIANT& Channel; PropIndex:SmallInt; const VARIANT& PropVal);
//	// method 'CBFetch64' not emitted because of invalid return type or parameter type

	procedure SetChannelActivation( Chan, State:smallint);
//	procedure Read( DIndex, DataMode, SkipBytes, Term:smallint; MaxCount:integer; VARIANT* ASCIIBuf, VARIANT* ByteBuf);
	procedure WriteCommand( DIndex:smallint; Cmd:wideString; Term:smallInt; Count:integer);
//	procedure GetScale(Chan:smallInt; VARIANT* ScaleType, VARIANT* UserScaleType, VARIANT* NofScalePoints, VARIANT* Param);
//	procedure SetScale( Chan, ScaleType, UserScaleType, NofScalePoints:smallInt; VARIANT* Param);
	procedure InitializeDevice( Idx:smallInt);
//	procedure SetDeviceProperty( Index, PropIndex:smallInt; const VARIANT& PropVal);
	procedure LoadDefinition( FileName:WideString);
//	procedure ReadChannelData( Chan:smallInt; VARIANT* Vbuf; StartIndex, Count:integer);
	procedure SaveDefinition( FileName:WideString);
  function  GetDeviceStatus( Index, InfoType:smallInt):variant;
//	procedure SetComlog(const VARIANT& newValue);
//	procedure GetDeviceProperty( Index,  PropIndex:smallInt; VARIANT* vProp);
	function MVal(Chan, Index: SmallInt):variant;
	procedure MPut( Chan, Index:smallInt; vNewValue:double);
//	procedure GetMVLine( StartChan, EndChan, Index:smallInt; VARIANT* Vbuf, GETINDEX:smallInt);
//	// method 'GetMVLine64' not emitted because of invalid return type or parameter type
	procedure SetIOTimeout(TIMO:integer);
	function SyncWrite(DIndex:smallInt; Cmd:WideString):variant;
	procedure SetDriverInfo(DevID:smallInt; DriverLib:WideString; SetupModule:WideString; SupportsBufferedACQ:smallInt);
	// method 'GetActiveMVLine64' not emitted because of invalid return type or parameter type
	procedure ShowHardwareDeviceSetup( DIndex:smallInt);
	procedure SimpleConnect( Chan, DevID, Slot, SubChan:SmallInt);
	procedure ShowHardwareChannelSetup( Chan:SmallInt);
//	procedure CBGetCounters( Chan:SmallInt; VARIANT* Oldest, VARIANT* Newest);
//	// method 'GetReadblock64' not emitted because of invalid return type or parameter type
//	function CBFetch( Chan:smallInt; From:double, Count:integer; VARIANT* Vbuf):variant;

    procedure AutoScan( PortToScan:smallInt; TCPSubnetStart:wideString; TCPSubnetStop:wideString; CreateTimeChan, MaxTimeChans:integer);
    procedure GetSensorProperty( Chan, PropIndex:smallInt; var PropVal:variant);
    procedure ScanSensor( Chan:smallInt; var vTEDS:variant; var vTID:variant);
    procedure CBAlloc(Chan:smallInt; BufSize:integer; var Param3: Variant);
    procedure CBFree(chan:smallInt);
    procedure AutoZero(Chan:smallInt; var ZeroValue:double; Mode,AvgTime:smallInt);

  end;

implementation






end.

(*

const

  WIN95 = 95;
  WINNT = 400;
  WINXP = 500;

//OSVERSIONINFO VerInfoBuf;

  MAX_PORTS_OPEN = 128;
// //#define GPIB_SUPPORT
// #define RS232_SUPPORT
// #define TCPIP_SUPPORT
// #define USB_SUPPORT
// #define MULTI_THREAD

  PORT_NI_GPIB0 = 488;
  PORT_NI_GPIB1 = 489;
  PORT_NI_GPIB2 = 490;
  PORT_NI_GPIB3 = 491;

// RS232 COM ports
  PORT_COM1 = 1;
  PORT_COM2 = 2;
  PORT_COM3 = 3;
  PORT_COM4 = 4;
  PORT_COM5 = 5;
  PORT_COM6 = 6;
  PORT_COM7 = 7;
  PORT_COM8 = 8;
// RS485 COM ports
  PORT_COM1X = 10;
  PORT_COM2X = 20;
  PORT_COM3X = 30;
  PORT_COM4X = 40;
  PORT_COM5X = 50;
  PORT_COM6X = 60;
  PORT_COM7X = 70;
  PORT_COM8X = 80;

  PORT_LPT1 = 90;
  PORT_LPT2 = 91;

  PORT_TCPIP = 100;
  PORT_USB   = 200;

  PORT_INTERNAL = 99;

  INTERLINK_MODE = 95;

  ERR_PORT_OPEN_FAILED    = -1;
  ERR_NO_PORT_SELECTED    = -2;
  ERR_SETPORT_FAILED      = -3;
  ERR_PORT_NOT_OPEN       = -4;
  ERR_PORT_ALREADY_OPEN   = -5;
  ERR_PORT_CLOSE_FAILED   = -6;
  ERR_PORT_NOT_AVAILABLE  = -7;
  ERR_BUFF_ALLOC_FAILED   = -8;
  ERR_INVALID_PORT        = -9;
  ERR_GETCOMMSTATE_FAILED = -30;
  ERR_SETCOMMSTATE_FAILED = -31;
  ERR_SETUPCOMM_FAILED    = -32;

  ERR_TIMO                = -10;
  ERR_RXBUF_OVFL          = -11;
  ERR_WRITEPORT_FAILED    = -12;
  ERR_OVERRUN             = -13;

  ERR_OPEN_LOGFILE        = -20;
  ERR_WRITE_LOGFILE       = -21;
//  ERR_USB_READ_FAILED     = -22;

  ERR_COMMBREAK_FAILED    = -23;

  ERR_USB_WRITE_FAILED    = -6001;
  ERR_USB_READ_FAILED     = -6002;
  ERR_USB_NOT_SUPPORTED   = -6003;
  ERR_USB_PORT_OPEN_FAILED= -6004;

  ERR_SEMAPHORE_BLOCKED   = -7000;

  ASCII_CR = 13;
  ASCII_LF = 10;

  QUEST_MARK_CHAR = 63;
  START_INTERPRETER = '\x12'; //"\x12"
  START_MONITOR     = '\x19'; //"\x19"
  RS232_ONLY        = -1;
  RECV_BUFF_EXCEEDED = -1;

  DEFAULT_TIMO  = 3000;    //3000L                 /* msec */
  BUS_SCAN_TIMO =  100;    // 100L                 /* msec */
  SMALL_TIMO    =  200;    // 200L                 /* msec */

  WRITE_TIMO    = 2000;    //2000L	               /* msec */

  WAIT_AFTER_INTERPRETER_START = 500;      //500L  /* msec */

  MAX_GPIB_ADDRESS  = 16;
  MAX_RS485_ADDRESS = 31;

  ADR_QUERY = 'ADR?\n'; //"ADR?\n"
  ID_QUERY  = 'IDW?\n'; //"IDN?\n"

  LOGTYPE_SENDTERM      = 0;
  LOGTYPE_RCVTERM       = 1;
  LOGTYPE_RCVUNTERM     = 2;
  LOGTYPE_TIMO          = 3;
  LOGTYPE_ERR           = 4;
  LOGTYPE_FLUSH         = 5;
  LOGTYPE_OPENPORT      = 6;
  LOGTYPE_CLOSEPORT     = 7;
  LOGTYPE_DCL           = 8;
  LOGTYPE_INTERPRETER   = 9;
  LOGTYPE_SELPORT       = 10;
  LOGTYPE_SELADDRESS    = 11;
  LOGTYPE_CONFIGPORT    = 12;
  LOGTYPE_STATUS        = 13;
  LOGTYPE_SENDUNTERM    = 14;
  LOGTYPE_INFO          = 15;

type

  GPIBCTRL = record
    SendEOIOnWrite:smallint;     // int
    TermReadOnEOS:smallint;      // int
    SendEOIWithEOS:smallint;     // int
    EOSByte:smallint;            // int
    TypeOfCompare:smallint;      // int
    RepeatAddressing:smallint;   // int
    Timo:longint;                // long
  end;

  EXTCOM = record
    fOutxCtsFlow:LongWord;          // DWORD
    fOutxDsrFlow:LongWord;          // DWORD
    fDtrControl:LongWord;           // DWORD
    fDsrSensitivity:LongWord;       // DWORD
    fRtsControl:LongWord;           // DWORD
    fOutX:LongWord;                 // DWORD
    fInX:LongWord;                  // DWORD
    fAbortOnError:LongWord;         // DWORD
    XonChar:char;                   // char
    XoffChar:char;                  // char
    XonLim:word;                    // WORD
    XoffLim:word;                   // WORD
    fTXContinueOnXoff:longWord;     // DWORD
  end;


// * Function prototyping *********************************************** */
function CheckPrivilege:integer;

function HBM_EnableNTPortIO(i1:smallint):integer; pascal;
int pascal HBM_DisableNTPortIO(int);

int pascal HBM_OpenInterfaceLib(void);
int pascal HBM_CloseInterfaceLib(void);
int pascal HBM_CloseInterpreterEx(int,int);

int pascal HBM_GetComLibVersion(char *Buf);
int pascal HBM_OpenPort(int Port, long Baud, char *Parity, int Data, int Stop, int RecvBuff);
int pascal HBM_SelectPort(int Port);
int pascal HBM_ClosePort(void);
int pascal HBM_ClosePortEx(int Port);
int pascal HBM_FlushInQueue(void);
int pascal HBM_FlushInQueueEx(HANDLE PortHandle,int PortId,unsigned int Socket);

int pascal HBM_FlushOutQueue(void);
int pascal HBM_ActivateInterpreter(long DelayTime);
int pascal HBM_ActivateInterpreterEx(int Port, int Addr, long DelayTime);
int pascal HBM_ReadPort(char *Buff,int MaxCount, int *Status, int *ReadCnt, int Term);
int pascal HBM_ReadPortEx(HANDLE PortHandle,int PortId,unsigned int Socket,char *Buff, 
                          int MaxCount, int *Status, int *ReadCnt, int Term);

int pascal HBM_GetSocket(int Port,int Address,unsigned int *Socket,HANDLE *PortHdl);
int pascal HBM_WritePort(char *Buff);
int pascal HBM_WritePortCount(char *Buff, int Count);
int pascal HBM_WritePortEx(HANDLE PortHandle,int PortId,unsigned int Socket,char *Buff);

int pascal HBM_ReleaseSocketEx(HANDLE PortHandle,int PortId,unsigned int SocketNo);

int pascal HBM_SetTimeout(long MilliSeconds);
long pascal HBM_GetCurrTimeout(void);
int pascal HBM_FindDevices(char *IDPattern,int *AddressArray);
int pascal HBM_SelectDevice(int Address);


int pascal HBM_SetupComLog(char * FileName, int MaxLines, int OpMode);
int pascal HBM_EnableComLog(void);
int pascal HBM_DisableComLog(void);
int pascal HBM_PauseComLog(short Mode);

int pascal HBM_WriteLog(char *Msg, int LogType);

int pascal HBM_SetEOIMode(int Mode);
int pascal HBM_Delay(long twait);

long pascal HBM_GetSysTime(void);
double pascal HBM_GetSysTimeEx(void);

int pascal HBM_GetSerInQLen(void);
int pascal HBM_GetSerOutQLen(void);
int pascal HBM_ComBreak(short);

int pascal HBM_Read2Bin(short *Buff, unsigned int count);
int pascal HBM_Read4Bin(long *Buff, unsigned int count);

int pascal HBM_GetPortInfo(int *Port,int *Addr);

int pascal HBM_ResetInterface(void);
int pascal HBM_SetCTSMode(int Mode);
int pascal HBM_SetExtendedComPars(struct EXTCOM *p);


int pascal HBM_Spider8_WakeUp(void);
int pascal HBM_Spider8_Sleep(void);

/* GPIB specific */
int pascal HBM_SetGPIBCtrlBlock(int SendEOIOnWrite, int TermReadOnEOS, int SendEOIWithEOS, int EOSByte, int TypeOfCompare, int RepAdr, long Timo);
int pascal HBM_InitGPIBCtrlBlock(void);

/* For internal use only */
int  GetFreeGPIBHandle(int);
void ErrorDump(void);
void GetPortText(int PortId, char *s1, char *s2);
int Init_GpibFuncPtr();

int GetOSVersionInfo(void);

int NT_AllowPortIO(int);
int NT_LockPortIO(int);

double pascal HBM_GetHighResTime(void);

BOOL DrvExec(HANDLE Drv, ULONG OpCode, ULONG Par1, ULONG Par2, ULONG Par3,
			 void *Result, ULONG ResultSize);

void pascal FloatToString(char *Buff, double r, int Prec);

/* End of INTERFAC.H ************************************************* */





implementation








end.


{    h1,hand:THandle;
    d1,d2:integer;
    e1:DWord;
    desc0:WINRTUSB_INTERFACE_DESCRIPTOR;
    Desc1:WINRTUSB_DEVICE_DESCRIPTOR;
    Desc2:WINRTUSB_CONFIGURATION_DESCRIPTOR;
    ep0,ep1,ep2,ep3,ep4,ep5:WINRTUSB_ENDPOINT_DESCRIPTOR;

    prv1:buff_type;
    l1,l2:integer;
    po:POVERLAPPED;

    rego:OVERLAPPED;
    c1,c2:cardinal;
    r1:extended;

    pc1:^cardinal;      }
begin

(*

  SetLastError(0);
  pc1:=@d1;
  h1:=LoadLibrary('c:\windows\system32\WinRTUSB.dll');
  e1:=GetLastError;
  i1:=0;
  hand:=0;
//  fillchar(desc,sizeof(desc),0);

//  new (rego);
  hand:=WinRTOpenHandle('ST7100D',0,false);
  if (hand=INVALID_HANDLE_VALUE) then
  begin
    e1:=GetLastError;
    exit;
  end;

  i1:=WinRTGetInterfaceDescriptor(hand,desc0);      e1:=GetLastError;
  i1:=WinRTGetDeviceDescriptor(hand,desc1);         e1:=GetLastError;
  i1:=WinRTGetConfigDescriptor(hand,desc2);         e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,0,ep0);       e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,1,ep1);       e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,2,ep2);       e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,3,ep3);       e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,4,ep4);       e1:=GetLastError;
  i1:=WinRTGetEndpointDescriptor(hand,5,ep5);       e1:=GetLastError;

  i1:=WinRTGetDriverVersion(hand,v1,v2);
  e1:=GetLastError;


  i1:=WinRTClearStall(hand,3);
  e1:=GetLastError;

