unit Rack_Basicas;

interface

Uses Usb_Control,Structure;

Const
//  MAX_RACKS_POSSIVEIS = 1;  definida na unit USB_CONTROL
  ABS_ZERO = 1e-15;

  asc_table: array [0..15] of Ansichar=('0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F');

{  tipo_Transdutor : array[0..10] of string[14] =  ('Modulo Vazio  ','DC 4 Canais   ','AC 4 Canais   ','Temperatura 12',
                                     'FV 4 Canais   ','Potenc. 12 Can','PID Hidraulico','MUX 10 Canais ','PID Bc.Motores');}
{  Identific_modulo: array[0..13] of byte = ($ff,$00,$00,$00,$00,$00,$00,$00,$01,$02,$03,$05,$04,$06);}
{  max_canais_modulo1:array[0..13] of byte = (2,2,10,4,2,2,10,1,4,4,12,12,4,4);     }

  _DESCON  = 0;  // desconfigurado , nao programado
  _ST7010  = 1;  // dc
  _ST7050  = 2;  // ac
  _ST7031T = 3;  // termop
  _ST7060  = 4;  // FV 4
  _ST7031P = 5;  // pot
  _ST7090  = 6;  // pid hidr
  _ST7031M = 7;  // mux 10
  _ST7095  = 8;  // banco de motores
  _ST7032  = 9;  // mux 16 canais
  _ST7070  = 10;  // D/A 1 canal
  _VAGO    = 255;


  str_codigo_Modulo :array [0..11] of string[7] = ('DESCONF','ST7010' ,'ST7050','ST7031T','ST7060' ,'ST7031P',
                                                   'ST7090' ,'ST7031M','ST7095','ST7032' ,'ST7070' ,'Vago'  );

  str_Excitacao_DC1 : array [1..8] of string[22] = ('<  1.220 - Simetrica >','<  2.500 - Simetrica >',
                                                    '<  5.000 - Simetrica >','< 10.000 - Simetrica >',
                                                    '<  1.220 - Unipolar  >','<  2.500 - Unipolar  >',
                                                    '<  5.000 - Unipolar  >','< 10.000 - Unipolar  >');

  str_Excitacao_DC2 : array [1..8] of string[9]  = ('<1.22 Sm>','<2.50 Sm>','<5.00 Sm>','<10.0 Sm>',
                                                    '<1.22 Un>','<2.50 Un>','<5.00 Un>','<10.0 Un>');

  freq_filtro_DC : array [0..4] of string[6] = ('<wide>','< 10 >','< 100>','< 500>','<1000>');

  str_un_sens : array [0..2] of string[6] = ('<UE/V>','<V/UE>','<mV/V>');
  Excitacao_DC : array [1..8] of single = (1.220,2.5,5,10,1.220,2.5,5,10);
  ganho_dc1 : array[1..4] of integer = (1,10,100,1000);

  channel_type:array[0..15] of string[07] = (' ','  DC 4 ','  AC 4 ',' Temp ',' Pot. ','  FV 4 ','  PID ','Mux 10','PID Bc','Mux 16',' D/A',' ',' ',' ',' ','ST9000');
  Total_Modulo:array[0..15] of byte       = ( 0 ,        4,        4,      12,       4,       12,       8,      10,       2,      16,     4,  0,  0,  0,  0,      16);

  board_gain:array [1..5] of string[4] = ('< 1>','< 2>','< 4>','< 8>','<16>');
  str_bridge0: array[0..4] of string[7]= ( '< Tr1 >','< 1/4 >','< 1/2 >','< 1/1 >','< Tr2 >');
  str_bridge1: array[0..4] of string[27] = ('Transdutor Tipo 1 (mV/Volt)','Gage 1/4 de Ponte','Gage 1/2 Ponte',
                                            'Gage Ponte Completa','Transdutor Tipo 2 (UE/Volt)');

// constantes para Termopares

  str_termop0:array[0..4] of string[5] = ('< J >','< K >','< R >','< S >','< T >');
  str_termop1:array[0..4] of string[1] = ('J','K','R','S','T');
  fscal_termop0:array[0..4] of single = (636,848,3400,2980,540);

  c_bridge:array[0..4] of byte = (1,1,2,4,1);
  arr_gage:array[0..1] of string = ('<120>','<350>');


type
  data_arr = array [1..20] of single_arr128; //,1..128] of single;

  bptr = ^byte;

  c_single = single; // = array[1..4] of byte;

//*********************************************************************
//*********************************************************************
//*********************************************************************
//*********************************************************************
// Estrutura dos registros do novo Rack
//*********************************************************************
//*********************************************************************
//*********************************************************************

  p_tras_type = record
    code:byte;
    descript:ShortString;
  end;

//*********************************************************************
// Estrutura do registro da CPU
//
  type_cpu_e2p = record
    v_hw:byte;                       // versao de hardware (0x00 = 0.0,0x01=0.1,0x10=1.0, etc)
    v_sw:byte;                       // versao de software instalada
    nserie:array[0..9] of AnsiChar;      // numero de serie
    lcaldate:array [0..2] of byte;   // data da ultima calibracao DDMMAA
    ncaldate:array [0..2] of byte;   // data sugerida para proxima cal DDMMAA
    aplic: array [0..19] of AnsiChar;    // string descritiva da aplicacao (cliente, nome usual do sistema, etc.)
    tipo: array [0..7] of byte;      // tipos dos modulos presentes no barramento
    ptras: array [0..7] of byte;     // codigo de montagem do painel traseiro (quant. e tipo de conectores)
    ramsize: byte;                   // quant. de chips 628512 (16pag.x32KB) montados
    codfad: byte;                    // codigo do A/D rapido montado: 00=none;01=AD678;02=AD679;
    codfda: byte;                    // codigo do D/A rapido montado: 00=none;
    numrack: byte;                   // numero do rack [0..3]. Rack #0 é sempre master
    tem_lcd: byte;                   // LCD instalado/nao instalado
    bklit_on: byte;                  // LCD backlight on/off
    tec_ativo: byte;                 // teclado ativo/inativo
    beep_ativo: byte;                // beep ativo/inativo
    dbug_code:byte;	                 // debug code: 0x00: op. normal; 0x01: EPP interface test;
    cfg_ger:byte;			               // config. gerais: b0:senha ON/OFF;  */
    senha:array [1..4]of byte;			 // senha de config. 233..236 */
    reserv: array [1..187] of byte;
    cks: byte;
  end;

//*********************************************************************
// Estrutura 1 do registro dos modulos AC , DC e FV de 4 canais
//
  type_mod7001_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of AnsiChar;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of AnsiChar;
//**
    ganho:c_single;  //single;
    excit:c_single;  //single;
    readout:byte;
    res10:byte;
    res11:byte;
    hcks: byte;
//**
//    reservh: array [0..10] of byte;
//    hcks: byte;
    c:array[1..204] of byte;
    cks:byte;
  end;

//*********************************************************************
// Estrutura 2 do registro dos modulos AC , DC e FV de 4 canais descricao do c do registro generico
//
  type_chn7001 = record
    lo_gain:byte;
    hi_gain:byte;
    lo_zero:byte;
    hi_zero:byte;
    reg4:byte;
    reg5:byte;
    fil_cfg:byte;
    chn_sel:byte;
    name0:array[0..7] of Ansichar;
    fscale:c_single;
    unid0:array[0..3] of Ansichar;
    filtopo:byte;
    filnpol:byte;
    fcorte:array[0..3] of smallint;
    rcal:longint;
    bridge:byte; { 0-trans; 1-pte compl; 2-1/2 pte; 4-1/4 pte; 3-ext.}
    sens_gf:c_single;
    rgage:byte;
    ativo:byte;
    volts_eng:byte;
    blk_glob:byte;
    reserv:array[0..2] of byte;
    ccks:byte;
  end;


//*********************************************************************
// Estrutura 2 do registro dos modulos  temperatura , potenciometrico e MUX
//
  type_chn7031 = record
    cfg1:byte;
    name0:array[0..7] of Ansichar;
    fscale:c_single;
    unid0:array[0..3] of Ansichar;
  end;

  arr_7001 = array[0..3] of type_chn7001;  // bloco por placa
  arr_7031 = array[0..11] of type_chn7031;

//*********************************************************************
// Estrutura 1 do registro dos modulos  temperatura , potenciometrico e MUX
//
  type_mod7031_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of Ansichar;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of Ansichar;
    ganho:single;
    excit:single;
    readout:byte;
    res10:byte;
    res11:byte;
    hcks: byte;
    c: arr_7031; // array [0..11] of type_chn7031;
    cks:byte;
  end;

//*********************************************************************
// Estrutura do registro dos modulos de controle dos bancos de motores
//
  type_mod7095_e2p = record                    // posicao em bytes da variavel
    tipo:byte;                                 //  0
    v_hw:byte;                                 //  1
    nserie:array[0..9] of Ansichar;                //  2
    nchn:byte;                                 // 12
    lcaldate:array [0..2] of byte;             // 13
    ncaldate:array [0..2] of byte;             //
    descrip: array [0..19] of Ansichar;            //
    res:array [0..10] of byte;                 //
    hcks: byte;                                //
    { Controle do acelerador }                 //
    A_SetpLo:byte;                             //
    A_SetpHi:byte;                             //
    A_Pos_Kp_Lo:byte;
    A_Pos_Kp_Hi:byte;
    A_Rot_Kp_Lo:byte;
    A_Rot_Kp_Hi:byte;
    FV_Fesc:c_single;
    Rot_Name:array [0..7] of Ansichar;
    Rot_fscale0:c_single;
    dc_unit:array [0..3] of Ansichar;
    {  Controle do Dinamometro }
    T_Setp_Lo:byte;
    T_Setp_Hi:byte;
    T_Pos_Kp_Lo:byte;
    T_Pos_Kp_Hi:byte;
    T_Tor_Kp_Lo:byte;
    T_Tor_Kp_Hi:byte;
    T_Rot_Kp_Lo:byte;
    T_Rot_Kp_Hi:byte;
    DC_Gain:c_single;
    dc_Exc:c_single;
    Tor_Name:array[0..7] of Ansichar;
    Cel_Sensib:c_single;
    Cel_FScale:c_single;
    Braco:c_single;
    Tor_fscale: c_single;
    Tor_unit:array[0..3] of Ansichar;
    { PIO }
    PA:byte;
    reserv:array[1..133] of byte;
    cks:byte;
  end;

//*********************************************************************
// Estrutura do registro do modulo PID - ServoControlador
//
  type_mod7090_e2p = record                       // posicao em bytes da variavel
    tipo:byte;                                    //  module identifier 0
    v_hw:byte;                                    //  versão de Hardware 1
    nserie:array[0..9] of Ansichar;                   //  numero de serie do modulo 2..11
    nchn:byte;                                    //  # de canais montados no modulo 12
    lcaldate:array [0..2] of byte;                //  data da ultima calibracao 13..15
    ncaldate:array [0..2] of byte;                //  data sugerida para proxima cal 16..18
    descrip: array [0..19] of Ansichar;               //  descriptor do modulo 19..38
    res:array [0..10] of byte;                    //  reservados 39..49
    hcks: byte;                                   //  checksum dos dados do modulo 50
    // condicionador DC - Forca
    dc_zl:byte;                                   //  51 LO byte zero Forca 51
    dc_zh:byte;                                   //  52 HI byte zero Forca 52
    dc_gl:byte;                                   //  53 LO byte ganho Forca 53
    dc_gh:byte;                                   //  54 HI byte ganho Forca 54
    dc_cfg:byte;                                  //  55 cfg byte canal forca 55
    dc_name:array [0..7] of Ansichar;                 //  56 nome do canal 56..63
    dc_fscale:c_single;                           //  64 fundo de escala desejado para o canal forca 64..67
    dc_unit:array [0..3] of Ansichar;                 //  68 unidade de eng do canal 68..71
    dc_filtopo:byte;                              //  72 topologia do filtro: 0 = Butterworth 72
    dc_filnpol:byte;                              //  73 numero de polos do filtro 73
    dc_fcorte:array[0..3] of smallint;            //  74 frequencias de corte 1-4 do filtro (Hz) 74..81
    dc_sensib:c_single;                           //  82 sensibilidade do transdutor 82..85
    // condicionador AC - Deslocamento
    ac_zl:byte;                                   //  86 LO byte zero Desloc 86
    ac_zh:byte;                                   //  87 HI byte zero Desloc 87
    ac_gl:byte;                                   //  88 LO byte ganho Desloc 88
    ac_gh:byte;                                   //  89 HI byte ganho Desloc 89
    ac_cfg:byte;                                  //  90 cfg byte canal desloc 90
    ac_name:array [0..7] of Ansichar;                 //  91 nome do canal 91..98
    ac_fscale:c_single;                           //  99 fundo de escala desejado para o canal deslocamento 99..102
    ac_unit:array [0..3] of Ansichar;                 //  103 unidade de eng do canal 103..106
    ac_filtopo:byte;                              //  107 topologia do filtro: 0 = Butterworth 107
    ac_filnpol:byte;                              //  108 numero de polos do filtro 108
    ac_fcorte:array[0..3] of smallint;            //  109 frequencias de corte 1-4 do filtro (Hz) 109..116
    ac_sensib:c_single;                           //  117 sensibilidade do transdutor 117..120
    // ======================= Controlador PID
    lo_span:byte;                                 //  121 LO byte span 121
    hi_span:byte;                                 //  122 Hi byte span 122
    lo_setp:byte;                                 //  123 lo byte setpoint 123
    hi_setp:byte;                                 //  124 Hi byte setpoint 124
    lo_kp:byte;                                   //  125 LO byte ganho prop. 125
    hi_kp:byte;                                   //  126 HI byte ganho prop. 126
    kd:byte;                                      //  127 ganho derivativo 127
    ki:byte;                                      //  128 ganho integral 128
    dither:byte;                                  //  129 ganho dither 129
    v_bal:byte;                                   //  130 valve balance 130
    // ======================= Limites
    li_dc:byte;      // lim. inf. Forca Máximo    //  131 lim. inf. Forca 131
    ls_dc:byte;      // lim. sup. forca Máximo    //  132 lim. sup. forca 132
    li_ac:byte;      // lim. inf. desloc Minimo   //  133 lim. inf. desloc 133
    ls_ac:byte;      // lim. sup. desloc Máximo   //  134 lim. sup. desloc.134
    lg_err:byte;     // lim. grosso erro DC       //  135 lim. grosso erro DC 135
    lf_err:byte;     // limite fino erro DC       //  136 limite fino erro DC 136
    // ======================= Configuracoes PIO
    pa1:byte;                                     //  137
    pb1:byte;                                     //  138
    pc1:byte;                                     //  139
    pc2:byte;                                     //  140
    // =================== Ampliacoes de escopo
    freq_swap: c_single;  //  141 frequencia final do segundo bloco da norma IEC(controle em aceleracao) 141..144
    Tempo0: c_single;                             //  145 reservado 145..148
    ramp_span:byte;                                //  149 se <>0 indica para rampear o span ate valor especif. quando acionado bit RUN 149
    hydr_pio:byte;                                 //  150 portas digitais de controle hidraulico 150
    lo_kp_fbk:array[0..2] of byte;                 //  151 vetor de Kp, [0]=forca, [1]=desloc., [2]=externo 151..153
    hi_kp_fbk:array[0..2] of byte;                 //  154 154..156

    onda:byte;                                  // 157 0 seno,1 quadrada, 2 triangulo 157
    freq_ini:c_single;                          // 158..161 indica a frequencia da onda configurada na placa DA
    Ciclos:integer;                             // 162..165 Total de ciclos executados
    max_ciclos:integer;                         // 166..169 maximo de ciclos programados
    dc_fScale_tr:c_single;                         // 170 fundo de escala do transdutor 170..173
    ac_fScale_tr:c_single;                         // 174 fundo de escala do transdutor 174..177
    //========================
    li_dc_max:byte;                          // 178 lim. inf. Forca Máximo 178
    ls_dc_min:byte;                          // 179 lim. sup. forca minimo 179
    li_ac_max:byte;                          // 180 lim. inf. desloc Máximo 180
    ls_ac_min:byte;                          // 181 lim. sup. desloc Minimo 181
    //========================
    freq_fin:c_single;                    // 182..185 freq final (sweep) 182..185
    tipo_sweep_DA:byte;                      // 186 0- unidirecional ; 1 bi-direcional 186
    taxa_sweep_DA:c_single;                  // 187..190
    tfv:byte;                                // 191  0-linear(Hz/min); 1-log (dec/min); 2-db (oit/min) 191 */
	  tva:byte;				                         // 192  0-linear; 1-1/f; 2-1/f2 192 */
	  cta_cfg:byte ;			                     // bits 0..3:canal ctrl, bit 4: cta ON/OFF, bit 5: trkf ON/OFF b6: comp autom span 193 */
	  cta_ampl:c_single;			                 // amplitude de controle do tracking filter 194..197 */
	  reserv03:c_single;	                     //* 198..201 */
	  reserv04:c_single;		                 //* 202..205 */

	  tipo_sens_dc:byte;		                   //* 0=mV/V(FE); 1=mV/V/UE; 2=mV/UE	206 */
	  g1_dc:c_single;				                   //* ganho prim estagio DC	207..210 */
	  g2_dc:c_single;				                   //* ganho max seg. estagio DC	211..214 */
	  vexc_dc:c_single;			                   //* tensao de excitação do DC	215..218 */

	  tipo_sens_ac:byte;                       //* 0=mV/V(FE); 1=mV/V/UE; 2=mV/UE	219 */
	 	s1_ac:c_single;				                   //* sensib. 1 demodulador AC	220..223 */
		s2_ac:c_single;				                   //* sensib. 2 demodulador AC	224..227 */
		g2_ac:c_single;				                   //* ganho max seg. estagio AC 228..231 */

	 	cfg_ger:byte;			                       //* config. gerais: b0:senha ON/OFF; b1:partida suave; b2:desl. autom. hidr. 232 */

	  ampl_ini:c_single;	                     //* 198..201 */
	  ampl_final:c_single;		                 //* 202..205 */
    aux_bool2:byte;
    proximo:byte;
	  cta_media:c_single;                      //  243..246
    cta_chn:byte;                            //  247 - canal de controle de amplitude   // hi- modulo do canal (0 a 7) lo - canal (0..15)
    k_realim:byte;                           //  248 - ponderador da realimentacao do erro no RTSP
    tpSinal:byte;                            // opcao para sinais regulares: 0-simetrico; 1-Hav +; 2- Hav- 247
    duty_cycle:byte;                         // 248
    byte_cfg:byte;                           // config gerais: byte0: 3estagio habilitado
    reserv00:array[1..3] of byte;            //  249..254
    cks:byte;                                      //  255
  end;


//*********************************************************************
// Estrutura do registro do modulo DA de 1 canal
//
  type_chn7070 = record
    ativo:boolean;
  end;

  type_mod7070_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of Ansichar;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of Ansichar;
    res: array [0..10] of byte;         { reservados }
    hcks: byte;
    c: array [0..8] of type_chn7070;
    reserv0:array[1..195] of byte;
    cks:byte;
  end;


var
  cpu_e2p: array [0..3] of type_cpu_e2p;          // registro das controladoras
  mod_e2p: array [0..3,0..7] of type_mod7001_e2p; // registro dos modulos

  Rack_ASS: array [1..4] of byte;
  TotalRacks_ST7000:byte;

//  Total_Can_Ativos:byte; // integer;
//  Total_Canais_Detectados:integer;

  tst_name:string;
  Arq_tst:file;

  Last_Pto_AD,
  Last_Buff_AD:integer;       // ultimo buffer e ponto plotados
  seq_aq_ad:array[1..128] of integer;


  Global_aplicado:boolean;
  Calib_aplicada:boolean;

  dt_Teste:single;

  SemRack:boolean;


procedure Ler_Configuracao_Rack;
function  configurar_canal(can1:byte; prog1:boolean):boolean;
function  Configurar_Canais_Rack:boolean;
procedure ler_zero_Canal(cn1:integer);
procedure ler_zero_canais_rack;

function conv_volt_temper_real(tipo1:byte; v1:single):single;
// function  Ler_Ultimo_Ponto_Volts(var  dat1:data_arr):boolean;
// function  ler_dados(var dat1:single_arr128):boolean;

function  Iniciar_Aquisicao(f_amost:single; npt:longint):boolean;
procedure Terminar_Aquisicao(zerar:boolean);

function Aplicar_Autobalance(rck,md1,cn1:byte; is_glb:boolean):boolean; // ok
function Aplicar_Calibracao_ST7000(rck,md1,cn1:byte; ativar,send1:boolean):boolean;
function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;
function Acionar_Global(rck:byte; Glb1:boolean):boolean;

function checa_escala_util(can1:byte):boolean;

function ler_registro_Racks(first:boolean):boolean;
function rd_e2p_cfg(rck,md1:byte):boolean;


// rotinas unificadas de consulta ao Rack

function calc_cks(ptr:bptr;nb:integer):byte;
function  Ler_Status_Aquisicao(var npt:integer):byte;


function Configurar_AD_Digital(tAD: integer; AD_Dig: integer_arr128):boolean;
function Ler_Valores_AD(var tAD: integer; var AD_val: integer_arr128):boolean;


(*



function Ler_Valor(rck,md1,cn1:integer):single;                       // retorna em Volts
function Ler_Picos(rck,md1,cn1:integer; var mn1,mx1:single):boolean;  // retorna em Volts


// comandos  do teste   AD de alta taxa ??

procedure preparar_sequencia_Aquisicao(f_amost:single; npt:longint);
procedure get_buffer_pt(var npt:integer; vet1:ptr_vetor_dados_int; cn_trg:integer; fs1:single);

// comandos de leitura e configuração do Rack


// *** rotinas de acesso aos PIDs

procedure ler_modulo_pid     (n1:byte);
procedure programa_modulo_pid(n1:byte; configur:byte);


function programar_parametros_PID(nPID:byte):boolean;

// rotinas de acesso ao DA

 function  Programar_placa_DA(nPID:byte):boolean;
 function  Start_Stop_Placa_DA(nPID:byte; opt1:byte):boolean;
 function  Alterar_Periodo_Placa_DA(nPID:byte):boolean;
//
 function Ler_Ciclos_freq(n1:byte; var ncic,npass,freq10:integer):boolean;
 function Setar_Ciclos(n1:byte; ncic:integer):boolean;

 function Ler_Max_Ciclos(n1:byte; var ncic:integer):boolean;
 function Setar_Max_Ciclos(n1:byte; ncic:integer):boolean;

 function mudou_param_PID(n1:byte):boolean;

function  Vincular_PID(n1:byte):boolean;


procedure Acerta_Limites_Canal_PID(nPID,cn1:integer);
function checa_escala_util_dc_PID(n1:byte):boolean;
function checa_escala_util_AC_PID(n1:byte):boolean;


*)

implementation

uses SysUtils;

//*********************************************************************
//*********************************************************************
//*********************************************************************
//*********************************************************************
// inicio das rotinas


//******************************************************************************
//  inicializando cpu_e2p para prosseguir com testes
procedure ini_cpu_e2p;
var i1:integer;
begin
  fillChar(cpu_e2p,sizeof(cpu_e2p),0);

  with cpu_e2p[0] do
  begin
    v_hw:=$07;
    v_sw:=$0A;

    nserie[0]:='7';
    nserie[1]:='0';
    nserie[2]:='.';
    nserie[3]:='2';
    nserie[4]:='.';
    nserie[5]:='0';
    nserie[6]:='0';
    nserie[7]:='5';
    nserie[8]:='.';
    nserie[9]:='C';

    lcaldate[0]:=1;  lcaldate[1]:=5;  lcaldate[2]:=3;
    ncaldate[0]:=1;  ncaldate[1]:=5;  ncaldate[2]:=4;

    aplic[0]:='C';
    aplic[1]:='O';
    aplic[2]:='N';
    aplic[3]:='T';
    aplic[4]:='R';
    aplic[5]:='O';
    aplic[6]:='L';
    aplic[7]:='E';
    aplic[8]:=' ';
    aplic[9]:='M';
    aplic[10]:='E';
    aplic[11]:='S';
    aplic[12]:='A';
    aplic[13]:=' ';
    aplic[14]:='I';
    aplic[15]:='P';
    aplic[16]:='T';
    aplic[17]:=' ';
    aplic[18]:=' ';
    aplic[19]:=' ';

    for i1:=0 to 7 do tipo[i1]:=$FF;

    ramsize:=55;
    codfad:=56;
    codfda:=57;
    numrack:=58;
    tem_lcd:=59;
    bklit_on:=60;
    tec_ativo:=61;
    beep_ativo:=62;
    for i1:=0 to 192 do reserv[i1]:=63+i1;

    cks:=calc_cks(@cpu_e2p[0].v_hw,255);
  end;
end;


//********************************************************************
// r entra de 0 a 3; m de 0 a 7 - 8 e cpu
//
function rd_e2p_cfg(rck,md1:byte):boolean;
var
  ptr1:bptr;
  cmd0,cmd1:buff_cmd_type;
  i1,tot1:integer;
  cks:byte;
begin
  rd_e2p_cfg:=false;
  if not DriverUSB_ok then exit;

  if md1=8 then ptr1:=@cpu_e2p[rck].v_hw else ptr1:=@mod_e2p[rck,md1].tipo;

  fillChar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('E');
  cmd1[1]:=ord('R');
  cmd1[2]:=md1;         // modulo
  cmd1[3]:=0;         // start byte do registro
  cmd1[4]:=255;       //256 -  total de bytes a ler
  cmd0:=cmd1;

  tot1:=5;
  if Enviar_Comando_USB(rck,2,tot1,cmd1)=0 then
  begin
    if tot1=0 then
    begin
      cmd1:=cmd0;
      tot1:=5;
      Enviar_Comando_USB(rck,2,tot1,cmd1);  // tento de novo
    end;
    if tot1=256 then
    begin
      cks:=0;
      for i1:=0 to 254 do cks:=cks xor cmd1[i1];

      if (cks=cmd1[255]) then
      begin
        for i1:=0 to 255 do
        begin
          ptr1^:=cmd1[i1];    // aqui joga os valores lidos dentro do cpu_e2p
          inc(ptr1);
        end;
        rd_e2p_cfg:= true;
      end;
    end;
  end;
end;

//********************************************************************
//  ok para novo comando
//
// r entra de 0 a 3; m de 0 a 7 - 8 e cpu
//
function wr_reg_cfg(rck,md1:byte):boolean;
var
  ptr1:bptr;
  cmd1:buff_cmd_type;
  i1:integer;

begin
  wr_reg_cfg:=false;

  if not DriverUSB_ok then exit;

  if md1=8 then ptr1:=@cpu_e2p[rck].v_hw else ptr1:=@mod_e2p[rck,md1].tipo;

  fillChar(cmd1,sizeof(cmd1),0);

  for i1:=0 to 255 do
  begin
    cmd1[i1+3]:=ptr1^;
    inc(ptr1);
  end;

  cmd1[0]:=ord('E');
  cmd1[1]:=ord('S');
  cmd1[2]:=md1;         // modulo

  i1:=259; // 256+7;
  wr_reg_cfg:=Enviar_Comando_USB(rck,1,i1,cmd1)=0;
end;

//********************************************************************
//  ok para novo comando
//
// r entra de 0 a 3; m de 0 a 7 - 8 e cpu
//
function rec_e2p_cfg(rck,md1:byte; Total:boolean):boolean;
var cmd1:buff_cmd_type;
    i1:integer;
begin
  rec_e2p_cfg:=false;
  exit;  //&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&

  rec_e2p_cfg:=false;
  if (not DriverUSB_ok) or (rck>3) or (md1>8) then exit;

  fillChar(cmd1,sizeof(cmd1),0);

  cmd1[0]:=ord('E');
  if Total then cmd1[1]:=ord('g') else cmd1[1]:=ord('G');
  cmd1[2]:=md1;         // modulo

  i1:=3;
  rec_e2p_cfg:=Enviar_Comando_USB(rck,1,i1,cmd1)=0;
end;

//*********************************************************************
function calc_cks(ptr:bptr;nb:integer):byte;
var cks:byte;
    i1:integer;
begin
  cks:=0;
  for i1:=0 to nb-1 do
  begin
    cks:=cks xor ptr^;
    inc(ptr);
  end;
  calc_cks:=cks;
end;

//********************************************************************
function ler_registro_Racks(first:boolean):boolean;
var i0,i1:integer;
begin
  ler_registro_Racks:=false;
  if (not DriverUSB_ok) then exit;

  if first then TotalRacks_ST7000:=0;

  for i0:=0 to MAX_RACKS_POSSIVEIS-1 do
  begin
    if rd_e2p_cfg(i0,8) then  // tento ler a cpu
    begin
      if first then
      begin
        inc(TotalRacks_ST7000);
        Rack_ass[TotalRacks_ST7000]:=i0+1;
      end;
      for i1:=0 to 7 do
      begin
        if (cpu_e2p[i0].tipo[i1] in [0,255]) then mod_e2p[i0,i1].tipo:=_VAGO
        else rd_e2p_cfg(i0,i1);
      end;
    end;
  end;
  ler_registro_Racks:=true;
end;

//*********************************************************************
// v1 entra no range de -1 a +1 ############## verificar
function  conv_volt_temper_real(tipo1:byte; v1:single):single;
const
  arr_npto: array[0..4] of integer = (20,20,13,9,9);
  arr_volt: array[0..4,1..20] of integer = (
{// para 12 bits
            (-293, -117, -59,   0,  59, 117,  176, 293, 410, 585, 761, 878,  995, 1170, 1346, 1580, 1755, 2341, 2926, 3511),     // J
            (-293, -117, -59,   0,  59, 117,  176, 234, 293, 351, 410, 585,  761,  936, 1170, 1346, 1521, 1755, 2341, 2926),     // K
            (   0,   41,  59, 117, 176, 234,  293, 439, 585, 702, 878, 995, 1170,    0,    0,    0,    0,    0,    0,    0),     // R
            (   0,   59,  88, 117, 176, 234,  293, 439, 585,   0,   0,   0,    0,    0,    0,    0,    0,    0,    0,    0),     // S
            (-293, -117, -59,    0,  59, 117, 293, 585, 1170,  0,   0,   0,    0,    0,    0,    0,    0,    0,    0,    0));    // T

{// para 16 bits}
(-4681, -1872, -936,   0, 936, 1872, 2809, 4681, 6554, 9362, 12171, 14043, 15916, 18725, 21533, 25278, 28087, 37449,46811,56174),  // J
(-4681, -1872, -936,   0, 936, 1872, 2809, 3745, 4681, 5617,  6554,  9362, 12171, 14980, 18725, 21533, 24342, 28087,37449,46811),  // K
(    0,   655,  936,1872,2809, 3745, 4681, 7022, 9362,11235, 14043, 15916, 18725,     0,     0,     0,     0,     0,    0,    0),  // R
(    0,   936, 1404,1872,2809, 3745, 4681, 7022, 9362,    0,     0,     0,     0,     0,     0,     0,     0,     0,    0,    0),  // S
(-4681, -1872, -936,   0, 936, 1872, 4681, 9362,18725,    0,     0,     0,     0,     0,     0,     0,     0,     0,    0,    0));  // T
// }



  arr_temp: array[0..4,1..20] of single = (
(-109.1, -40.8, -20.1,  0.0, 19.6, 38.9, 57.9, 95.1, 131.6, 186.0, 240.0, 276.1, 312.1, 366.5, 420.9, 493.0, 546.3, 713.9, 870.2, 1035.0),  // J
(-153.7, -53.1, -25.9,  0.0, 25.0, 49.5, 73.6, 97.7, 122.0, 146.6, 171.5, 246.3, 319.0, 390.5, 485.0, 555.3, 625.8, 721.0, 967.5, 1232.3),  // K
(   0.0, 107.0, 145.0,258.2,360.3,456.3,548.1,763.6, 961.7,1111.0,1326.3,1468.0,1684.1,     0,     0,     0,     0,     0,     0,      0),  // R
(   0.0, 146.4, 207.0,264.3,372.7,476.2,576.6,814.5,1035.8,     0,     0,     0,     0,     0,     0,     0,     0,     0,     0,      0),  // S
(-166.5, -55.1, -26.6,  0.0, 25.2, 49.2,115.3,213.3, 385.9,     0,     0,     0,     0,     0,     0,     0,     0,     0,     0,      0)); // T

var
  p1,xv1,i1:integer;
  ra1,ad1,ad2:extended;
begin
  ra1:=0;
  if (tipo1>4) then exit;

  xv1:= round(32767 * v1);
//  xv1:= round(2047 * v1);

  p1:=0;
  for i1 := 2 to arr_npto[tipo1] do
    if (xv1<=arr_volt[tipo1,i1]) then
    begin
      p1:=i1;
      break;
    end;

  if (p1=0) then p1:=arr_npto[tipo1];       // ponto após o ultio da tabela

  ad1:= arr_volt[tipo1,p1-1];
  ad2:= arr_volt[tipo1,p1];     
  ra1:= (arr_temp[tipo1,p1]-arr_temp[tipo1,p1-1])/(ad2-ad1); // k
  ra1:=arr_temp[tipo1,p1-1] + (xv1 - ad1)*ra1;

{
  x2:= x1*x1;
  x3:= x2*x1;
  case tipo1 of
    0:ra1:=           - 7e-6   *x2 + 0.3225 *x1 - 1;  // termopar tipo J
    1:ra1:=           - 2e-6   *x2 + 0.4171 *x1 - 1;  // termopar tipo K
    2:ra1:=( 5e-7)*x3 - 0.0013 *x2 + 2.2346 *x1;      // termopar tipo R
    3:ra1:=( 2e-6)*x3 - 0.0022 *x2 + 2.4802 *x1;      // termopar tipo S
    4:ra1:=           - 7e-5   *x2 + 0.409  *x1;      // termopar tipo T
  end;

  if (ra1<-32000) and (ra1>32000) then ra1:=0;                           }

  ra1:= round(ra1*10)/10;
  conv_volt_temper_real:=ra1;
end;

//*********************************************************************
//*********************************************************************
//  ok para novo comando
//
//  rck: 0..3; md1:0..7; cn1:0..15;
//
function  Ler_Valor(rck,md1,cn1:integer):single;    // retorna em Volts/10
var cmd1:buff_cmd_type;
    j1:integer;
  auxi:^smallint;
  auxw:word;
begin
  Ler_Valor:=0;
  if (not DriverUSB_ok) or (rck>3) or (md1>7) then exit;


  fillChar(cmd1,sizeof(cmd1),0);

  cmd1[0]:=ord('C');
  cmd1[1]:=ord('V');
  cmd1[2]:=md1;         // modulo
  cmd1[3]:=cn1;         // canal

  j1:=4;
  if Enviar_Comando_USB(rck,2,j1,cmd1)=0 then
  begin
    auxi:=@auxw;
    auxw:= (cmd1[0] shl 8) + cmd1[1];
    Ler_Valor:=auxi^/32768;
  end;
end;

//*********************************************************************
//*********************************************************************
//  ok para novo comando
//
//  rck: 0..3; md1:0..7; cn1:0..15;
//
function  Ler_Picos(rck,md1,cn1:integer; var mn1,mx1:single):boolean;  // retorna em Volts
var cmd1:buff_cmd_type;
    auxi:^smallint;
    auxw:word;
    i1:integer;
begin
  Ler_Picos:=false;
  mn1:=0;   mx1:=0;
  if (not DriverUSB_ok) or (rck>3) or (md1>7) then exit;

  fillChar(cmd1,sizeof(cmd1),0);

  cmd1[0]:=ord('G');
  cmd1[1]:=ord('R');
  cmd1[2]:=ord('P');
  cmd1[3]:=md1 div 2;         // modulo
  cmd1[4]:=cn1;         // canal

  i1:=5;
  if Enviar_Comando_USB(rck,2,i1,cmd1)=0 then
  begin
    auxi:=@auxw;
    auxw:= (cmd1[2*cn1] shl 8) + cmd1[2*cn1+1];          mn1:=auxi^/32768;
    auxw:= (cmd1[16+2*cn1] shl 8) + cmd1[16+2*cn1+1];    mx1:=auxi^/32768;
    Ler_Picos:=true;
  end;
end;

//*******************************************************************************************************************
//*******************************************************************************************************************

//******************************************************************************
//
procedure zerar_posicao_buffer;
var i1:integer;
begin
  if (not DriverUSB_OK)then exit;

  AD_Save:=1;
  AD_nBuff:=1;
  Last_Buff_AD:=1;
  Last_Pto_AD:=0;
  pos_data_in_byte:=0;
  First_buffer:=true;
  Pontos_Transferidos:=0;
  Last_pontos:=0;
  Satura_pontos:=0;

  Last_Ponto_pos:=0;
  bytes_pt:=0;
  total_bytes_pt:=1;

  tot_packet_ad:=0;

  Last_Pto_AD:=0;

  for i1:=1 to TOTAL_BUFFERS_AD do fillchar(AD_Buffer[i1]^, sizeof(AD_Buffer[i1]^),0); // 10*i1);
end;

//*********************************************************************
// programa a seq. de aquisicao
procedure preparar_sequencia_aquisicao(var f_amost:single; npt:longint);
var
  rc1,m1,c1,i1,i2,auxl1,n1:integer;
  r1:extended;
  cmd1:buff_cmd_type;

begin
  TesteTerminado:= false;

  if SemRack then exit;

  zerar_posicao_buffer;

  for i1:=1 to 128 do seq_aq_ad[i1]:=i1;

  total_canais_ativos:=0;
  for i1:=1 to MAX_CANAIS_AD do
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        inc(total_canais_ativos);
        seq_aq_ad[conf_system^.canais_ad[i1].seq_ad]:=i1;
      end;
    end;

  if (total_canais_ativos>0) and (total_canais_ativos<129) then
  begin
    total_bytes_pt:=2*total_canais_ativos;

    fillchar(cmd1,sizeof(cmd1),0);
    cmd1[0]:=ord('T'); cmd1[1]:=ord('P'); cmd1[2]:=total_canais_ativos-1;

    if (f_amost*total_canais_ativos)>MAX_FREQ_AMOSTRAGEM then f_amost:=MAX_FREQ_AMOSTRAGEM/total_canais_ativos;
    if f_amost<MIN_FREQ_AMOSTRAGEM then f_amost:=MIN_FREQ_AMOSTRAGEM;
    dt_teste:=1/f_amost;

    n1:=round(f_amost*10);

    cmd1[3]:=(n1 and $ff000000) shr 24;
    cmd1[4]:=(n1 and $00ff0000) shr 16;
    cmd1[5]:=(n1 and $0000ff00) shr  8;
    cmd1[6]:=(n1 and $000000ff);

    r1:=diskfree(0);
    if r1>2000000000 then r1:=2000000000;     // limito em 2 gigabytes o tamanho do arquivo por restrição no size do inteiro
    auxl1 := trunc(0.8*r1);                   // deixo uma folga de 20 % 
    auxl1 := auxl1 div (2*total_canais_ativos) ;
    auxl1:=auxl1 div 1024;
    if auxl1>900000 then auxl1:=900000;
    n1:=auxl1*1024;

    if npt=0 then npt:=n1 { teste sem duracao definida - limito pelo esp. em disco }
    else
    begin
      if npt>n1 then npt:=n1;
    end;

    r1:=(npt+1); // *f_amost;
    if r1<810000000 then total_pontos_aquisicao:=trunc(r1)
    else total_pontos_aquisicao:=810000000;


(****** original João: estava dando Range Check error para npt=0 e f_amost=2000
    if npt<81000000 then total_pontos_aquisicao:=trunc((npt+1)*f_amost)
    else total_pontos_aquisicao:=81000000;*)

    n1:=total_pontos_aquisicao+1000;
    cmd1[7]:=(n1 and $ff000000) shr 24;
    cmd1[8]:=(n1 and $00ff0000) shr 16;
    cmd1[9]:=(n1 and $0000ff00) shr  8;
    cmd1[10]:=(n1 and $000000ff);

    cmd1[11]:=0;  // configurar trigger externo, borda ascend, beep... ainda não definidos

//    zerar_posicao_buffer;     //   limpa ptos que possam estar na FIFO pendentes
    auxl1:=11;

    for i1:=1 to total_canais_ativos do
    begin
      i2:=seq_aq_ad[i1];

      rc1:=conf_system^.canais_ad[i2].rack1-1;
      m1:=conf_system^.canais_ad[i2].modulo1-1;
      c1:=conf_system^.canais_ad[i2].canal_1-1;

      cmd1[auxl1+i1]:=m1*16+c1;
    end;

    i1:=total_canais_ativos+auxl1+1;
    if Enviar_Comando_USB(0,1,i1,cmd1)<>0 then total_canais_ativos:=0;
  end;
end;

//******************************************************************************
//
function  Iniciar_aquisicao(f_amost:single; npt:longint):boolean;
var l1:integer;
    cmd1:buff_cmd_type;
    n1:integer;
    bool1:boolean;
    bt1:byte;

    act_npt:integer;

begin
  iniciar_aquisicao:=false;
  TesteTerminado:=false;
  
  if SemRack then exit;

  Terminar_aquisicao(true);
  bool1:=false;

//  if bool1 then abortar_USB;

  preparar_sequencia_aquisicao(f_amost,npt);
  if total_canais_ativos=0 then exit;

// acertando o tamanho do pacote em funcao da taxa de amostragem
  l1:= round(f_amost*total_canais_ativos);
 l1:= acertar_packet_size(l1);

  ind_ad_in:=0;
  ind_pk_in:=0;
  Novo_Teste:=true;
  Erro_AD_USB:=0;
  testeRodando:=true;
  sleep(50);

  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('T'); cmd1[1]:=ord('S');
  bt1:=(l1 and $0000ff00) shr  8;     cmd1[2]:=bt1;
  bt1:=(l1 and $000000ff);            cmd1[3]:=bt1;

  n1:=4;
  l1:=Enviar_Comando_USB(0,1,n1,cmd1);

  if l1=0 then
  begin

    l1:=Ler_Status_aquisicao(act_npt);
    TesteRodando:=(l1 and $01=1);
    Iniciar_aquisicao:=TesteRodando;
  end;

end;

//******************************************************************************
//
procedure Terminar_aquisicao(zerar:boolean);
var cmd1:buff_cmd_type;
    n1:integer;
begin
  TesteTerminado:=true;

  n1:=1;
  repeat
    inc(n1);
    sleep(10);
  until (n1>10) or (not TesteRodando);

  if not TesteRodando then TesteRodando:= false;

  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('T'); cmd1[1]:=ord('A');  n1:=2;
  Enviar_Comando_USB(0,1,n1,cmd1);

  if Zerar then zerar_posicao_buffer;

  TesteRodando:=false;


{  bytes_pt:=0;
  total_bytes_pt:=1;
  Pontos_Transferidos:=0;    }
end;

//******************************************************************************
function  Ler_Status_aquisicao(var npt:integer):byte;
var cmd1:buff_cmd_type;
    n1:integer;
    n2:cardinal;
begin
  Ler_Status_aquisicao:=0;
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('T'); cmd1[1]:=ord('I');  n1:=2;
  if Enviar_Comando_USB(0,2,n1,cmd1)=0 then
  begin
    Ler_Status_aquisicao:=cmd1[0];

    n2:=(cmd1[1] shl 24) + (cmd1[2] shl 16) + (cmd1[3] shl 8) + cmd1[4];

    if n2>2147483647 then n2:=2147483647;
    npt:=n2;

  end;
end;


//****************************************************************************
//
procedure get_buffer_pt(var npt:integer; vet1:ptr_vetor_dados_int; cn_trg:integer;fs1:single);
var np1,ipt, bf0,bf1,bf2, max_pt, svb,svp, n1,i1,i2:integer;
    pos_atual:integer;

    a1,a2:integer;

    svi:integer;
begin
  if (not TesteRodando) or (total_bytes_pt=0) then exit;

  np1:=npt;
  max_pt:= SIZE_BUFF_AD div total_canais_ativos;      // pontos por canal

  // Salvo a posicao atual pois pode mudar durante plotagem
  bf0:=AD_nBuff;
  pos_atual:=(((pos_data_in_byte-3*total_bytes_pt) div total_bytes_pt) * total_canais_ativos);   // amostras, nao bytes
  if (pos_atual<0) then
  begin
    if First_Buffer then pos_atual:=0
    else
    begin
      dec(bf0); if bf0<1 then bf0:= TOTAL_BUFFERS_AD;
      pos_atual:=(max_pt*total_canais_ativos) + pos_atual;
    end;
  end;

  if npt=0 then // janela do grafico grande; parto do ultimo ponto
  begin
    ipt:=Last_Pto_AD;
    bf1:=Last_Buff_AD;
    if ipt>=((max_pt-1)*total_canais_ativos) then
    begin
      i1:=0;
      bf2:=bf1+1; if bf2>TOTAL_BUFFERS_AD then bf2:=1;
    end
    else begin i1:=ipt; bf2:=bf1;end;

    i1:=i1+total_canais_ativos;
    if (bf2=bf0) and (i1>= pos_atual) then exit; // só deixo continuar quando tenho mais de 1 ponto valido dede ultima interrupcao

    npt:= max_pt; // coloco no máximo pois aborto se cheguei no limite

    a1:=bf0*SIZE_BUFF_AD +pos_atual;
    a2:=last_buff_ad*SIZE_BUFF_AD + ipt;

    if ((a1-a2)<200) and ((a1-a2)>0) then npt:=(a1-a2) div 4;
  end
  else
  begin   // checar e levantar o ponto de trigger se desejado

    bf1:=bf0;                                        // com trigger ou sem, parto desta posicao. Sem Trigger mostro os ultimos pontos
    ipt:=pos_atual-round(1.5*npt)*total_canais_ativos;       // Com Trigger, Parto da posicao voltando no tempo para achar a ultima janela triggada
    svp:=ipt;    
    if ipt<0 then
    begin
      if first_buffer then ipt:=0
      else
      begin
        repeat
          ipt:= (max_pt*total_canais_ativos) + ipt;
          dec(bf1);   if bf1<1 then bf1:= TOTAL_BUFFERS_AD;
        until (ipt>=0)
      end;
    end;

    svb:=bf1;  svp:=ipt;  // se nao achar o trigger ja tenho os pontos calculados

{    with conf_system^.teste[TesteAtual].grafico do
    begin
      if axes_xty[ngraf].trg_actv and (fs1>1e-7) then  // com trigger
      begin
        val0:= round(axes_xty[ngraf].trg_level/fs1);           // Nivel para trigger. fs1 ja leva em conta o valor de 32768
        val1:= AD_Buffer[bf1]^[ipt+cn_trg];       // valor atual em inteiros de 16 its
        subindo:=(axes_xty[ngraf].trg_tipo = 1); // (val1<val0);
        nivel_ok:=false;

        n1:=0;
        first:=true;
        trg_i:=0;

        repeat
          val1:=AD_Buffer[bf1]^[ipt+cn_trg];     // em inteiros de 16 its

          if (subindo and (val1<val0)) or ((not subindo) and (val1>val0)) then nivel_ok:=true;

          if nivel_ok then // se estou do lado certo do nivel de trigger vou procura-lo
          begin
            if subindo then
            begin
              if (val1 > ( val0 + 256 )) then inc(trg_i) else trg_i:=0;  // estabeleco uma tolerancia de 8 bits
            end
            else if (val1 < (val0 - 256)) then inc(trg_i) else trg_i:=0;               // estabeleco uma tolerancia de 8 bits

            if first and (trg_i>0) then trg_i:=0 else first:=false;
          end;

          ipt:=ipt - total_canais_ativos;
          if ipt<0 then
          begin
            ipt:= (max_pt-1)*total_canais_ativos;
            dec(bf1);   if bf1<1 then bf1:= TOTAL_BUFFERS_AD;
          end;

          inc(n1);
        until (trg_i>10) or (n1>npt);

        if trg_i>10 then  // achei uma transicao. Vou voltar ate ao primeiro ponto apos
        begin
          subindo:=not subindo;  // nao precisaria. Faco para tornar legivel o procedimento
          trg_ok:=false;
          n1:=0;
          repeat
            if (bf1<1) or (bf1>8) or ((ipt+cn_trg)>32768) or ((ipt+cn_trg)<1) then
            begin
              beep;
            end
            else
              val1:=AD_Buffer[bf1]^[ipt+cn_trg];     // em inteiros de 16 its

            if subindo then trg_ok := val1>val0 else trg_ok:= val1<val0;

            if not trg_ok then
            begin
              ipt:=ipt + total_canais_ativos;
              if (ipt>=SIZE_BUFF_AD) then
              begin
                ipt:= 0;
                inc(bf1);   if bf1>TOTAL_BUFFERS_AD then bf1:=1;
              end;
              inc(n1);
            end;
          until trg_ok or (n1>npt);
          if trg_ok then ipt:=ipt-total_canais_ativos;
        end;

        if not trg_ok then begin bf1:=svb; ipt:=svp; end;
      end;
    end;

    }
    if npt*total_canais_ativos>SIZE_BUFF_AD then npt:= max_pt;
  end;

  n1:=0;
  fillchar(vet1^,sizeof(vet1^),0);
  svi:=ipt;

  for i1:=1 to npt do
  begin
    if ipt>((max_pt-1)*total_canais_ativos) then
    begin
      ipt:=0;
      inc(bf1); if bf1>TOTAL_BUFFERS_AD then bf1:=1;
    end;
    for i2:=1 to total_canais_ativos do
    begin
      inc(n1);
      if (n1>32768) or (bf1>8) or((ipt+i2)>32768) or ((ipt+i2)<1) then
      begin
        beep;
      end
      else vet1^[n1]:=AD_Buffer[bf1]^[ipt+i2];
    end;
    ipt:=ipt+total_canais_ativos;
    if (bf1=bf0) and (ipt>= pos_atual) then
    begin
      if n1=1 then
      begin
//        beep;
      end;
      break;
    end;
  end;
  npt:=n1 div total_canais_ativos;

  if npt>0 then
  begin
    Last_Buff_AD:=bf1;
    Last_Pto_AD:=ipt - total_canais_ativos;
  end;

//  Last_Pto_AD:=ipt - total_canais_ativos;
end;


//*** EDU *************
function Status_aquisicao_Rodando(stat1:byte; var npt:integer):boolean;
var
  st1:byte;
begin
  st1:=ler_Status_aquisicao(npt);

  case stat1 of
    0:Status_aquisicao_Rodando:=((st1 and $01)=1);   // RUN (1) / STOP (0)
    1:Status_aquisicao_Rodando:=((st1 and $02)=1);   // AD configurado (1)
    2:Status_aquisicao_Rodando:=((st1 and $04)=1);   // Buffer Overrun (1)
    3:Status_aquisicao_Rodando:=((st1 and $08)=1);   // DT Overrun (1)
    4:Status_aquisicao_Rodando:=((st1 and $10)=1);   // Sample Bit
    5:Status_aquisicao_Rodando:=((st1 and $20)=1);   // Varr Bit
    else Status_aquisicao_Rodando:=false;
  end;
end;




//*********************************************************************
//*********************************************************************

procedure Ler_Configuracao_Rack;                                  //   PID  Mux16 st9000
//                                      DC  AC  Temp  FV  Pot12  PID  Mux  Bco
//const max_cn:array[1..10] of byte = ( 4,  4,   12,  4,    12,   8,  10,   2,  16,  16);
const val_tp:array[1..10] of byte =   ( 1,  2,    3,  5,     4,   6,   7,   8,   9,  10);

var i0,i1,i2,i3:integer;
    chn1,tp1:integer;
    s1:string;

begin
  SemRack:=true;

  if Em_desenvolvimento then
  begin
    chn1:=0;
    for i1:=1 to 10 do
    begin
      tp1:=i1;
      i2:=i1;     if i2>7 then i2:=i2-8;
      for i3:=1 to Total_Modulo[tp1] do
      begin
        conf_system^.canais_ad[i3+chn1].canal.tipo_modulo:= val_tp[tp1];
        conf_system^.canais_ad[i3+chn1].Rack1:=   1;
        conf_system^.canais_ad[i3+chn1].modulo1:= i2+1;
        conf_system^.canais_ad[i3+chn1].canal_1:= i3;
      end;
      chn1:=chn1+Total_Modulo[tp1];
    end;
    Total_Canais_Detectados:=chn1;
  end;

  if (not DriverUSB_ok) then exit;

  TotalRacks_ST7000:=0;
  chn1:=0;

  for i1:=1 to MAX_CANAIS_AD_ATIVOS do conf_system^.canais_ad[i1].canal.tipo_modulo:=0;

  if ler_registro_Racks(true) then
  begin
    for i0:= 1 to TotalRacks_ST7000 do
    begin
      i1:=Rack_ASS[i0]-1;
      if Rack_ASS[i0]=1 then
      begin
        s1:='';
        for i2:=1 to 6 do s1:=s1+upcase(cpu_e2p[0].aplic[i2-1]);
        RealTime_Rainflow:=(s1='ST5100');
      end;

      for i2:=0 to 7 do
      begin
        if not (cpu_e2p[i1].tipo[i2] in [0,255]) then
        begin
          tp1:=cpu_e2p[i1].tipo[i2];
          if tp1 in [1..10] then
          begin
            if (tp1=7) then
            begin
              if mod_e2p[i1,i2].nchn=16 then tp1:=9;    // para testes *************** tp1:=9;
            end;

            if tp1=10 then tp1:=2;

            if (chn1+Total_Modulo[tp1])<=MAX_CANAIS_AD_ATIVOS then
            begin
              for i3:=1 to Total_Modulo[tp1] do
              begin
                conf_system^.canais_ad[i3+chn1].canal.tipo_modulo:= val_tp[tp1];
                conf_system^.canais_ad[i3+chn1].Rack1:=   i1+1;
                conf_system^.canais_ad[i3+chn1].modulo1:= i2+1;
                conf_system^.canais_ad[i3+chn1].canal_1:= i3;

                if tp1=10 then
                begin
                  conf_system^.canais_ad[i3+chn1].canal.Nome:=channel_type[tp1];
                  conf_system^.canais_ad[i3+chn1].canal.unid:='Volts';
                  conf_system^.canais_ad[i3+chn1].canal.mnemo:=channel_type[tp1];
                  conf_system^.Canais_AD[i3+chn1].canal.escala_v10:=10;
                end;
              end;
              chn1:=chn1+Total_Modulo[tp1];
            end;
          end;
        end;
      end;
    end;
  end;
  SemRack := (TotalRacks_ST7000=0);

  Total_Canais_Detectados:=chn1;

  if chn1>0 then
  begin
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
      if conf_system^.canais_ad[i1].canal.tipo_modulo=0 then conf_system^.canais_ad[i1].ativo:= false;
  end;
end;

//*********************************************************************
//*********************************************************************
//
function  Ler_Ultimo_Ponto_Volts(var  dat1:data_arr):boolean;
var i1,i2,i3,lastp,lastb:integer;

  r1:single;

begin
  Ler_Ultimo_Ponto_Volts:=false;

  fillchar(dat1,sizeof(dat1),0);
  if SemRack then exit;
  if total_canais_ativos=0 then exit;

  Lastb:=AD_nBuff;
  Lastp:=Last_Ponto_Pos-15;
  if Lastp<0 then
  begin
    LastP:= (size_buff div total_canais_ativos) + Lastp;
    Lastb:=Lastb-1;
    if Lastb<1 then
    begin
      if First_Buffer then exit
{      begin
        Lastb:=1;
        Lastp:=0;
      end}
      else Lastb:=TOTAL_BUFFERS_AD;
    end;
  end;

//  UltimoBuff:=EmData1;

  if TesteRodando then
  begin
    lastp:=Lastp*total_canais_ativos +1;
    for i1:=1 to 5 do
    begin
      for i2:=1 to total_canais_ativos do
      begin
        i3:=seq_aq_ad[i2];
        r1:=AD_Buffer[lastb]^[lastp];
        inc(lastp);
        r1:=r1/32768;
        dat1[i1][i3]:=r1;
      end;

      lastp:=lastp + total_canais_ativos;

      if (lastp+total_canais_ativos) > size_buff then
      begin
        lastp:=1;
        inc(lastb);
        if lastb>TOTAL_BUFFERS_AD then lastb:=1;
      end;
    end;
  end;
  Ler_Ultimo_Ponto_Volts:=true;

end;


//****************************************************************************
//
// retorna em volts
//
//****************************************************************************
function ler_dados(var dat1:single_arr128):boolean;
var  i1,i2,i3:integer;
     r1:single;

begin
  ler_dados:=false;
  fillchar(dat1,sizeof(dat1),0);
  if SemRack then exit;

  if not Iniciar_Aquisicao(300,0) then exit;
  i1:=0;
  repeat
    sleep(1);
    inc(i1);
  until TesteTerminado or (i1>100) or (Pontos_Transferidos >= 11);

  Terminar_Aquisicao(false);
  if (i1<=100) then
  begin
    for i1:=1 to 5 do
    begin
      for i2:=1 to total_canais_ativos do
      begin
        i3:=seq_aq_ad[i2];
        r1:=AD_Buffer[1]^[(i1)*total_canais_ativos + i2];
        r1:=r1/32768;
        dat1[i3]:=dat1[i3]+r1/5;
      end;
    end;
    ler_dados:=true;
  end;
end;






//*******************************************************************************************************************
//*******************************************************************************************************************

//*********************************************************************
//
function Aplicar_Autobalance(rck,md1,cn1:byte; is_glb:boolean):boolean;
var cmd1:buff_cmd_type;
    i1,n1:integer;
begin
  Aplicar_Autobalance:=false;
  if (not Com_Hardware) then exit;

  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('A'); cmd1[1]:=ord('B');   cmd1[2]:=md1; cmd1[3]:=cn1; n1:=4;

  if is_glb then i1:=7 else i1:=5;
  Aplicar_Autobalance:= Enviar_Comando_USB(0,i1,n1,cmd1)=0;

end;


//*********************************************************************
//*********************************************************************
function Aplicar_Calibracao_ST7000(rck,md1,cn1:byte; ativar,send1:boolean):boolean;
var cmd1:buff_cmd_type;
    n1:integer;
    reg7001:^arr_7001;
begin
  Aplicar_Calibracao_ST7000:=false;
  if (not Com_Hardware) or (cn1>4) or (cn1<1) then exit;

  if send1 then
  begin
    fillchar(cmd1,sizeof(cmd1),0);
    cmd1[0]:=ord('C');
    if ativar then cmd1[1]:=ord('+') else cmd1[1]:=ord('-');
    cmd1[2]:=md1; cmd1[3]:=cn1; n1:=4;

    Aplicar_Calibracao_ST7000:= Enviar_Comando_USB(0,1,n1,cmd1)=0;
  end
  else Aplicar_calibracao_ST7000:=true;

  reg7001:=@mod_e2p[rck-1,md1-1].c;       // vou atualizar o registro em memoria
  with reg7001^[cn1-1] do
  begin
    if ativar then reg5 := reg5 and $f7  { liga }
    else reg5 := reg5 or $08;  { desliga }
  end;
  mod_e2p[rck-1,md1-1].cks:=calc_cks(@mod_e2p[rck-1,md1-1].tipo,255);
end;

//*********************************************************************
//*********************************************************************
function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;
var cmd1:buff_cmd_type;
    n1:integer;
begin
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('R');
  if rem1 then cmd1[1]:=ord('+') else cmd1[1]:=ord('-');  n1:=2;

  Rack_Remoto_Local:= Enviar_Comando_USB(0,1,n1,cmd1)=0;
end;

//*********************************************************************
//*********************************************************************
function  Acionar_Global(rck:byte; Glb1:boolean):boolean;
var cmd1:buff_cmd_type;
    n1:integer;
    bool1:boolean;
begin
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('G');
  if Glb1 then cmd1[1]:=ord('+') else cmd1[1]:=ord('-');  n1:=2;
  bool1:=Enviar_Comando_USB(0,1,n1,cmd1)=0;
  if bool1 then Global_Aplicado:=Glb1;
  Acionar_Global:=bool1;
end;


//*******************************************************************************************************************
//*******************************************************************************************************************

//*********************************************************************
//*********************************************************************

function checa_escala_util_dc(can1:byte):boolean;
var {ganho1,ganho2,}r1,r2:single;
    err1:byte;
begin
  checa_escala_util_dc:=false;
  err1:=0;
  with conf_system^.canais_ad[can1].canal do
  begin
    if not conf_system^.canais_ad[can1].ativo or (tipo_modulo<>1) then exit;

    if ((bridge in [0..3]) and (excitacao>4)) or
       ((gage_gain=4) and (excitacao>6)) then excitacao:=1;

    if gage_factor0<0.1 then gage_factor0:=0.1;
    
    case bridge of
      0:begin
          if escala_v10>f_escala_total then escala_v10:=f_escala_total;

          if sensib=0 then sensib:=1;
            r1:=(sensib*0.001)*excitacao_dc[excitacao]*escala_v10/f_escala_Total;

            if r1>10 then err1:=4
            else if r1>=1 then gage_gain:=1
            else if r1>=0.1 then gage_gain:=2
            else if r1>=0.01 then gage_gain:=3
            else gage_gain:=4;

            r1:=r1*ganho_dc1[gage_gain];

            if r1<0.001 then err1:=5 else r2:=1/r1;

            if r2<=1 then ganho1:=round(4000*r2) else err1:=6;

        end;
      1,2,3:
        begin
          if (rgage<100) or (rgage>400) then rgage:=120;
          r1:=4*10/(excitacao_dc[excitacao]*gage_factor0*escala_v10*1e-6);

          r1:=r1/c_bridge[bridge];

          if r1>10000 then err1:=3
          else if r1>=1000 then gage_gain:=4
          else if r1>=100  then gage_gain:=3
          else if r1>=10   then gage_gain:=2
          else gage_gain:=1;

          if err1=0 then
          begin
            r2:=r1/ganho_dc1[gage_gain];
            if r2<=10 then ganho1:=round(400*r2)
            else err1:=5;
          end;
          f_escala_total:=escala_v10;
        end;
      4:begin
          if un_sens0=0 then
          begin
            if sensib>9999 then sensib:=9999;
            r1:=sensib;
          end
          else
          begin
            if sensib>99 then sensib:=99;
            r1:=1/sensib;
          end;
          f_escala_total:=10*r1;
          r1:=(f_escala_total/escala_v10);

          if r1>10000 then err1:=3
          else if r1>=1000 then gage_gain:=4
          else if r1>=100  then gage_gain:=3
          else if r1>=10   then gage_gain:=2
          else gage_gain:=1;

          if err1=0 then
          begin
            r2:=r1/ganho_dc1[gage_gain];

            if r2<=10 then ganho1:=round(400*r2)
            else err1:=5;
          end;
        end;
    end;

    if err1>0 then
    begin
      gage_gain:=4;
      ganho1:=4000;

      case bridge of
        0:begin
            escala_v10:=(0.001*f_escala_total)/((sensib*0.001)*excitacao_dc[excitacao]);
            escala_v10:=trunc(escala_v10*10000+1)/10000;
          end;
        1..3:begin
               escala_v10:=trunc(4*10/(c_bridge[bridge]*
                     excitacao_dc[excitacao]*gage_factor0*1e-6*10000))+1;
               f_escala_total:=escala_v10;
             end;
        4:begin
            if un_sens0=0 then r1:=sensib else r1:=1/sensib;
            f_escala_total:=10*r1;
            if f_escala_total<0.01 then
            begin
              f_escala_total:=0.01;
              if un_sens0=0 then sensib:=f_escala_total/10 else sensib:=f_escala_total*10;
            end;

            if f_escala_total>99999 then
            begin
              f_escala_total:=99999;
              if un_sens0=0 then sensib:=f_escala_total/10 else sensib:=f_escala_total*10;
            end;
            escala_v10:=f_escala_total;
          end;
      end;
      conf_system^.canais_ad[can1].disp_lim[1]:=escala_v10*conv_factor;
      conf_system^.canais_ad[can1].disp_lim[2]:=-escala_v10*conv_factor;

    end;
    r1:=(ganho1/400)*ganho_dc1[gage_gain]; { ganho total }
  end;

  checa_escala_util_dc:=(err1>0);
end;

//*********************************************************************
//*********************************************************************


function checa_escala_util_AC(can1:byte):boolean;
var {ganho1,ganho2,}r1,r2,r3:single;
    err1:byte;
begin
  err1:=0;
  with conf_system^.canais_ad[can1].canal do
  begin
    if escala_v10>f_escala_total then escala_v10:=f_escala_total;

    if sensib<100 then
    begin
      if sensib<10 then sensib:=10;
      r1:=100/sensib;
      gage_gain:=2;
    end
    else
    begin
      r1:=1000/sensib;
      gage_gain:=1;
    end;

    r2:= (f_escala_total/escala_v10) * r1;
    r3:=r2;
    if r2>10 then r2:=10
    else if r2<1 then r2:=1;

    if abs(r2-r3)>1e-4 then escala_v10:=f_escala_total/r2*r1;

    ganho1:=round(400*r2);
    r1:=(ganho1/400)*ganho_dc1[gage_gain]; { ganho total }
  end;
  checa_escala_util_AC:=(err1>0);
end;


//******************************************************************************
//******************************************************************************
//
function checa_escala_util(can1:byte):boolean;
begin
  with conf_system^.canais_ad[can1] do
  begin
    if ativo then
    begin
      case canal.tipo_modulo of
        1:checa_escala_util_DC(can1);
        2:checa_escala_util_AC(can1);
        5:begin
//            canal.f_escala_total:=2000;
//            if canal.escala_v10>canal.f_escala_total then canal.escala_v10:=canal.f_escala_total;
//            if canal.escala_v10<200 then canal.escala_v10:=200;

            if canal.escala_v10>canal.f_escala_total then canal.escala_v10:=canal.f_escala_total;
            if canal.escala_v10<canal.f_escala_total/10 then canal.escala_v10:=canal.f_escala_total/10;

            canal.gage_gain:=1;
            canal.ganho1:=round(400*canal.f_escala_total/canal.escala_v10);
          end;
      end;
    end;
  end;
  checa_escala_util:=true;
end;


//*********************************************************************
//*********************************************************************
//
function configurar_canal(can1:byte; prog1:boolean):boolean;
var
  i1,n1:integer;
  rk1,m1,c1:integer;
  bt1:byte;
  reg7001:^arr_7001;
  reg7031:^arr_7031;
  r1:single;

begin
  configurar_canal:=false;
//  if SemRack then exit;

  with conf_system^.canais_ad[can1] do
  begin
    rk1:=rack1;
    m1:=modulo1;
    c1:=canal_1;
    if rk1<=MAX_RACKS_POSSIVEIS then
    begin
      if ((m1>0) and (c1>0)) and (ativo) and (canal.tipo_modulo>0) and (canal.tipo_modulo<255) then
      begin
        checa_escala_util(can1);

        if SemRack then exit;

        case canal.tipo_modulo of
        1,2:begin { DC e AC }
              reg7001:=@mod_e2p[rk1-1,m1-1].c;

              with reg7001^[c1-1] do
              begin
                n1:=length(canal.mnemo); if n1>8 then n1:=8;
                for i1:=1 to 8 do
                  if i1<=n1 then name0[i1-1]:=canal.mnemo[i1] else name0[i1-1]:=' ';

                fscale:= canal.escala_v10;
                
                n1:=length(canal.unid); if n1>4 then n1:=4;
                for i1:=1 to 4 do
                  if i1<=n1 then unid0[i1-1]:=canal.unid[i1] else unid0[i1-1]:=' ';

                { seta d/a de ganho }
                lo_gain:=lo(canal.ganho1);
                hi_gain:=hi(canal.ganho1);

								{ seta d/a de zero }
								lo_zero:=lo(canal.zero1);
								hi_zero:=hi(canal.zero1);

                if canal.f_corte>4 then canal.f_corte:=0;
                case canal.f_corte of
                  0:bt1:=0;
                  else bt1:=canal.f_corte+3;
                end;
                fil_cfg:=bt1;

                if canal.excitacao>0 then
                begin
                  if canal.excitacao<5 then bt1:=canal.excitacao-1
                  else bt1:=canal.excitacao-5;
                end
                else bt1:=0;

                reg4:= ((reg4 and $f3) or (bt1 shl 2));

                if canal.gage_gain>0 then bt1:=canal.gage_gain-1 else bt1:=0;
                reg4:=((reg4 and $fc) or bt1);

                if canal.excitacao<5 then reg5:=reg5 and $FB else reg5:=reg5 or $04;

                if (calib_ativa>0) then reg5 := reg5 and $f7  // liga calibracao
                else reg5 := reg5 or $08;            // desliga calibracao

                if bloq_remoto then blk_glob:=1 else blk_glob:=0;

                rgage:=canal.tp_gage;

                case canal.bridge of
                  0:begin
                      bridge:=0;
                      sens_gf := canal.sensib;
                    end;
                  1:begin
                      bridge:=4;
                      sens_gf := canal.gage_factor0;
                    end;
                  2:begin
                      bridge:=2;
                      sens_gf := canal.gage_factor0;
                    end;
                  3:begin
                      bridge:=1;
                      sens_gf := canal.gage_factor0;
                    end;
                  4:begin
                      bridge:=3;
                      if canal.un_sens0=0 then r1:=canal.sensib else r1:=1/canal.sensib;
                      sens_gf:=r1;
                    end;
                end;
              end;
            end;
         3 :begin        { temp }
             reg7031:=@mod_e2p[rk1-1,m1-1].c;
             with reg7031^[c1-1] do
             begin
               case canal.tp_termopar of
                 0  :cfg1:=cfg1 and $FC;
                 1,4:cfg1:=(cfg1 and $FC) or 1;
                 2,3:cfg1:=(cfg1 and $FC) or 2;
                 else cfg1:=(cfg1 and $FC) or 3;
               end;
               cfg1 := cfg1 and $FB;
             end;
           end;
          4,7:begin { nao faco nada Pot e Mux }
                reg7031:=@mod_e2p[rk1-1,m1-1].c;
                with reg7031^[c1-1] do
                begin
                  cfg1 := cfg1 and $FB;
                end;
              end;
          5:begin { FV }
              reg7001:=@mod_e2p[rk1-1,m1-1].c;

              with reg7001^[c1-1] do
              begin
                { seta d/a de ganho }
                lo_gain:=lo(canal.ganho1);
                hi_gain:=hi(canal.ganho1);

								{ seta d/a de zero }
								lo_zero:=lo(canal.zero1);
								hi_zero:=hi(canal.zero1);

                if canal.f_corte>4 then canal.f_corte:=0;
                case canal.f_corte of
                  0:bt1:=0;
                  else bt1:=canal.f_corte+3;
                end;
                fil_cfg:=bt1;
              end;
            end;
          6:begin { PID }
            end;
          10:;    // DA 1 canal
          9,15:begin  // mux16 e st9000
                 reg7031:=@mod_e2p[rk1-1,m1-1].c;
                 if c1<13 then
                 begin
                   with reg7031^[c1-1] do
                   begin
                     cfg1 := cfg1 and $FB;
                   end;
                 end;
               end;
         end;

        { passa pro modulo a nova config, sem gravar na e2p }
        mod_e2p[rk1-1,m1-1].cks:=calc_cks(@mod_e2p[rk1-1,m1-1].tipo,255);

        if prog1 then
        begin
          if not wr_reg_cfg(rk1-1,m1-1) then exit;
        end;
      end
      else
      begin  { por enquanto apago aqui os leds dos canais de temp. inativos }
        if ((m1>0) and (c1>0) and (c1<13)) then      { paralela }
        begin
          case canal.tipo_modulo of
            1,2:begin { DC e AC }
                reg7001:=@mod_e2p[rk1-1,m1-1].c;
                with reg7001^[c1-1] do
                begin
                  lo_gain:=0;
                  hi_gain:=0;

                  reg4:= (reg4 and $f3);
                  reg4:= (reg4 and $fc);
                  reg5:=reg5 or $f0;
                end;
              end;
             3,4,7:begin       { temp pot e mux }
                     reg7031:=@mod_e2p[rk1-1,m1-1].c;
                     reg7031^[c1-1].cfg1:=reg7031^[c1-1].cfg1 or $4;
                   end;
             6:; { PID }
             5:begin { FV }
                reg7001:=@mod_e2p[rk1-1,m1-1].c;
                with reg7001^[c1-1] do
                begin
                  lo_gain:=0;
                  hi_gain:=0;

                  reg4:= (reg4 and $f3);
                  reg4:= (reg4 and $fc);
                  reg5:=reg5 or $f0;
                end;
              end;
             9,15:if c1<13 then
                  begin       { mux16 e ST9000  }
                    reg7031:=@mod_e2p[rk1-1,m1-1].c;
                    reg7031^[c1-1].cfg1:=reg7031^[c1-1].cfg1 or $4;
                  end;

          end;

          { passa pro modulo a nova config, sem gravar na e2p }

          mod_e2p[rk1-1,m1-1].cks:=calc_cks(@mod_e2p[rk1-1,m1-1].tipo,255);

          if prog1 then
            if not wr_reg_cfg(rk1-1,m1-1) then exit;
        end;
      end;
    end;
  end;

  configurar_canal:=true;
end;


//*********************************************************************
//*********************************************************************
//
function configurar_canais_rack:boolean;
var
  i0,i1:integer;

begin
  configurar_canais_rack:=false;

  if SemRack then exit;

  for i1:=1 to MAX_CANAIS_AD do configurar_canal(i1,false);

  for i0:=1 to TotalRacks_ST7000 do
    for i1:=1 to 8 do
    begin
      if cpu_e2p[Rack_Ass[i0]-1].tipo[i1-1] in [1..9] then
      begin
        mod_e2p[Rack_Ass[i0]-1,i1-1].cks:=calc_cks(@mod_e2p[Rack_Ass[i0]-1,i1-1].tipo,255);
        if not wr_reg_cfg(Rack_Ass[i0]-1,i1-1) then exit;
      end;
    end;
  configurar_canais_rack:=true;
end;

//*******************************************************************************************************************
//*******************************************************************************************************************
//
procedure ler_zero_Canal(cn1:integer);
var
		reg7001:^arr_7001;
begin
	if (cn1<1) or (cn1>MAX_CANAIS_AD) then exit;
	with conf_system^.Canais_AD[cn1] do
	begin
		if not (canal.tipo_modulo in [1,2,5]) then exit;

		rd_e2p_cfg(rack1-1,modulo1-1);
		reg7001:=@mod_e2p[rack1-1,modulo1-1].c;       // vou atualizar o registro em memoria
{$R-}
		with reg7001^[canal_1-1] do
			canal.zero1:= (hi_zero shl 8) + lo_zero;
{$R+}
	end;
end;


//*******************************************************************************************************************
//*******************************************************************************************************************
//
procedure ler_zero_canais_rack;
var i1:integer;
begin
	for i1:=1 to MAX_CANAIS_AD do ler_zero_canal(i1);
end;

//******************************************************************************
//******************************************************************************
//
function programar_parametros_PID(nPID:byte):boolean;
begin
  programar_parametros_PID:=false;




  programar_parametros_PID:=true;
end;



{function  ler_dados_AD_PID(var dat1:single_arr128; var dat2:PID_DataArr):boolean;
begin

end;
}

//******************************************************************************
//*
//*
function int_hex_asc(a:integer):string;
var
aux:longint;
asc:string;
begin
  aux:=(hi(a)div 16);    asc:=asc_table[aux];
  aux:=hi(a)-(aux*16);   asc:=asc+asc_table[aux];
  aux:=(lo(a)div 16);    asc:=asc+asc_table[aux];
  aux:=lo(a)-(aux*16);   asc:=asc+asc_table[aux];
  int_hex_asc:=asc;

end;

//==============================================================================
//
function int_hex_asc_s(a:longint):string;
var
aux:longint;
asc:string;
begin
{R-}
  a:=round((a*0.00015625)/0.0003125);
{R+}
  if a>=0 then asc:='' else begin asc:='-';a:=abs(a);end;
  aux:=(hi(a)div 16);       asc:=asc+asc_table[aux];
  aux:=hi(a)-(aux*16);      asc:=asc+asc_table[aux];
  aux:=(lo(a)div 16);       asc:=asc+asc_table[aux];
  aux:=lo(a)-(aux*16);      asc:=asc+asc_table[aux];

  int_hex_asc_s:=asc;
end;



//*********************************************************************
//*********************************************************************
function Configurar_AD_Digital(tAD: integer; AD_Dig: integer_arr128):boolean;
var cmd1:buff_cmd_type;
    Rck0,bt1:byte;
    i1,n1,md1,cn1:integer;

begin
  configurar_AD_Digital:=false;
  if (not DriverUSB_ok) then exit;
  if (tAD=0) then exit;

  rck0:=0;
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('C'); cmd1[1]:=ord('S');

  cmd1[2]:=tAD;                   n1:=3;
  for i1:=1 to tAD do
  begin
    cn1:= conf_system^.Canais_AD[AD_Dig[i1]].Canal_1-1;
    md1:= conf_system^.Canais_AD[AD_Dig[i1]].Modulo1-1;

    bt1:= md1;
    bt1:= (bt1 shl 4) + cn1;

    cmd1[n1]:=0;    inc(n1);  // byte utilizado no sistema de controle para associar o AD com o PID
    cmd1[n1]:=bt1;  inc(n1);
  end;

  Configurar_AD_Digital := Enviar_Comando_USB(Rck0,2,n1,cmd1)=0;

end;


//*********************************************************************
//*********************************************************************
function Ler_Valores_AD(var tAD: integer; var AD_val: integer_arr128):boolean;
var cmd1:buff_cmd_type;
    Rck0:byte;
    i1,n1:integer;
    auxi:smallint;
begin
  Ler_Valores_AD:=false;
  if (not DriverUSB_ok) then exit;

  rck0:=0;
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('C'); cmd1[1]:=ord('M');  n1:=2;

  if Enviar_Comando_USB(Rck0,2,n1,cmd1)=0 then
  begin
    if cmd1[0]=6 then // comando OK
    begin
      tAD:=cmd1[1];
      fillchar(AD_val,sizeof(ad_val),0);
      for i1:=1 to tAD do
      begin
//        n1:=cmd1[4*(i1-1)+2];
//        n2:=cmd1[4*(i1-1)+3];
  {$R-}
//         auxi:=(cmd1[4*(i1-1)+4]*256 + cmd1[4*(i1-1)+5]);

         auxi:=(cmd1[2*i1]*256 + cmd1[2*i1+1]);
         AD_val[i1]:=auxi;
  {$R+}

      end;
      Ler_Valores_AD:=true;
    end;
  end;
end;


begin
  TotalRacks_ST7000:=0;
  TesteTerminado:=false;
end.



