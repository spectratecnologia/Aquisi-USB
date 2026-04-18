unit structure;
{$A-} { sempre - nao quero passar vergonha de novo }

interface
uses graphics;

Const
  MAX_RACKS_POSSIVEIS = 1;

  SIZE_BUFF_AD = 32768;
  SIZE_AD_BYTE = 65536;
  TOTAL_BUFFERS_AD = 128;

  SIZE_BUFF    = 32768;

  MaxEquipamentosHBM = 4;

  MAX_FREQ_AMOSTRAGEM = 20000; // 50000;
  MIN_FREQ_AMOSTRAGEM = 35;
//  FREQUENCIA_SEGURA = 80000;

  PONTOS_RPCIII_MAX = 2048;

  crMyCursor = 5;

  CR_KEY = #13;

  TOTAL_ELEM_FAT2MAT = 100;

  ABS_ZERO = 1e-15;

  MAX_CANAIS_AD = 128;
  MAX_CANAIS_DA = 16;

  MAX_CANAIS_AD_RPC = 16;
  MAX_CANAIS_DA_RPC = 8;

  MAX_CANAIS_DISPLAY = 16;

  LARGURA_META_GRAF = 4000;
  ALTURA_META_GRAF1  = 4000;


  arr_cond : array[0..7] of string[9] =
               ('.  Nada .','.   =V  .','.  <>V  .','.  >V   .',
                '.  <V   .','.  >=V  .','.  <=V  .','.Estavel.');

  arr_asso : array[0..1] of string[6] = ('< Ou >','<  E >');




  MAX_NIVEL_ZOOM = 9;

  MAXPONTOSGRAF1 = 3000; {4096;}

  TOTAL_EXTENSOES_VALIDAS = 49;

  CorGraficoDefault:array[1..16] of TColor= (clwhite,clyellow,clLime,clFuchsia,clred,clBlue,clgreen,clMaroon,clOlive,
                                             clNavy,clTeal,clGray,$CC7711,$33EE11,$008011,$0000cc);

  TIPO_EXTENSAO_VALIDA : array [0..49] of string[3] = (
                                                'RSP','DRI','DES','ERR','COR','   ','   ','   ','   ','   ',
                                                'ASD','CRO','COH','ORD','FTR','FRF','INV','EXP','FIL','   ',
                                                'STA','   ','   ','   ','   ','   ','   ','   ','   ','   ',
                                                'T_L','L_C','T_L','T_L','   ','   ','   ','   ','   ','   ',
                                                'RNF','RNF','   ','   ','   ','   ','   ','   ','   ','   ');

  SimOuNao : array[false..true] of string[5] = ('<Não>','<Sim>');
  Retificar_arr : array[false..true] of string[8] = ('<Abaixo>',' <Acima>');
  TotalFontesValidos = 28;
  FontesValidos:array[0..27] of string[30]=('Architecture','Arial','Arial Black','Arial Narrow','AvantGarde Bk BT',
                                      'AvantGarde Md BT','Bookman Old Style','Comic Sans MS','Common Bullets',
                                      'Courier','Courier New','Dom Casual BT','Fences','Fixedsys','Garamond',
                                      'Haethenschweiler','Humanst 521 BT','Impact','Modern','MS Sans Serif',
                                      'MS Serif','MT Extra','News 701 BT','Small Fonts','System','Tahoma','Tecnical','Times New Roman');


  Tipo_Resultado:array[0..8] of string[16] = ('Sinal no Tempo','Amplitude PSD','Fase ','Amplitude e Fase','RMS ',
                                              'dB ','1/3 Oitava ','Parte Real ','Parte Complexa ');

  Tipo_Acao_durabilidade : array[0..1] of string[9] = ('< Nada  >','<Abortar>');  // ('< Nada  >','< Avisar>','<Abortar>');
  pt_calc_freq:array [0..4] of integer = (1024,1024,2048,4096,8192);



type

  bool_disp_arr = array[1..MAX_CANAIS_DISPLAY] of boolean;

  word_arr08    = array[1..8] of word;
  single_arr08  = array[1..8] of single;
  word_arr16    = array[1..16] of word;
  integer_arr16 = array[1..16] of integer;
  single_arr16  = array[1..16] of single;

  bool_arr128 = array[1..128] of boolean;
  byte_arr128 = array[1..128] of byte;
  integer_arr128 = array[1..128] of integer;
  single_arr128 = array[1..128] of single;
  double_arr128 = array[1..128] of double;
  string_arr128 = array[1..128] of shortstring;
  ptr_string_arr128 = ^string_arr128;

  NomeString = String[50];
  UnidString = string[15];
  mnemoString = string[10];

  dc_arr_type = array[1..8,1..8] of single;                          { @8 - para acessar a componente DC }
  arr16 = array [1..16,1..16] of single;                             { @8 - used for matrix manipulation }
  arr_inv = array [0..4097] of arr16;
  ptr_arr_inv = ^Arr_inv;

  complex = record
    a,b:single; {Re,Im:single;}
  end;

  arr8196 = array[0..8197] of single;
  arr4096 = array[0..4097] of single;
  arr2050 = array [1..2050] of single;                             { used in FFT procedure }

  Spectrum  = array[0..4097] of complex; { 0 carrega a componente DC }

  p_spectrum = ^spectrum;
  p_arr8196 = ^arr8196;
  p_arr4096 = ^arr4096;
  p_arr2050 = ^arr2050;

  lim_type = array [1..2] of single; { 1-limite superior; 2-limite inferior }

  arr256 =  array[1..256] of single;            { dados do aquisi 32 canais e RPC8 e autoespectro}


  vetor_dados = array[1..SIZE_BUFF] of single;       { dados do aquisi 128 e rpc windows }
  ptr_vetor_dados = ^vetor_dados;


  ivetor_dados      = array[1..SIZE_BUFF] of smallint;       // buffer de dados
  ptr_ivetor_dados  = ^ivetor_dados;

  wvetor_dados      = array[1..SIZE_BUFF] of word;       // buffer de dados do DA - 0 a 65535
  ptr_wvetor_dados  = ^wvetor_dados;

  ptr_arr256 = ^arr256;

//***************************************
  v_point = array[1..3] of single;  { x,y,z - do observador }

  f2m_arr_color = array[1..20] of TColor;
  arr_32 = array [1..32] of single;


  bool_arr6   = array[1..6] of boolean;
  single_arr6 = array[1..6] of single;
//***************

  arr_excluir = array[1..20,1..2] of single;


  zeroreg = record                                                 { zero bands }
              zband:integer;                    { @8 number of bands to zero max is 32 }
              clipf:single;                       { @8 clipping value for each channel }
              zeroband:array [1..32,1..3] of single;        { @8 bands to zero }
            end;

  zero_arr = array [1..16] of zeroreg;
  ptr_zero_arr = ^zero_arr;


  trig_type = record
    cond_type:byte;
    val_trig :single;
    tol_trig :single;
    reserv:byte;
  end;

  stat_type = array [1..6] of single;
{  record
    minimum : single;
    maximum : single;
    mean    : single;
    variance: single;
    rms     : single;
    crest   : single;               statistic data
  end; }

  ramp_step = record
    level1,
    level2,
    time:single;
  end;

  calib_type = record
    val_teor,                { valores teoricos      }
    val_real,                { valores reais medios  }
    erro_alea:single;        { Erro aleatorio(repetitividade) }
  end;

  calib_arr = array[1..21] of calib_type;


  channel_da_cnf = record
    Nome:NomeString;        { nome do canal }
    unid:UnidString;        { Unidade de engenharia do canal }
    mnemo:MnemoString;      { Mnemonico do Canal }
    escala_v10:single;      { Fundo de escala do canal para 10 Volts desejado }
    ativo:boolean;
    Physic_da:byte;         { canal fisico de saida }
    canal_controle:integer; { canal AD de controle associado - so valido para DA no levantamento da FRF }

    DC_ativo:boolean;       { habilita a checagem do Erro DC - indica se o limite DC esta ativo }
    DC_assoc:byte;          { canal de leitura do Erro DC associado }
    DC_limit:lim_type;

    full_r   :boolean;      { geracao e' full range ou proporcional `a amplitude }
    save_max :boolean;      { salva os picos maximos no log }

    PesoR:word;              // peso da realimentação durante o processo de iteração %
    LimRMS:single;           // limite de aceite do RMS do Erro para OK do loop de iteração

    reserv1  :array[1..44] of byte;
  end;

  arr_chn_da = array[1..MAX_CANAIS_DA] of channel_da_cnf;


  //  ATENCAO -  Nao estou reservando espaco para uma segunda descricao do nome e unidade
  //             pois nao posso ter espectro cruzado de 128 canais.
  //             Assim, utilizo para a 2 descricao apartir do canal 65 p/ cross SPC e FRF

  channel_ad_cnf = record
    Nome:NomeString;       { nome do canal }
    unid:UnidString;       { Unidade de engenharia do canal }
    mnemo:MnemoString;     { Mnemonico do Canal }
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
    ganho1:smallint;                { ganho do condicionador do canal }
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

    zero1:smallint;     // zero dos condicionadores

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
    reserv003:array[1..50] of byte;

  end;


  configuracao_ad = record

    canal:channel_ad_cnf;

    ativo:boolean;                  { utilizado na configuracao de ad }
    Physic_AD:integer;           { canal DA de controle associado - Utilizado no controle para desarmar teste }
    seq_ad:byte;                 { canal de entrada fisico }
    bloq_remoto:boolean;            { bloqueia o acesso remoto ao canal de condicionadores }
    Fator_mult0:single;              { fator de multiplicacao para extensometros }

    Offset_a_somar:single;
    disp_lim:lim_type;              { limites de display na aquisicao }

    trig_ini,
    trig_fin:trig_type;


    { parametros para definicao das faixas de tolerancia dos picos }

    faixa1:array[1..2] of lim_type; { 1-inferior 2-superior;}
    acao     :byte;       { 0-nada; 1-alertar; 2-abortar teste }
    lim_perc :boolean;    { Define o pico por % ou pela faixa definida }
    val_perc :lim_type;   { valor % da faixa sup e inf em funcao do pico }
    val_cte  :lim_type;   { valor cte da faixa sup e inf dos limites a ser modada ao pico}

    Rack1,Modulo1,Canal_1:byte;     // parametros comecam em 1
    Calib_ativa:byte; // 0- nao aplicada;  1- positiva; 2-negativa    oolean;

    reserv00:array[1..16] of byte;

  end;



  arr_chn_ad = array[1..128] of channel_ad_cnf;
  arr_cnf_chn_ad = array[1..128] of configuracao_ad;

  event_type = record                                                                     
    descricao:string[40];
    dt:longint;
  end;

  event_arr = array[1..50] of event_type;
  arr_string10 = array[1..10] of shortstring;

{ no cross-espectro e na FRF os canais cruzados estao apartir do canal 64 }

  reserv_deriv = array[1..16,1..256] of byte;  { reservado para no futuro colocar derivados }

  file_head = record            { esta exatamente com 81920 byte; 80Kbytes }                                    
    ident     :string[6];
    descricao :arr_string10;
    tipo_arqu :byte;            // tipo de arquivo: 0-RSP,DRI; 1-ASD; 2-FTR,CRO; 3-COH; 4-FRF e INV; 5-EXP; 6-STA; 7-RNF;
                                // 8-T_L e Dens;  9-L_C; 10-FIL  12-Ordem;     20 > - *.rsp
    nc        :byte;            // numero de canais do arquivo
    nc2       :byte;            // numero de colunas no PSD e cross
    np        :integer;         // numero de pontos para o tempo(sinal temporal) e numero de bandas em frequencia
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
    pt_frame  :integer;         // pontos por frame na geracao     no tempo : 0-1024, 1-1024, 2-2048 3-4096 4-8192 }

                                // colocar canais derivados aqui

    deriv:reserv_deriv;

    nrepet:byte;
// para analise de ordem
    valor_ini :single;
    tipo_ref:byte;              // 0 - Hz; 1- rpm
    delta_rpm:single;

    aux_chn:word;

    aux1,aux2,aux3,aux4:integer;   //4*4 = 16 bytes
    reserv00001: array[1..496] of byte;  // array[1..512] of byte;
  end;

{*********************************************************************************}
{*********************************************************************************}
{              definicoes do formato do aquisi 32 canais }
{*********************************************************************************}
{*********************************************************************************}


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
                                          { 0 - RSP,DRI; 1 for ASD; 2 for CRO; 3 for COH; 4: FRF e INV ; 5:EXP; }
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


{*********************************************************************************}
{*********************************************************************************}
{                             formato do arquivo RPC8 }
{*********************************************************************************}
{*********************************************************************************}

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



{*********************************************************************************}
{*********************************************************************************}
{           Registros para leitura do RPC III                                     }
{*********************************************************************************}
{*********************************************************************************}

  aux1_rpciii =  record
    key:array[1..32] of Ansichar;
    value:array[1..96] of Ansichar;
  end;

  aux_head_rpciii = array [1..4] of aux1_rpciii;

  aux2_rpciii = record
    key:string[30];
    value:string[96];
  end;
  
  head_rpciii = array[1..4] of aux2_rpciii;

  aux_bt1 = array[1..2] of byte;

//  data_rpciii = array[1..2048] of aux_bt1;
  data_rpciii = array[1..PONTOS_RPCIII_MAX] of aux_bt1;
  ptr_data_rpciii = ^data_rpciii;


{*********************************************************************************}
{*********************************************************************************}

  reg_estilo = record
    Fonte:integer;
    Negrito,
    Italico,
    Sublinhado:boolean;
    Tamanho:byte;
    Cor:TColor;
    reserv1:array[1..10] of byte;
  end;

{*********************************************************************************}
{*********************************************************************************}

  ptr_file_head = ^file_head;
  ptr_head_rpc8 = ^head_rpc8;
  ptr_head_aquisi = ^head_aquisi;



  level_type = record
    nbd:integer;
    f_scale_max:single;
    f_scale_min:single;
    val_bd:array[1..256] of integer; { time at level: total de dt's no nivel;  }
                                     { Level Cross. : total de cruz. pela banda }
    reserv:array[1..20] of byte;
  end;

  ptr_level_type = ^level_type;


  arr_stat_type = array [1..1024] of stat_type;
  ptr_stat_type = ^arr_stat_type;


  mat_f_old = array[1..65,1..65] of longint;                            { used in rainflow }
  rain_data_old = record
    total   : longint;                               { total counts }
    n_band1  : smallint;                               { number of bands }
    d_fscale: single;                                { size of each band }
    f_scale : single;                                { range of bands }
    mat     : mat_f_old;                                 { rainflow counts}
  end;


//  mat_f = array[1..128,1..128] of integer;           { used in rainflow }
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

  aux_rainf_disp = record
    rl1,             { banda minima ou amplitude }
    rl2:single;      { banda maxima ou media }
    ncyc:longint;    { total de ciclos }
    dan:single;      // dano da banda
  end;
  arr_aux_rainf = array[0..16384] of aux_rainf_disp;
  ptr_aux_rainf = ^arr_aux_rainf;


{ novos elementos da biblioteca de dano }

{ registro para analise por tensao - juntas }


  reg_tensao = record
    codigo:string[30];
    descricao :shortstring;
    unid_b    :string[30];
    arq_bmp_ok:boolean;
    arq_bmp   :shortstring;

    // analise por tensao

    E1,               // modulo de elasticidade do material da junta
    ni,               // coeficiente de poisson
    sig_esc,          // tensao de escoamento do material principal
    sig_rup,          // tensao de ruptura do material principal
    sig_lf1,            // tensao limite de fadiga (p/ R=0)
    sig_lf2,            // tensao limite de fadiga do ponto p/ definir a inclinacao 2 da curva
    sig_gd_lf1,
    sig_gd_lf2,
    n_cicles1,         // Num. de ciclos de d1
    n_cicles2,         // Num. de ciclos de d2
    sn_slope_b1,       // inclinacao da reta 1 da curva
    sn_slope_b2,       // inclinacao da reta 2 da curva
    mgd_slope_m,            // coef. M para goodman modificado
    d_padrao:single;  // desvio padrao do ensaio

    reserv0:array[1..50] of byte;

  end;


  reg_deformacao = record
    codigo:string[30];
    descricao :shortstring;
    unid_b    :string[30];
    arq_bmp_ok:boolean;
    arq_bmp   :shortstring;

    // analise por deformacao

    n1,               // n'
    k1,               // k'
    E1,               // E - modulo de elasticidade do material

    def_Ef,           // E'f - coef. de ductilidade a fadiga
    c1,               // c   - expoente de ductilidade a fadiga
    sig_lf,           // tensao limite de fadiga
    b1,               // b   - inclinacao da reta de fadiga elastica
    def_max:single;
    d_padrao:single;

    reserv0:array[1..50] of byte;

  end;


  Fat2Mat_head = record
    ident : string[6];
    descricao :arr_string10;
    BackColor,
    scaleColor,
    GridColor:TColor;
    Fonte0:reg_Estilo;
    tipo_bar: byte;

    tipo_analise,
    metodo:byte; // 0-goodman modificado; 2-goodman; 3-gerber 11-deformacao
    fator_kt:single;
    n_kf1    , n_kf2:integer;
    fator_kf1, fator_kf2:single;

    val_kf2:arr_32;
    lim_kf2i,
    lim_kf2f:single;
    nkf_div:integer;
    tot_pt_kf:byte;


//    kt_sig,kt_def:single;

    lim_kt1,
    lim_kt2:single;
    nkt_div:integer;

    tot_pt_kt:byte;
    val_kt:arr_32;

    arr_color:f2m_arr_color; // array[1..20] of TColor;
    tot_elem_sig,tot_elem_def:byte;
    elem_sel_sig,elem_sel_def:byte;
    forma_exp:boolean; // indica se o dano será mostrado em notacao cientifica

    reserv0:array[1..99] of byte;
  end;

  fat2Mat_arr = record
    sig_arr:array[1..50] of reg_tensao;
    def_arr:array[1..50] of reg_deformacao;
  end;



  ptr_Fat2Mat_head   = ^ Fat2Mat_head;
  ptr_reg_tensao     = ^ reg_tensao;
  ptr_reg_deformacao = ^ reg_deformacao;
  ptr_Fat2Mat_arr    = ^ fat2mat_arr;

  
(*
  ad_cnf_deriv =
  record
    nome     :string30;   { descricao do canal. }
    mnemo    :string8;    { mnemonico curto de associacao }
    unidade  :string10;   { unidade de eng. do canal. }
    ativo :boolean;       { canal esta ativo ou nao }

    trig_ini,
    trig_fin:trig_type;

    controle:control_alarm_type;
    alarme  :control_alarm_type;

    totc1:byte;            { numero de canais a combinar }
    fnc1: array[0..5] of byte;           { funcoes para definir canal }
    oper1:array[2..5] of byte;           { operandos }
    ct1:  array[1..6] of single;         { constantes a utilizar }
    chn1: array[1..5] of byte;           { canais associados }
                                         { Formula estabelecida :      }
    reserv:array[0..9] of byte;          { ch= fnc0 [(ct1*fnc1(chn1)   }
                                         {     oper2 (ct2*fnc2(chn2)    }
                                         {     oper3 (ct3*fnc3(chn3)    }
                                         {     oper4 (ct4*fnc4(chn4)    }
                                         {     oper5 (ct5*fnc5(chn5)    }
                                         {         + ct6]              }
  end;  *)



  test_type = record
    tp_gen:byte;          { 0-patamar ;1-seno; 2-quadr.; 3-triang.; 4-aleatorio; 5-programado }
    tp_ctrl:byte;         { tipo de controle do teste: 0-deslocamento; 1 forca }
    ini_delay : single;   { define um atraso inicial em segundos}
    ini_phase : integer;  { fase inicial do sinal em graus }
    pause     : integer;  { pausa em segs entre ciclos }
    chn_assoc : byte;     { canal associado para sincronismo }

    total_ciclos:longint; { Total de ciclos ou blocos a executar antesw de parar }

    ini_offs,               { offset do sinal gerado }
    ini_ampl,             { amplitude inicial da onda }
    ini_min,
    ini_max,

    fin_ampl,             { amplitude final da onda }
    time_swp_ampl,       { tempo para ir da ampl.inicial ate ampl.final }
    ampl_rate   :single;  { incremento da amplitude no tempo }
    ampl_type   :byte;    { 0-unidirecional; 1-bidirecional }

    ini_freq,             { freq. inicial da onda }
    fin_freq,             { freq. final da onda }
    time_swp_freq,       { tempo para ir da freq.inicial ate freq. final }
    freq_rate   :single;  { incremento da frequencia no tempo }
    freq_type   :byte;    { 0-unidirecional; 1-bidirecional }

    duty_cicle:single;   { para onda quadrada }
    up_time,
    low_time:single;

    rampa:array[1..21] of ramp_step;

    file_name:shortstring; { arquivo p/ geracao aleatoria }
    log_name:shortstring; { arquivo p/ log do teste }

  end;

  canal_geracao_type = record
    ampl_ini,              // amplitude de geracao ou inicial
    ampl_fin,              // amplitude final para geracao de sweep
    ampl_time_swp,         // tempo para sweep desde amplitude inicial ate final
    ampl_rate:single;      // taxa de geracao de sweep de amplitude
    ampl_bi:boolean;

    freq_ini,              // freq. inicial da onda
    freq_fin,              // freq. final da onda
    freq_time_swp,         // tempo para ir da freq.inicial ate freq. final
    freq_rate   :single;   // incremento da frequencia no tempo
    freq_bi     :boolean;  // 0-unidirecional; 1-bidirecional

    offset:single;         // offset do sinal
    simetrico:boolean;     // indica se o sinal a ser gerado e simetrico
    ini_delay:single;      // Atraso inicial em segundos
    Fase_inicial:single;   // fase inicial na geracao do seno
    duty_cicle:single;     // duty cicle da onda quadrada
    dur_up,                // duracao para subida da rampa (em %)
    dur_down:single;       // duracao para descida da rampa (em %)


    reserv00:array[1..100] of byte;
  end;

  arr_geracao = array[1..MAX_CANAIS_DA] of canal_geracao_type;
  ptr_arr_geracao = ^arr_geracao;


  registro_arquivos_display = record
    file_ok:boolean;        { fHeader alocado }
    fHeader:ptr_file_head;  { header do arquivo lido }
    tp_arq:integer;          { tipo de arquivo: se aq128 aq32 ou rpc8 }
    pt_band:single;         { pontos do sinal por ponto do grafico }
  end;

  arr_registro_arquivos = array[1..MAX_CANAIS_DISPLAY] of registro_arquivos_display;

  registro_display = record
    regiao:byte;           { regiao grafico onde plotar o canal }
    DefasagemCanal:integer; { defasagem em dts do canal }
    CorGrafico:TColor;
    TipoGrafico:byte;
    TipoLinha:byte;

    reserv1:array[1..21] of byte;
  end;

  reg_Escala = record
     EscalaAuto,
     EscalaSimetrica,
     PoeEscala,
     PoeGrade:boolean;
     min,                    { ManualMinX e ManualMinY }
     max,                    { ManualMaxX e ManualMaxY }
     Delta:single;           { ManualYAxesTick, ManualYaxisLine e ManualYaxesTicknLine - x equiv.}
     NDivisoes:byte;
     TipoEscala:byte;
     multiplicador:integer;  { potencia de 10 para a escala }
     Inverte:boolean;
     corEscala:TColor;       { XAexsColor e YAxesColor }

     cdecim:byte;
     Ndecadas:byte;
     { para eixos y }

     UsaEscalaIndiv:boolean; { usa a escala Y individual }
     Porcent:single;
     EscalaDireita:byte;
     FixaPorc:boolean;

     reserv02:array[1..21] of byte;
  end;



  reg_config_grafico = record
    identif:string[6];
    linhas,colunas:byte;

    tipo_arquivo,            { 0: tempo; 1:autoespectro; 2:cross-especrto; 3:coerencia; 4 f.transf }
    tipo_grafico:byte;   { 0-tempo;  1-amplitude;    2 fase; 3-amplitude e fase; }

    sobrepoe_graficos:boolean;
    grafico_sel:array[1..16] of registro_display;

    UsaEixoXTempo:boolean;
    canal_X:integer;
    Tempo_inicial,Tempo_final:single;

    max_canais:byte;
    dimensiona_automatico:boolean;
    SeparadorDeRegiao:byte;            { MultiAxesSeparator }

    EscalaLinearYGlb:byte;

    EscalaX:array[1..4] of reg_Escala;  { 0-inferior; 1-superior }
    EscalaY:array[1..16] of reg_Escala; { }

    TamanhoGeralFonte:byte;        { FontSize }
    EscalaFonteGeral1:single;      { FontSizeGlobalCntl - single de 0.5 a 1.5 }
    EscalaFonteTitulo:single;      { FontSizeTitleCntl }
    CorFundoGrafico:TColor;        { GraphBackcolor }
    CorFundoExterno:TColor;        { DeskColor }
    CorSombraGrafico:TColor;       { ShadowColor }
    CorTexto:TColor;               { TExtColor }
    CorYGlobal:TColor;
    UsaCorYGlobal:boolean;

    CorGrade:TColor;                { GraphForeColor }
    MostraGrade:byte;               { GridLineControl;   0- X e Y; 1- So X; 2- So Y;  3 - Nenhuma }
    TipoLinhaGrade:byte;            { GridStyle }
    GradeFrente:boolean;            { GridInFront }

    Titulo,SubTitulo,TituloJanela:string[100];

    FonteTitulo,
    FonteSubTitulo,
    FonteGrafico:reg_Estilo;

    CorMatriz:array[1..4] of TColor;
    MatrizCorFundo:TColor;

    NBandasHistogramas:integer;
    TipoHistograma:integer;
    TipoTracado:integer;
    NDecadasGlobal:byte;

    ModoFTrans:boolean;
    reserv0:array[1..399] of byte;
  end;
{  ptr_reg_config_grafico= ^reg_config_grafico; }
//********************************************************************************
///
//  registro de configuracao do sistema
//
//********************************************************************************

  ST9000_chn_descriptor = record
{    descriptor:NomeString;       // ad channel descriptor
    mnemo:MnemoString;           // Mnemonico do Canal
    seq:byte;                    // Logical Aquisition Sequency}

//**
//    active:boolean;              // True - Active; False- Not Active
//    unid:UnidString;             // ad channel unit

    type_chn:byte;               // 0:rack ; else External                        *** ok

{    gage_gain:byte;              // gage gain
    gage_excit:byte;
    gage_calib:byte;
    gage_freq:integer;           // gage cut frequency
    ganho_rvdt:single;
    filt_rvdt:integer;

    bloq_can:boolean;
}
{    f_scale:single;              // channel Full Scale

    gage_val:single;             // resistencia do gage
    gage_factor:single;          // --
    gage_bridge:byte;            // 1-1/4; 2-1/2; 3-1/1
    conv_factor:single;          // Factor from Ue to eng. Unit.
    max_value:single;            // Max. Value Estimate
    gage_rel:byte;               // 1-min. gain; 2-min. excit.; 3:+- mean


    gage_ok:boolean;}
{    calib:byte;
    gage_ok:boolean;}

    reserv00001:array[1..10] of byte;
  end;

  ST9000_arr_chn = array[1..16] of ST9000_chn_descriptor;

  ST9000_registro = record
    Porta_Serial:byte;
    RackOk:boolean;
    leds_lig:boolean;
    tp_ganho,
    tp_resist:byte;
    canal:ST9000_arr_chn;
  end;

  ST9000_arr = array[1..4] of ST9000_Registro;

  ptr_ST9000_arr = ^ST9000_arr;


//***************************************************************
// registros para display da aquisição e do RMS da durabilidade



//******************************************
// registros do display grafico

  axes_type = record
    ad_ass:byte;       // sempre relacionado ao AD do display digital

    limites:lim_type;
    c_dec:byte;
    n_div:byte;
    passo:single;
    fat_div:single;
    fixa_passo,
    PoeGrade,
    PoeEscala,
    EscalaAuto,
    EscalaSim,
    plt_faixas:boolean;
    TipoEscala:byte;
    nDecadas:byte;

    tpLinha:integer;
    CorGrf:TColor;
  end;


  reg_grafico = record
    sobrep:boolean;
    dt_clear:integer;        //  tempo p/limpar grafico em modo XY
    pt_alisa:byte;

    tp_disp:byte;            // 0-xt; 1-xy; 2-xy2; 3-xy3 4-xy4; 5-xy5
    trg_actv:boolean;
    trg_tipo :byte;             // 0- subida; 1-descida
    trg_level:single;

    TipoLinhaGrade:integer;
    CorGrade,
    CorAtual,
    CorEscalaFundo,
    CorEscala,
    CorGraficoFundo:TColor;
    CorGrafico:array[1..MAX_CANAIS_DISPLAY] of TColor;
    tpLinha:array[1..MAX_CANAIS_DISPLAY] of integer;

    linhas,colunas:array[0..5] of byte;
    TotSel:array[0..5] of byte;                               // total de canais selecionados
    SeqSel:array[0..5,1..MAX_CANAIS_DISPLAY] of byte;          // Sequencia dos canais selecionados
    axes_xty:array[0..5,-1..MAX_CANAIS_DISPLAY] of axes_type;  // 0:xt;1:xy; --- (-1):eixo X; 0:sobreposto; 1-16: eixos Y

    reserv00:array[1..100] of byte;
  end;


  reg_RMS_Plot = record
    poe_legenda:boolean;
    cor:TColor;
  end;
  arr_reg_RMS_Plot = array[1..16] of reg_RMS_Plot;

  //**************************************
  HBMHardware = record
    Ativo:boolean;                         //  1 byte
    descricao:string[15];                  // 16 bytes
    Tipo:integer;                          //  4 bytes
    Comm:integer;                          //  4 bytes
    Endereco:string[15];                   // 16 bytes
    BaudR:byte;                            // baudRate da Serial -> index da lista
    nDevID:byte;                           // indice do device
    reserv:array[1..12] of byte;           // 12 bytes
  end;                               // Total: 55  bytes

  HBMConfigType = record
    ident:string[4];                                  // 5 bytes-> contem HBM0
    Hard:array[1..MaxEquipamentosHBM] of HBMHardware; // 220 bytes
  end;
  //**************************************



{  reg_iteracao = record
    Exp_Name,
    Des_Name,
    Fil_Name,
    DRI_Name,
    RSP_Name:shortstring;
   // Fil_OK:boolean;
   // FRF_Recalcular:boolean;
    Itera_Atu,
    Itera_Max:integer;
  end;     }




  reg_configuracao = record
    nc_da       :byte;            // numero de canais DA configurados
    nc_ad       :byte;            // numero de canais AD configurados
    freq_amost  :single;          { frequencia de amostragem }
    npt_frame   :byte;            { pontos por frame no tempo : 0-1024, 1-1024, 2-2048 3-4096 4-8192 }
    dur_teste   :single;          // duracao programada do teste
    descricao   :arr_string10;
    dirTeste    :shortstring;
    fName       :shortstring;
    FullFrames  :boolean;
                                  // indica se vou ter frames completas
    canais_DA:arr_chn_da;
    canais_ad:arr_cnf_chn_ad;

    deriv:reserv_deriv;

    grafico:reg_config_grafico;   // configuracao do display de sinais temporais

    geracao:arr_geracao;           // parametros para geracao regular
    senha1,senha2:string[7];            // 2*8 = 16 bytes


    // parametros de plotagem do grafico RMS

    FRF_grafico:reg_grafico;     // configuração do gráfico durante FRF e iteração

    RMS_fundo,RMS_Grade,
    RMS_fEscala,RMS_escala:TColor;
    RMS_PoeGrade:boolean;
    RMS_Grafico:arr_reg_RMS_Plot;

    // configuração para Iteração
    Ganho_Ini:word;
    Filtrar_RSP:boolean; // Filtrar RSP a cada Iteração
    Recalc_FRF: boolean; // recalcular FRF a cada iteração
    Itera_Atu:byte;
    Itera_Max:byte;
    Pausa_Loop:boolean;
    Inicio_Itera:byte;

    Reserv0004: array[1..292] of byte;
//    Reserv00: array[1..300] of byte;
    HBM:HBMConfigType;
    Reamostrar_Arq:boolean;
    F2M_metodo:byte;
    reserv0001:array[1..457] of byte;

  end;
  ptr_reg_configuracao = ^reg_configuracao;

  reg_fileNames = array[1..13] of shortstring; // 1 - Last RSP; 2 - Last DRI; 3-Last FRF; 4-Last EXP; 5-Last DES

  type_lista_arquivos = array[1..128] of shortstring;
  type_lista_canais = array[1..200,1..3] of byte;   { o elemento 3 uso para matrizes }
  Type_Lista_Graficos = array[1..MAX_CANAIS_DISPLAY,1..2] of byte;


  aux_type_zoom = record
    total_pt:integer;
    Canal:integer;
    scal_auto:boolean;
    Valx_ini,deltx:single;
    miny,
    maxy:single;
    band_ini,band_fin:integer;
    com_min_max:boolean;
    data_ok:boolean;
    vet0:p_arr4096;
    vet1:P_Spectrum;
  end;

  type_zoom_reg = record
    TotCan:integer;
    xmin,xmax:single;
    graf:array[1..MAX_CANAIS_DISPLAY] of aux_type_zoom;
  end;


  type_param_calculo = record
    tipo_entrada:integer;   { 1:rsp; 2:dri; 3:err; 4:cor }
    tipo_calculo:integer;   { 1:PSD; 2; cross; 3: coerencia }
    Tipo_Espectro:integer;  { }
    porc_Overlap:integer;
    Tipo_Janela:integer;
    npt_calculo:integer;
    noise_floor:single;
    infile1,infile2,outfile:shortstring;
    all_file1:boolean;
    pt_ini,pt_fin:integer;
    tot_sel1,tot_sel2:byte;
    can_sel1,can_sel2:byte_arr128;
    nbandas:byte_arr128;
    FEscalaMax:single_arr128; { o valor a remover no calculo da  media a remover }
    FEscalaMin:single_arr128; { o valor a remover no calculo da  media a remover }
//    FEscalaSel:single_arr128; { o valor a remover no calculo da  media a remover }
    Bool_arr1:bool_arr128;
    RemoveValor:bool_arr128;
    IncluiCanal:bool_arr128;

    aux_descricao:arr_string10;

    TotalBlocos:integer;
    PontosBloco:integer;      { tambem pontos a pular }
    PontosTapper:integer;     

    sel_inicial,sel_final1:array[1..20] of single;


    selFrame:array[1..32000] of boolean;   { true - blocos a remover }

    // parametros para cpmbinar/escalar dados

    OptComb:integer;
    ValR,ValS,ValK:single_arr128;

    { parametros para selecao de canais e multiplos arquivos }

    Total_Arquivos,Total_Canais:integer;

    arquivos_sel,arquivos_dest:type_lista_arquivos;
    canais_sel:type_lista_canais; {0:arquivo; 1-canal do arquivo 2:no' }

    { parametros para calculo da roseta }

    tp_roseta:byte;
    unid_tensao:UnidString;
    Modulo_E:single;
    Coef_poisson:single;
    dira,dirb,dirc,dird:byte;

    AbreGrafico:boolean;

    { parametros para calculo de ordem }

    val_inicial,val_final,val_passo:single;
    canal_ref,tipo_ref,grau_ordem:integer;
    df_calc:integer;
    TapperInicial:boolean;
    PtTapper:integer;


    // geracao de sinais regulares

    Duracao_tot:single;
    FreqAmost:single;

    // para analise do diretorio

    TodoDiretorio:boolean;
    total0:integer;
    SobrepoeArq:boolean;

    GanhoInicial:word;
    // indicativo de calculo de rainflow de multiplos canais
    Mult_Rainflow:boolean;

    reserv001:array[1..20] of byte;


  end;

  ptr_param_calculo = ^type_param_calculo;
  




//******************************************************************************
// parametros de geracao aleatoria

  PGeraCanal = record
    Nome:NomeString;       { nome do canal }
    unid:UnidString;       { Unidade de engenharia do canal }
    mnemo:MnemoString;     { Mnemonico do Canal }
    escala_v00:single;     { Valor de Engenharia para 0 Volts }
    escala_v10:single;     { Fundo de escala do canal para 10 Volts desejado }

    comp_DC:single;    { offset do sinal. por enquanto 0 }
    usa_3sig:boolean;
    sigma3:single;
    usa_exp:boolean;   { utilizar expoente para geracao ou usar curva por pontos }
    n_exp:single;      { expoente para geracao }
    np_canal:integer;
    ini_val:single;
    PSD0:array[1..2,1..64] of single; // 1-freq; 2-amplitude
  end;


  ParametrosGeracao = record
    fname:shortstring;
    descricao:arr_string10; {ay[1..10] of string;}
    nchn:integer;
    freq_amost:single;
    pt_Frame:integer;
    nframes:integer;
    nrepet:integer;
    tpGeracao:byte;
    pgeracao:array[1..16] of PGeraCanal;
  end;

  Ptr_ParametrosGeracao = ^ParametrosGeracao;



  filter_reg = record
              descri:string[6];
              nchn:integer;
              Freq_amost:single;
              desc1:arr_string10;

              fband : array [1..128] of integer;                     { @128 number bands to zero max is 8 }
              reserv: array [1..128] of single;
              filterband: array [1..128,1..16,1..3] of single;          { @128 bands to zero }
              reserv01:array[1..500] of byte;
            end;

  ptr_filter_reg = ^filter_reg;




//*********************************************************************************
//*********************************************************************************
//  Arquivos de durabilidade
//*********************************************************************************
//*********************************************************************************

  reg_passo_dur = record
                     drv_sel , des_sel:boolean;
                     drv_freq, des_freq:single;
                     drv_np,   des_np  :single;
                     drv_nc,   des_nc  :integer;
                     drv_name, des_name:shortstring;
                     pRepeat:integer;
                     pTotal:integer;
                     toler:integer;
                     acao:byte;
                     equiv_k:single;
                     dur_file:single;
                     reserv:array[1..8] of byte;
                   end;

  reg_bloco_dur = record
                    bRepeat:integer;
                    bTotal:integer;
                    iPassos:integer;
                    TPassos:integer;
                    dur_bloco:single;
                    reserv:array[1..8] of byte;
                    Passo: array[1..32] of reg_passo_dur;

                  end;

  durab_reg = record
                descri:string[6];
                use_desejado:boolean;          // usa desejado ou nao
                Global_Count:integer;
                Global_Total:integer;         //total  de repeticoes globais
                equiv_desc:NomeString;
                equiv_unid:UnidString;
                equiv_k:single;
                equiv_ini:single;
                iBlocos:integer;
                tBlocos:integer;
                dur_Total:single;

                Bloco:array[1..32] of reg_bloco_dur;
                reserv0:array[1..40] of byte;

              end;

  ptr_durab_reg = ^durab_reg;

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
//  Formato DIADEM
//*********************************************************************************
//*********************************************************************************


  head_diadem = record
    desc:array[1..120] of char;
  end;

  chan_diadem = record
  end;

  double_arr1024 = array[1..1024] of double;
  ptr_double_arr1024 = ^double_arr1024;

  vetor_r48   = array[1..32768] of Real48;
  vetor_byte  = array[1..65356] of byte;
  ptr_vetor_byte  = ^vetor_byte;


//*********************************************************************************
//*********************************************************************************
//*********************************************************************************
//*********************************************************************************
  TypeSeveridade = record
    Porcento:single;

    CurvaDano:integer;
    FreqIni,FreqFin:single;

    RefName,DataName:shortstring;
    FileRefOK,FileDataOK:boolean;
    RefCan,DataCan:integer;
//    CalcVal :array [0..3] of boolean; //0-Dano, 1-RMS, 2-RMS_PSD, 3-PSD
//    CalCData:array [0..3] of boolean; //0-Dano, 1-RMS, 2-RMS_PSD, 3-PSD
    Toler   :array [0..3] of single;  //0-Dano, 1-RMS, 2-RMS_PSD, 3-PSD
    TipoToler: array[0..4] of integer;
    RefOK,DataOK: array[0..4] of boolean;
    RefVal,DataVal:array[0..4] of single;

    reserv:array[1..500] of integer;
  end;

  arrSeveridade = array[0..2] of TypeSeveridade;






var

// Variaveis de controle de aquisicao, comuns para Aquisi e HBM

  AD_nBuff,              // AD_nbuff-buffer atual de AD
  AD_Save:integer;       // ultimo buffer salvo

  TesteIniciar,
  TesteRodando,
  First_Buffer,
  Data_Overrun,
  TesteTerminado:boolean;

  StatusTeste:byte;

  Last_Ponto_Pos,
  Total_Pontos_Aquisicao:integer;

  pos_data_in:integer;                     // posicao do ponteiro no buffer -Byte(Aquisi) inteiro(HBM)
  Pontos_Transferidos:integer;             // pontos inteiros amostrados
  Last_pontos:integer;                     // ultima contagem de pontos amostrados para verificar se não estou com aquisição parada
  satura_pontos:integer;                   // contador para verificar se pontos_amostrados estao acontecendo

  Total_Canais_Detectados:integer;
  Total_Canais_Ativos:byte; // integer;

  Aquisicao_Spectra:boolean;  // true aquisicao Spectra - False HBM

//**************************************************************

  First_Conf_Rack:boolean;

  total_arquivos_abertos:integer; { variavel auxiliar para indicar quantos arquivos estao abertos no momento }

  conf_system:ptr_reg_configuracao;
  conf_ST9000:ptr_ST9000_arr;
  dir_instalacao:string;

//  conf_itera:reg_iteracao;


  MeuFileName:string;

  DisplayName:array[1..8] of string;
  Tipo_Display:array[1..8] of byte;
  TotalJanelas:byte;

  Com_Hardware:boolean;

  LastFileName:reg_fileNames; // 1 - Last RSP; 2 - Last DRI; 3-Last FRF; 4-Last EXP; 5-Last DES ;
                              // 6:-Last FIL ; 7- Last Err ;  10 -dur file

  com_Fat2Mat:boolean;
  reg_Fat2Mat_head:ptr_Fat2Mat_Head;
  reg_Fat2Mat_arr :ptr_Fat2Mat_arr;

// variavel setada no inicio do .DPR

  Tipo_sistema:integer;  // 1 - RPCPC-2000;  2- AQUISI-2000
  em_desenvolvimento:boolean;

  str_programa:string;
  usuario:integer;                  // 40 - Bosch; 30,31,32 - Mercedes;   41,42,43- daimler com MGC; 50-Volvo ; 51 MWM ; 60-Fiat em Demonstracao

  Max_Canais_AD_Ativos:integer;


  Sem_Chave:boolean;
  Versao_Demo:boolean;
  Habilitar_HBM:boolean;
  Habilitar_Severidade:boolean;
  RealTime_Rainflow:boolean;

implementation

var i1:integer;
begin
  fillchar(LastFileName,sizeof(LastFileName),0);
  for i1:=1 to 8 do
  begin
    DisplayName[i1]:='';
    Tipo_Display[i1]:=0;
  end;

  ReportMemoryLeaksOnShutdown:=true;

  TotalJanelas:=0;

  Com_Hardware:= true; // false;
  dir_instalacao:='';

  com_Fat2Mat:=true;

  em_desenvolvimento:=  false;  //    true; //
  Versao_Demo:=false;                // Em_Desenvolvimento;


  str_programa:='';
  usuario:=0;

  Sem_Chave :=  true; //    false; //

  Habilitar_HBM:=  true; //  false;  //
  Habilitar_Severidade := true;      //false;

  RealTime_Rainflow:=false;

//  usuario:=51;     //  so para MWM
//  usuario:=52;     //  so para Daimler com RPC8

  case usuario of
    51:Sem_Chave:=true;
    52:Sem_chave:=true;
  end;

  first_conf_Rack:=true;

  Max_Canais_AD_Ativos:=128;


  if Versao_demo then Sem_Chave:=true;

  Aquisicao_Spectra:=true;



end.
