(* rotinas deste arquivo

PROCEDURE CALMAX(max:single;var xmax:single;var expo:integer);  { get exponent of 10 }
function  TThreadCalculo.Converte_RSP_ASC(var txt1:text; d1:ptr_vetor_dados):integer;
function  TThreadCalculo.Converte_RNF_ASC(ampl_plt:boolean; var txt1:text; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
function  TThreadCalculo.Converte_RangeP_ASC(var txt1:text; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
function  TThreadCalculo.Converte_TL_LC_ASC(opt1:byte; var txt1:text; d3:ptr_level_type):integer;
function  get_phase(x,y:single):single;         { find phase }
function  TThreadCalculo.Converte_PSD_ASC(tipo_sp:byte; var txt1:text):integer;
function  TThreadCalculo.ler_bloco_rpciii(var bl1:head_rpciii):boolean;
procedure TThreadCalculo.Converte_rpciii;
procedure TThreadCalculo.converter_formato;



procedure TThreadCalculo.Converte_LogBookASC;
procedure TThreadCalculo.Converte_LogBookBin;
function  TThreadCalculo.ler_linha_ASCII_De(var s1:string):boolean;
function                 get_arr_values_data(n0:integer; s1:string; var arr0:single_arr128):boolean;
procedure TThreadCalculo.Converte_ASCII_De;
procedure TThreadCalculo.Converte_CatMan;
function  TThreadCalculo.Converte_RSP_Nastran(var txt1:text; d1:ptr_vetor_dados):integer;
function  TThreadCalculo.Converte_RSP_Nastran2(var txt1:textFile; d1:ptr_vetor_dados):integer;
function  TThreadCalculo.ler_cabecalho_ascii(var fl1:text; regh:ptr_file_head):boolean;
procedure TThreadCalculo.Converte_ASCII;
procedure TThreadCalculo.nastran_RSP;

*)


// devo trocar depois por uma rotina usando log10

PROCEDURE CALMAX(max:single;var xmax:single;var expo:integer);  { get exponent of 10 }


begin
  expo:=0;
  xmax:=max;
  if abs(xmax) > ABS_ZERO then
  begin
    if abs(xmax) < 10.0 then
    begin
      if abs(xmax)<1 then
        repeat
          expo:=expo-1;
          xmax:=(10.0*xmax);
        until abs(xmax) >=1;
    end
    else
    begin
      repeat
        expo:=expo+1;
        xmax:=xmax/10.0;
      until abs(xmax) < 10.0;
    end;
  end;
end;

//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.Converte_RSP_ASC(var txt1:TextFile; d1:ptr_vetor_dados):integer;
var
  i0,i1,np2,exp1:integer;
  tot_bl,pt_blc,np1,pos1:integer;
  r1,aux1,kr1:single;
  auxs,auxs1:string;

begin
  Converte_rsp_asc:=100;
  if not gravar_header_text_rsp(txt1,h1,Param0) then exit;

  pt_blc:=(32768 div h1^.nc);                    // pontos por bloco
  tot_bl:=((h1^.np-1) div pt_blc) + 1;           // total de blocos do arquivo

  np1:=0;
  np2:=0;
  kr1:=100/tot_bl;

  for i0:=0 to tot_bl-1 do
  begin
    if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then exit;

    pos1:=0;
    repeat

      inc(np1);
      inc(np2);
      if np2>param0.PontosBloco then
      begin
        np2:=0;
        r1:=h1^.dt*np1;
        calmax(r1,aux1,exp1);
        str(aux1:8:6,auxs);
        str(abs(exp1):2,auxs1);
        if auxs1[1]=' ' then auxs1[1]:='0';
        if exp1<0 then auxs1:='-'+auxs1 else auxs1:='+'+auxs1;
        auxs:=auxs+'e'+auxs1;
        TiraEspacos(auxs);
        auxs:=auxs+'                ';
        SetLength(auxs,12);
        write(txt1,'    ',auxs:12,' ; ');      if ioresult<>0 then exit;

        for i1:=1 to h1^.nc do
        begin
          r1:=d1^[pos1+i1];

          calmax(r1,aux1,exp1);
          str(aux1:8:6,auxs);
          str(exp1:2,auxs1);
          if auxs1[1]<>'-' then auxs1:='+'+auxs1;
          auxs:=auxs+'E'+auxs1;
          TiraEspacos(auxs);
          auxs:=auxs+'                ';
          SetLength(auxs,12);
          write  (txt1,'    ',auxs:12,' ; ');  if ioresult<>0 then exit;
        end;
        writeln(txt1);                         if ioresult<>0 then exit;
      end;

      pos1:=pos1+h1^.nc;
    until ((pos1+h1^.nc)>32768) or (np1>=h1^.np);

    porcento:=round(i0*kr1);

    if Terminated then exit;

  end;
  converte_rsp_asc:=0;
end;

//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.Converte_RNF_ASC(tp1:byte; ampl_plt:boolean; var txt1:textFile; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
var
  i1,i2,i3,tbd,nc1:integer;
  df1,r1:single;
  min1,max1,perc:single;
  aux_bd:aux_rainf_disp;

begin
  Converte_RNF_ASC:=100;

  if not gravar_header_text_RNF_RangeP(true,txt1,h1,Param0) then exit;

  nc1:=h1^.nc;

  for i1:=1 to h1^.nc do
  begin
    if not ler_dados_rainflow(d2,i1,tp1,Param0.outfile,fl1,false) then
    begin
      tipo_acao:=4;   Synchronize(Sincronizar);
      Converte_RNF_ASC:=-100;
      exit;
    end;

    df1:=(d2^.f_scale_max-d2^.f_scale_min)/d2^.nbd;

    writeln(txt1);                                                                  if ioresult<>0 then exit;
    writeln(txt1,'      Nome do Canal      : ; ',h1^.desc_can[i1].nome,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Mnemonico do Canal : ; ',h1^.desc_can[i1].mnemo,' ; ');     if ioresult<>0 then exit;
    writeln(txt1,'      Unidade do Canal   : ; ',h1^.desc_can[i1].unid,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Mínimo: ; ',d2^.f_scale_min:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Maximo: ; ',d2^.f_scale_max:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Numero de Bandas: ; ',d2^.nbd:3,'    ; ');                  if ioresult<>0 then exit;
    writeln(txt1,'      Intervalo entre Bandas: ; ',df1:10:4,'    ; ');         if ioresult<>0 then exit;
    writeln(txt1,'      Numero Total de Ciclos: ; ',d2^.total:10,'    ; ');   if ioresult<>0 then exit;
    writeln(txt1);                                                                  if ioresult<>0 then exit;
    if ampl_plt then
      writeln(txt1,'          Amplitude;       Media;       # Ciclos;       % Total;')
    else
      writeln(txt1,'             Vale  ;      Pico  ;       # Ciclos;       % Total;');
    if ioresult<>0 then exit;

{               '          ######.###     ######.###     ##########     ###.#####'  }

    with d2^ do
    begin
      tbd:=0;
      for i2:= 1 to nbd do
        for i3:=1 to nbd do
        begin
          if mat[i2,i3]<>0 then  // tirado para pedido do Pedro para manter os campos nas mesmas posicoes
//          if (i3<i2) then
          begin
            inc(tbd);
            with bd1^[tbd] do
            begin
              min1:= (i3-0.5)*df1+d2^.f_scale_min;
              max1:= (i2-0.5)*df1+d2^.f_scale_min;
              if ampl_plt then
              begin
                rl1:=max1-min1;
                rl2:=(max1+min1)/2;
              end
              else
              begin
                rl1:=min1;
                rl2:=max1;
              end;
              ncyc:=mat[i2,i3];
            end;
          end;
        end;

      for i2:=1 to tbd-1 do
      begin
        for i3:= i2+1 to tbd do
        begin
          if bd1^[i3].rl1>bd1^[i2].rl1 then
          begin
            aux_bd:=bd1^[i2];
            bd1^[i2]:=bd1^[i3];
            bd1^[i3]:=aux_bd;
          end;
        end;
      end;
      for i2:=1 to tbd-1 do
      begin
        for i3:= i2+1 to tbd do
        begin
          if abs(bd1^[i2].rl1-bd1^[i3].rl1)<1e-4 then
            if bd1^[i3].rl2>bd1^[i2].rl2 then
            begin
              aux_bd:=bd1^[i2];
              bd1^[i2]:=bd1^[i3];
              bd1^[i3]:=aux_bd;
            end;
        end;
      end;

      for i2:= 1 to tbd do
      begin
        with bd1^[i2] do
        begin
          if total>0 then perc := 100.00*ncyc/total else perc:=0;
          writeln(txt1,'          ',rl1:10:3,';    ',rl2:10:3,';    ',ncyc:10 ,';    ',perc:9:5,';');   if ioresult<>0 then exit;
        end;
      end;
    end;
    writeln(txt1);        if ioresult<>0 then exit;
    writeln(txt1);        if ioresult<>0 then exit;

    r1:=h1^.nc;
    if r1>0 then porcento:=round(100*i1/r1) else porcento:=0;
    if Terminated then exit;
  end;
  converte_rnf_asc:=0;
end;

//**************************************************************************
//*************************************************************************
//

function  TThreadCalculo.Converte_RangeP_ASC(tp1:byte; var txt1:textFile; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
var
  i1,i2,i3,n1,nc1:integer;
  df1:single;

  min1,max1,perc:single;
  aux_bd:aux_rainf_disp;

begin
  Converte_RangeP_ASC:=100;

  if not gravar_header_text_RNF_RangeP(false,txt1,h1,Param0) then exit;

  nc1:=h1^.nc;
  for i1:=1 to nc1 do
  begin
    if not ler_dados_rainflow(d2,i1,tp1,Param0.outfile,fl1,false) then
    begin
      tipo_acao:=4;   Synchronize(Sincronizar);
      Converte_RangeP_ASC:=-100;
      exit;
    end;

    df1:=(d2^.f_scale_max-d2^.f_scale_min)/d2^.nbd;

    writeln(txt1);                                                                  if ioresult<>0 then exit;
    writeln(txt1,'      Nome do Canal      : ; ',h1^.desc_can[i1].nome,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Mnemonico do Canal : ; ',h1^.desc_can[i1].mnemo,' ; ');     if ioresult<>0 then exit;
    writeln(txt1,'      Unidade do Canal   : ; ',h1^.desc_can[i1].unid,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Mínimo: ; ',d2^.f_scale_min:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Maximo: ; ',d2^.f_scale_max:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Numero de Bandas: ; ',d2^.nbd:3,'    ; ');                  if ioresult<>0 then exit;
    writeln(txt1,'      Intervalo entre Bandas: ; ',df1:10:4,'    ; ');         if ioresult<>0 then exit;
    writeln(txt1,'      Numero Total de Ciclos: ; ',d2^.total:10,'    ; ');   if ioresult<>0 then exit;
    writeln(txt1);                                                                  if ioresult<>0 then exit;
    writeln(txt1,'          Amplitude;       Num.Ciclos;      Frequencia(%) ;');
{               '          ######.###        ########        ###.#####'  }

    with d2^ do
    begin
      for i2:=1 to d2^.nbd do bd1^[i2].ncyc:=0;

      for i2:= 1 to nbd do
        for i3:=1 to nbd do      // tirado para evitar erro
//        for i3:=i2 to nbd do
//          if mat[i2,i3]<>0 then // tirado para pedido do Pedro para manter os campos nas mesmas posicoes
          begin
            min1:= (i3-0.5)*df1+d2^.f_scale_min;
            max1:= (i2-0.5)*df1+d2^.f_scale_min;
            n1:=abs(i2-i3)+1;
            bd1^[n1].rl1:=(max1-min1);
            bd1^[n1].ncyc:=bd1^[n1].ncyc+d2^.mat[i2,i3];
          end;

      for i2:=1 to d2^.nbd-1 do
      begin
        for i3:= i2+1 to d2^.nbd do
        begin
          if bd1^[i3].rl1>bd1^[i2].rl1 then
          begin
            aux_bd:=bd1^[i2];
            bd1^[i2]:=bd1^[i3];
            bd1^[i3]:=aux_bd;
          end;
        end;
      end;

      for i2:=1 to d2^.nbd-1 do
      begin
//        if bd1^[i2].ncyc>0 then // tirado para pedido do Pedro para manter os campos nas mesmas posicoes
        begin
          with bd1^[i2] do
          begin
            if total>0 then perc := 100.00*ncyc/total else perc:=0;
            writeln(txt1,'         ',rl1:12:3,';     ',ncyc:10,';        ',perc:7:3,';');
          end;
        end;
      end;
    end;
    writeln(txt1);        if ioresult<>0 then exit;
    writeln(txt1);        if ioresult<>0 then exit;

    porcento:=round(100*i1/nc1);
    if Terminated then exit;
  end;
  converte_RangeP_asc:=0;
end;

//**************************************************************************
//*************************************************************************
//

function  TThreadCalculo.Converte_TL_LC_ASC(opt1:byte; var txt1:textFile; d3:ptr_level_type):integer;
var
  i1,i2:integer;
  df1,r1,r2,r3,r4:single;
  total:integer;

begin
  Converte_TL_LC_ASC:=100;

  if not gravar_header_text_TL_LC_RangeP(opt1,txt1,h1,Param0) then exit;

  for i1:=1 to h1^.nc do
  begin
    if not ler_dados_TLevel(d3,i1,Param0.outfile,fl1,true) then
    begin
      tipo_acao:=4;   Synchronize(Sincronizar);
      Converte_TL_LC_ASC:=-100;
      exit;
    end;

    df1:=(d3^.f_scale_max-d3^.f_scale_min)/d3^.nbd;

    writeln(txt1);                                                                  if ioresult<>0 then exit;
    writeln(txt1,'      Nome do Canal      : ; ',h1^.desc_can[i1].nome,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Mnemonico do Canal : ; ',h1^.desc_can[i1].mnemo,' ; ');     if ioresult<>0 then exit;
    writeln(txt1,'      Unidade do Canal   : ; ',h1^.desc_can[i1].unid,' ; ');      if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Mínimo: ; ',d3^.f_scale_min:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Fundo de Escala Maximo: ; ',d3^.f_scale_max:12:3,' ; ');    if ioresult<>0 then exit;
    writeln(txt1,'      Numero de Bandas: ; ',d3^.nbd:3,'    ; ');                  if ioresult<>0 then exit;
    writeln(txt1,'      Intervalo entre Bandas: ; ',df1:10:4,'    ; ');         if ioresult<>0 then exit;
    writeln(txt1);                                                                  if ioresult<>0 then exit;
    if opt1=2 then writeln(txt1,'          Valor do Nível;    Cruz. p/ Nível;    % Total;')
    else           writeln(txt1,'          Nível Inferior;   Nível Superior;   Tempo em Nível;   D.Probabilidade %;');
    if ioresult<>0 then exit;

    with d3^ do
    begin
      total:=0;
      for i2:=1 to nbd {256} do total:=total+d3^.val_bd[i2];
      if total=0 then total:=1;

      for i2:=1 to nbd-1 do
//      for i2:=1 to 256 do {256 downto 1 do}
//        if val_bd[i2]>0 then  // tirado para pedido do Pedro para manter os campos nas mesmas posicoes
        begin
          if opt1 in [1,3] then
          begin
            r1:=f_scale_min+(i2-1)*df1;
            r2:=f_scale_min+i2*df1;
            r3:=val_bd[i2]*h1^.dt;
            r4:=val_bd[i2]/h1^.np*100;
            writeln(txt1,'            ',r1:12:3,';     ',r2:12:3,';      ',r3:10:3,';    ',r4:7:3,';');
          end
          else
          begin
            r1:=f_scale_min+i2*df1;
            r2:=val_bd[i2];
            r3:=val_bd[i2]/Total*100;
            writeln(txt1,'            ',r1:12:3,';     ',r2:12:0,';    ',r3:7:3,';');
          end;
        end;
    end;
    writeln(txt1);        if ioresult<>0 then exit;
    writeln(txt1);        if ioresult<>0 then exit;

    porcento:=round(100*i1/h1^.nc);
    if Terminated then exit;
  end;
  converte_TL_LC_asc:=0;
end;

//**************************************************************************
//*************************************************************************
//

function get_phase(x,y:single):single;         { find phase }
var fase:single;
begin
  if x<> 0 then
  begin
    fase := arctan(abs(y)/abs(x));
    if x > 0 then
    begin
      if y> 0 then fase:=fase else fase:=-fase;
    end
    else
    begin
      if y<0 then fase:=fase-pi else fase:=pi-fase;
    end;
  end
  else
    if y>0 then fase := pi/2
    else
    begin
      if x=0 then fase:=0 else fase := -pi/2;
    end;

  get_phase:=fase*57.29578;
end;

//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.Converte_PSD_ASC(tipo_sp:byte; var txt1:textFile):integer;
label 10;
var
  ampl:array[1..128] of ^arr4096;           { dados da amplitude quando espectro }
  data4:array[1..128] of p_spectrum;

  rms1:single_arr128;
  i0,i1,i2:integer;
  bool1:boolean;
  r1:single;

  err1:integer;

begin
  Converte_PSD_ASC:=100;
  for i1:=1 to h1^.nc do
  begin
    new(data4[i1]);
    new(ampl[i1]);
  end;

  err1:=100;
  bool1:=true;
  for i1:=1 to h1^.nc do
  begin
    if not ler_dados_frequencia(tipo1,i1,0,data4[i1],h1,Param0.infile1,fl1) then
    begin
      bool1:=false;
      break;
    end;

    rms1[i1]:=0;
    for i2:=0 to h1^.np do
    begin
      ampl[i1]^[i2]:=sqrt(sqr(data4[i1]^[i2].a)+sqr(data4[i1]^[i2].b));
      rms1[i1]:=rms1[i1]+ampl[i1]^[i2];
    end;
    rms1[i1] := sqrt(rms1[i1]*h1^.df);
  end;


  if not bool1 then
  begin
    tipo_acao:=4;   Synchronize(Sincronizar);
    err1:=-100;
    goto 10;
  end;

  if not gravar_header_text_ASD(tipo_sp,txt1,h1,rms1,Param0)then goto 10;


  for i0:=0 to h1^.np do
  begin
    write  (txt1,(h1^.df*i0):12:2,' ; ');              if ioresult<>0 then goto 10;
    for i1:=1 to h1^.nc do
    begin
      case tipo_sp of
        1:r1:=ampl[i1]^[i0];                       { amplitude }
        2:r1:=get_phase(data4[i1]^[i0].a,data4[i1]^[i0].b); { phase }
        3,4:begin                             { rms, dB }
              r1:=sqrt(ampl[i1]^[i0]*h1^.df);
              if tipo_sp=4 then r1:=20*ln(r1*1e6)/ln(10);
            end;
        5:r1:=data4[i1]^[i0].a;
        6:r1:=data4[i1]^[i0].b;
      end;
      write (txt1,r1:12:3,' ; ');                      if ioresult<>0 then goto 10;
    end;

    writeln(txt1);         if ioresult<>0 then goto 10;

    porcento:=round(100*i0/h1^.np);
    if Terminated then
    begin
      err1:=-100;
      goto 10;
    end;
  end;

  err1:=0;

10:

  for i1:=1 to h1^.nc do
  begin
    dispose(data4[i1]);
    dispose(ampl[i1]);
  end;

  Converte_PSD_ASC:=err1;
end;

//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.ler_bloco_rpciii(var bl1:head_rpciii):boolean;
var bl0:aux_head_rpciii;
    i1,i2:integer;
    cont1:boolean;

begin
  ler_bloco_rpciii:=false;

  blockread(fl1,bl0,sizeof(bl0));    if ioresult<>0 then exit;

  for i1:=1 to 4 do
  begin
    bl1[i1].key:='';           i2:=0;             cont1:=false;
    repeat
      inc(i2);
      if bl0[i1].key[i2]<>#0 then bl1[i1].key[i2]:=bl0[i1].key[i2] else cont1:=true;
    until cont1 or (i2=32);
    setlength(bl1[i1].key,i2-1);

    bl1[i1].value:='';          i2:=0;            cont1:=false;
    repeat
      inc(i2);
      if bl0[i1].value[i2]<>#0 then bl1[i1].value[i2]:=bl0[i1].value[i2] else cont1:=true;
    until cont1 or (i2=96);
    setlength(bl1[i1].value,i2-1);
  end;

  ler_bloco_rpciii:=true;

end;
//**************************************************************************
//*************************************************************************
// converto do RPCIII para aquisi

procedure TThreadCalculo.Converte_rpciii;

label 10,20;
var
  bl1:head_rpciii;

  i0,i1,i2,i3,i4,ipt:integer;
  aux_erro:integer;
  blc_head,nframes,auxi,ptframe,ptgroup,int_fscale,nrep,ngrp,blgroup:integer;

  bool1,erro_leitura,erro_escrita:boolean;
  s0,s1,s2:string;
  r1:single;
  file_ok,cont1:boolean;
  data_rpciii:array[1..256] of ptr_data_rpciii;
  dx:ptr_vetor_dados;
  auxw:word;
  ar1:^smallint;

  can_ok:byte_arr128;
  aux_sc:array[1..128] of single;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;

  arr_aq:array[1..128] of ptr_arr256;
  tp1,tp2:integer;

  mx1,mn1,md1:array[1..128] of double;
  dt_mn,dt_mx:array[1..128] of integer;

  TotArq,nArq,tpt:integer;

  pontos_rpcIII:integer;

begin
  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s0);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      Param0.Infile1:=Param0.arquivos_sel[nArq];
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);
      str(nArq:3,s2);     Descricao:='RPCIII -> Spectra ('+s2+' de '+s0+'): '+s1;
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);   if not retorno_sinc then goto 20;   { abro o arq. RPCIII }

    erro_leitura:=false;
    erro_escrita:=false;
    new(hx);
    new(dx);
    for i1:=1 to 256 do new(data_rpciii[i1]);
    file_ok:=false;
    inicializar_header_file(2,hx);

    case tp2 of
      1:;     // rpcpc MI - Aquisi Mi
      2:begin // converter para aquisi
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin // para RPCPC
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    aux_erro:=LerHeaderRPCIII(fl1,hx);  // lendo o header RPCIII

    if aux_erro>0 then
    begin
      case aux_erro of
        1:begin
            msg_aux1:='Formato de Arquivo RPC III Invalido.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
          end;
        2:begin
            msg_aux1:='Numero de Blocos do Header Invalido.';
            msg_aux2:='Verificar Arquivo RPCIII.';
          end;
        3:begin
            msg_aux1:='Numero de Parametros do Header Invalido.';
            msg_aux2:='Verificar Arquivo RPCIII.';
          end;
      end;
      tipo_acao:=7;
      Synchronize(Sincronizar);
      goto 10;
    end;
    ptframe := hx^.pt_frame;
    nframes := hx^.aux1;
    ptGroup := hx^.aux2;
    nrep    := hx^.nrepet;
    blc_head:= hx^.aux3;

    int_fscale:=hx^.aux4;
    for i1:=1 to hx^.nc do
    begin
      aux_sc[i1]:=hx^.desc_can[i1].escala_v10;
      hx^.desc_can[i1].escala_v10:=hx^.desc_can[i1].escala_v10*int_fscale;
    end;

//    ptframe:=1024;            //********************

    if hx^.dt=1 then hx^.dt:=1/204.8;

    hx^.freq_amo:=round(1000*1/hx^.dt)/1000;
    hx^.dt:=1/hx^.freq_amo;
    hx^.np:=nframes*ptframe;// *************
    hx^.df:=hx^.freq_amo/1024;                 // ptframe;

    hx^.pt_frame:= ((ptframe-1) div 512) + 1;

    ngrp:=((hx^.np-1) div ptGroup)+1;
    BlGroup:=((PtGroup-1) div 2048) +1;

    pontos_rpcIII:=PtGroup;

    cont1:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header Aquisi-RPC XP}
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
        2:begin { gravar header aquisi }
            with hd_aq^ do
            begin
              ident:='RPCAQ2';
              for i1:=1 to 5 do
              begin
                s1:=hx^.descricao[i1]; if length(s1)>50 then setlength(s1,50);
                file_desc[i1]:=s1;
              end;
              file_type:=10+nrep;
              npon:=hx^.np;
              nchn:=hx^.nc;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;

              for i1:=1 to nchn do
                with chn_desc[i1] do
                begin
                  s1:=hx^.desc_can[i1].nome; if length(s1)>20 then setlength(s1,20);  name:=s1; { channel descriptors }
                  s1:=hx^.desc_can[i1].unid; if length(s1)>10 then setlength(s1,10);  unid:=s1; { engineering units }
                  f_scale:=hx^.desc_can[i1].escala_v10; { full scale values }
                  stat:=hx^.desc_can[i1].stat;
                  cutoff:=0;
                  gain:=0;
                  type_chn:=1;
                  gage_cutoff:=0;
                  gage_gain:=0;
                  name1:='';
                  unid1:='';
                  dt_min:=0;
                  dt_max:=0;

                  ofse_ini:=0;
                  ofse_ad:=0;
                  gage_excit:=0;
                  gage_calib:=0;
                  extra[1]:=0;
                  extra[2]:=0;
                end;

              tot_pw:=0;
              rnf_tp:=0;
              tot_fr:=0;
              max_ampl:=0;
              max_real:=0;
              max_comp:=0;
              stat_w_size:=1;
              rnf_repet:=0;
              for i1:=1 to 75 do extra[i1]:=0;
            end;

            blockwrite(flx,hd_aq^,sizeof(hd_aq^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;

          end;
        3:begin { gravar header rpcpc }
            with hd_rpc8^ do
            begin
              ident:='RPCPC1';
              if length(hx^.descricao[1])>80 then setlength(hx^.descricao[1],80);
              Titulo:=hx^.descricao[1];
              tipo:=10+nrep;
              np:=hx^.np;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;
              nc:=hx^.nc;
              if nc>8 then nc:=8;

              for i1:=1 to nc do
              begin
                f_scale[i1]:=hx^.desc_can[i1].escala_v10; { full scale values }
                offset[i1]:=0;
                s1:=hx^.desc_can[i1].nome; if length(s1)>15 then setlength(s1,15);  nome[i1]:=s1; { channel descriptors }
                s1:=hx^.desc_can[i1].unid; if length(s1)>15 then setlength(s1,15);  unid[i1]:=s1; { engineering units }
                cutoff[i1]:=0;
                fil_gain[i1]:=0;
              end;
              for i1:=1 to 292 do extra1[i1]:=0; { unused data }
            end;

            { escrever o header }

            blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;

            if not seek_file(flx,sizeof(arr256),'',false) then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;
          end;
      end;
    end;

    ar1:=@auxw;
    ipt:=0;
    tpt:=0;

    cont1:=seek_file(fl1,blc_head*512,Param0.infile1,true);

    if cont1 then
    begin
      for i1:=1 to ngrp do
      begin
        for i2:=1 to BlGroup do
        begin
          for i3:=1 to hx^.aux_chn do //nc do
          begin
            blockread(fl1,data_rpciii[i3]^,2*PONTOS_RPCIII); // sizeof(data_rpciii[i3]^));
            if ioresult<>0 then
            begin
              erro_leitura:=true;
              goto 10;
            end;
          end;

          for i3:=1 to PONTOS_RPCIII do
          begin
            inc(tpt);
            for i4:=1 to hx^.nc do
            begin
              auxw:=(data_rpciii[i4]^[i3,2] shl 8) + data_rpciii[i4]^[i3,1];
              r1:=(ar1^)*aux_sc[i4];
              if r1<mn1[i4] then
              begin
                mn1[i4]:=r1;
                dt_mn[i4]:=tpt;
              end;
              if r1>mx1[i4] then
              begin
                mx1[i4]:=r1;
                dt_mx[i4]:=tpt;
              end;

              md1[i4]:=md1[i4]+r1;

              if tp2=1 then
              begin
                inc(ipt);
                dx^[ipt]:=r1;  { rpcpc99 }
              end
              else arr_aq[i4]^[ipt+1]:=r1;  { aquisi  e  rpc-pc }
            end;

            if tp2=1 then { rpcpc99 }
            begin
              if (ipt + hx^.nc)>32768 then
              begin
                if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
                begin
                  erro_escrita:=true;
                  goto 10;
                end;
                ipt:=0;
              end;
            end
            else
            begin   { aquisi  e  rpc-pc }
              inc(ipt);
              if ipt=256 then
              begin
                for i4:=1 to hx^.nc do
                begin
                  blockwrite(flx,arr_aq[i4]^,sizeof(arr_aq[i4]^));
                  if ioresult<>0 then
                  begin
                    erro_escrita:=true;
                    goto 10;
                  end;
                end;
                ipt:=0;
              end;
            end;
          end;
        end;
        if tpt>=(hx^.np-256) then break;
      end;
      if (ipt>0) then
      begin
        if tp2=1 then
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end
        else
        begin
          for i4:=1 to hx^.nc do
          begin
            blockwrite(flx,arr_aq[i4]^,sizeof(arr_aq[i4]^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
          end;
        end;

        if Terminated then goto 10;
      end;

      // acertar o header

      if not seek_file(flx,0,'',false)then
      begin
        erro_escrita:=true;
        goto 10;
      end;

      hx^.np:=tpt;
      
      case tp2 of
        1:begin
            for i1:=1 to hx^.nc do
            begin
              hx^.desc_can[i1].stat[1]:=mn1[i1];
              hx^.desc_can[i1].stat[2]:=mx1[i1];
              hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
              hx^.desc_can[i1].dt_min:=dt_mn[i1];
              hx^.desc_can[i1].dt_max:=dt_mx[i1];
            end;
            tipo_acao:=3;         Synchronize(Sincronizar);
            if not retorno_sinc then goto 10;
          end;
        2:begin
            hd_aq^.head_statist:=1;
            for i1:=1 to hd_aq^.nchn do
              with hd_aq^.chn_desc[i1] do
              begin
                stat[1]:=mn1[i1];
                stat[2]:=mx1[i1];
                stat[3]:=md1[i1]/hd_aq^.npon;
                dt_min:=dt_mn[i1];
                dt_max:=dt_mx[i1];
              end;

            blockwrite(flx,hd_aq^,sizeof(hd_aq^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
          end;
        3:begin
          end;
      end;
      file_ok:=true;
    end;

10:
    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

//    if erro1 then erro_leitura:=true;
    if erro_leitura or erro_escrita then
    begin
      if erro_leitura then tipo_acao:=4 else tipo_acao:=5;
      Synchronize(Sincronizar);  // mensagem de erro na leitura
    end;

    dispose(hx);
    dispose(dx);
    for i1:=1 to 256 do dispose(data_rpciii[i1]);

    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;

//**************************************************************************
//*************************************************************************
//
procedure TThreadCalculo.converter_formato;
label 10,20;

var
  i0,i1,i2,ior,tp1,tp2,tp3:integer;
  calculo_ok,cont1:boolean;
  pos0,pos1,pos2,np1,tot_bl,pt_blc,max_ch,NErro:integer;

  d1:ptr_vetor_dados;
  d2:ptr_rain_type;
  d3:ptr_level_type;
  bd1:ptr_aux_rainf;

  data1:array[1..32] of ptr_arr256;

  aux_sc:array[1..128] of single;
  data_rpciii:array[1..256] of ptr_data_rpciii;
  pt_fr:integer;

  Kr1,r1:single;
  txt1:textFile;

  s0,s1,s2:string;
  nArq,TotArq:integer;

begin

  // fl1: arquivo de entrada
  // flx: arquivo de saida

  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;


  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s0);
  for nArq:=1 to TotArq do
  begin

    if Param0.Total_Arquivos>0 then
    begin
      Param0.Infile1:=Param0.arquivos_sel[nArq];
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Spectra ->  ('+s2+' de '+s0+'): '+s1;
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);   if not retorno_sinc then goto 20;

    fx_ok:=false;
    f1_ok:=false;
    calculo_ok:=false;
    porcento:=0;

    new(h1);
    new(d1);
    for i1:=1 to 32 do new(data1[i1]);
    for i1:=1 to 256 do new(data_rpciii[i1]);

    fillchar (d1^,sizeof(d1^),0);

    if tp1 in [1..3] then // arquivo de entrada e' rpcXP, aquisi ou rpc-pc
    begin
      tipo_acao:=1;      Synchronize(Sincronizar);    f1_ok:=retorno_sinc;

      if f1_ok then
      begin
        tipo_acao:=2;   Synchronize(Sincronizar);  fx_ok:=retorno_sinc;
      end;

      if (not f1_ok) or (not fx_ok) then goto 10;

      if tp2 in [1..3] then { arquivo a gerar binario }
      begin
        h1^.descricao:=Param0.aux_descricao;

        if not gravar_header_bin(flx,h1,Param0) then
        begin
          tipo_acao:=5;      Synchronize(Sincronizar);    goto 10;
        end;

        pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
        tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
        NErro:=0;
        kr1:=100/(tot_bl);

        if (tp2=1) then tp3:=1 { RPC III }
        else
        begin
          if ((tp2=2) and (tp1=1)) or ((tp2=3) and (tp1=3)) then tp3:=2 { Gerar aquisi}
          else
          begin
            if ((tp2=2) and (tp1=2)) or ((tp2=2) and (tp1=3)) then tp3:=3{Gerar RPC99}
            else tp3:=4;  {rpc-pc }
          end;
        end;

        pt_fr:=h1^.pt_frame;
        if pt_fr=0 then pt_fr:=1 else if pt_fr>4 then pt_fr:=1;
        pt_fr:=pt_calc_freq[pt_fr];


        case tp3 of
          1:begin     // rpcIII
              for i1:=1 to 128 do aux_sc[i1]:=0;
              max_ch:=h1^.nc;
              for i1:=1 to max_ch do
              begin
                if (h1^.desc_can[i1].escala_v10<1e-8) then aux_sc[i1]:=0 else aux_sc[i1]:=32767/h1^.desc_can[i1].escala_v10;
              end;
            end;
          2:if h1^.nc>32 then max_ch:=32 else max_ch:=h1^.nc;
          3:max_ch:=h1^.nc;
          4:if h1^.nc>8  then max_ch:=8  else max_ch:=h1^.nc;
        end;

        np1:=0;
        pos2:=0;
        for i0:=0 to tot_bl-1 do
        begin
          if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
          begin
            NErro:=-2;  goto 10;
          end;

          pos1:=0;

          case tp3 of
            1:begin  { rpc III }
                repeat
                  inc(pos2);
                  for i1:=1 to max_ch do
                  begin
                    r1:=d1^[pos1+i1]*aux_sc[i1];
                    if r1>32768 then r1:=32767 else if r1<-32767 then r1:=-32767;
                    i2:=round(r1);

                    data_rpciii[i1]^[pos2,1]:=lo(i2);
                    data_rpciii[i1]^[pos2,2]:=hi(i2);
                  end;

                  if pos2>=2048 then
                  begin
                    for i1:=1 to max_ch do
                    begin
                      blockwrite(flx,data_rpciii[i1]^,sizeof(data_rpciii[i1]^));
                      ior:=ioresult;
                      if ior<>0 then
                      begin
                        tipo_acao:=5;      Synchronize(Sincronizar);    goto 10;
                      end;
                    end;
                    pos2:=0;
                  end;

                  pos1:=pos1+h1^.nc;
                  inc(np1);
                until ((pos1+h1^.nc)>32768) or (np1>=h1^.np);

              end;
            2,4:begin  { aquisi e rpc8 }
                  repeat
                    inc(pos2);

                    for i1:=1 to max_ch do data1[i1]^[pos2]:=d1^[pos1+i1];

                    if pos2=256 then { gravar bloco de 256 }
                    begin
                      for i1:=1 to max_ch do
                      begin
                        blockwrite(flx,data1[i1]^,sizeof(data1[i1]^));
                        ior:=ioresult;
                        if ior<>0 then
                        begin
                          tipo_acao:=5;      Synchronize(Sincronizar);    goto 10;
                        end;
                      end;
                      pos2:=0;
                    end;

                    pos1:=pos1+h1^.nc;
                    inc(np1);
                  until ((pos1+h1^.nc)>32768) or (np1>=h1^.np);
                end;
            3:begin
                if not escrever_dados_tempo (-1,flx,d1,Param0.outfile,false) then
                begin
                  NErro:=-4;
                  goto 10;
                end;
              end;
          end;

          porcento:=round(i0*kr1);

          if Terminated then
          begin
            NErro:=-3;
            goto 10;
          end;
        end;

        if (tp3 in [2,4]) and (pos2>0) then { gravar o que falta do bloco de 256 }
        begin
          for i1:= pos2+1 to 256 do
            for i2:=1 to max_ch do
              data1[i2]^[i1]:=data1[i2]^[pos2]; { repito o ultimo valor }

          for i1:=1 to max_ch do
          begin
            blockwrite(flx,data1[i1]^,sizeof(data1[i1]^));
            ior:=ioresult;
            if ior<>0 then
            begin
              tipo_acao:=5;      Synchronize(Sincronizar);    goto 10;
            end;
          end;
        end;

        if (tp3=1) and (pos2>0) then { acabo a escrita do RPCIII }
        begin
          for i1:= pos2+1 to 2048 do
            for i2:=1 to max_ch do
              data_rpciii[i2]^[i1]:=data_rpciii[i2]^[pos2]; { repito o ultimo valor }

          for i1:=1 to max_ch do
          begin
            blockwrite(flx,data_rpciii[i1]^,sizeof(data_rpciii[i1]^));
            ior:=ioresult;
            if ior<>0 then
            begin
              tipo_acao:=5;      Synchronize(Sincronizar);    goto 10;
            end;
          end;
        end;
      end
      else
      begin  { arquivo a gerar ASC }

        close_file(flx);
        fx_ok:=false;

        AssignFile(txt1,Param0.outfile);
        Rewrite(txt1);
        ior:=ioresult;
        if ior<>0 then
        begin
          nerro:=ior; goto 10;
        end;
        case tp2 of
          4:nerro:=Converte_RSP_Nastran2(txt1,d1);    { Gerar Nastran }
          5:nerro:=Converte_RSP_ASC(txt1,d1);    { asc de rsp }
          6,11:begin                                { asc de Rainflow   }
              new(d2);
              new(bd1);
              nerro:=Converte_RNF_ASC(tp1,tp2=6,txt1,d2,bd1);
              dispose(d2);
              dispose(bd1);
            end;
          7:begin                                { asc de Range pair }
              new(d2);
              new(bd1);
              nerro:=Converte_RangeP_ASC(tp1,txt1,d2,bd1);
              dispose(d2);
              dispose(bd1);
            end;
          8,                                     { asc de time at level }
          9:begin                                { asc de level crossing }
              new(d3);
              nerro:=Converte_TL_LC_ASC(tp2-7,txt1,d3);
              dispose(d3);
            end;
          10:begin { asc de psd }
               nerro:=Converte_PSD_ASC(1,txt1);
  //             nerro:=Converte_PSD_ASC(1,txt1);
             end;
        end;
        close(txt1);
        nerro:=ioresult;
      end;
    end;

    calculo_ok:= (nerro=0); {true;}
  10:
    if f1_ok then close_file(fl1);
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

    dispose(h1);
    dispose(d1);
    for i1:=1 to 32 do dispose(data1[i1]);
    for i1:=1 to 256 do dispose(data_rpciii[i1]);


    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;


end;


//**************************************************************************
//*************************************************************************
//**************************************************************************
//*************************************************************************
//         Rotinas auxiliares para leitura dos arquivos IOTECH
//**************************************************************************
//*************************************************************************



//**************************************************************************
//*************************************************************************
//
procedure TThreadCalculo.Converte_LogBookASC;
label 10,20;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  r1:single;
  dt_mn,dt_mx:array[1..128] of integer;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[1..128] of ptr_arr256;

  i1,i2,i3:integer;
  nm1,nm2,s1:string;
  fl_in:textFile;
  ipt,npt:integer;
  terminei:boolean;
  s00,s0,sr1,s2:string;
  nArq,TotArq:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      nm2:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor LogASC ('+s2+' de '+s00+'): '+s1;
    end
    else
    begin
      nm1:=Param0.infile1;
      nm2:='';
      for i1:=1 to length(nm1) do
        if nm1[i1]='.'then break else nm2:=nm2+nm1[i1];

      nm2:=nm2+'.TXT';
    end;

    AssignFile (fl_in,nm2);
    reset(fl_in);
    if ioresult<>0 then
    begin
      Param0.infile1:=nm2;
      tipo_acao:=4;
      Synchronize(Sincronizar);
      goto 20;
    end;

    new(hx);
    new(dx);
    inicializar_header_file(2,hx);  //  por enquanto real

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    nerro:=0;
    if not ler_cabecalho_Iotech_ASC(nm1,hx) then
    begin
      nerro:=1; goto 10;
    end;

    Param0.infile1:=nm2;  // para a mensagem de erro sair com o nome do arquivo certo


    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  // gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    // vou ler os dados

    ipt:=0;  npt:=0;
    terminei:=false;
    repeat
      readln(fl_in,sr1); { nome dos canais }
      if ioresult<>0 then
      begin
        nerro:=3;
        goto 10;
      end;

      if length(sr1)=0 then terminei:=true
      else
      begin

        { vou extrair os pontos }

        if sr1[1] in ['0'..'9','-','+',' '] then
        begin
          i3:=1;
          for i1:=1 to hx^.nc+3 do
          begin
            i2:=0;    s0:='';    cont1:=false;
            repeat
              if sr1[i3]=#9 then cont1:=true
              else
              begin
                inc(i2);
                s0:=s0+sr1[i3];
              end;
              inc(i3);
            until cont1 or (i2>30) or (i3>200);
            if not cont1 then goto 10;

            if (i2>0) and (i1>3) then
            begin
              tiraespacos(s0);
              Converte_string_real(s0,r1);
              inc(ipt);
              dx^[ipt]:=r1;

              md1[i1-3]:=md1[i1-3]+r1;
              if r1>mx1[i1-3] then mx1[i1-3]:=r1;
              if r1<mn1[i1-3] then mn1[i1-3]:=r1;
            end;
          end;
          inc(npt);

          if (ipt + hx^.nc)>32768 then
          begin
            if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
            begin
              nerro:=2;
              goto 10;
            end;
            ipt:=0;
          end;
        end;
      end;
    until terminei;

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=npt;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;


    file_ok:=true;
  10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);


    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Formato de Arquivo LogBook ASC Invalido.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;

//**************************************************************************
//*************************************************************************
//

procedure TThreadCalculo.Converte_LogBookBin;
label 10,20;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  r1:single;
  dt_mn,dt_mx:array[1..128] of integer;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[1..128] of ptr_arr256;

  i1,i2:integer;
  nm1,nm2,s1:string;
  ipt,npt:integer;
  terminei:boolean;
  s00,s2:string;
  r0:single;
  nArq,TotArq:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000
  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      Param0.infile1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor LogBIN ('+s2+' de '+s00+'): '+s1;
    end
    else
    begin

      nm1:=Param0.infile1;
      nm2:='';
      for i1:=1 to length(nm1) do
        if nm1[i1]='.'then break else nm2:=nm2+nm1[i1];

      nm2:=nm2+'.BIN';
      Param0.infile1:=nm2;  // para a mensagem de erro sair com o nome do arquivo certo
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);   if not retorno_sinc then goto 20;

    new(hx);
    new(dx);
    inicializar_header_file(2,hx);  //  por enquanto real

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    nerro:=0;
    if not lerHeaderIotech(nm1,hx) then
    begin
      nerro:=1; goto 10;
    end;

    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    // vou ler os dados

    ipt:=0;  npt:=0;
    terminei:=false;
    repeat

      for i2:=1 to hx^.nc do
      begin
        blockread(fl1,r0,sizeof(r0));
        if ioresult<>0 then
        begin
          terminei:=true;
          break;
        end;
        inc(ipt);
        dx^[ipt]:=r0;

        md1[i2]:=md1[i2]+r1;
        if r1>mx1[i2] then mx1[i2]:=r1;
        if r1<mn1[i2] then mn1[i2]:=r1;
      end;

      if not terminei then
      begin
        inc(npt);

        if (ipt + hx^.nc)>32768 then
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            nerro:=2;
            goto 10;
          end;
          ipt:=0;
        end;
      end;
    until terminei;

    if npt=0 then
    begin
      nerro:=4;
      goto 10;
    end;

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=npt;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;


    file_ok:=true;
  10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);


    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Formato de Arquivo LogBook BIN Invalido.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;
    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;


//**************************************************************************
//*************************************************************************
//**************************************************************************
//*************************************************************************
//         Rotinas auxiliares para leitura dos arquivos da Alemanha
//**************************************************************************
//*************************************************************************

function TThreadCalculo.ler_linha_ASCII_De(var s1:string):boolean;
var ior,i1:integer;
    c1:char;
    cont1:boolean;
begin
  cont1:=false;
  s1:='';
  repeat
    blockread(fl1,c1,1);
    ior:=ioresult;
    if (ior<>0) or (c1=#10) then cont1:=true
    else
    begin
      if ord(c1)>20 then s1:=s1+c1;
    end;
  until cont1;

  for i1:=1 to length(s1) do s1[i1]:=Upcase(s1[i1]);

  ler_linha_ASCII_De:= (ior=0);
end;


//**************************************************************************
//*************************************************************************
//
function get_arr_values_data(n0:integer; s1:string; var arr0:single_arr128):boolean;
var i0,i1,i2,n1:integer;
    s2:string;
    r1:single;
begin
  n1:=0;
  for i1:=1 to 128 do arr0[i1]:=0;

  n1:=0;
  repeat

    i2:=0;
    for i1:=1 to length(s1) do
      if s1[i1]=' ' then inc(i2) else break;

    s2:='';
    for i1:=i2+1 to length(s1) do s2:=s2+s1[i1];
    s1:=s2;

    i2:=Pos(' ',s1);
    if i2=0 then i2:=length(s1) else dec(i2); // desconto o branco
    if (i2>0) then
    begin
      i0:=0;
      s2:='';
      for i1:=1 to i2 do s2:=s2+s1[i1];
      inc(n1);
      if Converte_string_real(s2,r1) then arr0[n1]:=r1;

      s2:='';
      for i1:=i2+1 to length(s1) do s2:=s2+s1[i1];
      s1:=s2;
    end;
  until (i2=0);
  get_arr_values_data:=(n0=n1);
end;
//**************************************************************************
//*************************************************************************
//

procedure TThreadCalculo.Converte_ASCII_De;
label 10,20;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  r1:single;
  dt_mn,dt_mx:array[1..128] of integer;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[1..128] of ptr_arr256;

  i1,i3:integer;
  nm1,s1:string;
  ipt,npt:integer;
  terminei:boolean;
  sr1,s00,s2:string;
  arr0:single_arr128;
  nArq,TotArq:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      nm1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Infile1:=nm1;
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor ASC-DE ('+s2+' de '+s00+'): '+s1;
    end
    else nm1:=Param0.infile1;

    new(hx);
    inicializar_header_file(2,hx);  //  por enquanto real

    nerro:=0;
    if not ler_cabecalho_ASCII_De(nm1,hx) then
    begin
      Param0.infile1:=nm1;
      tipo_acao:=4;
      dispose(hx);
      Synchronize(Sincronizar);
      goto 20;
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);

    if not retorno_sinc then
    begin
      dispose(hx);
      goto 20;
    end;

    new(dx);

    hx^.pt_frame:=1024;

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    // vou ler os dados
    if not seek_file(fl1,hx^.aux1,'',false) then
    begin
      nerro:=3;
      goto 10;
    end;


    ipt:=0;  npt:=0;
    terminei:=false;
    repeat

      if not ler_linha_ASCII_De(sr1) then
      begin
        nerro:=3;
        goto 10;
      end;

      if length(sr1)=0 then terminei:=true
      else
      begin
        if not get_arr_values_data(hx^.nc,sr1,arr0) then
        begin
          nerro:=1;
          goto 10;
        end;
        i3:=1;
        for i1:=1 to hx^.nc do
        begin
          inc(ipt);
          dx^[ipt]:=arr0[i1];

          md1[i1]:=md1[i1]+r1;
          if r1>mx1[i1] then mx1[i1]:=r1;
          if r1<mn1[i1] then mn1[i1]:=r1;
        end;
        inc(npt);

        if (ipt + hx^.nc)>32768 then
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            nerro:=2;
            goto 10;
          end;
          ipt:=0;
        end;
      end;

      porcento:=round(100*npt/hx^.np);
      if Terminated then
      begin
        nerro:=8;
        goto 10;
      end;

    until terminei or (npt=hx^.np);

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=npt;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;

    file_ok:=true;

10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Formato de Arquivo ASC Invalido.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
        8:tipo_acao:=10;  // nao faco nada, abortei
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;

//**************************************************************************
//*************************************************************************
//

procedure TThreadCalculo.Converte_ASCII_Sem_Header;
label 10,20;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok,bool1:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  dt0,dt1,r1:single;
  dt_mn,dt_mx:array[1..128] of integer;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[1..128] of ptr_arr256;

  i1,i3,i4:integer;
  nm1,s1:string;
  ipt,npt:integer;
  terminei:boolean;
  sr1,s00,s2:string;
  arr0:single_arr128;
  nArq,TotArq:integer;

  txt1:textFile;
  ior:integer;
  tentativa:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      nm1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Infile1:=nm1;
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor ASC ('+s2+' de '+s00+'): '+s1;
    end
    else nm1:=Param0.infile1;

    new(hx);
    inicializar_header_file(2,hx);  //  por enquanto real


    assignFile(txt1,Param0.infile1);
    reset(txt1);
    ior:=ioresult;

    if ior<>0 then
    begin
      dispose(hx);
      if ior=1100 then
      begin
        msg_aux1:='Erro Acessando Dados do Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Consistencia do Arquivo.';
      end
      else
      begin
        msg_aux1:='Erro Acessando Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Dados do Arquivo.';
      end;
      tipo_acao:=7;
      Synchronize(Sincronizar);
      goto 20;
    end;


    new(dx);
    file_ok:=false;



    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    ipt:=0;  npt:=0;
    terminei:=false;
    tentativa:=0;
    repeat
      readln(txt1,sr1);
      if ioresult<>0 then
      begin
        nerro:=3;
        goto 10;
      end;

      if length(sr1)=0 then terminei:=true
      else
      begin
        for i1:=1 to 128 do arr0[i1]:=0;

        i4:=0;
        bool1:=false;
        for i3:=1 to length(sr1) do
        begin
          if bool1 then
          begin
            if (sr1[i3]=' ') or (sr1[i3]=#9) or (sr1[i3]=';')then bool1:=false
            else s1:=s1+sr1[i3];

            if ((not bool1) or (i3=length(sr1))) then
            begin
              TiraEspacos(s1);
              if Converte_string_Real(s1,r1) then
              begin
                if (i4=1) then dt1:=r1 else arr0[i4-1]:=r1;
              end
              else
              begin
                if tentativa<2 then break
                else
                begin
                  nerro:=1;
                  goto 10;
                end;
              end;
            end;
          end
          else
          begin
            if sr1[i3]<>' ' then
            begin
              bool1:=true;
              inc(i4);
              s1:=sr1[i3];
            end;
          end;
        end;
        if (i4<2) then
        begin
          if (tentativa<2) then inc(tentativa)
          else
          begin
            nerro:=1;
            goto 10;
          end;
        end
        else
        begin
          if (npt=0) then begin hx^.nc:=i4-1; dt0:=dt1; end
          else
          begin
            if (npt=1) then
            begin
              dt0:=dt1-dt0;
              if dt0<1e-6 then
              begin
                nerro:=1;
                goto 10;
              end;

              // acertando o cabecalho

              hx^.descricao[1]:='Conversao de arquivo sem parametros';
              hx^.freq_amo:= round(10000*(1/dt0))/10000;
              hx^.dt:=1/hx^.freq_amo;
              hx^.df:=hx^.freq_amo/512;
              hx^.pt_frame:=1024;

              hx^.desc_can[1].nome:='Displacement';
              hx^.desc_can[1].unid:='mm';
            end;
          end;

          i3:=1;
          for i1:=1 to hx^.nc do
          begin
            inc(ipt);
            dx^[ipt]:=arr0[i1];

            md1[i1]:=md1[i1]+r1;
            if r1>mx1[i1] then mx1[i1]:=r1;
            if r1<mn1[i1] then mn1[i1]:=r1;
          end;
          inc(npt);

          if (ipt + hx^.nc)>32768 then
          begin
            if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
            begin
              nerro:=2;
              goto 10;
            end;
            ipt:=0;
          end;
        end;
      end;

//      porcento:=round(100*npt/hx^.np);
      if Terminated then
      begin
        nerro:=8;
        goto 10;
      end;

    until terminei or ((npt=hx^.np) and (npt>0));

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=npt;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;

    file_ok:=true;

10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Formato de Arquivo ASC Invalido.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
        8:tipo_acao:=10;  // nao faco nada, abortei
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;



//**************************************************************************
//*************************************************************************
//  opt1=0 - catman 3.0; opt1=1 - catman 3.1
//
procedure TThreadCalculo.Converte_CatMan(opt1:integer);
label 10,20;
type
  arrdbl256 = array[1..256] of double;
  ptr_arrdbl256 = ^arrdbl256;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok,bool1:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  r1:single;
  dt_mn,dt_mx:array[1..128] of integer;


  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[1..128] of ptr_arr256;
  arr_in:array[1..128] of ptr_arrdbl256;

  i1,i2,i3,i4:integer;
  nm1,nm2,s1:string;
  terminei:boolean;
  s0,sr1:string;
  r0:single;

  pos_ini,pos1,ior:integer;
  iblc,tblc,ipt,pt_blc,last_pt:integer;
  pn1:integer;
  s00,s2:string;
  nArq,TotArq:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000
  nerro:=1;


  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      nm1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Infile1:=nm1;
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor Catman ('+s2+' de '+s00+'): '+s1;
    end
    else nm1:=Param0.infile1;

    new(hx);
    inicializar_header_file(2,hx);  //  por enquanto real

    nerro:=1;
    case opt1 of
      0:bool1:= lerHeaderCatman_p(nm1,hx);
      1:bool1:=lerHeaderCatman(nm1,hx);
      3:bool1:=lerHeaderCatman_b(nm1,hx);
    end;

    if not bool1 then
    begin
      dispose(hx);
      tipo_acao:=4;
      Synchronize(Sincronizar);
      goto 20;
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);     // abro arquivo de leitura
    if not retorno_sinc then
    begin
      dispose(hx);
      goto 20;
    end;

    new(dx);
    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;

      new(arr_in[i1]);
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    nerro:=0;

    pos_ini:=hx^.aux1; // filepos(fl1);
    pn1:=    hx^.aux2; //filesize(fl1);

    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    // vou ler os dados

    tblc:= ((hx^.np-1) div 256)+1;
    last_pt := hx^.np - (tblc-1)*256;
    pt_blc:=256;
    ipt:=0;

    for i1:=1 to tblc do
    begin
      if (i1=tblc) then pt_blc:=last_pt-1;
      for i2:=1 to hx^.nc do
      begin
                     //  parc. inicial  -  parc. do canal
        pos1:= pos_ini + ((i2-1)*hx^.np*8) + (i1-1)*256*8;
        seek(fl1,pos1);                ior:=ioresult;
        if ior<>0 then
        begin
          nerro:=pos1;
          goto 10;
        end;

        blockread(fl1,arr_in[i2]^,(pt_blc*8));
        ior:=ioresult;
        if ior<>0 then
        begin
          seek(fl1,pos1);                ior:=ioresult;
          for i3:=1 to pt_blc do
          begin
            blockread(fl1,arr_in[i2]^[i3],8);
            ior:=ioresult;
            if ior<>0 then break;
          end;
          if (ior<>0) then
          begin
            if i3=1 then r1:=0 else r1:=arr_in[i2]^[i3];
            for i4:=i3 to pt_blc do arr_in[i2]^[i3]:=0;
          end;
        end;
      end;

      for i2:=1 to pt_blc do
      begin
        for i3:=1 to hx^.nc do
        begin
          r1:= arr_in[i3]^[i2];
          dx^[ipt+i3]:= r1;
          md1[i3]:=md1[i3]+r1;
          if r1>mx1[i3] then mx1[i3]:=r1;
          if r1<mn1[i3] then mn1[i3]:=r1;
        end;

        ipt:=ipt+hx^.nc;
        if (ipt+hx^.nc) > SIZE_BUFF then   // salvo buffer
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            nerro:=2;
            goto 10;
          end;
          ipt:=0;
        end;
      end;
    end;

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;


    file_ok:=true;
  10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    for i1:=1 to 128 do dispose(arr_in[i1]);

    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Erro na Leitura dos Dados do Arquivoo.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;
//**************************************************************************
//*************************************************************************
//  opt1=0 - catman 5003
//
procedure TThreadCalculo.Converte_CatMan2;
label 10,20;
type
  arrdbl256 = array[1..256] of double;
  ptr_arrdbl256 = ^arrdbl256;

var
  nerro:integer;
  dx:ptr_vetor_dados;
  cont1,file_ok,bool1:boolean;
  tp2:byte;

  mx1,mn1,md1:array[1..128] of double;
  r1:single;
  dt_mn,dt_mx:array[1..128] of integer;


  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;
  arr_aq:array[0..128] of ptr_arr256;
  arr_in:array[0..128] of ptr_arrdbl256;

  i1,i2,i3,i4:integer;
  nm1,nm2,s1:string;
  terminei:boolean;
  s0,sr1:string;
  r0:single;

  pos_ini,pos1,ior:integer;
  iblc,tblc,ipt,pt_blc,last_pt:integer;
  pn1:integer;
  s00,s2:string;
  nArq,TotArq:integer;

  auxp,np0:integer;

begin
  tp2:=1;  // indica o formato do arquivo a gravar. por enquanto so rpcpc 2000
  nerro:=1;


  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      nm1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Infile1:=nm1;
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor Catman ('+s2+' de '+s00+'): '+s1;
    end
    else nm1:=Param0.infile1;

    new(hx);
    inicializar_header_file(2,hx);  //  por enquanto real

    nerro:=1;
    if not lerHeaderCatman_p1(nm1,hx) then
    begin
      dispose(hx);
      tipo_acao:=4;
      Synchronize(Sincronizar);
      goto 20;
    end;

    tipo_acao:=0;      Synchronize(Sincronizar);     // abro arquivo de leitura
    if not retorno_sinc then
    begin
      dispose(hx);
      goto 20;
    end;

    new(dx);
    for i1:=0 to 128 do  new(arr_in[i1]);

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;

      
    end;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    nerro:=0;

    pos_ini:=hx^.aux1; // filepos(fl1);
    pn1:=    hx^.aux2; //filesize(fl1);

    cont1:=false;
    file_ok:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
      end;
    end;
    if not cont1 then goto 10;

    // vou ler os dados

    seek(fl1,pos_ini);                ior:=ioresult;
    np0:=0;
    while(not eof(fl1)) do
    begin
      for i2:=0 to hx^.nc do
      begin
        blockread(fl1,pt_blc,sizeof(pt_blc));
        ior:=ioresult;
        if ior<>0 then break;

        blockread(fl1,arr_in[i2]^,(pt_blc*8));
        ior:=ioresult;
        if ior<>0 then break;
      end;

      np0:=np0+pt_blc;

      for i2:=1 to pt_blc do
      begin
        for i3:=1 to hx^.nc do
        begin
          r1:= arr_in[i3]^[i2];
          dx^[ipt+i3]:= r1;
          md1[i3]:=md1[i3]+r1;
          if r1>mx1[i3] then mx1[i3]:=r1;
          if r1<mn1[i3] then mn1[i3]:=r1;
        end;

        ipt:=ipt+hx^.nc;
        if (ipt+hx^.nc) > SIZE_BUFF then   // salvo buffer
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            nerro:=2;
            goto 10;
          end;
          ipt:=0;
        end;
      end;
    end;

    if (ipt>0) then
    begin
      if tp2=1 then
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          nerro:=2;
          goto 10;
        end;
      end
      else
      begin
      end;
    end;

    { acertar o header }

    if not seek_file(flx,0,'',false)then
    begin
      nerro:=2;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=np0;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
        end;
      3:begin
        end;
    end;


    file_ok:=true;
  10:

    close_file(fl1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    for i1:=0 to 128 do dispose(arr_in[i1]);

    if nerro>0 then
    begin
      case nerro of
        1:begin
            msg_aux1:='Erro na Leitura dos Dados do Arquivoo.';
            msg_aux2:='Verificar Tipo de Dados do Arquivo.';
            tipo_acao:=7;
          end;
        2:tipo_acao:=5;
        3:tipo_acao:=4;
      end;
      Synchronize(Sincronizar);
    end;

    dispose(hx);
    dispose(dx);
    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;


//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.Converte_RSP_Nastran(var txt1:textFile; d1:ptr_vetor_dados):integer;
var
  i0,i1,np2,exp1,cn1:integer;
  tot_bl,pt_blc,np1,pos1:integer;
  aux1,kr1:single;
  auxs,auxs1:string;
  itempo:single;
  bool1:boolean;

begin
  Converte_Rsp_Nastran:=100;

  pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
  tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }

  np1:=0;
  np2:=0;
  kr1:=100/(h1^.nc*tot_bl);

  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$ Nome do arquivo Temporal :',Param0.infile1);    if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;

  for cn1:=1 to h1^.nc do
  begin
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    auxs:=h1^.desc_can[cn1].nome;
    writeln(txt1,'$ Nome do Canal:',auxs);                         if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    auxs:=h1^.desc_can[cn1].unid;
    writeln(txt1,'$ Unidade do Canal:',auxs);                      if ioresult<>0 then exit;
    str(h1^.np:9,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Numero Total de pontos do arquivo:',auxs);     if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    str(h1^.dt:15:8,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Intervalo de Tempo do Arquivo (seg):',auxs);   if ioresult<>0 then exit;
    str((h1^.dt*h1^.np):15:8,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Duracao Total do Arquivo (seg):',auxs);        if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;


    str(cn1:1,auxs);
    writeln(txt1,'TABLED1*',auxs:1,'                                                               *       ');
    if ioresult<>0 then exit;

    itempo:=0;
    bool1:=true;

    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then exit;

      pos1:=0;
      I1:=1;
      repeat

        if bool1 then
        begin
          write(txt1,'*       ');
          if ioresult<>0 then exit;
        end;

        itempo:=itempo+h1^.dt;

        calmax(itempo,aux1,exp1);
        str(aux1:10:8,auxs);
        str(exp1:2,auxs1);
        if auxs1[1]<>'-' then auxs1:='+'+auxs1;
        auxs:=auxs+auxs1;
        tiraespacos(auxs);
        auxs:=auxs+'                ';
        setlength(auxs,16);
        write(txt1,auxs:16);
        if ioresult<>0 then exit;

        calmax(d1^[pos1 + cn1],aux1,exp1);
        str(aux1:10:8,auxs);
        str(exp1:2,auxs1);
        if auxs1[1]<>'-' then auxs1:='+'+auxs1;
        auxs:=auxs+auxs1;
        tiraespacos(auxs);
        auxs:=auxs+'                ';
        setlength(auxs,16);
        write(txt1,auxs:16);
        if ioresult<>0 then exit;

        if not bool1 then
        begin
          writeln(txt1,'*       ');
          if ioresult<>0 then exit;
        end;

        bool1:=not bool1;

        pos1:=pos1+h1^.nc;
      until ((pos1+h1^.nc)>32768) or (np1>=h1^.np);

      writeln(txt1,'*       ENDT                                                                    ');
      if ioresult<>0 then exit;

      porcento:=round(((cn1-1)*tot_bl +i0)*kr1);

      if Terminated then exit;
    end;
  end;
  converte_rsp_Nastran:=0;
end;
//**************************************************************************
//*************************************************************************
//

function TThreadCalculo.Converte_RSP_Nastran2(var txt1:textFile; d1:ptr_vetor_dados):integer;
var
  i0,i1,np2,exp1,cn1:integer;
  tot_bl,pt_blc,np1,pos1:integer;
  aux1,kr1:single;
  auxs,auxs1,s1:string;
  itempo:single;
  bool1:boolean;
  n1,n2:integer;

begin
  Converte_Rsp_Nastran2:=100;

  pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
  tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }

  np1:=0;
  np2:=0;
  kr1:=100/(h1^.nc*tot_bl);

  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$ Nome do arquivo Temporal :',Param0.infile1);    if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;
  writeln(txt1,'$');                                              if ioresult<>0 then exit;

  for cn1:=1 to h1^.nc do
  begin
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    auxs:=h1^.desc_can[cn1].nome;
    writeln(txt1,'$ Nome do Canal:',auxs);                         if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    auxs:=h1^.desc_can[cn1].unid;
    writeln(txt1,'$ Unidade do Canal:',auxs);                      if ioresult<>0 then exit;
    str(h1^.np:9,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Numero Total de pontos do arquivo:',auxs);     if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    str(h1^.dt:15:8,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Intervalo de Tempo do Arquivo (seg):',auxs);   if ioresult<>0 then exit;
    str((h1^.dt*h1^.np):15:8,auxs);
    writeln(txt1,'$');                                             if ioresult<>0 then exit;
    writeln(txt1,'$ Duracao Total do Arquivo (seg):',auxs);        if ioresult<>0 then exit;
    writeln(txt1,'$');                                             if ioresult<>0 then exit;


    str(cn1:1,auxs);
    writeln(txt1,'TABLED1,',auxs:1,',,,,,,,,+C0');
    if ioresult<>0 then exit;

    itempo:=0;
    bool1:=true;
    n1:=0;
    n2:=0;

    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then exit;

      pos1:=0;
      I1:=1;
      repeat

        if (n2=0) then
        begin
          str(n1:8,s1); tiraespacos(s1);
          write(txt1,'+C'+s1+',');
          if ioresult<>0 then exit;
          inc(n1);
        end;

        itempo:=itempo+h1^.dt;

        calmax(itempo,aux1,exp1);
        str(aux1:10:3,auxs);
        str(exp1:2,auxs1);
        if auxs1[1]<>'-' then auxs1:='+'+auxs1;
        auxs:=auxs+auxs1+',';
        tiraespacos(auxs);
//        auxs:=auxs+'                ';
//        setlength(auxs,16);
        write(txt1,auxs);
        if ioresult<>0 then exit;

        inc(n2);
        
        calmax(d1^[pos1 + cn1],aux1,exp1);
        str(aux1:10:2,auxs);
        str(exp1:2,auxs1);
        if auxs1[1]<>'-' then auxs1:='+'+auxs1;
        auxs:=auxs+auxs1;
        tiraespacos(auxs);
        auxs:=auxs+',';
//        setlength(auxs,16);
        write(txt1,auxs);
        if ioresult<>0 then exit;

        inc(n2);
        if n2>7 then
        begin
          str(n1:8,s1); tiraespacos(s1);
          writeln(txt1,'+C'+s1);
          if ioresult<>0 then exit;
          n2:=0;

        end;

        pos1:=pos1+h1^.nc;
      until ((pos1+h1^.nc)>32768) or (np1>=h1^.np);

      if (n2=0) then
      begin
        str(n1:8,s1); tiraespacos(s1);
        write(txt1,'+C'+s1+',');
        if ioresult<>0 then exit;
        inc(n1);
      end;
      writeln(txt1,'ENDT');
      if ioresult<>0 then exit;

      porcento:=round(((cn1-1)*tot_bl +i0)*kr1);

      if Terminated then exit;
    end;
  end;
  converte_rsp_Nastran2:=0;
end;


//**************************************************************************
//*************************************************************************
//


//**************************************************************************
//*************************************************************************
//
procedure TThreadCalculo.Converte_ASCII;
label 10,20;
var
  i0,i1,i2,i3:integer;
  s0,s1:string;

  erro_leitura,erro_escrita,file_ok,cont1:boolean;
  dx:ptr_vetor_dados;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;

  arr_aq:array[1..128] of ptr_arr256;
  tp1,tp2:integer;

  mx1,mn1,md1:array[1..128] of double;
  dt_mn,dt_mx:array[1..128] of integer;

  txt1:textFile;
  ior:integer;
  ipt,tpt:integer;

  r1:single;
  np0,lp0:integer;
  auxr:single;
  s00,s2:string;
  nArq,TotArq:integer;
  ch_sep:char;

begin
  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      Param0.infile1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='Conversor ASCII ('+s2+' de '+s00+'): '+s1;
    end;


    new(hx);
    inicializar_header_file(2,hx);

    assignFile(txt1,Param0.infile1);
    reset(txt1);
    ior:=ioresult;

    if ior=0 then
      if not ler_cabecalho_ascii(txt1,hx,ch_sep) then
      begin
        ior:=1100;
        close(txt1);
        i1:=ioresult;
      end;

    if ior<>0 then
    begin
      dispose(hx);
      if ior=1100 then
      begin
        msg_aux1:='Erro Acessando Dados do Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Consistencia do Arquivo.';
      end
      else
      begin
        msg_aux1:='Erro Acessando Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Dados do Arquivo.';
      end;
      tipo_acao:=7;
      Synchronize(Sincronizar);
      goto 20;
    end;

    erro_leitura:=false;
    erro_escrita:=false;
    new(dx);
    file_ok:=false;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    cont1:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
        2:begin { gravar header aquisi }
            with hd_aq^do
            begin
              ident:='RPCAQ2';
              for i1:=1 to 5 do
              begin
                s1:=hx^.descricao[i1]; if length(s1)>50 then setlength(s1,50);
                file_desc[i1]:=s1;
              end;
              file_type:=10;
              npon:=hx^.np;
              nchn:=hx^.nc;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;

              for i1:=1 to nchn do
                with chn_desc[i1] do
                begin
                  s1:=hx^.desc_can[i1].nome; if length(s1)>20 then setlength(s1,20);  name:=s1; { channel descriptors }
                  s1:=hx^.desc_can[i1].unid; if length(s1)>10 then setlength(s1,10);  unid:=s1; { engineering units }
                  f_scale:=hx^.desc_can[i1].escala_v10; { full scale values }
                  stat:=hx^.desc_can[i1].stat;
                  cutoff:=0;
                  gain:=0;
                  type_chn:=1;
                  gage_cutoff:=0;
                  gage_gain:=0;
                  name1:='';
                  unid1:='';
                  dt_min:=0;
                  dt_max:=0;

                  ofse_ini:=0;
                  ofse_ad:=0;
                  gage_excit:=0;
                  gage_calib:=0;
                  extra[1]:=0;
                  extra[2]:=0;
                end;

              tot_pw:=0;
              rnf_tp:=0;
              tot_fr:=0;
              max_ampl:=0;
              max_real:=0;
              max_comp:=0;
              stat_w_size:=1;
              rnf_repet:=0;
              for i1:=1 to 75 do extra[i1]:=0;
            end;

            blockwrite(flx,hd_aq^,sizeof(hd_aq^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;

          end;
        3:begin { gravar header rpcpc }

            if hx^.nc>8 then hx^.nc:=8;

            with hd_rpc8^ do
            begin
              ident:='RPCPC1';
              if length(hx^.descricao[1])>80 then setlength(hx^.descricao[1],80);
              Titulo:=hx^.descricao[1];
              tipo:=10;
              np:=hx^.np;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;
              nc:=hx^.nc;

              for i1:=1 to nc do
              begin
                f_scale[i1]:=hx^.desc_can[i1].escala_v10; { full scale values }
                offset[i1]:=0;
                s1:=hx^.desc_can[i1].nome; if length(s1)>15 then setlength(s1,15);  nome[i1]:=s1; { channel descriptors }
                s1:=hx^.desc_can[i1].unid; if length(s1)>15 then setlength(s1,15);  unid[i1]:=s1; { engineering units }
                cutoff[i1]:=0;
                fil_gain[i1]:=0;
              end;
              for i1:=1 to 292 do extra1[i1]:=0; { unused data }
            end;

            { escrever o header }

            blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;

            if not seek_file(flx,sizeof(arr256),'',false) then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;
          end;
      end;
    end;


    fx_ok:=false;
    erro_leitura:=false;

    ipt:=0;

    if hx^.np>0 then  auxr:=100/hx^.np;
    lp0:=0;
    for i0:=1 to hx^.np do
    begin
      readln(txt1,s1);
      if ioresult<>0 then
      begin
        erro_leitura:=true;
        goto 10;
      end;

      // vou extrair os pontos

      i3:=1;
      for i1:=0 to hx^.nc do
      begin
        i2:=0;    s0:='';    cont1:=false;
        repeat
          if (i3>length(s1)) then cont1:=true
          else
          begin
            if (s1[i3]=ch_sep) or (s1[i3]=#0) then cont1:=true
            else
            begin
              inc(i2);
              s0:=s0+s1[i3];
            end;
            inc(i3);
          end;
        until cont1 or (i2>30) or (i3>700);
        if not cont1 then goto 10;
        if i1>0 then
        begin
          SetLength(s0,i2);   TiraEspacos(s0);   Converte_string_Real(s0,r1);

          if r1<mn1[i1] then
          begin
            mn1[i1]:=r1;
            dt_mn[i1]:=i0;
          end;
          if r1>mx1[i1] then
          begin
            mx1[i1]:=r1;
            dt_mx[i1]:=i0;
          end;

          if tp2=1 then
          begin
            inc(ipt);
            dx^[ipt]:=r1;  // rpcpc mi
          end
          else arr_aq[i1]^[ipt+1]:=r1;  // aquisi  e  rpc-pc

        end;
      end;

      if tp2=1 then // rpcpc mi
      begin
        if (ipt + hx^.nc)>32768 then
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            erro_escrita:=true;
            goto 10;
          end;
          ipt:=0;
        end;
      end
      else
      begin   // aquisi  e  rpc-pc
        inc(ipt);
        if ipt=256 then
        begin
          for i1:=1 to hx^.nc do
          begin
            blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
          end;
          ipt:=0;
        end;
      end;

      np0:=round((i0-1)*auxr);
      if np0<>lp0 then
      begin
        porcento:=np0;
        lp0:=np0;
        if Terminated then goto 10;
      end;
    end;

    if ipt>0 then
    begin
      if tp2=1 then // rpcpcMi
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          erro_escrita:=true;
          goto 10;
        end;
      end
      else
      begin   // aquisi  e  rpc-pc
        for i1:=1 to hx^.nc do
        begin
          blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      end;
    end;

    // acertar o header

    if not seek_file(flx,0,'',false)then
    begin
      erro_escrita:=true;
      goto 10;
    end;

    case tp2 of
      1:begin
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
          hd_aq^.head_statist:=1;
          for i1:=1 to hd_aq^.nchn do
            with hd_aq^.chn_desc[i1] do
            begin
              stat[1]:=mn1[i1];
              stat[2]:=mx1[i1];
              stat[3]:=md1[i1]/hd_aq^.npon;
              dt_min:=dt_mn[i1];
              dt_max:=dt_mx[i1];
            end;

          blockwrite(flx,hd_aq^,sizeof(hd_aq^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      3:begin    // nao preciso fazer nada
        end;
    end;
    file_ok:=true;

  10:

    close(txt1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    if erro_leitura or erro_escrita then
    begin
      if erro_leitura then tipo_acao:=4 else tipo_acao:=5;
      Synchronize(Sincronizar);  { mensagem de erro na leitura }
    end;

    dispose(hx);
    dispose(dx);

    case tp2 of
      2:begin { converter para aquisi }
          dispose(hd_aq);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
      3:begin
          dispose(hd_rpc8);
          for i1:=1 to 128 do dispose(arr_aq[i1]);
        end;
    end;
    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;

end;



//**************************************************************************
//*************************************************************************
//
procedure TThreadCalculo.Converte_ASCII_Instron;
label 10,20;
var
  i0,i1,i2,i3:integer;
  s0,s1:string;

  erro_leitura,erro_escrita,file_ok,cont1:boolean;
  dx:ptr_vetor_dados;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;

  arr_aq:array[1..128] of ptr_arr256;
  tp1,tp2:integer;

  pt1:single_arr128;
  mx1,mn1,md1:array[1..128] of double;
  dt_mn,dt_mx:array[1..128] of integer;

  txt1:textFile;
  ior:integer;
  ipt,tpt:integer;

  r1:single;
  np0,lp0:integer;
  auxr:single;
  s00,s2:string;
  nArq,TotArq:integer;

  nc1:integer;

begin
  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      Param0.infile1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      Descricao:='ASCII Instron ('+s2+' de '+s00+'): '+s1;
    end;

    new(hx);
    inicializar_header_file(2,hx);

    assignFile(txt1,Param0.infile1);
    reset(txt1);
    ior:=ioresult;

    if ior=0 then
      if not ler_cabecalho_ascii_Instron(txt1,hx) then
      begin
        ior:=1100;
        close(txt1);
        i1:=ioresult;
      end;

    if ior<>0 then
    begin
      dispose(hx);
      if ior=1100 then
      begin
        msg_aux1:='Erro Acessando Dados do Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Consistencia do Arquivo.';
      end
      else
      begin
        msg_aux1:='Erro Acessando Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Dados do Arquivo.';
      end;
      tipo_acao:=7;
      Synchronize(Sincronizar);
      goto 20;
    end;

    hx^.descricao:=param0.aux_descricao;
//    hx^.nc:=param0.tot_sel1;
    hx^.freq_amo:=param0.FreqAmost;
    hx^.dt:=1/hx^.freq_amo;
    hx^.df:=hx^.freq_amo/512;

    erro_leitura:=false;
    erro_escrita:=false;
    new(dx);
    file_ok:=false;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    cont1:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
        2:begin { gravar header aquisi }
            with hd_aq^do
            begin
              ident:='RPCAQ2';
              for i1:=1 to 5 do
              begin
                s1:=hx^.descricao[i1]; if length(s1)>50 then setlength(s1,50);
                file_desc[i1]:=s1;
              end;
              file_type:=10;
              npon:=hx^.np;
              nchn:=hx^.nc;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;

              for i1:=1 to nchn do
                with chn_desc[i1] do
                begin
                  s1:=hx^.desc_can[i1].nome; if length(s1)>20 then setlength(s1,20);  name:=s1; { channel descriptors }
                  s1:=hx^.desc_can[i1].unid; if length(s1)>10 then setlength(s1,10);  unid:=s1; { engineering units }
                  f_scale:=hx^.desc_can[i1].escala_v10; { full scale values }
                  stat:=hx^.desc_can[i1].stat;
                  cutoff:=0;
                  gain:=0;
                  type_chn:=1;
                  gage_cutoff:=0;
                  gage_gain:=0;
                  name1:='';
                  unid1:='';
                  dt_min:=0;
                  dt_max:=0;

                  ofse_ini:=0;
                  ofse_ad:=0;
                  gage_excit:=0;
                  gage_calib:=0;
                  extra[1]:=0;
                  extra[2]:=0;
                end;

              tot_pw:=0;
              rnf_tp:=0;
              tot_fr:=0;
              max_ampl:=0;
              max_real:=0;
              max_comp:=0;
              stat_w_size:=1;
              rnf_repet:=0;
              for i1:=1 to 75 do extra[i1]:=0;
            end;

            blockwrite(flx,hd_aq^,sizeof(hd_aq^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;

          end;
        3:begin { gravar header rpcpc }

            if hx^.nc>8 then hx^.nc:=8;

            with hd_rpc8^ do
            begin
              ident:='RPCPC1';
              if length(hx^.descricao[1])>80 then setlength(hx^.descricao[1],80);
              Titulo:=hx^.descricao[1];
              tipo:=10;
              np:=hx^.np;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;
              nc:=hx^.nc;

              for i1:=1 to nc do
              begin
                f_scale[i1]:=hx^.desc_can[i1].escala_v10; { full scale values }
                offset[i1]:=0;
                s1:=hx^.desc_can[i1].nome; if length(s1)>15 then setlength(s1,15);  nome[i1]:=s1; { channel descriptors }
                s1:=hx^.desc_can[i1].unid; if length(s1)>15 then setlength(s1,15);  unid[i1]:=s1; { engineering units }
                cutoff[i1]:=0;
                fil_gain[i1]:=0;
              end;
              for i1:=1 to 292 do extra1[i1]:=0; { unused data }
            end;

            { escrever o header }

            blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;

            if not seek_file(flx,sizeof(arr256),'',false) then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;
          end;
      end;
    end;

    auxr:=filesize(txt1);
    if auxr>0 then auxr:=100/auxr;
    lp0:=0;


    fx_ok:=false;
    erro_leitura:=false;

    ipt:=0;
    i0:=0;
    while( (not EOF(txt1)) and (not erro_leitura) and (not erro_escrita)) do
    begin
      readln(txt1,s1);
      if ioresult<>0 then
      begin
        erro_leitura:=true;
        goto 10;
      end;

      cont1:=false; nc1:=0; i1:=0;
      while (i1<length(s1)) and (not cont1) and (not erro_leitura) do
      begin
        s2:='';  i2:=0;
        while(i1<length(s1)) do
        begin
          inc(i1);
          if s1[i1]<>';' then s2:=s2+s1[i1]
          else
          begin
            i2:=i1-1;
            break;
          end;
        end;
        if length(s2)=0 then cont1:=true
        else
        begin
          if Converte_string_real(s2,r1) then
          begin
            inc(nc1);
            pt1[nc1]:=r1;
            if i2=0 then cont1:=true;  // ultimo campo sem ";"
          end
          else erro_leitura:=true;
        end;
      end;


      if nc1<>hx^.nc then erro_leitura:=true
      else
      begin
        inc(i0);
        for i1:=1 to nc1 do
        begin
          r1:=pt1[i1];
          if r1<mn1[i1] then
          begin
            mn1[i1]:=r1;
            dt_mn[i1]:=i0;
          end;
          if r1>mx1[i1] then
          begin
            mx1[i1]:=r1;
            dt_mx[i1]:=i0;
          end;

          if tp2=1 then
          begin
            inc(ipt);
            dx^[ipt]:=r1;  // rpcpc mi
          end
          else arr_aq[i1]^[ipt+1]:=r1;  // aquisi  e  rpc-pc
        end;

        if tp2=1 then // rpcpc mi
        begin
          if (ipt + hx^.nc)>32768 then
          begin
            if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            ipt:=0;
          end;
        end
        else
        begin   // aquisi  e  rpc-pc
          inc(ipt);
          if ipt=256 then
          begin
            for i1:=1 to hx^.nc do
            begin
              blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
              if ioresult<>0 then
              begin
                erro_escrita:=true;
                goto 10;
              end;
            end;
            ipt:=0;
          end;
        end;
      end;

      r1:= filepos(txt1);
      np0:=round(r1*auxr);
      if np0<>lp0 then
      begin
        porcento:=np0;
        lp0:=np0;
        if Terminated then goto 10;
      end;
    end;

    if ipt>0 then
    begin
      if tp2=1 then // rpcpcMi
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          erro_escrita:=true;
          goto 10;
        end;
      end
      else
      begin   // aquisi  e  rpc-pc
        for i1:=1 to hx^.nc do
        begin
          blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      end;
    end;

    // acertar o header

    if not seek_file(flx,0,'',false)then
    begin
      erro_escrita:=true;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=i0;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
            r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
            hx^.desc_can[i1].escala_v10:=r1;
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
          hd_aq^.npon:=(trunc((i0-1)/1024)+1)*1024;
          hd_aq^.head_statist:=1;
          for i1:=1 to hd_aq^.nchn do
            with hd_aq^.chn_desc[i1] do
            begin
              stat[1]:=mn1[i1];
              stat[2]:=mx1[i1];
              stat[3]:=md1[i1]/hd_aq^.npon;
              dt_min:=dt_mn[i1];
              dt_max:=dt_mx[i1];

              r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
              f_scale:=r1;
            end;

          blockwrite(flx,hd_aq^,sizeof(hd_aq^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      3:begin    // nao preciso fazer nada
          with hd_rpc8^ do
          begin
            np:=(trunc((i0-1)/1024) +1)*1024;
            for i1:=1 to nc do
            begin
              r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
              f_scale[i1]:=r1;
            end;
          end;
          blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));  // escrever o header
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
    end;
    file_ok:=true;

  10:

    close(txt1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    if erro_leitura or erro_escrita then
    begin
      if erro_leitura then tipo_acao:=4 else tipo_acao:=5;
      Synchronize(Sincronizar);  { mensagem de erro na leitura }
    end;

    dispose(hx);
    dispose(dx);

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;
end;

//**************************************************************************
//*************************************************************************
//
procedure TThreadCalculo.Converte_ASCII_TXT;
label 10,20;
var
  i0,i1,i2,i3:integer;
  s0,s1:string;

  erro_leitura,erro_escrita,file_ok,cont1:boolean;
  dx:ptr_vetor_dados;

  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;

  arr_aq:array[1..128] of ptr_arr256;
  tp1,tp2:integer;

  pt0,pt1:single_arr128;
  dt_ini:double;
  mx1,mn1,md1:array[1..128] of double;
  dt_mn,dt_mx:array[1..128] of integer;

  txt1:textFile;
  ior:integer;
  ipt,tpt:integer;

  r1:single;
  np0,lp0:integer;
  auxr:single;
  s00,s2:string;
  nArq,TotArq:integer;

  nc1:integer;

  ax1,ax2,ay1,ay2:double;
  bool1:boolean;
begin
  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;
  if (tp2=4) then begin tp1:=4; tp2:=1; end;  // ASCII IPEV a interpolar gero arq. de 100 Hz

  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  str(totArq:3,s00);
  for nArq:=1 to TotArq do
  begin
    if Param0.Total_Arquivos>0 then
    begin
      Param0.infile1:=Param0.arquivos_sel[nArq]; // ja vem com a extensao certa
      Param0.Outfile:=Param0.arquivos_Dest[nArq];
      if Param0.SobrepoeArq then Erase_File(Param0.OutFile);

      str(nArq:3,s2);
      s1:= Param0.infile1;
      Descricao:='ASCII 3 ('+s2+' de '+s00+'): '+s1;
    end;

    new(hx);
    inicializar_header_file(2,hx);

    assignFile(txt1,Param0.infile1);
    reset(txt1);
    ior:=ioresult;

    if ior=0 then
      if not ler_cabecalho_ascii_TXT(txt1,hx) then
      begin
        ior:=1100;
        close(txt1);
        i1:=ioresult;
      end;

    if ior<>0 then
    begin
      dispose(hx);
      if ior=1100 then
      begin
        msg_aux1:='Erro Acessando Dados do Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Consistencia do Arquivo.';
      end
      else
      begin
        msg_aux1:='Erro Acessando Arquivo ASC Selecionado.';
        msg_aux2:='Verificar Dados do Arquivo.';
      end;
      tipo_acao:=7;
      Synchronize(Sincronizar);
      goto 20;
    end;

    hx^.descricao:=param0.aux_descricao;
//    hx^.nc:=param0.tot_sel1;
//    hx^.freq_amo:=param0.FreqAmost;
    if (tp1=4) then hx^.freq_amo:=100; // ASCII IPEV a interpolar gero arq. de 100 Hz
    hx^.dt:=1/hx^.freq_amo;
    hx^.df:=hx^.freq_amo/512;

    erro_leitura:=false;
    erro_escrita:=false;
    new(dx);
    file_ok:=false;

    case tp2 of
      2:begin { converter para aquisi }
          new(hd_aq);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
      3:begin
          new(hd_rpc8);
          for i1:=1 to 128 do new(arr_aq[i1]);
        end;
    end;

    for i1:=1 to 128 do
    begin
      mn1[i1]:=1e30;
      mx1[i1]:=-1e30;
      md1[i1]:=0;
      dt_mn[i1]:=0;
      dt_mx[i1]:=0;
    end;

    cont1:=false;
    tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
    if fx_ok then
    begin
      case tp2 of
        1:begin  {gravar header rpcpc99 }
            tipo_acao:=3;         Synchronize(Sincronizar);         cont1:=retorno_sinc;
          end;
        2:begin { gravar header aquisi }
            with hd_aq^do
            begin
              ident:='RPCAQ2';
              for i1:=1 to 5 do
              begin
                s1:=hx^.descricao[i1]; if length(s1)>50 then setlength(s1,50);
                file_desc[i1]:=s1;
              end;
              file_type:=10;
              npon:=hx^.np;
              nchn:=hx^.nc;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;

              for i1:=1 to nchn do
                with chn_desc[i1] do
                begin
                  s1:=hx^.desc_can[i1].nome; if length(s1)>20 then setlength(s1,20);  name:=s1; { channel descriptors }
                  s1:=hx^.desc_can[i1].unid; if length(s1)>10 then setlength(s1,10);  unid:=s1; { engineering units }
                  f_scale:=hx^.desc_can[i1].escala_v10; { full scale values }
                  stat:=hx^.desc_can[i1].stat;
                  cutoff:=0;
                  gain:=0;
                  type_chn:=1;
                  gage_cutoff:=0;
                  gage_gain:=0;
                  name1:='';
                  unid1:='';
                  dt_min:=0;
                  dt_max:=0;

                  ofse_ini:=0;
                  ofse_ad:=0;
                  gage_excit:=0;
                  gage_calib:=0;
                  extra[1]:=0;
                  extra[2]:=0;
                end;

              tot_pw:=0;
              rnf_tp:=0;
              tot_fr:=0;
              max_ampl:=0;
              max_real:=0;
              max_comp:=0;
              stat_w_size:=1;
              rnf_repet:=0;
              for i1:=1 to 75 do extra[i1]:=0;
            end;

            blockwrite(flx,hd_aq^,sizeof(hd_aq^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;

          end;
        3:begin { gravar header rpcpc }

            if hx^.nc>8 then hx^.nc:=8;

            with hd_rpc8^ do
            begin
              ident:='RPCPC1';
              if length(hx^.descricao[1])>80 then setlength(hx^.descricao[1],80);
              Titulo:=hx^.descricao[1];
              tipo:=10;
              np:=hx^.np;
              dt:=hx^.dt;
              df:=hx^.df;
              nyq:=hx^.freq_amo/2;
              nc:=hx^.nc;

              for i1:=1 to nc do
              begin
                f_scale[i1]:=hx^.desc_can[i1].escala_v10; { full scale values }
                offset[i1]:=0;
                s1:=hx^.desc_can[i1].nome; if length(s1)>15 then setlength(s1,15);  nome[i1]:=s1; { channel descriptors }
                s1:=hx^.desc_can[i1].unid; if length(s1)>15 then setlength(s1,15);  unid[i1]:=s1; { engineering units }
                cutoff[i1]:=0;
                fil_gain[i1]:=0;
              end;
              for i1:=1 to 292 do extra1[i1]:=0; { unused data }
            end;

            { escrever o header }

            blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));
            if ioresult<>0 then
            begin
              erro_escrita:=true;
              goto 10;
            end;

            if not seek_file(flx,sizeof(arr256),'',false) then
            begin
              erro_escrita:=true;
              goto 10;
            end;
            cont1:=true;
          end;
      end;
    end;

    auxr:=filesize(txt1);
    if auxr>0 then auxr:=100/auxr;
    lp0:=0;


    fx_ok:=false;
    erro_leitura:=false;

    ipt:=0;
    i0:=0;
    fillchar(pt0,sizeof(pt0),0);
    while( (not EOF(txt1)) and (not erro_leitura) and (not erro_escrita)) do
    begin
      readln(txt1,s1);
      if (ioresult<>0) or (length(s1)<27) then
      begin
        erro_leitura:=true;
        goto 10;
      end;

//      s2:=s1;  s1:='';
//      for i1:=27 to length(s2) do s1:=s1+s2[i1];
// calculo os parametros do header em funcao do dt dos pontos   FORMATO XXXXX
//       000001 00:00:00.000   96,185   97,693     22,34   2862   39,9
//       000002 00:00:00.020   96,100   97,662     22,36   2860   39,9

      cont1:=false; nc1:=1; i1:=0;
      while (i1<length(s1)) and (not cont1) and (not erro_leitura) do
      begin
        s2:='';  i2:=0;
        while(i1<length(s1)) do
        begin
          inc(i1);
          if (s1[i1]<>';') and (s1[i1]<>#9) then s2:=s2+s1[i1]
          else
          begin
            if length(s2)>0 then
            begin
              i2:=i1-1;
              break;
            end;
          end;
        end;
        if length(s2)=0 then cont1:=true
        else
        begin
            if Converte_string_real(s2,r1) then
            begin
              pt1[nc1]:=r1;
              if i2=0 then cont1:=true;
            end
            else erro_leitura:=true;
          inc(nc1)
        end;
      end;

      if (nc1-1)<>hx^.nc then erro_leitura:=true
      else
      begin
        if (i0=0) then dt_ini:=pt1[1];
        bool1:=true;

        if (tp1=4) and (i0>0) then
        begin
          if (abs(pt1[1]-pt0[1])<1e-4) or (pt1[1]<(dt_ini+i0*hx^.dt))then bool1:=false;
        end;

        while bool1 do // (pt1[1]>(i0*hx^.dt)do
        begin
          if (tp1=4) then
          begin
            if (i0>0) and (abs(pt1[1]-pt0[1])>1e-4) then ay1:=(dt_ini+i0*hx^.dt-pt0[1])/(pt1[1]-pt0[1])
            else ay1:=0;
          end;

          for i1:=1 to nc1-1 do
          begin
            r1:=pt1[i1];
            if (tp1=4) then
            begin
              if (i1=1) then r1:=i0*hx^.dt
              else
                if (i0>0) then r1:=(pt1[i1]-pt0[i1])*ay1+pt0[i1];
            end;

            if r1<mn1[i1] then
            begin
              mn1[i1]:=r1;
              dt_mn[i1]:=i0;
            end;
            if r1>mx1[i1] then
            begin
              mx1[i1]:=r1;
              dt_mx[i1]:=i0;
            end;

            if tp2=1 then
            begin
              inc(ipt);
              dx^[ipt]:=r1;  // rpcpc mi
            end
            else arr_aq[i1]^[ipt+1]:=r1;  // aquisi  e  rpc-pc
          end;

          if tp2=1 then // rpcpc mi
          begin
            if (ipt + hx^.nc)>32768 then
            begin
              if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
              begin
                erro_escrita:=true;
                goto 10;
              end;
              ipt:=0;
            end;
          end
          else
          begin   // aquisi  e  rpc-pc
            inc(ipt);
            if ipt=256 then
            begin
              for i1:=1 to hx^.nc do
              begin
                blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
                if ioresult<>0 then
                begin
                  erro_escrita:=true;
                  goto 10;
                end;
              end;
              ipt:=0;
            end;
          end;
          inc(i0);
          if (tp1<>4) or (i0=1) then bool1:=false  // aborto se não estou interpolando
          else
          begin
            if (abs(pt1[1]-pt0[1])<1e-4) or (pt1[1]<(dt_ini+i0*hx^.dt))then
            begin
              bool1:=false;
            end;
          end;
        end;

        pt0:=pt1;
      end;

      r1:= filepos(txt1);
      np0:=round(r1*auxr);
      if np0<>lp0 then
      begin
        porcento:=np0;
        lp0:=np0;
        if Terminated then goto 10;
      end;
    end;     // fim do arquivo

    if ipt>0 then
    begin
      if tp2=1 then // rpcpcMi
      begin
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          erro_escrita:=true;
          goto 10;
        end;
      end
      else
      begin   // aquisi  e  rpc-pc
        for i1:=1 to hx^.nc do
        begin
          blockwrite(flx,arr_aq[i1]^,sizeof(arr_aq[i1]^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      end;
    end;

    // acertar o header

    if not seek_file(flx,0,'',false)then
    begin
      erro_escrita:=true;
      goto 10;
    end;

    case tp2 of
      1:begin
          hx^.np:=i0;
          for i1:=1 to hx^.nc do
          begin
            hx^.desc_can[i1].stat[1]:=mn1[i1];
            hx^.desc_can[i1].stat[2]:=mx1[i1];
            hx^.desc_can[i1].stat[3]:=md1[i1]/hx^.np;
            hx^.desc_can[i1].dt_min:=dt_mn[i1];
            hx^.desc_can[i1].dt_max:=dt_mx[i1];
            r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
            hx^.desc_can[i1].escala_v10:=r1;
          end;
          tipo_acao:=3;         Synchronize(Sincronizar);
          if not retorno_sinc then goto 10;
        end;
      2:begin
          hd_aq^.npon:=(trunc((i0-1)/1024)+1)*1024;
          hd_aq^.head_statist:=1;
          for i1:=1 to hd_aq^.nchn do
            with hd_aq^.chn_desc[i1] do
            begin
              stat[1]:=mn1[i1];
              stat[2]:=mx1[i1];
              stat[3]:=md1[i1]/hd_aq^.npon;
              dt_min:=dt_mn[i1];
              dt_max:=dt_mx[i1];

              r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
              f_scale:=r1;
            end;

          blockwrite(flx,hd_aq^,sizeof(hd_aq^));
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
      3:begin    // nao preciso fazer nada
          with hd_rpc8^ do
          begin
            np:=(trunc((i0-1)/1024) +1)*1024;
            for i1:=1 to nc do
            begin
              r1:=abs(mn1[i1]); if abs(mx1[i1])>r1 then r1:=abs(mx1[i1]);
              f_scale[i1]:=r1;
            end;
          end;
          blockwrite(flx,hd_rpc8^,sizeof(hd_rpc8^));  // escrever o header
          if ioresult<>0 then
          begin
            erro_escrita:=true;
            goto 10;
          end;
        end;
    end;
    file_ok:=true;

  10:

    close(txt1);
    if fx_ok then close_file(flx);
    if not file_ok then erase_file(Param0.outfile);

    if erro_leitura or erro_escrita then
    begin
      if erro_leitura then tipo_acao:=4 else tipo_acao:=5;
      Synchronize(Sincronizar);  { mensagem de erro na leitura }
    end;

    dispose(hx);
    dispose(dx);

    porcento:=round((nArq-1)*100/TotArq);
20:
    if Terminated then break;
  end;

end;



//**************************************************************************
//*************************************************************************
//

procedure TThreadCalculo.Nastran_RSP;
Label 10;
var
  ior,i1:integer;
  txt1:TextFile;
  erro_leitura,erro_escrita,file_ok:boolean;

  dx:ptr_vetor_dados;
  hd_rpc8:ptr_head_rpc8;
  hd_aq:ptr_head_aquisi;

  arr_aq:array[1..128] of ptr_arr256;
  tp1,tp2:integer;

  mx1,mn1,md1:array[1..128] of double;
  dt_mn,dt_mx:array[1..128] of integer;

  sv_name:string;



begin
  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_Calculo-8000) - tp1*100;

  new(hx);
  inicializar_header_file(2,hx);

  assignFile(txt1,Param0.infile1);
  reset(txt1);
  ior:=ioresult;

  if ior<>0 then
  begin
    dispose(hx);
    msg_aux1:='Erro Acessando Arquivo ASC Selecionado.';
    msg_aux2:='Verificar Dados do Arquivo.';
    tipo_acao:=7;
    Synchronize(Sincronizar);
    exit;
  end;

  erro_leitura:=false;
  erro_escrita:=false;
  new(dx);
  file_ok:=false;

  case tp2 of
    2:begin { converter para aquisi }
        new(hd_aq);
        for i1:=1 to 128 do new(arr_aq[i1]);
      end;
    3:begin
        new(hd_rpc8);
        for i1:=1 to 128 do new(arr_aq[i1]);
      end;
  end;

  for i1:=1 to 128 do
  begin
    mn1[i1]:=1e30;
    mx1[i1]:=-1e30;
    md1[i1]:=0;
    dt_mn[i1]:=0;
    dt_mx[i1]:=0;
  end;


//******** leitura dos dados do arquivo ASC e geracao de arquivo provisorio

  sv_name:=param0.outfile;
  i1:=length(param0.outfile);
  param0.outfile[i1-1]:='0';

(*
  cont1:=false;
  tipo_acao:=2;                 Synchronize(Sincronizar);         fx_ok:=retorno_sinc;
  if fx_ok then
  begin


  end;


*)





10:

  close(txt1);




  dispose(dx);
  dispose(hx);

  case tp2 of
    2:begin { converter para aquisi }
        dispose(hd_aq);
        for i1:=1 to 128 do dispose(arr_aq[i1]);
      end;
    3:begin
        dispose(hd_rpc8);
        for i1:=1 to 128 do dispose(arr_aq[i1]);
      end;
  end;
end;

























(*
label 10;
var
  nc1:integer;
  fl1:text;
  ior:integer;
  regh:head;
  reg1:^data;
  file1,file2:file;
  pt1:integer;
  i0:integer;
  mean1:array[1..32] of extended;

  i3:longint;

  cont0:boolean;
  act_ch:byte;
  actl:longint;
  tot_pt:longint;

  s0:string[82];
  s1,s2,dir1:workstring;

  ch_open:boolean;
  is_time,first:boolean;
  dt1,r1:single;
  nbl,pos1,auxl:longint;

  w1:window;

  function get_real1(st1:workstring):single;
  var
    i1,i2:byte;
    r2:single;

  begin
    i1:=pos('+',s1);
    if (i1=1) then
    begin
      s1[1]:=' ';  i1:=pos('+',s1);  s1[1]:='+';
    end;

    if (i1=0) then
    begin
      i1:=pos('-',s1);
      if (i1=1) then
      begin
        s1[1]:=' '; i1:=pos('-',s1); s1[1]:='-';
      end;
    end;

    if i1<>0 then  { nao tenho expoente }
    begin
      for i2:=16 downto i1 do
        s1[i2+1]:=s1[i2];
      s1[i1]:='E'; s1[0]:=#17;
    end;
    tira_espaco(s1);
    strkbd:=s1;
    convsr(r2);
    get_real1:=r2;
  end;

begin
  if dir_escrita='' then dir1:=dir_leitura else dir1:=dir_escrita;
  nm1:=nm1+'.NST';
  nm2:=nm2+'.RSP';

  assign (fl1,dir1+nm1);
  reset(fl1);
  ior:=ioresult;
  if ior<>0 then
  begin
    error(ior,nm1);
    exit;
  end;

  if not rewrite_file(file1,nm2) then
  begin
    close(fl1);
    ior:=ioresult;
    exit;
  end;

  erase_file(dir1,'CONV_NA.001');
  if not rewrite_file(file2,'CONV_NA.001') then
  begin
    close(fl1);
    ior:=ioresult;
    close_file(file1);
    erase_file(dir1,nm2);
    exit;
  end;


  cont0:=false;
  new(reg1);

  init_time_header(regh);
  for i0:=1 to 32 do mean1[i0]:=0;

  w1.init(25*xsize,7*ysize,50*xsize,6*ysize,mn_back,egablack,
             mn_h_bk,mn_h_fr,mn_round,mn_shadow,'Conversao de Arq.: Nastran -> Aquisi');
  w1.draw;

  wrstr(2,2,'Por Favor, Aguarde!');
  wrstr(2,3,'Lendo Arquivo Nastran: "'+nm1+'"');
  wrstr(2,4,'Acessando Linha         do Arquivo.');

  if not h_access(false,file1,@regh,nm2) then goto 10;

  act_ch:=0;
  ch_open:=false;
  actl:=0;
  pt1:=1;
  tot_pt:=0;
  first:=true;
  i3:=0;
  while not eof(fl1) do
  begin
    readln(fl1,s0);
    ior:=ioresult;
    if ior<>0 then
    begin
      error(ior,nm1);
      goto 10;
    end;
    inc(actl);
    inc(i3);
    if (i3=100) then
    begin
      wrlint(18,4,7,actl);
      i3:=0;
    end;

    strmove(@s1[1],@s0[1],8); for i0:=1 to 8 do s1[i0]:=upcase(s1[i0]);
    s1[0]:=#8;
    if (s1[1]='*') then
    begin
      if ch_open then
      begin
        strmove(@s1[1],@s0[9],16);     s1[0]:=#16;
        if (s1='ENDT            ') then
        begin
          ch_open:=false;
          if (pt1>1) then
          begin
            for i0:=pt1 to 256 do reg1^[i0]:=0;
            blockwrite(file2,reg1^,sizeof(reg1^));
            ior:=ioresult;
            if ior<>0 then
            begin
              error(ior,nm1);
              goto 10;
            end;
            tot_pt:=tot_pt+(256-pt1);
            pt1:=1;
          end;
        end
        else
        begin { dado }

         { acertar ------ tenho dois dados por linha }
          for i0:=1 to 4 do
          begin
            if is_time then
            begin
              if first then    { vou determinar o dt }
              begin
                if tot_pt=1 then
                begin
                  with regh.chn_desc[act_ch].stat do
                  begin
                    maximum:=r1;
                    minimum:=r1;
                  end;
                  r1:=get_real1(s1);
                  dt1:=r1-dt1;
                  first:=false;
                end
                else
                  dt1:=get_real1(s1);
              end;
            end
            else
            begin
              inc(tot_pt);
              r1:=get_real1(s1);
              reg1^[pt1]:=r1;
              inc(pt1);
              if (pt1>256) then
              begin
                blockwrite(file2,reg1^,sizeof(reg1^));
                ior:=ioresult;
                if ior<>0 then
                begin
                  error(ior,nm1);
                  goto 10;
                end;
                pt1:=1;
              end;
              mean1[act_ch]:=mean1[act_ch]+r1;
              if regh.chn_desc[act_ch].stat.maximum<r1 then regh.chn_desc[act_ch].stat.maximum:=r1;
              if regh.chn_desc[act_ch].stat.minimum>r1 then regh.chn_desc[act_ch].stat.minimum:=r1;
            end;
            is_time:=not is_time;
            strmove(@s1[1],@s0[9+16*i0],16);     s1[0]:=#16;
          end;
        end;
      end
      else
      begin
        str(actl:8,s1);
        error(1000,'Dado Fora de Sequencia na Linha '+s1+'!');
        goto 10;
      end;
    end
    else
      if (s1[1]<>'$') then  { nao e dado nem comentario }
      begin
        if s1='TABLED1*' then  { inicio de nova tabela de dados }
        begin
          if ch_open then
          begin
            str(actl:8,s1);
            error(1000,'Tabela Invalida na Linha '+s1+'!');
            goto 10;
          end
          else
          begin
            inc(act_ch);
            ch_open:=true;
            is_time:=true;
            pt1:=1;
            tot_pt:=0;
          end;
        end
        else
        begin   { erro - comando invalido }
          str(actl:8,s1);
          error(1000,'Comando Invalido na Linha '+s1+'!');
          goto 10;
        end;
      end;
  end;

  if ch_open then
  begin
    error(1000,'Tabela Invalida. Canal nao Fechado!');
    goto 10;
  end;
  with regh do
  begin
    file_desc[1]:='Arquivo lido do Nastran';
    file_desc[2]:='Os nomes, as unidades e os fundos de escala';
    file_desc[3]:='deverao ser acertados .';
    nchn:=act_ch;
    npon:=tot_pt;
    file_type:=10;
    dt:=dt1;
    df:=1/(2*dt);
    nyq:=df*n_pt_frame[conf_system^.pt_frame];

    for i0:=1 to nchn do
    begin
      mean1[i0]:=mean1[i0]/npon;
      chn_desc[i0].stat.mean:=mean1[i0];
    end;

  end;
  if not h_access(false,file1,@regh,nm2) then goto 10;


  nbl:=round(tot_pt/256);
  auxl:=sizeof(reg1^);

  wrstr(2,3,'                                       ');
  wrstr(2,4,'                                       ');
  wrstr(2,3,'Preparando Arq Aquisi: "'+nm2+'"');
  wrstr(2,4,'Escrevendo Bloco        de       .');
  wrlint(29,4,6,nbl);

  for i3:=0 to nbl-1 do
  begin
    wrlint(19,4,6,i3);
    for i0:=0 to act_ch-1 do
    begin
      pos1:=(i0*nbl+i3)*auxl;
      if not seek_file(file2,pos1) then
      begin
        error(6,'Arquivo Provisorio');
        goto 10;
      end;
      blockread(file2,reg1^,sizeof(reg1^));
      ior:=ioresult;
      if ior<>0 then
      begin
        error(ior,nm1);
        goto 10;
      end;
      if not data_write(1,-1,file1,reg1,nm2) then goto 10;
    end;
  end;



  cont0:=true;
10:

  w1.restore;
  close_file(file1);
  if not cont0 then erase_file(dir1,nm2);
  close_file(file2);
  erase_file(dir1,'CONV_NA.001');
  dispose(reg1);

  close(fl1);   ior:=ioresult;
end;


*)
