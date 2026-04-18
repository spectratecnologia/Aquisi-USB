(*  rotinas deste arquivo

function  TThreadCalculo.Preparar_Arquivos:boolean;
function  TThreadCalculo.Analise_espectral:boolean;
function  TThreadCalculo.Analise_ordem:boolean;
function  TThreadCalculo.Estatisticas:boolean;
function  TThreadCalculo.Time_At_Level:boolean;
function  TThreadCalculo.CalcularPicos:boolean;
function  TThreadCalculo.Rainflow:boolean;
function TThreadCalculo.RemoverMedia:boolean;
function TThreadCalculo.RemoverBlocos:boolean;
function TThreadCalculo.RemoverTempo:boolean;
function TThreadCalculo.SelecionarCanais:Boolean;
function TThreadCalculo.ConcatenarArquivos:boolean;
function TThreadCalculo.CalcularRoseta:boolean;
function TThreadCalculo.AtrasarCanais:boolean;
function TThreadCalculo.RetificarCanais:boolean;
function TThreadCalculo.IntegrarCanais:boolean;
function TThreadCalculo.DerivarCanais:boolean;

function TThreadCalculo.CalcularCanaisDerivados:boolean;

function TThreadCalculo.CombinarEscalarDados:boolean;




*)
// ***************************************************************************
//  Abre o arquivo origem e le o header e iguala o header destino
// ***************************************************************************

function   TThreadCalculo.Preparar_Arquivos(opt1,nArq,TotArq:integer):boolean;
const
  arr_ext:array[1..13] of string[8] = ('.ASD','.ORD','.STA','.T_L','.L_C','.T_L','.PIC','.RNF','_med.RSP','_ros.RSP',
                                       '_int.RSP','_dv.RSP','_fil.RSP');
var s0,s1,s2:string;
    i1:integer;
    r1:single;

begin
  Preparar_Arquivos:=false;

  if Param0.Total_Arquivos>0 then
  begin
    Param0.Infile1:=Param0.arquivos_sel[nArq];
    Param0.OutFile:=ChangeFileExt(Param0.arquivos_sel[nArq],arr_ext[opt1]);
    if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

    str(TotArq:3,s0);
    str(nArq:3,s2);
    case opt1 of
      1 :Descricao:='Auto Espectro (';
      2 :Descricao:='Análise de Ordem (';
      3 :Descricao:='Estatisticas (';
      4 :Descricao:='Tempo em Nivel (';
      5 :Descricao:='Cruz.por Nivel (';
      6 :Descricao:='Dens. Probabil (';
      7 :Descricao:='ASCII dos Picos (';
      8 :Descricao:='Rainflow (';
      9 :Descricao:='Remover Media (';
      10 :Descricao:='Calcular Roseta (';
      11:Descricao:='Integrar (';
      12:Descricao:='Derivar (';
      13:Descricao:='Filtrar (';
    end;
    Descricao:=Descricao+s2+' de '+s0+'): '+s1;
    Param0.Tot_Sel1:=1;
  end;

  if (param0.tot_sel1=0) then exit;

  tipo_acao:=0;      Synchronize(Sincronizar);   if not retorno_sinc then exit;

  fx_ok:=false;
  f1_ok:=false;
  new(h1);
  tipo_acao:=1;      Synchronize(Sincronizar);    f1_ok:=retorno_sinc;
  if not f1_ok then
  begin
    close_file(fl1);
    dispose(h1);
    exit;
  end;

  new(hx);
  hx^:=h1^;   // igualo os registros
  hx^.ident:='RPCWR1';

  porcento:=0;

  if Param0.Total_Arquivos>0 then
  begin
    Param0.Tot_Sel1:=h1^.nc;
    Param0.pt_ini:=0;
    Param0.pt_fin:=h1^.np;
    for i1:=1 to h1^.nc do
    begin
      Param0.can_sel1[i1]:=i1;
      Param0.IncluiCanal[i1]:=true;

      case opt1 of
        4,5,6,8:begin // preciso acertar os fundos de escala e bandas para calculo
              Param0.nbandas[i1]:=Param0.nBandas[1];

              if not Param0.mult_Rainflow then // se for multi-raionflow já calculei as estatísticas de todos os arquivos
              begin
                r1:=h1^.desc_can[i1].stat[2];
                if (abs(r1)>1e-5) then Param0.fEscalaMax[i1]:=r1 else Param0.fEscalaMax[i1]:=h1^.desc_can[i1].escala_v10;

                r1:=h1^.desc_can[i1].stat[1];
                if (abs(r1)>1e-5) then Param0.fEscalaMin[i1]:=r1 else Param0.fEscalaMin[i1]:=-h1^.desc_can[i1].escala_v10;
              end;
            end;
        7:begin
            Param0.RemoveValor[i1]:=true;
            Param0.FEscalaMax[i1]:=h1^.desc_can[i1].stat[3];
          end;
      end;
    end;
  end;

  Preparar_Arquivos:=true;
end;

// ***************************************************************************
// ***************************************************************************
// ok - testado e retestado
// ***************************************************************************
// ***************************************************************************

function   TThreadCalculo.Analise_espectral:boolean;
label 10,20;

var i1,i2,i3:integer;
    cont1,calculo_ok:boolean;
    select_frame,use_frame:boolean;
    canal0,err1:byte;
    npt_fr,TotalFrames,aux1,aux2,NErro:integer;
    bl_ini,bl_fin,bl_atu,pos1,np2:integer;
    pt1_atu,total_pt,pt_blc,pos_bl_ini:integer;
    nrepeat,tot_fr,ind_fr,inc_pt_fr:integer;
    n0,log2_lines:integer;
    r1,r2,pi_2:single;
    a,b,c,d,m1,m2:extended;
    ct1:double;
    max_a,a1,a2:extended;

    xarr,yarr,sintable : p_arr8196;
    res0:array [1..128] of p_Spectrum;

    InBuf:array[1..64] of ptr_vetor_dados;

    fr_ini:integer;
    r5:single;

    blc1,bl_ind,bl_read,aux_val0,aux_val1:integer;

    nArq,TotArq:integer;

begin

  analise_espectral:=false;
  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin
    if not Preparar_arquivos(1,nArq,TotArq) then goto 20;

    new(xarr);
    new(yarr);
    new(sintable);

    for i1:=1 to Param0.tot_sel1 do
    begin
      new(res0[i1]);
      fillchar (res0[i1]^,sizeof(res0[i1]^),0);
    end;

    for i1:=1 to 64 do
    begin
      new(InBuf[i1]);
      fillchar (InBuf[i1]^,sizeof(InBuf[i1]^),0);
    end;

    calculo_ok:=false;
    cont1:=false;

    npt_fr:= pt_calc_freq[Param0.npt_calculo];   // ponto por frame p/ calculo da fft

    hx^.tipo_arqu:=1;
    hx^.np:= npt_fr div 2;
    hx^.df:= hx^.freq_amo/npt_fr;
    hx^.nc:=Param0.tot_sel1;
    for i1:=1 to hx^.nc do  hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]]; // acerto o numero de canais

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

      if (h1^.tipo_arqu in [10..19]) then h1^.tipo_arqu:=h1^.tipo_arqu+10;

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
          if ((ind_fr = 0) or (i1=TotalFrames)) then use_frame := false else use_frame := true;
          inc(ind_fr);
          if ind_fr > nrepeat then ind_fr := 0;
        end;

        if use_frame then
        begin
          for i2:=1 to Param0.tot_sel1 do   // incremento dos canais a calcular
          begin
            fillchar (xarr^,sizeof(xarr^),0);
            fillchar (yarr^,sizeof(yarr^),0);

            canal0:=Param0.can_sel1[i2];
            for i3:=1 to npt_fr do
            begin
              pos1:=(pt1_atu + (i3-1))*h1^.nc - aux_val0 + canal0;
              blc1:= (pos1-1) div aux_val1;
              pos1:= pos1-blc1*aux_val1;

              xarr^[i3-1]:=InBuf[blc1+1]^[pos1];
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
                end;
            end;

            FFT_new (xarr,yarr,sintable,log2_lines,npt_fr,0);            // calculate FFT

            for i3:= 0 to trunc(npt_fr/2) do
            begin
              a:=xarr^[i3];       b:=-yarr^[i3];   c:=xarr^[i3];       d:=yarr^[i3];

              r1:=ct1*(a*c-b*d);                   r2:=ct1*(b*c+a*d);    // ASD calculations
              if Param0.Tipo_Espectro=2 then //  espectro de maximos
              begin
                if res0[i2]^[i3].a<r1 then res0[i2]^[i3].a:=r1;
                if res0[i2]^[i3].b<r1 then res0[i2]^[i3].b:=r2;
              end
              else
              begin
                res0[i2]^[i3].a:=res0[i2]^[i3].a+r1;
                res0[i2]^[i3].b:=res0[i2]^[i3].b+r2;
              end;
            end;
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

      for i1:=1 to Param0.tot_sel1 do
      begin
        if Param0.Tipo_Espectro=1 then   // divido para achar media
        begin
          for i2:= 0 to trunc(npt_fr/2) do
          begin
            res0[i1]^[i2].a:=res0[i1]^[i2].a/Tot_Fr;
            res0[i1]^[i2].b:=res0[i1]^[i2].b/Tot_Fr;
          end;
        end;

        // para DC noise floor

        max_a:=0;
        for i2:=0 to trunc(npt_fr/2) do
        begin
          a1:=sqrt( sqr(res0[i1]^[i2].a)+sqr(res0[i1]^[i2].b));
          if a1>max_a then max_a:=a1;
        end;

        if (max_a>1e-8) then
        begin
          a1:=10/ln(10);
          for i2:=0 to trunc(npt_fr/2) do
          begin
            a2:=sqrt( sqr(res0[i1]^[i2].a)+sqr(res0[i1]^[i2].b));

            if a2>1e-12 then a2:=a1*ln(a2/max_a);

            if a2<(-Param0.noise_floor) then
            begin
              res0[i1]^[i2].a:=1e-12;
              res0[i1]^[i2].b:=0;
            end;
          end;
        end;

        if not escrever_dados_frequencia (i1,hx,res0[i1],Param0.Outfile,false,flx) then
        begin
          NErro:=4;
          goto 10;
        end;
      end;

      calculo_ok:=true;

      if Param0.AbreGrafico then
      begin
        if TotalJanelas<8 then
        begin
          inc(TotalJanelas);
          Tipo_Display[TotalJanelas]:=10;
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

    for i1:=1 to Param0.tot_sel1 do dispose(res0[i1]);
    for i1:=1 to 64 do dispose(InBuf[i1]);

    dispose(h1);
    dispose(hx);
    dispose(sintable);
    dispose(xarr);
    dispose(yarr);
    analise_espectral:=calculo_ok;

20:
    if Terminated then break;
  end;
end;

// ***************************************************************************
// ***************************************************************************
//    Analise de Ordem
// ***************************************************************************
// ***************************************************************************

function   TThreadCalculo.Analise_Ordem:boolean;
label 10,20;

var i0,i1,i2,i3:integer;
    cont1,calculo_ok:boolean;
    xarr,yarr,sintable : p_arr8196;
    res0:array [1..128] of p_Spectrum;
    InBuf:array[1..64] of ptr_vetor_dados;

    npt_fr,NErro,n1,n2,pos0,pos1:integer;

    CanalRef,ordem,tp_ref,Canal0:integer;
    ValAtual,ValPasso,ValIni,ValFin:single;

    pt_blc,tot_bl,pt_last:integer;
    ct1,kr1:double;
    log2_lines:integer;

    r1,r2,r3,r4,a1,a2,pi_2:single;
    np2,nbd:integer;
    Going_Up,calcula:boolean;

    bd1:integer;
    n3:integer;
    a,b,c,d,m1,m2:extended;

    first1:boolean;
    bd2:integer;
    ani,anf,nbd1, bl_ini,bl_ind, bl_read,aux_val0,aux_val1,pt1_atu,blc1:integer;

    TotArq,nArq:integer;

begin
  analise_Ordem:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin

    if not Preparar_arquivos(2,nArq,TotArq) then goto 20;

    new(xarr);       new(yarr);    new(sintable);

    for i1:=1 to Param0.tot_sel1 do
    begin
      new(res0[i1]);    fillchar (res0[i1]^,sizeof(res0[i1]^),0);
    end;

    for i1:=1 to 64 do
    begin
      new(InBuf[i1]);       fillchar (InBuf[i1]^,sizeof(InBuf[i1]^),0);
    end;

    calculo_ok:=false;
    cont1:=false;

    npt_fr:= pt_calc_freq[Param0.npt_calculo];   { ponto por frame p/ calculo da fft }

    hx^.tipo_arqu:=12;
    hx^.np:= npt_fr div 2;
    hx^.df:= hx^.freq_amo/npt_fr;
    hx^.nc:= Param0.tot_sel1;
    for i1:=1 to hx^.nc do hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]];   //  acertar o numero de canais

    tipo_acao:=2;                   Synchronize(Sincronizar);         fx_ok:=retorno_sinc;

    if fx_ok then
    begin
      tipo_acao:=3;                 Synchronize(Sincronizar);         cont1:=retorno_sinc;
    end;

    if cont1 then
    begin

      pt_blc:=(32768 div h1^.nc);                    // pontos por bloco
      tot_bl:=((h1^.np-1) div pt_blc) + 1;           // total de blocos do arquivo
      pt_last:=h1^.np - pt_blc*(tot_bl-1);

      NErro:=0;

      ct1:=2*hx^.dt/npt_fr;
      FFT_prep(sintable,log2_lines,npt_fr);

      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1)div pt_blc) + 1;  { total de blocos do arquivo }

      ValIni   := Param0.Val_Inicial;
      ValFin   := Param0.Val_final  ;
      ValPasso := Param0.Val_Passo  ;
      if ValIni>ValFin then ValPasso:=-ValPasso;
      Going_Up := (ValPasso>0);

      CanalRef := Param0.Canal_Ref;
      tp_ref   := Param0.tipo_ref;
      ordem    := Param0.grau_ordem;

      ValAtual:=ValIni;
      nbd:=0;
      pi_2:=pi/2;

      n1:=0;
      kr1:=100/tot_bl;
      calcula:=false;

      first1:=true;
      case Param0.npt_calculo of
        1:nbd1:=3;
        2:nbd1:=6;
        3:nbd1:=12;
        4:nbd1:=24;
      end;


      bl_ini:=0;
      bl_ind:=bl_ini;

      if (tot_bl-bl_ini)<64 then bl_read:=(tot_bl -bl_ini) else bl_read:=64;

      for i1:=1 to bl_read do
      begin
        if not ler_dados_tempo(tipo1,h1,InBuf[i1],bl_ind,Param0.infile1,fl1,false) then
        begin
          NErro:=1;
          goto 10;
        end;
        inc(bl_ind);
      end;

      pt1_atu:=0;
      aux_val1 := pt_blc*h1^.nc;
      aux_val0:=0;


      for i0:=0 to tot_bl-1 do
      begin

        if bl_ind<tot_bl then  // nao acabei de ler, posso precisar completar
        begin
          if (i0+1)>(bl_ind-32) then        // deslocar os blocos finais para o comeco e ler mais blocos
          begin
            for i2:=1 to 32 do InBuf[i2]^:=InBuf[i2+32]^;

            if (tot_bl-bl_ind)<32 then bl_read:=(tot_bl-bl_ind) else bl_read:=32;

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

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:=1 to pt_blc do
        begin

          pos0:=(pt1_atu + (i1-1))*h1^.nc - aux_val0 + CanalRef;

          blc1:= (pos0-1) div aux_val1;
          pos1:= pos0-blc1*aux_val1;

          r1:=InBuf[blc1+1]^[pos1];

          if going_up then calcula := (r1>ValAtual)  else calcula := (r1<ValAtual);

          if calcula then
          begin
             // verificando de onde vou comecar a ler os pontos
            if pos0-(hx^.np*h1^.nc)<=0 then pos0:=0 else pos0:=pos0-(hx^.np*h1^.nc);

            for i2:=1 to Param0.tot_sel1 do   { incremento canais }
            begin
              fillchar (xarr^,sizeof(xarr^),0);
              fillchar (yarr^,sizeof(yarr^),0);

              canal0:=Param0.can_sel1[i2];
              for i3:=1 to npt_fr do
              begin
                pos1:=pos0 + (i3-1)*h1^.nc + canal0;

                blc1:= (pos1-1) div aux_val1;
                pos1:= pos1-blc1*aux_val1;

                xarr^[i3-1]:=InBuf[blc1+1]^[pos1];
              end;

              case Param0.Tipo_Janela of
                1:; { retangular}
                2:begin { hanning }
                    m1:=0;
                    for i3:=0 to npt_fr-1 do m1:=m1+xarr^[i3];
                    m1:=m1/npt_fr;
                    np2:=npt_fr div 2;
                    for i3:=0 to npt_fr-1 do
                    begin
                      r2:=(0.5+0.5*cos((i3-np2)*pi/np2));
                      xarr^[i3] :=pi_2*((1-r2)*m1 + r2*xarr^[i3]);
                    end;
                  end;
              end;

              FFT_new (xarr,yarr,sintable,log2_lines,npt_fr,0);                       { calculate FFT on each frame }

              if tp_ref=1 then r1:=ValAtual/60 else r1:=ValAtual;
              bd1:= trunc (ordem*r1/hx^.df);

              n2:=bd1-Param0.df_calc;   a1:=0;  r1:=0; r2:=0;
              bd2:=0;
              for i3:=0 to 2*Param0.df_calc do
              begin
                if (n2<= hx^.np) and (n2>0) then
                begin
                  a:=xarr^[n2];       b:=-yarr^[n2-1];     c:=xarr^[n2-1];       d:=yarr^[n2-1];
                  r3:= ct1*(a*c-b*d);   r4:= ct1*(b*c+a*d);  a2:= sqrt(sqr(r3)+sqr(r4));  // ASD calculations

                  if a2>a1 then
                  begin
                    bd2:=n2;
                    r1:=r3;
                    r2:=r4;
                    a1:=a2;
                  end;

                  inc(n3);
                end;
                inc(n2);
              end;

              Param0.npt_calculo:=2;
              case Param0.npt_calculo of
                1:begin
                    ani:=bd2-1;
                    anf:=bd2+1;
                  end;
                2:begin
                    ani:=bd2-2;
                    anf:=bd2+3;
                  end;
                3:begin
                    ani:=bd2-5;
                    anf:=bd2+6;
                  end;
                4:begin
                    ani:=bd2-11;
                    anf:=bd2+12;
                  end;
              end;


              r1:=0; r2:=0;
              for i3:=ani to anf do
              begin
                if i3>0 then
                begin
                  a:=xarr^[i3-1];       b:=-yarr^[i3-1];     c:=xarr^[i3-1];       d:=yarr^[i3-1];
                  r3:= ct1*(a*c-b*d);   r4:= ct1*(b*c+a*d);  a2:= sqrt(sqr(r3)+sqr(r4));  // ASD calculations

                  r1:=r1+r3;
                  r2:=r2+r4;
                end;

              end;

              res0[i2]^[n1].a:=r1; //  /   nbd1;
              res0[i2]^[n1].b:=r2; //  / nbd1;

            end;

            inc(n1);   // incremento o total de bandas

            ValAtual:=ValAtual+ValPasso;
            calcula:=false;
          end;
          inc(pt1_atu);
        end;

        porcento:=round( (i0*kr1));

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;

      for i1:=1 to Param0.tot_sel1 do    // vou gravar os dados em disco
      begin
        if not escrever_dados_frequencia (i1,hx,res0[i1],Param0.Outfile,false,flx) then
        begin
          NErro:=4;
          goto 10;
        end;
      end;

      hx^.np:=n1;
      hx^.delta_rpm:=valpasso;
      hx^.valor_ini:=ValIni;

      tipo_acao:=3;                 Synchronize(Sincronizar);         if not retorno_sinc then goto 10;

      calculo_ok:=true;

      if Param0.AbreGrafico then
      begin
        if TotalJanelas<8 then
        begin
          inc(TotalJanelas);
          Tipo_Display[TotalJanelas]:=13;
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

    for i1:=1 to Param0.tot_sel1 do dispose(res0[i1]);
    for i1:=1 to 64 do dispose(InBuf[i1]);

    dispose(h1);
    dispose(hx);
    dispose(sintable);
    dispose(xarr);
    dispose(yarr);
    analise_Ordem:=calculo_ok;

20:
    if Terminated then break;
  end;
end;


{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function  TThreadCalculo.Estatisticas:boolean;
label 10,20;

var d1:ptr_vetor_dados;
    cont1,calculo_ok:boolean;
    regd1:ptr_stat_type;
    auxr:stat_type;

    tot_bl,pt_blc,pt_last,Canal0:integer;
    i0,i1,i2,pos1,NErro:integer;
    r1,Kr1:Single;

    ind0,ind1,ind2,nc1:integer;
    mean1:double;

    minimum,maximum,mean,rms,
    min0,max0,mean0,rms0:array [1..128] of extended;
    pmin,pmax,pmin0,pmax0:array[1..128] of integer;
    n1:integer;

    nArq,TotArq:integer;

begin
  Estatisticas:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin

    if not preparar_Arquivos(3,nArq,TotArq) then goto 20;

    new(d1);
    new(regd1);
    cont1:=false;
    calculo_ok:=false;

    hx^.nc:=Param0.tot_sel1;
    hx^.tipo_arqu:=6;
    hx^.stat_w_size:=param0.npt_calculo;

    for i1:=1 to hx^.nc do
      hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]];

    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    hx^.np:=  (((Param0.pt_fin - Param0.pt_ini-1) div param0.npt_calculo)+1)*param0.npt_calculo;

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np - pt_blc*(tot_bl-1);

      fillchar (regd1^,sizeof(regd1^),0);

      for i1:=1 to hx^.nc do
      begin
        minimum[i1]:=1e100;     maximum[i1]:=-1e100;    mean[i1]:=0;    rms[i1]:=0;
        min0[i1]:=1e100;        max0[i1]:=-1e100;       mean0[i1]:=0;   rms0[i1]:=0;
        pmin[i1]:=0;            pmax[i1]:=0;
        pmin0[i1]:=0;           pmax0[i1]:=0;
      end;

      ind0:=0;
      ind1:=0;
      NErro:=0;

      kr1:=100/(tot_bl);

      n1:=1;
      ind2:=0;
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:= 1 to pt_blc do
        begin

          if (n1>=Param0.pt_ini) and (n1<=Param0.pt_fin) then
          begin

            for i2:= 1 to hx^.nc do
            begin
              nc1:=Param0.can_sel1[i2];
              pos1:=(i1-1)*h1^.nc + nc1;
              r1:=d1^[pos1];

              if r1>maximum[i2] then
              begin
                maximum[i2]:=r1;
                pmax[i2]:=n1;
              end;
              if r1<minimum[i2] then
              begin
                minimum[i2]:=r1;
                pmin[i2]:=n1;
              end;

              mean[i2]:=mean[i2]+r1;
              rms[i2]:=rms[i2]+sqr(r1);
            end;
            inc(ind1);
          end;

          inc(n1);    { para saber a posicao no arquivo }

          if ((ind1=param0.npt_calculo) or
             ((ind1>0) and (i0=tot_bl-1) and (i1=pt_blc))) and (ind1>0) then
          begin
            for i2:=1 to hx^.nc do
            begin
              mean0[i2]:=mean0[i2]+mean[i2];
              rms0[i2]:=rms0[i2]+rms[i2];
              if min0[i2]>minimum[i2] then
              begin
                min0[i2]:=minimum[i2];
                pmin0[i2]:=pmin[i2];
              end;

              if max0[i2]<maximum[i2] then
              begin
                max0[i2]:=maximum[i2];
                pmax0[i2]:=pmax[i2];
              end;

              mean[i2]:=mean[i2]/ind1; // param0.npt_calculo;
              rms[i2] :=rms[i2]/ind1; // param0.npt_calculo;

              auxr[1]:= minimum[i2];
              auxr[2]:= maximum[i2];
              auxr[3]:= mean[i2];
              auxr[4]:= abs(rms[i2]-sqr(mean[i2]));
              auxr[5]:= sqrt(rms[i2]);

              if auxr[2]-auxr[3] > auxr[3]-auxr[1] then auxr[6] := auxr[2]-auxr[3] else auxr[6] := auxr[3]-auxr[1];

             if abs(auxr[4])<ABS_ZERO then auxr[6] := 0 else auxr[6] := auxr[6]/sqrt(abs(auxr[4]));

              minimum[i2]:=1e100;
              maximum[i2]:=-1e100;
              mean[i2]:=0;
              rms[i2]:=0;

              inc(ind0);
              regd1^[ind0]:=auxr;

              if ind0=1024 then
              begin
                if not escrever_dados_Estatisticas(regd1,-1,Param0.outfile,flx,false) then goto 10;
                ind0:=0;
                inc(ind2);
              end;
            end;
            ind1:=0;
          end;
        end;
        porcento:=round(i0*kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;

      end;

      if ind0>0 then
        if not escrever_dados_Estatisticas(regd1,-1,Param0.outfile,flx,false) then goto 10;

      for i1:=1 to hx^.nc do
      begin
        with hx^.desc_can[i1] do
        begin
          dt_min:=pmin0[i1];
          dt_max:=pmax0[i1];

          mean0[i1]:=mean0[i1]/h1^.np;
          rms0[i1]:=rms0[i1]/h1^.np;

          stat[1] := min0[i1];
          stat[2] := max0[i1];
          stat[3] := mean0[i1];
          stat[4] := abs(rms0[i1]-sqr(mean0[i1]));
          stat[5] := sqrt(rms0[i1]);
          if stat[2]-stat[3] > stat[3]-stat[1] then stat[6] := stat[2]-stat[3] else stat[6] := stat[3]-stat[1];
          if abs(stat[4])<ABS_ZERO then stat[6] := 0 else stat[6] := stat[6]/sqrt(abs(stat[4]));

        end;

        // este codigo é para o caso de estar sendo chamado pela rotina do Rainflow de multiplos arquivos
        if (nArq=1) then
        begin
          Param0.fEscalaMin[i1]:=min0[i1];
          Param0.fEscalaMax[i1]:=max0[i1];
        end
        else
        begin
          if (Param0.fEscalaMin[i1]>min0[i1]) then Param0.fEscalaMin[i1]:=min0[i1];
          if (Param0.fEscalaMax[i1]<max0[i1]) then Param0.fEscalaMax[i1]:=max0[i1];
        end;
      end;

      tipo_acao:=3;      Synchronize(Sincronizar);   calculo_ok:=retorno_sinc;  // salvar header

      for i1:=1 to Param0.tot_sel1 do  // acertar as estatisticas do header do arquivo temporal
      begin
        with h1^.desc_can[Param0.can_sel1[i1]] do
        begin
          dt_min:=hx^.desc_can[i1].dt_min;
          dt_max:=hx^.desc_can[i1].dt_max;
          stat:=hx^.desc_can[i1].stat;
        end;
      end;
      for i1:=1 to hx^.nc do
      begin
        Param0.fEscalaMin[i1]:= get_next_value(false,Param0.fEscalaMin[i1]);
        Param0.fEscalaMax[i1]:= get_next_value(true ,Param0.fEscalaMax[i1]);
      end;

      tipo_acao:=20;      Synchronize(Sincronizar);   calculo_ok:=retorno_sinc;  // salvar header do sinal temporal

      Calculo_ok:=true;

      if Param0.AbreGrafico then
      begin
        if TotalJanelas<8 then
        begin
          inc(TotalJanelas);
          Tipo_Display[TotalJanelas]:=3;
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

    dispose(regd1);
    dispose(d1);
    dispose(h1);
    dispose(hx);

20:
    if Terminated then break;
  end;
  Estatisticas:=Calculo_OK;
end;


{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function   TThreadCalculo.Time_At_Level:boolean;
label 10,20;

var d1:ptr_vetor_dados;
    regd1:array [1..128] of ptr_level_type;
    calculo_ok,cont1:boolean;
    i0,i1,i2,i3:integer;
    D_fs:single_arr128;
    Last_bd:integer_arr128;
    NErro,Tot_bl,pt_blc,pt_last:integer;
    canal0,pos1,auxi,n1:integer;
    kr1,r1:single;

    nArq,TotArq,tp1:integer;

begin
  Time_at_level:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;
  if param0.tipo_calculo>200 then tp1:=param0.tipo_calculo-400 else tp1:=param0.tipo_calculo-100;

  for nArq:=1 to TotArq do
  begin

    if not preparar_Arquivos(4+(tp1-20),nArq,TotArq) then goto 20;

    new(d1);
    for i1:= 1 to 128 do new(regd1[i1]);
    cont1:=false;
    calculo_ok:=false;

    hx^.nc:=Param0.tot_sel1;
    for i1:=1 to hx^.nc do
      hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]];

    if tp1 in [20,22] then hx^.tipo_arqu:=8 else hx^.tipo_arqu:=9;

    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;
    end;

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np - pt_blc*(tot_bl-1);

      for i1:= 1 to hx^.nc do
      begin
        for i2:=1 to 256 do regd1[i1]^.val_bd[i2]:=0;
        regd1[i1]^.nbd:=Param0.nbandas[i1];

        regd1[i1]^.f_scale_max:=Param0.fEscalaMax[i1];
        regd1[i1]^.f_scale_min:=Param0.fEscalaMin[i1];

        for i2:=1 to 20 do regd1[i1]^.reserv[i2]:=0;

        d_fs[i1]   :=(regd1[i1]^.f_scale_max-regd1[i1]^.f_scale_min)/regd1[i1]^.nbd;
        if d_fs[i1]<1e-4 then d_fs[i1]:=1;
        last_bd[i1]:=0;
      end;

      NErro:=0;
      n1:=0;
      kr1:=100/(tot_bl*hx^.nc);
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:= 1 to hx^.nc do
        begin
          canal0:=Param0.can_sel1[i1];

          if hx^.tipo_arqu=8 then
          begin
            for i2:= 1 to pt_blc do
            begin
              if ((n1+i2)>=Param0.pt_ini) and ((n1+i2)<=Param0.pt_fin) then
              begin
                pos1:=(i2-1)*h1^.nc+canal0;
                r1:=d1^[pos1];

                r1:=(r1-regd1[i1]^.f_scale_min)/d_fs[i1];

                auxi:=trunc(r1)+1;

                { aqui tambem devo depois considerar as intermediarias por um regra de 3 }

                if auxi>256 then auxi:=256;
                if auxi>0 then  inc(regd1[i1]^.val_bd[auxi]);
              end;
            end;
          end
          else
          begin
            for i2:= 1 to pt_blc do
            begin
              if ((n1+i2)>=Param0.pt_ini) and ((n1+i2)<=Param0.pt_fin) then
              begin

                pos1:=(i2-1)*h1^.nc+canal0;
                r1:=d1^[pos1];

                r1:=(r1-regd1[i1]^.f_scale_min)/d_fs[i1];

                auxi:=trunc(r1)+1;

                if auxi>256 then auxi:=256;
                if (auxi>1) and (auxi<>last_bd[i1]) then
                begin
                  if (last_bd[i1]>0) and (auxi>last_bd[i1]) then// colocado para contar somente na subida
                  begin
  {                  if last_bd[i1]>auxi then
                    begin                     // faco loop p/ contar as intermediarias
                      for i3:=last_bd[i1]-1 downto auxi do inc(regd1[i1]^.val_bd[i3]);
                    end
                    else
                    begin}
                      for i3:=last_bd[i1] to auxi-1 do inc(regd1[i1]^.val_bd[i3]);
  {                  end;  }
                  end;
                  last_bd[i1]:=auxi;
                end;
              end;
            end;
          end;

          porcento:=round( (i0*hx^.nc +i1) *kr1);

          if Terminated then
          begin
            NErro:=3;
            goto 10;
          end;
        end;
        n1:=n1+pt_blc;
      end;

      for i1:=1 to hx^.nc do
        if not escrever_dados_TLevel(regd1[i1],i1,Param0.outfile,flx,false) then goto 10;

      calculo_ok:=true;

      if Param0.AbreGrafico then
      begin
        if TotalJanelas<8 then
        begin
          inc(TotalJanelas);
          Tipo_Display[TotalJanelas]:=tp1-16;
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

    dispose(d1);
    dispose(h1);
    dispose(hx);
    for i1:=1 to 128 do dispose(regd1[i1]);

20:
    if Terminated then break;
  end;

end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function  TThreadCalculo.CalcularPicos:boolean;
label 10,20;

var d1:ptr_vetor_dados;
    cont1,calculo_ok,first:boolean;

    tot_bl,pt_blc,pt_last,Canal0:integer;
    i0,i1,i2,pos1,NErro:integer;
    r1,Kr1:Single;

    ind0,ind1,ind2,nc1:integer;

    subindo :array [1..128] of boolean;
    pico,vale,delta:array [1..128] of single;
    dt_ok,pico_ok:array[1..128] of ptr_vetor_dados;

    np0:array[1..128] of integer;
    mx1,n1,ior:integer;

    txt1:TextFile;

    TotArq,nArq:integer;

begin
  CalcularPicos:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin

    if not preparar_Arquivos(7,nArq,TotArq) then goto 20;

    new(d1);
    cont1:=false;
    calculo_ok:=false;

    hx^.nc:=Param0.tot_sel1;
    hx^.np:=  (((Param0.pt_fin - Param0.pt_ini-1) div param0.npt_calculo)+1)*param0.npt_calculo;

    for i1:=1 to hx^.nc do
    begin
      new(pico_ok[i1]);
      new(dt_ok[i1]);
    end;

      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np - pt_blc*(tot_bl-1);

      for i1:=1 to hx^.nc do
      begin
        fillchar (pico_ok[i1]^,sizeof(pico_ok[i1]^),0);
        fillchar (dt_ok[i1]^,sizeof(dt_ok[i1]^),0);

        nc1:=Param0.can_sel1[i1];
        subindo[i1]:=false;
        pico[i1]:=0;
        vale[i1]:=0;
        delta[i1]:=(h1^.desc_can[nc1].stat[2]-h1^.desc_can[nc1].stat[1])/100;
        np0[i1]:=0;
      end;

      ind0:=0;
      ind1:=0;

      NErro:=0;

      kr1:=100/(tot_bl);

      n1:=1;
      ind2:=0;
      first:=true;
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:= 1 to pt_blc do
        begin

          if (n1>=Param0.pt_ini) and (n1<=Param0.pt_fin) then
          begin

            for i2:= 1 to hx^.nc do
            begin
              nc1:=Param0.can_sel1[i2];
              pos1:=(i1-1)*h1^.nc + nc1;
              r1:=d1^[pos1];

              if first then
              begin
                pico[i2]:=r1;
                vale[i2]:=r1;
              end;

              if subindo[i2] then
              begin
                if r1>pico[i2] then pico[i2]:=r1;
                if (pico[i2]-vale[i2])>delta[i2] then
                begin
                  if (pico[i2]-r1)>delta[i2] then
                  begin
                    subindo[i2]:= false;
                    if np0[i2]<32767 then
                    begin
                      inc(np0[i2]);
                      pico_ok[i2]^[np0[i2]]:=pico[i2];
                      dt_ok[i2]^[np0[i2]]:=n1;
                      vale[i2]:=r1;
                    end;
                  end;
                end;
              end
              else
              begin
                if r1<vale[i2] then vale[i2]:=r1;
                if (pico[i2]-vale[i2])>delta[i2] then
                begin
                  if (r1-vale[i2])>delta[i2] then
                  begin
                    subindo[i2]:=true;
                    pico[i2]:=vale[i2];
                  end;
                end;
              end;
            end;
            inc(ind1);
            if first then first:=false;
          end;

          inc(n1);    // para saber a posicao no arquivo
        end;
        porcento:=round(i0*kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;

      end;

      mx1:=0;
      for i1:=1 to hx^.nc do
        if np0[i1]>mx1 then mx1:=np0[i1];


      assign(txt1,param0.outfile);
      rewrite(txt1);    ior:=ioresult;
      if ior=0 then
      begin
        for i1:=1 to mx1 do
        begin
          for i2:=1 to hx^.nc do
          begin
            if i1<=np0[i2] then write(txt1,(dt_ok[i2]^[i1]*h1^.dt):12:3,';',pico_ok[i2]^[i1]:12:3,';')
            else write(txt1,' ; ;');
          end;
          writeln(txt1);
        end;
        closeFile(txt1);
      end;
      Calculo_ok:= (ior=0);

10:

    for i1:=1 to hx^.nc do
    begin
      dispose(pico_ok[i1]);
      dispose(dt_ok[i1]);
    end;
    dispose(d1);
    dispose(h1);
    dispose(hx);

20:
    if Terminated then break;
  end;
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function  TThreadCalculo.Rainflow:boolean;
label 10,20;
var
  d1:ptr_vetor_dados;
  regd1,regd2:array [1..128] of ptr_rain_type;
  cont1:boolean;
  calculo_ok:boolean;
  i0,i1,i2,i3:integer;
  NErro:integer;
  d_fs:single_arr128;
  tot_bl,pt_blc,ini_pt,pt_last:integer;
  nc1,auxi,pos1:integer;
  r1,r2,kr1,actx:single;
  peakb:bool_arr128;
  amplx,amply,a1,a2:integer;

  go_up:bool_arr128;
  lastx:single_arr128;
  npos,iniband,sum:integer_arr128;
  npilha:array[1..128,1..256] of integer;

  nArq,TotArq:integer;

  // arquivos do multi rainflow
  nm_rnf:string;
  hd_rnf:ptr_file_head;


begin
  Rainflow:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  if Param0.Mult_Rainflow then
  begin
    nm_rnf:=Param0.outfile;

    if not Estatisticas then exit;

    tipo_acao:=30;  Synchronize(Sincronizar);   if not retorno_sinc then exit;

    new(hd_rnf);
    for i1:=1 to Param0.tot_sel1 do
    begin
      new(regd2[i1]);
      fillchar (regd2[i1]^,sizeof(regd2[i1]^),0);
    end;
  end;


  for nArq:=1 to TotArq do
  begin
    if not preparar_Arquivos(8,nArq,TotArq) then goto 20;

    new(d1);
    for i1:=1 to Param0.tot_sel1 do
    begin
      new(regd1[i1]);
      fillchar (regd1[i1]^,sizeof(regd1[i1]^),0);
    end;

    cont1:=false;
    calculo_ok:=false;

    hx^.nc:=Param0.tot_sel1;
    hx^.tipo_arqu:=7;
    for i1:=1 to hx^.nc do
    begin
      hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]];

      regd1[i1]^.total:=0;
      regd1[i1]^.nbd:=Param0.nbandas[i1];

      regd1[i1]^.f_scale_max:=Param0.fEscalaMax[i1];
      regd1[i1]^.f_scale_min:=Param0.fEscalaMin[i1];

      for i2:=1 to 20 do regd1[i1]^.reserv[i2]:=0;

      d_fs[i1]   :=(regd1[i1]^.f_scale_max-regd1[i1]^.f_scale_min)/regd1[i1]^.nbd;
      regd1[i1]^.d_fscale := d_fs[i1];

      if Param0.Mult_Rainflow and (nArq=1) then regd2[i1]^:=regd1[i1]^;

    end;
    if Param0.Mult_Rainflow and (nArq=1) then hd_rnf^:=hx^;

    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                 { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np - pt_blc*(tot_bl-1);

      NErro:=0;

      kr1:=100/(tot_bl);

      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        if i0=0 then
        begin
          for i1:=1 to hx^.nc do
          begin
            nc1:=Param0.can_sel1[i1];
            r1:=d1^[i1];             { primeiro ponto do canal }
            r2:=d1^[h1^.nc +i1];     { segundo  ponto do canal }

            go_up [i1] := r2>r1;
            lastx [i1] := r1;
            npos  [i1] := 1;

            auxi:= trunc((r1-regd1[i1]^.f_scale_min)/d_fs[i1])+1;
            if auxi<1 then auxi:=1
            else if auxi>128 then auxi:=128;

            npilha[i1,1]:= auxi;

            iniband[i1]:=1;

            sum[i1]:=0;
          end;
          ini_pt:=2;
        end
        else ini_pt:=1;


        for i1:=1 to 128 do peakb[i1]:=false;
        for i1:= ini_pt to pt_blc do
        begin
          for i2:= 1 to hx^.nc do
          begin
            nc1:=Param0.can_sel1[i2];
            pos1:=(i1-1)*h1^.nc + nc1;
            actx:=d1^[pos1];

            if go_up[i2] then
            begin
              if (actx < lastx[i2]) then
              begin
                peakb[i2]:= true;       { peak }
                go_up[i2] := false;
              end;
            end
            else
            begin
              if (actx> lastx[i2])then
              begin
                peakb[i2] :=true;
                go_up[i2] := true;
              end;
            end;

            if peakb[i2] then
            begin
              inc(npos[i2]);

              auxi:= trunc((lastx[i2]-regd1[i2]^.f_scale_min)/d_fs[i2])+1;
              if auxi<1 then auxi:=1
              else if auxi>128 then auxi:=128;

              npilha[i2,npos[i2]]:= auxi;

              cont1 := false;
              repeat
                if ((npos[i2]-2)<iniband[i2]) then cont1 := true
                else
                begin     { este teste verifica se o ciclo ocorreu na mesma banda e descarta-o}
                  if npilha[i2,npos[i2]-1] = npilha[i2,npos[i2]] then npos[i2] := npos[i2]-2
                  else
                  begin
                    amplx := abs(npilha[i2,npos[i2]]-npilha[i2,npos[i2]-1]);
                    amply := abs(npilha[i2,npos[i2]-2]-npilha[i2,npos[i2]-1]);
                    if (amplx<amply) then cont1 := true
                    else
                    begin
                      if (iniband[i2]=(npos[i2]-2)) then
                      begin
                        if (amplx>amply) then inc(iniband[i2]);
                        cont1 := true;
                      end
                      else
                      begin
                        if (amplx >= amply) then
                        begin
                          if (npilha[i2,npos[i2]-2]>npilha[i2,npos[i2]-1]) then
                          begin
                            a1:= npilha[i2,npos[i2]-2];
                            a2:= npilha[i2,npos[i2]-1];
                          end
                          else
                          begin
                            a1:= npilha[i2,npos[i2]-1];
                            a2:= npilha[i2,npos[i2]-2];
                          end;
                          if (a1>0) and (a2>0) then
                          begin
                            regd1[i2]^.mat[a1,a2] := regd1[i2]^.mat[a1,a2] + 1;
                            npilha[i2,npos[i2]-2] := npilha[i2,npos[i2]];
                            inc(sum[i2]);
                          end;
                          npos[i2] := npos[i2]-2;
                        end;
                      end;
                    end;
                  end;
                end;
              until cont1;
              peakb[i2] := false;
            end;   { contagem do pico }
            lastx[i2]:=actx;
          end;
        end;

        porcento:=round(i0*kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;

      for i1:=1 to hx^.nc do
      begin
        inc(npos[i1]);   { para incluir o ultimo ponto }

        auxi:= trunc((lastx[i1]-regd1[i1]^.f_scale_min)/d_fs[i1])+1;
        if auxi<1 then auxi:=1 else if auxi>128 then auxi:=128;

        npilha[i1,npos[i1]]:= auxi;

        if npilha[i1,npos[i1]]=npilha[i1,npos[i1]-1] then dec(npos[i1]);
        with regd1[i1]^ do
        begin
  {        for i2 := 1 to  iniband[i1]-1 do
          begin
            inc(npos[i1]);
            npilha[npos[i1]]:= npilha[i2];}

            cont1 := false;
            repeat
              if (npos[i1]-2)<iniband[i1]  then cont1 := true
              else
              begin
                if npilha[i1,npos[i1]-1] = npilha[i1,npos[i1]] then npos[i1] := npos[i1]-2
                else
                begin
  {                amplx := abs(npilha[i1,npos[i1]]-npilha[i1,npos[i1]-1]);
                  amply := abs(npilha[i1,npos[i1]-2]-npilha[i1,npos[i1]-1]);
                  if amplx<amply then cont1 := true
                  else
                  begin}
                    if (npilha[i1,npos[i1]-2]>npilha[i1,npos[i1]-1]) then
                    begin
                      a1:= npilha[i1,npos[i1]-2];
                      a2:= npilha[i1,npos[i1]-1];
                    end
                    else
                    begin
                      a1:= npilha[i1,npos[i1]-1];
                      a2:= npilha[i1,npos[i1]-2];
                    end;
                    if (a1>0) and (a2>0) then  {************ 20-7-94, verificar **}
                    begin
                      mat[a1,a2] := mat[a1,a2] + 1;
                      npilha[i1,npos[i1]-2] := npilha[i1,npos[i1]];
                      inc(sum[i1]);
                    end;
                    npos[i1] := npos[i1]-2;
  {                end;  }
                end;
              end;
            until cont1;
  {        end;}
          total := sum[i1];
        end;
        if not escrever_dados_rainflow(regd1[i1],i1,Param0.outfile,flx,false) then goto 10;
      end;

      calculo_ok:=true;
      if Param0.Mult_Rainflow then
      begin
        for i1:=1 to hx^.nc do
        begin
          regd2[i1]^.total:= regd2[i1]^.total + trunc(regd1[i1]^.total*Param0.Valk[nArq]);
          for i2:=1 to 128 do
            for i3:=1 to 128 do
              regd2[i1]^.mat[i2,i3]:= regd2[i1]^.mat[i2,i3] + trunc(regd1[i1]^.mat[i2,i3]*Param0.Valk[nArq]);

        end;
      end;
    end;

  10:

    dispose(h1);   // arquivos abertos na PrepararArquivos
    dispose(hx);   // idem Acima
    dispose(d1);
    for i1:=1 to Param0.tot_sel1 do dispose(regd1[i1]);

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
    rainflow:=calculo_ok;

20:
    if Terminated then break;
  end;


  if Param0.Mult_Rainflow then
  begin
    // crio o arquivo de totalização
    new(hx);
    hx^:=hd_rnf^;
    Param0.OutFile:=nm_rnf;
    Erase_File(Param0.OutFile);
    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
      if cont1 then
      begin
        cont1:=true;
        for i1:=1 to hx^.nc do
          if not escrever_dados_rainflow(regd2[i1],i1,Param0.outfile,flx,false) then
          begin
            cont1:=false;
            break;
          end;
      end;
      close_file(flx);
      if (not cont1) then erase_file(Param0.outfile);
    end;

    for i1:=1 to Param0.tot_sel1 do dispose(regd2[i1]);
    dispose(hd_rnf);
    dispose(hx);
  end;


  if Param0.AbreGrafico then
  begin
    if TotalJanelas<8 then
    begin
      inc(TotalJanelas);
      Tipo_Display[TotalJanelas]:=7;
      DisplayName[TotalJanelas]:=Param0.Outfile;
    end;
  end;
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.RemoverMedia:boolean;
label 10,20;
var cont1,calculo_ok:boolean;
    NErro:integer;
    i0,i1,i2,i3:integer;
    d1,d2:ptr_vetor_dados;
    tot_bl,pt_blc,pt_last:integer;
    Kr1:single;
    aux_pos:integer_arr128;
    aux_ofse:single_arr128;
    auxr:single;
    pos1,pos2:integer;
    min0,max0,mean0,k_mult:double_arr128;

//    prv_val:array[1..10] of double_arr128;
//    np1,mx_np1:integer;

    nArq,TotArq:integer;

    n1:integer;
    r1:single;

begin
  RemoverMedia:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin
    if not preparar_Arquivos(9,nArq,TotArq) then goto 20;

    cont1:=false;
    calculo_ok:=false;

    with Param0 do    // preparando o cabecalho do arquivo de saida
    begin
      i0:=0;
      for i1:=1 to h1^.nc do
      begin
        if incluiCanal[i1] then
        begin
          inc(i0);
          aux_pos[i0]:=i1;
          hx^.desc_can[i0]:=h1^.desc_can[i1];
          if RemoveValor[i1] then
          begin
            for i2:=1 to 3 do hx^.desc_can[i0].stat[i2]:=hx^.desc_can[i0].stat[i2]-FEscalaMax[i1];
          end;
          aux_ofse[i0]:=FEscalaMax[i1];   // o campo tem o valor da media a remover

          min0[i0]:=1e99;
          max0[i0]:=-1e99;
          mean0[i1]:=0;

        end;
        k_mult[i1]:=1;
      end;
      if i0=0 then
      begin
        NErro:=30;
        goto 10;
      end;
      hx^.nc:=i0;
    end;

    tipo_acao:=2;         Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
    if fx_ok then
    begin
      tipo_acao:=3;       Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    new(d1);
    new(d2);

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

      fillchar (d1^,sizeof(d1^),0);
      fillchar (d2^,sizeof(d2^),0);

      NErro:=0;

      kr1:=100/(tot_bl);

      pos2:=0;
      n1:=0;

//      for i0:=1 to 10 do fillchar(prv_val[i0],sizeof(prv_val[i0]),0);
//      np1:=5;
//      mx_np1:=5;

      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:= 1 to pt_blc do
        begin
          inc(n1); // variavel auxiliar para ponto atual no arquivo total

//          inc(np1);

          for i2:= 1 to hx^.nc do
          begin
            pos1:= (i1-1)*h1^.nc + aux_pos[i2];
            auxr:=d1^[pos1] - aux_ofse[i2];

{            // teste de filtro

            for i3:= 1 to np1-1 do prv_val[i3,i2]:=prv_val[i3+1,i2];
            prv_val[np1,i2]:=auxr;

            auxr:=0;
            for i3:=1 to np1 do auxr:=auxr+prv_val[i3,i2];
            auxr:=auxr/np1;

{            prv_val[1,i2]:=prv_val[1,i2]+auxr;
            if (np1>=mx_np1) then
            begin
              auxr:=prv_val[1,i2] / mx_np1;

              inc(pos2);
              d2^[pos2]:=auxr*k_mult[i2];

              if min0[i2]>auxr then min0[i2]:=auxr;
              if max0[i2]<auxr then max0[i2]:=auxr;
              mean0[i2]:=mean0[i2]+auxr;

            end;
}
//  Rotina real
            inc(pos2);

            d2^[pos2]:=auxr*k_mult[i2];

            if min0[i2]>auxr then min0[i2]:=auxr;
            if max0[i2]<auxr then max0[i2]:=auxr;
            mean0[i2]:=mean0[i2]+auxr;

          end;

{          if (np1>=mx_np1) then
          begin
            fillchar(prv_val[1],sizeof(prv_val[1]),0);
            np1:=0;
          end;
}

          if (pos2+hx^.nc)>32768 then  // salvo dados arquivo 2
          begin
            if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            pos2:=0;
          end;
        end;

        porcento:=round( i0 * kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;

      if pos2>0 then  // salvo dados arquivo 2
      begin
        if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;
      end;


{    // ******* alterei e preciso remover
    hx^.np:=hx^.np div mx_np1;
    hx^.dt:=hx^.dt * mx_np1;
    hx^.freq_amo:=hx^.freq_amo / mx_np1;
    //*********************************
} 
      for i1:=1 to hx^.nc do
      begin
        hx^.desc_can[i1].stat[1]:=min0[i1];
        hx^.desc_can[i1].stat[2]:=max0[i1];
        if hx^.np>0 then hx^.desc_can[i1].stat[3]:=mean0[i1]/hx^.np;
      end;

      tipo_acao:=3;      Synchronize(Sincronizar);   calculo_ok:=retorno_sinc;  { salvar header }
      calculo_ok:=true;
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
    dispose(h1);
    dispose(hx);
    dispose(d1);
    dispose(d2);

20:
    if Terminated then break;
  end;
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }
// bool_arr1: false-tapper p/ media; true tapper p/ zero
//
function TThreadCalculo.RemoverBlocos:boolean;
label 10;

var cont1,calculo_ok:boolean;
    NErro:integer;
    i0,i1,i2,i3,i4:integer;
    aux_pos:integer_arr128;

    d1,d2,dr1:ptr_vetor_dados;

    pt_blc,pt1_atu,TotFr,bl1,bl_atu,tot_bl,pt_last,ar1:integer;
    pos1,lastFr,PosOut:integer;
    med1:single;

    fr1,fr2:array[1..128] of ^arr2050;
    first:boolean;
    twopi,r1:single;

    fr_cont:integer;

begin
  RemoverBlocos:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  { preparando o cabecalho do arquivo de saida }

//  hx^:=h1^;  { depois faco os acertos necessarios }

  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(d2);
  new(dr1);
  for i1:=1 to h1^.nc do
  begin
    new(fr1[i1]);
    new(fr2[i1]);
  end;

  if cont1 then
  begin

    TotFr:=((h1^.np-1) div Param0.PontosBloco) + 1;

    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc)+1;                    { bloco que contem o ponto final }
    pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

    pt1_atu:=0;
    bl1:=0;
    if not ler_dados_tempo(tipo1,h1,d2,bl1,Param0.infile1,fl1,false) then
    begin
      NErro:=1;
      goto 10;
    end;

    first:=true;
    posOut:=0;
    twopi:=2*pi;
    ar1:=0;
    fr_cont:=0;
    for i1:=1 to TotFr do
    begin
      bl_atu:=(pt1_atu div pt_blc)+1;                    { bloco que contem o ponto inicial da frame atual }

      if bl_atu<>bl1 then
      begin
        d1^:= d2^;
        ar1:=(i1-1)*Param0.PontosBloco - (bl1*pt_blc); // 32768 div h1^.nc);
        inc(bl1);

        if bl1<tot_bl then
        begin
          if not ler_dados_tempo(tipo1,h1,d2,bl1,Param0.infile1,fl1,false) then
          begin
            NErro:=2;
            goto 10;
          end;
        end;
      end;

      if not Param0.SelFrame[i1] then { frame nao esta selecionada para remover - logica inversa }
      begin
        { monto a frame }

        inc(fr_cont);

        for i2:=1 to h1^.nc do
          for i3:=1 to Param0.PontosBloco do
          begin
            pos1:=(ar1 + (i3-1))*h1^.nc;
            if (pos1+h1^.nc)>32768 then
            begin
              pos1:=pos1 - pt_blc*h1^.nc;
              fr2[i2]^[i3]:=d2^[pos1+i2];
            end
            else fr2[i2]^[i3]:=d1^[pos1+i2];
          end;

        if first then first:=false
        else
        begin
          if LastFr<>(i1-1) then { tenho Tapper }
          begin
            for i2:=1 to h1^.nc do
            begin
              if Param0.bool_arr1[i2] then med1:=0   // tapper para zero
              else med1:=(fr1[i2]^[Param0.PontosBloco]+fr2[i2]^[1])/2;

              i4:=Param0.PontosBloco - Param0.PontosTapper;
              for i3:=1 to Param0.PontosTapper do
              begin
                { tapper dos ultimos pontos da frame }

                r1:=(Param0.PontosTapper - i3)/Param0.PontosTapper;
                fr1[i2]^[i4+i3]:=med1 + (fr1[i2]^[i4+i3] - med1)*(r1- sin(twopi*r1)/twopi);

                { tapper dos primeiros pontos da proxima frame }
                r1:=(i3 -1)/Param0.PontosTapper;
                fr2[i2]^[i3]:=med1 + (fr2[i2]^[i3] - med1)*(r1- sin(twopi*r1)/twopi); 
              end;
            end;
          end;

          { coloco a 1a frame (fr1) no bloco de saida e escrevo se necessario }


          for i3:=1 to Param0.PontosBloco do
          begin
            for i2:=1 to h1^.nc do
            begin
              inc(PosOut);
              dr1^[PosOut]:=fr1[i2]^[i3];
            end;

            if (PosOut+h1^.nc)>32768 then { escrevo o bloco }
            begin
              if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
              begin
                NErro:=4;
                goto 10;
              end;
              PosOut:=0;
              fillchar (dr1^,sizeof(dr1^),0);
            end;
          end;
        end;

        for i2:=1 to h1^.nc do fr1[i2]^:=fr2[i2]^;
        LastFr:=i1;
      end;
      ar1:=ar1+Param0.PontosBloco;
      pt1_atu:=pt1_atu+Param0.PontosBloco;

      porcento:=round( i1 * 100/TotFr);
      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;

    end;

    { ultima - coloco a 1a frame (fr1) no bloco de saida e escrevo}


    for i3:=1 to Param0.PontosBloco do
    begin
      for i2:=1 to h1^.nc do
      begin
        inc(PosOut);
        dr1^[PosOut]:=fr1[i2]^[i3];
      end;

      if (PosOut+h1^.nc)>32768 then { escrevo o bloco }
      begin
        if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;
        fillchar (dr1^,sizeof(dr1^),0);
        PosOut:=0;
      end;
    end;

    if PosOut>0 then
    begin
      if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;
    end;

    hx^.np:=fr_cont*Param0.PontosBloco;

    tipo_acao:=3;      Synchronize(Sincronizar);   calculo_ok:=retorno_sinc;  { salvar header }
  end;

10:

  dispose(d1);
  dispose(d2);
  dispose(dr1);
  for i1:=1 to h1^.nc do
  begin
    dispose(fr1[i1]);
    dispose(fr2[i1]);
  end;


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
  dispose(h1);
  dispose(hx);
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.RemoverTempo:boolean;
label 10;
var cont1,calculo_ok:boolean;
    NErro:integer;

    pt_blc,blc1,blc_atu,interv1,tot_int:integer;
    pt_ini,pt_fin,npt:integer;
    i0,i1,i2:integer;

    is_blc1:boolean;
    pos_d1,pos_dr1,pos_dr2:integer;
    pos1,pos2:integer;

    d1,dr1,dr2:ptr_vetor_dados;
    tem_tapper,bloco1:boolean;
    conta_pt:integer;
    med1:single_arr128;
    r1,twopi:single;
    mean0,max0,min0:array[1..128] of extended;          { estatisticas globais do canal  }

    pc1,lpc:integer;

begin
  RemoverTempo:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

//  hx^:=h1^;  { depois faco os acertos necessarios }

  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(dr1);
  new(dr2);

  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }

    for i1:=1 to 128 do
    begin
      mean0[i1]:=0;
      min0[i1]:=1e99;
      max0[i1]:=-1e99;
    end;

    conta_pt:=0;
    blc1:=-1;
    interv1:=1;
    tot_int:=0;
    for i1:=1 to 20 do
      if (param0.sel_inicial[i1]<Param0.sel_final1[i1]) and (Param0.sel_final1[i1]>0) then inc(tot_int)
      else break;

    pt_ini:=round(param0.sel_inicial[interv1]/h1^.dt)+1;
    pt_fin:=round(param0.sel_final1[interv1]/h1^.dt);

    pos_dr1:=0;
    pos_dr2:=0;
    tem_tapper:=false;
    twopi:=2*pi;
    npt:=0;
    is_blc1:=true;

    pc1:=0;
    lpc:=0;

    for i0:=1 to h1^.np do
    begin
      blc_atu:=((i0-1) div pt_blc);                    { bloco que contem o ponto inicial da frame atual }

      if blc_atu<>blc1 then
      begin
        blc1:=blc_atu;
        if not ler_dados_tempo(tipo1,h1,d1,blc1,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;
        pos_d1:=0;
      end;


      if (i0<pt_ini) or (interv1>tot_int) then
      begin

        for i1:=1 to h1^.nc do
        begin
          r1:=d1^[pos_d1+i1];
          if is_blc1 then dr1^[pos_dr1+i1]:=r1 else dr2^[pos_dr2+i1]:=r1;

          if r1<min0[i1] then  min0[i1]:=r1;
          if r1>max0[i1] then  max0[i1]:=r1;
          mean0[i1]:=mean0[i1]+r1;

        end;

        inc(npt);
        if is_blc1 then
        begin
          if (pos_dr1+h1^.nc)<(pt_blc*h1^.nc) then pos_dr1:=pos_dr1+h1^.nc
          else is_blc1:=false;
        end
        else pos_dr2:=pos_dr2+h1^.nc;



        if tem_tapper then inc(conta_pt);

        if tem_tapper and (conta_pt>param0.PontosTapper) then
        begin
          if is_blc1 then
          begin
            pos1:=pos_dr1 - 2*(Param0.PontosTapper+1)*h1^.nc;
            if pos1<0 then pos1:=0;
            i2:=pos_dr1 - (Param0.PontosTapper+1)*h1^.nc;
            for i1:=1 to h1^.nc do
              med1[i1]:= (dr1^[i2+i1]+dr1^[pos1+i1])/2;
          end
          else
          begin
            i2:=(pos_dr2 div h1^.nc);
            pos1:=((32768 div h1^.nc) - (Param0.PontosTapper-i2))*h1^.nc;

            if pos_dr2>0 then
            begin
              i2:=((pos_dr2 div h1^.nc)-1)*h1^.nc;
              for i1:=1 to h1^.nc do med1[i1]:= (dr2^[i2+i1]+dr2^[pos_dr2+i1])/2;
            end
            else
            begin // pos_dr2=0
              i2:=((32768 div h1^.nc)-1)*h1^.nc;
              for i1:=1 to h1^.nc do med1[i1]:= (dr1^[i2+i1]+dr2^[i1])/2;
            end;
          end;

          for i1:=1 to h1^.nc do
            if Param0.bool_arr1[i1] then med1[i1]:=0;   // tapper para zero

          bloco1:=true;

          for i1:=1 to Param0.PontosTapper do // tapper dos pontos anteriores
          begin
            r1:=(Param0.PontosTapper - i1)/Param0.PontosTapper;
            for i2:=1 to h1^.nc do
            begin
              if bloco1 then dr1^[pos1+i2]:=med1[i2] + (dr1^[pos1+i2] -med1[i2])*(r1 -sin(twopi*r1)/twopi)
              else dr2^[pos1+i2]:=med1[i2] + (dr2^[pos1+i2] -med1[i2])*(r1 -sin(twopi*r1)/twopi)
            end;

            pos1:=pos1+h1^.nc;
            if (pos1+h1^.nc)>32768 then
            begin
              bloco1:=false;
              pos1:=0;
            end;
          end;

          for i1:=1 to Param0.PontosTapper do  // tapper dos pontos posteriores
          begin
            r1:=(i1 -1)/Param0.PontosTapper;
            for i2:=1 to h1^.nc do
            begin
              if bloco1 then dr1^[pos1+i2]:=med1[i2] + (dr1^[pos1+i2] -med1[i2])*(r1 -sin(twopi*r1)/twopi)
              else dr2^[pos1+i2]:=med1[i2] + (dr2^[pos1+i2] -med1[i2])*(r1 -sin(twopi*r1)/twopi)
            end;

            pos1:=pos1+h1^.nc;
            if (pos1+h1^.nc)>32768 then
            begin
              bloco1:=false;
              pos1:=0;
            end;
          end;
          tem_tapper:=false;
        end;


        if pos_dr2>(Param0.PontosTapper*h1^.nc) then // salvo bloco
        begin
          if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
          begin
            NErro:=4;
            goto 10;
          end;

          pos_dr1:=pos_dr2;
          dr1^:=dr2^;
          pos_dr2:=0;
          is_blc1:=true;
        end;
      end
      else
      begin
        if (i0>pt_fin) then
        begin
          if pt_ini>Param0.PontosTapper then
          begin
            tem_tapper:=true;
            conta_pt:=0;
          end;
          inc (interv1);
          if interv1<=tot_int then
          begin
            pt_ini:=round(param0.sel_inicial[interv1]/h1^.dt);
            pt_fin:=round(param0.sel_final1[interv1]/h1^.dt);
          end;
        end
      end;

      pos_d1:=pos_d1+h1^.nc;

      pc1:=round( i1 * 100/h1^.np);
      if pc1<>lpc then
      begin
        lpc:=pc1;
        porcento:=pc1;
        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;
    end;

    if pos_dr1>0 then { salvo bloco }
    begin
      if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;

      if pos_dr2>0 then { salvo bloco }
      begin
        if not escrever_dados_tempo (-1,flx,dr2,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;
      end;
    end;

    hx^.np:=npt;
    for i1:=1 to h1^.nc do
    begin
      hx^.desc_can[i1].stat[1]:=min0[i1];
      hx^.desc_can[i1].stat[2]:=max0[i1];
      if npt>0 then hx^.desc_can[i1].stat[3]:=mean0[i1]/npt;
    end;

    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }

    calculo_ok:=true;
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
  dispose(h1);
  dispose(hx);

  dispose(d1);
  dispose(dr1);
  dispose(dr2);

end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.SelecionarCanais:Boolean;
label 10;
var
  cont1,bool1,Calculo_ok:boolean;
  NErro:integer;
  arr_files:array[1..20] of file;
  arr_head:array[1..20] of ptr_file_head;
  arr_data:array[1..20] of ptr_vetor_dados;
  tipo1:array[1..20] of integer;
  ind1,blc1:array[1..20] of integer;
  file_ok:array[1..20] of boolean;
  d2:ptr_vetor_dados;

  kr1:single;

  ind0,i1,i2,npt:integer;

  NomeArquivo,s0,S1,s2:string;

    nArq,TotArq:integer;
    DirInfo: TSearchRec;         { For Windows, use TSearchRec }
    FileAttrs: Integer;
    stat1:integer;


begin
  SelecionarCanais:=false;
  cont1:=false;
  calculo_ok:=false;

//  Param0.TodoDiretorio:=true;
//Param0.totArq:=72;


  if Param0.TodoDiretorio then
  begin
    FileAttrs := FileAttrs + faArchive;
    stat1:=FindFirst('*.RSP', FileAttrs, DirInfo); { Same as DIR *.bus }
    if stat1<>0 then
    begin
      FindClose(DirInfo);
      msg_aux1:='Nenhum Arquivo de Resposta encontrado no Diretório Selecionado.';
      msg_aux2:='Favor Verificar.';
      tipo_acao:=7; aux_erro:=1420;   Synchronize(Sincronizar);
      exit;
    end;
    str(TotArq:3,s0);
    param0.tot_sel1:=1;

  end
  else TotArq:=1;


  for nArq:=1 to TotArq do
  begin
    if Param0.TodoDiretorio then
    begin
      PARAM0.arquivos_sel[1]:=DirInfo.Name;
      Param0.Infile1:=DirInfo.Name;
      s1:='';
      for i1:=1 to length(Param0.Infile1) do
        if Param0.Infile1[i1]<>'.' then s1:=s1+Param0.Infile1[i1] else break;

      Param0.OutFile:=s1+'.RS1';

      str(nArq:3,s2);
      Descricao:='Selecionar Canal ('+s2+' de '+s0+'): '+s1;
    end;


  { Preparar Cabecalho }

    new(hx);
    new(d2);
    for i1:=1 to 20 do
    begin
      file_ok[i1]:=false;
      new(arr_data[i1]);
      new(arr_head[i1]);
    end;

    NErro:=0;
    with Param0 do
    begin
      for i1:=1 to Total_Arquivos do
      begin
        NomeArquivo:=arquivos_sel[i1];
        bool1:=false;
        if not reset_file(arr_files[i1],NomeArquivo,false) then NErro:=11
        else
          if not ler_header(false,0,arr_files[i1],arr_head[i1],nomeArquivo,tipo1[i1]) then NErro:=12;
        if NErro>0 then break;
      end;

      if NErro>0 then goto 10;

      hx^:=arr_head[1]^;
      hx^.nc:=Total_Canais;
      hx^.ident:='RPCWR1';

      { montando o cabecalho }
      for i1:=1 to Total_Canais do
        hx^.desc_can[i1]:=arr_head[canais_sel[i1,1]]^.desc_can[canais_sel[i1,2]];
    end;

    NErro:=0;
    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    if cont1 then
    begin
      for i1:=1 to 20 do
      begin
        ind1[i1]:=0;
        blc1[i1]:=0;
      end;
      with Param0 do
      begin
        for i1:=1 to Total_Arquivos do
          if not ler_dados_tempo(tipo1[i1],arr_head[i1],arr_data[i1],blc1[i1],arquivos_sel[i1],arr_files[i1],false) then
          begin
            NErro:=2;
            goto 10;
          end;

        ind0:=0;
        npt:=0;
        cont1:=false;
        fillchar (d2^,sizeof(d2^),0);

        kr1:=100/(hx^.np);

        repeat
          for i1:=1 to Total_Canais do
          begin
            i2:=canais_sel[i1,1];
            d2^[ind0+i1]:=arr_data[i2]^[ ind1[i2] + canais_sel[i1,2] ];
          end;

          ind0:=ind0+Total_Canais;
          if (ind0+Total_Canais)>32768 then  { salvo dados arquivo 2 }
          begin
            if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            ind0:=0;
          end;

          inc(npt);
          if (npt<hx^.np) then
          begin
            for i1:=1 to Total_Arquivos do
            begin
              ind1[i1]:=ind1[i1]+arr_head[i1]^.nc;
              if (ind1[i1]+arr_head[i1]^.nc)>32768 then  { Ler os proximos dados}
              begin
                inc(blc1[i1]);
                if not ler_dados_tempo(tipo1[i1],arr_head[i1],arr_data[i1],blc1[i1],arquivos_sel[i1],arr_files[i1],false) then
                begin
                  NErro:=2;
                  goto 10;
                end;
                ind1[i1]:=0;
              end;
            end;
          end;

          porcento:=round(npt * kr1);

          if Terminated then
          begin
            NErro:=3;
            goto 10;
          end;

        until (npt>=hx^.np) or cont1;
      end;

      if (ind0>0 ) then  { salvo dados arquivo 2 }
      begin
        if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;
      end;



      calculo_ok:=true;
    end;

  10:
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

    dispose(hx);
    dispose(d2);

    for i1:=1 to 20 do
    begin
      if file_ok[i1] then close_file(arr_files[i1]);
      dispose(arr_data[i1]);
      dispose(arr_head[i1]);
    end;

    if Param0.TodoDiretorio and (nArq<TotArq) then
    begin
      stat1:=FindNext(DirInfo);
      if stat1<>0 then break;
    end;
  end;

  if Param0.TodoDiretorio then FindClose(DirInfo);


end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.ConcatenarArquivos:boolean;
label 10;
var
  cont1,calculo_ok:boolean;
  NErro:integer;
  d1,dr1:ptr_vetor_dados;

  npt,np1,auxi,tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2,i3:integer;
  l_pt:single_arr128;
  r1,twopi:single;

begin
  ConcatenarArquivos:=false;
  cont1:=false;
  calculo_ok:=false;
  fx_ok:=false;
  f1_ok:=false;
  new(h1);
  new(hx);
  porcento:=0;

  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

  inicializar_header_file(2,hx);


  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(dr1);

  if cont1 then
  begin
    npt:=0;
    np1:=0;
    twopi:=2*pi;

    for i0:=1 to Param0.Total_Arquivos do
    begin
      Param0.Infile1:=Param0.Arquivos_Sel[i0];
      f1_ok:=false;
      tipo_acao:=0;      Synchronize(Sincronizar);   f1_ok:=retorno_sinc;   { abrir arquivo }
      if not f1_ok then goto 10;

      tipo_acao:=1;      Synchronize(Sincronizar);    if not retorno_sinc then goto 10; { ler header h1 }

      if (i0=1) then hx^:=h1^;

      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);

      for i1:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i1,Param0.infile1,fl1,false) then
        begin
          if (i1<(tot_bl-1)) then
          begin
            NErro:=2;
            goto 10;
          end
          else break;
        end;

        if i1=(tot_bl-1) then pt_blc:=pt_last;

        for i2:=1 to pt_blc do
        begin
          auxi:=(i2-1)*h1^.nc;

          if (i0>1) and (i1=0) and (i2<(Param0.PontosTapper))  then
          begin
            r1:=(i2 -1)/Param0.PontosTapper;

            for i3:=1 to h1^.nc do
              dr1^[np1+i3]:=l_pt[i3] + (d1^[auxi+i3]-l_pt[i3])*(sin((pi/2)*r1)); // r1 - sin((pi/2)*r1));
          end
          else
            for i3:=1 to h1^.nc do dr1^[np1+i3]:=d1^[auxi+i3];

          np1:=np1+h1^.nc;
          if (np1+h1^.nc)>32768 then
          begin
            for i3:=1 to h1^.nc do l_pt[i3]:=d1^[np1-2*h1^.nc+i3]; { salvo o ultimo ponto }

            if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            fillchar(dr1^,sizeof(dr1^),0);
            np1:=0;
          end;
          inc(npt);

        end;
      end;

      if np1>=2*h1^.nc then
      begin
        for i1:=1 to h1^.nc do l_pt[i1]:=d1^[np1-2*h1^.nc+i1]; { salvo o ultimo ponto }
      end;
      
      close_file(fl1);
      f1_ok:=false;

      porcento:=round( i0 * 100 / Param0.Total_Arquivos);

      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;


    end;

    if np1>0 then
    begin
      if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;
    end;

    hx^.np:=npt;
    hx^.ident:='RPCWR1';

    tipo_acao:=3;      Synchronize(Sincronizar);   calculo_ok:=retorno_sinc;  { salvar header }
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
          if nerro=2 then tipo_acao:=4 else tipo_acao:=6;
          aux_erro:=nerro;
          Synchronize(Sincronizar);
        end;
      end;
    end;
  end;
  dispose(h1);
  dispose(hx);
  dispose(d1);
  dispose(dr1);

end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.CalcularRoseta:boolean;
label 10,20;
var cont1,calculo_ok:boolean;
    NErro:integer;
    i0,i1,i2:integer;
    d1,d2:ptr_vetor_dados;
    tot_bl,pt_blc,pt_last:integer;
    r1,Kr1:single;
    aux_pos:integer_arr128;
    aux_ofse:single_arr128;
    auxr:single;
    pos1,pos2:integer;
    media1:array[1..15] of extended;
    cn1,cn2,cn3,cn4:integer;

  r3_2,r3,r2_3,
  k1,G1:double;

  a1,b1,ap,ap1:double;

  ea,eb,ec,ed,ee,ef,

  ex,ey,gxy,
  sgx,sgy,txy,
  vm,equiv:double;


  ep1,ep2,
  sg1,sg2:double;
  sv_pos2:integer;

  nArq,TotArq:integer;

begin
  CalcularRoseta:=false;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin
    if not preparar_Arquivos(10,nArq,TotArq) then goto 20;

    cont1:=false;
    calculo_ok:=false;

    with Param0 do //  preparando o cabecalho do arquivo de saida
    begin
      with hx^ do
      begin
        nc:=15;

        desc_can[1].nome:='Deform.Princ. 1';                  desc_can[1].unid:='ue';
        desc_can[2].nome:='Deform.Princ. 2';                  desc_can[2].unid:='ue';
        desc_can[3].nome:='Angulo Principal';                 desc_can[3].unid:='graus';
        desc_can[4].nome:='Tensao Princ. 1';                  desc_can[4].unid:=unid_tensao;
        desc_can[5].nome:='Tensao Princ. 2';                  desc_can[5].unid:=unid_tensao;
        desc_can[6].nome:='Tensao V. Mises';                  desc_can[6].unid:=unid_tensao;
        desc_can[7].nome:='Tensao Equival.';                  desc_can[7].unid:=unid_tensao;
        desc_can[8].nome:='Deformacao X';                     desc_can[8].unid:='ue';
        desc_can[9].nome:='Deformacao Y';                     desc_can[9].unid:='ue';
        desc_can[10].nome:='Distorcao XY';                    desc_can[10].unid:='';
        desc_can[11].nome:='Tensao X';                        desc_can[11].unid:=unid_tensao;
        desc_can[12].nome:='Tensao Y';                        desc_can[12].unid:=unid_tensao;
        desc_can[13].nome:='Tensao Cisalh.';                  desc_can[13].unid:=unid_tensao;
        desc_can[14].nome:='Distorcao XY Max.';               desc_can[14].unid:='';
        desc_can[15].nome:='Tensao Cisalh. Max';              desc_can[15].unid:=unid_tensao;

        for i1:=1 to 15 do
        begin
          desc_can[i1].stat[1]:=+1e30;    // minimum
          desc_can[i1].stat[2]:=-1e30;    // maximum
          desc_can[i1].stat[3]:=0;        // media
          media1[i1]:=0;
        end;

        cn1:=Param0.dira;
        cn2:=Param0.dirb;
        cn3:=Param0.dirc;
        cn4:=Param0.dird;

      end;
    end;

    tipo_acao:=2;         Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
    if fx_ok then
    begin
      tipo_acao:=3;       Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    new(d1);
    new(d2);

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

      fillchar (d1^,sizeof(d1^),0);
      fillchar (d2^,sizeof(d2^),0);

      NErro:=0;

      kr1:=100/(tot_bl);

      r3:=sqrt(3);
      r3_2:=r3/2;
      r2_3:=sqrt(2)/3;
      k1:=Param0.Modulo_E/(1-sqr(Param0.Coef_Poisson));
      g1:=Param0.Modulo_E/(2*(1+Param0.Coef_Poisson));

      pos2:=0;
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:= 1 to pt_blc do
        begin

          ea:=d1^[(i1-1)*h1^.nc +cn1];
          eb:=d1^[(i1-1)*h1^.nc +cn2];
          ec:=d1^[(i1-1)*h1^.nc +cn3];

//          ed:=d1^[(i1-1)*h1^.nc +cn4];

          case Param0.tp_roseta of
            1:begin       // ret de 3
                a1:=(ea+ec)/2;      //ok
                ap:=ea+ec-2*eb;     //ok

//                b1:=sqrt(sqr(ea-ec)+sqr(ap))/2;
                b1:=sqrt(sqr(ea-eb)+sqr(eb-ec))/sqrt(2);  // teste em 23/12/2004

                if abs(ea-ec)<1e-4 then ap1:=pi/2
//                else ap1:=arctan(ap/(ea-ec)); teste em 23/12/2004
                else ap1:=0.5*arctan(ap/(ea-ec));

                ep1:=a1+b1;      //
                ep2:=a1-b1;      //
                ap1:=ap1*180/pi; //

                ex:=ea;          //
                ey:=ec;          //
                gxy:=ap;         //
              end;
            2:begin               // delta de 3
                a1:=(ea+eb+ec)/3;
                b1:=r2_3*sqrt(sqr(ea-eb)+sqr(eb-ec)+sqr(ec-ea));

                ep1:=a1+b1;
                ep2:=a1-b1;

                ap:=2*ea-eb-ec;
                if abs(ap)<1e-4 then ap1:=pi/2
//                else ap1:=arctan(r3*(ep1-ea)/ap);
                else ap1:=0.5*arctan(r3*(ec-eb)/ap);  // teste em 23/12/2004

                ap1:=ap1*180/pi;

                ex :=ea;
                ey :=(2*(eb+ec)-ea)/3;
                gxy:=2*r3*(eb-ec)/3;

              end;
            3:begin
                ed:=d1^[(i1-1)*h1^.nc +cn4];

                a1:=(ea+eb+ec+ed)/2;

                b1:=sqrt(sqr(ea-ec)+sqr(eb-ed))/2;

                ap:=eb-ed;
                if abs(ap)<1e-4 then ap:=pi/2
                else ap:=arctan(-2*(ea-(a1+b1))/ap);

                ep1:=a1+b1;
                ep2:=a1-b1;
                ap1:=ap*180/pi;
              end;
            4:begin
                ed:=d1^[(i1-1)*h1^.nc +cn4];

                a1:=(ea+ed)/2;
                b1:=sqrt(sqr(ea-ed)+4/3*sqr(ec-eb))/2;

                ap:=ea-ed;
                if abs(ap)<1e-4 then ap:=pi/2
                else ap:=arctan(-r3*(ea-(a1+b1))/ap);

                ep1:=a1+b1;
                ep2:=a1-b1;
                ap1:=ap*180/pi;
              end;
          end;

          sg1:=k1*(ep1+Param0.Coef_Poisson*ep2);   // Tensão principal 1
          sg2:=k1*(ep2+Param0.Coef_Poisson*ep1);   // tensao principal 2
          vm:=sqrt(sqr(sg1)+sqr(sg2)-sg1*sg2);     // von mises

          sgx:=k1*(ex+Param0.Coef_Poisson*ey);     // sig x
          sgy:=k1*(ey+Param0.Coef_Poisson*ex);     // sig y
          txy:= g1*gxy;                            // tau xy

          equiv:=sqrt(sqr(sgx-sgy)+4*sqr(txy));    // sig equivalente

          sv_pos2:=pos2;

          inc(pos2);     d2^[pos2]:= ep1;          // eps 1
          inc(pos2);     d2^[pos2]:= ep2;          // eps 2
          inc(pos2);     d2^[pos2]:= ap1;          // tg teta
          inc(pos2);     d2^[pos2]:= sg1;          // sig 1
          inc(pos2);     d2^[pos2]:= sg2;          // sig 2
          inc(pos2);     d2^[pos2]:= vm;
          inc(pos2);     d2^[pos2]:= equiv;
          inc(pos2);     d2^[pos2]:= ex;           // eps x
          inc(pos2);     d2^[pos2]:= ey;           // eps y
          inc(pos2);     d2^[pos2]:= gxy;          // gama xy
          inc(pos2);     d2^[pos2]:= sgx;          // sig x
          inc(pos2);     d2^[pos2]:= sgy;          // sig y
          inc(pos2);     d2^[pos2]:= txy;          // tau xy

          inc(pos2);     d2^[pos2]:= sqrt(sqr((ex-ey)/2) + sqr(gxy/2));
          inc(pos2);     d2^[pos2]:= sqrt(sqr((sgx-sgy)/2) + sqr(txy));

          for i2:=1 to hx^.nc do
          begin
            with hx^.desc_can[i2] do
            begin
              if d2^[sv_pos2+i2]<stat[1] then stat[1]:=d2^[sv_pos2+i2];
              if d2^[sv_pos2+i2]>stat[2] then stat[2]:=d2^[sv_pos2+i2];
              media1[i2]:=media1[i2]+d2^[sv_pos2+i2];
            end;
          end;

          if (pos2+hx^.nc)>32768 then  // salvo dados arquivo 2
          begin
            if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            pos2:=0;
          end;
        end;

        porcento:=round( i0 * kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;

      if pos2>0 then  // salvo dados arquivo 2
        if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;

      for i2:=1 to hx^.nc do
      begin
        hx^.desc_can[i2].stat[3]:=media1[i2]/hx^.np;
        hx^.desc_can[i2].escala_v10:=hx^.desc_can[i2].stat[2];
      end;

      tipo_acao:=3;      Synchronize(Sincronizar);        calculo_ok:=retorno_sinc;  // salvar header

      calculo_ok:=true;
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
    dispose(h1);
    dispose(hx);
    dispose(d1);
    dispose(d2);
20:
    if Terminated then break;
  end;
end;
{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.CalcularDados:boolean;
label 10;
var cont1,calculo_ok:boolean;
    NErro:integer;
    i0,i1,i2:integer;
    d1,d2:ptr_vetor_dados;
    tot_bl,pt_blc,pt_last:integer;
    r1,Kr1:single;
    aux_pos:integer_arr128;
    auxv:single_arr128;
    auxr:single;
    pos1,pos2:integer;
    media1:array[1..15] of extended;



  r3_2,r3,r2_3,
  k1,G1:double;

  a1,b1,ap,ap1:double;

  ea,eb,ec,ed,ee,ef,

  ex,ey,gxy,
  sgx,sgy,txy,
  vm,equiv:double;


  ep1,ep2,
  sg1,sg2:double;
  sv_pos2:integer;


begin
  CalcularDados:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  { preparando o cabecalho do arquivo de saida }

  with Param0 do
  begin
//    hx^:=h1^;

    with hx^ do
    begin

      nc:=8;

      desc_can[1].nome:='Vertical Force - A';     desc_can[1].mnemo:='F_va';  desc_can[1].unid:='kN';
      desc_can[2].nome:='Vertical Force - B';     desc_can[2].mnemo:='F_vb';  desc_can[2].unid:='kN';
      desc_can[3].nome:='Vertical Force - C';     desc_can[3].mnemo:='F_vc';  desc_can[3].unid:='kN';
      desc_can[4].nome:='Horizontal Force - A';   desc_can[4].mnemo:='F_ha';  desc_can[4].unid:='kN';
      desc_can[5].nome:='Horizontal Force - B';   desc_can[5].mnemo:='F_hb';  desc_can[5].unid:='kN';
      desc_can[6].nome:='Horizontal Force - C';   desc_can[6].mnemo:='F_hc';  desc_can[6].unid:='kN';

      desc_can[7].nome:='Total Vertical Force';   desc_can[7].mnemo:='F_t';   desc_can[7].unid:='kN';
      desc_can[8].nome:='Moment';                 desc_can[8].mnemo:='M_xx';  desc_can[8].unid:='kN.m';


      for i1:=1 to nc do
      begin
        desc_can[i1].stat[1]:=+1e30;    // minimum
        desc_can[i1].stat[2]:=-1e30;    // maximum
        desc_can[i1].stat[3]:=0;        // media
        media1[i1]:=0;
      end;


    end;
  end;

  tipo_acao:=2;         Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;       Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(d2);

  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
    pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

    fillchar (d1^,sizeof(d1^),0);
    fillchar (d2^,sizeof(d2^),0);

    NErro:=0;

    kr1:=100/(tot_bl);

    r3:=sqrt(3);
    r3_2:=r3/2;
    r2_3:=sqrt(2)/3;
    k1:=Param0.Modulo_E/(1-sqr(Param0.Coef_Poisson));
    g1:=Param0.Modulo_E/(2*(1+Param0.Coef_Poisson));

    pos2:=0;
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
      begin
        NErro:=2;
        goto 10;
      end;

      if i0=(tot_bl-1) then pt_blc:=pt_last;

      for i1:= 1 to pt_blc do
      begin
        for i2:=1 to h1^.nc do auxv[i2]:=d1^[(i1-1)*h1^.nc + i2];

        ea:=(auxv[1] + auxv[ 2] - auxv[ 3] - auxv[ 4])/(4*4.83);
        eb:=(auxv[5] + auxv[ 6] - auxv[ 7] - auxv[ 8])/(4*5.37);
        ec:=(auxv[9] + auxv[10] - auxv[11] - auxv[12])/(4*5.50);

        ed:=(auxv[ 2] + auxv[ 3] - auxv[ 1] - auxv[ 4])/(4*3.27);
        ee:=(auxv[ 6] + auxv[ 7] - auxv[ 5] - auxv[ 8])/(4*3.97);
        ef:=(auxv[10] + auxv[11] - auxv[ 9] - auxv[12])/(4*3.85);

        sv_pos2:=pos2;

        inc(pos2);     d2^[pos2]:= ea;              //  Vertical Force - A
        inc(pos2);     d2^[pos2]:= eb;              // Vertical Force - B
        inc(pos2);     d2^[pos2]:= ec;              // Vertical Force - C
        inc(pos2);     d2^[pos2]:= ed;              // Horizontal Force - A
        inc(pos2);     d2^[pos2]:= ee;              // Horizontal Force - B
        inc(pos2);     d2^[pos2]:= ef;              // Horizontal Force - C
        inc(pos2);     d2^[pos2]:= (eb+ec)/2;       // Total Vertical Force
        inc(pos2);     d2^[pos2]:= (ec-eb)*0.896/2;       // Moment


        for i2:=1 to hx^.nc do
        begin
          with hx^.desc_can[i2] do
          begin
            if d2^[sv_pos2+i2]<stat[1] then stat[1]:=d2^[sv_pos2+i2];
            if d2^[sv_pos2+i2]>stat[2] then stat[2]:=d2^[sv_pos2+i2];
            media1[i2]:=media1[i2]+d2^[sv_pos2+i2];
          end;
        end;

        if (pos2+hx^.nc)>32768 then  { salvo dados arquivo 2 }
        begin
          if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
          begin
            NErro:=4;
            goto 10;
          end;
          pos2:=0;
        end;
      end;

      porcento:=round( i0 * kr1);

      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;
    end;

    if pos2>0 then  { salvo dados arquivo 2 }
      if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;

    for i2:=1 to hx^.nc do
    begin
      hx^.desc_can[i2].stat[3]:=media1[i2]/hx^.np;
      hx^.desc_can[i2].escala_v10:=hx^.desc_can[i2].stat[2];
    end;

    tipo_acao:=3;      Synchronize(Sincronizar);        calculo_ok:=retorno_sinc;  { salvar header }

    calculo_ok:=true;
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
  dispose(h1);
  dispose(hx);
  dispose(d1);
  dispose(d2);
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.AtrasarCanais:boolean;
label 10;
var
  cont1,calculo_ok:boolean;
  NErro:integer;

  d1,dr1:ptr_vetor_dados;

  pt_blc:integer_arr128;
  npt,np1,auxi,pt_last,tot_bl,tot_blr,pt_blcr,pt_lastr:integer;
  i0,i1,i2,i3:integer;
  kr1,r1:single;
  pos1,pos2,auxp:integer;

  regd_in:array[1..128] of ptr_vetor_dados;
  aux_pos:integer_arr128;
  vali,lastv:single_arr128;

  pt_buff,pt_inic,blc_atual:array[1..128] of integer;


begin
  AtrasarCanais:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  with Param0 do
  begin
    i0:=0;
    for i1:=1 to h1^.nc do
      if incluiCanal[i1] then
      begin
        inc(i0);
        aux_pos[i0]:=i1;
        hx^.desc_can[i0]:=h1^.desc_can[i1];
      end;

    if i0=0 then
    begin
      NErro:=30;
      goto 10;
    end;
    hx^.nc:=i0;
  end;

  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  for i1:=1 to hx^.nc do new(regd_in[i1]);
  new(d1);
  new(dr1);

  if cont1 then
  begin

    i3:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div i3) + 1;  { total de blocos do arquivo }
    pt_last:=h1^.np-i3*(tot_bl-1);

    for i1:=1 to hx^.nc do pt_blc[i1]:=i3;

    r1:=0;
    for i1:=1 to hx^.nc do
      if Param0.FEscalaMax[aux_pos[i1]]>r1 then r1:=Param0.FEscalaMax[aux_pos[i1]];

    auxi:=round(r1/hx^.dt);
    auxi:=((auxi -1) div 1024)+1;
    hx^.np:=hx^.np+auxi*1024;

    pt_blcr:=(32768 div hx^.nc);                    { pontos por bloco }
    tot_blr:=((hx^.np-1) div pt_blcr) + 1;  { total de blocos do arquivo }
    pt_lastr:=hx^.np-pt_blcr*(tot_blr-1);

    fillchar (d1^,sizeof(d1^),0);
    fillchar (dr1^,sizeof(dr1^),0);


    for i1:=1 to hx^.nc do
    begin
      blc_atual[i1]:=0;
      lastv[i1]:=0;
      pt_buff[i1]:=0;
      pt_inic[i1]:=round(Param0.FEscalaMax[aux_pos[i1]]/hx^.dt);
    end;


    NErro:=0;
    kr1:=100/(tot_blr);

    if not ler_dados_tempo(tipo1,h1,d1,0,Param0.infile1,fl1,false) then
    begin
      NErro:=2;
      goto 10;
    end;

    for i1:=1 to hx^.nc do
    begin
      regd_in[i1]^:=d1^; { inicializo todos os primeiros blocos }
      vali[i1]:=d1^[aux_pos[i1]];
    end;

    for i0:=0 to tot_blr-1 do
    begin
      if i0=(tot_blr-1) then pt_blcr:=pt_lastr;
      pos2:=0;
      for i1:= 1 to pt_blcr do
      begin
        for i2:= 1 to hx^.nc do
        begin
          auxp:=i0*pt_blcr +i1;

          if auxp<pt_inic[i2] then r1:=vali[i2]
          else
          begin
            if blc_atual[i2]>=tot_bl then r1:=lastv[i2]
            else
            begin
              r1:=regd_in[i2]^[pt_buff[i2]*h1^.nc+i2];
              inc(pt_buff[i2]);
            end;
          end;

          inc(pos2);
          dr1^[pos2]:=r1;

          if (pt_buff[i2]>=pt_blc[i2]) then
          begin
            inc(blc_atual[i2]);
            if blc_atual[i2]<tot_bl then
            begin
              if not ler_dados_tempo(tipo1,h1,regd_in[i2],blc_atual[i2],Param0.infile1,fl1,false) then
              begin
                NErro:=2;
                goto 10;
              end;
            end
            else lastv[i2]:=r1;
            pt_buff[i2]:=0;
            if blc_atual[i2]=(tot_bl-1) then pt_blc[i2]:=pt_last;
          end;
        end;
      end;

      if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;

      porcento:=round( i0 * kr1);

      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;
    end;

    tipo_acao:=3;      Synchronize(Sincronizar);        calculo_ok:=retorno_sinc;  { salvar header }

    calculo_ok:=true;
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

  dispose(h1);
  dispose(hx);

  for i1:=1 to hx^.nc do dispose(regd_in[i1]);
  dispose(d1);
  dispose(dr1);

end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.RetificarCanais:boolean;
label 10;
var cont1,calculo_ok:boolean;
    NErro:integer;

  d1,dr1:ptr_vetor_dados;

  tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2,i3:integer;
  kr1:single;
  pos2:integer;

  aux_pos:integer_arr128;
  mean,maxim,minim:double_arr128;
  auxr:single;


begin
  RetificarCanais:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  with Param0 do
  begin
    i0:=0;
    for i1:=1 to h1^.nc do
      if incluiCanal[i1] then
      begin
        inc(i0);
        aux_pos[i0]:=i1;
        hx^.desc_can[i0]:=h1^.desc_can[i1];

        mean[i1]:=0;
        maxim[i1]:=-1e32;
        minim[i1]:=1e32;
      end;

    if i0=0 then
    begin
      NErro:=30;
      goto 10;
    end;
    hx^.nc:=i0;
  end;


  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(dr1);
  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }

    pt_last:=h1^.np-pt_blc*(tot_bl-1);
    fillchar (d1^,sizeof(d1^),0);
    fillchar (dr1^,sizeof(dr1^),0);

    NErro:=0;

    kr1:=100/tot_bl;

    pos2:=0;
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
      begin
        NErro:=2;
        goto 10;
      end;

      if i0=(tot_bl-1) then pt_blc:=pt_last;

      for i1:= 1 to pt_blc do
      begin

        for i2:= 1 to hx^.nc do
        begin
          i3:=aux_pos[i2];
          auxr:=d1^[(i1-1)*h1^.nc + i3 ];

          if Param0.bool_arr1[ i3 ] then   { retificar acima  }
          begin
            if auxr>Param0.FEscalaMax[ i3 ] then auxr:=Param0.FEscalaMax[i3];
          end
          else
          begin
            if auxr<Param0.FEscalaMax[ i3 ] then auxr:=Param0.FEscalaMax[i3];

          end;

          if Param0.RemoveValor[ i3 ] then auxr:=auxr-Param0.FEscalaMax[i3];

          inc(pos2);
          dr1^[pos2]:=auxr;

          mean[i2]:=mean[i2]+auxr;
          if minim[i2]>auxr then minim[i2]:=auxr;
          if maxim[i2]<auxr then maxim[i2]:=auxr;
        end;
        if (pos2+hx^.nc)>32768 then  { salvo dados arquivo 2 }
        begin
          if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
          begin
            NErro:=4;
            goto 10;
          end;
          pos2:=0;
        end;
      end;

      porcento:=round(i0*kr1);

      if Terminated then
      begin
        NErro:=3;
        goto 10;
      end;
    end;

    if pos2>0 then  { salvo dados arquivo 2 }
      if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
      begin
        NErro:=4;
        goto 10;
      end;


    for i1:=1 to hx^.nc do
      with hx^.desc_can[i1] do
      begin
        stat[1]:=minim[i1];
        stat[2]:=maxim[i1];
        stat[3]:=mean[i1]/hx^.np;
      end;

    tipo_acao:=3;      Synchronize(Sincronizar);        calculo_ok:=retorno_sinc;  { salvar header }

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
  dispose(h1);
  dispose(hx);
  dispose(d1);
  dispose(dr1);
end;

{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.IntegrarCanais:boolean;
label 10,20;
var cont1,calculo_ok:boolean;
    NErro:integer;

  d1,dr1:ptr_vetor_dados;

  tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2:integer;
  kr1,r1:single;
  pos1,pos2:integer;
  aux_pos:integer_arr128;
  mean,maxim,minim,acum:double_arr128;
  auxr:single;

  nArq,TotArq:integer;

  sin_p, cos_p, tg_p, tg_q, sec_q:double;

begin
  IntegrarCanais:=false;
  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin
    if not preparar_Arquivos(11,nArq,TotArq) then goto 20;

    cont1:=false;
    calculo_ok:=false;

    with Param0 do
    begin
      i0:=0;
      for i1:=1 to h1^.nc do
        if incluiCanal[i1] then
        begin
          inc(i0);
          acum[i0]:=0;
          aux_pos[i0]:=i1;
          hx^.desc_can[i0]:=h1^.desc_can[i1];

          mean[i1]:=0;
          maxim[i1]:=-1e32;
          minim[i1]:=1e32;
        end;

      if i0=0 then
      begin
        NErro:=30;
        goto 10;
      end;
      hx^.nc:=i0;
    end;

    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    new(d1);
    new(dr1);

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);

      fillchar (d1^,sizeof(d1^),0);
      fillchar (dr1^,sizeof(dr1^),0);

      NErro:=0;

      kr1:=100/tot_bl;

      pos2:=0;
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:=0 to pt_blc-1 do
        begin
          for i2:= 1 to hx^.nc do
          begin

            if Param0.RemoveValor[ aux_pos[i2] ] then
            begin
              if i1<(pt_blc-1) then auxr:=((d1^[i1*h1^.nc+ aux_pos[i2]] + d1^[(i1+1)*h1^.nc+ aux_pos[i2]])/2)*h1^.dt
              { por enquanto repito o ponto }
              else auxr:=((d1^[(i1-1)*h1^.nc+ aux_pos[i2]] + d1^[i1*h1^.nc+ aux_pos[i2]])/2)*h1^.dt;

              auxr:=auxr+acum[i2];
              acum[i2]:=auxr;

            end
            else auxr:=d1^[i1*h1^.nc+ aux_pos[i2]];

(*            if i2 in [26..28] then     // teste dos dados do shefe
            begin
              sin_p:= sin(acum[26]*3.1416/180);
              cos_p:= cos(acum[26]*3.1416/180);
              tg_p:= sin_p/cos_p;

              tg_q:=sin(acum[27]*3.1416/180)/cos(acum[27]*3.1416/180);
              sec_q:=1/cos(acum[27]*3.1416/180);

              sin_p:= sin(d1^[i1*h1^.nc+ aux_pos[20]]*3.1416/180);
              cos_p:= cos(d1^[i1*h1^.nc+ aux_pos[20]]*3.1416/180);
              tg_p:= sin_p/cos_p;

              tg_q:=sin(d1^[i1*h1^.nc+ aux_pos[21]]*3.1416/180)/cos(d1^[i1*h1^.nc+ aux_pos[21]]*3.1416/180);
              sec_q:=1/cos(d1^[i1*h1^.nc+ aux_pos[21]]*3.1416/180);

              if (i2=26) then acum[26]:= acum[26] + d1^[i1*h1^.nc+ aux_pos[23]] +  d1^[i1*h1^.nc+ aux_pos[24]]*sin_p*tg_q + d1^[i1*h1^.nc+ aux_pos[25]]*cos_p*tg_q;
              if (i2=27) then acum[27]:= acum[27] + d1^[i1*h1^.nc+ aux_pos[24]]*cos_p - d1^[i1*h1^.nc+ aux_pos[25]]*sin_p*tg_q;
              if (i2=28) then acum[28]:= acum[28] + d1^[i1*h1^.nc+ aux_pos[24]]*sin_p*sec_q + d1^[i1*h1^.nc+ aux_pos[25]]*cos_p*sec_q;

              auxr:=acum[i2]*h1^.dt;;
            end;     // termino  do teste shefe
*)



            inc(pos2);
            dr1^[pos2]:=auxr;

            mean[i2]:=mean[i2]+auxr;
            if minim[i2]>auxr then minim[i2]:=auxr;
            if maxim[i2]<auxr then maxim[i2]:=auxr;
          end;



          if (pos2+hx^.nc)>32768 then  { salvo dados arquivo 2 }
          begin
            if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            pos2:=0;
          end;

          porcento:=round(i0*kr1);

          if Terminated then
          begin
            NErro:=3;
            goto 10;
          end;
        end;
      end;

      if pos2>0 then  { salvo dados arquivo 2 }
        if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;

      for i1:=1 to hx^.nc do
        with hx^.desc_can[i1] do
        begin
          stat[1]:=minim[i1];
          stat[2]:=maxim[i1];
          stat[3]:=mean[i1]/hx^.np;
        end;

      tipo_acao:=3;      Synchronize(Sincronizar);        calculo_ok:=retorno_sinc;  { salvar header }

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
    dispose(h1);
    dispose(hx);
    dispose(d1);
    dispose(dr1);
20:
    if Terminated then break;
  end;
end;
{ *************************************************************************** }
{ *************************************************************************** }

{ ok medio  preciso verificar ainda &&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&}

{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.DerivarCanais:boolean;
label 10,20;
var cont1,calculo_ok:boolean;
    NErro:integer;

  d1,dr1:ptr_vetor_dados;

  tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2:integer;
  kr1:single;
  pos2:integer;
  aux_pos:integer_arr128;
  mean,maxim,minim:double_arr128;
  auxr:single;

  nArq,TotArq:integer;

begin
  DerivarCanais:=false;
  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  for nArq:=1 to TotArq do
  begin
    if not preparar_Arquivos(12,nArq,TotArq) then goto 20;

    cont1:=false;
    calculo_ok:=false;

    with Param0 do
    begin
      i0:=0;
      for i1:=1 to h1^.nc do
        if incluiCanal[i1] then
        begin
          inc(i0);
          aux_pos[i0]:=i1;
          hx^.desc_can[i0]:=h1^.desc_can[i1];

          mean[i1]:=0;
          maxim[i1]:=-1e32;
          minim[i1]:=1e32;
        end;

      if i0=0 then
      begin
        NErro:=30;
        goto 10;
      end;
      hx^.nc:=i0;
    end;

    tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

    if fx_ok then
    begin
      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
    end;

    new(d1);
    new(dr1);

    if cont1 then
    begin
      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);

      fillchar (d1^,sizeof(d1^),0);
      fillchar (dr1^,sizeof(dr1^),0);

      NErro:=0;

      kr1:=100/tot_bl;

      pos2:=0;
      for i0:=0 to tot_bl-1 do
      begin
        if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
        begin
          NErro:=2;
          goto 10;
        end;

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        for i1:=0 to pt_blc-1 do
        begin
          for i2:= 1 to hx^.nc do
          begin
            if Param0.RemoveValor[ aux_pos[i2] ] then
            begin
              if i1<(pt_blc-1) then auxr:=(d1^[(i1+1)*h1^.nc+ aux_pos[i2]] - d1^[i1*h1^.nc+ aux_pos[i2]])/h1^.dt
              { por enquanto repito o ponto }
              else auxr:=(d1^[i1*h1^.nc+aux_pos[i2]] - d1^[(i1-1)*h1^.nc+ aux_pos[i2]])/h1^.dt;
            end
            else auxr:=d1^[i1*h1^.nc+ aux_pos[i2]];

            inc(pos2);
            dr1^[pos2]:=auxr;

            mean[i2]:=mean[i2]+auxr;
            if minim[i2]>auxr then minim[i2]:=auxr;
            if maxim[i2]<auxr then maxim[i2]:=auxr;
          end;

          if (pos2+hx^.nc)>32768 then  { salvo dados arquivo 2 }
          begin
            if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            pos2:=0;
          end;

          porcento:=round( i0 * kr1);

          if Terminated then
          begin
            NErro:=3;
            goto 10;
          end;
        end;
      end;

      if pos2>0 then  { salvo dados arquivo 2 }
        if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;

      for i1:=1 to hx^.nc do
        with hx^.desc_can[i1] do
        begin
          stat[1]:=minim[i1];
          stat[2]:=maxim[i1];
          stat[3]:=mean[i1]/hx^.np;
        end;

      tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }

      if cont1 then calculo_ok:=true;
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
    dispose(h1);
    dispose(hx);
    dispose(d1);
    dispose(dr1);
20:
    if Terminated then break;
  end;

end;


{ *************************************************************************** }
{ *************************************************************************** }

{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.CalcularCanaisDerivados:boolean;
label 10;
var cont1,calculo_ok:boolean;
    NErro:integer;

  d1,dr1:ptr_vetor_dados;

  auxi,tot_bl,pt_blc,pt_last:integer;
  i0,i1,i2:integer;
  kr1:single;
  pos2:integer;

begin
  CalcularCanaisDerivados:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  tipo_acao:=2;        Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }

  if fx_ok then
  begin
    tipo_acao:=3;      Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }

    pt_last:=h1^.np-pt_blc*(tot_bl-1);
    fillchar (d1^,sizeof(d1^),0);
    fillchar (dr1^,sizeof(dr1^),0);

    NErro:=0;

    kr1:=100/(tot_bl);

    pos2:=0;
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
      begin
        NErro:=2;
        goto 10;
      end;

      if i0=(tot_bl-1) then pt_blc:=pt_last;
      
      for i1:= 1 to pt_blc do
      begin

        for i2:= 1 to hx^.nc do
        begin
{          pos1:= (i1-1)*h1^.nc + aux_pos[i2];}

          { executo os calculos }


{          auxi:=d1^[pos1] - aux_ofse[i2];
          if auxi>32767 then auxi:=32767
          else if auxi<-32767 then auxi:=-32767;}



          inc(pos2);
          dr1^[pos2]:=auxi;
        end;

        if (pos2+hx^.nc)>32768 then  { salvo dados arquivo 2 }
        begin
          if not escrever_dados_tempo (-1,flx,dr1,Param0.outfile,false) then
          begin
            NErro:=4;
            goto 10;
          end;
          pos2:=0;
        end;

        porcento:=round( (i0*hx^.nc + i1) * kr1);

        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;
      end;
    end;
    calculo_ok:=true;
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
  dispose(h1);
  dispose(hx);
end;


{ *************************************************************************** }
{ *************************************************************************** }
{ ok }
{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.CombinarEscalarDados:boolean;
label 10;
var cont1,calculo_ok:boolean;
    NErro:integer;
    i0,i1,i2:integer;
    d1,d2,d3:ptr_vetor_dados;
    tot_bl,pt_blc,pt_last:integer;
    Kr1:single;
    pos1,pos2:integer;
    h2:ptr_file_head;
    fl2:file;
    tipo2:integer;
    bool1:boolean;
    err1:integer;

begin
  CombinarEscalarDados:=false;
  if not Preparar_arquivos(0,0,0) then exit;
  cont1:=false;
  calculo_ok:=false;

  new(h2);

  if Param0.OptComb>1 then
  begin
    bool1:=true;
    if reset_file(fl2,Param0.infile2,false) then
    begin
      if ler_header(false,0,fl2,h2,Param0.infile2,tipo2) then
      begin
        err1:=0;
        if (h1^.nc<>h2^.nc) then err1:=1
        else if (h1^.dt<>h2^.dt) then err1:=2
        else if (h1^.np<>h2^.np) then err1:=3;

        if err1>0 then
        begin
          case err1 of
            1:msg_aux1:='Arquivos com Total de Canais Diferentes.';
            2:msg_aux1:='Arquivos com Taxas de amostragem diferentes';
            3:msg_aux1:='Arquivos com Duracao Total Incompativel.';
           end;
           aux_erro:=2000;
           msg_aux2:='';
           tipo_acao:=7;
           Sincronizar;
        end
        else bool1:=false;
      end
    end;

    if bool1 then
    begin
      dispose(h1);
      dispose(hx);
      dispose(h2);
      close_file(fl1);
      close_file(flx);
      exit;
    end;
  end;

  { preparando o cabecalho do arquivo de saida }

  tipo_acao:=2;         Synchronize(Sincronizar);   fx_ok:=retorno_sinc;  { rewrite no arquivo }
  if fx_ok then
  begin
    tipo_acao:=3;       Synchronize(Sincronizar);   cont1:=retorno_sinc;  { salvar header }
  end;

  new(d1);
  new(d2);
  new(d3);

  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
    pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

    fillchar (d1^,sizeof(d1^),0);
    fillchar (d2^,sizeof(d2^),0);
    fillchar (d3^,sizeof(d3^),0);

    NErro:=0;

    kr1:=100/(tot_bl);

    pos2:=0;
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
      begin
        NErro:=4;
        goto 10;
      end;

      if Param0.OptComb>1 then
      begin
        if not ler_dados_tempo(tipo2,h2,d2,i0,Param0.infile2,fl2,false) then
        begin
          NErro:=8;
          goto 10;
        end;
      end;

      if i0=(tot_bl-1) then pt_blc:=pt_last;

      case Param0.OptComb of
        0:begin
            for i1:= 1 to pt_blc do
            begin
              pos1:= (i1-1)*h1^.nc;
              for i2:= 1 to hx^.nc do
                d2^[pos1+i2]:=d1^[pos1+i2] * Param0.valR[i2];
            end;
          end;
        1:begin
            for i1:= 1 to pt_blc do
            begin
              pos1:= (i1-1)*h1^.nc;
              for i2:= 1 to hx^.nc do
                d2^[pos1+i2]:=d1^[pos1+i2] * Param0.valR[i2] + Param0.valK[i2];
            end;
          end;
        2:begin
            for i1:= 1 to pt_blc do
            begin
              pos1:= (i1-1)*h1^.nc;
              for i2:= 1 to hx^.nc do
                d2^[pos1+i2]:=d1^[pos1+i2] * Param0.valR[i2] + d2^[pos1+i2] * Param0.valS[i2];
            end;
          end;
        3:begin
            for i1:= 1 to pt_blc do
            begin
              pos1:= (i1-1)*h1^.nc;
              for i2:= 1 to hx^.nc do
                d2^[pos1+i2]:=d1^[pos1+i2] * Param0.valR[i2] + d2^[pos1+i2] * Param0.valS[i2] + Param0.valK[i2];
            end;
          end;
        4:begin
            for i1:= 1 to pt_blc do
            begin
              pos1:= (i1-1)*h1^.nc;
              for i2:= 1 to hx^.nc do
                d2^[pos1+i2]:=d1^[pos1+i2] * Param0.valR[i2] * d2^[pos1+i2] + Param0.valK[i2];
            end;
          end;
      end;



      if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
      begin
        NErro:=5;
        goto 10;
      end;

      porcento:=round( i0 * kr1);

      if Terminated then
      begin
//        NErro:=3;
        goto 10;
      end;
    end;

    if pos2>0 then  { salvo dados arquivo 2 }
    begin
      if not escrever_dados_tempo (-1,flx,d2,Param0.outfile,false) then
      begin
        NErro:=5;
        goto 10;
      end;
    end;


    calculo_ok:=true;
  end;

10:
  if f1_ok then close_file(fl1);
  if Param0.OptComb>1 then close_file(fl2);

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
          tipo_acao:=NErro; aux_erro:=nerro;   Synchronize(Sincronizar);
        end;
      end;
    end;
  end;
  dispose(h1);
  dispose(h2);
  dispose(hx);
  dispose(d1);
  dispose(d2);
  dispose(d3);
end;



{ *************************************************************************** }
{ *************************************************************************** }

{ *************************************************************************** }
{ *************************************************************************** }

function TThreadCalculo.Calculo_de_Ordem:boolean;
begin
  Calculo_de_ordem:=false;


end;


{

    DirInfo: TSearchRec;         // For Windows, use TSearchRec
    FileAttrs: Integer;
    stat1:integer;

begin

 if Param0.TodoDiretorio then
  begin
    FileAttrs := FileAttrs + faArchive;
    stat1:=FindFirst('*.RSP', FileAttrs, DirInfo); // Same as DIR *.bus
    if stat1<>0 then
    begin
      FindClose(DirInfo);
      msg_aux1:='Nenhum Arquivo de Resposta encontrado no Diretório Selecionado.';
      msg_aux2:='Favor Verificar.';
      tipo_acao:=7; aux_erro:=1420;   Synchronize(Sincronizar);
      exit;
    end;
    TotArq:=Param0.total0;
    str(TotArq:3,s0);
    param0.tot_sel1:=1;

  end
  else TotArq:=1;





{    else
    begin
      if Param0.TodoDiretorio and (nArq<TotArq) then
      begin
        stat1:=FindNext(DirInfo);
        if stat1<>0 then break;
      end;
    end;}



//  if Param0.TodoDiretorio then FindClose(DirInfo);

