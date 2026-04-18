unit FileIO;

interface
  uses Dialogs,Structure_reduzido;

  procedure inicializar_registro_configuracao(regc:ptr_reg_configuracao);
  function  ler_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean):boolean;
  procedure gravar_registro_configuracao(regc:ptr_reg_configuracao; get_fname:boolean);

  procedure inicializar_header_file(tip1:byte; regh: ptr_file_head);
  function escrever_dados_tempo (pos1:integer; var fl1:file; d1:ptr_vetor_dados; fname:string; echo1:boolean):boolean;
  function escrever_dados_tempo_int (pos1:integer; var fl1:file; d1:ptr_ivetor_dados; fname:string; echo1:boolean):boolean;
  function escrever_header (var fl1:file; h1:ptr_file_head ;fname:string; echo:boolean):boolean;
  function  ler_dados_Rainflow     (d1:ptr_rain_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
  function  Escrever_dados_Rainflow(d1:ptr_rain_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;


implementation
  uses Rotinas_Uteis, mensagem_erro, io_bas, dialogos_uteis, SysUtils;

{$IOCHECKS OFF}

procedure inicializar_registro_configuracao(regc:ptr_reg_configuracao);
var i1: integer;
begin
  fillchar(regc^,sizeof(regc^),0);

  with regc^ do
  begin
    freq_amost:=256;
    npt_Frame:=1;
    dur_teste:=0;
    dirTeste:='';
    fName:='';
    for i1:=1 to 10 do descricao[i1]:='';
    for i1:=1 to MAX_CANAIS_AD do
    begin
      Canais_AD[i1].Nome:='Canal'+IntToStr(i1);
      Canais_AD[i1].Mnemo:='Mnemo'+IntToStr(i1);
      Canais_AD[i1].Unid:='Volts';
      Canais_AD[i1].escala_v10:=10;
    end;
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
    with DialogoUtil.LerArquivo do
    begin
      Title:='Ler Arquivo de Configuração do Sistema';
      Options:=Options+[ofNoReadOnlyReturn];
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_ST5200.CNF';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagemErro.executar(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_ST5200.CNF';

      ior:=100;
      if reset_file(fl1,fname,get_fname) then
      begin
        blockread(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagemErro.executar(ior,fname,'');
        close_file(fl1);
      end;

    end;
  end;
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
    with DialogoUtil.LerArquivo do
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
  else fname:=dir_instalacao+'Configuracao_ST5200.CNF';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagemErro.executar(ior,fname,'');
    close_file(fl1);
  end
  else
  begin
    if not get_fname then
    begin
      fname:='Configuracao_ST5200.CNF';

      if rewrite_file(fl1,fname,get_fname) then
      begin
        blockwrite(fl1,regc^,sizeof(regc^));
        ior:=ioresult;
        if (ior<>0) and (get_fname) then mensagemErro.executar(ior,fname,'');
        close_file(fl1);
      end;
    end;
  end;
end;



procedure inicializar_registro_ad(n1:byte; var ad_reg:channel_ad_cnf);
var i2:integer;
    s1:string;
begin
  fillchar(ad_reg, sizeof(ad_reg), 0);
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
    ganho1:=0;             { ganho do condicionador do canal }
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
    inverte:=false;
  end;
end;




procedure inicializar_header_file(tip1:byte; regh: ptr_file_head);
var i1,i2:integer;
begin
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
    aux1_byte:=0;
    for i1:=1 to 513 do reserv0001[i1]:=0;
  end;
end;


//******************************************************************************
//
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
    if echo1 then mensagemErro.executar(ior,fname,'');
    exit;
  end;
  setlength(auxs,6);

  if (auxs='RPCAQ3') or (auxs='RPCWR1') then tipo:=1
  else if auxs='RPCWI1' then tipo:=4
  else if auxs='RPCAQ2' then tipo:=2
  else if auxs='RPCPC1' then tipo:=3
  else
  begin
    if echo1 then mensagemErro.executar(1003,'Formato do Arquivo Inválido:'+auxs,fname);
    exit;
  end;

  if tipo>0 then
  begin
    if not seek_file(fl1,0,fname,true) then exit;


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
    if (ior<>0) and (echo1) then mensagemErro.executar(ior,fname,'')
    else
    begin
      case tipo of
        1,4:h1^:=aux_h1^;  { formato rpcaq 128 canais }
        2:begin
            with aux_h2^ do          { format aquisi 32 canais }
            begin
              for i1:=1 to 5 do h1^.descricao[i1]:=file_desc[i1];
              if (file_type>30) or (file_type<0) then file_type:=0;
              h1^.tipo_arqu:=file_type;

              if file_type<10 then h1^.tipo_arqu:=tip_arq;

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
              h1^.tipo_arqu:=tipo;

              if tipo<10 then h1^.tipo_arqu:=tip_arq
              else h1^.tipo_arqu:= h1^.tipo_arqu + 10;  // para manter a compatibilidade pois mudei o tipo

              if nc>100 then  { header de PSD }
              begin
                h1^.nc:=(nc div 100);
                h1^.nc2:=h1^.nc;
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
  blockread(fl1,s1,sizeof(s1));  // leio para ver qual o formato do arquivo
  ior:=ioresult;                     // se arquivo nao existe retorna erro, usu o formato do header
  if (ior<>0) then s1:=h1^.ident;

  auxs:=s1+'     ';
  setlength(auxs,6);
  if (auxs='RPCAQ3') or (auxs='RPCWR1') then tipo:=1
  else if auxs='RPCWI1' then tipo:=4
  else if auxs='RPCAQ2' then tipo:=2
  else if auxs='RPCPC1' then tipo:=3
  else
  begin
    if echo then mensagemErro.executar(1004,'Formato do Arquivo Inválido:',fname);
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


            chn_desc[i1].dt_min:=h1^.desc_can[i1].dt_min;
            chn_desc[i1].dt_max:=h1^.desc_can[i1].dt_max;
            chn_desc[i1].stat:= h1^.desc_can[i1].stat;

          end;

          // se for header de espectro devo alterar

        end;

        if not seek_file(fl1,0,fname,true) then exit;
        blockwrite(fl1,aux_h2^,sizeof(aux_h2^));
      end;
    3:begin                                      //  rpc 8 canais
        blockread(fl1,aux_h3^,sizeof(aux_h3^));
        with aux_h3^ do
        begin
          s1:=h1^.descricao[1];
          if length(s1)>80 then setlength(s1,80);
          titulo:=s1;

          for i1:=1 to nc do
          begin
            f_scale[i1]:=h1^.desc_can[i1].escala_v10;
            s1:=h1^.desc_can[i1].Nome;            if length(s1)>15 then setlength(s1,15);
            nome[i1]:=s1;

            s1:=h1^.desc_can[i1].unid;            if length(s1)>15 then setlength(s1,15);
            unid[i1]:=s1;
          end;

          if nc>100 then // header de autoexpectro
          begin

          end;

        end;

        if not seek_file(fl1,0,fname,true) then exit;
        blockwrite(fl1,aux_h3^,sizeof(aux_h3^));
      end;
  end;

  ior:=ioresult;
  if (ior<>0) and echo then mensagemErro.executar(ior,fname,'');
  escrever_header:= (ior=0);

  dispose(aux_h2);
  dispose(aux_h3);

end;


function  conv_volt_temper_real(tipo1:byte; v1:single):single;
var
  ra1,x1,x2,x3:single;
begin
  ra1:=0;
{ v1:=v1-2;}
  x1:= 2047 * v1;
  x2:= x1*x1;
  x3:= x2*x1;
  case tipo1 of
    0:ra1:=           - 7e-6   *x2 + 0.3225 *x1 - 1;  { termopar tipo J }
    1:ra1:=           - 2e-6   *x2 + 0.4171 *x1 - 1;  { termopar tipo K }
    2:ra1:=( 5e-7)*x3 - 0.0013 *x2 + 2.2346 *x1;      { termopar tipo R }
    3:ra1:=( 2e-6)*x3 - 0.0022 *x2 + 2.4802 *x1;      { termopar tipo S }
    4:ra1:=           - 7e-5   *x2 + 0.409  *x1;      { termopar tipo T }
  end;

  if (ra1<-32000) and (ra1>32000) then ra1:=0;
  conv_volt_temper_real:=ra1;
end;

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
    if echo1 then mensagemErro.executar(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);
  new(data1);
  new(datai);
  ior:=0;

{  dec(blc0);  }

  case versao of
    1:begin        { dados  128 canais Reais }
        pos1:=blc0*sizeof(vetor_dados) + sizeof(file_head);
        if not seek_file(fl1,pos1,fname,true) then goto 10;
        blockread(fl1,d1^,sizeof(vetor_dados));    ior:=ioresult;
        if (ior<>0) then goto 10;
      end;
    4:begin        { dados  128 canais Inteiros}
        pos1:=blc0*sizeof(ivetor_dados) + sizeof(file_head);
        if not seek_file(fl1,pos1,fname,true) then goto 10;
        blockread(fl1,datai^,sizeof(ivetor_dados));    ior:=ioresult;
        if (ior<>0) then goto 10;

        pt_blc:= 32768 div h1^.nc;

        i3:=1;
        for i1:=1 to pt_blc do
          for i2:=1 to h1^.nc do
            with h1^.desc_can[i2] do
            begin
              r1:=datai^[i3]/32768;  
              if tipo_modulo=3 then d1^[i3]:=conv_volt_temper_real(tp_termopar,r1)
              else d1^[i3]:=escala_v00 + escala_v10*r1;
              inc(i3);
            end;
      end;
    2,3:begin    { dados  32 canais e rpc8}
        max_bl:=((h1^.np-1) div 256) + 1;
        tot_bl:= ((32768-1) div (h1^.nc*256)) + 1;           { total de blocos de 256 a ler }

        pt_blc:=32768 div h1^.nc;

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
  if (ior<>0) and echo1 then mensagemErro.executar(ior,fname,'');
  dispose(data1);
  dispose(datai);

end;

//******************************************************************************
//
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
  if (ior<>0) and (echo1) then mensagemErro.executar(ior,fname,'');
  escrever_dados_tempo:=true;
end;

//******************************************************************************
//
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
  if (ior<>0) then mensagemErro.executar(ior,fname,'');
  escrever_dados_tempo_int:=true;
end;

function ler_dados_rainflow(d1:ptr_rain_type; chn1:integer; fname:string; var fl1:file; echo1:boolean):boolean;
var
   ior,pos1:integer;
begin
  ler_dados_rainflow:=false;
  if chn1<0 then
  begin
    if echo1 then MensagemErro.executar(900,'Posicao de Acesso ao Arquivo Invalida.','Arquivo:'+fname);
    exit;
  end;

  fillchar(d1^,sizeof(d1^),#0);

  pos1:=(chn1-1)*sizeof(d1^) + sizeof(file_head); { dados  128 canais }

  if not seek_file(fl1,pos1,fname,true) then exit;

  blockread(fl1,d1^,sizeof (d1^));
  ior:=ioresult;
  if (ior<>0) and echo1 then MensagemErro.executar(ior,fname,'')
  else
  begin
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
  if (ior<>0) then MensagemErro.executar(ior,fname,'');
  escrever_dados_rainflow:=true;
end;



{$IOCHECKS ON}

end.
