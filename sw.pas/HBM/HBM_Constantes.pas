unit HBM_Constantes;

interface

const

  PROP_INUSE = 0;
  PROP_SENSORFROMDB = 1;

  //************************************************************************
  // Propriedades para rotina IO.GetChannelProperty
  //
  PROP00_ACTIVE         = 0;    //  False: channel inactive, True: active
  PROP01_NAME           = 1;    //  Retorna string
  PROP02_UNIT           = 2;    //  Retorna string
  PROP03_SOURCE         = 3;    //  0 = Not connected, >0 = Index of device, -1=Time, -4=Online computation
  PROP04_SOURCE_TYPE    = 4;    //  0=Analog IN, 1=Analog OUT, 2=Dig-In,3=Dig-Out
  PROP05_HARDWARE_SLOT  = 5;    //  Slot number
  PROP06_HARDWARE_SUBCH = 6;    //  Sub channel number in multi channel slots
  PROP07_SAMPLE_RATE_GR = 7;    //  Sample rate group  - MGCplus only (0,1 or 2)
  PROP08_SIGNAL         = 8;    //  0=Gross,1=Net,2=PV1,3=PV2) DMP40 s. catman script help
  PROP09_SIGNAL_TYPE    = 9;    //  MGCplus only: 0=physically scaled, 1=electrical unit
  PROP10_PORT_NUMBER    = 10;   //  Port number for DIG-I/O or A-OUT
  PROP11_BIT_LINE       = 11;   //  Line number for DIG-I/O (0&ldots;15)
  PROP12_TIME_SOURCE    = 12;   //  Time channel source 0=Simul,1=Master clock, 2=catman internal, >2 = Index of device + 2 (i.e. 3 = first device, 4=second... )
  PROP13_TIME_UNIT      = 13;   //  Time channel unit  0=ms,1=s,2=min,3=h,4=absolute date/time
  PROP14_DT             = 14;   //  Delta t in ms (u
  PROP15_SIZE           = 15;   //  Size of I/O buffer - Measured values, not bytes!
  PROP16_FORMULA        = 16;   //  Formula for online computational channels e.g. "(C1+C2)/2"
  PROP17_STORAGE        = 17;   //  Online storage - Flag for OL storage: 0=None,1=to database,2=to file,3=both

  PROP_SIGNAL_STATUS  = 2000; //  Signal status - Status byte of last DAQ read block
  PROP_READ_LENGTH    = 2001; //  Read block Length - Number of values in last ACQ read block
  PROP_READ_MINIMUM   = 2002; //  Read block Minimum - Minimum value in last ACQ read block
  PROP_MINIMUM_INDEX  = 2003; //  Read block Minimum index - Index of minimum value in last ACQ read block (first is 1)
  PROP_READ_MAXIMUM   = 2004; //  Read block Maximum - Maximum value in last ACQ read block
  PROP_MAXIMUM_INDEX  = 2005; //  Read block Maximum index - Index of maximum value in last ACQ read block (first is 1)
  PROP_BLOCK_MEAN     = 2006; //  Read block mean value - Mean value of last ACQ read block
  PROP_BLOCK_STD      = 2007; //  Read block STD - Standard deviation of last ACQ read block

  PROP_DEVICE_ID      = 1000; //  Device ID - Device identification string
  PROP_AMPL_ID        = 1001; //  Amplifier ID - Amplifier identification string
  PROP_AMPL_SERIAL    = 1002; //  Amplifier serial - Amplifier serial number
  PROP_AMPL_TYPE      = 1003; //  Amplifier type - ID of amplifier type
  PROP_AP_TYPE        = 1004; //  AP type - ID of connector plate type

  PROP18_SENSORTYPE     = 18;   //  Sensor type - ID of sensor type
  PROP19_MEAS_RANGE     = 19;   //  Measuring range - ID of measuring range
  PROP20_EXCITATION     = 20;   //  Excitation voltage/supply - ID of excitation voltage or other supply related settings
  PROP21_FILTER_CHARAC  = 21;   //  Filter characteristics - ID of filter characteristics
  PROP22_FILTER_FREQ    = 22;   //  Filter frequency - ID of filter frequency
  PROP23_ZERO_VAL       = 23;   //  Zero - Zero balance value in engineering units
  PROP24_TARE           = 24;   //  Tare - Tare value in engineering units
  PROP25_AMPLIFIER      = 25;   //  Amplifier input - ID of amplifier input (ZERO,CAL,MEAS)
  PROP26_AUTO_CAL       = 26;   //  Auto CAL - ID of Auto CAL setting
  PROP27_SOFT_ZERO      = 27;   //  Software zero value - Returns contents of software zero buffer
  PROP28_RESERV         = 28;
  PROP29_GAGE_FACTOR    = 29;
  PROP30_BRIDGE_HEAD    = 30;
  PROP34_PHYSICAL_UNIT  = 34;   //  Physical unit - Physical (engineering) unit (string, e.g. "kN")
  PROP35_ELECTR_UNIT    = 35;   //  Electrical unit - Electrical unit (string, e.g. "mV/V")
  PROP36_INDICATION_UNIT= 36;   //  Indication unit - Unit used for meas: electrical or engineering
  PROP37_MEAS_SIGNAL    = 37;   //  Meas. signal - ID of signal measured (e.g. 214=Gross,215=Net, 204=PV1)
  PROP_INPUT_CHAR_X1  = 45;   //  Input char.:X1 - 1st point of input characteristic - electrical unit
  PROP_INPUT_CHAR_Y1  = 46;   //  Input char.:Y1 - 1st point of input characteristic - engineering unit
  PROP_INPUT_CHAR_X2  = 47;   //  Input char.:X2 - 2nd point of input characteristic - electrical unit
  PROP_INPUT_CHAR_Y2  = 48;   //  Input char.:Y2 - 2nd point of input characteristic - engineering unit
  PROP_SIZE_BUFFER    = 3000; //   Size of circular buffer (in samples)

  //*************************************************************************************************************
  // IDS codes for transducer types
  // (Property index 18 for IO.SetChannelProperty )

  TRANSD_STRAIN_FULL_SPD    = 350; // Strain gage/inductive full bridge (Spider8 only)
  TRANSD_STRAIN_HALF_SPD    = 351; // Strain gage/inductive half bridge (Spider8 only)
  TRANSD_STRAIN_QUARTER_SPD = 352; // Quarter bridge                    (Spider8 only)

  TRANSD_STRAIN_FULL        = 353; // Strain gage full bridge
  TRANSD_STRAIN_HALF        = 354; // Strain gage half bridge
  TRANSD_STRAIN_QUARTER     = 355; // Strain gage quarter bridge

  TRANSD_INDUCT_FULL        = 356; // Inductive full bridge
  TRANSD_INDUCT_HALF        = 357; // inductive half bridge
  TRANSD_FULL_ML10_LO       = 358; // Full bridge (ML10, Low range)
  TRANSD_HALF_ML10_LO       = 359; // Half bridge (ML10, Low range)
  TRANSD_FULL_ML10_HI       = 360; // Full bridge (ML10, High range)
  TRANSD_HALF_ML10_HI       = 361; // Half bridge (ML10, High range)

  TRANSD_FULL_AP14_120      = 362; // strain gage full bridge 120 Ohms (AP14)
  TRANSD_FULL_AP14_350      = 363; // strain gage full bridge 350 Ohms (AP14)
  TRANSD_FULL_AP14_700      = 364; // strain gage full bridge 700 Ohms (AP14)
  TRANSD_HALF_AP14_120      = 365; // Strain gage half bridge 120 Ohms (AP14)
  TRANSD_HALF_AP14_350      = 366; // Strain gage half bridge 350 Ohms (AP14)
  TRANSD_HALF_AP14_700      = 367; // Strain gage half bridge 700 Ohms (AP14)
  TRANSD_QUART_AP14_120_4W  = 368; // Strain gage quarter bridge 120 Ohms 4-wire (AP14, AP814)
  TRANSD_QUART_AP14_350_4W  = 369; // Strain gage quarter bridge 350 Ohms 4-wire (AP14, AP814)
  TRANSD_QUART_AP14_700_4W  = 370; // Strain gage quarter bridge 700 Ohms 4-wire (AP14, AP814)

  TRANSD_QUART_AP14_120_3W  = 371; // Strain gage quarter bridge 120 Ohms 3-wire (AP14, AP814)
  TRANSD_QUART_AP14_350_3W  = 372; // Strain gage quarter bridge 350 Ohms 3-wire (AP14, AP814)
  TRANSD_QUART_AP14_700_3W  = 373; // Strain gage quarter bridge 700 Ohms 3-wire (AP14, AP814)
  TRANSD_QUART_AP14_1000_3W = 374; // Strain gage quarter bridge 1000 Ohms 3-wire (AP814 opt.)
  TRANSD_QUART_USER_3W      = 375; // Strain gage quarter bridge 3-wire, user specific resistor (AP814 opt.)
  TRANSD_QUART_1000_4W      = 376; // Strain gage quarter bridge 1000 Ohms 4-wire (AP815 opt.)
  TRANSD_QUART_USER_4W      = 377; // Strain gage quarter bridge 4-wire, user specific resistor (AP815 opt.)
  TRANSD_LVDT               = 380; // LVDT
  TRANSD_POTENCIOMETER      = 385; // Potentiometer (AP836)
  TRANSD_DC_VOLT            = 420; // DC Volt (Spider 8)
  TRANSD_DC_AMPERE          = 421; // DC Ampere (Spider 8)
  TRANSD_DC_75MV            = 425; // DC 75 mV
  TRANSD_DC_10V             = 426; // DC 10 V
  TRANSD_DC_20MA            = 427; // DC 20 mA
  TRANSD_TERMOPAR_J         = 450; // Thermocouple type J
  TRANSD_TERMOPAR_K         = 451; // Thermocouple type K
  TRANSD_TERMOPAR_T         = 452; // Thermocouple type T
  TRANSD_TERMOPAR_S         = 453; // Thermocouple type S
  TRANSD_TERMOPAR_B         = 454; // Thermocouple type B  (Spider8 only)
  TRANSD_TERMOPAR_E         = 455; // Thermocouple type E  (Spider8 only)
  TRANSD_TERMOPAR_R         = 456; // Thermocouple type R  (Spider8 only)
  TRANSD_TERMOPAR_N         = 457; // Thermocouple type N  (ML801 only)
  TRANSD_TERMOPAR_I         = 510; // Thermocouple type I

  TRANSD_RESISTOR_500       = 476; // Resistor 500 Ohms
  TRANSD_RESISTOR_5000      = 477; // Resistor 5000 Ohms
  TRANSD_RESISTOR_2500      = 478; // Resistor 2500 Ohms
  TRANSD_RESISTOR_50        = 479; // Resistor 50 Ohms
  TRANSD_PT10               = 500; // Pt10
  TRANSD_PT100              = 501; // Pt100
  TRANSD_PT500              = 502; // Pt500
  TRANSD_PT1000             = 503; // Pt1000

  TRANSD_FREQUENCY          = 520; // Frequency (Spider8 only)
  TRANSD_PHASES_1X          = 522; // 2 phases 1x (Spider8 only)
  TRANSD_PHASES_2X          = 523; // 2 phases 2x (Spider8 only)
  TRANSD_COUNTER            = 525; // Counter (Spider8 only)
  TRANSD_COUNTER_1000       = 526; // Counter x 1000 (ML60B only)
  TRANSD_PULSE              = 527; // Pulse width modulation (ML460 only)
  TRANSD_FREQ_1K            = 536; // frequency 1 kHz
  TRANSD_FREQ_2K            = 530; // frequency 2 kHz
  TRANSD_FREQ_10K           = 535; // frequency 10 kHz
  TRANSD_FREQ_20K           = 531; // frequency 20 kHz
  TRANSD_FREQ_100K          = 534; // frequency 100 kHz
  TRANSD_FREQ_200K          = 532; // frequency 200 kHz
  TRANSD_FREQ_500K          = 538; // frequency 500 kHz
  TRANSD_FREQ_1M            = 533; // frequency 1 MHz
  TRANSD_FREQ_2M            = 537; // frequency 2 MHz

  TRANSD_DELTA_01           = 550; // deltatron 0.1 V (AP18)
  TRANSD_DELTA_1            = 551; // Deltatron 1 V (AP18)
  TRANSD_DELTA_10           = 552; // Deltatron 10 V (AP18)
  TRANSD_01NC               = 570; // 0.1 nC (AP08)
  TRANSD_1NC                = 571; // 1 nC (AP08)
  TRANSD_10NC               = 572; // 10 nC (AP08)
  TRANSD_100NC              = 573; // 100 nC (AP08)

  //************************************************************************************************
  // IDS codes for excitation voltage and related parameters
  // (Property index 20 for IO.SetChannelProperty )
  //

  EXCIT_NO                  = 10; // No excitation
  EXCIT_100V                = 11; // 1 V excitation
  EXCIT_125V                = 12; // 1.25 V excitation
  EXCIT_250V                = 13; // 2.5 V excitation
  EXCIT_500V                = 14; // 5 V excitation
  EXCIT_1000V               = 15; // 10 V excitation
  EXCIT_20V                 = 17; // 0.2 V excitation
  EXCIT_50V                 = 18; // 0.5 V excitation
  EXCIT_300V                = 19; // 3.0 V excitation
  EXCIT_600V                = 20; // 6.0 V excitation
  EXCIT_2_20MA              = 16; // 2...20 mA

  EXCIT_5V_TTL              = 21; // 5 V TTL input (ML60)
  EXCIT_100MV               = 22; // 100 mV input (ML60)
  EXCIT_DIRECT              = 23; // Direct input (ML460)
  EXCIT_INDUTIVE            = 24; // Inductive input (ML460)
  EXCIT_SG_3W               = 25; // S/G 3-Wire
  EXCIT_SG_4W               = 26; // S/G 4-Wire
  EXCIT_TIME_SHORT          = 31; // Time constant SHORT (AP08)
  EXCIT_TIME_MEDIUM         = 32; // Time constant MEDIUM (AP08)
  EXCIT_TIME_LONG           = 33; // Time constant LONG (AP08)


  //************************************************************************************************
  // IDS codes for lowpass filter characteristics and frequencies
  // (Property index 21 and 22 for IO.SetChannelProperty )


  // Filter characteristics

  FILTER_BUTTER              = 141; // Butterworth
  FILTER_BESSEL              = 142; // Bessel
  FILTER_BUTTER_4            = 144; // Butterworth 4th order (ML801 only)
  FILTER_BESSEL_4            = 145; // Bessel 4th order (ML801 only)
  FILTER_NO_SPIDER           = 140; // No filter (Spider8)
  FILTER_APERIODIC           = 143; // Aperiodic filter (Spider8)
  FILTER_FIXED_1HZ           = 149; // Fixed filter 1Hz -3dB (Spider8)
  FILTER_VARIABLE            = 148; // Variable filter (Spider8)

  // Filter frequencies

  ARR_FILTER_FREQ:array[1..85] of single = (0.010, 0.012,        0.015, 0.02,       0.025, 0.03, 0.04, 0.05, 0.06, 0.07, 0.075, 0.08, 0.09,
                                            0.100, 0.120,        0.150, 0.20,       0.250, 0.30, 0.40, 0.50, 0.60, 0.70, 0.750, 0.80, 0.90,
                                            1.000, 1.200, 1.250, 1.500, 2.00,       2.500, 3.00, 4.00, 5.00, 6.00, 7.00, 7.500, 8.00, 9.00,
                                            10.00, 12.00,        15.00, 20.0,       25.00, 30.0, 40.0, 50.0, 60.0, 70.0, 75.00, 80.0, 90.0,
                                            100.0, 120.0,        150.0, 200 ,       250.0, 300 , 400 , 500 , 600 , 700 , 750.0, 800 , 900 ,
                                            1000 , 1100 , 1200 , 1500 , 2000, 2400 ,2500 , 3000, 4000, 5000, 6000, 7000, 7500 , 8000, 9000,
                                            10000, 50000, 100000, 0);

  // FILTER CODE
  // de 901 a 983 segue a tabela (até 9kHz)

  FILTER_COD_10K          = 1100;
  FILTER_COD_50K          = 1140;
  FILTER_COD_100K         = 1150;
  FILTER_NO               = 1199;

  FILTER_AP8xx_TOTAL = 22;
  FILTER_AP8xx_VAL:array[0..22] of string[14] = ( 'Butter    5 Hz','Butter   10 Hz','Butter   20 Hz','Butter   40 Hz','Butter   80 Hz',
                                                  'Butter  250 Hz','Butter  500 Hz','Butter 1000 Hz','Butter 1500 Hz','Bessel 0,05 Hz',
                                                  'Bessel 0,10 Hz','Bessel 0,20 Hz','Bessel 0,50 Hz','Bessel 1,25 Hz','Bessel 2,50 Hz',
                                                  'Bessel 5,00 Hz','Bessel 10,0 Hz','Bessel 20,0 Hz','Bessel 40,0 Hz','Bessel  100 Hz',
                                                  'Bessel  200 Hz','Bessel  400 Hz','Bessel  900 Hz');

  FILTER_AP8xx_COD:array[0..22] of integer =    ( 935, 941, 945, 948, 953,
                                                  959, 962, 969, 972, 908,
                                                  914, 917, 921, 929, 932,
                                                  935, 941, 945, 948, 955,
                                                  958, 961, 968);



  //**************************************************************************************************
  // Codigos de identificacao do tipo de módulo
  //
  // ATENCAO: subtrai 5400 do valor do tipo dos módulos para poder utilizar o case na comparação
  //

  IDS_AP01              =  100;
  IDS_AP0506            =  101;
  IDS_AP08              =  102;
  IDS_AP14              =  103;
  IDS_AP18              =  104;
  IDS_AP09              =  105;
  IDS_AP801             =  106;    // 8 canais pré amplificados
  IDS_AP809             =  107;    // 8 canais tipo Termopar
  IDS_AP835             =  108;    // 8 canais RTD Pt100
  IDS_AP409             =  109;    // 4 canais tipo Termopar
  IDS_AP4092            =  110;
  IDS_AP810             =  111;    // 8 S.G. 1/2 ou ponte completa
  IDS_AP814             =  112;    // exclusivamente 8 SG 1/4 de ponte - 3 fios
  IDS_AP71              =  113;
  IDS_AP72              =  114;
  IDS_AP75              =  115;
  IDS_AP77              =  116;
  IDS_AP78              =  117;
  IDS_AP815             =  118;    // 8 S.G. - 1/4, 1/2 ou ponte completa
  IDS_AP401             =  119;
  IDS_AP4012            =  120;
  IDS_AP836             =  121;    // 8 transdutores potenciometricos
  IDS_AP460             =  122;    //Mu
  IDS_AP801S6           =  123;    // 8 canais pré amplificados com geração de voltagem 8V/16V
  IDS_AP814Ent          =  124;    //Ki AP814entwicklung only
  IDS_AP814B            =  125;    //Ki AP814neu ~ AP815
  IDS_AP801S41          =  126;    //Ki AP801 mit 0.1V
  IDS_AP418             =  127;    //Ki AP418: Piezos
  IDS_AP4182            =  128;    //Ki 2xAP418: Piezos
  IDS_AP17              =  129;
  IDS_AP01i             =  130;    //uk AP01 mit ident
  IDS_APTEST            =  150;
  IDS_APEINMESS         =  151;
  IDS_APWRONG           =  155;

  AP810_EXCITA : array[1..4] of string[10] = ('0,5 Volt','2,5 Volts','5,0 Volts','10,0 Volts');
  AP814B_EXCITA: array[1..4] of string[10] = ('0,5 Volt','1,0 Volt' ,'2,5 Volts','5,0 Volts');

  AP810_V  : array[1..4] of single = (0.5, 2.5, 5.0, 10.0);
  AP814B_V : array[1..4] of single = (0.5, 1.0, 2.5, 5.0);


  TOT_SAMPLE_RATE = 43;
  VALID_SAMPLE_RATE:array[1..TOT_SAMPLE_RATE] of single =
    ( 0.0001, 0.0002, 0.0005, 0.001, 0.002, 0.005, 0.01, 0.02, 0.05, 0.1,
         0.2,    0.5,    1.0,   2.0,   3.0,   4.0,  5.0,  6.0,  8.0,  10,
          15,     20,     25,    30,    50,    60,   75,   80,  100, 120,
         150,    160,    200,   240,   300,   400,  480,  600,  800,1200,
        2400,   4800,   9600);

  AP8xx_TIPO:array [0..4] of string[25] = ('Transdutor Ponte Completa',
                                           'Gage 1/4 Ponte 4W',
                                           'Gage 1/2 Ponte',
                                           'Gage Ponte Completa',
                                           'Transdutor 1/2 Ponte');


implementation

end.
