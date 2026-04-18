unit ThUSBRecebimento;

interface

uses
  Classes, SysUtils, Chart, Series, ThPlotagem, Wintypes, UConstantes;

type
  ThreadUSBRecebimento = class(TThread)
    procedure SetEndpoint(ep: Integer);
    function Recebe(buf: PByte; len: Longint): Boolean;
    procedure Repassa(buf: PByte; len: Longint); virtual; abstract;
  protected
    endpoint: Integer;
    procedure Execute; override;
  end;

implementation

uses
  UGlobais, Windows;

{ Important: Methods and properties of objects in visual components can only be
  used in a method called using Synchronize, for example,

      Synchronize(UpdateCaption);

  and UpdateCaption could look like,

    procedure ThreadUSB.UpdateCaption;
    begin
      Form1.Caption := 'Updated in a thread';
    end; }

{ ThreadUSB }

function USBDevice_LastLen(ep: Integer): Integer; cdecl; far; external 'usb.dll';
function USBEndPoint_XferData(buf: PByte; len: Longint; ep: Integer): Boolean; cdecl; far; external 'usb.dll';

procedure ThreadUSBRecebimento.Execute;
var
   tamanho: Integer;
   buf: PByte;
   resultado: Boolean;
   novo_buf: PByte;
begin
     buf := GetMemory(TAMANHO_MAXIMO_PACOTE_USB);
     while not Terminated do
     begin
          resultado := Recebe(buf, TAMANHO_MAXIMO_PACOTE_USB);
          tamanho := USBDevice_LastLen(self.endpoint);
          if ( (tamanho > 0) and (resultado = True) ) then
          begin
               //WriteLog('[ThreadUSBRecebimento] Chegou pacote (tamanho ' + IntToStr(tamanho) + ')');
               novo_buf := GetMemory(tamanho);
               CopyMemory(novo_buf, buf, tamanho);

               //WriteLog, '[ThreadUSBRecebimento] Chegou algo. Primeiro byte = ' + IntToStr(buf^) + #13#10);

               Repassa(novo_buf, tamanho);
          end;
     end;
     FreeAndNil(buf);
end;

function ThreadUSBRecebimento.Recebe(buf: PByte; len: Integer): Boolean;
begin
     result := USBEndPoint_XferData(buf, len, self.endpoint);
end;

procedure ThreadUSBRecebimento.SetEndpoint(ep: Integer);
begin
     endpoint := ep;
end;

end.
