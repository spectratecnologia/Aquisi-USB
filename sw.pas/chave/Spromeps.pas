{******************************************************************************
* Description: SuperPro Multiple Entry Points Module
    This module provides an alternate method for performing SuperPro API
    commands.  It provides a function for each API command, so you do not
    have to deal with command packets.

*(C) Copyright 1996 Rainbow Technologies, Inc.  All rights reserved.
******************************************************************************}

UNIT SproMeps;

{ Force FAR calls }
{$F+}
INTERFACE

CONST
 { SuperPro API error codes }
 SP_SUCCESS                     = 0;
 SP_INVALID_FUNCTION_CODE       = 1;
 SP_INVALID_PACKET              = 2;
 SP_UNIT_NOT_FOUND              = 3;
 SP_ACCESS_DENIED               = 4;
 SP_INVALID_MEMORY_ADDRESS      = 5;
 SP_INVALID_ACCESS_CODE         = 6;
 SP_PORT_IS_BUSY                = 7;
 SP_WRITE_NOT_READY             = 8;
 SP_NO_PORT_FOUND               = 9;
 SP_ALREADY_ZERO                = 10;
 SP_DRIVER_OPEN_ERROR           = 11;
 SP_DRIVER_NOT_INSTALLED        = 12;
 SP_IO_COMMUNICATIONS_ERROR     = 13;
 SP_PACKET_TOO_SMALL            = 15;
 SP_INVALID_PARAMETER           = 16;
 SP_MEM_ACCESS_ERROR            = 17;
 SP_VERSION_NOT_SUPPORTED       = 18;
 SP_OS_NOT_SUPPORTED            = 19;
 SP_QUERY_TOO_LONG              = 20;
 SP_INVALID_COMMAND             = 21;
 SP_MEM_ALIGNMENT_ERROR         = 29;
 SP_DRIVER_IS_BUSY              = 30;
 SP_PORT_ALLOCATION_FAILURE     = 31;
 SP_PORT_RELEASE_FAILURE        = 32;
 SP_ACQUIRE_PORT_TIMEOUT        = 39;
 SP_SIGNAL_NOT_SUPPORTED        = 42;
 SP_UNKNOWN_MACHINE             = 44;
 SP_SYS_API_ERROR               = 45;
 SP_UNIT_IS_BUSY                = 46;
 SP_INVALID_PORT_TYPE           = 47;
 SP_INVALID_MACH_TYPE           = 48;
 SP_INVALID_IRQ_MASK            = 49;
 SP_INVALID_CONT_METHOD         = 50;
 SP_INVALID_PORT_FLAGS          = 51;
 SP_INVALID_LOG_PORT_CFG        = 52;
 SP_INVALID_OS_TYPE             = 53;
 SP_INVALID_LOG_PORT_NUM        = 54;
 SP_INVALID_ROUTER_FLGS         = 56;
 SP_INIT_NOT_CALLED             = 57;
 SP_DRVR_TYPE_NOT_SUPPORTED     = 58;
 SP_FAIL_ON_DRIVER_COMM         = 59;

 RB_SPRO_APIPACKET_SIZE         = 1028;
 SPRO_MAX_QUERY_SIZE            = 56;

TYPE

RB_SPRO_APIPACKET      = ARRAY [1..1028] OF CHAR;  { Spro API Packet }
RB_SPRO_APIPACKET_PTR  = ^RB_SPRO_APIPACKET;



FUNCTION SproInitialize( ApiPacket : RB_SPRO_APIPACKET_PTR   ) : WORD;

FUNCTION SproGetExtendedStatus( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD;

FUNCTION SproGetVersion( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                         VAR majVer     : BYTE;
                         VAR minVer     : BYTE;
                         VAR rev        : BYTE;
                         VAR osDrvrType : BYTE ): WORD;

FUNCTION SproFindFirstUnit( ApiPacket   : RB_SPRO_APIPACKET_PTR;
                            developerID : WORD ) : WORD;

FUNCTION SproFindNextUnit( ApiPacket   : RB_SPRO_APIPACKET_PTR ) : WORD;

FUNCTION SproRead ( ApiPacket : RB_SPRO_APIPACKET_PTR;
                    address   : WORD;
                    VAR data  : WORD ) : WORD;

FUNCTION SproExtendedRead( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                           address        : WORD;
                           VAR data       : WORD;
                           VAR accessCode : WORD ) : WORD;

FUNCTION SproWrite( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                    writePassword : WORD;
                    address       : WORD;
                    data          : WORD;
                    accessCode    : WORD ) : WORD;

FUNCTION SproOverwrite ( ApiPacket          : RB_SPRO_APIPACKET_PTR;
                         writePassword      : WORD;
                         overwritePassword1 : WORD;
                         overwritePassword2 : WORD;
                         address            : WORD;
                         data               : WORD;
                         accessCode         : WORD ) : WORD;

FUNCTION SproDecrement( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                        writePassword : WORD;
                        address       : WORD ) : WORD;

FUNCTION SproActivate( ApiPacket         : RB_SPRO_APIPACKET_PTR;
                       writePassword     : WORD;
                       activatePassword1 : WORD;
                       activatePassword2 : WORD;
                       address           : WORD ) : WORD;

FUNCTION SproQuery( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                    address        : WORD;
                    queryData      : POINTER;
                    response       : POINTER;
                    VAR response32 : LONGINT;
                    length         : WORD ) : WORD;


IMPLEMENTATION
USES
   Windows;


{$L SPROMEPS.OBJ}  { LINK WITH THE SUPERPRO OBJECT FILE }

{ External functions }

FUNCTION RNBOsproFormatPacket( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                               thePacketSize : WORD ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproInitialize( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproFindFirstUnit( ApiPacket   : RB_SPRO_APIPACKET_PTR;
                                devleoperID : WORD ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproFindNextUnit( ApiPacket    : RB_SPRO_APIPACKET_PTR ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproRead( ApiPacket : RB_SPRO_APIPACKET_PTR;
                       address   : WORD;
                       data      : POINTER ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproExtendedRead( ApiPacket  : RB_SPRO_APIPACKET_PTR;
                               address    : WORD;
                               data       : POINTER;
                               accessCode : POINTER ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproWrite( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                        writePassword : WORD;
                        address       : WORD;
                        data          : WORD;
                        accessCode    : BYTE ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproOverwrite( ApiPacket          : RB_SPRO_APIPACKET_PTR;
                            writePassword      : WORD;
                            overwritePassword1 : WORD;
                            overwritePassword2 : WORD;
                            address            : WORD;
                            data               : WORD;
                            accessCode         : BYTE ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproDecrement( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                            writePassword : WORD;
                            address       : WORD ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproActivate( ApiPacket         : RB_SPRO_APIPACKET_PTR;
                           writePassword     : WORD;
                           activatePassword1 : WORD;
                           activatePassword2 : WORD;
                           address           : WORD ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproQuery( ApiPacket  : RB_SPRO_APIPACKET_PTR;
                        address    : WORD;
                        queryData  : POINTER;
                        response   : POINTER;
                        response32 : POINTER;
                        length     : WORD ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproGetFullStatus( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD; STDCALL; EXTERNAL;

FUNCTION RNBOsproGetVersion( ApiPacket  : RB_SPRO_APIPACKET_PTR;
                             majVer     : POINTER;
                             minVer     : POINTER;
                             rev        : POINTER;
                             osDrvrType : POINTER ) : WORD; STDCALL; EXTERNAL;



{******************************************************************************
Procedure       : SproInitialize

Purpose         : To initialize the SuperPro Driver

Inputs          : SuperPro API Packet

Outputs         : Updated API Packet
                  status
******************************************************************************}

FUNCTION SproInitialize( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD;

VAR
    returnVal : WORD;

BEGIN
    returnVal := RNBOsproFormatPacket (ApiPacket, RB_SPRO_APIPACKET_SIZE);

    IF returnVal <> SP_SUCCESS THEN
       SproInitialize := returnVal
    ELSE
       SproInitialize := RNBOsproInitialize (ApiPacket);

END; { SproInitialize }


{******************************************************************************
Procedure       : SproGetExtendedStatus

Purpose         : Return the Status (Word) from the previous SuperPro API Call.

Inputs          : SuperPro API Packet

Outputs         : Updated API Packet
                  status
******************************************************************************}

FUNCTION SproGetExtendedStatus( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD;

BEGIN

    SproGetExtendedStatus := RNBOsproGetFullStatus (ApiPacket);

END;


{******************************************************************************
Procedure       : SproGetVersion

Purpose         : Returns the driver's version number.

Inputs          : SuperPro API Packet

Outputs         : Updated API Packet
                  majVer     - major version.
                  minVer     - minor version.
                  rev        - revision.
                  osDrvrType - os driver type.
                  status
******************************************************************************}

FUNCTION SproGetVersion( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                         VAR majVer     : BYTE;
                         VAR minVer     : BYTE;
                         VAR rev        : BYTE;
                         VAR osDrvrType : BYTE ): WORD;
VAR
   mav, miv, rv, ot : BYTE;

BEGIN

    SproGetVersion := RNBOsproGetVersion (ApiPacket, @mav, @miv, @rv, @ot);
    majVer         := mav;
    minVer         := miv;
    rev            := rv;
    osDrvrType     := ot;

END;


{******************************************************************************
Procedure       : SproFindFirstUnit

Purpose         : Find a SuperPro with the specified developer ID.

Inputs          : SuperPro API Packet.
                  Your assigned 16 bit developer ID.

Outputs         : Updated API Packet.
                  Status
******************************************************************************}

FUNCTION SproFindFirstUnit( ApiPacket   : RB_SPRO_APIPACKET_PTR;
                            developerID : WORD ) : WORD;

BEGIN

    SproFindFirstUnit := RNBOsproFindFirstUnit(ApiPacket, developerID);

END; { SproFindFirstUnit }


{******************************************************************************
Procedure       : SproFindNextUnit

Purpose         : To find the next SuperPro unit with the same developer ID.

Inputs          : SuperPro API Packet.

Outputs         : Updated API packet.
                  Status.
******************************************************************************}

FUNCTION SproFindNextUnit( ApiPacket : RB_SPRO_APIPACKET_PTR ) : WORD;

BEGIN

    SproFindNextUnit := RNBOsproFindNextUnit(ApiPacket);

END; { SproFindNextUnit }


{******************************************************************************
Procedure       : SproRead

Purpose         : To read the data in a readable SuperPro Cell

Inputs          : SuperPro API Packet
                  Address (0 - 63) of the SuperPro word to read

Outputs         : Update SuperPro API Packet
                  SuperPro word data
                  Status
******************************************************************************}

FUNCTION SproRead ( ApiPacket   : RB_SPRO_APIPACKET_PTR;
                    address     : WORD;
                    VAR data    : WORD ) : WORD;

VAR
  readData : WORD;

BEGIN

    SproRead := RNBOsproRead(ApiPacket, address, @readData);
    data     := readData;

END; { SproRead }


{******************************************************************************
Procedure       : SproExtendedRead

Purpose         : To read the data in a readable SuperPro Cell

Inputs          : SuperPro API Packet
                  Address (0 - 63) of the SuperPro word to read

Outputs         : Upated SuperPro API Packet
                  SuperPro word data
                  Access Code
                  Status
******************************************************************************}

FUNCTION SproExtendedRead( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                           address        : WORD;
                           VAR data       : WORD;
                           VAR accessCode : WORD ) : WORD;

VAR
  readData : WORD;
  aCode    : BYTE;

BEGIN

     SproExtendedRead := RNBOsproExtendedRead(ApiPacket, address, @readData, @aCode);
     data             := readData;
     accessCode       := aCode;

END; { SproExtendedRead }


{******************************************************************************
Procedure       : SproWrite

Purpose         : To write to a read/write Superpro Cell

Inputs          : SuperPro API Packet
                  Write password
                  Address (0 - 63) of the SuperPro word to write
                  Cell data (Word)
                  Access Code

Outputs         : Updated SuperPro API Packet
                  Status

Note            : The access codes are
                    0 - Data Word - read/write
                    1 - Locked Data Word - Read only
                    2 - Counter
                    3 - Algorithm or Password

                  Note: The write command can only write over SuperPro Data
                  words.  To write over any other word requires using
                  SproOverwrite.
******************************************************************************}

FUNCTION SproWrite( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                    writePassword : WORD;
                    address       : WORD;
                    data          : WORD;
                    accessCode    : WORD ) : WORD;

BEGIN

  SproWrite := RNBOsproWrite(ApiPacket, writePassword, address, data, accessCode);

END; { SproWrite }


{******************************************************************************
Procedure       : SproOverwrite

Purpose         : To overwrite any Superpro Word (words 5 - 63)

Inputs          : SuperPro API Packet
                  Write password
                  Overwrite password word 1
                  Overwrite password word 2
                  Address (0 - 63) of the SuperPro word to write
                  Data to write
                  Access code to write (0-3)

Outputs         : Updated SuperPro API Packet
                  status

Description     : The access codes are
                    0 - Data Word - read/write
                    1 - Locked Data Word - Read only
                    2 - Counter
                    3 - Algorithm or Password
******************************************************************************}

FUNCTION SproOverwrite ( ApiPacket          : RB_SPRO_APIPACKET_PTR;
                         writePassword      : WORD;
                         overwritePassword1 : WORD;
                         overwritePassword2 : WORD;
                         address            : WORD;
                         data               : WORD;
                         accessCode         : WORD ) : WORD;

BEGIN

  SproOverWrite :=  RNBOsproOverWrite( ApiPacket,
                                       writePassword,
                                       overwritePassword1,
                                       overwritePassword2,
                                       address,
                                       data,
                                       accessCode );

END; { SproOverwrite }


{******************************************************************************
Procedure       : SproDecrement

Purpose         : To decrement a counter word.

Inputs          : SuperPro API Packet
                  Write password
                  Address (0 - 63) of the SuperPro word to decrement

Outputs         : Updated SuperPro API Packet
                  Status

Description     : Note: If the counter is associated with an active algorithm
                  and the counter is decremented to 0, the associated
                  algorithm will be deactivated.

                  The counter and algorithm can appear in the SuperPro as
                    Address    Data
                     N - 2     Counter
                     N - 1     Counter
                       N       Algorithm word 1
                     N + 1     Algorithm word 1

                  If either or both counters exist, the counter is associated
                  with the algorithm.  This association will only exist for
                  N = 0C, 14, 1C, 24, 2C, 34, 3C Hex.
******************************************************************************}

FUNCTION SproDecrement( ApiPacket     : RB_SPRO_APIPACKET_PTR;
                        writePassword : WORD;
                        address       : WORD) : WORD;

BEGIN

   SproDecrement := RNBOsproDecrement(ApiPacket, writePassword, address);

END; { SproDecrement }


{******************************************************************************
Procedure       : SproActivate

Purpose         : To activate an inactive algo descriptor

Inputs          : SuperPro API Packet
                  Write password
                  Activate password word 1
                  Activate password word 2
                  Address (0 - 63) of the first word of the algorithm to
                    activate

Outputs         : Updated SuperPro API Packet
                  status

Description     : The algorithm and password will appear in the SuperPro as
                    Address    Data
                       N       Algorithm word 1
                     N + 1     Algorithm word 1
                     N + 2     Activate password word 1
                     N + 3     Activate password word 2
******************************************************************************}

FUNCTION SproActivate( ApiPacket         : RB_SPRO_APIPACKET_PTR;
                       writePassword     : WORD;
                       activatePassword1 : WORD;
                       activatePassword2 : WORD;
                       address           : WORD ) : WORD;

BEGIN

   SproActivate :=  RNBOsproActivate( ApiPacket,
                                      writePassword,
                                      activatePassword1,
                                      activatePassword2,
                                      address );

END; { SproActivate }


{******************************************************************************
Procedure       : SproQuery

Purpose         : To scramble a bit stream through the superpro

Inputs          : SuperPro API Packet
                  Address (0 - 63) of the first word of the algorithm to
                    query
                  Pointer to the input string
                  Length of the input (and response) string in bytes

Outputs         : Updated SuperPro API Packet
                  Pointer to the response string
                  Response32 - last 4 bytes of response data
                  Status

Description     : Note: The response string will always be the same length as
                  the query string.

                  Note: If the query and response strings are specified as
                  PASCAL strings, then use @string [1] as the pointer i.e.
                  skip the length byte.  The length byte will need to be set
                  manually in the program.
******************************************************************************}

FUNCTION SproQuery( ApiPacket      : RB_SPRO_APIPACKET_PTR;
                    address        : WORD;
                    queryData      : POINTER;
                    response       : POINTER;
                    VAR response32 : LONGINT;
                    length         : WORD ) : WORD;

VAR
  rsp32 : LONGINT;

BEGIN

   SproQuery := RNBOsproQuery( ApiPacket,
                               address,
                               queryData,
                               response,
                               @rsp32,
                               length );

  response32 := rsp32;

END; { SproQuery }


BEGIN
END.
