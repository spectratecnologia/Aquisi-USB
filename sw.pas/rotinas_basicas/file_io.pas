unit file_io;

interface

uses Dialogs,structure;

function  rewrite_file(var fl1:file; fname:string; echo1:boolean):boolean;
function  reset_file(var fl1:file; fname:string; echo1:boolean):boolean;
procedure close_file(var fl1:file);

function  erase_file  (fname:string):boolean;
function  rename_file (fname1,fname2:string):boolean;
function  seek_file   (var fl1:file;lpos:longint; fname:string; echo1:boolean):boolean;
function  close_open_file(var fl1:file; fname:string):boolean;

procedure InicializarParametros(reg1:ptr_param_Calculo);
procedure inicializar_header_file(tip1:byte; regh: ptr_file_head);
procedure inicializar_header_aquisi(regh:ptr_head_aquisi);
procedure inicializar_header_rpc8(regh:ptr_head_rpc8);

function  ler_header      (echo1:boolean; tip_arq:integer; var fl1:file; h1:ptr_file_head ;fname:string; var versao:integer):boolean;
function  escrever_header  (var fl1:file; h1:ptr_file_head ;fname:string; echo:boolean):boolean;

function  ler_dados_tempo ( versao:integer; h1:ptr_file_head; d1:ptr_vetor_dados;
                            blc0:longint; fname:string; var fl1:file; echo1:boolean):boolean;
function  escrever_dados_tempo ( pos1:integer; var fl1:file; d1:ptr_vetor_dados; fname:string; echo1:boolean):boolean;
function  escrever_dados_tempo_int (pos1:integer; var fl1:file; d1:ptr_ivetor_dados; fname:string; echo1:boolean):boolean;

function  Verificar_FEscala_arquivo(fname:string):boolean;

function  ler_dados_frequencia      (tip1:integer; coluna,linha:integer; dat1:p_spectrum; hd01:ptr_file_head; fname:string; var fl1:file):boolean;
function  escrever_dados_frequencia ( pos0:longint; h1:ptr_file_head; d1:p_Spectrum;
                                    fname:string; echo1:boolean; var fl1:file):boolean;

function  ler_dados_TLevel     (d1:ptr_level_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
function  Escrever_dados_TLevel(d1:ptr_level_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;

function  ler_dados_Estatisticas(d1:ptr_stat_type; blc1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
function  Escrever_dados_Estatisticas(d1:ptr_stat_type; blc1:integer; fname:string; var fl1:file; echo1:boolean):boolean;

function  ler_dados_Rainflow     (d1:ptr_rain_type; chn1,tp1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
function  Escrever_dados_Rainflow(d1:ptr_rain_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;


procedure inicializar_registro_grafico(var regg:reg_config_grafico);

procedure inicializar_registro_configuracao(regc:ptr_reg_configuracao);
function  ler_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean):boolean;
procedure gravar_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean);


function  ler_configuracao_grafico(var regg:reg_config_grafico; get_fname:boolean):boolean;
procedure gravar_configuracao_grafico(var regg:reg_config_grafico; get_fname:boolean);

procedure inicializar_registro_arquivos(var reg1:arr_registro_arquivos);


procedure inicializar_registro_ST9000(regc:ptr_ST9000_arr);
function  ler_registro_ST9000(regc:ptr_ST9000_arr; get_fname:boolean):boolean;
procedure gravar_registro_ST9000(regc:ptr_ST9000_arr; get_fname:boolean);


procedure reamostrar_arquivo_lowFreq(nm1:string);

procedure Acessar_Last_FileName(is_read:boolean);


function  Ler_SeveridadeFile(get_fname: boolean; var reg1: arrSeveridade): boolean;
function  Salvar_SeveridadeFile(get_fname:boolean; var reg1:arrSeveridade):boolean;
procedure Clear_Severidade(n1:integer; var reg1:arrSeveridade);


implementation

uses SysUtils,dialogos_uteis,Graphics,rotinas_uteis,rack_basicas;



{$I-}

procedure close_file(var fl1:file);
var ior:integer;
begin
  CloseFile(fl1);
  ior:=ioresult; { desprezo ioresult }
  if (ior=0) then dec(total_arquivos_abertos);
end;

function rewrite_file(var fl1:file; fname:string; echo1:boolean):boolean;
var ior:integer;

begin
  rewrite_file:=false;
  if fname='' then ior:=90
  else
  begin
    AssignFile(fl1,fname);
    reset(fl1,1);
    if (ioresult=0) then
    begin
      CloseFile(fl1);
      ior:=ioresult; { desprezo ioresult }
      if echo1 and (ior=0) then
        if not confirmar_acao(fname+' existe.','','Sobreescreve o arquivo existente?') then exit;
    end;

    rewrite(fl1,1);              ior:=ioresult;
  end;
  if (ior<>0) then mensagem_erro(ior,'Erro Acessando Arquivo: ','" '+fname+' "');
  rewrite_file:= (ior=0);
  if ior=0 then inc(total_arquivos_abertos);
end;

function reset_file(var fl1:file; fname:string; echo1:boolean):boolean;
var
  ior:integer;

begin
  { devo checar se o arquivo ja esta aberto }

  if fname='' then ior:=100
  else
  begin
    assignFile(fl1,fname);
    reset(fl1,1);                ior:=ioresult;
  end;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');

  reset_file:= (ior=0);
  if ior=0 then inc(total_arquivos_abertos);
end;

function erase_file(fname:string):boolean;
var fl1:file;
begin
  assignFile(fl1,fname);
  erase(fl1);
  erase_file:= (ioresult=0);
end;

function rename_file(fname1,fname2:string):boolean;
var fl1:file;
begin
  assignFile(fl1,fname1);
  rename(fl1,fname2);
  rename_file:=ioresult=0;
end;

function seek_file(var fl1:file;lpos:longint; fname:string; echo1:boolean):boolean;
var ior:integer;
begin
  seek(fl1,lpos);  ior:=ioresult;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');
  seek_file:=(ior=0);
end;


function close_open_file(var fl1:file; fname:string):boolean;
var ior:integer;
begin
  close_open_file:=false;
  close(fl1);     ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'')
  else
  begin
    reset(fl1,1); ior:=ioresult;
    if (ior<>0) then mensagem_erro(ior,fname,'')
    else close_open_file:=true;
  end;
end;


procedure InicializarParametros(reg1:ptr_param_Calculo);
var i1:integer;
begin
  fillchar(reg1^,sizeof(reg1^),0);
  with reg1^ do
  begin
    tipo_entrada:=1;   {1:rsp ; 2:dri; 3:err; 4:cor }
    tipo_calculo:=1;   { 1:PSD; 2; cross; 3: coerencia }
    Tipo_Espectro:=1;
    Porc_Overlap:=0;
    Tipo_Janela:=1;
    npt_calculo:=1;
    noise_floor:=50;

    infile1:='';
    infile2:='';
    outfile:='';
    
    all_file1:=true;
    pt_ini:=0;
    pt_fin:=0;
    tot_sel1:=0;
    tot_sel2:=0;
    for i1:=1 to 128 do
    begin
      can_sel1[i1]:=0;
      can_sel2[i1]:=0;
      nbandas[i1]:=0;
      FEscalaMin[i1]:=0;
      FEscalaMax[i1]:=0;
//      FEscalaSel[i1]:=0;
      Bool_arr1[i1]:=false;
      RemoveValor[i1]:=false;
      IncluiCanal[i1]:=true;
    end;
//    for i1:=1 to 5 do aux_descricao[i1]:='';

    TotalBlocos:=0;
    PontosBloco:=1024;
    PontosTapper:=102;

    for i1:=1 to 20 do
    begin                          
      sel_inicial[i1]:=0;
      sel_final1[i1]:=0;
    end;
//    fillchar(selFrame,sizeof(selFrame),0);

    // parametros para combinar/escalar dados

    OptComb:=0;

    for i1:=1 to 128 do
    begin
      valR[i1]:=1;
      valS[i1]:=1;
      valK[i1]:=0;
    end;

    { parametros para selecao de canais }

    Total_Arquivos:=0;
    Total_Canais:=0;

    for i1:=1 to 100 do arquivos_sel[i1]:='';
    fillchar(canais_sel,sizeof(canais_sel),0);

    tp_roseta:=0;
    unid_tensao:='';
    Modulo_E:=21000;
    Coef_poisson:=0.3;
    dira:=0;
    dirb:=0;
    dirc:=0;
    dird:=0;

    AbreGrafico:=false;

    val_inicial:=0;
    val_final:=0;
    val_passo:=0;
    canal_ref:=0;
    tipo_ref:=0;
    grau_ordem:=0;
    TodoDiretorio:=false;
    Total0:=0;

    for i1:=1 to 20 do reserv001[i1]:=0;

  end;
end;




procedure inicializar_registro_ad(n1:byte; var ad_reg:channel_ad_cnf);
var i2:integer;
    s1:string;

begin
  fillchar(ad_reg,sizeof(ad_reg),0);
  with ad_reg do
  begin

    str(n1:3,s1);   TiraEspacos(s1);
    Nome:='Descrição do Canal AD'+s1; { nome do canal }
    unid:='Volts';                  { Unidade de engenharia do canal }
    mnemo:='CanalAD'+s1;             { Mnemonico do Canal }
    escala_v00:=0;                 { Valor de Engenharia para 0 Volts }
    escala_v10:=10;                  { Fundo de escala do canal para 10 Volts desejado }
    c_dec:=1;                       { casas decimais para display }

    pt_calib:=0;                    { 0- sem curva de calibracao do canal; >0 total de pontos validos da curva }
    for i2:=1 to 21 do
      with curva_calib[i2] do       { curva de calibracao }
      begin
        val_teor:=0;      { valores teoricos      }
        val_real:=0;      { valores reais medios  }
        erro_alea:=0;     { Erro aleatorio(repetitividade) }
      end;

    for i2:=1 to 6 do stat[i2]:=0; { estatisticas globais do canal  }
    dt_min:=0;          { instante do valor minimo do arquivo }
    dt_max:=0;          { instante do valor maximo do arquivo }
    saturou:=false;     { indica se o sinal passou acima de 9,5 Volts }

    { caracteristicas dos modulos condicionadores quando associados ao canal }

    tipo_modulo:=0;     { tipo do modulo  }
    cod_placa:=0;       { codigo da placa do modulo }
    ns_placa:='';                        { numero de serie da placa }
    for i2:=1 to 3 do data_calib[i2]:=0; { data da calibracao do canal }
    for i2:=1 to 8 do reg_hard[i2]:=0;   { copia dos registradores de hardware; varia de acordo com o tipo do modulo}
    tipo_filtro:=0;                      { topologia do filtro; 0=Butterworth; 1=Chebishev; 2=Bessel }
    for i2:=1 to 4 do freq_corte[i2]:=0; { Valores das frequencias de corte definidas neste canal }
    rcalib:=0;                  { resistor de calibracao utilizado }
    bridge:=0;          { 0:transdutor; 1-completa; 2- meia ponte; 4:1/4 ponte }
    sensib:=1;          { sensibilidade p/transdutor }
    rgage:=120;           { resistencia do gage }

    conv_factor:=1;       { fator de conversao de ue para unid. engenharia }
    f_escala_Total:=10;   { fundo de escala total de transdutor }
    ganho1:=1;             { ganho do condicionador do canal }
    excitacao:=1;         { excitacao do condicionador do canal }

    tp_termopar:=0;       { tipo de termopar quando aplicavel }

    water_real:=0;        { maximo da parte real do water-fall }
    water_comp:=0;        { maximo da parte complexa do waterfall }

    Remove_ofse_inicial:=false;      { indica se o offset inicial deve ser removido ou foi removido }
    offset_inicial:=0;               { valor do offset removido }

    // parametros para rack st9000

    nCriterio:=0;
    nGanho:=0;
    nResCalib:=0;
    VMaximo:=0;
    nRack_ass:=0;
    nexcita:=0;
    nfiltro:=40;
    aux_byte01:=0;

    zero1:=0;

    tp_gage:=0;
    gage_factor0:=2.00;
    un_sens0:=0;
    boolean001:=false;
    f_corte:=0;
    gage_gain:=0;

    aux_real0:=0;
    aux_real1:=0;
    aux_byte0:=0;
    Aux_byte1:=0;
    aux_int0:=0;
    gage_ok:=false;
    type_st9000:=0;
    ST9000_ok:=false;
    for i2:=1 to 50 do reserv003[i2]:=0;
  end;


end;



procedure inicializar_header_file(tip1:byte; regh: ptr_file_head);
var i1,i2:integer;
begin
  fillchar(regh^,sizeof(regh^),0);
  with regh^ do
  begin
    case tip1 of
      1:ident     :='RPCWI1';             // valor dos canais inteiro
      2:ident     :='RPCWR1';               // valor dos canais real
    end;


    for i1:=1 to 10 do descricao[i1]:='';
    tipo_arqu:=0;
    nc:=0;
    nc2:=0;
    np:=0;
    dt:=0;
    df:=0;
    freq_amo:=0;
    tot_fr:=0;
    
    for i1:=1 to MAX_CANAIS_AD do inicializar_registro_ad(i1,desc_can[i1]);

    avisa_corr:=false;
    val_corrig:=false;
    stat_w_size:=1024;

    for i1:=1 to 50 do
      with eventos1[i1] do
      begin
        descricao:='';
        dt:=0;
      end;
    mult_estat:=1;

    pt_frame:=1; { pontos por frame na geracao }

    for i1:=1 to 16 do
      for i2:=1 to 256 do deriv[i1,i2]:=0;

    nrepet:=0;

    valor_ini:=0;
    tipo_ref:=0;
    delta_rpm:=0;
    aux_chn:=0;

    aux1:=0; aux2:=0; aux3:=0; aux4:=0;

    fillchar(reserv00001,sizeof(reserv00001),0);
//    for i1:=1 to 512 do reserv00001[i1]:=0;
  end;
end;


procedure inicializar_header_aquisi(regh:ptr_head_aquisi);
var i1,i2:integer;
begin
  fillchar(regh^,sizeof(regh^),0);
  with regh^ do
  begin
    ident:='RPCAQ2';
    for i1:=1 to 5 do file_desc[i1]:='';
    file_type:=10;
    npon:=0;
    nchn:=0;
    dt:=0;
    df:=0;
    nyq:=0;
    for i1:=1 to 32 do
      with chn_desc[i1] do
      begin
        name:='';
        unid:='';
        f_scale:=0;
        for i2:=1 to 6 do stat[i2]:=0;

        cutoff:=0;
        gain:=0;
        type_chn:=1;
        gage_cutoff:=0;
        gage_gain:=0;

        dt_min:=0;
        dt_max:=0;

        ofse_ini:=0;
        ofse_ad:=0;

        gage_excit:=0;
        gage_calib:=0;

        for i2:=1 to 2 do extra02[i2]:=0;
      end;

    rnf_tp:=0;
    tot_pw:=0;

    head_statist:=0;

    tot_fr:=0;
    max_ampl:=0;      { maxima amplitude para waterfall }
    max_real:=0;      { maximo parte real - waterfall }
    max_comp:=0;      { maximo parte complexa - waterfall }
    stat_w_size:=0;
    rnf_repet:=1;
    for i1:=1 to 75 do extra[i1]:=0;
  end;
end;


procedure inicializar_header_rpc8(regh:ptr_head_rpc8);
var i1:integer;
    s1:string;

begin
  fillchar(regh^,sizeof(regh^),0);
  with regh^ do
  begin
    ident  :='RPCPC1';
    titulo :='';                                { file descriptor }
    tipo   :=10;                                { 10 for TH and 1 for repeats to make 11 for 1 rept }
    np     :=0;                                 { total # of points in the file or # lines in matrix}
    nc     :=0;                                 { # of channels or rows and columns. 202 is 2x2 }
    dt     :=0;                                 { time between points }
    df     :=0;                                 { change in frequency }
    nyq    :=0;                                 { nyquist }
    for i1:=1 to 8 do
    begin
      f_scale[i1]:=10;                          { full scale values }
      offset [i1]:=0;                           { tape offset for time history or full scale in matrix}
      str(i1:1,s1);
      nome[i1]:='Canal '+s1;                    { channel descriptors }
      unid[i1]:='Volts';                        { engineering units }
      cutoff[i1]:=0;                            { cutoff frequencies }
      fil_gain[i1]:=0;                          { gain amplitudes }
    end;
    for i1:=1 to 292 do extra1[i1]:=0;           { unused data }
  end;
end;



function ler_header (echo1:boolean; tip_arq:integer; var fl1:file; h1:ptr_file_head ;fname:string; var versao:integer):boolean;

var ior:integer;
    i1,i2,tipo:integer;
    auxs:string[6];
    aux_h1: ptr_file_head;
    aux_h2: ptr_head_aquisi;
    aux_h3: ptr_head_rpc8;

begin
  ler_header:=false;
  if not seek_file(fl1,0,fname,true) then exit;

  blockread(fl1,auxs,sizeof(auxs));  { leio para ver qual o formato do arquivo }
  ior:=ioresult;
  if (ior<>0) then
  begin
    mensagem_erro(ior,fname,'');
    exit;
  end;
  setlength(auxs,6);

  tipo:=0;
  if (auxs='RPCAQ3') or (auxs='RPCWR1') or (auxs='RPCWR2') then tipo:=1
  else if auxs='RPCWI1' then tipo:=4
  else if auxs='RPCAQ2' then tipo:=2
  else if auxs='RPCPC1' then tipo:=3
  else
  begin
{    setlength(auxs,5)
    if auxs='ORMAT' then tipo:=4
    else}
    ior:=100;
    mensagem_erro(1000,'Formato do Arquivo Inválido:',fname);
  end;

  if tipo>0 then
  begin
    if not seek_file(fl1,0,fname,true) then exit;

{    if tipo=4 then
    begin


    end;}


    new(aux_h1);
    new(aux_h2);
    new(aux_h3);
    inicializar_header_file(2,h1);

    case tipo of
      1,4: blockread(fl1,aux_h1^,sizeof(aux_h1^));
      2: blockread(fl1,aux_h2^,sizeof(aux_h2^));
      3: blockread(fl1,aux_h3^,sizeof(aux_h3^));
    end;

    ior:=ioresult;
    if (ior<>0) then mensagem_erro(ior,fname,'')
    else
    begin
      case tipo of
        1,4:h1^:=aux_h1^;  { formato rpcaq 128 canais }
        2:begin
            with aux_h2^ do          { format aquisi 32 canais }
            begin
              for i1:=1 to 5 do h1^.descricao[i1]:=file_desc[i1];
              if (file_type>30) or (file_type<0) then file_type:=0;
              if file_type<10 then file_type:=tip_arq;

              h1^.tipo_arqu:=file_type;


              if nchn>100 then  { header de PSD }
              begin
                h1^.nc:=(nchn div 100);
                h1^.nc2:=h1^.nc;
                h1^.np:=npon;   {round(1/(dt*df));}
              end
              else
              begin
                h1^.nc:=nchn;
                h1^.np:=npon;
              end;
              h1^.dt:=dt;
              h1^.df:=nyq/512;
              h1^.freq_amo:=2*nyq;
              h1^.stat_w_size:=1024; { tamanho da janela em pontos para calculo das estatisticas }
              h1^.mult_estat:=rnf_repet;                      { multiplicador para estatisticas,rainflow e dano }
              h1^.rnf_tp:=rnf_tp;
            end;

            for i1:=1 to 32 do
            begin
              with h1^.desc_can[i1] do
              begin
                Nome:=aux_h2^.chn_desc[i1].name;          { nome do canal }
                Unid:=aux_h2^.chn_desc[i1].unid;          { Unidade de engenharia do canal }
                escala_v00:=0;                            { Valor de Engenharia para 0 Volts }
                escala_v10:=aux_h2^.chn_desc[i1].stat[2]; { Fundo de escala do canal para 10 Volts desejado }

                if escala_v10<abs(aux_h2^.chn_desc[i1].stat[1]) then
                  escala_v10:=abs(aux_h2^.chn_desc[i1].stat[1]);
                escala_v10:=escala_v10*1.1;
                stat:=aux_h2^.chn_desc[i1].stat;             { estatisticas globais do canal  }
                dt_min:=aux_h2^.chn_desc[i1].dt_min;         { instante do valor minimo do arquivo }
                dt_max:=aux_h2^.chn_desc[i1].dt_max;         { instante do valor maximo do arquivo }
                h1^.desc_can[i1+64].nome:=aux_h2^.chn_desc[i1].name1;           { para cross espectro }
                h1^.desc_can[i1+64].unid:=aux_h2^.chn_desc[i1].unid1;           { para cross-espectro }
                tipo_modulo:=aux_h2^.chn_desc[i1].type_chn;  { tipo do modulo  }
                ganho1:=aux_h2^.chn_desc[i1].gage_gain;       { ganho do condicionador do canal }
                excitacao:=aux_h2^.chn_desc[i1].gage_excit;  { excitacao do condicionador do canal }
              end;
            end;
          end;
        3:begin          { formato rpc8 8 canais }
            with aux_h3^ do
            begin
              h1^.descricao[1]:=titulo;

              case tipo of
                0:h1^.tipo_arqu:=0;
                3,5:h1^.tipo_arqu:=4; // era psd ou frf ou inv
                30:h1^.tipo_arqu:=7;  // raniflow
                40:h1^.tipo_arqu:=5;  //expandida
                else
                begin
                  if tipo<10 then h1^.tipo_arqu:=tip_arq
                  else h1^.tipo_arqu:=tipo;
                end;
              end;

              if nc>100 then  { header de PSD }
              begin
                h1^.nc:=(nc div 100);
                h1^.nc2:=nc - h1^.nc*100;
                h1^.np:=np;
              end
              else
              begin
                h1^.nc:=nc;
                h1^.np:=np;
              end;
              h1^.dt:=dt;
              h1^.df:=df;
              h1^.freq_amo:=2*nyq;
              h1^.stat_w_size:=1024; { tamanho da janela em pontos para calculo das estatisticas }
            end;
            for i1:=1 to h1^.nc do
            begin
              with h1^.desc_can[i1] do
              begin
                nome:=aux_h3^.nome[i1];
                unid:=aux_h3^.unid[i1];
                mnemo:='';

                escala_v10:=aux_h3^.f_scale[i1];
                if aux_h3^.nc>100 then
                begin
                  h1^.desc_can[i1+64].nome:=aux_h3^.nome[i1+h1^.nc];
                  h1^.desc_can[i1+64].unid:=aux_h3^.unid[i1+h1^.nc];
                  h1^.desc_can[i1+64].mnemo:='';
                  h1^.desc_can[i1+64].escala_v10:=aux_h3^.offset[i1];
                end;
                for i2:=1 to 6 do stat[i2]:=0;

                stat[1] :=-escala_v10;
                stat[2] :=escala_v10;
              end;
            end;
          end;
      end;
    end;
    dispose(aux_h1);
    dispose(aux_h2);
    dispose(aux_h3);

  end;
  ler_header:= ior=0 ;
  versao:=tipo;
end;


function escrever_header (var fl1:file; h1:ptr_file_head ;fname:string; echo:boolean):boolean;
var ior,i1:integer;
    aux_h2: ptr_head_aquisi;
    aux_h3: ptr_head_rpc8;
    s1:string[6];
    tipo:integer;
    auxs:string;

begin
  escrever_header:=false;
  if not seek_file(fl1,0,fname,true) then exit;

  s1:='      ';
  blockread(fl1,s1,7);  // leio para ver qual o formato do arquivo
  ior:=ioresult;                     // se arquivo nao existe retorna erro, usu o formato do header
  if (ior<>0) then s1:=h1^.ident;

  auxs:=s1+'     ';
  setlength(auxs,6);
//  tipo:=0;
  if (auxs='RPCAQ3') or (auxs='RPCWR1') or (auxs='RPCWR2') then tipo:=1
  else if auxs='RPCWI1' then tipo:=4
  else if auxs='RPCAQ2' then tipo:=2
  else if auxs='RPCPC1' then tipo:=3
  else
  begin
//    ior:=100;
    mensagem_erro(1000,'Formato do Arquivo Inválido:',fname);
    exit;
  end;

  if not seek_file(fl1,0,fname,true) then exit;

  new(aux_h2);
  new(aux_h3);

  case tipo of
    1,                                           //  formato Real 128 canais
    4:blockwrite(fl1,h1^,sizeof(h1^));           //  formato inteiro 128 canais
    2:begin                                      //  aquisi 32 canais
        blockread(fl1,aux_h2^,sizeof(aux_h2^));

        with aux_h2^do
        begin
          dt:=h1^.dt;
          df:=h1^.df;
          nyq:=h1^.freq_amo/2;
          nchn:=h1^.nc;

          for i1:=1 to 5 do
          begin
            s1:=h1^.descricao[i1];            if length(s1)>50 then setlength(s1,50);
            file_desc[i1]:=s1;
          end;

          for i1:=1 to nchn do
          begin
            chn_desc[i1].f_scale:=h1^.desc_can[i1].escala_v10;
            s1:=h1^.desc_can[i1].Nome;            if length(s1)>20 then setlength(s1,20);
            chn_desc[i1].name:=s1;

            s1:=h1^.desc_can[i1].unid;            if length(s1)>10 then setlength(s1,10);
            chn_desc[i1].unid:=s1;
          end;

          // se for header de espectro devo alterar

        end;

        if not seek_file(fl1,0,fname,true) then exit;
        blockwrite(fl1,aux_h2^,sizeof(aux_h2^));
      end;
    3:begin                                      //  rpc 8 canais
        fillchar(aux_h3^,sizeof(aux_h3^),0);
        blockread(fl1,aux_h3^,sizeof(aux_h3^));
        with aux_h3^ do
        begin
          s1:=h1^.descricao[1];
          if length(s1)>80 then setlength(s1,80);
          titulo:=s1;

          dt:=h1^.dt;
          df:=h1^.df;
          nyq:=h1^.freq_amo/2;

          for i1:=1 to h1^.nc do
          begin
            s1:=h1^.desc_can[i1].Nome;            if length(s1)>15 then setlength(s1,15);     nome[i1]:=s1;
            s1:=h1^.desc_can[i1].unid;            if length(s1)>15 then setlength(s1,15);     unid[i1]:=s1;
            f_scale[i1]:=h1^.desc_can[i1].escala_v10;
          end;

          if (h1^.nc2=0) then nc:=h1^.nc
          else
          begin
            nc:=h1^.nc*100+h1^.nc2;

            for i1:=1 to h1^.nc2 do
            begin
              s1:=h1^.desc_can[64+i1].Nome;            if length(s1)>15 then setlength(s1,15);     nome[h1^.nc+i1]:=s1;
              s1:=h1^.desc_can[64+i1].unid;            if length(s1)>15 then setlength(s1,15);     unid[h1^.nc+i1]:=s1;
              offset[i1]:=h1^.desc_can[64+i1].escala_v10;
            end;
          end;
        end;

        if not seek_file(fl1,0,fname,true) then exit;
        blockwrite(fl1,aux_h3^,sizeof(aux_h3^));
      end;
  end;

  ior:=ioresult;
  if (ior<>0) and echo then mensagem_erro(ior,fname,'');
  escrever_header:= (ior=0);

  dispose(aux_h2);
  dispose(aux_h3);

end;

{ blco vem de 0 a N }

function ler_dados_tempo ( versao:integer; h1:ptr_file_head; d1:ptr_vetor_dados;
                           blc0:longint; fname:string; var fl1:file; echo1:boolean):boolean;

label 10;
var
  ior:integer;
  pos1,pos2,
  blci,
  tot_bl,          { total de blocos de 256 amostras a ler }
  max_bl:integer;  { numero total de blocos de 256 amostras do arquivo }

  datai:ptr_ivetor_dados;
  data1:ptr_arr256;
  size_data:longint;
  ind1:longint;
  pt_ini,pt_blc:integer;
  i1,i2,i3:longint;
  s1:string;
  r1:single;

begin
  s1:=fname;
  ler_dados_tempo:=false;
  if blc0<0 then
  begin
    if echo1 then mensagem_erro(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);
  new(data1);
  ior:=0;

  case versao of
    1:begin        { dados  128 canais Reais }
        pos1:=blc0*sizeof(vetor_dados) + sizeof(file_head);
        if not seek_file(fl1,pos1,fname,true) then goto 10;
        blockread(fl1,d1^,sizeof(vetor_dados));    ior:=ioresult;
        if (ior<>0) then goto 10;
      end;
    4:begin        { dados  128 canais Inteiros}
        new(datai);
        pos1:=blc0*sizeof(ivetor_dados) + sizeof(file_head);
        if seek_file(fl1,pos1,fname,true) then
        begin
          blockread(fl1,datai^,sizeof(ivetor_dados));    ior:=ioresult;
          if (ior=0) then
          begin
            pt_blc:= 32768 div h1^.nc;

            i3:=1;
            for i1:=1 to pt_blc do
              for i2:=1 to h1^.nc do
                with h1^.desc_can[i2] do
                begin
                  r1:=datai^[i3]/32768;
                  if tipo_modulo=3 then d1^[i3]:=conv_volt_temper_real(tp_termopar,r1)
                  else
                  begin
                    d1^[i3]:=escala_v00 + escala_v10*r1;
                    if abs(conv_factor)>1e-5 then d1^[i3]:=d1^[i3]*conv_factor;
                  end;
                  inc(i3);
                end;
          end;
        end;
        dispose(datai);
      end;
    2,3:begin    { dados  32 canais }
        max_bl:=((h1^.np-1) div 256) + 1;
        pt_blc:=32768 div h1^.nc;
        tot_bl:= ((32768-1) div (h1^.nc*256)) + 1;           { total de blocos de 256 a ler }


        blci:=blc0*pt_blc div 256;
        pt_ini:=(blc0*pt_blc) mod 256 ;
        if pt_ini>0 then inc(tot_bl);
        inc(pt_ini);

        if (blci+tot_bl)>max_bl then tot_bl:=max_bl-blci;
        blci:=blci*h1^.nc;
        size_data:=sizeof(arr256);
        ind1:=0;
        for i1:=1 to tot_bl do
        begin
          for i2:=1 to h1^.nc do
          begin

            if versao=2 then pos1:=sizeof(head_aquisi) + (blci+(i1-1)*h1^.nc+(i2-1))*size_data
            else pos1:=(blci+(i1-1)*h1^.nc+(i2-1)+1)*size_data;

            if not seek_file(fl1,pos1,fname,true) then goto 10;
            blockread(fl1,data1^,size_data);     ior:=ioresult;
            if (ior<>0) then goto 10;
            for i3:=pt_ini to 256 do
            begin
              pos2:=i2 + (ind1+(i3-pt_ini))*h1^.nc;
              if (pos2<=32768) then d1^[pos2]:=data1^[i3];
              if (pos2+h1^.nc)>32768 then break;
            end;
          end;
          ind1:=ind1+257-pt_ini;
          pt_ini:=1;
        end;
      end;
  end;

  ler_dados_tempo:= true; {(pos1<>0) and (pos2<>0) and (i3<>0); {true;}
10:
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');
  dispose(data1);

end;

function escrever_dados_tempo (pos1:integer; var fl1:file; d1:ptr_vetor_dados; fname:string; echo1:boolean):boolean;
var ior:integer;
begin
  escrever_dados_tempo:=false;
  if pos1<>-1 then
  begin
    pos1:=pos1-1;
    pos1:=pos1*sizeof(vetor_dados) + sizeof(file_head); { dados  128 canais }
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(vetor_dados));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_tempo:=true;
end;

function escrever_dados_tempo_int (pos1:integer; var fl1:file; d1:ptr_ivetor_dados; fname:string; echo1:boolean):boolean;
var ior:integer;
begin
  escrever_dados_tempo_int:=false;
  if pos1<>-1 then
  begin
    pos1:=pos1-1;
    pos1:=pos1*sizeof(ivetor_dados) + sizeof(file_head); { dados  128 canais }
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(ivetor_dados));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_tempo_int:=true;
end;


function  Verificar_FEscala_arquivo(fname:string):boolean;
var hd1:ptr_file_head;
    d1:ptr_vetor_dados;
    i1,i2,i3,i4,tip1, n1:integer;
    fh:file;
    ptBlc,Totbl:integer;
    bool1:boolean;
    err1:integer;
    s1:string;

begin
  bool1 := reset_file(fh,fname,true);
  if bool1 then
  begin
    err1:=0;
    new(hd1);
    bool1 := ler_header (true, 1, fh, hd1, fname, tip1);
    if bool1 then
    begin
      ptBlc:=(32768 div hd1^.nc);
      totbl:=((hd1^.np-1) div ptBlc); // vai de 0 a bloco-1

      new(d1);
      for i1 := 0 to totBl do
      begin
        bool1:= ler_dados_tempo ( tip1, hd1, d1, i1, fname, fh,true);
        if not bool1 then err1:=100
        else
        begin
          if (i1=TotBl) then ptBlc:=hd1^.np - totbl*ptblc;

          for i2:=0 to ptBlc - 1 do
          begin
             for i3:=1 to hd1^.nc do
             begin
               i4:=i2*hd1^.nc+i3;
               if abs(d1^[i4]/conf_system^.canais_DA[i3].escala_v10)>=1 then
               begin
                 err1:=i3;
                 break;
               end;
             end;
             if err1>0 then break;
          end;
        end;
        if (err1>0) then break;
      end;
      bool1:= (err1=0);
      dispose(d1);
    end;
    dispose(hd1);
    if (err1>0) then
    begin
      if (err1<100) then
      begin
        str(err1:2,s1);
        mensagem_Erro(3600,'Canal '+s1+' Passou do Fundo de Escala.','Favor Verificar o Arquivo');
      end;
    end;
    close_file(fh);
  end;
  Verificar_FEscala_arquivo:=bool1;
end;




function ler_dados_frequencia(tip1:integer; coluna,linha:integer; dat1:p_spectrum; hd01:ptr_file_head;   fname:string; var fl1:file):boolean;

label 10;
var
  ior:integer;
  tot_bl:integer;          { total de blocos de 256 amostras a ler }
  data1:ptr_arr256;
  i1,i2,pos0,pos1:integer;

begin
  ler_dados_frequencia:=false;
  if (linha<0) or (coluna<0) then
  begin
    mensagem_erro(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(dat1^,sizeof(dat1^),0);
  new(data1);
  ior:=0;
  tot_bl:=hd01^.np div 256;

  case tip1 of
    1,4 :
       begin        // Espectro windows
         if hd01^.tipo_arqu in [1,10,12] then pos0:=(coluna-1)*sizeof(spectrum)  // 1-ASD; 10-FIL  12-Ordem;
         else pos0:=((linha-1)*hd01^.nc2 + (coluna-1))*sizeof(spectrum);         // 2-FTR,CRO; 3-COH; 4-FRF e INV; 5-EXP;

         pos0:=pos0 + sizeof(file_head);

         if not seek_file(fl1,pos0,fname,true) then goto 10;
         blockread(fl1,dat1^,sizeof(dat1^));    ior:=ioresult;
         if (ior<>0) then goto 10;
       end;
    2,3:
       begin
         if tip1=2 then pos0:=((coluna-1)+(linha-1)*hd01^.nc)*2*tot_bl*sizeof(data1^) + sizeof(head_aquisi)    // Espectro Aquisi
         else pos0:=((coluna-1)+(linha-1)*hd01^.nc)*2*tot_bl*sizeof(data1^) + sizeof(data1^);        // Espectro rpc-pc

         for i1:=0 to tot_bl-1 do    // leio parte Real
         begin
           pos1:= pos0 + i1*sizeof(data1^) ;
           if not seek_file(fl1,pos1,fname,true) then goto 10;
           blockread(fl1,data1^,sizeof(data1^));    ior:=ioresult;
           if (ior<>0) then goto 10;
           for i2:=1 to 256 do dat1^[i2+256*i1].a:=data1^[i2];
         end;

         if hd01^.tipo_arqu <> 3 then
         begin
           pos0:=pos0+tot_bl*sizeof(data1^);

           for i1:=0 to tot_bl-1 do    // leio parte Complexa
           begin
             pos1:=pos0+i1*sizeof(data1^);
             if not seek_file(fl1,pos1,fname,true) then goto 10;
             blockread(fl1,data1^,sizeof(data1^));    ior:=ioresult;
             if (ior<>0) then goto 10;
             for i2:=1 to 256 do dat1^[i2+256*i1].b:=data1^[i2];
           end;
         end;

         if hd01^.tipo_arqu in [5,20] then // devo ler a componente DC }
         begin
           pos0:=(hd01^.nc*hd01^.nc)*2*tot_bl*sizeof(data1^) + sizeof(data1^);         { Espectro rpc-pc}
           if not seek_file(fl1,pos0,fname,true) then goto 10;
           blockread(fl1,data1^,sizeof(data1^));    ior:=ioresult;
           if (ior<>0) then goto 10;
           dat1^[0].a:=data1^[hd01^.nc*(linha-1)+coluna];
           dat1^[0].b:=0;
         end;
       end;
  end;

  ler_dados_frequencia:= true;

10:
  if (ior<>0) then mensagem_erro(ior,fname,'');
  dispose(data1);
end;






function escrever_dados_frequencia ( pos0:longint; h1:ptr_file_head; d1:p_Spectrum;
                                   fname:string; echo1:boolean; var fl1:file):boolean;
var ior,pos1:integer;
begin
  escrever_dados_frequencia:=false;
  if pos0<>-1 then
  begin
    pos1:=(pos0-1)*sizeof(Spectrum) + sizeof(file_head); { dados  128 canais }
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;
  blockwrite(fl1,d1^,sizeof (d1^));
  ior:=ioresult;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');
  escrever_dados_frequencia:=true;
end;


procedure inicializar_registro_grafico(var regg:reg_config_grafico);
var i1,i2:integer;
begin
  fillchar(regg,sizeof(regg),0);
  with regg do
  begin
    identif:='CFG001';
    UsaEixoXTempo:=true;
    linhas:=1;
    colunas:=1;
    tipo_arquivo:=0;
    tipo_grafico:=0;

    for i1:=1 to 16 do
      with grafico_sel[i1] do
      begin
        regiao:=0;         { regiao grafico onde plotar o canal }
        DefasagemCanal:=0;
        CorGrafico:=CorGraficoDefault[i1];      { subsetcolors }
        TipoGrafico:=0;                         { plottingmethod e workingaxes }
        TipoLinha:=0; {linha fina cheia }       { subsetlinetypes }

        for i2:=1 to 21 do reserv1[i2]:=0;
      end;

    sobrepoe_graficos:=true;
    canal_X:=0;
    Tempo_inicial:=0;
    Tempo_final:=0;
    
    max_canais:=1;
    dimensiona_automatico:=true;
    SeparadorDeRegiao:=0;            { MultiAxesSeparator }
    EscalaLinearYGlb:=0;

    for i1:=1 to 4 do
      with EscalaX[i1] do
      begin
        EscalaAuto:=true;
        EscalaSimetrica:=true;
        PoeEscala:=true;
        PoeGrade:=true;

        UsaEscalaIndiv:=false;
        Porcent:=0;
        EscalaDireita:=0;
        FixaPorc:=false;

        min:=0;
        max:=10;
        Delta:=1;
        NDivisoes:=10;
        TipoEscala:=0;
        CDecim:=2;
        NDecadas:=5;
        multiplicador:=0;  { potencia de 10 para a escala }
        Inverte:=false;
        corEscala:=clWhite;       { XAexsColor e YAxesColor - cor do nome e numeros da escala }
        for i2:=1 to 21 do reserv02[i2]:=0;
      end;

    for i1:=1 to 16 do
      with EscalaY[i1] do
      begin
        EscalaAuto:=true;
        EscalaSimetrica:=true;
        PoeEscala:=true;
        PoeGrade:=true;
        UsaEscalaIndiv:=false;
        Porcent:=0;
        EscalaDireita:=0;
        FixaPorc:=false;

        min:=0;
        max:=10;
        Delta:=1;
        NDivisoes:=10;
        TipoEscala:=0;
        cDecim:=2;
        NDecadas:=5;
        multiplicador:=0;  { potencia de 10 para a escala }
        Inverte:=false;
        corEscala:=clWhite;       { XAexsColor e YAxesColor - cor do nome e numeros da escala }
        for i2:=1 to 21 do reserv02[i2]:=0;
      end;

    EscalaY[1].Porcent:=100;

    TamanhoGeralFonte:=1;      { FontSize }
    EscalaFonteGeral1:=1;      { FontSizeGlobalCntl - single de 0.5 a 1.5 }
    EscalaFonteTitulo:=1;      { FontSizeTitleCntl }
    CorFundoGrafico:=ClBlack;  { GraphBackcolor }
    CorFundoExterno:=clGray;   { DeskColor }
    CorSombraGrafico:=clGray;  { ShadowColor tiro a sombra }
    CorTexto:=clwhite;
    CorYGlobal:=clWhite;
    UsaCorYGlobal:=true;

    CorGrade:=clGray;   { GraphForeColor }
    MostraGrade:=0;     { GridLineControl;   0- X e Y; 1- So X; 2- So Y;  3 - Nenhuma }
    TipoLinhaGrade:=0;  { GridStyle }
    GradeFrente:=false; { GridInFront }

    Titulo:='';              { MainTitle }
    SubTitulo:='';           { SubTitle }
    TituloJanela:='';
    with FonteTitulo do
    begin
      Fonte:=0;              { MainTitleFont }
      Negrito:=false;        { MainTitleBold }
      Italico:=false;        { MainTitleItalic }
      Sublinhado:=false;     { MainTitleUnderLine }
      Cor:=clYellow;
    end;
    with FonteSubTitulo do
    begin
      Fonte:=0;               { SubTitleFont }
      Negrito:=false;         { SubTitleBold }
      Italico:=false;         { SubTitleItalic }
      Sublinhado:=false;      { SubTitleUnderline }
      Cor:=clYellow;
    end;
    with FonteGrafico do
    begin
      Fonte:=0;               { LabelFont }
      Negrito:=false;         { LabelBold }
      Italico:=false;         { LabelItalic }
      Sublinhado:=false;      { LabelUnderline }
      Cor:=clGray;
    end;

    for i1:=1 to 4 do CorMatriz[i1]:=CorGraficoDefault[i1];
    MatrizCorFundo:=ClBlack;

    NBandasHistogramas:=128;
    TipoHistograma:=1;
    TipoTracado:=0;

  end;
end;


procedure inicializar_registro_da(n1:integer; var reg_da:channel_da_cnf);
var s1:string;
    i1:integer;
begin
  fillchar(reg_da, sizeof(reg_da),0);
  with reg_da do
  begin

    str(n1:3,s1);     TiraEspacos(s1);
    Nome:='Descrição do Canal DA'+s1; { nome do canal }
    unid:='Volts';                  { Unidade de engenharia do canal }
    mnemo:='Canal DA'+s1;             { Mnemonico do Canal }
    escala_v10:=10;                  { Fundo de escala do canal para 10 Volts desejado }
    ativo:=false;
    Physic_da:=n1;
    Canal_Controle:=n1;


    DC_ativo:=false;        { habilita a checagem do Erro DC - indica se o limite DC esta ativo }
    DC_assoc:=0;            { canal de leitura do Erro DC associado }
    DC_limit[1]:=0;
    DC_limit[2]:=0;

    full_r   :=false;      { geracao e' full range ou proporcional `a amplitude }
    save_max :=false;      { salva os picos maximos no log }


  end;
end;


procedure inicializar_registro_configuracao(regc:ptr_reg_configuracao);
var i1,i2,i3:integer;

begin
  fillchar(regc^,sizeof(regc^),0);

  with regc^ do
  begin
    nc_da:=0;
    nc_ad:=0;
    freq_amost:=256;
    npt_Frame:=1;
    dur_teste:=0;
    dirTeste:='';
    fName:='';
    fullFrames:=true;
    for i1:=1 to 10 do descricao[i1]:='';

    for i1:=1 to 16 do
      for i2:=1 to 256 do deriv[i1,i2]:=0;

    senha1:='';
    senha2:='SPECTRA';


    for i1:=1 to MAX_CANAIS_AD do
      with regc^.canais_ad[i1] do
      begin
        inicializar_registro_AD(i1,Canal);

        ativo:=false;
        Physic_ad:=i1;      { canal DA de controle associado - Utilizado no controle para desarmar teste }

      { parametros para definicao das faixas de tolerancia dos picos }

        for i2:=1 to 2 do
          for i3:=1 to 2 do faixa1[i2,i3]:=0;

        acao     :=0;          { 0-nada; 1-alertar; 2-abortar teste }
        lim_perc :=false;     { Define o pico por % ou pela faixa definida }
        val_perc[1]:=0;       { valor % da faixa sup e inf em funcao do pico }
        val_perc[2]:=0;       { valor % da faixa sup e inf em funcao do pico }
        val_cte [1]:=0;       { valor cte da faixa sup e inf dos limites a ser modada ao pico}
        val_cte [2]:=0;       { valor cte da faixa sup e inf dos limites a ser modada ao pico}


        seq_ad:=i1;                 { canal de entrada fisico }
        bloq_remoto:=false;            { bloqueia o acesso remoto ao canal de condicionadores }
        Fator_mult0:=1;              { fator de multiplicacao para extensometros }

        Offset_a_somar:=0;
        disp_lim[1]:=10;              { limites de display na aquisicao }
        disp_lim[2]:=-10;              { limites de display na aquisicao }

        with trig_ini do
        begin
          cond_type:=0;
          val_trig :=0;
          tol_trig :=0;
          reserv:=0;
        end;

        with trig_fin do
        begin
          cond_type:=0;
          val_trig :=0;
          tol_trig :=0;
          reserv:=0;
        end;

    { parametros para definicao das faixas de tolerancia dos picos }

        for i2:=1 to 2 do
        begin
          val_perc [i2]:=0;   { valor % da faixa sup e inf em funcao do pico }
          val_cte  [i2]:=0;   { valor cte da faixa sup e inf dos limites a ser modada ao pico}

          for i3:=1 to 2 do faixa1[i2,i3]:=0;
          acao     :=0;       { 0-nada; 1-alertar; 2-abortar teste }
          lim_perc :=false;    { Define o pico por % ou pela faixa definida }
        end;

        Rack1:=0;
        Modulo1:=0;
        Canal_1:=0;

        calib_ativa:=0;  // false;
        for i2:=1 to 16 do reserv00[i2]:=0;
      end;

    for i1:=1 to MAX_CANAIS_DA do inicializar_registro_DA(i1,Canais_da[i1]);
  end;

  inicializar_registro_grafico(regc^.grafico);

  for i1:=1 to MAX_CANAIS_DA do
    with regc^.geracao[i1] do
    begin
      ampl_ini:=regc^.canais_ad[i1].Canal.escala_v10;      // amplitude de geracao ou inicial
      ampl_fin:=ampl_ini;                                  // amplitude final para geracao de sweep
      ampl_time_swp:=0;                                    // tempo para sweep desde amplitude inicial ate final
      ampl_rate:=0;                                        // taxa de geracao de sweep de amplitude
      ampl_bi:=false;

      freq_ini:=1;              // freq. inicial da onda
      freq_fin:=1;              // freq. final da onda
      freq_time_swp:=0;         // tempo para ir da freq.inicial ate freq. final
      freq_rate    :=0;         // incremento da frequencia no tempo
      freq_bi      :=false;         // 0-unidirecional; 1-bidirecional

      offset:=0;                // offset do sinal
      simetrico:=true;          // indica se o sinal a ser gerado e simetrico
      ini_delay:=0;             // Atraso inicial em segundos
      Fase_inicial:=0;          // fase inicial na geracao do seno
      duty_cicle:=50;           // duty cicle da onda quadrada
      dur_up  :=50;             // duracao para subida da rampa (em %)
      dur_down:=50;             // duracao para descida da rampa (em %)

      for i2:=1 to 100 do reserv00[i2]:=0;
    end;

  regc^.RMS_fundo:=ClBlack;
  regc^.RMS_Grade:=clgray;
  regc^.RMS_escala:=clWhite;
  regc^.RMS_fEscala:=clGray;
  regc^.RMS_PoeGrade:=true;

  for i1:=1 to 16 do
    with regc^.RMS_grafico[i1] do
    begin
      poe_legenda:=true;
      cor:=CorGraficoDefault[i1];
    end;

  with regc^.FRF_grafico do
  begin
    sobrep:=true;
    dt_clear:=60;
    pt_alisa:=0;

    tp_disp:=0;
    trg_actv:=false;
    trg_tipo :=0;
    trg_level:=0;

    TipoLinhaGrade:=0;
    CorGrade:=clGray;
    CorAtual:=clgreen;
    CorEscalaFundo:=clLtgray;
    CorEscala:=clBlack;
    CorGraficoFundo:=clwhite;
    for i2:=1 to 16 do CorGrafico[i2]:=CORGRAFICODefault[i2];


    for i2:= 0 to 5 do
      for i3:=-1 to 16 do
      begin
        with axes_xty[i2,i3] do
        begin
          ad_ass:=0;
          limites[1]:=0;
          limites[2]:=10;
          c_dec:=1;
          n_div:=4;
          passo:=2.5;
          fixa_passo:=false;
          fat_div:=1;
          PoeGrade:=true;
          PoeEscala:=true;
          EscalaAuto:=true;
          EscalaSim:=false;
          plt_faixas:=false;
          TipoEscala:=0;
          nDecadas:=4;

          TpLinha:=0;
          if i3>0 then CorGrf:=CORGRAFICODefault[i3] else CorGrf:=clBlack;

        end;
      end;
  end;
end;

procedure inicializar_registro_ST9000(regc:ptr_ST9000_arr);
var i1,i2,i3:integer;
begin
  for i1:=1 to 4 do
  begin
    regc^[i1].Porta_Serial:=0;
    regc^[i1].tp_ganho:=0;
    regc^[i1].tp_resist:=0;
    regc^[i1].RackOk:=false;
    regc^[i1].leds_lig:=false;


    for i2:=1 to 16 do
      with regc^[i1].canal[i2] do
      begin
{        i3:= (i1-1)*16+i2;
        str(i3:2,s1);   TiraEspacos(s1);
        descriptor:='ST9000 - Canal '+s1;
        unid:='Volts';
        mnemo:='ST9000 '+s1;             // Mnemonico do Canal
        active:=false;
        seq:=i3;                           }
        type_chn:=0;   // default gage
{        f_scale:=10;

        gage_val:=120;
        gage_factor:=2;
        gage_bridge:=1;
        conv_factor:=1;
        max_value:=1000;
        gage_calib:=1;
        gage_rel:=1;
        gage_gain:=3;
        gage_calib:=1;
        gage_excit:=4;
        gage_freq:=1000;

//        ganho_rvdt:=410; { ganho 1 } { para teste @@@@@@@

        ganho_rvdt:=1;
        filt_rvdt:=800;
        bloq_can:=true;

        gage_ok:=false;      }
//        Calib:=0;
//        gage_ok:=false;
        for i3:=1 to 10 do reserv00001[i3]:=0;
      end;

  end;
end;



function  ler_registro_ST9000(regc:ptr_ST9000_arr; get_fname:boolean):boolean;
var
  fname:string;
  bool1:boolean;
  fl1:file;
  ior:integer;

begin
  ler_registro_ST9000:= false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Configuração dos Racks ST9000';
      Options:=Options+[ofNoReadOnlyReturn];
      FileName:='*.900';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_ST9000.900';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_ST9000.900';

      ior:=100;
      if reset_file(fl1,fname,get_fname) then
      begin
        blockread(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
        close_file(fl1);
      end;

    end;
  end;
  ler_registro_ST9000:= (ior=0);
  if ior<>0 then inicializar_registro_ST9000(regc);
end;


procedure gravar_registro_ST9000(regc:ptr_ST9000_arr; get_fname:boolean);
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Arquivo de Configuração dos Racks ST9000';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.900';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_ST9000.900';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_ST9000.900';

      if rewrite_file(fl1,fname,get_fname) then
      begin
        blockwrite(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
        close_file(fl1);
      end;
    end;
  end;
end;


procedure Inicializar_reg_HBM(var reg1:HBMConfigType);
begin
  reg1.ident:='HBM0';
  with reg1.Hard[1] do
  begin
    Ativo:=false;
    descricao:='m1';
    Tipo:=1;
    Comm:=0;
    Endereco:='192.168.000.134';
  end;

  with reg1.Hard[2] do
  begin
    Ativo:=false;
    descricao:='m2';
    Tipo:=1;
    Comm:=1;
    Endereco:='CP42p11317';
  end;
end;


function  ler_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean):boolean;
var
  fname:string;
  bool1:boolean;
  fl1:file;
  ior:integer;

begin
  ler_registro_configuracao:= false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Configuração do Sistema';
      Options:=Options+[ofNoReadOnlyReturn];
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Padrao.CNF';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_Padrao.CNF';

      ior:=100;
      if reset_file(fl1,fname,get_fname) then
      begin
        blockread(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
        close_file(fl1);
      end;

    end;
  end;

  // checando se o registro da HBM está inicializado
  if regc^.HBM.ident<>'HBM0' then inicializar_reg_HBM(regc^.HBM);

  ler_registro_configuracao:= (ior=0);
  if ior<>0 then inicializar_registro_configuracao(regc);
end;


procedure gravar_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean);
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Arquivo de Configuração do Sistema';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.CNF';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Padrao.CNF';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_Padrao.CNF';

      if rewrite_file(fl1,fname,get_fname) then
      begin
        blockwrite(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
        close_file(fl1);
      end;
    end;
  end;
end;




function  ler_configuracao_grafico(var regg:reg_config_grafico; get_fname:boolean):boolean;
var
  fname:string;
  bool1:boolean;
  fl1:file;
  ior:integer;

begin
  ler_configuracao_grafico:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Configuração do Display';
      Options:=Options+[ofNoReadOnlyReturn];
      FileName:='*.DIS';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Display_Padrao.DIS';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regg,sizeof(regg));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
  ler_configuracao_grafico:= (ior=0);
  if ior<>0 then inicializar_registro_grafico(regg);
end;


procedure gravar_configuracao_grafico(var regg:reg_config_grafico; get_fname:boolean);
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Arquivo de Configuração do Display';
      Options:=Options+[ofNoReadOnlyReturn];
      DefaultExt:='Dis';
      FileName:='*.Dis';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=ChangeFileExt(FileName,'.DIS');
    end;
  end
  else fname:=dir_instalacao+'Display_Padrao.DIS';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regg,sizeof(regg));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
end;

procedure inicializar_registro_arquivos(var reg1:arr_registro_arquivos);
var i1:integer;
begin
  for i1:=1 to 12 do
    with reg1[i1] do
    begin
      file_ok:=false;
      fHeader:=nil;
      tp_arq:=0;
      pt_band:=1;
    end;
end;





function  ler_dados_TLevel(d1:ptr_level_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1:integer;
begin
  ler_dados_TLevel:=false;
  if chn1<0 then
  begin
    if echo1 then mensagem_erro(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);


  pos1:=(chn1-1)*sizeof(d1^) + sizeof(file_head); { dados  128 canais }
  if not seek_file(fl1,pos1,fname,true) then exit;

  blockread(fl1,d1^,sizeof (d1^));
  ior:=ioresult;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');
  ler_dados_TLevel:= (ior=0);
end;


function  escrever_dados_TLevel(d1:ptr_level_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1:integer;
begin
  escrever_dados_TLevel:=false;
  if chn1<>-1 then
  begin
    pos1:=chn1-1;
    pos1:=pos1*sizeof(level_type) + sizeof(file_head);
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(Level_Type));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_TLevel:=true;
end;



function  ler_dados_estatisticas(d1:ptr_stat_type; blc1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1:integer;
begin
  ler_dados_estatisticas:=false;
  if blc1<0 then
  begin
    if echo1 then mensagem_erro(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);


  pos1:=(blc1-1)*sizeof(d1^) + sizeof(file_head); { dados  128 canais }
  if not seek_file(fl1,pos1,fname,true) then exit;

  blockread(fl1,d1^,sizeof (d1^));
  ior:=ioresult;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'');
  ler_dados_estatisticas:= (ior=0);
end;


function  escrever_dados_estatisticas(d1:ptr_stat_type; blc1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1:integer;
begin
  escrever_dados_estatisticas:=false;
  if blc1<>-1 then
  begin
    pos1:=blc1-1;
    pos1:=pos1*sizeof(d1^) + sizeof(file_head);
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(d1^));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_estatisticas:=true;
end;

function  ler_dados_rainflow(d1:ptr_rain_type; chn1,tp1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1,i1,i2:integer;
    d2:^rain_data_old;

begin
  ler_dados_rainflow:=false;
  if chn1<0 then
  begin
    if echo1 then mensagem_erro(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);

  if tp1=2 then // formato antigo
  begin
    new(d2);
    pos1:=(chn1-1)*sizeof(d2^) + sizeof(head_aquisi); { dados  32 canais }
  end
  else pos1:=(chn1-1)*sizeof(d1^) + sizeof(file_head); { dados  128 canais }

  if not seek_file(fl1,pos1,fname,true) then exit;

  if tp1=2 then blockread(fl1,d2^,sizeof (d2^))
  else blockread(fl1,d1^,sizeof (d1^));
  ior:=ioresult;
  if (ior<>0) and echo1 then mensagem_erro(ior,fname,'')
  else
  begin
    if tp1=2 then
    begin
      for i1:=1 to 65 do
        for i2:=1 to 65 do d1^.mat[i1,i2]:=d2^.mat[i1,i2];

      d1^.total:=d2^.total;
      d1^.nbd  :=d2^.n_band1;
      d1^.d_fscale:=d2^.d_fscale;
      d1^.f_scale_max:=d2^.f_scale;
      d1^.f_scale_min:=-d2^.f_scale;

      dispose(d2);
    end;
  end;
  ler_dados_Rainflow:= (ior=0);
end;


function  escrever_dados_Rainflow(d1:ptr_rain_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var ior,pos1:integer;
begin
  escrever_dados_Rainflow:=false;
  if chn1<>-1 then
  begin
    pos1:=chn1-1;
    pos1:=pos1*sizeof(rain_type) + sizeof(file_head);
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(rain_Type));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_rainflow:=true;
end;


//*****************************************************************************
//
//
procedure reamostrar_arquivo_lowFreq(nm1:string);
label 10;
var
  fl1,flx:file;
  nm2:string;

  hd1:ptr_file_head;
  tipo1:integer;
  d1,dx:ptr_vetor_dados;
  f_ok:boolean;
  tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2,pos2:integer;
//  com_media:boolean;
  inc_pt,r1:double;

  pos1,pt_total,pt_total1:integer;
  valm:single_arr128;
  prox_pt,totm:integer;
  min1,max1,mean1:array[1..128] of extended;

begin
  if not reset_file(fl1,Nm1,true) then exit;

  nm2:=conf_system^.fName;
  if conf_system^.dirTeste<>'' then nm2:=conf_system^.dirTeste+'\A'+nm2;

  erase_file(nm2);
  if not rewrite_file(flx,nm2,true) then
  begin
    close_file(fl1);
    exit;
  end;

  new(hd1);
  new(d1);
  new(dx);

  f_ok:=ler_header(true,0,fl1,hd1,nm1,tipo1);
  if f_ok then f_ok:=escrever_header (flx,hd1,nm2,true);

  if f_ok then
  begin
    f_ok:=false;

    fillchar (valm,sizeof(valm),0);
    for i1:=1 to MAX_CANAIS_AD do
    begin
      min1 [i1]:= 1e32;
      max1 [i1]:= -1e32;
      mean1[i1]:=0;
    end;

    fillchar (d1^,sizeof(d1^),0);
    fillchar (dx^,sizeof(dx^),0);

    pt_blc:=(32768 div hd1^.nc);                    { pontos por bloco }
    tot_bl:=((hd1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
    pt_last:=hd1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

//    com_media:= hd1^.freq_amo<35;
    inc_pt:=35/hd1^.freq_amo;

    prox_pt:=trunc(inc_pt);
    totm:=0;
    pt_total:=0;
    pt_total1:=0;
    pos2:=0;

    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,hd1,d1,i0,nm1,fl1,true) then goto 10;

      if i0=(tot_bl-1) then pt_blc:=pt_last;

      for i1:= 1 to pt_blc do
      begin

        for i2:= 1 to hd1^.nc do
        begin
          pos1:= (i1-1)*hd1^.nc + i2;
          valm[i2]:=valm[i2] + d1^[pos1];
        end;

        inc(totm);  { incremento para total de medias}

        inc(pt_total); { incremento os pontos ja lidos }

        if (pt_total>=prox_pt) and (totm>0) then
        begin
          for i2:=1 to hd1^.nc do
          begin
            r1:=valm[i2]/totm;

            inc(pos2);
            dx^[pos2]:=r1;
            valm[i2]:=0;

            { estatisticas globais do arquivo }

            mean1[i2] := mean1[i2] + r1;
            if r1<min1[i2] then min1[i2]:=r1;
            if r1>max1[i2] then max1[i2]:=r1;
          end;
          totm:=0;
          inc(pt_total1);
          prox_pt:=trunc((pt_total1+1)*inc_pt);
        end;

        if (pos2+hd1^.nc)>32768 then  { salvo dados arquivo 2 }
        begin
          if not escrever_dados_tempo (-1,flx,dx,nm2,true) then goto 10;
          pos2:=0;
        end;
      end;
    end;

    if pos2>0 then  { salvo dados arquivo 2 }
      if not escrever_dados_tempo (-1,flx,dx,nm2,true) then goto 10;

    for i1:=1 to hd1^.nc do
    begin
      hd1^.desc_can[i1].stat[1]:= min1[i1];
      hd1^.desc_can[i1].stat[2]:= max1[i1];
      hd1^.desc_can[i1].stat[3]:= mean1[i1]/pt_total1;
    end;
    hd1^.np:=pt_total1;
    hd1^.ident:='RPCWR1';
    f_ok:=escrever_header (flx,hd1,nm2,true);
  end;

10:

  dispose(d1);
  dispose(dx);
  dispose(hd1);


  close_file(fl1);
  close_file(flx);

  if f_ok then
  begin
    erase_file(nm1);
    rename_file(nm2,nm1);
  end
  else erase_file(nm2);
end;


//**************************************************************************************************
//
procedure Acessar_Last_FileName(is_read:boolean);
var fl1:file;
    fname:string;
    ior:integer;
    bool1:boolean;
begin
  fname:=dir_instalacao+'Ultimos_Arquivos.CNF';
  bool1:=reset_file(fl1,fname,false);
  if not bool1 and (not is_read) then
    bool1:=rewrite_file(fl1,fname,false);

  if bool1 then
  begin
    if is_read then blockread(fl1,LastFileName,sizeof(LastFileName))
    else blockwrite(fl1,LastFileName,sizeof(LastFileName));
    ior:=ioresult;
    close_file(fl1);
  end
  else ior:=100;
  if ior<>0 then fillchar(LastFileName,sizeof(LastFileName),0);
end;


//**************************************************************************************************
//
function Ler_SeveridadeFile(get_fname: boolean; var reg1: arrSeveridade): boolean;
var fl1:file;
    fname:string;
    ior:integer;
    regp:arrSeveridade;
    bool1:boolean;
begin
  ler_SeveridadeFile:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Severidade';
      Options:=Options+[ofNoReadOnlyReturn];
      FileName:='*.SEV';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=ChangeFileExt(FileName,'.SEV');
    end;
  end
  else fname:=dir_instalacao+'Configuracao.SEV';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regp,sizeof(regp));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'') else reg1:=regp;
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao.SEV';
      if reset_file(fl1,fname,false) then
      begin
        blockread(fl1,regp,sizeof(regp));
        if (ioresult<>0) then fillchar(reg1,sizeof(reg1),0);
        close_file(fl1);
        ior:=0;
      end;
    end;
  end;
  Ler_SeveridadeFile:=(ior=0);
end;

//**************************************************************************************************
//
function Salvar_SeveridadeFile(get_fname:boolean; var reg1:arrSeveridade):boolean;
var ior:integer;
    fname:string;
    fl1:file;
    bool1:boolean;
begin
  salvar_Severidadefile:=false;
  if get_fname then
  begin
    with DialogoUtil.SalvarArquivo do
    begin
      Title:='Ler Arquivo de Severidade';
      Options:=Options+[ofNoReadOnlyReturn];
      FileName:='*.SEV';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=ChangeFileExt(FileName,'.SEV');
    end;
  end
  else fname:=dir_instalacao+'Configuracao.SEV';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,reg1,sizeof(reg1));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao.SEV';
      if rewrite_file(fl1,fname,false) then
      begin
        blockwrite(fl1,reg1,sizeof(reg1));
        ior:=ioresult;
        close_file(fl1);
      end;
    end;
  end;

  Salvar_SeveridadeFile:=(ior=0);
end;

//**************************************************************************************************
//
procedure Clear_Severidade(n1:integer; var reg1:arrSeveridade);
begin
  with reg1[n1] do
  begin



  end;
end;

begin
   total_arquivos_abertos:=0;
end.

{  if ErrorAddr <> Nil then begin
    NormVideo;
    ClrScr;
    Writeln('Program terminated with error number ', ExitCode:3, '.');
      case ExitCode of
        1..18     : write( ^G + 'DOS ERROR: ');
        100..106  : write( ^G + 'I/O ERROR: ');
        150..162,
        200..216  : write( ^G + 'CRITICAL ERROR: ');
      end;
      Case ExitCode of
          1 : Writeln('Invalid function number.');
          2 : Writeln('File not found.');
          3 : Writeln('Path not found.');
          4 : Writeln('Too many open files.');
          5 : Writeln('File access denied.');
          6 : Writeln('Invalid file handle.');
         12 : Writeln('Invalid file access code.');
         15 : Writeln('Invalid drive number.');
         16 : Writeln('Cannot remove current directory.');
         17 : Writeln('Cannot rename across drives.');
         18 : Writeln('No More Files.');
        100 : Writeln('Disk read error.');
        101 : Writeln('Disk write error.');
        102 : Writeln('File not assigned.');
        103 : Writeln('File not open.');
        104 : Writeln('File not open for input.');
        105 : Writeln('File not open for output.');
        106 : Writeln('Invalid numeric format.');
        150 : Writeln('Disk is write-protected.');
        151 : Writeln('Unknown unit.');
        152 : Writeln('Drive not ready.');
        153 : Writeln('Unknown command.');
        154 : Writeln('CRC error in data.');
        155 : Writeln('Bad drive request structure length.');
        156 : Writeln('Disk seek error.');
        157 : Writeln('Unknown media type.');
        158 : Writeln('Sector not found.');
        159 : Writeln('Printer out of paper.');
        160 : Writeln('Device write fault.');
        161 : Writeln('Device read fault.');
        162 : Writeln('Hardware failure.');
        200 : Writeln('Division by zero.');
        201 : Writeln('Range check error.');
        202 : Writeln('Stack overflow error.');
        203 : Writeln('Heap overflow error.');
        204 : Writeln('Invalid pointer operation.');
        205 : Writeln('Floating point overflow.');
        206 : Writeln('Floating point underflow.');
        207 : Writeln('Invalid floating point operation.');
        208 : Writeln('Overlay manager not installed.');
        209 : Writeln('Overlay file read error.');
        210 : Writeln('Object not initialized.');
        211 : Writeln('Call to abstract method.');
        212 : Writeln('Stream registration error.');
        213 : Writeln('Collection index out of range.');
        214 : Writeln('Collection overflow error.');
        215 : Writeln('Arithmetic overflow error.');
        216 : Writeln('General Protection fault.');
}
