unit Estrutura_Conversores;
{$A-} { sempre - nao quero passar vergonha de novo }

interface
uses graphics,structure;

Const

  ConversaoOrigem : array[0..13] of string[7] =
    ('Spectra','RPCIII' ,'Nastran','ASCII' ,
     'Diadem' ,'Padrão' ,'IoTech' ,'CatMan',
     'Kyowa'  ,'ASC VW' ,'Log ASC','LOG BIN','ASC INS','ASCII 3');

  ConversaoOrigem1 : array[0..13] of string[23] =
    ('Spectra (Aquisi ou RPC)','RPCIII',          'Nastran',    'ASCII - Sinal Temporal',
     'Diadem',                 'Padrão',          'IOTech',     'Catman',
     'Kyowa',                  'ASCII (Padrão 2)','LogBook ASC','LogBook BIN',
     'ASCII (Padrão Instron)', 'ASCII (Padrão 3)');

  ConversaoDestino : array[0..13] of string[15] =
    ('AQuisi/RPCPC Mi',
     'Aquisi 32 (DOS)',
     'RPC-PC'         ,
     'RPCIII'         ,
     'Nastran'        ,
     'ASC II'         ,
     'Diadem'         ,
     'Padrão'         ,
     'Rainf Pico-Vale',
     'Rainf Ampl-Med.',
     'ASC Range Pair' ,
     'ASC Tempo Nivel',
     'ASC Cruz. Nivel',
     'ASC AutoEspectr');

  ResOrigem : array[0..17] of string[4] =
    ('Spec','Spec',
     'Diad','Diad','Diad','Diad','Diad',
     'IoTe','IoTe','IoTe',
     'Kyow','Kyow','Kyow','Kyow',
     'Padr','Padr','Padr','Padr');


  ResDestino : array[0..17] of string[4] =
    ('Diad','Padr',
//     'RPC-','Aqui','RPC2','Diad','Padr',
     'RPC-','Aqui','RPC2','Padr',
     'RPC-','Aqui','RPC2',
     'RPC-','Aqui','RPC2','Diad','Padr',
     'RPC-','Aqui','RPC2','Diad');


type
  double_arr1024 = array[1..1024] of double;
  ptr_double_arr1024 = ^double_arr1024;

  vetor_r48   = array[1..32768] of Real48;
  vetor_byte  = array[1..65356] of byte;
  ptr_vetor_byte  = ^vetor_byte;
  

//*********************************************************************************
//*********************************************************************************
//Formato KYOWA
//*********************************************************************************
//*********************************************************************************

  // dados kyowa
  //
  // Valor canal = inteiro (2 bytes)
  //
  // dados:=valor canal * lsb



//*********************************************************************************
//*********************************************************************************
//  Formato PADRAO
//*********************************************************************************
//*********************************************************************************





//*********************************************************************************
//*********************************************************************************
//  Formato IOTECH
//*********************************************************************************
//*********************************************************************************

  head_Iotech = record
    Version:double;
    dFreq:double;
    nchn:longint;
    nPreScans:longint;
    NumScans:longint;
    NRates:longint;
    TrgType:longint;
    TrgChn:longint;
    RawDataType:longint;  // 2-4 byte float binary data
    lastSeg:longint;
    Reserv3:longint;
    Reserv4:longint;
  end;


  chan_iotech = record
    chan:longint;
    sLabel:array[1..16] of char;
    sUnit :array[1..16] of char;
    reserv00:longint;
    chanType:longint;
    reserv01:longint;
    reserv0:double;
    m:double;
    b:double;
    lo_lim:double;
    hi_lim:double;
    reserv1:double;
    reserv2:longint;
    reserv3:longint;
    reserv4:longint;
    reserv5:longint;
  end;


//*********************************************************************************
//*********************************************************************************
//  Formato CATMAN
//*********************************************************************************
//*********************************************************************************



//*********************************************************************************
//*********************************************************************************
//  Formato DIADEM
//*********************************************************************************
//*********************************************************************************


  head_diadem = record
    desc:array[1..120] of char;
  end;


  chan_diadem = record
  end;




var
  total_arquivos_abertos:integer; { variavel auxiliar para indicar quantos arquivos estao abertos no momento }
  dir_instalacao:string;

  MainHeader:ptr_file_head;
  fRead,fWrite:file;
  TipoArquivo:byte;
  FileName:string;
  ReadDir,WriteDir:string;

implementation

begin

  ReadDir:='';
  WriteDir:='';

end.
