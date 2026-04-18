unit Structure_reduzido;

interface

const
     FATOR_AD_ST5200 = 32768;
     MAX_CANAIS_AD = 128;
     ABS_ZERO = 1e-15;
     SIZE_BUFF = 32768;
     MAX_CANAIS_ST5000 = 16;

     MAX_FREQ_AMOSTRAGEM = 50000;
     MIN_FREQ_AMOSTRAGEM = 10;

type
  ArrayOfByte = array of Byte;
  PArrayOfByte = ^ArrayOfByte;

  ArrayOfWord = array of Word;

  ArrSingleSt5200 = array [1..MAX_CANAIS_ST5000] of single;

  arr256 =  array[1..256] of single;            { dados do aquisi 32 canais e RPC8 e autoespectro}
  ptr_arr256 = ^arr256;
  stat_type = array [1..6] of single;


  vetor_dados = array[1..SIZE_BUFF] of single;       { dados do aquisi 128 e rpc windows }
  ivetor_dados      = array[1..SIZE_BUFF] of smallint;       // buffer de dados

  ptr_ivetor_dados  = ^ivetor_dados;
  ptr_vetor_dados = ^vetor_dados;


  event_type = record
    descricao:string[40];
    dt:longint;
  end;


  
  head_rpc8 = record
       ident  : string[6];
       titulo : string[80];                        { file descriptor }
       tipo   : smallint;                           { 10 for TH and 1 for repeats to make 11 for 1 rept }
                                                   // 3-FRF; 5-INV; 20-EXP
       np     : longint;                           { total # of points in the file or # lines in matrix}
       nc     : smallint;                           { # of channels or rows and columns. 202 is 2x2 }
       dt     : single ;                           { time between points }
       df     : single ;                           { change in frequency }
       nyq    : single ;                           { nyquist }
       f_scale: array[1..8] of single;             { full scale values }
       offset : array[1..8] of single;             { tape offset for time history or full scale in matrix}
       nome   : array[1..16] of string[15];         { channel descriptors }
       unid   : array[1..16] of string[15];        { engineering units }
       cutoff : array[1..8] of smallint;             { cutoff frequencies }
       fil_gain: array[1..8] of single;              { gain amplitudes }
       extra1  : array[1..292] of byte;             { unused data }
//       extra  : array[1..326] of byte;             { unused data }
    end;


  ptr_head_rpc8 = ^head_rpc8;


   head_chn = record
    name:string[20];         { channel descriptors }
    unid:string[10];         { engineering units }
    f_scale:single;          { full scale values }
    stat:stat_type;          { global channel statistics }
    cutoff:smallint;         { cutoff frequencies }
    gain:byte;               { gain amplitudes }
    type_chn:byte;           { 0:rack ; else External }
    gage_cutoff:smallint;    { gage cut off frequency }
    gage_gain:byte;          { gage gain amplitude }
    name1:string[20];        { for cross-spect files }
    unid1:string[10];        { for cross-spect files }

    dt_min,                  { instante do minimo do canal no arquivo }
    dt_max:longint;          { instante do maximo do canal no arquivo }

    ofse_ini:smallint;       { offset inicial a remover na demult, So vale p/ arq. mult. }

    ofse_ad:smallint;        { offset do AD, so vale p/ arq. multiplex. }

    gage_excit,
    gage_calib:byte;
    extra02:array[1..2] of byte;
  end;

    head_aquisi = record
    ident : string[6];
    file_desc: array[1..5] of string[50];
    file_type: smallint;                  { 10 for TH and 1 for repeats to make 11 for 1 rept                   }
                                          { 0 - RSP,DRV; 1 for ASD; 2 for CRO; 3 for COH; 4: FRF e INV ; 5:EXP; }
                                          { 6 for STA  7 for RNF; 8-T_L; 9-L_C                                  }

    npon   : longint;                     { total # of points per chn in the file or # lines in matrix}
    nchn   : smallint;                    { # of channels or rows and columns. 202 is 2x2 }
    dt     : single;                      { time between points }
    df     : single ;                     { change in frequency }
    nyq    : single ;                     { nyquist }
    chn_desc:array[1..32] of head_chn;    { channels description }
    rnf_tp : byte;
    tot_pw : longint;

    head_statist:byte;                   { indica se os instantes das estatisticas do header estao ok}

    tot_fr : longint; { total de frames - utilizado no waterfall }

    max_ampl,         { maxima amplitude para waterfall }
    max_real,         { maximo parte real - waterfall }
    max_comp:single;  { maximo parte complexa - waterfall }
    stat_w_size:byte; { tipo de janela para calculo das estatisticas }

    rnf_repet:longint;
    extra: array[1..75] of byte;             { unused data }
  end;


  ptr_head_aquisi = ^head_aquisi;

  event_arr = array[1..50] of event_type;
   calib_type = record
    val_teor,                { valores teoricos      }
    val_real,                { valores reais medios  }
    erro_alea:single;        { Erro aleatorio(repetitividade) }
   end;

   NomeString50 = string[50];
   UnidString15 = string[15];
   mnemoString10 = string[10];
   calib_arr = array[1..21] of calib_type;
   arr_string10 = array[1..10] of shortstring;
   reserv_deriv = array[1..16,1..256] of byte;  { reservado para no futuro colocar derivados }


   channel_ad_cnf = record
    Nome:NomeString50;       { nome do canal }
    unid:UnidString15;       { Unidade de engenharia do canal }
    mnemo:MnemoString10;     { Mnemonico do Canal }
    escala_v00:single;     { Valor de Engenharia para 0 Volts }
    escala_v10:single;     { Fundo de escala do canal para 10 Volts desejado }
    c_dec:byte;            { canais decimais para display }

    pt_calib:byte;         { 0- sem curva de calibracao do canal; >0 total de pontos validos da curva }
    calib_ok:boolean;      { indica se os dados do arquivo foram corrigidos pela curva }
    curva_calib:calib_arr; { curva de calibracao }

    stat:stat_type;          { estatisticas globais do canal  }
    dt_min,                  { instante do valor minimo do arquivo }
    dt_max:integer;          { instante do valor maximo do arquivo }
    saturou:boolean;         { indica se o sinal passou acima de 9,5 Volts }

    { caracteristicas dos modulos condicionadores quando associados ao canal }

    tipo_modulo:byte;               { tipo do modulo  }
    cod_placa:byte;                 { codigo da placa do modulo }
    ns_placa:string[10];            { numero de serie da placa }
    data_calib:array[1..3] of byte; { data da calibracao do canal }
    reg_hard:array[1..8] of byte;   { copia dos registradores de hardware; varia de acordo com o tipo do modulo}
    tipo_filtro:byte;               { topologia do filtro; 0=Butterworth; 1=Chebishev; 2=Bessel }
    freq_corte:array[1..4] of smallint;  { Valores das frequencias de corte definidas neste canal }
    rcalib:single;                  { resistor de calibracao utilizado }
    bridge:byte;                    { 0:transdutor; 1-completa; 2- meia ponte; 4:1/4 ponte }
    sensib:single;                  { sensibilidade p/transdutor;  }
    rgage:single;                   { resistencia do gage }

    conv_factor:single;             { fator de conversao de ue para unid. engenharia }
    f_escala_Total:single;          { fundo de escala total de transdutor }
    ganho1:word;                { ganho do condicionador do canal }
    excitacao:integer;              { excitacao do condicionador do canal }

    tp_termopar:byte;               { tipo de termopar quando aplicavel }

    water_real,                     { maximo da parte real do water-fall }
    water_comp:single;              { maximo da parte complexa do waterfall }

    Remove_ofse_inicial:boolean;    { indica se o offset inicial deve ser removido ou foi removido }
    offset_inicial:single;          { valor do offset removido }

    // parametros para RAck ST9000

    nCriterio:byte;      // criterio para  calculo
    nganho:byte;
    nResCalib:byte;
    VMaximo:single;
    nRack_ass:byte;
    nexcita:byte;
    nfiltro:smallint;
    aux_byte01:byte;
    //

    zero1:word;                   // zero dos condicionadores

    // parametros para configuracao do rack

    tp_gage:byte;
    gage_factor0:single;
    un_sens0:byte;
    boolean001:boolean;               // bloqueio remoto do canal
    f_corte:byte;                   // freq. de corte selecionada
    gage_gain:byte;

    aux_real0:single;
    aux_real1:single;

    aux_byte0:byte;     // filtro ST9000
    aux_byte1:byte;
    aux_int0:integer;
    gage_ok:boolean;
    type_st9000:byte;
    ST9000_ok:boolean;
    inverte:boolean;
    zero_grosso: Smallint;
    reserv0003:array[1..47] of byte;

  end;

  arr_chn_ad = array[1..MAX_CANAIS_AD] of channel_ad_cnf;
  parr_chn_ad = ^arr_chn_ad;

  file_head = record            { esta exatamente com 81920 byte; 80Kbytes }
    ident     :string[6];
    descricao :arr_string10;
    tipo_arqu :byte;            // tipo de arquivo: 0-RSP,DRV; 1-ASD; 2-FTR,CRO; 3-COH; 4-FRF e INV; 5-EXP; 6-STA; 7-RNF;
                                // 8-T_L e Dens;  9-L_C; 10-FIL  12-Ordem;     20 > - *.rsp
    nc        :byte;            // numero de canais do arquivo
    nc2       :byte;            // numero de colunas no PSD e cross
    np        :cardinal;         // numero de pontos para o tempo(sinal temporal) e numero de bandas em frequencia
    dt        :single;          // intervalo no tempo sinais temporais
    df        :single;          // intervelo da banda para psd e water
    freq_amo  :single;          // frequencia de amostragem do arquivo
    tot_fr    :integer;         // reservado            }

    desc_can: arr_chn_ad;       // descricao e configuracao dos canais

    avisa_corr:boolean;         // indica se avisa ou nao que é para corrigir as curvas
    val_corrig:boolean;         // indica se os valores binarios do canal ja foram corrigidos ou nao pela curva de calibracao ou temperatura
    stat_w_size:smallint;       // tamanho da janela em pontos para calculo das estatisticas

    eventos1:event_arr;

    mult_estat:single;          // multiplicador para estatisticas,rainflow e dano
    rnf_tp:byte;                // para arquivos de rainflow indica se foi de arquivo ou caixa preta
    pt_frame  :integer;         // pontos por frame na geracao

                                // colocar canais derivados aqui

    deriv:reserv_deriv;

    nrepet:byte;
// para analise de ordem
    valor_ini :single;
    tipo_ref:byte;              // 0 - Hz; 1- rpm
    delta_rpm:single;

    aux1_byte:byte;

    reserv0001: array[1..513] of byte;
  end;

  ptr_file_head = ^file_head;


  reg_configuracao = record
    ident     :string[6];
    freq_amost  :single;          { frequencia de amostragem }
    npt_frame   :byte;            { pontos por frame no tempo : 0-1024, 1-2048 2-4096 3-8192 }
    dur_teste   :single;          // duracao programada do teste
    descricao   :arr_string10;
    dirTeste    :shortstring;
    fName       :shortstring;
    Canais_ativos:array[1..MAX_CANAIS_AD] of boolean;
    canais_ad:arr_chn_ad;
  end;
  ptr_reg_configuracao = ^reg_configuracao;

  mat_f = array[1..128,1..128] of cardinal;           { used in rainflow }
  rain_type = record
    total       : cardinal;  //integer;                  { total counts }
    nbd         : integer;                               { number of bands }
    d_fscale    : single;                                { size of each band }
    f_scale_max : single;                                { range of bands }
    f_scale_min : single;
    mat         : mat_f;                                 { rainflow counts}
    reserv:array[1..20] of byte;
  end;

  ptr_rain_type = ^rain_type;



var
  dir_instalacao:string;
  conf_system: ptr_reg_configuracao;

  Last_SNAPSHOT:ArrSingleSt5200 = (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
implementation

begin

  dir_instalacao :='';

end.
