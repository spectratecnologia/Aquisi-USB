unit UUSBEnvio;

interface

uses
  Classes, UThreadACK, UTipos;

type
  ThreadUSBEnvio = class(TThread)
    procedure SetEndpoint(ep: Integer);
    procedure SetData(data: PByte);
    procedure SetLen(len: Integer);
  private
    endpoint: Integer;
    data: PByte;
    len: Integer;
    resultado: Boolean;
  public
    destructor Destroy; override;
  protected
    procedure Execute; override;
  end;

  USBEnvio = class(TObject)
    constructor Create(ep: Integer);
    function EnviaCru(buf: PByte; len: Integer): Boolean;
    function EnviaCruComThread(buf: PByte; len: Integer): ThreadUSBEnvio;
    function EnviaEEsperaACK(buf: PByte; len: Integer; timeout: Integer = 500): Boolean; overload; // Bloqueia
    function EnviaEEsperaACK(buf: PByte; len: Integer; var pacote_ack: ArrayOfByte; var ack_len: Integer; timeout: Integer = 500): Boolean;  overload;
    function EnviaEEsperaACK(buf: PByte; len: Integer; buf_ack: PByte; var ack_len: Integer; timeout: Integer = 500): Boolean; overload;

    procedure SetEndpoint(ep: Integer);
    procedure SetThreadACK(thread: TThreadACK);
  private
    endpoint: Integer;
    thread_ack: TThreadACK;
  end;


implementation

uses SysUtils, UConstantes, UGlobais;

{ ThreadUSBRecebimento }

function USBEndPoint_XferData(buf: PByte; len: Longint; ep: Integer): Boolean; cdecl; far; external 'usb.dll';
function USBEndPoint_IsIn(ep: Integer): Boolean; cdecl; far; external 'usb.dll';


constructor USBEnvio.Create(ep: Integer);
begin
     SetEndpoint(ep);
end;

function USBEnvio.EnviaCru(buf: PByte; len: Integer): Boolean;
begin
     result := USBEndPoint_XferData(buf, len, self.endpoint);
end;

function USBEnvio.EnviaCruComThread(buf: PByte; len: Integer): ThreadUSBEnvio;
var
  t: ThreadUSBEnvio;
begin
     t := ThreadUSBEnvio.Create(True);
     t.SetEndpoint(self.endpoint);
     t.SetLen(len);
     t.SetData(buf);
     t.FreeOnTerminate := False;
     t.Resume();
     result := t;
end;


function USBEnvio.EnviaEEsperaACK(buf: PByte; len: Integer; var pacote_ack: ArrayOfByte; var ack_len: Integer; timeout: Integer = 500): Boolean;
var
   t: ThreadUSBEnvio;
   transmitiu: Boolean;
   retransmissoes: Integer;
begin
     retransmissoes := 0;
     transmitiu := False;
     while not transmitiu and (retransmissoes < NUM_RETRANSMISSOES) do
     begin
         t := EnviaCruComThread(buf, len);
         WriteLog('[USBEnvio] Transmissao ' + IntToStr( retransmissoes ));
         t.WaitFor();
         FreeAndNil(t);
//         transmitiu := thread_ack.EsperaACK(buf, len, timeout, pacote_ack, ack_len);
         transmitiu := thread_ack.EsperaACK(buf, len, timeout);
         retransmissoes := retransmissoes + 1;
     end;

     result := transmitiu;
end;

function USBEnvio.EnviaEEsperaACK(buf: PByte; len: Integer; timeout: Integer = 500): Boolean;
var
   pa: PArrayOfByte;
   a2: Array [0..TAMANHO_MAXIMO_PACOTE_USB] of Byte;
   ack_len: Integer;
begin
     pa := PArrayofByte(@a2);
     result := EnviaEEsperaACK(buf, len, pa^, ack_len);
end;

function USBEnvio.EnviaEEsperaACK(buf: PByte; len: Integer; buf_ack: PByte; var ack_len: Integer; timeout: Integer = 500): Boolean;
var
   i1:integer;
   a2: Array [0..TAMANHO_MAXIMO_PACOTE_USB] of Byte;
   pa: PArrayOfByte;
begin
     pa := PArrayOfByte(buf_ack);
     result := EnviaEEsperaACK(buf, len, pa^, ack_len);

{     a2[0]:=buf^;

     fillchar(a2,sizeof(a2),0);
     pa := PArrayofByte(@a2);
     result := EnviaEEsperaACK(buf, len, pa^, ack_len);
}

end;

procedure USBEnvio.SetEndpoint(ep: Integer);
begin
     self.endpoint := ep;
//     Assert(not USBEndPoint_IsIn(self.endpoint), 'Endpoint tem que ser de saída!');
end;

procedure USBEnvio.SetThreadACK(thread: TThreadACK );
begin
     self.thread_ack := thread;
end;

{ ThreadUSBEnvio }

destructor ThreadUSBEnvio.Destroy;
begin
  FreeMem(self.data);
  inherited;
end;

procedure ThreadUSBEnvio.Execute;
begin
  self.resultado := USBEndPoint_XferData(self.data, Self.len, self.endpoint);
end;

procedure ThreadUSBEnvio.SetData(data: PByte);
var
  I: Integer;
  mydata: PByte;
  pmydata: PByte;
  pdata: PByte;

begin
     mydata := GetMemory(self.len);
     pmydata := mydata;
     pdata := data;
     for I := 0 to len - 1 do
     begin
       pmydata^ := pdata^;
       Inc(pdata);
       Inc(pmydata);
     end;
     self.data := mydata;
end;

procedure ThreadUSBEnvio.SetEndpoint(ep: Integer);
begin
     self.endpoint := ep;
end;

procedure ThreadUSBEnvio.SetLen(len: Integer);
begin
     self.len := len;
end;

end.

