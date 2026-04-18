// function  TThreadCalculo.GerarSinalRegular:boolean;
// function   TThreadCalculo.Analise_Coerencia:boolean;



//******************************************************************************
// os arquivos gerados tem os dados no formato inteiro 16 bits
//
function  TThreadCalculo.GerarSinalRegular:boolean;
label 10;
var cont1,calculo_ok,erro_escrita:boolean;
    NErro:integer;
    dx:ptr_ivetor_dados;
    i1,i2,nc1,n1,n2:integer;
    da_ass:byte_arr128;
    ndelay,                     // pontos para o atraso inicial
    ptc:integer_arr128;         // ponto de calculo atual
    ntapper,
    dptc:integer_arr128;

    ipt,npt:integer;
    buff_da:array[1..MAX_CANAIS_DA] of ptr_vetor_dados;
    r1,dteta,f_ini,k1,kr1:single;
    ampl1,ofse1:single;
    simet1:boolean;


begin
  GerarSinalRegular:=false;
  cont1:=false;
  calculo_ok:=false;

  // Inicializar o Header do arquivo e preencher os dados

  new(hx);
  new(dx);
  for i1:=1 to MAX_CANAIS_DA do
  begin
    new(buff_da[i1]);
    fillchar(buff_da[i1]^,sizeof(buff_da[i1]^),0);
  end;



  fillchar (dx^,sizeof(dx^),0);
  inicializar_header_file(1,hx);

  hx^.tipo_arqu:=20;    // sinal temporal sem repetição
  hx^.descricao:=Param0.aux_descricao;


  nc1:=0;
  for i1:=1 to MAX_CANAIS_DA_RPC do
    with conf_system^.Canais_DA[i1] do
    begin
      if ativo then
      begin
        inc(nc1);
        da_ass[nc1]:=i1;
        hx^.desc_can[nc1].nome:=Nome;
        hx^.desc_can[nc1].unid:=unid;
        hx^.desc_can[nc1].mnemo:=mnemo;
        hx^.desc_can[nc1].escala_v10:=escala_v10;
      end;
    end;

  hx^.nc:=nc1;
  hx^.freq_amo:=Param0.freqAmost;
  hx^.np:=Param0.npt_calculo*Param0.TotalBlocos;
  hx^.dt:=1/hx^.freq_amo;
  hx^.df:=hx^.freq_amo/Param0.npt_calculo;
  hx^.tot_fr:=Param0.TotalBlocos;

  hx^.nrepet:=0;

  NErro:=0;
  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  // rewrite no arquivo

  if fx_ok then
  begin
    tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;   // gravar header rpcpc2000

    // preparando os parametros para calculo de cada canal

    for i1:=1 to hx^.nc do
    begin
      ndelay[i1]:= trunc(conf_system^.geracao[da_ass[i1]].ini_delay/hx^.dt);
      ntapper[i1]:= 0;

      // vou montar um buffer para cada tipo de sinal

      with conf_system^.Geracao[da_Ass[i1]] do
      begin

        case Param0.Tipo_Calculo of
          7000:begin                                            // seno
                 if simetrico then
                 begin
                  ampl1:=1;
                  ofse1:=0;
                 end
                 else
                 begin
                  ampl1:=0.5;
                  ofse1:=0.5;
                 end;
                 dteta:=2*pi/SIZE_BUFF;
                 f_ini:=pi*fase_inicial/180;

                 for i2:=0 to SIZE_BUFF-1 do
                   buff_da[i1]^[i2+1]:= ofse1+ sin(i2*dteta+f_ini)*ampl1;
               end;
          7001:begin                                           // quadrada
                 ampl1:=1;
                 if simetrico then ofse1:=-1 else ofse1:=0;

                 n1:=round(SIZE_BUFF*duty_cicle/100);
                 for i2:=0 to SIZE_BUFF-1 do
                   if i2>n1 then buff_da[i1]^[i2+1]:=ofse1 else buff_da[i1]^[i2+1]:=ampl1;

               end;
          7002:begin                                           // rampa
                 n1:=round(SIZE_BUFF*dur_up/100);
                 n2:=round(SIZE_BUFF*dur_down/100);

                 k1:=(n2-n1);
                 if k1>0 then k1:=1/k1;
                 for i2:=0 to SIZE_BUFF-1 do
                 begin
                   if i2>=(n2+n1) then buff_da[i1]^[i2+1]:=0
                   else if i2>n1 then buff_da[i1]^[i2+1]:=1-(i2-n2)*k1
                   else buff_da[i1]^[i2+1]:= i2/n1;

                 end;
               end;
        end;
      end;
    end;


    ipt:=0;
    npt:=0;
    for i1:=1 to hx^.nc do
    begin
      ptc[i1]:=1;
      dptc[i1]:= round(32768/hx^.freq_amo*conf_system^.geracao[da_ass[i1]].freq_ini);
    end;

    kr1:=100/hx^.np;
    for i1:=1 to hx^.np do
    begin
      for i2:=1 to hx^.nc do
      begin
        if npt>ndelay[i2] then
        begin
          with conf_system^.Geracao[da_Ass[i2]] do
          begin

            r1:=buff_da[i2]^[ ptc[i2]]*ampl_ini/hx^.desc_can[i2].escala_v10;

            if abs(freq_rate)>1e-7 then    // sweep
              dptc[i2]:= round(32768/hx^.freq_amo*(freq_ini+npt*hx^.dt*freq_rate));

            // somando o offset

            if abs(offset)>1e-5 then r1:=r1 + offset/hx^.desc_can[i2].escala_v10;
          end;


          if (r1>1) then r1:=1 else if (r1<-1) then r1:=-1;

          // fazer o tapper inicial

          if Param0.TapperInicial then
          begin
            if nTapper[i2]<Param0.PtTapper then
            begin
              r1:= r1*(1-sin((pi*nTapper[i2]/Param0.PtTapper)+pi/2))/2;
              inc(nTapper[i2]);
            end
            else
            begin
              if npt>=(hx^.np-Param0.PtTapper) then
              begin
                 r1:=r1*(1+sin((pi*(npt- (hx^.np-Param0.PtTapper))/Param0.PtTapper)+pi/2))/2;
              end;
            end;
          end;

          dx^[ipt+i2]:=round(r1*32767);
        end
        else dx^[ipt+i2]:=0;

        ptc[i2]:=ptc[i2]+dptc[i2];
        if ptc[i2]>SIZE_BUFF then ptc[i2]:=ptc[i2]-SIZE_BUFF;
      end;
      inc(npt);
      ipt:=ipt+hx^.nc;


      if (ipt+hx^.nc)>SIZE_BUFF then // gravar o buffer de dados
      begin
        if not escrever_dados_tempo_int (-1,flx,dx,Param0.outfile,false) then
        begin
          erro_escrita:=true;
          goto 10;
        end;
        ipt:=0;
        fillchar (dx^,sizeof(dx^),0);
      end;


      porcento:=round( i1 * kr1);

      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;


    end;

    if (ipt>0) then
    begin
      if not escrever_dados_tempo_int (-1,flx,dx,Param0.outfile,false) then
      begin
        erro_escrita:=true;
        goto 10;
      end;
    end;

    calculo_ok:=true;

  end;

10:

  if fx_ok then close_file(flx);

  if not calculo_ok then
  begin
    erase_file(Param0.outfile);
    if nerro<>0 then
    begin
      if nerro>0 then
      begin
        tipo_acao:=6; aux_erro:=nerro;   Synchronize(Sincronizar);
      end;
    end;
  end;

  dispose(dx);
  dispose(hx);
  for i1:=1 to MAX_CANAIS_DA do dispose(buff_da[i1]);

end;

// ***************************************************************************
// ***************************************************************************
// ok - testado e retestado
// ***************************************************************************
// ***************************************************************************

function   TThreadCalculo.Analise_Coerencia_FT:boolean;
label 10;

var i1,i2,i3:integer;
    cont1,calculo_ok:boolean;
    select_frame,use_frame:boolean;
    canal0,canal1,err1:byte;
    npt_fr,TotalFrames,aux1,aux2,NErro:integer;
    bl_ini,bl_fin,bl_atu,pos1,np2:integer;
    pt1_atu,total_pt,pt_blc,pos_bl_ini:integer;
    nrepeat,tot_fr,ind_fr,inc_pt_fr:integer;
    n0,log2_lines:integer;
    r1,r2,pi_2,auxr:single;
    a,b,c,d,m1,m2:extended;
    ct1:double;
    max_a,a1,a2:extended;

    xarr,yarr,xarr2,yarr2,sintable : p_arr8196;
    res0,Sxy:p_Spectrum;

    InBuf:array[1..64] of ptr_vetor_dados;

    fr_ini:integer;
    r5:single;

    blc1,bl_ind,bl_read,aux_val0,aux_val1:integer;

    nArq,TotArq:integer;
    DirInfo: TSearchRec;         { For Windows, use TSearchRec }
    FileAttrs: Integer;
    stat1:integer;
    s0,s1,s2,s3:string;


begin
  analise_Coerencia_FT:=false;

    if not Preparar_arquivos(0,0,0) then exit;

    new(xarr);       new(yarr);     new(xarr2); new (yarr2);
    new(sintable);

    new(res0);       fillchar (res0^,sizeof(res0^),0);
    new(Sxy);        fillchar (Sxy^,sizeof(Sxy^),0);

    for i1:=1 to 64 do
    begin
      new(InBuf[i1]);
      fillchar (InBuf[i1]^,sizeof(InBuf[i1]^),0);
    end;

    calculo_ok:=false;
    cont1:=false;

    npt_fr:= pt_calc_freq[Param0.npt_calculo];   // ponto por frame p/ calculo da fft

    hx^.np:= npt_fr div 2;
    hx^.df:= hx^.freq_amo/npt_fr;
    hx^.nc:=1;

    s2:=h1^.desc_can[Param0.can_sel1[1]].mnemo+' x '+h1^.desc_can[Param0.can_sel1[2]].mnemo; // acerto o numero de canais
    if Param0.tipo_calculo=403 then
    begin
      s1:='Coerencia entre: ';
      hx^.desc_can[1].unid:='';
      hx^.tipo_arqu:=3;
    end
    else
    begin
      s1:='F.Transferencia entre: ';
      hx^.desc_can[1].unid:=h1^.desc_can[Param0.can_sel1[1]].unid+' x '+h1^.desc_can[Param0.can_sel1[2]].unid; // acerto o numero de canais
      hx^.tipo_arqu:=2;
    end;


    hx^.desc_can[1].mnemo:=s2;
    hx^.desc_can[1].nome:=s1+s2;

    tipo_acao:=2;                   Synchronize(Sincronizar);         fx_ok:=retorno_sinc;

    if fx_ok then
    begin
      tipo_acao:=3;                 Synchronize(Sincronizar);         cont1:=retorno_sinc;
    end;

    if cont1 then
    begin

      inc_pt_fr:= round((npt_fr * (100-Param0.porc_Overlap))/100);
      total_pt:= param0.pt_fin - param0.pt_ini;
      TotalFrames:= trunc((total_pt - npt_fr) / inc_pt_fr) +1;      // frames a ler com o overlap

      nrepeat := 0;
      select_frame := false;
      tot_fr := TotalFrames;
      ind_fr:=0;

      if (h1^.tipo_arqu >= 20) and (Param0.porc_Overlap=0) then
      begin
        nrepeat := h1^.tipo_arqu - 20;
        if nrepeat <> 0 then
        begin
          if (TotalFrames > 2) then
          begin
            aux1 := trunc(TotalFrames/(nrepeat+1));
            aux2 := TotalFrames - aux1*(nrepeat+1);
            if aux2 >1 then aux2 := 2
              else aux2 := 1;
            tot_fr := TotalFrames-trunc(TotalFrames/(nrepeat+1))-aux2;
            select_frame := true;
          end;
        end;
      end;

      NErro:=0;

      ct1:=2*hx^.dt/npt_fr;
      FFT_prep(sintable,log2_lines,npt_fr);

      pt_blc:=(32768 div h1^.nc);                  // pontos por bloco

      aux1:=Param0.pt_ini div pt_blc;
      bl_ini:=( Param0.pt_ini div pt_blc);                    // bloco que contem o ponto inicial
      bl_fin:=((Param0.pt_fin-1) div pt_blc)+1;               // bloco que contem o ponto final

      r5:= (Param0.pt_ini-1)/inc_pt_fr;
      if r5<0 then fr_ini:=0 else fr_ini:= trunc(r5)+1;

      bl_ind:=bl_ini;

      if (bl_fin-bl_ini)<64 then bl_read:=(bl_fin-bl_ini) else bl_read:=64;

      for i1:=1 to bl_read do
      begin
        if not ler_dados_tempo(tipo1,h1,InBuf[i1],bl_ind,Param0.infile1,fl1,false) then
        begin
          NErro:=1;
          goto 10;
        end;
        inc(bl_ind);
      end;

      pt1_atu:=Param0.pt_ini;

      pi_2:=pi/2;

      aux_val0 := bl_ini*pt_blc*h1^.nc;
      aux_val1 := pt_blc*h1^.nc;


      for i1:=1 to TotalFrames do
      begin

        if bl_ind<bl_fin then  // nao acabei de ler, posso precisar completar
        begin
          bl_atu:=(pt1_atu div pt_blc)+1;     // bloco que contem o ponto inicial da frame atual

          if (bl_atu)>(bl_ind-32) then        // deslocar os blocos finais para o comeco e ler mais blocos
          begin
            for i2:=1 to 32 do InBuf[i2]^:=InBuf[i2+32]^;

            if (bl_fin-bl_ind)<32 then bl_read:=(bl_fin-bl_ind) else bl_read:=32;

            for i2:=1 to bl_read do
            begin
              if not ler_dados_tempo(tipo1,h1,InBuf[i2+32],bl_ind,Param0.infile1,fl1,false) then
              begin
                NErro:=1;
                goto 10;
              end;
              inc(bl_ind);
            end;
            bl_ini:=bl_ini+32;
            aux_val0:= bl_ini * pt_blc * h1^.nc;

          end;
        end;

        use_frame := true;
        if select_frame then
        begin
          if ((ind_fr = 0) or (i1=TotalFrames)) then use_frame := false
          else use_frame := true;
          inc(ind_fr);
          if ind_fr > nrepeat then ind_fr := 0;
        end;

        if use_frame then
        begin

          fillchar (xarr^,sizeof(xarr^),0);
          fillchar (yarr^,sizeof(yarr^),0);
          fillchar (xarr2^,sizeof(xarr2^),0);
          fillchar (yarr2^,sizeof(yarr2^),0);

          canal0:=Param0.can_sel1[1];
          canal1:=Param0.can_sel1[2];

          for i3:=1 to npt_fr do
          begin
            pos1:=(pt1_atu + (i3-1))*h1^.nc - aux_val0 + canal0;
            blc1:= (pos1-1) div aux_val1;
            pos1:= pos1-blc1*aux_val1;
            xarr^[i3-1]:=InBuf[blc1+1]^[pos1];

            pos1:=(pt1_atu + (i3-1))*h1^.nc - aux_val0 + canal1;
            blc1:= (pos1-1) div aux_val1;
            pos1:= pos1-blc1*aux_val1;
            xarr2^[i3-1]:=InBuf[blc1+1]^[pos1];
          end;

          case Param0.Tipo_Janela of
            1:;      // retangular
            2:begin  // hanning
                m1:=0;
                for i3:=0 to npt_fr-1 do m1:=m1+xarr^[i3];
                m1:=m1/npt_fr;
                np2:=npt_fr div 2;
                for i3:=0 to npt_fr-1 do
                begin
                  r2:=(0.5+0.5*cos((i3-np2)*pi/np2));
                  xarr^[i3] :=pi_2*((1-r2)*m1 + r2*xarr^[i3]);
                end;

                m1:=0;
                for i3:=0 to npt_fr-1 do m1:=m1+xarr2^[i3];
                m1:=m1/npt_fr;
                np2:=npt_fr div 2;
                for i3:=0 to npt_fr-1 do
                begin
                  r2:=(0.5+0.5*cos((i3-np2)*pi/np2));
                  xarr2^[i3] :=pi_2*((1-r2)*m1 + r2*xarr2^[i3]);
                end;
              end;
          end;

          FFT_new (xarr ,yarr ,sintable,log2_lines,npt_fr,0);            // calculate FFT
          FFT_new (xarr2,yarr2,sintable,log2_lines,npt_fr,0);            // calculate FFT

          for i3:= 0 to trunc(npt_fr/2) do
          begin
            a:=xarr2^[i3];       b:=-yarr2^[i3];   c:=xarr^[i3];       d:=yarr^[i3];

            if Param0.Tipo_Calculo=403 then // Coerencia
            begin
              Sxy^[i3].a:=Sxy^[i3].a+(sqr(c)+sqr(d))/TotalFrames;
              Sxy^[i3].b:=Sxy^[i3].b+(sqr(a)+sqr(b))/TotalFrames;
              r1:=a*c-b*d;
              r2:=b*c+a*d;

            end
            else                   // Funcao de transferencia
            begin
              auxr := sqr(a)+sqr(b);
              if (auxr<1e-20) then           { check for overflow possibility }
              begin
                r1:= abs_zero;
                r2 := 0;
              end
              else
              begin
                r1:=(a*c-b*d)/auxr;    { parte real}
                r2:=(b*c+a*d)/auxr;    {parte complexa}
              end;
            end;
            res0^[i3].a:= res0^[i3].a+r1;
            res0^[i3].b:= res0^[i3].b+r2;
          end;
        end;

        pt1_atu:=pt1_atu+inc_pt_fr;

        porcento:=round((i1-1)*100/Tot_Fr);
        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;


      for i3:= 0 to trunc(npt_fr/2) do
      begin
        res0^[i3].a:= res0^[i3].a / TotalFrames;
        res0^[i3].b:= res0^[i3].b / TotalFrames;
      end;


      if Param0.Tipo_Calculo=403 then
      begin
        for i3:= 0 to trunc(npt_fr/2) do
        begin
          if (Sxy^[i3].a*Sxy^[i3].b) = 0 then  res0^[i3].a := 0
          else res0^[i3].a:=(sqr(res0^[i3].a)+sqr(res0^[i3].b))/(Sxy^[i3].a*Sxy^[i3].b);
          res0^[i3].b:=0;
        end;
      end;

      // vou gravar os dados em disco

      if not escrever_dados_frequencia (-1,hx,res0,Param0.Outfile,false,flx) then
      begin
        NErro:=4;
        goto 10;
      end;

      calculo_ok:=true;

      if Param0.AbreGrafico then
      begin
        if TotalJanelas<8 then
        begin
          inc(TotalJanelas);
          if Param0.Tipo_Calculo=403 then Tipo_Display[TotalJanelas]:=12 else Tipo_Display[TotalJanelas]:=14;
          DisplayName[TotalJanelas]:=Param0.Outfile;

        end;
      end;
    end;

  10:

    if f1_ok then close_file(fl1);
    if fx_ok then
    begin
      close_file(flx);
      if not calculo_ok then
      begin
        erase_file(Param0.outfile);
        if nerro<>0 then
        begin
          if nerro>0 then
          begin
            tipo_acao:=6; aux_erro:=nerro;   Synchronize(Sincronizar);
          end;
        end;
      end;
    end;

    for i1:=1 to 64 do dispose(InBuf[i1]);

    dispose(h1);
    dispose(hx);
    dispose(sintable);
    dispose(xarr);
    dispose(yarr);

    dispose(xarr2);
    dispose(yarr2);
    dispose(res0);
    dispose(Sxy);


    analise_coerencia_FT:=calculo_ok;


end;

