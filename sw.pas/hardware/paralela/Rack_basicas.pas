unit Rack_basicas;

interface

uses structure;



Const
  MAX_RACKS_POSSIVEIS = 1;

  asc_table: array [0..15] of char=('0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F');

{  tipo_Transdutor : array[0..10] of string[14] =
                                 ('Modulo Vazio  ','DC 4 Canais   ',
                                  'AC 4 Canais   ','Temperatura 12',
                                  'FV 4 Canais   ','Potenc. 12 Can',
                                  'PID Hidraulico','MUX 10 Canais ',
                                  'PID Bc.Motores');}

{  Identific_modulo: array[0..13] of byte =
                        ($ff,$00,$00,$00,$00,$00,$00,$00,$01,$02,$03,$05,$04,$06);}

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
  _VAGO    = 255;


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

  channel_type:array[0..12] of string[12] = (' ','  DC 4 ','  AC 4 ',' Temp ',' Pot. ','  FV 4 ','  PID ','Mux 10','PID Bc','Mux 16','ST9000',' ',' ');
  Total_Modulo:array[0..12] of byte       = ( 0, 4,  4,   12,  4,    12,   8,  10,   2,  16,  16,0,0);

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
  data_arr = array [1..20] of single_arr128;  // ,1..128] of single;

  bptr = ^byte;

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
    v_hw:byte;
    v_sw:byte;
    nserie:array[0..9] of char;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    aplic: array [0..19] of char;
    tipo: array [0..7] of byte;
    ptras: array [0..7] of byte;
    ramsize: byte;
    codfad: byte;
    codfda: byte;
    numrack: byte;
    tem_lcd: byte;
    bklit_on: byte;
    tec_ativo: byte;
    beep_ativo: byte;
    reserv: array [0..192] of byte;
    cks: byte;
  end;

//*********************************************************************
// Estrutura 1 do registro dos modulos AC , DC e FV de 4 canais
//
  type_mod7001_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of char;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of char;
    reservh: array [0..10] of byte;
    hcks: byte;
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
    name0:array[0..7] of char;
    fscale:array[1..4] of byte; {single;}
    unid0:array[0..3] of char;
    filtopo:byte;
    filnpol:byte;
    fcorte:array[0..3] of smallint;
    rcal:longint;
    bridge:byte; { 0-trans; 1-pte compl; 2-1/2 pte; 4-1/4 pte; 3-ext.}
    sens_gf:array[1..4] of byte; {single;}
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
    name:array[0..7] of char;
    fscale:single;
    unid:array[0..3] of char;
  end;


  arr_7001 = array[0..3] of type_chn7001;  // bloco por placa
  arr_7031 = array[0..11] of type_chn7031;


//*********************************************************************
// Estrutura do registro dos modulos de controle dos bancos de motores
//
  type_mod7095_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of char;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of char;
    res:array [0..10] of byte;
    hcks: byte;
    { Controle do acelerador }
    A_SetpLo:byte;
    A_SetpHi:byte;
    A_Pos_Kp_Lo:byte;
    A_Pos_Kp_Hi:byte;
    A_Rot_Kp_Lo:byte;
    A_Rot_Kp_Hi:byte;
    FV_Fesc:single;
    Rot_Name:array [0..7] of char;
    Rot_fscale:array[0..3] of byte;
    dc_unit:array [0..3] of char;
    {  Controle do Dinamometro }
    T_Setp_Lo:byte;
    T_Setp_Hi:byte;
    T_Pos_Kp_Lo:byte;
    T_Pos_Kp_Hi:byte;
    T_Tor_Kp_Lo:byte;
    T_Tor_Kp_Hi:byte;
    T_Rot_Kp_Lo:byte;
    T_Rot_Kp_Hi:byte;
    DC_Gain:single;
    dc_Exc:single;
    Tor_Name:array[0..7] of char;
    Cel_Sensib:single;
    Cel_FScale:single;
    Braco:single;
    Tor_fscale: array[0..3] of byte;
    Tor_unit:array[0..3] of char;
    { PIO }
    PA:byte;
    reserv:array[1..133] of byte;
    cks:byte;
  end;

//*********************************************************************
// Estrutura do registro do modulo PID - ServoControlador
//
  type_mod7090_e2p = record
    tipo:byte;
    v_hw:byte;
    nserie:array[0..9] of char;
    nchn:byte;
    lcaldate:array [0..2] of byte;
    ncaldate:array [0..2] of byte;
    descrip: array [0..19] of char;
    res:array [0..10] of byte;
    hcks: byte;
    // condicionador DC - Forca
    dc_zl:byte;
    dc_zh:byte;
    dc_gl:byte;
    dc_gh:byte;
    dc_cfg:byte;
    dc_name:array [0..7] of char;
    dc_fscale:single;
    dc_unit:array [0..3] of char;
    dc_filtopo:byte;
    dc_filnpol:byte;
    dc_fcorte:array[0..3] of smallint;
    dc_sensib:single;
    // condicionador AC - Deslocamento
    ac_zl:byte;
    ac_zh:byte;
    ac_gl:byte;
    ac_gh:byte;
    ac_cfg:byte;
    ac_name:array [0..7] of char;
    ac_fscale:single;
    ac_unit:array [0..3] of char;
    ac_filtopo:byte;
    ac_filnpol:byte;
    ac_fcorte:array[0..3] of smallint;
    ac_sensib:single;
    // ======================= Controlador PID
    lo_span:byte;
    hi_span:byte;
    lo_setp:byte;
    hi_setp:byte;
    lo_kp:byte;
    hi_kp:byte;
    kd:byte;
    ki:byte;
    dither:byte;
    v_bal:byte;
    // ======================= Limites
    li_dc:byte;
    ls_dc:byte;
    li_ac:byte;
    ls_ac:byte;
    lg_err:byte;
    lf_err:byte;
    // ======================= Configuracoes PIO
    pa1:byte;
    pb1:byte;
    pc1:byte;
    pc2:byte;
    // =================== Ampliacoes de escopo
    dc_tr_fscale: single; // fundo de escala da celula de carga
    ac_tr_fscale: single; // fundo de escala do LVDT
    ramp_span:byte;       // se <> 0 o span ‚ rampeado at‚ o valor desejado
                          //  quando acionado o bit RUN e novamente a zero
                          //  quando este ‚ desligado
    hydr_pio:byte;
    reserv:array[1..104] of byte;
    cks:byte;
  end;

var
  cpu_e2p: array [0..3] of type_cpu_e2p;          // registro das controladoras
  mod_e2p: array [0..3,0..7] of type_mod7001_e2p; // registro dos modulos

  Rack_ASS: array [1..4] of byte;
  TotalRacks_ST7000:byte;

  Total_Can_Ativos:integer;

  tst_name:string;
  Arq_tst:file;

  UltimoPonto:integer;
  UltimoBuff:boolean;
  seq_aq_ad:array[1..128] of integer;


  Global_aplicado:boolean;
  Calib_aplicada:boolean;

  Total_Canais_Detectados:integer;
  dt_Teste:single;



procedure Ler_Configuracao_Rack;
function  configurar_canal(can1:byte; prog1:boolean):boolean;
function  Configurar_Canais_Rack:boolean;

function  conv_volt_temper_real(tipo1:byte; v1:single):single;
function  Ler_Ultimo_Ponto_Volts(var  dat1:data_arr):boolean;
function  ler_dados_paralela(var dat1:single_arr128):boolean;

function  Iniciar_Teste(f_amost:single; npt:longint):byte;
procedure Terminar_Teste;

function Aplicar_Autobalance(rk1,m1,c1:byte; is_glb:boolean):boolean; // ok
function Aplicar_Calibracao_ST7000(rk1,m1,c1:byte; ativar,send1:boolean):boolean;
function Rack_Remoto_Local(rk1:byte; rem1:boolean):boolean;
function Acionar_Global(rk1:byte; Glb1:boolean):boolean;

function checa_escala_util(can1:byte):boolean;

function ler_registro_Racks:boolean;
function rd_e2p_cfg(r,m:byte):boolean;




implementation


uses paralela_basicas,sysutils,dialogos_uteis,rotinas_uteis;


//*********************************************************************
//*********************************************************************
//*********************************************************************
//*********************************************************************
// inicio das rotinas


//********************************************************************
//********************************************************************
// r entra de 0 a 3; m de 0 a 7 - 8 e cpu
function rd_e2p_cfg(r,m:byte):boolean;
var
  ptr1:bptr;
  eadd:byte;
  s1:string;
  i,j,eee:byte;

begin
  rd_e2p_cfg:=false;
  if not paralela_ok then exit;

  eadd:=0;
  if m=8 then ptr1:=@cpu_e2p[r].v_hw
  else ptr1:=@mod_e2p[r,m].tipo;
  eee:=0;
  for i:=1 to 4 do      // faz em quatro blocos de 64 bytes
  begin
    s1:='ER'+asc_table[r]+asc_table[m]+asc_table[eadd div 16]+asc_table[eadd mod 16]+'40';
    if wr_cmd_paralela0(2,s1)=0 then
    begin
      for j:=0 to 63 do
      begin
        ptr1^:=asc_hex(s1[9+2*j],s1[10+2*j]);
        inc(ptr1);
        if eadd<255 then eadd:=eadd+1;
      end;
    end
    else
    begin
      eee:=1;
      break;
    end;
  end;

  rd_e2p_cfg:= eee=0;
end;

//********************************************************************
//********************************************************************
// r entra de 0 a 3; m de 0 a 7 - 8 e cpu
function wr_reg_cfg(r,m:byte):boolean;
var
  ptr1:bptr;
  eadd:byte;
  s1:string;
  i,j,eee:byte;

begin
  wr_reg_cfg:=false;
  if not paralela_ok then exit;

  eadd:=0;
  if m=8 then ptr1:=@cpu_e2p[r].v_hw
  else ptr1:=@mod_e2p[r,m].tipo;
  eee:=0;
  for i:=1 to 4 do      // faz em quatro blocos de 64 bytes
  begin
    s1:='ES'+asc_table[r]+asc_table[m]+asc_table[eadd div 16]+asc_table[eadd mod 16]+'40';
    if i=4 then s1:=s1+'1' else s1:=s1+'0'; // update no quarto bloco
    for j:=0 to 63 do
    begin
      s1:=s1+asc_table[ptr1^ div 16] + asc_table[(ptr1^)mod 16];
      inc(ptr1);
      if eadd<255 then eadd:=eadd+1;
    end;
    if wr_cmd_paralela0(1,s1)<>0 then
    begin
      eee:=1;
      break;
    end;
  end;
  wr_reg_cfg:= (eee=0);
end;


//********************************************************************
//********************************************************************
function ler_registro_Racks:boolean;
var i0,i1:integer;
begin
  ler_registro_Racks:=false;
  if not paralela_ok then exit;

  for i0:=1 to TotalRacks_ST7000 do
  begin
    if rd_e2p_cfg(Rack_Ass[i0]-1,8) then  // tento ler a cpu
    begin
      for i1:=0 to 7 do
      begin
        if (cpu_e2p[Rack_Ass[i0]-1].tipo[i1] in [0,255]) then mod_e2p[Rack_Ass[i0]-1,i1].tipo:=_VAGO
        else
          rd_e2p_cfg(Rack_Ass[i0]-1,i1);
      end;
    end;
  end;
end;


//********************************************************************
//********************************************************************
// programa a seq. de aquisicao e programa condiciondores
procedure checar_sequencia;
var i1,i2,auxi:integer;
    bool1:boolean;
begin
  exit;

  bool1:=true;
  for i1:=1 to MAX_CANAIS_AD_ATIVOS-1 do
  begin
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        if ( seq_ad = 0) then
        begin
          bool1:=false;
          break;
        end
        else
          for i2:=i1+1 to MAX_CANAIS_AD_ATIVOS-1 do
          begin
            if conf_system^.canais_ad[i2].ativo and
              (seq_ad =conf_system^.canais_ad[i2].seq_ad) then
            begin
              bool1:=false;
              break;
            end;
          end;
      end;
    end;
  end;
  if bool1 then // vou verificar se a sequencia logica esta ok
  begin
    auxi:=0;
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
      if conf_system^.canais_ad[i1].ativo then inc(auxi);


    for i1:=1 to auxi do
    begin
      for i2:=1 to MAX_CANAIS_AD_ATIVOS do
      begin
        if (conf_system^.canais_ad[i2].ativo) then
          if (i1=conf_system^.canais_ad[i2].seq_ad) then
          begin
            bool1:=false;
            break;
          end;
      end;

      if not bool1 then break;
    end;
  end;

  if not bool1 then
  begin
    i2:=1;
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
    begin
      if conf_system^.canais_ad[i1].ativo then
      begin
        conf_system^.canais_ad[i1].seq_ad:=i2;
        inc(i2);
      end;
    end;
  end;
end;

//*********************************************************************
//*********************************************************************

procedure Ler_Configuracao_Rack;                                  //   PID  Mux16 st9000
//                                  DC  AC  Temp  FV  Pot12  PID  Mux  Bco
//const max_cn:array[1..10] of byte = ( 4,  4,   12,  4,    12,   8,  10,   2,  16,  16);
const val_tp:array[1..10] of byte = ( 1,  2,    3,  5,     4,   6,   7,   8,   9,  10);

var i1,i2,i3:integer;
    chn1,tp1:integer;
    s1:shortstring;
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
        conf_system^.canais_ad[i3+chn1].Rack1:=   i1+1;
        conf_system^.canais_ad[i3+chn1].modulo1:= i2+1;
        conf_system^.canais_ad[i3+chn1].canal_1:= i3;
      end;
      chn1:=chn1+Total_Modulo[tp1];
    end;
    Total_Canais_Detectados:=chn1;
  end;


  if not paralela_ok then exit;

  TotalRacks_ST7000:=0;
  chn1:=0;

  for i1:=1 to MAX_CANAIS_AD_ATIVOS do conf_system^.canais_ad[i1].canal.tipo_modulo:=0;

  for i1:=0 to MAX_RACKS_POSSIVEIS-1 do
  begin
    if rd_e2p_cfg(i1,8) then  // tento ler a cpu
    begin
      if i1=0 then
      begin
        Multi_Rack:= cpu_e2p[0].v_sw>4;

        s1:='';
        for i2:=1 to 6 do s1:=s1+upcase(cpu_e2p[0].aplic[i2-1]);

        caixa_preta:=(s1='CP7000');
      end;

      inc(TotalRacks_ST7000);
      Rack_ASS[TotalRacks_ST7000]:=i1+1;
      for i2:=0 to 7 do
      begin
        if (cpu_e2p[i1].tipo[i2] in [0,255]) then mod_e2p[i1,i2].tipo:=_VAGO
        else
        begin
          rd_e2p_cfg(i1,i2);
          tp1:=cpu_e2p[i1].tipo[i2];
          if tp1 in [1..9] then
          begin
            if (tp1=7) then
            begin
              if mod_e2p[i1,i2].nchn=16 then tp1:=10;    // para testes *************** tp1:=9;
            end;

            if (chn1+Total_Modulo[tp1])<=MAX_CANAIS_AD_ATIVOS then
            begin
              for i3:=1 to Total_Modulo[tp1] do
              begin
                conf_system^.canais_ad[i3+chn1].canal.tipo_modulo:= val_tp[tp1];
                conf_system^.canais_ad[i3+chn1].Rack1:=   i1+1;
                conf_system^.canais_ad[i3+chn1].modulo1:= i2+1;
                conf_system^.canais_ad[i3+chn1].canal_1:= i3;
              end;

              chn1:=chn1+Total_Modulo[tp1];
            end;
          end;

        end;
      end;
    end;
  end;

  SemRack := (chn1=0);

  Total_Canais_Detectados:=chn1;

  if chn1>0 then
  begin
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
      if conf_system^.canais_ad[i1].canal.tipo_modulo=0 then
        conf_system^.canais_ad[i1].ativo:= false;

    checar_sequencia;  // verifica a sequencia de aquisicao
  end;
end;

//*********************************************************************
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

//*********************************************************************
//*********************************************************************
// programa a seq. de aquisicao
procedure preparar_teste_paralela;
var
  rc1,m1,c1,i1,i2:integer;
  s0,s2,s3:string[1];
  s1:string;

begin
  if SemRack then exit;

  Data_Overrun   := false;
  SalvarDados    := false;
  Teste_Terminado:= false;
  EmData1:=true;
  pos_data_in_byte:=0;
  bytes_pt:=0;
  total_bytes_pt:=0;
  Pontos_Transferidos:=0;
  Last_Ponto_Pos:=0;

  for i1:=1 to 128 do seq_aq_ad[i1]:=i1;

  Checar_sequencia;

  total_can_ativos:=0;
  for i1:=1 to MAX_CANAIS_AD do
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        inc(total_can_ativos);
        seq_aq_ad[conf_system^.canais_ad[i1].seq_ad]:=i1;
      end;
    end;

  bytes_pt:=0;
  total_bytes_pt:=2*total_can_ativos;

  if total_can_ativos>0 then
  begin

    if Multi_Rack then s1:='TP01' else s1:='TP1';
    for i1:=1 to total_can_ativos do
    begin
      i2:=seq_aq_ad[i1];
      rc1:=conf_system^.canais_ad[i2].rack1-1;   str(rc1,s0);
      m1:=conf_system^.canais_ad[i2].modulo1-1;
      c1:=conf_system^.canais_ad[i2].canal_1-1;
      str(m1:1,s2);
      case c1 of
        10:s3:='A';
        11:s3:='B';
        12:s3:='C';
        13:s3:='D';
        14:s3:='E';
        15:s3:='F';
        else str(c1:1,s3)
      end;
      s1:=s1+s0+s2+s3;
    end;

    wr_cmd_paralela0(1,s1);
  end;
end;

//*********************************************************************
//*********************************************************************
//
function Iniciar_Teste(f_amost:single; npt:longint):byte;
var s1,s2:string;
    i1:integer;
    l1,l2,auxl1:integer;
    r1:extended;
    freq:single;
begin
  iniciar_teste:=100;
  if SemRack then exit;

  teste_terminado:=false;
  pontos_transferidos:=0;
  bytes_pt:=0;

  fillchar(pdata1^,sizeof(pdata1^),0);
  fillchar(pdata2^,sizeof(pdata2^),0);

//         FFFFFFFPPPPFFFFTBCCCS
// s1:='TS000100001000010000010'

  preparar_teste_paralela;
  if total_can_ativos=0 then exit;

  with conf_system^ do
  begin
    if f_amost<35 then freq:=35 else freq:=f_amost;  // devo depois mudar por soft

    str(freq*10:7:0,s1);
    if Multi_Rack then s1:='TS0'+s1 else s1:='TS'+s1;

    dt_Teste:=1/freq;

    if npt=0 then // teste sem duracao definida - limito pelo esp. em disco
    begin
      r1:=diskfree(0);
      if r1>300000000 then r1:=300000000;
      auxl1 := trunc(0.8*r1);    // deixo uma folga de 20 %
      auxl1 := auxl1 div (2*total_can_ativos) ;
      if (conf_system^.npt_frame=0) or (conf_system^.npt_frame>4) then conf_system^.npt_frame:=1;
      auxl1 := auxl1 div pt_calc_freq[conf_system^.npt_frame];
      if auxl1>32000 then auxl1:=32000;
      if conf_system^.npt_frame=0 then conf_system^.npt_frame:=1;
      npt:=auxl1*pt_calc_freq[conf_system^.npt_frame];
    end;

    if npt<81000000 then total_pontos_teste:=trunc(npt*freq/f_amost)
    else total_pontos_teste:=trunc(81000000);{ para nao parar no Rack }

    if total_pontos_teste>12 then
    begin
      npt:=trunc(81000000); //  para nao parar no Rack  paro por abort ou Teste_Terminado
      l1:=trunc(sqrt(npt));
      l2:=trunc(npt/l1) + 1;
    end
    else
    begin
      l2:=3;
      l1:=4;
    end;

    str(l2:4,s2);  s1:=s1+s2;
    str(l1:4,s2);  s1:=s1+s2;

//    if trig_ext then s1:=s1+'1' else
    s1:=s1+'0';

//    if borda_ascende then s1:=s1+'1' else
    s1:=s1+'0';

    str(total_can_ativos:3,s2);

    s1:=s1+s2;

    s1:=s1+'0';  { com beep }

    for i1:=1 to length(s1) do if s1[i1]=' ' then s1[i1]:='0';

//    com_trigger_externo:=trig_ext;

  end;

//   limpa ptos que possam estar na FIFO pendentes
  limpa_buf_fad;

  i1:=wr_cmd_paralela0(1,s1);
  Iniciar_Teste:=i1;
  TesteRodando:= (i1=0);
//    trig_ext:=false;
//    borda_ascende:=false;

end;


//*********************************************************************
//*********************************************************************
procedure Terminar_Teste;
var s1:string;
begin
  s1:='TA';
  if Multi_Rack then s1:=s1+'0';
  wr_cmd_paralela0(1,s1);
  TesteRodando:=false;
end;


// **************************************************************************
//
// v1 entra no range de -1 a +1 ############## verificar
//
// ***************************************************************************

function  conv_volt_temper_real(tipo1:byte; v1:single):single;
var
  ra1,x1,x2,x3:single;
begin
  ra1:=0;
// v1:=v1-2;
  x1:= 2047 * v1;
  x2:= x1*x1;
  x3:= x2*x1;
  case tipo1 of
    0:ra1:=           - 7e-6   *x2 + 0.3225 *x1 - 1;  // termopar tipo J
    1:ra1:=           - 2e-6   *x2 + 0.4171 *x1 - 1;  // termopar tipo K
    2:ra1:=( 5e-7)*x3 - 0.0013 *x2 + 2.2346 *x1;      // termopar tipo R
    3:ra1:=( 2e-6)*x3 - 0.0022 *x2 + 2.4802 *x1;      // termopar tipo S
    4:ra1:=           - 7e-5   *x2 + 0.409  *x1;      // termopar tipo T
  end;

  if (ra1<-32000) and (ra1>32000) then ra1:=0;
  conv_volt_temper_real:=ra1;
end;


//*********************************************************************
//*********************************************************************
//
function  Ler_Ultimo_Ponto_Volts(var  dat1:data_arr):boolean;
var i1,i2,i3,lastp:integer;

  r1:single;
  bool1:boolean;

begin
  Ler_Ultimo_Ponto_Volts:=false;
  fillchar(dat1,sizeof(dat1),0);
  if SemRack then exit;
  if total_can_ativos=0 then exit;

{  Lastp:=UltimoPonto;
   bool1:=UltimoBuff;

  if Last_ponto_pos<UltimoPonto then
  begin
    i1:=Last_ponto_pos + (size_buff div Total_can_ativos) - UltimoPonto;
  end
  else
  begin
    i1:=Last_Ponto_pos - UltimoPonto;
  end;
}
  bool1:=EmData1;
  Lastp:=Last_ponto_pos-15;
  if Lastp<0 then
  begin
    LastP:= (size_buff div Total_can_ativos) + Lastp;
    bool1:=not bool1;
  end;

  UltimoPonto:=Last_ponto_pos+Total_can_Ativos;
  UltimoBuff:=EmData1;

  if TesteRodando then
  begin
    lastp:=Lastp*Total_can_Ativos +1;
    for i1:=1 to 5 do
    begin
      for i2:=1 to Total_can_ativos do
      begin
        i3:=seq_aq_ad[i2];
        if bool1 then r1:=pData1^[lastp] else r1:=pData2^[lastp];
        inc(lastp);
        r1:=r1/32768;
        dat1[i1][i3]:=r1;
      end;

      lastp:=lastp + Total_can_ativos;

      if (lastp+Total_can_Ativos) > size_buff then
      begin
        lastp:=1;
        bool1:=not bool1;
      end;
    end;
  end;
end;


//****************************************************************************
//
// retorna em volts
//
//****************************************************************************
function ler_dados_paralela(var dat1:single_arr128):boolean;
var  i1,i2,i3:integer;
     r1:single;

begin
  ler_dados_paralela:=false;
  fillchar(dat1,sizeof(dat1),0);
  if SemRack then exit;

  if Iniciar_Teste(100,11)<>0 then exit;
  i1:=0;
  repeat
    delay_joao(1);
    inc(i1);
    Atualizar_Buffer_dados;
  until teste_terminado or (i1>100);

  if (i1<=100) then
  begin
    for i1:=1 to 5 do
    begin
      for i2:=1 to Total_can_ativos do
      begin
        i3:=seq_aq_ad[i2];
        r1:=pData1^[(i1-1)*Total_can_Ativos + i2];
        r1:=r1/32768;
        dat1[i3]:=dat1[i3]+r1/5;
      end;
    end;
    ler_dados_paralela:=true;
  end;
end;




//*********************************************************************
// OK
//*********************************************************************
function Aplicar_Autobalance(rk1,m1,c1:byte; is_glb:boolean):boolean;
var s1:string;
    i1:integer;

begin
  s1:='AB';
  if multi_Rack then s1:=s1+asc_table[rk1-1];
  s1:=s1+asc_table[m1-1]+asc_table[c1-1];

  if is_glb then i1:=7 else i1:=5;
  Aplicar_Autobalance:=wr_cmd_paralela0(i1,s1)=0;  // era 5

  if not multi_rack then Aplicar_AutoBalance:=true;
end;


//*********************************************************************
//*********************************************************************
function Aplicar_Calibracao_ST7000(rk1,m1,c1:byte; ativar,send1:boolean):boolean;
var s1:string;
    reg7001:^arr_7001;

begin
  if send1 then
  begin
    if (not ativar) then s1:='C-' else s1:='C+';
    if multi_rack then s1:=s1+asc_table[rk1-1];

    s1:=s1+asc_table[m1-1]+asc_table[c1-1];

    aplicar_calibracao_ST7000:=wr_cmd_paralela0(1,s1)=0;
  end
  else Aplicar_calibracao_ST7000:=true;

  reg7001:=@mod_e2p[rk1-1,m1-1].c;
  with reg7001^[c1-1] do
  begin
    if ativar then reg5 := reg5 and $f7  { liga }
    else reg5 := reg5 or $08;  { desliga }
  end;
  mod_e2p[rk1-1,m1-1].cks:=calc_cks(@mod_e2p[rk1-1,m1-1].tipo,255);
end;

//*********************************************************************
//*********************************************************************
function Rack_Remoto_Local(rk1:byte; rem1:boolean):boolean;
var s1:string;
begin
  if not multi_rack then
  begin
    rack_remoto_local:=true;
    exit;
  end;
  if Rem1 then s1:='R+' else s1:='R-';
  if multi_rack then s1:=s1+asc_table[rk1-1];
  Rack_Remoto_Local:=wr_cmd_paralela0(1,s1)=0;
end;

//*********************************************************************
//*********************************************************************
function  Acionar_Global(rk1:byte; Glb1:boolean):boolean;
var s1:string;
    bool1:boolean;
begin
  if not multi_rack then bool1:=true
  else
  begin
    if Glb1 then s1:='G+' else s1:='G-';
    if multi_rack then s1:=s1+asc_table[rk1-1];
    bool1:=wr_cmd_paralela0(1,s1)=0;
  end;

  if bool1 then Global_Aplicado:=Glb1;
  Acionar_Global:=bool1;
end;

//*********************************************************************
//*********************************************************************
function configurar_canal(can1:byte; prog1:boolean):boolean;
type arr_tp0 = array[1..4] of byte;
var
  i1,i3,n1:integer;
  rk1,m1,c1:integer;
  bt1:byte;
  reg7001:^arr_7001;
  reg7031:^arr_7031;

  ar1:^arr_tp0;
  r1:single;

begin
  configurar_canal:=false;
  if SemRack then exit;
  if (can1>Total_Canais_Detectados) then exit;

  with conf_system^.canais_ad[can1] do
  begin
    rk1:=rack1;
    m1:=modulo1;
    c1:=canal_1;
    if ((m1>0) and (c1>0)) and (ativo) and (canal.tipo_modulo>0) and (canal.tipo_modulo<255) then
    begin
      checa_escala_util(can1);
      case canal.tipo_modulo of
      1,2:begin { DC e AC }
            reg7001:=@mod_e2p[rk1-1,m1-1].c;

            with reg7001^[c1-1] do
            begin
              n1:=length(canal.mnemo); if n1>8 then n1:=8;
              for i1:=1 to 8 do
                if i1<=n1 then name0[i1-1]:=canal.mnemo[i1] else name0[i1-1]:=' ';

              ar1:=@canal.escala_v10;
              for i3:=1 to 4 do fscale[i3]:=ar1^[5-i3];

              n1:=length(canal.unid); if n1>4 then n1:=4;
              for i1:=1 to 4 do
                if i1<=n1 then unid0[i1-1]:=canal.unid[i1] else unid0[i1-1]:=' ';

              { seta d/a de ganho }
              lo_gain:=lo(canal.ganho1);
              hi_gain:=hi(canal.ganho1);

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
                    ar1:=@canal.sensib;
                    for i3:=1 to 4 do sens_gf[i3]:=ar1^[5-i3];
                  end;
                1:begin
                    bridge:=4;
                    ar1:=@canal.gage_factor0;
                    for i3:=1 to 4 do sens_gf[i3]:=ar1^[5-i3];
                  end;
                2:begin
                    bridge:=2;
                    ar1:=@canal.gage_factor0;
                    for i3:=1 to 4 do sens_gf[i3]:=ar1^[5-i3];
                  end;
                3:begin
                    bridge:=1;
                    ar1:=@canal.gage_factor0;
                    for i3:=1 to 4 do sens_gf[i3]:=ar1^[5-i3];
                  end;
                4:begin
                    bridge:=3;
                    if canal.un_sens0=0 then r1:=canal.sensib else r1:=1/canal.sensib;
                    ar1:=@r1;
                    for i3:=1 to 4 do sens_gf[i3]:=ar1^[5-i3];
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
        9,10:begin  // mux16 e st9000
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
        if not wr_reg_cfg(rk1-1,m1-1) then
        begin
          mensagem_erro(514,'Erro na configuracao do Modulo.','');
          exit;
        end;
      end;
    end
    else
    begin  { por enquanto apago aqui os leds dos canais de temp. inativos }
      if ((m1>0) and (c1>0)) then      { paralela }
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
           9,10:if c1<13 then
                begin       { mux16 e ST9000  }
                  reg7031:=@mod_e2p[rk1-1,m1-1].c;
                  reg7031^[c1-1].cfg1:=reg7031^[c1-1].cfg1 or $4;
                end;

        end;

        { passa pro modulo a nova config, sem gravar na e2p }

        mod_e2p[rk1-1,m1-1].cks:=calc_cks(@mod_e2p[rk1-1,m1-1].tipo,255);

        if prog1 then
        begin
          if not wr_reg_cfg(rk1-1,m1-1) then
          begin
            mensagem_erro(512,'Erro de Comunicacao com o Rack.','');
            exit;
          end;
        end;
      end;
    end;
  end;

  configurar_canal:=true;
end;




//*********************************************************************
//*********************************************************************


function configurar_canais_rack:boolean;
var
  i0,i1:integer;

begin
  configurar_canais_rack:=false;

  if SemRack then exit;

  for i1:=1 to Total_Canais_Detectados do configurar_canal(i1,false);

  for i0:=1 to TotalRacks_ST7000 do
    for i1:=1 to 8 do
    begin
      if cpu_e2p[Rack_Ass[i0]-1].tipo[i1-1] in [1..9] then
      begin
        if not wr_reg_cfg(Rack_Ass[i0]-1,i1-1) then
        begin
          mensagem_erro(513,'Erro na configuracao do Modulo.','');
          break;
        end;
      end;
    end;
  configurar_canais_rack:=true;
end;

//*********************************************************************
//*********************************************************************



function checa_escala_util_dc(can1:byte):boolean;
var r1,r2:single;
    err1:byte;
begin
  checa_escala_util_dc:=false;
  err1:=0;
  with conf_system^.canais_ad[can1].canal do
  begin
    if not conf_system^.canais_ad[can1].ativo or (tipo_modulo<>1) then exit;

{ Nao sei porque   31/03/2004

  if ((bridge in [0..3]) and (excitacao>4)) or
       ((gage_gain=4) and (excitacao>6)) then excitacao:=1;      }

    if caixa_preta and (excitacao>2) then excitacao:=2;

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

            if r1<0.001 then err1:=5
            else
            begin
              r2:=1/r1;
              if r2<=1 then ganho1:=round(4000*r2) else err1:=6;
            end;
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
    end;
//    r1:=(ganho1/400)*ganho_dc1[gage_gain]; { ganho total }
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
//    r1:=(ganho1/400)*ganho_dc1[gage_gain]; // ganho tota
  end;
  checa_escala_util_AC:=(err1>0);
end;



function checa_escala_util(can1:byte):boolean;
begin
//  checa_escala_util:=false;

  with conf_system^.canais_ad[can1] do
  begin
    if ativo then
    begin
      case canal.tipo_modulo of
        1:checa_escala_util_DC(can1);
        2:checa_escala_util_AC(can1);
        5:begin
{//            canal.f_escala_total:=2000;}
            canal.bridge:=0;   
                                      
            if canal.escala_v10>canal.f_escala_total then canal.escala_v10:=canal.f_escala_total;
            if canal.escala_v10<canal.f_escala_total/10 then canal.escala_v10:=canal.f_escala_total/10;
            canal.gage_gain:=1;
            canal.ganho1:=round(400*canal.f_escala_total/canal.escala_v10);
          end;
      end;

      if disp_lim[1]>canal.escala_v10*canal.conv_factor then disp_lim[1]:=canal.escala_v10*canal.conv_factor;
      if disp_lim[2]<-canal.escala_v10*canal.conv_factor then disp_lim[2]:=-canal.escala_v10*canal.conv_factor;

    end;
  end;
  checa_escala_util:=true;
end;


begin
  TotalRacks_ST7000:=0;
  UltimoPonto:=0;
  UltimoBuff:=true;
end.
