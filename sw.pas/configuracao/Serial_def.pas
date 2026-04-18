unit Serial_def;

interface

uses Windows;

const

  BaudRateARR : array[0..5] of integer = (4800,9600,19200,38400,57600,115200); 

//

  RXQUEUE         = 4096;
  TXQUEUE         = 4096;

// Flow control flags

  FC_DTRDSR       = $01;
  FC_RTSCTS       = $02;
  FC_XONXOFF      = $03;

// ascii definitions

  CH_SOH          = Chr($01);
  CH_STX          = Chr($02);
  CH_ETX          = Chr($03);

  CH_EOT          = Chr($04);

  CH_ACK          = chr($06);
  CH_NACK         = chr($15);

  ASCII_SOH       = $01;
  ASCII_STX       = $02;
  ASCII_ETX       = $03;

  ASCII_EOT       = $04;

  ASCII_BEL       = $07;
  ASCII_BS        = $08;
  ASCII_LF        = $0A;
  ASCII_CR        = $0D;
  ASCII_XON       = $11;
  ASCII_XOFF      = $13;

  ASCII_ACK       = $06;
  ASCII_NACK      = $15;


// Valores das flags setadas pelo HiperTerminal para comunicacao

  HIPER_XONXOFF  = $1393;//   $1391;    // $5391;
  HIPER_HARDWARE = $3095;    // $6095;
  HIPER_NENHUM   = $1091;    // $5091;


// hard coded maximum number of ports for device under Win32

  MAXPORTS        = 4;

  hex_to_asc : string[16] = ('0123456789ABCDEF');


type


  TypeCOMMInfo = record
    idComDev: tHandle;
    bPort:byte;
    fConnected:Bool;
    bByteSize,
    bFlowCtrl,
    bParity,                // 0-none; 1-odd; 2-even
    bStopBits:byte ;
    dwBaudRate:DWord ;
    osWrite, osRead:OVERLAPPED ;
    TipoCOMM:byte;               // 0- normal; 1:Spectra
  end;

  RegCOMM = ^TypeCOMMInfo;


implementation

end.
