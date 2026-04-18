unit USB_Basic;

interface

uses Windows;

(*
const

  ENDPOINT_DIRECTION_MASK = $80;

  // the endpoint types - per 9.6.4 of USB spec
  ENDPOINT_TYPE_CONTROL     = $00;
  ENDPOINT_TYPE_ISOCHRONOUS = $01;
  ENDPOINT_TYPE_BULK        = $02;
  ENDPOINT_TYPE_INTERRUPT   = $03;

  REQUEST_TYPE_STANDARD     = $00;
  REQUEST_TYPE_CLASS        = $20;
  REQUEST_TYPE_VENDOR       = $40;

  REQUEST_TYPE_DEVICE       = $00;
  REQUEST_TYPE_INTERFACE    = $01;
  REQUEST_TYPE_ENDPOINT     = $02;
  REQUEST_TYPE_OTHER        = $03;

  // standard request codes - per Table 9-3 of USB spec
  REQUEST_GET_STATUS        = $00;
  REQUEST_CLEAR_FEATURE     = $01;
  REQUEST_SET_FEATURE       = $03;
  REQUEST_SET_ADDRESS       = $05;
  REQUEST_GET_DESCRIPTOR    = $06;
  REQUEST_SET_DESCRIPTOR    = $07;
  REQUEST_GET_CONFIGURATION = $08;
  REQUEST_SET_CONFIGURATION = $09;
  REQUEST_GET_INTERFACE     = $0A;
  REQUEST_SET_INTERFACE     = $0B;
  REQUEST_SYNCH_FRAME       = $0C;

////////////////////////////////////////////////////////////
//  WinRTUsbStatus.h - WinRT for USB Status codes
//  Copyright (c) 2000, BSquare Corporation
////////////////////////////////////////////////////////////

// MessageId: WINRTUSB_STATUS_CRC
//
// MessageText:
//
//  The last data packet from the endpoint contained a CRC error.
//
  WINRTUSB_STATUS_CRC = $E0100001;

// MessageId: WINRTUSB_STATUS_BTSTUFF
//
// MessageText:
//
//  The last data packet from the endpoint contained a bit stuffing violation
//
  WINRTUSB_STATUS_BTSTUFF = $E0100002;

// MessageId: WINRTUSB_STATUS_DATA_TOGGLE_MISMATCH
//
// MessageText:
//
//  The last data packet from the endpoint had a data toggle packet
//  identifier that did not match the expected value.
//
  WINRTUSB_STATUS_DATA_TOGGLE_MISMATCH = $E0100003;

// MessageId: WINRTUSB_STATUS_STALL_PID
//
// MessageText:
//
//  The transaction failed because the endpoint returned a STALL
//  packet identifier
//
  WINRTUSB_STATUS_STALL_PID = $E0100004;

// MessageId: WINRTUSB_STATUS_DEV_NOT_RESPONDING
//
// MessageText:
//
//  The device id not respond to the token (IN) or did not
//  provide a handshake (OUT).
//
  WINRTUSB_STATUS_DEV_NOT_RESPONDING = $E0100005;

// MessageId: WINRTUSB_STATUS_PID_CHECK_FAILURE
//
// MessageText:
//
//  Check bits on the packet identifier from the endpoint failed.
//
  WINRTUSB_STATUS_PID_CHECK_FAILURE = $E0100006;

// MessageId: WINRTUSB_STATUS_UNEXPECTED_PID
//
// MessageText:
//
//  Received packet identifier was not valid when encountered or
//  is not defined.
//
  WINRTUSB_STATUS_UNEXPECTED_PID = $E0100007;

// MessageId: WINRTUSB_STATUS_DATA_OVERRUN
//
// MessageText:
//
//  The amount of data returned by the endpoint exceeded either the size of 
//  the maximum data packet allowed from the endpoint or the remaining buffer 
//  size
//
  WINRTUSB_STATUS_DATA_OVERRUN = $E0100008;

// MessageId: WINRTUSB_STATUS_DATA_UNDERRUN
//
// MessageText:
//
//  The endpoint returned less the maximum transfer size, and that size
//  was insufficient to fill the specified buffer
//
  WINRTUSB_STATUS_DATA_UNDERRUN = $E0100009;

// MessageId: WINRTUSB_STATUS_BUFFER_OVERRUN
//
// MessageText:
//
//  During an IN, the specified buffer was too small to contain the data
//  received from the device
//
  WINRTUSB_STATUS_BUFFER_OVERRUN = $E010000C;

// MessageId: WINRTUSB_STATUS_BUFFER_UNDERRUN
//
// MessageText:
//
//  During an OUT, the specified buffer did not contain sufficient data
//  to transmit to the device
//
  WINRTUSB_STATUS_BUFFER_UNDERRUN = $E010000D;

// MessageId: WINRTUSB_STATUS_ENDPOINT_HALTED
//
// MessageText:
//
//  The transfer failed because the endpoint is stalled
//
  WINRTUSB_STATUS_ENDPOINT_HALTED = $E0100030;

// MessageId: WINRTUSB_STATUS_ISOCH_REQUEST_FAILED
//
// MessageText:
//
//  The isochronous transfer failed because all packets in the transfer
//  completed with an error
//
  WINRTUSB_STATUS_ISOCH_REQUEST_FAILED = $E0100B00;

*)

type
  LPCSTR = PAnsiChar;

  buff_type = array[0..520] of byte;  // um pouco maior que 256 para colocar os bytes do comando e etc
  ptr_buff_type = ^buff_type;

    // structure for device descriptors - per USB spec
  WINRTUSB_DEVICE_DESCRIPTOR = record
    bLength:Byte;            // the size of the descriptor in bytes
    bDescriptorType:Byte;    // fixed as DESCRIPTOR_TYPE_DEVICE
    bcdUSB:word;         // the USB version number supported by the device
    bDeviceClass:Byte;       // the class code; 0xFF is vendor specific
    bDeviceSubClass:Byte;    // subclass code; if device class is 0, this must be 0
    bDeviceProtocol:Byte;    // protocol code, modified by class and subclass
    bMaxPacketSize0:Byte;    // the size of packets on the default endpoint
    idVendor:word;       // vendor ID
    idProduct:word;      // product ID
    bcdDevice:word;      // the device release number in bcd format
    iManufacturer:Byte;      // index of string describing the manufacturer
    iProduct:Byte;           // index of string describing the product
    iSerialNumber:Byte;      // index of string containing the device serial number
    bNumConfigurations:Byte; // the number of configurations for the device
  end; // } WINRTUSB_DEVICE_DESCRIPTOR, *PWINRTUSB_DEVICE_DESCRIPTOR;

    // structure for configuration descriptors - per USB spec
  WINRTUSB_CONFIGURATION_DESCRIPTOR = record
    bLength:Byte;                // the size of the descriptor in bytes
    bDescriptorType:Byte;        // fixed as DESCRIPTOR_TYPE_CONFIGURATION
    wTotalLength:word;       // the total length - config + interfaces + endpoints + etc.
    bNumInterfaces:Byte;         // how many interfaces are in this descriptor
    bConfigurationValue:Byte;    // Value used during set configurations for this config
    iConfiguration:Byte;         // index of string describing this interface
    bmAttributes:Byte;           // D7 - Bus Powered, D6 - Self Powered, D5 - Remote Wakeup
    MaxPower:Byte;               // max power consumption, expressed in mA
  end;

    // structure for interface descriptors - per USB spec
  WINRTUSB_INTERFACE_DESCRIPTOR = record
    bLength:Byte;                // the size of the descriptor in bytes
    bDescriptorType:Byte;        // fixed as DESCRIPTOR_TYPE_INTERFACE
    bInterfaceNumber:Byte;       // zero based value identifying this interface in the configuration
    bAlternateSetting:Byte;      // the alternate setting for this interface
    bNumEndpoints:Byte;          // the number of endpoints for this device (excluding the default)
    bInterfaceClass:Byte;        // the class this interface supports
    bInterfaceSubClass:Byte;     // the subclass this interface supports
    bInterfaceProtocol:Byte;     // the protocol this interface supports
    iInterface:Byte;             // the index of the string describing this interface
  end;

    // structure for endpoint descriptors - per USB spec
  WINRTUSB_ENDPOINT_DESCRIPTOR = record
    bLength:Byte;                // the size of the descriptor in bytes
    bDescriptorType:Byte;        // fixed as DESCRIPTOR_TYPE_ENDPOINT
    bEndpointAddress:Byte;       // D7 == 0, OUT, D7 == 1, IN; D3-0 == endpoint address
    bmAttributes:Byte;           // 0 == Control, 1 == Isoch, 2 == Bulk, 3 == Interrupt
    wMaxPacketSize:word;     // the size of packets on this endpoint
    bInterval:Byte;              // the polling interval for interrupt endpoints
  end;


  TWinRTUSB = record
    IsOpen:boolean;
    MyDev: tHandle;
    Overlp:OVERLAPPED;

    function  OpenDevice(DevName:Ansistring):boolean;
    procedure CloseDevice;
    function  ClearStall(EndPoint:Byte):longword;
    function  GetDeviceDescriptor   ( var pDescriptor:WINRTUSB_DEVICE_DESCRIPTOR):longword;
    function  GetConfigDescriptor   ( var pDescriptor:WINRTUSB_CONFIGURATION_DESCRIPTOR):longword;
    function  GetInterfaceDescriptor( var pDescriptor:WINRTUSB_INTERFACE_DESCRIPTOR ):longword;
    function  GetEndpointDescriptor ( Endpoint:Byte; var pDescriptor:WINRTUSB_ENDPOINT_DESCRIPTOR):longword;
    function  GetDriverVersion      ( var pMajorVersion:longword; var pMinorVersion:longword):longword;
    function  BulkTransfer          ( Endpoint:Byte; Length:longword; pBuffer:ptr_buff_type; var pReturnLength:LOngWord):longword;  // PULONG
    function  ControlTransfer       ( RequestType:Byte; Request:Byte; Value:word; Index:word; HostToDevice:BOOLEAN; Length:longword;
                                      var pBuffer:byte;  var pReturnLength:longword):longword; // PULONG
    function  InterruptTransfer     ( Endpoint:Byte; Length:longword; var pBuffer:byte; var pReturnLength:longword):longword;  // PULONG
    function IsochronousTransfer    ( Endpoint:Byte; NumberOfPackets:longword; PacketSize:longword; Length:longword; var pBuffer:byte;             // PByte
                                      var pReturnLength:LongWord):longword;  // PULONG
    function AsynchBulkTransfer     ( Endpoint:Byte; Length:longword; var pBuffer:byte; var pReturnLength:longword):longword;
    function AsynchControlTransfer  ( RequestType:Byte; Request:Byte; Value:WORD; Index:WORD; HostToDevice:BOOLEAN;
                                      Length:longword; var pBuffer:byte; var pReturnLength:LongWord):longword;
    function AsynchInterruptTransfer( Endpoint:Byte; Length:longword; var pBuffer:byte; var pReturnLength:LongWord):longword;
    function AsynchIsochronousTransfer( Endpoint:Byte; NumberOfPackets:longword; PacketSize:longword;  Length:longword;
                                        var pBuffer:byte;  var pReturnLength:LongWord):longword;
    function CheckAsynchCompletion  ( var pReturnLength:longword):longword;
  end;


// Prototype das funções para acesso externo

/////////////////////////////////////////////////////////////////////////////
// WinRTOpenHandle - opens a handle to an winrt for usb device
// Parameters:
//   pLinkName - the symbolic link name for the device
//   DeviceNumber - the device number
//   Exclusive - TRUE to open an exclusive handle to the device,
//               FALSE to open a non-exclusive handle
// Notes: returns a handle to the device, or INVALID_HANDLE_VALUE on failure
/////////////////////////////////////////////////////////////////////////////
function WinRTOpenHandle ( pLinkName:LPCTSTR;
                           DeviceNumber:LongWord;
                           Exclusive:boolean):THandle;
                           stdcall; external 'winRTUSB.dll' name 'WinRTOpenHandle';

/////////////////////////////////////////////////////////////////////////////
// WinRTCloseHandle - close a handle to a WinRT for USB device
// Parameters:
//   hDevice - the driver handle to close
// Notes: returns TRUE on success, FALSE on failure
/////////////////////////////////////////////////////////////////////////////
function WinRTCloseHandle ( hDevice:THandle):boolean;
                            stdcall; external 'winRTUSB.dll' name 'WinRTCloseHandle';

/////////////////////////////////////////////////////////////////////////////
// WinRTClearStall - Clears a stalled endpoint
// Parameters:
//   hDevice - handle to the device
//   Endpoint - the endpoint to clear
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTClearStall ( hDevice:THandle;
                           Endpoint:byte):longword;
                           stdcall; external 'winRTUSB.dll' name 'WinRTClearStall';

/////////////////////////////////////////////////////////////////////////////
// WinRTGetDeviceDescriptor - Gets the device's device descriptor
// Parameters:
//   hDevice - handle to device
//   pDescriptor - the device descriptor
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetDeviceDescriptor ( hDevice:THandle;
                                    var pDescriptor:WINRTUSB_DEVICE_DESCRIPTOR):longword;
                                    stdcall; external 'winRTUSB.dll' name 'WinRTGetDeviceDescriptor';

/////////////////////////////////////////////////////////////////////////////
// WinRTGetConfigDescriptor - Gets the device's configuration descriptor
// Parameters:
//   hDevice - handle to device
//   pDescriptor - the configuration descriptor
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetConfigDescriptor ( hDevice:THandle;
                                    var pDescriptor:WINRTUSB_CONFIGURATION_DESCRIPTOR):longword;
                                    stdcall; external 'winRTUSB.dll' name 'WinRTGetConfigDescriptor';

/////////////////////////////////////////////////////////////////////////////
// WinRTGetInterfaceDescriptor - Gets the device's currently selected
//      interface descriptor
// Parameters:
//   hDevice - handle to device
//   pDescriptor - the interface descriptor
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetInterfaceDescriptor ( hDevice:THandle;
                                       var pDescriptor:WINRTUSB_INTERFACE_DESCRIPTOR ):longword;
                                       stdcall; external 'winRTUSB.dll' name 'WinRTGetInterfaceDescriptor';

/////////////////////////////////////////////////////////////////////////////
// WinRTGetEndpointDescriptor - Gets an endpoint descriptor from the device
// Parameters:
//   hDevice - handle to device
//   Endpoint - the endpoint to get the descriptor for
//   pDescriptor - the endpoint descriptor
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetEndpointDescriptor ( hDevice:THandle;
                                      Endpoint:Byte;
                                      var pDescriptor:WINRTUSB_ENDPOINT_DESCRIPTOR):longword;
                                      stdcall; external 'winRTUSB.dll' name 'WinRTGetEndpointDescriptor';

/////////////////////////////////////////////////////////////////////////////
// WinRTGetDriverVersion - Gets the driver version
// Parameters:
//   hDevice - handle to the driver
//   pMajorVersion - pointer to the major version
//   pMinorVersion - pointer to the minor version
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetDriverVersion ( hDevice:THandle;
                                 var pMajorVersion:longword;
                                 var pMinorVersion:longword):longword;
                                 stdcall; external 'winRTUSB.dll' name 'WinRTGetDriverVersion';

//###############################################################################################################################
// rotinas de transferencia de dados
//###############################################################################################################################

/////////////////////////////////////////////////////////////////////////////
// WinRTBulkTransfer - Performs a synchronous bulk transfer
// Parameters:
//   hDevice - handle to the device perform the transfer
//   Endpoint - the endpoint to transfer on
//   Length - the length, in bytes, of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - return length from the call
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTBulkTransfer( hDevice:THandle;
                            Endpoint:Byte;
                            Length:longword;
                            pBuffer:ptr_buff_type;
                            var pReturnLength:LongWord):longword;  // PULONG
                            safecall; external 'winRTUSB.dll' name 'WinRTBulkTransfer';


/////////////////////////////////////////////////////////////////////////////
// WinRTControlTransfer - Performs a synchronous control transfer
// Parameters:
//   hDevice - handle to the device to perform the transfer
//   RequestType - request type code
//   Request - request code
//   Value - request type
//   Index - request index
//   HostToDevice - transfer direction.  TRUE means transfer from the host 
//                  to the device
//   Length - length of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes returned by this function
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTControlTransfer( hDevice:THandle;
                               RequestType:Byte;
                               Request:Byte;
                               Value:word;
                               Index:word;
                               HostToDevice:BOOLEAN;
                               Length:longword;
                               var pBuffer:byte;                     // PByte
                               var pReturnLength:longword):longword; // PULONG
                               stdcall; external 'winRTUSB.dll' name 'WinRTControlTransfer';


/////////////////////////////////////////////////////////////////////////////
// WinRTInterruptTransfer - Perform a synchronous interrupt transfer
// Parameters:
//   hDevice - handle of the device to perform the transfer
//   Endpoint - the endpoint to transfer on
//   Length - the length of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes return from the function
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTInterruptTransfer( hDevice:THandle;
                                 Endpoint:Byte;
                                 Length:longword;
                                 var pBuffer:byte;             // PByte
                                 var pReturnLength:longword):longword;  // PULONG
                                 stdcall; external 'winRTUSB.dll' name 'WinRTInterruptTransfer';

/////////////////////////////////////////////////////////////////////////////
// WinRTIsochronousTransfer - Perform a synchronous isochronous transfer
// Parameters:
//   hDevice - handle of the device to perform the transfer
//   Endpoint - the endpoint to transfer on
//   NumberOfPackets - the number of packets to transfer
//   PacketSize - the size of the packets
//   Length - the length of the transfer buffer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes returned by the driver
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTIsochronousTransfer( hDevice:THandle;
                                   Endpoint:Byte;
                                   NumberOfPackets:longword;
                                   PacketSize:longword;
                                   Length:longword;
                                   var pBuffer:byte;             // PByte
                                   var pReturnLength:LongWord):longword;  // PULONG
                                   stdcall; external 'winRTUSB.dll' name 'WinRTIsochronousTransfer';

/////////////////////////////////////////////////////////////////////////////
// WinRTAsynchBulkTransfer - Performs an asynchronous bulk transfer
// Parameters:
//   hDevice - handle to the device perform the transfer
//   Endpoint - the endpoint to transfer on
//   Length - the length, in bytes, of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - return length from the call
//   pOverlapped - the overlapped structure
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTAsynchBulkTransfer( hDevice:THandle;
                                  Endpoint:Byte;
                                  Length:longword;
                                  var pBuffer:byte;
                                  var pReturnLength:longword;
                                  pOverlapped: POVERLAPPED):longword;
                                  stdcall; external 'winRTUSB.dll' name 'WinRTAsynchBulkTransfer';


/////////////////////////////////////////////////////////////////////////////
// WinRTAsynchControlTransfer - Performs an asynchronous control transfer
// Parameters:
//   hDevice - handle to the device to perform the transfer
//   RequestType - request type code
//   Request - request code
//   Value - request type
//   Index - request index
//   HostToDevice - transfer direction.  TRUE means transfer from the host
//                  to the device
//   Length - length of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes returned by this function
//   pOverlapped - the overlapped structure
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTAsynchControlTransfer( hDevice:THandle;             // HANDLE
                                     RequestType:Byte;           // Byte
                                     Request:Byte;               // Byte
                                     Value:WORD;                  // USHORT
                                     Index:WORD;                  // USHORT
                                     HostToDevice:BOOLEAN;        // BOOLEAN
                                     Length:longword;              // ULONG
                                     var pBuffer:byte;            // PByte
                                     var pReturnLength:LongWord;      // PULONG
                                     pOverlapped: POVERLAPPED):longword;    // LPOVERLAPPED
                                     stdcall; external 'winRTUSB.dll' name 'WinRTAsynchControlTransfer';

/////////////////////////////////////////////////////////////////////////////
// WinRTAsynchInterruptTransfer - Perform an asynchronous interrupt transfer
// Parameters:
//   hDevice - handle of the device to perform the transfer
//   Endpoint - the endpoint to transfer on
//   Length - the length of the transfer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes return from the function
//   pOverlapped - the overlapped structure
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTAsynchInterruptTransfer( hDevice:THandle;                      // HANDLE
                                       Endpoint:Byte;                       // Byte
                                       Length:longword;                       // ULONG
                                       var pBuffer:byte;                      // PByte
                                       var pReturnLength:LongWord;           // PULONG
                                       pOverlapped: POVERLAPPED):longword;     // LPOVERLAPPED
                                       stdcall; external 'winRTUSB.dll' name 'WinRTAsynchInterruptTransfer';

/////////////////////////////////////////////////////////////////////////////
// WinRTAsynchIsochronousTransfer - Perform an asynchronous isochronous transfer
// Parameters:
//   hDevice - handle of the device to perform the transfer
//   Endpoint - the endpoint to transfer on
//   NumberOfPackets - the number of packets to transfer
//   PacketSize - the size of the packets
//   Length - the length of the transfer buffer
//   pBuffer - the buffer to transfer
//   pReturnLength - the number of bytes returned by the driver
//   pOverlapped - the overlapped structure
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTAsynchIsochronousTransfer( hDevice:THandle;            // HANDLE
                                         Endpoint:Byte;             // Byte
                                         NumberOfPackets:longword;    // ULONG
                                         PacketSize:longword;         // ULONG
                                         Length:longword;             // ULONG
                                         var pBuffer:byte;            // PByte
                                         pReturnLength:LongWord;     // PULONG
                                         pOverlapped: POVERLAPPED):longword;   // LPOVERLAPPED
                                         stdcall; external 'winRTUSB.dll' name 'WinRTAsynchIsochronousTransfer';

/////////////////////////////////////////////////////////////////////////////
// WinRTCheckAsynchCompletion - Checks an overlapped structure to see if
//      the asynchronous call made with that structure has completed
// Parameters:
//   hDevice - handle to the device
//   pReturnLength - pointer to the number of bytes return by the asynchronous call
//   pOverlapped - pointer to the overlapped structure
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTCheckAsynchCompletion( hDevice:THandle;
                                     var pReturnLength:longword;
                                     pOverlapped:POVERLAPPED):longword;
                                     stdcall; external 'winRTUSB.dll' name 'WinRTCheckAsynchCompletion';

//###############################################################################################################################
// rotinas complementares
//###############################################################################################################################

(*
/////////////////////////////////////////////////////////////////////////////
// WinRTGetNumberOfLanguageIds - Gets the number oflanguage ids supported by a device
// Parameters:
//   hDevice - handle to the device
//   pNumberOfIds - the number of ids
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
function WinRTGetNumberOfLanguageIds( hDevice:THandle;                  // HANDLE
                                      var NumberOfIds:WORD):integer;    // PUSHORT

/////////////////////////////////////////////////////////////////////////////
// WinRTGetLanguageIds - Gets the language ids supported by a device
// Parameters:
//   hDevice - handle to the device
//   NumberOfIds - the number of ids
//   pLanguageIds - pointer to the array of ids
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTGetLanguageIds( hDevice,                       // HANDLE
                                      NumberOfIds:WORD;              // USHORT
                                      pLanguageIds):integer;         // PUSHORT

/////////////////////////////////////////////////////////////////////////////
// WinRTGetStringDescriptorLength - Gets the length of a string descriptor
//   hDevice - handle to the device
//   LanguageIds - the language id
//   DescriptorIndex - the index of the string descriptor to retrieve
//   pStringLength - pointer to the length, in bytes, of the string buffer
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTGetStringDescriptorLength(HANDLE  hDevice,
                                                USHORT  LanguageId,
                                                ULONG   DescriptorIndex,
                                                PULONG  pStringLength);

/////////////////////////////////////////////////////////////////////////////
// WinRTGetStringDescriptor - Gets a string descriptor
//   hDevice - handle to the device
//   LanguageIds - the language id
//   DescriptorIndex - the index of the string descriptor to retrieve
//   StringLength - the length, in bytes, of the string buffer
//   pString - the string buffer
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTGetStringDescriptor(HANDLE    hDevice,
                                          USHORT    LanguageId,
                                          ULONG     DescriptorIndex,
                                          ULONG     StringLength,
                                          PCHAR     pString);

/////////////////////////////////////////////////////////////////////////////
// WinRTSelectInterface - Selects a new interface setting for this device
//   hDevice - handle to the device
//   Interface - the new interface
//   AlternateSetting - the new alternate setting for the interface
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTSelectInterface(HANDLE hDevice,
                                      ULONG  Interface,
                                      ULONG  AlternateSetting);

/////////////////////////////////////////////////////////////////////////////
// WinRTUsbTrace - Trace a string to the trace buffer
//   pTraceString - string to trace
//   Count - number of TCHARs to trace
// Notes:   returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTUsbTrace(LPCTSTR pTraceString, ULONG Count);

/////////////////////////////////////////////////////////////////////////////
// WinRTUsbPrintf - print a string to the trace buffer
//   pFormat - printf style format string + variable arguments
// Notes:   returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINAPIV WinRTUsbPrintf(IN LPCTSTR pFormat, ...);

/////////////////////////////////////////////////////////////////////////////
// WinRTGetGuid - Gets the GUID associated with the device class
//   hDevice - handle to the device
//   pGuid - pointer to the guid
// Notes:   returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTGetGuid(HANDLE hDevice, GUID *pGuid);

/////////////////////////////////////////////////////////////////////////////
// WinRTGetLinkname - Gets the device's linkname
//   hDevice - handle to the device
//   StringLength - the length, in bytes, of the string buffer
//   pString - the string buffer
// Notes: returns a Win32 status code
/////////////////////////////////////////////////////////////////////////////
LONG WINRTUSBAPI WinRTGetLinkname(HANDLE    hDevice,
                                  ULONG     StringLength,
                                  PCHAR     pString);

/////////////////////////////////////////////////////////////////////////////
// WinRTRegisterDeviceNotification - specifies the device or type of device
//  for which a window will receive notifications
//   hRecipient - handle to the window to receive device events
//   NotificationFilter - pointer to a block of data that specifies the 
//      type of device for which notifications should be sent
//   Flags - specifies the handle type
// Notes: if the function succeeds, the return value is a device 
//  notification handle.  if the function fails, the return value is NULL.
//  call GetLastError for more information.
// See the MSDN documentation of RegisterDeviceNotification for more
//  information
/////////////////////////////////////////////////////////////////////////////
HDEVNOTIFY WINRTUSBAPI WinRTRegisterDeviceNotification(HANDLE hRecipient,
                                                       LPVOID NotificationFilter,
                                                       DWORD Flags);

/////////////////////////////////////////////////////////////////////////////
// WinRTUnregisterDeviceNotification - closes the specified device 
//  notification handle
// Parameters:
//   Handle	- the handle to close
// See the MSDN documentation of UnregisterDeviceNotification for more
//  information
/////////////////////////////////////////////////////////////////////////////
BOOL WINRTUSBAPI WinRTUnregisterDeviceNotification(HDEVNOTIFY Handle);

*)


implementation

{ TWinRTUSB }



//**********************************************************************************************************************
//**********************************************************************************************************************
// implementação das funções
//**********************************************************************************************************************
function TWinRTUSB.OpenDevice(DevName: ansistring): boolean;
var e1:longword;
begin
  OpenDevice:=true;
  if not IsOpen then
  begin
    MyDev:=0;
    SetLastError(0);
    MyDev:= WinRTOpenHandle ( PChar(DevName), 0, true);

    if (MyDev=INVALID_HANDLE_VALUE) then
    begin
      e1:=GetLastError;
      OpenDevice:=false;
    end
    else isOpen:=true;
  end;
end;

//**********************************************************************************************************************
procedure TWinRTUSB.CloseDevice;
var bool1:boolean;
    e1:longword;
begin
  SetLastError(0);
  if IsOpen then bool1:=WinRTCloseHandle(MyDev);
  e1:=GetLastError;
  IsOpen:=false;
end;

//**********************************************************************************************************************
function TWinRTUSB.ClearStall(Endpoint:byte):longword;
begin
  if IsOpen then WinRTClearStall ( MyDev, Endpoint);
end;

//**********************************************************************************************************************
function TWinRTUSB.AsynchBulkTransfer(Endpoint: Byte; Length: longword; var pBuffer: byte; var pReturnLength: longword): longword;
var e1:integer;
begin
  SetLastError(0);
  if not IsOpen then AsynchBulkTransfer:=999999
  else
    AsynchBulkTransfer:=WinRTAsynchBulkTransfer(MyDev,Endpoint,Length,pBuffer,pReturnLength,@Overlp);
  e1:=GetLastError;
end;

//**********************************************************************************************************************
function TWinRTUSB.AsynchControlTransfer(RequestType, Request: Byte; Value, Index: WORD; HostToDevice: BOOLEAN;
  Length: longword; var pBuffer: byte; var pReturnLength: LongWord): longword;
begin
  if not IsOpen then AsynchControlTransfer:=999999
  else
    AsynchControlTransfer:= WinRTAsynchControlTransfer( MyDev,RequestType, Request, Value, Index, HostToDevice,
                                                        Length, pBuffer, pReturnLength, @Overlp);
end;

//**********************************************************************************************************************
function TWinRTUSB.AsynchInterruptTransfer(Endpoint: Byte; Length: longword; var pBuffer: byte;
  var pReturnLength: LongWord): longword;
begin
  if not IsOpen then AsynchInterruptTransfer:=999999
  else
    AsynchInterruptTransfer:=WinRTAsynchInterruptTransfer(MyDev,Endpoint, Length, pBuffer, pReturnLength, @Overlp);
end;

//**********************************************************************************************************************
function TWinRTUSB.AsynchIsochronousTransfer(Endpoint: Byte; NumberOfPackets, PacketSize, Length: longword;
  var pBuffer: byte; var pReturnLength: LongWord): longword;
begin
  if not IsOpen then AsynchIsochronousTransfer:=999999
  else
    AsynchIsochronousTransfer:=WinRTAsynchIsochronousTransfer(MyDev,Endpoint, NumberOfPackets, PacketSize, Length, pBuffer, pReturnLength,@Overlp);
end;

//**********************************************************************************************************************
function TWinRTUSB.BulkTransfer(Endpoint: Byte; Length: longword; pBuffer: ptr_buff_type; var pReturnLength: LOngWord): longword;
var e1:longword;
begin
  if not IsOpen then BulkTransfer:=999999
  else
    BulkTransfer:=WinRTBulkTransfer(MyDev, Endpoint, Length, pBuffer, pReturnLength);
end;

//**********************************************************************************************************************
function TWinRTUSB.CheckAsynchCompletion(var pReturnLength: longword): longword;
begin
  if not IsOpen then CheckAsynchCompletion:=999999
  else
    CheckAsynchCompletion:=WinRTCheckAsynchCompletion(MyDev, pReturnLength, @Overlp);
end;

//**********************************************************************************************************************
function TWinRTUSB.ControlTransfer(RequestType, Request: Byte; Value, Index: word; HostToDevice: BOOLEAN;
  Length: longword; var pBuffer: byte; var pReturnLength: longword): longword;
begin
  if not IsOpen then ControlTransfer:=999999
  else
    ControlTransfer:= WinRTControlTransfer( MyDev,RequestType,Request,Value,Index,HostToDevice,Length,pBuffer, pReturnLength);
end;

//**********************************************************************************************************************
function TWinRTUSB.GetConfigDescriptor(var pDescriptor: WINRTUSB_CONFIGURATION_DESCRIPTOR): longword;
begin
  if not IsOpen then GetConfigDescriptor:=999999
  else
    GetConfigDescriptor:=WinRTGetConfigDescriptor ( MyDev, pDescriptor);
end;

//**********************************************************************************************************************
function TWinRTUSB.GetDeviceDescriptor(var pDescriptor: WINRTUSB_DEVICE_DESCRIPTOR): longword;
begin
  if not IsOpen then GetDeviceDescriptor:=999999
  else
    WinRTGetDeviceDescriptor ( MyDev, pDescriptor);
end;

//**********************************************************************************************************************
function TWinRTUSB.GetDriverVersion(var pMajorVersion, pMinorVersion: longword): longword;
begin
  if not IsOpen then GetDriverVersion:=999999
  else
    WinRTGetDriverVersion ( MyDev, pMajorVersion, pMinorVersion);
end;

//**********************************************************************************************************************
function TWinRTUSB.GetEndpointDescriptor(Endpoint: Byte; var pDescriptor: WINRTUSB_ENDPOINT_DESCRIPTOR): longword;
begin
  if not IsOpen then GetEndpointDescriptor:=999999
  else
    GetEndpointDescriptor:=WinRTGetEndpointDescriptor ( MyDev, Endpoint,pDescriptor);
end;

//**********************************************************************************************************************
function TWinRTUSB.GetInterfaceDescriptor(var pDescriptor: WINRTUSB_INTERFACE_DESCRIPTOR): longword;
begin
  if not IsOpen then GetInterfaceDescriptor:=999999
  else
    GetInterfaceDescriptor:=WinRTGetInterfaceDescriptor ( MyDev, pDescriptor);
end;

//**********************************************************************************************************************
function TWinRTUSB.InterruptTransfer(Endpoint: Byte; Length: longword; var pBuffer: byte; var pReturnLength: longword): longword;
begin
  if not IsOpen then InterruptTransfer:=999999
  else
    InterruptTransfer := WinRTInterruptTransfer( MyDev, Endpoint, Length, pBuffer, pReturnLength);
end;

//**********************************************************************************************************************
function TWinRTUSB.IsochronousTransfer(Endpoint: Byte; NumberOfPackets, PacketSize, Length: longword; var pBuffer: byte;
  var pReturnLength: LongWord): longword;
begin
  if not IsOpen then IsochronousTransfer:=999999
  else
    IsochronousTransfer := WinRTIsochronousTransfer( MyDev, Endpoint, NumberOfPackets, PacketSize, Length, pBuffer, pReturnLength);
end;


end.
