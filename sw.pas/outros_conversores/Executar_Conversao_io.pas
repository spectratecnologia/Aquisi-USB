unit Executar_Conversao_io;

interface

uses structure;

function gravar_header_bin(var flx:file; h1:ptr_file_head; Param0:type_param_calculo):boolean;
function gravar_header_text_rsp(var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
function gravar_header_text_RNF_RangeP(Is_rnf:boolean;var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
function gravar_header_text_TL_LC_RangeP(opt1:byte; var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
function gravar_header_text_ASD(tp_asd:byte; var txt1:text; h1:ptr_file_head; rms1:single_arr128; Param0:type_param_calculo):boolean;




function ler_cabecalho_iotech_ASC(nm1:string; regh:ptr_file_head):boolean;
function ler_cabecalho_ASCII_De  (fn1:string; regh:ptr_file_head):boolean;
function ler_cabecalho_ascii     (var fl1:textFile; regh:ptr_file_head; var ch_sep:char):boolean;
function ler_cabecalho_ascii_Instron(var fl1:textFile; regh:ptr_file_head):boolean;
function ler_cabecalho_ascii_TXT(tp1:integer; var fl1:textFile; regh:ptr_file_head):boolean;

function LerHeaderIotech (fn1:string; regh:ptr_file_head):boolean;
function LerDadosIotech  (var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;

function LerHeaderCatMan(fn1:string; regh:ptr_file_head):boolean;

function LerHeaderCatMan_p(fn1:string; regh:ptr_file_head):boolean;
function LerHeaderCatMan_p1(fn1:string; regh:ptr_file_head):boolean;
function LerHeaderCatMan_b(fn1:string; regh:ptr_file_head):boolean;

function LerHeaderRPCIII(var fl1:file; hx:ptr_file_head):byte;

function LerHeaderKyowa(nm1:string; regh:ptr_file_head):boolean;
function LerDadosKyowa (var fl1:file; pos1,size1:integer; data1:ptr_vetor_byte):boolean;



function LerHeaderPadrao(nm1:string; regh:ptr_file_head):boolean;
function EscreverHeaderPadrao(var fl1:file; nm1:string; regh:ptr_file_head) :boolean;
function LerDadosPadrao(var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;



function LerHeaderDiadem(fn1:string; var com_implicit:boolean; regh:ptr_file_head):boolean;
function EscreverHeaderDiadem(fn1:string; regh:ptr_file_head):boolean;
function LerDadosDiadem(var fl1:file; blc1,pt_blc,size1:integer; regh:ptr_file_head; data1:ptr_vetor_dados; com_implicit:boolean):boolean;


implementation

uses rotinas_uteis,file_io,dialogos_uteis,SysUtils;

{Const

  ConversaoOrigem : array[0..11] of string[7] =
    ('Spectra','RPCIII' ,'Nastran','ASCII' ,
     'Diadem' ,'Padrão' ,'IoTech' ,'CatMan',
     'Kyowa'  ,'ASC VW' ,'Log ASC','LOG BIN');  }


{  ConversaoDestino : array[0..13] of string[15] =
    ('AQuisi/RPCPC Mi',
     'Aquisi 32 (DOS)',
     'RPC-PC'         ,
     'RPCIII'         ,
     'Nastran'        ,
     'ASC II'         ,
     'Diadem'         ,
     'Padrão'         ,
     'Rainf Pico-Vale',
     'Rainf Ampl-Med.',
     'ASC Range Pair' ,
     'ASC Tempo Nivel',
     'ASC Cruz. Nivel',
     'ASC AutoEspectr');

                               }


{ nao devo em hipotese nenhuma dar mensagem de erro }

function gravar_rpciii_reg(var flx:file; s1,s2:string):boolean;
var arr_ch:array[1..128] of Byte; // char;
    i1:integer;
begin
  for i1:=1 to 128 do arr_ch[i1]:=0; //#0;
  if length(s1)>31 then setlength(s1,31);
  if length(s2)>95 then setlength(s1,95);

  for i1:=1 to length(s1) do arr_ch[i1]   :=Ord(s1[i1]);
  for i1:=1 to length(s2) do arr_ch[i1+32]:=Ord(s2[i1]);

  blockwrite(flx,arr_ch,sizeof(arr_ch));

  gravar_rpciii_reg:= (ioresult=0);

end;


function gravar_header_bin(var flx:file; h1:ptr_file_head; Param0:type_param_calculo):boolean;
var
  i1,n1,n2,tp1,tp2:integer;
  bool1:boolean;

  hd_aq:ptr_head_aquisi;
  hd_rpc:ptr_head_rpc8;
  s1,s2,s3:string;
  r1:single;


begin
  gravar_header_bin:=false;

  tp1:=(Param0.tipo_calculo-8000) div 100;
  tp2:=(Param0.tipo_calculo-8000) - tp1*100;
  bool1:=false;

  if (tp2=1) then { RPC III }
  begin
    n1:=h1^.nc; n1:=5*n1 + 12;  str(n1:3,s3);  TiraEspacos(s3);  { numero de paametros do header }

    n1:=h1^.nc; n1:=((5*n1 - 1) div 4) + 1 + 3;                 { numero de blocos do header }

    s1:='FORMAT';             s2:='BINARY';                          if not gravar_rpciii_reg(flx,s1,s2) then exit;
    s1:='NUM_HEADER_BLOCKS';  str(n1:3,s2); TiraEspacos(s2);         if not gravar_rpciii_reg(flx,s1,s2) then exit;
    s1:='NUM_PARAMS';                                                if not gravar_rpciii_reg(flx,s1,s3) then exit;
    s1:='FILE_TYPE';          s2:='TIME_HISTORY';                    if not gravar_rpciii_reg(flx,s1,s2) then exit;
    s1:='TIME_TYPE';          s2:='RESPONSE';                        if not gravar_rpciii_reg(flx,s1,s2) then exit;
    s1:='DELTA_T';            str(h1^.dt:14:7,s2); tiraEspacos(s2);  if not gravar_rpciii_reg(flx,s1,s2) then exit;

    n2:=h1^.pt_frame;
    if n2=0 then n2:=1;       if n2>4 then n2:=1;                    n2:=pt_calc_freq[n2];
    s1:='PTS_PER_FRAME';      str(n2:4,s2); TiraEspacos(s2);         if not gravar_rpciii_reg(flx,s1,s2) then exit;
    s1:='CHANNELS';           str(h1^.nc:3,s2); tiraEspacos(s2);     if not gravar_rpciii_reg(flx,s1,s2) then exit;

    if n2<2048 then n1:=2048 else n1:=n2;
    s1:='PTS_PER_GROUP';      str(n1:6,s2); TiraEspacos(s2);         if not gravar_rpciii_reg(flx,s1,s2) then exit;

//    s1:='BYPASS_FILTER';      s2:='0';                               if not gravar_rpciii_reg(flx,s1,s2) then exit;
//    s1:='HALF_FRAMES';        s2:='0';                           if not gravar_rpciii_reg(flx,s1,s2) then exit;

    s1:='REPEATS';            str(h1^.nrepet:2,s2); TiraEspacos(s2); if not gravar_rpciii_reg(flx,s1,s2) then exit;
    n1:=(h1^.np+1) div n2;
    s1:='FRAMES';             str(n1:6,s2); TiraEspacos(s2);         if not gravar_rpciii_reg(flx,s1,s2) then exit;


    s1:='INT_FULL_SCALE';     s2:='32767';                           if not gravar_rpciii_reg(flx,s1,s2) then exit;

    for i1:=1 to h1^.nc do
    begin
      str(i1:3,s3);  TiraEspacos(s3);

      s1:='DESC.CHAN_'+s3;   s2:=h1^.desc_can[i1].nome;                 if not gravar_rpciii_reg(flx,s1,s2) then exit;

      s1:='UNITS.CHAN_'+s3;   s2:=h1^.desc_can[i1].unid;                 if not gravar_rpciii_reg(flx,s1,s2) then exit;

      if abs(h1^.desc_can[i1].stat[1])>(h1^.desc_can[i1].stat[2]) then r1:=abs(h1^.desc_can[i1].stat[1])
      else r1:=abs(h1^.desc_can[i1].stat[2]);
      if r1>h1^.desc_can[i1].escala_v10 then h1^.desc_can[i1].escala_v10:=r1;

      s1:='SCALE.CHAN_'+s3;   str((h1^.desc_can[i1].escala_v10/32767):14:8,s2);
      TiraEspacos(s2);    if not gravar_rpciii_reg(flx,s1,s2) then exit;

      s1:='UPPER_LIMIT.CHAN_'+s3;   str(h1^.desc_can[i1].stat[2]:14:8,s2);
      TiraEspacos(s2);    if not gravar_rpciii_reg(flx,s1,s2) then exit;

      s1:='LOWER_LIMIT.CHAN_'+s3;   str(h1^.desc_can[i1].stat[1]:14:8,s2);
      TiraEspacos(s2);    if not gravar_rpciii_reg(flx,s1,s2) then exit;
    end;

    n1:=h1^.nc; n1:=n1*5; n1:= n1 mod 4;
    if n1>0 then
    begin
      s1:=''; s2:='';
      for i1:=n1 to 3 do
        if not gravar_rpciii_reg(flx,s1,s2) then exit;
    end;

    bool1:=true;  { header OK }

  end
  else
  begin
    if ((tp2=2) and (tp1=1)) or ((tp2=3) and (tp1=3)) then { Gerar aquisi}
    begin
      new(hd_aq);

      hd_aq^.ident:='RPCAQ2';
      for i1:=1 to 5 do hd_aq^.file_desc[i1]:=Param0.aux_descricao[i1];
      if h1^.tipo_arqu>=20 then hd_aq^.file_type:=h1^.tipo_arqu-10 else hd_aq^.file_type:=10;
      hd_aq^.npon:=(h1^.np div 1024)*1024;
      hd_aq^.nchn:=h1^.nc;
      if hd_aq^.nchn>32 then hd_aq^.nchn:=32;
      hd_aq^.dt:=h1^.dt;
      hd_aq^.df:=h1^.df;
      hd_aq^.nyq:=h1^.freq_amo/2;
      for i1:=1 to hd_aq^.nchn do
      begin
       with hd_aq^.chn_desc[i1] do
       begin
         s1:=h1^.desc_can[i1].nome; if length(s1)>20 then SetLength(s1,20); name:=s1;
         s1:=h1^.desc_can[i1].unid; if length(s1)>10 then SetLength(s1,10); unid:=s1;

         if abs(h1^.desc_can[i1].stat[1])>(h1^.desc_can[i1].stat[2]) then r1:=abs(h1^.desc_can[i1].stat[1])
         else r1:=abs(h1^.desc_can[i1].stat[2]);
         if r1>h1^.desc_can[i1].escala_v10 then h1^.desc_can[i1].escala_v10:=r1;

         f_scale:=h1^.desc_can[i1].escala_v10;
         stat:=h1^.desc_can[i1].stat;
         cutoff:=0;
         gain:=0;
         type_chn:=0;
         gage_cutoff:=0;
         gage_gain:=0;
         name1:='';
         unid1:='';

         dt_min:=h1^.desc_can[i1].dt_min;
         dt_max:=h1^.desc_can[i1].dt_max;
         ofse_ini:=0;
         ofse_ad:=0;
         gage_excit:=0;
         gage_calib:=0;
         extra02[1]:=0;
         extra02[2]:=0;
       end;
      end;
      hd_aq^.rnf_tp:=0;
      hd_aq^.tot_pw:=0;
      hd_aq^.head_statist:=1;
      hd_aq^.tot_fr:=0;
      hd_aq^.max_ampl:=0;
      hd_aq^.max_real:=0;
      hd_aq^.max_comp:=0;
      hd_aq^.stat_w_size:=0;
      hd_aq^.rnf_repet:=0;
      for i1:=1 to 75 do hd_aq^.extra[i1]:=0;

      blockwrite(flx,hd_aq^,sizeof(hd_aq^));
      bool1:=(ioresult=0);
      dispose(hd_aq);
    end
    else
    begin
      if ((tp2=2) and (tp1=2)) or ((tp2=2) and (tp1=3)) then {Gerar RPC99}
      begin
        h1^.descricao:=Param0.aux_descricao;
        bool1:=escrever_header ( flx, h1, Param0.outfile,false);
      end
      else
      begin  { gerar RPC-PC }
        new(hd_rpc);
        fillchar(hd_rpc^,sizeof(hd_rpc^),0);
        with hd_rpc^do
        begin
         ident:='RPCPC1';
         Titulo:=param0.aux_descricao[1];
         tipo:=h1^.tipo_arqu-10;
         if tipo<0 then tipo:=10;
         np:=(h1^.np div 1024)*1024;
         nc:=h1^.nc;
         if nc>8 then nc:=8;
         dt:=h1^.dt;
         df:=h1^.df;
         nyq:=h1^.freq_amo/2;

         df:=nyq/512;

         for i1:=1 to 16 do
         begin
           nome[i1]:='';
           unid[i1]:='';
         end;
         for i1:=1 to nc do
         begin
           f_scale[i1]:=h1^.desc_can[i1].escala_v10;
           s1:=h1^.desc_can[i1].nome; if length(s1)>15 then SetLength(s1,15); nome[i1]:=s1;
           s1:=h1^.desc_can[i1].unid; if length(s1)>15 then SetLength(s1,15); unid[i1]:=s1;
           cutoff[i1]:=0;
           fil_gain[i1]:=0;
         end;
         for i1:=1 to 292 do extra1[i1]:=0;
        end;

        blockwrite(flx,hd_rpc^,sizeof(hd_rpc^));
        bool1:=(ioresult=0);

        seek_file(flx,sizeof(arr256),Param0.outfile,false);
        bool1:=(ioresult=0);
        dispose(hd_rpc);
      end;
    end;
  end;

  gravar_header_bin:=bool1;
end;


function gravar_header_text_rsp(var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
var
  bool1:boolean;
  can1,pos1:integer;
  auxs:string;
begin
  gravar_header_text_rsp:=false;
  bool1:=false;

  writeln(txt1,'    Nome do arquivo Temporal         : ;   ',Param0.Infile1,';');    if ioresult<>0 then exit;
  writeln(txt1);                                                                     if ioresult<>0 then exit;
  writeln(txt1,'    Numero Total de Canais do arquivo: ;',h1^.nc:3,';');   if ioresult<>0 then exit;
  pos1:=(h1^.np) div (param0.PontosBloco+1);
  str(pos1:12,auxs);
  writeln(txt1,'    Numero Total de pontos do arquivo: ;',auxs,';');   if ioresult<>0 then exit;
  str(h1^.dt*(Param0.pontosBloco+1):12:7,auxs);
  writeln(txt1,'    Intervalo entre Amostras (seg)   : ;',auxs,';');   if ioresult<>0 then exit;
  str((h1^.dt*h1^.np):12:4,auxs);
  writeln(txt1,'    Duracao Total do Arquivo (seg)   : ;',auxs,';');   if ioresult<>0 then exit;
  writeln(txt1,'    Amostr Puladas entre Ptos Gerados: ;',Param0.PontosBloco:5,';');   if ioresult<>0 then exit;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'      Instante   ;');                                  if ioresult<>0 then exit;
  for can1:=1 to h1^.nc do
  begin
    auxs:=h1^.desc_can[can1].nome;
    write  (txt1,'  ',auxs,' ;');                                   if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'                 ;');                                  if ioresult<>0 then exit;
  for can1:=1 to h1^.nc do
  begin
    auxs:=h1^.desc_can[can1].mnemo;
    write  (txt1,'  ',auxs,' ;');                                   if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'     (Segundos)  ;');
  for can1:=1 to h1^.nc do
  begin
    auxs:=h1^.desc_can[can1].unid;
    write  (txt1,'       ',auxs,' ;');                                   if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  gravar_header_text_rsp:=true;
end;


function gravar_header_text_RNF_RangeP(Is_rnf:boolean; var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
var
  s1:string;
  dur,r1,seg1:single;
  hr1,m1:integer;


begin
  gravar_header_text_RNF_RangeP:=false;
  s1:=DateTimeToStr(Now);
  if is_rnf then writeln(txt1,'       A N A L I S E   D E   R A I N F L O W')
  else   writeln(txt1,'       A N A L I S E   R A N G E   P A I R ');
  if ioresult<>0 then exit;
  writeln(txt1);                                                     if ioresult<>0 then exit;
  writeln(txt1,'       Data do Relatorio :;',s1,' ;');               if ioresult<>0 then exit;

  dur := h1^.dt*h1^.np;
  r1:=dur;  hr1:=trunc(r1/3600);  m1:=trunc((r1-hr1*3600)/60);
  seg1:=r1-hr1*3600-m1*60;

  writeln(txt1,'      Nome do Arquivo  : ;',Param0.Infile1,';');
  writeln(txt1,'      Duracao do Sinal : ;',hr1:5,'h ',m1:2,'m ',seg1:5:2,' seg ;');
  gravar_header_text_RNF_RangeP:=true;

end;


function gravar_header_text_TL_LC_RangeP(opt1:byte; var txt1:text; h1:ptr_file_head; Param0:type_param_calculo):boolean;
var
  s1:string;
  dur,r1,seg1:single;
  hr1,m1:integer;


begin
  gravar_header_text_TL_LC_RangeP:=false;
  s1:=DateTimeToStr(Now);
  case opt1 of
    1:writeln(txt1,'       T I M E   A T   L E V E L');
    2:writeln(txt1,'       L E V E L   C R O S S I N G ');
    3:writeln(txt1,'       D E N S I D A D E   D E   P R O B A B I L I D A D E');
  end;
  if ioresult<>0 then exit;
  writeln(txt1);                                                     if ioresult<>0 then exit;
  writeln(txt1,'       Data do Relatorio :;',s1,' ;');               if ioresult<>0 then exit;

  dur := h1^.dt*h1^.np;
  r1:=dur;  hr1:=trunc(r1/3600);  m1:=trunc((r1-hr1*3600)/60);
  seg1:=r1-hr1*3600-m1*60;

  writeln(txt1,'      Nome do Arquivo  : ;',Param0.Outfile,';');
  writeln(txt1,'      Duracao do Sinal : ;',hr1:5,'h ',m1:2,'m ',seg1:5:2,' seg ;');
  gravar_header_text_TL_LC_RangeP:=true;

end;

function gravar_header_text_asd(tp_asd:byte; var txt1:text; h1:ptr_file_head; rms1:single_arr128; Param0:type_param_calculo):boolean;
const
  sarr:array[1..6] of string[27] = ('A M P L I T U D E','F A S E     ',  'R M S      ','d B       ',
                                    'P A R T E   R E A L','P A R T E   C O M P L E X A');
var
  bool1:boolean;
  can1:integer;
begin
  gravar_header_text_asd:=false;
  bool1:=false;

  writeln(txt1,'ANALISE EM FREQUENCIA');                            if ioresult<>0 then exit;
  writeln(txt1);                                                    if ioresult<>0 then exit;
  writeln(txt1,'TIPO DE RESULTADOS: ; '+sarr[tp_asd]+' ;');          if ioresult<>0 then exit;
  writeln(txt1);                                                    if ioresult<>0 then exit;
  writeln(txt1);                                                    if ioresult<>0 then exit;
  writeln(txt1,'    Nome do arquivo de Origem    : ;   ',Param0.infile1,';');    if ioresult<>0 then exit;
  writeln(txt1);                                                                     if ioresult<>0 then exit;
  writeln(txt1,'    Numero Total de Canais       : ;',h1^.nc:3,';');   if ioresult<>0 then exit;
  writeln(txt1,'    Bandas em Frequencia         : ;',h1^.np:12,';');   if ioresult<>0 then exit;
  writeln(txt1,'    Intervalo em Frequencia (Hz) : ;',h1^.df:10:3,';');   if ioresult<>0 then exit;
  writeln(txt1,'    Frequencia de Amostragem(Hz) : ;',h1^.freq_amo:10:3,';');   if ioresult<>0 then exit;
  writeln(txt1,'    Frequencia de Nyquist   (Hz) : ;',(h1^.freq_amo/2):10:3,';');   if ioresult<>0 then exit;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'    Canal ; ;');                                       if ioresult<>0 then exit;
  for can1:=1 to h1^.nc do
  begin
    write  (txt1,'  ',can1:3,' ;');                                    if ioresult<>0 then exit;
  end;
  writeln(txt1);
                                                                       if ioresult<>0 then exit;
  write  (txt1,'    Descricao do Canal ;');
  for can1:=1 to h1^.nc do
  begin
    write  (txt1,'  ',h1^.desc_can[can1].nome,' ;');                   if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'    Mnemonico do Canal ;');
  for can1:=1 to h1^.nc do
  begin
    write  (txt1,'  ',h1^.desc_can[can1].mnemo,' ;');                  if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                       if ioresult<>0 then exit;

  write  (txt1,'    Unidade do Canal ;');
  for can1:=1 to h1^.nc do
  begin
    write  (txt1,'       ',h1^.desc_can[can1].unid,' ;');              if ioresult<>0 then exit;
  end;
  writeln(txt1);
                                                                       if ioresult<>0 then exit;
  write  (txt1,'    RMS Total do Canal ; ');
  for can1:=1 to h1^.nc do
  begin
    write(txt1,rms1[can1]:14:5,' ; ');                                    if ioresult<>0 then exit;
  end;
  writeln(txt1);                                                        if ioresult<>0 then exit;

  gravar_header_text_asd:=true;
end;

//**************************************************************************
//*************************************************************************
//
function ler_cabecalho_iotech_ASC(nm1:string; regh:ptr_file_head):boolean;
var fl1:textFile;
    ior:integer;
    nc1:integer;
    s0,s1:string;

    cont1,em_desc,em_freq,freq_ok:boolean;
    i0,i1,i2:integer;
    r1:single;

begin
  ler_cabecalho_iotech_ASC:=false;

  AssignFile (fl1,nm1);
  reset(fl1);
  ior:=ioresult;
  if ior<>0 then exit;

  nc1:=0;
  em_desc:=false;
  em_freq:=false;
  freq_ok:=false;
  cont1:=false;
  repeat
    readln(fl1,s0);
    if (ioresult<>0) or (length(s0)=0) then cont1:=true
    else
    begin
      if em_freq then
      begin
        i2:=0;
        for i1:=1 to length(s0) do
          if (s0[i1]=',') or (s0[i1]=';') then
          begin
            i2:=i1;
            break;
          end;
        if i2>0 then
        begin
          s1:='';
          for i1:=i2+1 to length(s0) do
          begin
            if (s0[i1]=',') or (s0[i1]=';') then break
            else
            begin
              s1:=s1+s0[i1];
            end;
          end;

          if length(s1)>0 then
          begin
            Converte_string_real(s1,r1);
            if (r1>1e-2) and (r1<99999) then
            begin
              regh^.freq_amo :=r1;
              regh^.dt:=1/r1;
              regh^.df:=r1/1024;
              freq_ok:=true;
            end;
          end;
        end;
        em_freq:=false;
      end
      else
      begin
        if em_desc then
        begin
          i2:=0;
          for i0:=1 to 2 do
            for i1:=i2+1 to length(s0) do
              if (s0[i1]=',') or (s0[i1]=';') then
              begin
                i2:=i1;
                break;
              end;

          if i2>0 then
          begin
            s1:='';
            for i1:=i2+1 to length(s0) do
              if (s0[i1]=',') or (s0[i1]=';') then break
              else
              begin
                s1:=s1+s0[i1];
                inc(i2);
              end;

            if length(s1)>0 then
            begin
              inc(nc1);
              regh^.desc_can[nc1].nome:=s1;
              regh^.desc_can[nc1].escala_v10:=10;

              s1:='';
              for i1:=i2+1 to length(s0) do
                if (s0[i1]=',') or (s0[i1]=';') then break
                else s1:=s1+s0[i1];

              regh^.desc_can[nc1].unid:=s1;
            end;
          end;
        end
        else
        begin

          s1:=s0;
          setLength(s1,9);
          if s1='*CHANNELS' then em_desc:=true
          else
          begin
            s1:=s0;
            SetLength(s1,10);
            if s1='*FREQUENCY' then em_freq:=true;
          end;
        end;
      end;
    end;
  until cont1;

  closefile(fl1);
  ior:=ioresult;

  regh^.nc:=nc1;
  ler_cabecalho_iotech_ASC:= freq_ok and (nc1>0);
end;



//*****************************************************************************
//
function ler_linha_ASCII_De(var fl1:file; var s1:string):boolean;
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
function get_arr_values_cab(s1:string; var arrs1:string_arr128):integer;
var i0,i1,i2,i3,n1:integer;
    s2:string;
begin
  n1:=0;
  for i1:=1 to 128 do arrs1[i1]:='';

  i2:=Pos('[',s1);
  i3:=Pos(',',s1);
  if i3=0 then i3:=Pos(']',s1);
  if (i2>0) and (i3>0) and ((i3-i2)>2) then
  begin
    n1:=0;
    repeat
      i0:=0;
      s2:='';
      for i1:=i2+1 to i3-1 do
        if s1[i1]<>'''' then s2:=s2+s1[i1];
      inc(n1);
      arrs1[n1]:=s2;
      s2:='';
      for i1:=i3+1 to length(s1) do s2:=s2+s1[i1];
      s1:=s2;
      i2:=0;
      i3:=Pos(',',s1);
      if i3=0 then i3:=Pos(']',s1);

    until (length(s2)=0);
  end;
  get_arr_values_cab:=n1;
end;

//***************************************************************************
//***************************************************************************
//
function ler_cabecalho_ASCII_De(fn1:string; regh:ptr_file_head):boolean;
var
    nc1:integer;
    s1:string;

    cont1:boolean;
    i0,i1,tot1:integer;
    r1:single;

    s2:shortstring; // array[1..256] of char;
    bool1:boolean;
    arrs1:string_arr128;
    fl1:file;

begin
  ler_cabecalho_ASCII_De:=false;

  if not reset_file(fl1,fn1,false) then exit;

  nc1:=0;
  tot1:=0;
  cont1:=false;
  repeat
    if not Ler_Linha_ASCII_De(fl1,s1) then cont1:=true
    else if s1='END'then cont1:=true;

    if not cont1 then
    begin
      bool1:=false;
      if length(s1)>8 then
        if s1[1]<>'#' then // comentario
          bool1:=true;

      if bool1 then
      begin
        i0:=get_arr_values_cab(s1,arrs1);
        if i0>0 then
        begin
          if nc1=0 then nc1:=i0;
          s2:='';
          for i1:=1 to 5 do s2:=s2+s1[i1];
          if s2='DELTA'then     // dt
          begin
            if Converte_string_real(arrs1[1],r1) then
            begin
              if r1>=1e-6 then
              begin
                regh^.dt:=r1;
                regh^.freq_amo:=1/r1;
                regh^.df:=regh^.freq_amo/1024;
                regh^.pt_frame:=1;
                inc(tot1);
              end;
            end;
          end
          else
          begin
            s2:=s2+s1[6];
            if s2='LAENGE' then // np
            begin
              if Converte_string_inteiro(arrs1[1],i1) then
              begin
                regh^.np:=i1;
                inc(tot1);
              end;
            end
            else
            begin
              s2:=s2+s1[7];
              if s2='EINHEIT'then   // unidade
              begin
                for i1:=1 to nc1 do
                begin
                  if length(arrs1[i1])>15 then SetLength(arrs1[i1],15);
                  regh^.desc_can[i1].unid:=arrs1[i1];
                end;
                inc(tot1);
              end
              else
              begin
                if s2='MINIMUM'then   // minimo
                begin
                  for i1:=1 to nc1 do
                  begin
                    if Converte_string_real(arrs1[i1],r1) then
                      regh^.desc_can[i1].stat[1]:=r1;
                  end;
                  inc(tot1);
                end
                else
                begin
                  if s2='MAXIMUM'then   // maximo
                  begin
                    for i1:=1 to nc1 do
                    begin
                      if Converte_string_real(arrs1[i1],r1) then
                        regh^.desc_can[i1].stat[2]:=r1;
                    end;
                    inc(tot1);
                  end
                  else
                  begin
                    s2:=s2+s1[8]+s1[9];
                    if s2='KANALNAME' then
                    begin
                      for i1:=1 to nc1 do
                      begin
                        if length(arrs1[i1])>30 then SetLength(arrs1[i1],30);
                          regh^.desc_can[i1].nome:=arrs1[i1];
                      end;
                      inc(tot1)
                    end; // nome do canal
                  end;   // maximo
                end;     // minimo
              end;       // unidade
            end;         // np
          end;           // dt
        end;             // bool1
      end;
    end;
  until cont1;

  regh^.nc:=nc1;
  ler_cabecalho_ASCII_De:= (nc1>0) and (tot1=6);
  regh^.aux1:=filepos(fl1);

  close_File(fl1);
end;

//*****************************************************************************
//*****************************************************************************
//
function ler_cabecalho_ascii(var fl1:textFile; regh:ptr_file_head; var ch_sep:char):boolean;
var
  s0:string[255]; //[82];
  s1:string;
  sr1:string;
  i0,i1,i2:integer;
  l1:longint;
  r1:single;
  cont1,first:boolean;


begin
  ler_cabecalho_ascii:=false;

  {       }
  readln(fl1,s0);  { contem o nome do arquivo }   if ioresult <>0 then exit;
  readln(fl1,s0);  { contem espaco em branco  }   if ioresult <>0 then exit;

  { lendo o total de canais do arquivo }
  readln(fl1,s0);                             if ioresult <>0 then exit;

  i0:=pos(';',s0);                           i2:=length(s0);
  if (i0<>0) then ch_sep:=';'
  else
  begin
    i0:=pos(#9,s0); // TAB
    if i0>0 then ch_sep:=#9;
  end;

  if (i0>i2) or (i2<10) or (i0=0) then exit;

  s1:='';
  for i1:=1 to i2-i0 do s1:=s1+s0[i1+i0];
  i0:=pos(ch_sep,s1);                           if i0=0 then exit;
  SetLength(s1,i0-1);                        TiraEspacos(s1);
  Converte_string_inteiro(s1,i2);

  regh^.nc:=i2;

  { lendo o total de pontos do arquivo }
  readln(fl1,s0);                             if ioresult <>0 then exit;
  i0:=pos(ch_sep,s0);                           i2:=length(s0);
  if (i0>i2) or (i2<10) then exit;

  s1:='';
  for i1:=1 to i2-i0 do s1:=s1+s0[i1+i0];
  i0:=pos(ch_sep,s1);      if i0=0 then exit;

  SetLength(s1,i0-1);                        TiraEspacos(s1);
  Converte_string_inteiro(s1,l1);
  regh^.np:=l1;

//  l1:=(trunc(l1-1) div 1024) + 1;
//  regh^.np:=l1*1024;

  { lendo o dt do arquivo }
  readln(fl1,s0);                             if ioresult <>0 then exit;
  i0:=pos(ch_sep,s0);                           i2:=length(s0);
  if (i0>i2) or (i2<10) then exit;

  s1:='';
  for i1:=1 to i2-i0 do s1:=s1+s0[i1+i0];
  i0:=pos(ch_sep,s1);      if i0=0 then exit;

  SetLength(s1,i0-1);                        TiraEspacos(s1);
  Converte_string_real(s1,r1);

  if r1<1e-6 then exit;

  regh^.dt:=r1;
  regh^.freq_amo:=1/r1;
  regh^.freq_amo:=round(regh^.freq_amo*100)/100;
  regh^.dt:=1/regh^.freq_amo;
  regh^.df:=regh^.freq_amo/1024; // 512; 26/05/2022

  readln(fl1,s0);  { contem duracao total     }   if ioresult <>0 then exit;
  readln(fl1,s0);  { contem amostras puladas  }   if ioresult <>0 then exit;
  readln(fl1,s0);  { contem branco            }   if ioresult <>0 then exit;

  readln(fl1,sr1); { nome dos canais }            if ioresult <>0 then exit;

  i0:=1;
  for i1:=0 to regh^.nc do
  begin
    i2:=0;    s0:='';  first:=true;    cont1:=false;
    repeat
      if (i0>length(sr1)) then cont1:=true
      else
      begin
        if (sr1[i0]=ch_sep)then cont1:=true
        else
        begin
          if (not first) or (sr1[i0]<>' ') then
          begin
            inc(i2);
            s0:=s0+sr1[i0];
            if first then first:=false;
          end;
        end;
        inc(i0);
      end;
    until cont1 or (i2>50) or (i0>5000);
    if not cont1 then exit;
    if i1>0 then
    begin
      if i2>50 then i2:=50;            SetLength(s0,i2);
      regh^.desc_can[i1].nome:=s0;
    end;
  end;

  readln(fl1,sr1);  { mnemo dos canais } if ioresult <>0 then exit;

  i0:=1;
  for i1:=0 to regh^.nc do
  begin
    i2:=0;    s0:='';  first:=true;    cont1:=false;
    repeat
      if (i0>=length(sr1)) then cont1:=true
      else
      begin
        if (sr1[i0]=ch_sep) then cont1:=true
        else
        begin
          if (not first) or (sr1[i0]<>' ') then
          begin
            inc(i2);
            s0:=s0+sr1[i0];
            if first then first:=false;
          end;
        end;
        inc(i0);
      end;
    until cont1 or (i2>30) or (i0>700);
    if not cont1 then exit;
    if i1>0 then
    begin
      if i2>15 then i2:=15;             SetLength(s0,i2);
      regh^.desc_can[i1].mnemo:=s0;
    end;
  end;

  readln(fl1,sr1);  { unidade dos canais } if ioresult <>0 then exit;

  i0:=1;
  for i1:=0 to regh^.nc do
  begin
    i2:=0;    s0:='';  first:=true;    cont1:=false;
    repeat
      if (i0>=length(sr1)) then cont1:=true
      else
      begin
        if (sr1[i0]=ch_sep) then cont1:=true
        else
        begin
          if (not first) or (sr1[i0]<>' ') then
          begin
            inc(i2);
            s0:=s0+sr1[i0];
            if first then first:=false;
          end;
        end;
        inc(i0);
      end;
    until cont1 or (i2>30) or (i0>700);
    if not cont1 then exit;
    if i1>0 then
    begin
      if i2>10 then i2:=10;             SetLength(s0,i2);
      regh^.desc_can[i1].unid:=s0;
    end;
  end;

  regh^.descricao[1]:='Arquivo Convertido do Format ASC II';
  regh^.descricao[2]:='Verificar nomes e unidades.';

  ler_cabecalho_ascii:=true;
end;


//*****************************************************************************
//*****************************************************************************
//
function ler_cabecalho_ascii_Instron(var fl1:textFile; regh:ptr_file_head):boolean;
var
  ln1:string;
  s1:string;
  i1,i2,nc1:integer;
  cont1:boolean;


begin
  ler_cabecalho_ascii_Instron:=false;

  readln(fl1,ln1);  { descricao dos canais }   if ioresult <>0 then exit;
//  readln(fl1,ln1);  { pode ter unidades  }     if ioresult <>0 then exit;

  cont1:=false;
  nc1:=0;
  i1:=0;
  repeat
    s1:='';  i2:=0;
    while (i1<length(ln1)) and (not cont1) do
    begin
      inc(i1);
      if ln1[i1]<>';' then s1:=s1+ln1[i1]
      else
      begin
        i2:=i1-1;
        break;
      end;
    end;
    if length(s1)=0 then cont1:=true
    else
    begin
      inc(nc1);
      regh^.desc_can[nc1].Nome:=s1;
      if i2=0 then cont1:=true;  // ultimo campo sem ";"
    end;
  until cont1;

  regh^.nc:=nc1;

  regh^.descricao[1]:='Arquivo Convertido do Format ASC II Instron';
  regh^.descricao[2]:='Verificar nomes e unidades.';

  ler_cabecalho_ascii_Instron:=true;
end;


//*****************************************************************************
//*****************************************************************************
//Measure File: C:\SAM2000\PROJECT\F250\Measure\CAMPOS04.MED
//
//Measure point / Start time      fup   fup_sp    mf_tot      n  pv_av
//       000001 14:01:46.405    [MPa]    [MPa]  [mg/stk]  [rpm]    [%]
//
//       000001 00:00:00.000   96,185   97,693     22,34   2862   39,9
//       000002 00:00:00.020   96,100   97,662     22,36   2860   39,9

function ler_cabecalho_ascii_TXT(tp1:integer; var fl1:textFile; regh:ptr_file_head):boolean;
var
  ln1,ln2:string;
  r1,r2:single;
  s1:string;
  i1,i2,nc1,nc2,i0:integer;
  cont1:boolean;


begin
  ler_cabecalho_ascii_TXT:=false;

  if (tp1=4) then  // ASC Central IPEV
  begin
    readln(fl1,ln1);  { descricao do arquivo }   if ioresult <>0 then exit;
    regh^.descricao[1]:=ln1;
    regh^.descricao[2]:='Arquivo Convertido do Format ASC II ';
    regh^.descricao[3]:='Verificar nomes e unidades.';

    for i1:=1 to 6 do
    begin
      readln(fl1,ln1);  { descricao do arquivo }   if ioresult <>0 then exit;
    end;

    readln(fl1,ln1);  { Descricao dos canais }   if ioresult <>0 then exit;
    //readln(fl1,ln2);  { Unidade dos canais }     if ioresult <>0 then exit;
    ln2:='';
  if (length(ln1)<26) then exit;

  end
  else
  begin
//    readln(fl1,ln1);  { descricao do arquivo }   if ioresult <>0 then exit;
//    regh^.descricao[1]:=ln1;
    regh^.descricao[1]:='Arquivo Convertido do Format ASC II ';
    regh^.descricao[2]:='Verificar nomes e unidades.';

//    readln(fl1,ln1);  { linha em branco }        if ioresult <>0 then exit;
    readln(fl1,ln1);  { Descricao dos canais }   if ioresult <>0 then exit;
    readln(fl1,ln2);  { Unidade dos canais }     if ioresult <>0 then exit;
//    if (length(ln1)<26) or (length(ln2)<26) then exit;
  end;

  cont1:=false;
  nc1:=0;
  i1:=0;
  repeat
    s1:='';  i2:=0;
    while (i1<length(ln1)) and (not cont1) do
    begin
      inc(i1);
      if (ln1[i1]<>';') and (ln1[i1]<>#9) then s1:=s1+ln1[i1]
      else
      begin
        if length(s1)>0 then
        begin
          i2:=i1-1;
          break;
        end;
      end;
    end;
    if length(s1)=0 then cont1:=true
    else
    begin
      inc(nc1);
      regh^.desc_can[nc1].Nome:=s1;
      if i2=0 then cont1:=true;
    end;
  until cont1;

  cont1:=false;
  nc2:=0;
  i1:=0;
  repeat
    s1:='';  i2:=0;
    while (i1<length(ln2)) and (not cont1) do
    begin
      inc(i1);
      if (ln2[i1]<>';') and (ln2[i1]<>#9) then s1:=s1+ln2[i1]
      else
      begin
        if length(s1)>0 then
        begin
          i2:=i1-1;
          break;
        end;
      end;
    end;
    if length(s1)=0 then cont1:=true
    else
    begin
      inc(nc2);
      regh^.desc_can[nc2].unid:=s1;
      if i2=0 then cont1:=true;  // ultimo campo sem ";"
    end;
  until cont1;

  if ((nc1<>nc2) and (tp1<>4)) or (nc1<2) then exit;

  regh^.nc:=nc1;


//  readln(fl1,ln1);  { linha em branco}   if ioresult <>0 then exit;
  readln(fl1,ln1);  { primeiro ponto }   if ioresult <>0 then exit;
  readln(fl1,ln2);  { segundo ponto }     if ioresult <>0 then exit;

  if (length(ln1)<26) or (length(ln2)<26) then exit;

// calculo os parametros do header em funcao do dt dos pontos
//       000001 00:00:00.000   96,185   97,693     22,34   2862   39,9
//       000002 00:00:00.020   96,100   97,662     22,36   2860   39,9


  for i0:=1 to 2 do
  begin
    cont1:=false;
    nc1:=0;
    i1:=0;
    repeat
      s1:='';  i2:=0;
      while (i1<length(ln1)) and (not cont1) do
      begin
        inc(i1);
        if (ln1[i1]<>';') and (ln1[i1]<>#9) then
        begin
          if (ln1[i1] in ['0'..'9','-','+','.',',']) then s1:=s1+ln1[i1]
        end
        else
        begin
          if length(s1)>0 then
          begin
            i2:=i1-1;
            break;
          end;
        end;
      end;
      if length(s1)=0 then cont1:=true
      else
      begin
          if i0=1 then
          begin
            if not Converte_string_real (s1,r1) then exit else cont1:=true;
          end
          else
          begin
            if not Converte_string_real (s1,r2) then exit else cont1:=true;
          end;
        if i2=0 then cont1:=true;
      end;
    until cont1;
    ln1:=ln2;
  end;


//  s1:=''; for i1:=21 to 26 do s1:=s1+ln1[i1];
//  s2:=''; for i1:=21 to 26 do s2:=s2+ln2[i1];

//  if not Converte_string_real (s2,r2) then exit;

  r1:=abs(r2-r1); if r1<1e-5 then exit;

//   r1:=r1/1000;  // provisorio##################################################

  r1:=round(r1*10000)/10000;
  regh^.freq_amo:=1/r1;
  regh^.dt:=1/regh^.freq_amo;
  regh^.df:=regh^.freq_amo/1024; // 512; 26/05/2022

// posicionao no primeiro ponto de leitura

  closeFile(fl1);                       if ioresult <>0 then exit;
  reset(fl1);                           if ioresult <>0 then exit;

  if (tp1=4) then i2:=8 else i2:=2;

  for i1:=1 to i2 do
  begin
    readln(fl1,ln1);  { pulo cabeçalho }   if ioresult <>0 then exit;
  end;



  ler_cabecalho_ascii_TXT:=true;
end;


//**************************************************************************
//*************************************************************************
//
function LerHeaderIotech(fn1:string; regh:ptr_file_head):boolean;
var
  head1:head_Iotech;
  reg_ch1:chan_iotech;
  fl1:file;
  ior,i1,i2:integer;

begin
  LerHeaderIotech:=false;

  if reset_file(fl1,fn1,false) then
  begin
    blockread(fl1,head1,sizeof(head1));
    ior:=ioresult;
    if ior=0 then
    begin
      if head1.dFreq<1e-3 then head1.dFreq:=1e-3;
      regh^.nc:= head1.nchn;
      regh^.freq_amo := head1.dFreq;
      regh^.np  := head1.NumScans;
      regh^.dt  := 1 / head1.dFreq;
      regh^.df  := head1.dFreq/1024;

      for i1:=1 to head1.nchn do
      begin
        blockread(fl1,reg_ch1,sizeof(reg_ch1));
        ior:=ioresult;
        if ior<>0 then break;

        with regh^.desc_can[i1] do
        begin
          nome:='';
          i2:=1;
          while (reg_ch1.sLabel[i2]<>#0) and (i2<=16) do
          begin
            Nome:=Nome+reg_ch1.sLabel[i2];
            inc(i2);
          end;

          unid:='';
          i2:=1;
          while (reg_ch1.sunit[i2]<>#0) and (i2<=16) do
          begin
            unid:=unid+reg_ch1.sunit[i2];
            inc(i2);
          end;
        end;
      end;
    end;

    close_file(fl1);

    LerHeaderIotech:=(ior=0);
  end;
end;

//**************************************************************************
//*************************************************************************
//
function LerDadosIotech(var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;
var ior:integer;

begin
  LerDadosIotech:=false;

  if seek_file(fl1, pos1,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosIotech:=(ior=0);
  end;
end;


//**************************************************************************
//*************************************************************************
//       A funcao le o header e retorna o arquivo na posicao de inicio dos dados
//       versao nova 6.00xx

function LerHeaderCatMan(fn1:string; regh:ptr_file_head):boolean;

var
  tp1:integer; //smallint;
  nc1,nc2,ncn,va3,sz1,sz2:smallint;
  ior,i1,i2,pos1:integer;
  date,time:string;
  np,np1:integer;
  str1,str2:array[1..2000] of char;
  dad1:array[1..2] of double;
  freq1:single;
  aux0:array[1..2000] of char; // char; //smallint;
  aux1:array[1..222] of byte;
  aux2:array[1..222] of word;
  aux3:array[1..222] of smallint;
  aux4:array[1..222] of integer;
  fl1:file;

begin
  LerHeaderCatMan:=false;

  if not reset_file(fl1,fn1,false) then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,str1,sizeof(str1));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux0,sizeof(aux0));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux1,sizeof(aux1));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux2,sizeof(aux2));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux3,sizeof(aux3));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux4,sizeof(aux4));    ior:=ioresult;  if ior<>0 then exit;


  seek(fl1,0);                       ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,tp1,sizeof(tp1));    ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,nc1,sizeof(nc1));    ior:=ioresult;  if ior<>0 then exit;


  nc2:=nc1;
  for i1:=1 to nc1 do
  begin
    blockread(fl1,ncn,sizeof(ncn));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,np1, sizeof(np1 ));    ior:=ioresult;    if ior<>0 then exit;
    if np1=0 then dec(nc2) else np:=np1;
    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;

    blockread(fl1,sz2,sizeof(sz2));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str2,sz2);           ior:=ioresult;    if ior<>0 then exit;


    if (i1>1) and (np1>0) then
    begin
      with regh^.desc_can[i1-1] do
      begin
        nome:='';
        unid:='';
        for i2:=1 to sz1 do nome:=nome+str1[i2];
        for i2:=1 to sz2 do unid:=unid+str2[i2];
      end;
    end;

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do date:=date+str1[i2];

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do time:=time+str1[i2];

    if tp1=5006 then blockread(fl1,va3,sizeof(va3))
    else blockread(fl1,aux0,sizeof(aux0));
    ior:=ioresult;    if ior<>0 then exit;
  end;

  if np=0 then exit;
  if nc2<2 then exit;

  pos1:=filepos(fl1);//-8*7;  // por algum motivo desconhecido

  blockread(fl1,dad1,sizeof(dad1));      ior:=ioresult;     if ior<>0 then exit;
  seek(fl1,pos1+(np*8));                 ior:=ioresult;     if ior<>0 then exit;  // pulo os dados de tempo

  freq1:=(dad1[2]-dad1[1]);
  if freq1<1e-5 then exit;
  freq1:=1/freq1;

  regh^.nc:= nc2-1;
  regh^.freq_amo := Freq1;
  regh^.np  := np;
  regh^.dt  := 1 / Freq1;
  regh^.df  := Freq1/1024;
  regh^.aux1:=filepos(fl1);
  regh^.aux2:=filesize(fl1);

  close_file(fl1);
  LerHeaderCatMan:=true;
end;

//**************************************************************************
//*************************************************************************
//       A funcao le o header e retorna o arquivo na posicao de inicio dos dados
//       versao antiga 500x

function LerHeaderCatMan_p1(fn1:string; regh:ptr_file_head):boolean;

var
//  tp1:smallint;
  tp1,nc1:integer;
//  nc1,

  nc2,ncn,va3,sz1,sz2:smallint;
  ior,i1,i2,pos1:integer;
  date,time:string;
  np,np1:integer;

  str1,str2:array[1..2000] of char;
  dad1:array[1..2] of double;
  freq1:single;
{  aux00:array[1..2000] of char; // char; //smallint;
  aux0:array[1..229] of char; // char; //smallint;
  aux01:array[1..4,1..261] of char; // char; //smallint;
  aux1:array[1..222] of byte;
  aux2:array[1..222] of word;
  aux3:array[1..222] of integer;}
  aux4:array[1..76] of word;


//  a3,a4:array[1..1000] of double; // char; //smallint;}



  fl1:file;

begin
  LerHeaderCatMan_p1:=false;

  if not reset_file(fl1,fn1,false) then exit;

  seek(fl1,0);                       ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,tp1,sizeof(tp1));    ior:=ioresult;  if ior<>0 then exit;

  blockread(fl1,nc1,sizeof(nc1));    ior:=ioresult;  if ior<>0 then exit;

  i1:=filepos(fl1);

  nc2:=nc1;
  np1:=1;

  for i1:=1 to nc1 do
  begin
    blockread(fl1,ncn,sizeof(ncn));    ior:=ioresult;    if ior<>0 then exit;
    if np1=0 then dec(nc2) else np:=np1;
    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;

    blockread(fl1,sz2,sizeof(sz2));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str2,sz2);           ior:=ioresult;    if ior<>0 then exit;


    if (i1>1) and (np1>0) then
    begin
      with regh^.desc_can[i1-1] do
      begin
        nome:='';
        unid:='';
        for i2:=1 to sz1 do nome:=nome+str1[i2];
        for i2:=1 to sz2 do unid:=unid+str2[i2];
      end;
    end;

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do date:=date+str1[i2];

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do time:=time+str1[i2];

    if tp1=5006 then blockread(fl1,va3,sizeof(va3))
    else
    begin
      blockread(fl1,aux4,sizeof(aux4));  // blockread(fl1,aux0,sizeof(aux0))
{      if i1=1 then blockread(fl1,aux4,sizeof(aux4))  // blockread(fl1,aux0,sizeof(aux0))
      else blockread(fl1,aux01[i1-1],sizeof(aux01[i1-1]));}
    end;
    ior:=ioresult;    if ior<>0 then exit;
  end;

  if np=0 then exit;
  if nc2<2 then exit;

  pos1:=filepos(fl1);

  blockread(fl1,np1, sizeof(np1 ));    ior:=ioresult;    if ior<>0 then exit;   // pontos do bloco

  blockread(fl1,dad1,sizeof(dad1));      ior:=ioresult;     if ior<>0 then exit;

  seek(fl1,pos1);                 ior:=ioresult;     if ior<>0 then exit;  // pulo os dados de tempo

  freq1:=(dad1[2]-dad1[1]);
  if freq1<1e-5 then exit;
  freq1:=1/freq1;

  regh^.nc:= nc2-1;
  regh^.freq_amo := Freq1;
  regh^.np  := np1;
  regh^.dt  := 1 / Freq1;
  regh^.df  := Freq1/1024;
  regh^.aux1:=filepos(fl1);
  regh^.aux2:=filesize(fl1);

  close_file(fl1);
  LerHeaderCatMan_p1:=true;
end;


//**************************************************************************
//*************************************************************************
//       A funcao le o header e retorna o arquivo na posicao de inicio dos dados
//       versao antiga 500x

function LerHeaderCatMan_p(fn1:string; regh:ptr_file_head):boolean;

var
  tp1,j1:smallint;
  nc1,nc2,ncn,va3,sz1,sz2:smallint;
  ior,i1,i2,pos1:integer;
  date,time:string;
  np,np1:integer;
  str1,str2:array[1..2000] of char;
  dad1:array[1..2] of double;
  freq1:single;
  aux00:array[1..2000] of char; // char; //smallint;
  aux0:array[1..229] of char; // char; //smallint;
  aux01:array[1..4,1..261] of char; // char; //smallint;
  aux1:array[1..222] of byte;
  aux2:array[1..222] of word;
  aux3:array[1..222] of integer;
  fl1:file;

begin
  LerHeaderCatMan_p:=false;

  if not reset_file(fl1,fn1,false) then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,str1,sizeof(str1));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux00,sizeof(aux00));  ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux1,sizeof(aux1));    ior:=ioresult;  if ior<>0 then exit;


  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux2,sizeof(aux2));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux3,sizeof(aux3));    ior:=ioresult;  if ior<>0 then exit;



  seek(fl1,0);                       ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,tp1,sizeof(tp1));    ior:=ioresult;  if ior<>0 then exit;


  seek(fl1,8);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,nc1,sizeof(nc1));    ior:=ioresult;  if ior<>0 then exit;

  // colocado para os formatos BIN - Verificar depois
  //

  blockread(fl1,i1,sizeof(i1));    ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,j1,sizeof(j1));    ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux0,j1);          ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,nc1,sizeof(nc1));    ior:=ioresult;  if ior<>0 then exit;

  i1:=filepos(fl1);

  nc2:=nc1;
  for i1:=1 to nc1 do
  begin
    blockread(fl1,ncn,sizeof(ncn));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,np1, sizeof(np1 ));    ior:=ioresult;    if ior<>0 then exit;
    if np1=0 then dec(nc2) else np:=np1;
    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;

    blockread(fl1,sz2,sizeof(sz2));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str2,sz2);           ior:=ioresult;    if ior<>0 then exit;


//    if (i1>1) and (np1>0) then
    if (np1>0) then
    begin
      with regh^.desc_can[i1-1] do
      begin
        nome:='';
        unid:='';
        for i2:=1 to sz1 do nome:=nome+str1[i2];
        for i2:=1 to sz2 do unid:=unid+str2[i2];
      end;
    end;

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do date:=date+str1[i2];

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
    for i2:=1 to sz1 do time:=time+str1[i2];


    if tp1=5006 then blockread(fl1,va3,sizeof(va3))
    else
    begin
      if i1=1 then blockread(fl1,aux0,sizeof(aux0))
      else blockread(fl1,aux01[i1-1],sizeof(aux01[i1-1]));
    end;
    ior:=ioresult;    if ior<>0 then exit;
  end;

  if np=0 then exit;
  if nc2<2 then exit;

  pos1:=filepos(fl1);//-8*7;  // por algum motivo desconhecido

  blockread(fl1,dad1,sizeof(dad1));      ior:=ioresult;     if ior<>0 then exit;
  seek(fl1,pos1+(np*8));                 ior:=ioresult;     if ior<>0 then exit;  // pulo os dados de tempo

  freq1:=(dad1[2]-dad1[1]);
  if freq1<1e-5 then exit;
  freq1:=1/freq1;

  regh^.nc:= nc2-1;
  regh^.freq_amo := Freq1;
  regh^.np  := np;
  regh^.dt  := 1 / Freq1;
  regh^.df  := Freq1/1024;
  regh^.aux1:=filepos(fl1);
  regh^.aux2:=filesize(fl1);

  close_file(fl1);
  LerHeaderCatMan_p:=true;
end;
//**************************************************************************
//*************************************************************************
//       A funcao le o header bin e retorna o arquivo na posicao de inicio dos dados
//       versao antiga até 5009

function LerHeaderCatMan_b(fn1:string; regh:ptr_file_head):boolean;

var
  bt1:byte;
  tp1:smallint;
  nc1,nc2,ncn,sz1,sz2, vd0:smallint;
  ior,i1,i2,pos1:integer;
  vd1: longword;
  vd2:double;
  date,time:string;
  np,np1:integer;
  str1,str2:array[1..2000] of char;
  dad1:array[1..2] of double;
  freq1:single;
  aux00:array[1..2000] of char; // char; //smallint;
  aux1:array[1..222] of byte;
  aux2:array[1..222] of word;
  aux3:array[1..222] of integer;
  npch:integer_arr128;
  cht:integer;
  fl1:file;
  sa1:AnsiString;
  bool1:boolean;

begin
  LerHeaderCatMan_b:=false;

  if not reset_file(fl1,fn1,false) then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,str1,sizeof(str1));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux00,sizeof(aux00));  ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux1,sizeof(aux1));    ior:=ioresult;  if ior<>0 then exit;


  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux2,sizeof(aux2));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,aux3,sizeof(aux3));    ior:=ioresult;  if ior<>0 then exit;

  seek(fl1,0);                         ior:=ioresult;  if ior<>0 then exit;
  fillchar(npch,sizeof(npch),0);

  // comecando a ler de verdade
  seek(fl1,0);                       ior:=ioresult;  if ior<>0 then exit;
  blockread(fl1,tp1,sizeof(tp1));    ior:=ioresult;  if ior<>0 then exit;   // codigo do tipo de arquivo

  if (tp1>=5009) then
  begin
    blockread(fl1,vd1,sizeof(vd1));    ior:=ioresult;  if ior<>0 then exit; // data offset in byte
  end;

  blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
  blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit; // le comentario

  if (tp1>=5011) then // leio e desprezo os comentarios
  begin
    for i1:=1 to 32 do
    begin
      blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit; // le comentario
    end;
  end;

  blockread(fl1,nc1,sizeof(nc1));    ior:=ioresult;  if ior<>0 then exit;

  if (tp1>=5010) then
  begin
    blockread(fl1,vd1,sizeof(vd1));    ior:=ioresult;  if ior<>0 then exit;
    for i1:=1 to nc1 do
    begin
      blockread(fl1,vd1,sizeof(vd1));    ior:=ioresult;  if ior<>0 then exit;
    end;

    blockread(fl1,vd1,sizeof(vd1));    ior:=ioresult;  if ior<>0 then exit;
  end;

  i1:=filepos(fl1);

  nc2:=nc1;
  cht:=0;
  for i1:=1 to nc1 do
  begin
    blockread(fl1,ncn,sizeof(ncn));    ior:=ioresult;    if ior<>0 then exit;   //numero do canal
    blockread(fl1,np1, sizeof(np1 ));    ior:=ioresult;    if ior<>0 then exit; // numero de pontos do canal
    npch[i1]:=np1;
    if np1=0 then dec(nc2) else np:=np1;
    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;   // tamanho do nome
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;   // nome do canal

    blockread(fl1,sz2,sizeof(sz2));    ior:=ioresult;    if ior<>0 then exit;   // tamanho das unidades
    blockread(fl1,str2,sz2);           ior:=ioresult;    if ior<>0 then exit;   // unidades do canal


//    if (ncn>1) and (np1>0) then
    begin
      with regh^.desc_can[i1] do
      begin
        nome:='';
        unid:='';
        for i2:=1 to sz1 do
          if ord(str1[i2])<$20 then break else nome:=nome+str1[i2];
        for i2:=1 to sz2 do unid:=unid+str2[i2];

        sa1:=nome;
        bool1:=false;
        if (strpos(pChar(sa1),'Time'))<>nil then bool1:=true
        else if (strpos(pChar(sa1),'TIME'))<>nil then bool1:=true
        else if (strpos(pChar(sa1),'time'))<>nil then bool1:=true;
        if bool1 then cht:=i1-1;
      end;
    end;

    if (tp1<5010) then
    begin
      blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
      for i2:=1 to sz1 do date:=date+str1[i2];

      blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit;
      for i2:=1 to sz1 do time:=time+str1[i2];
    end;

    blockread(fl1,sz1,sizeof(sz1));    ior:=ioresult;    if ior<>0 then exit;
    blockread(fl1,str1,sz1);           ior:=ioresult;    if ior<>0 then exit; // le comentario do canal

    if (tp1>=5007) then
    begin
      blockread(fl1,vd0,sizeof(vd0));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,vd0,sizeof(vd0));    ior:=ioresult;    if ior<>0 then exit;
    end;

    if (tp1>=5010) then
    begin
      blockread(fl1,vd2,sizeof(vd2));    ior:=ioresult;    if ior<>0 then exit;
    end;

    if (tp1>=5008) then
    begin
      blockread(fl1,vd1,sizeof(vd1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,aux1,148);           ior:=ioresult;    if ior<>0 then exit;
    end;

    if (tp1>=5009) then
    begin
      blockread(fl1,bt1,sizeof(bt1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,bt1,sizeof(bt1));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,bt1,sizeof(bt1));    ior:=ioresult;    if ior<>0 then exit;

      for i2:=1 to bt1 do
      begin
        blockread(fl1,vd2,sizeof(vd2));    ior:=ioresult;    if ior<>0 then exit;
      end;

      blockread(fl1,vd0,sizeof(vd0));    ior:=ioresult;    if ior<>0 then exit;
      blockread(fl1,vd0,sizeof(vd0));    ior:=ioresult;    if ior<>0 then exit;
      if (vd0>0) then
      begin
        blockread(fl1,bt1,sizeof(bt1));    ior:=ioresult;    if ior<>0 then exit;
      end;
    end;
  end;

  if np=0 then exit;
  if nc2<2 then exit;

  pos1:=filepos(fl1);

  seek(fl1,pos1+8*np*cht);               ior:=ioresult;     if ior<>0 then exit; // vou para o canal de tempo


  blockread(fl1,dad1,sizeof(dad1));      ior:=ioresult;     if ior<>0 then exit;

  freq1:=(dad1[2]-dad1[1]);
  if freq1<1e-5 then exit;
  freq1:=1/freq1;

  regh^.nc:= nc2;
  regh^.freq_amo := Freq1;
  regh^.np  := np;
  regh^.dt  := 1 / Freq1;
  regh^.df  := Freq1/1024;
  regh^.aux1:=filepos(fl1);
  regh^.aux2:=filesize(fl1);

  close_file(fl1);
  LerHeaderCatMan_b:=true;
end;

//**************************************************************************
//*************************************************************************
//
function ler_bloco_rpciii(var fl1:file; var bl1:head_rpciii):boolean;
var bl0:aux_head_rpciii;
    i1,i2:integer;
    cont1:boolean;
    s1:string;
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
    s1:=bl1[i1].value;  Up_Case(s1);  bl1[i1].value:=s1;


  end;

  ler_bloco_rpciii:=true;

end;


//**************************************************************************
//*************************************************************************
//
function LerHeaderRPCIII(var fl1:file; hx:ptr_file_head):byte;
var
  bl1:head_rpciii;

  aux_erro:integer;
  can_ok:byte_arr128;
  s1,s2:string;
  bool1,erro1:boolean;
  blc_head,num_params,nframes,auxi,ptframe,ptgroup,int_fscale,nrep:integer;
  i0,i1,i2,i3:integer;

begin
  LerHeaderRPCIII:=1;

  if not ler_bloco_rpciii(fl1,bl1) then exit;

  aux_erro:=1;
  if (bl1[1].key='FORMAT') and
     ((bl1[1].value='BINARY') or (bl1[1].value='BINARY_IEEE_LITTLE_END')) then aux_erro:=0;

  if aux_erro=0 then
  begin
    aux_erro:=2;
    if bl1[2].key='NUM_HEADER_BLOCKS' then
    begin
      s1:=bl1[2].value;
      bool1:=false;
      if Converte_string_inteiro(s1,blc_head) then
      begin
        if (blc_head>0) and (blc_head<257) then aux_erro:=0;
      end;
    end;

    if aux_erro=0 then
    begin
      aux_erro:=3;
      if bl1[3].key='NUM_PARAMS' then
      begin
        s1:=bl1[3].value;
        bool1:=false;
        if Converte_string_inteiro(s1,num_params) then
        begin
          if (num_params>0) and (num_params<1025) then aux_erro:=0;  // 257) then aux_erro:=0;
        end;
      end;
    end;
  end;

  if aux_erro>0 then
  begin
    LerHeaderRPCIII:=aux_erro;
    exit;
  end;


  for i1:=1 to 128 do can_ok[i1]:=0;
  hx^.nc:=0;

  i1:=1;  i2:=4;  i0:=3;
  erro1:=false;
  int_fscale:=0;
  ptframe:=1;            //********************

  while (i1<=blc_head) and (not erro1) and (i0<num_params) do
  begin
    s1:=bl1[i2].key;

    if s1='CHANNELS' then
    begin
      s1:=bl1[i2].value;
      if not Converte_string_inteiro(s1,auxi) then erro1:=true
      else
        if ((auxi>0) and (auxi<129)) then
        begin
          hx^.nc:=auxi;
          hx^.aux_chn:=auxi;
        end
        else
        begin
          if (auxi>0) then
          begin
            hx^.nc:=128;
            hx^.aux_chn:=auxi;
          end
          else erro1:=true;
        end;
    end
    else
    begin
      if s1='DELTA_T'then
      begin
        s1:=bl1[i2].value;
        if not Converte_string_real(s1,hx^.dt) then erro1:=true;
      end
      else
      begin
        if s1='FILE_TYPE'then
        begin
          if bl1[i2].value<>'TIME_HISTORY' then erro1:=true;
        end
        else
        begin
          if s1='FRAMES'then
          begin
            s1:=bl1[i2].value;
            if not Converte_string_inteiro(s1,nframes) then erro1:=true;
          end
          else
          begin
            if s1='PTS_PER_GROUP' then
            begin
              s1:=bl1[i2].value;
              if not Converte_string_inteiro(s1,ptgroup) then erro1:=true;
            end
            else
            begin
              if s1='PTS_PER_FRAME' then
              begin
                s1:=bl1[i2].value;
                if not Converte_string_inteiro(s1,auxi) then erro1:=true
                else
                begin
                  for i3 := 1 to 4 do
                    if auxi = pt_calc_freq[i3] then ptframe:=i3;
                end;
              end
              else
              begin
                if s1='REPEATS' then
                begin
                  s1:=bl1[i2].value;
                  if not Converte_string_inteiro(s1,nrep) then erro1:=true;
                end
                else
                begin
                  if s1='TIME_TYPE' then
                  begin
                  end
                  else
                  begin
                    if s1='DATA_TYPE' then
                    begin
                    end
                    else
                    begin
                      if s1='INT_FULL_SCALE' then
                      begin
                        s1:=bl1[i2].value;
                        if not Converte_string_inteiro(s1,int_fscale) then erro1:=true;
                      end
                      else
                      begin
                        s2:=s1;
                        setlength(s2,7);
                        if s2='DESC.CH' then
                        begin
                          for i3:=11 to length(s1) do s2[i3-10]:=s1[i3];
                          setlength(s2,length(s1)-10);
                          if not Converte_string_inteiro(s2,auxi) then erro1:=true
                          else
                          begin
                            if (auxi>0) and (auxi<129) then
                            begin
                              hx^.desc_can[auxi].nome:=bl1[i2].value;
                              inc(can_ok[auxi]);
                            end;
                          end;
                        end
                        else
                        begin
                          if s2='LOWER_L' then
                          begin
                            for i3:=18 to length(s1) do s2[i3-17]:=s1[i3];
                            setlength(s2,length(s1)-17);
                            if not Converte_string_inteiro(s2,auxi) then erro1:=true
                            else
                            begin
                              if (auxi>0) and (auxi<129) then
                              begin
                                s1:=bl1[i2].value;
                                if not Converte_string_real(s1,hx^.desc_can[auxi].stat[1]) then erro1:=true
                                else inc(can_ok[auxi]);
                              end;
                            end;
                          end
                          else
                          begin
                            if s2='UPPER_L' then
                            begin
                              for i3:=18 to length(s1) do s2[i3-17]:=s1[i3];
                              setlength(s2,length(s1)-17);
                              if not Converte_string_inteiro(s2,auxi) then erro1:=true
                              else
                              begin
                                if (auxi>0) and (auxi<129) then
                                begin
                                  s1:=bl1[i2].value;
                                  if not Converte_string_real(s1,hx^.desc_can[auxi].stat[1]) then erro1:=true
                                  else inc(can_ok[auxi]);
                                end;
                              end;
                            end
                            else
                            begin
                              if s2='SCALE.C' then
                              begin
                                for i3:=12 to length(s1) do s2[i3-11]:=s1[i3];
                                setlength(s2,length(s1)-11);
                                if not Converte_string_inteiro(s2,auxi) then erro1:=true
                                else
                                begin
                                  if (auxi>0) and (auxi<129) then
                                  begin
                                    s1:=bl1[i2].value;
                                    if not Converte_string_real(s1,hx^.desc_can[auxi].escala_v10) then erro1:=true
                                    else inc(can_ok[auxi]);
                                  end;
                                end;
                              end
                              else
                              begin
                                if s2='UNITS.C' then
                                begin
                                  for i3:=12 to length(s1) do s2[i3-11]:=s1[i3];
                                  setlength(s2,length(s1)-11);
                                  if not Converte_string_inteiro(s2,auxi) then erro1:=true
                                  else
                                  begin
                                    if (auxi>0) and (auxi<129) then
                                    begin
                                      hx^.desc_can[auxi].unid:=bl1[i2].value;
                                      inc(can_ok[auxi]);
                                    end;
                                  end;
                                end
                                else
                                begin


                                end;
                              end;
                            end;
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;
          end;
        end;
      end;
    end;
    inc(i2);
    inc(i0);
    if (i2>4) and  (i1<blc_head) and (not erro1) then
    begin
      if not ler_bloco_rpciii(fl1,bl1) then erro1:=true;
      i2:=1;
      inc(i1);
    end;
  end;

  if hx^.nc=0 then erro1:=true
  else
  begin
    if int_fscale=0 then int_fscale:=32768;
    hx^.aux4:=int_fscale;

    hx^.pt_frame:=ptframe;
    hx^.aux1:=nframes;
    hx^.aux2:=ptGroup;
    if (nrep>128) or (nrep<0) then nrep:=0;
    hx^.nrepet:=nrep;
    hx^.aux3:=blc_head;

    for i1:=1 to hx^.nc do
    begin
      if can_ok[i1]<5 then   // posso não ter a estatistica de cada canal
      begin
//        if can_ok[i1]<2 then // não tenho as informações mínimas
        begin
          erro1:=true;
          break;
        end;
      end;
    end;
  end;

  if not erro1 then LerHeaderRPCIII:=0;

end;


//*****************************************************************************
//*****************************************************************************
//
function LerHeaderKyowa(nm1:string; regh:ptr_file_head):boolean;
var ior,i1,i2:integer;
    fl1:file;
    arr1:array[1..12] of byte;
begin
  LerHeaderKyowa:=false;
  inicializar_header_file(2,regh);
  if not reset_file(fl1,nm1,true) then exit;

  blockread(fl1,arr1,sizeof(arr1));
  ior:=ioresult;
  if ior<>0 then mensagem_erro(ior,'',nm1)
  else
  begin
    i1:=arr1[1];  regh^.nc:=i1*256+arr1[2];
    i1:=arr1[3];  i1:= i1*256+arr1[4];
    i2:=arr1[5];  i2:= i2*256+arr1[6];
    regh^.np:= i1*10000+i2;

    i1:=arr1[7];
    i1:=i1*256+arr1[8];  // provisorio

    regh^.pt_frame:=1;
    for i2:=1 to 4 do
      if i1=pt_calc_freq[i2] then regh^.pt_frame:=i2;

    i1:=arr1[9];   i1:= i1*256+arr1[10];
    i2:=arr1[11];  i2:= i2*256+arr1[12];

    i2:=i1*10000 + i2;
    if (i2>0) then
    begin
      regh^.freq_amo:= i2;
      regh^.dt:=1/i2;

      LerHeaderKyowa:=true;
    end;
  end;
  close_file(fl1);
end;


//*****************************************************************************
//*****************************************************************************
//
function LerDadosKyowa(var fl1:file; pos1,size1:integer; data1:ptr_vetor_byte):boolean;
var ior:integer;


begin
  LerDadosKyowa:=false;

  if seek_file(fl1, pos1 + 12 ,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosKyowa:=(ior=0);
  end;
end;

//*****************************************************************************
//*****************************************************************************
//
function LerHeaderPadrao(nm1:string; regh:ptr_file_head):boolean;
var ior:integer;
    fl1:file;
    arr1:array[1..6] of single;
begin
  LerHeaderPadrao:=false;
  inicializar_header_file(2,regh);
  if not reset_file(fl1,nm1,true) then exit;

  blockread(fl1,arr1,sizeof(arr1));
  ior:=ioresult;
  if ior<>0 then mensagem_erro(ior,'',nm1)
  else
  begin
    regh^.nc:= round(arr1[3]);
    regh^.np:= round(arr1[4]);
    if arr1[6]>0 then
    begin
      regh^.freq_amo:=1/arr1[6];
      regh^.dt:=arr1[6];

      LerHeaderPadrao:=true;
    end;
  end;
  close_file(fl1);
end;

//*****************************************************************************
//*****************************************************************************
//
function EscreverHeaderPadrao(var fl1:file; nm1:string; regh:ptr_file_head) :boolean;
var ior:integer;
    r1:single;
begin
  EscreverHeaderPadrao:=false;

  if not seek_file(fl1,0,nm1,true) then exit;

  r1:=0;
  blockwrite(fl1,r1,sizeof(r1));  // data
  ior:=ioresult;
  if ior=0 then
  begin
    blockwrite(fl1,r1,sizeof(r1));   // hora
    ior:=ioresult;
    if ior=0 then
    begin
      r1:= regh^.nc;
      blockwrite(fl1,r1,sizeof(r1));   // n. canais
      ior:=ioresult;
      if ior=0 then
      begin
        r1:= regh^.np;
        blockwrite(fl1,r1,sizeof(r1));   // n. canais
        ior:=ioresult;
        if ior=0 then
        begin
          r1:= 0;
          blockwrite(fl1,r1,sizeof(r1));   // vago
          ior:=ioresult;
          if ior=0 then
          begin
            r1:= regh^.dt;
            blockwrite(fl1,r1,sizeof(r1));   // dt
            ior:=ioresult;
          end;
        end;
      end;
    end;
  end;

  if ior<>0 then mensagem_erro(ior,'',nm1) else EscreverHeaderPadrao:=true;

end;

//*****************************************************************************
//*****************************************************************************
//
function LerDadosPadrao(var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;
var ior:integer;

begin
  LerDadosPadrao:=false;

  if seek_file(fl1, pos1 + 24 ,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosPadrao:=(ior=0);
  end;
end;


//*****************************************************************************
//
//
function LerHeaderDiadem(fn1:string; var com_implicit:boolean; regh:ptr_file_head):boolean;
Label 10;
var fl1:text;
    ior,i0,n1:integer;
    s1,s2:string;

    cont1,chn_ok:boolean;
    r1:single; //double;

begin

  LerHeaderDiadem:=false;
  inicializar_header_file(2,regh);
  com_implicit:=false;

  assign(fl1,fn1);
  reset(fl1);
  ior:=ioresult;
  if ior=0 then
  begin
    while not eof(fl1) do
    begin
      readln(fl1,s1);
      ior:=ioresult;
      if ior<>0 then goto 10;

      if s1='#BEGINGLOBALHEADER' then
      begin
        // lendo o header principal

        cont1:=false;
        repeat
          readln(fl1,s1);
          ior:=ioresult;
          if ior<>0 then goto 10;

          if s1='#ENDGLOBALHEADER' then cont1:=true
          else
          begin
            i0:=pos(',',s1);  s2:=copy(s1,1,i0-1);

            if not Converte_string_inteiro(s2,n1) then goto 10;
            s2:=copy(s1,i0+1,length(s1)-i0-1);

            case n1 of
              112:if s2='High -> Low'then
                  begin
                  end;
            end;
          end;
        until cont1;
      end
      else
      begin
        if s1='#BEGINCHANNELHEADER' then
        begin
          inc(regh^.nc);
          cont1:=false;
          chn_ok:=true;
          repeat
            readln(fl1,s1);
            ior:=ioresult;
            if ior<>0 then goto 10;

            if s1='#ENDCHANNELHEADER' then cont1:=true
            else
            begin
              if chn_ok then     // para excluir os IMPLICIT
              begin
                i0:=pos(',',s1);  s2:=copy(s1,1,i0-1);

                if not Converte_string_inteiro(s2,n1) then goto 10;
                s2:=copy(s1,i0+1,length(s1)-i0);

                with regh^.desc_can[regh^.nc] do
                begin
                  case n1 of
                    200:begin
                          if length(s2)>50 then SetLength(s2,50);
                          Nome:=s2;
                        end;
                    202:begin
                          if length(s2)>15 then SetLength(s2,15);
                          Unid:=s2;
                        end;
                    210:begin
                          if s2='IMPLICIT' then
                          begin
                            chn_ok:=false;
                            dec(regh^.nc);
                            com_implicit:=true;
                          end;
                        end;
                    213:if s2='CHANNEL'then aux_byte0:=1 else aux_byte0:=2;
                    214:begin
                          if s2='INT16' then aux_byte1:=1
                          else if s2='INT32' then aux_byte1:=2
                          else if s2='WORD8' then aux_byte1:=3
                          else if s2='WORD16' then aux_byte1:=4
                          else if s2='WORD32' then aux_byte1:=5
                          else if s2='TWOC12' then aux_byte1:=6
                          else if s2='TWOC16' then aux_byte1:=7
                          else if s2='REAL32' then aux_byte1:=8
                          else if s2='REAL48' then aux_byte1:=9
                          else if s2='REAL64' then aux_byte1:=10
                          else if s2='MSREAL32' then aux_byte1:=11
                          else if s2='ASCII' then aux_byte1:=12;


                          if not (aux_byte1 in [1,8,9]) then
                          begin
                            ior:=10;
                            goto 10;
                          end;

                        end;

                    220:if converte_string_inteiro(s2,n1) then aux_int0:=n1;

                    240:if converte_string_Real(s2,r1) then aux_real0:=r1;
                    241:if converte_string_Real(s2,r1) then aux_real1:=r1;
                    250:if converte_string_Real(s2,r1) then stat[1]:=r1;
                    251:if converte_string_Real(s2,r1) then stat[2]:=r1;
                  end;
                end;
              end;
            end;
          until cont1;
        end;
      end;
    end;

    regh^.np:=regh^.desc_can[1].aux_int0;
    regh^.dt:= (regh^.desc_can[1].stat[2]-regh^.desc_can[1].stat[1])/ (regh^.np-1);
    regh^.freq_amo:=1/regh^.dt;

    regh^.pt_frame:=1;
    regh^.df:=regh^.freq_amo/pt_calc_freq[regh^.pt_frame];

10:

    if (ior>0) or (regh^.nc=0) then Mensagem_erro(3300,'Arquivo Selecionado Inválido.','Verifique formato')
    else LerHeaderDiadem:=true;

    close(fl1);
    ior:=ioresult;
  end;

end;

//

function EscreverHeaderDiadem(fn1:string; regh:ptr_file_head):boolean;
label 10;
var fl0:text;
    s0,s1,s2:string;
    i1,ior:integer;

begin
  EscreverHeaderDiadem:=false;

  s0:='';
  for i1:=1 to length(fn1) do
    if fn1[i1]='.' then break else s0:=s0+fn1[i1];

  AssignFile(fl0,s0+'.DAT');
  rewrite(fl0);
  ior:=ioresult;   if ior<>0 then goto 10;

  writeln(fl0,'DIAEXTENDED  {@:ENGLISH');    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#BEGINGLOBALHEADER');         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'1,WINDOWS');                  ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'2,{@R:202');                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'101,---');                    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'102,');                       ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'103,---');                    ior:=ioresult; if ior<>0 then goto 10;

  FormatSettings.DateSeparator := '.';
  s2:=FormatDateTime('dd/mm/yyyy',date);
  writeln(fl0,'104,',s2);                    ior:=ioresult; if ior<>0 then goto 10;

  FormatSettings.TimeSeparator := ':';
  s2:=FormatDateTime('hh/mm/ss',time);

  writeln(fl0,'105,',s2);                    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'110,#dd.mm.yyyy hh:nn:ss');   ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'111, 9.90000000000003E+0034');ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'112,High -> Low');            ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#ENDGLOBALHEADER');           ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'#BEGINCHANNELHEADER');                   ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'200,Tempo');                             ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'202,s');                                 ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'210,EXPLICIT');                          ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'211,',ExtractFileName(s0),'.R48');       ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'213,CHANNEL');                           ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'214,REAL48');                            ior:=ioresult; if ior<>0 then goto 10;
  str(regh^.np:10,s1);                 TiraEspacos(s1);
  writeln(fl0,'220,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'221,1');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'240,0');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'241,1');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'250,0');                                  ior:=ioresult; if ior<>0 then goto 10;

  str(regh^.np*regh^.dt:14:6,s1);   TiraEspacos(s1);
  writeln(fl0,'251,',s1);         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'252,No');                 ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'253,increasing');         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'260,Numeric');            ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#ENDCHANNELHEADER');      ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;

  for i1:=1 to regh^.nc do
  begin

    writeln(fl0,'#BEGINCHANNELHEADER');                   ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'200,',regh^.desc_can[i1].nome);                             ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'202,',regh^.desc_can[i1].unid);                                 ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'210,EXPLICIT');                          ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'211,',ExtractFileName(s0),'.R48');       ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'213,CHANNEL');                           ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'214,REAL48');                            ior:=ioresult; if ior<>0 then goto 10;
    str(regh^.np:12,s1);                     TiraEspacos(s1);
    writeln(fl0,'220,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
    str((regh^.np*i1+1):12,s1);              TiraEspacos(s1);
    writeln(fl0,'221,',s1);                                  ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'240,0');                                  ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'241,1');                                  ior:=ioresult; if ior<>0 then goto 10;

    str(regh^.desc_can[i1].stat[1]:14:6,s1); TiraEspacos(s1);
    writeln(fl0,'250,',s1);                                ior:=ioresult; if ior<>0 then goto 10;

    str(regh^.desc_can[i1].stat[2]:14:6,s1); TiraEspacos(s1);
    writeln(fl0,'251,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'252,No');                                 ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'253,,not monotone');                         ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'260,Numeric');                            ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'#ENDCHANNELHEADER');                      ior:=ioresult; if ior<>0 then goto 10;

    writeln(fl0);                                          ior:=ioresult; if ior<>0 then goto 10;

  end;

  ior:=0;
10:

  if ior<>0 then
  begin
     Mensagem_erro(ior,'Erro acessando Arquivo Selecionado .','. '+s1+'.DAT');
     exit;
  end;

  EscreverHeaderDiadem:= (ior=0);

  closeFile(fl0);
  ior:=ioresult;

end;


function LerDadosDiadem(var fl1:file; blc1,pt_blc,size1:integer; regh:ptr_file_head; data1:ptr_vetor_dados; com_implicit:boolean):boolean;
var ior,i0,i1,i2,nc1,pos1,mult1:integer;

    vet0:array [1..128] of ^ivetor_dados; //byte;
    vet1:array [1..128] of ptr_vetor_dados;
    vet2:array [1..128] of ^vetor_r48;


begin
  LerDadosDiadem:=false;

  nc1:=regh^.nc;

  if not com_implicit then inc(nc1);

  mult1:=0;
  case regh^.desc_can[1].aux_byte1 of
    1 :begin
         for i2:=1 to nc1 do new(vet0[i2]);//'INT16'
         mult1:=2;
       end;
    2 :;// 'INT32'
    3 :;// 'WORD8'
    4 :;// 'WORD16'
    5 :;// 'WORD32'
    6 :;// 'TWOC12'
    7 :;// 'TWOC16'
    8 :begin
         for i2:=1 to nc1 do new(vet1[i2]); // 'REAL32'
         mult1:=4;
       end;
    9 :begin
         for i2:=1 to nc1 do new(vet2[i2]); // 'REAL48'
         mult1:=6;
       end;
    10:; // 'REAL64'
    11:; // 'MSREAL32'
    12:; // 'ASCII'
  end;

  fillchar(data1^,sizeof(data1^),0);

  ior:=100;
  for i1:=1 to nc1 do
  begin
    pos1:= regh^.np*(i1-1) + (blc1-1)*pt_blc;


    if seek_file(fl1, pos1*mult1,'',false) then
    begin
      case regh^.desc_can[1].aux_byte1 of
        1 :blockread(fl1,vet0[i1]^,size1*2);  //'INT16'
        2 :;// 'INT32'
        3 :;// 'WORD8'
        4 :;// 'WORD16'
        5 :;// 'WORD32'
        6 :;// 'TWOC12'
        7 :;// 'TWOC16'
        8 :blockread(fl1,vet1[i1]^,size1*4);  // 'REAL32'
        9 :blockread(fl1,vet2[i1]^,size1*6);// 'REAL48'
        10:; // 'REAL64'
        11:; // 'MSREAL32'
        12:; // 'ASCII'
      end;

      ior:=ioresult;
      if ior<>0 then break;

    end;
  end;

  if ior=0 then
  begin
    i0:=1;

    case regh^.desc_can[1].aux_byte1 of
      1:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet0[i2]^[i1]*regh^.desc_can[i2].aux_real1 + regh^.desc_can[i2].aux_real0;
              inc(i0);
            end;
        end;
      8:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet1[i2]^[i1];
              inc(i0);
            end;
        end;
      9:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet2[i2]^[i1];
              inc(i0);
            end;
        end;
    end;


  end;

  LerDadosDiadem:=(ior=0);

  case regh^.desc_can[1].aux_byte1 of
    1 :for i2:=1 to nc1 do dispose(vet0[i2]);//'INT16'
    2 :;// 'INT32'
    3 :;// 'WORD8'
    4 :;// 'WORD16'
    5 :;// 'WORD32'
    6 :;// 'TWOC12'
    7 :;// 'TWOC16'
    8 :for i2:=1 to nc1 do dispose(vet1[i2]); // 'REAL32'
    9 :for i2:=1 to nc1 do dispose(vet2[i2]); // 'REAL48'
    10:; // 'REAL64'
    11:; // 'MSREAL32'
    12:; // 'ASCII'
  end;



end;



(*
//*****************************************************************************
//
//
function TAcessarDados.converter_Para_Padrao(tp_in:integer; nm1,nm2:string):boolean;
label 10;
var
  fl_in,fl_out:file;
  ver1:integer;
  tot_bl,pt_blc,pt_last,auxi,nc1:integer;
  i1,i2,ior:integer;

  data0,data1:ptr_vetor_dados;
  data3:ptr_vetor_byte;

  Arq_Ok:boolean;

  ar1:^smallint;
  s1:string;

  auxw:word;
  com_implicit:boolean;

begin
  converter_Para_Padrao:=false;
  ar1:=@auxw;

  if nm1=nm2 then
  begin
    mensagem_erro(800,'Arquivo a gerar nao pode ter o mesmo nome da Origem.','');
    exit;
  end;

  case tp_in of
    1:begin
        if not reset_file(fl_in,nm1,true) then exit;
        if not Ler_Header(true,0,fl_in,MainHeader,nm1,ver1) then
        begin
          close_file(fl_in);
          exit;
        end;
      end;
    2:;  // CatMan
    3:begin  // Diadem
        if not LerHeaderDiadem(nm1,com_implicit) then exit;  //Diadem

        s1:='';
        for i1:=1 to length(nm1) do
          if nm1[i1]='.' then break else s1:=s1+nm1[i1];

        case MainHeader^.desc_can[1].aux_byte1 of
          1:nm1:=s1+'.I16';
          8:nm1:=s1+'.R32';
          9:nm1:=s1+'.R48';
        end;

        if not com_implicit then dec(MainHeader^.nc);
      end;
    4:;  // Iotech
    5:if not LerHeaderKyowa(nm1) then exit;   // Kyowa
  end;

  if tp_in>1 then
    if not reset_file(fl_in,nm1,true) then exit;

  if not rewrite_file(fl_out,nm2,true) then
  begin
    close_file(fl_in);
    exit;
  end;


  Label2.Caption:=nm1;
  Label4.Caption:=nm2;
  AcessarDados.Show;


  new(data0);
  new(data1);
  new(data3);

  arq_ok:=false;

  if EscreverHeaderPadrao(fl_out,nm2) then
  begin
    nc1:=MainHeader^.nc;
    pt_blc:=(32768 div nc1);                    { pontos por bloco }
    tot_bl:=((MainHeader^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=MainHeader^.np - pt_blc*(tot_bl-1);


    ProgressBar1.Max:=tot_bl;
    ProgressBar1.Position:=0;

    for i1:=1 to tot_bl do
    begin
      if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;

      case tp_in of
        1:begin  // Spectra
            if not ler_dados_tempo(ver1,MainHeader,data0,(i1-1),nm1,fl_in,true) then exit;
          end;
        2:;  // CatMan
        3:if not LerDadosDiadem(fl_in,i1,pt_blc,auxi,data0,com_implicit) then goto 10;  //  Diadem
        4:;  // Iotech
        5:begin  // Kyowa
            if not LerDadosKyowa(fl_in,(i1-1)*(pt_blc*nc1*2), (auxi*nc1*2), data3) then goto 10;
            for i2:=1 to auxi*nc1 do
            begin
              auxw:=(data3^[2*i2-1] shl 8 ) + data3^[2*i2];
              data0^[i2]:=ar1^*mainHeader^.pt_frame*0.0005;
            end;
          end;
      end;


      blockwrite(fl_out,data0^,auxi*nc1*4);
      ior:=ioresult;
      if ior<>0 then goto 10;

      ProgressBar1.StepBy(1);

    end;

    if tp_in=2 then
    begin
      for i1:=1 to mainHeader^.nc do
        MainHeader^.desc_can[i1]:=MainHeader^.desc_can[i1+1];
    end;

    if EscreverHeaderPadrao(fl_out,nm2) then Arq_Ok:=true;
  end;

10:

  dispose(data0);
  dispose(data1);
  dispose(data3);


  close_file(fl_in);
  close_file(fl_out);
  Converter_Para_Padrao:=Arq_Ok;

  if ior<>0 then mensagem_erro(ior,'',nm2);

  AcessarDados.Hide;

end;




//*****************************************************************************
//
//
function TAcessarDados.converter_Para_Diadem(tp_in:integer; nm1,nm2:string):boolean;
label 10;
var
  fl_in,fl_out:file;
  ver1:integer;
  tot_bl,pt_blc,pt_last,auxi,nc1:integer;
  i0,i1,i2,ior:integer;

  data0,data1:ptr_vetor_dados;
  data3:ptr_vetor_byte;
  data4:^vetor_r48;

  Arq_Ok:boolean;

  ar1:^smallint;
  s1:string;

  auxw:word;

begin
  converter_Para_Diadem:=false;
  ar1:=@auxw;

  if nm1=nm2 then
  begin
    mensagem_erro(800,'Arquivo a gerar nao pode ter o mesmo nome da Origem.','');
    exit;
  end;

  case tp_in of
    1:begin                      // spectra
        if not reset_file(fl_in,nm1,true) then exit;
        if not Ler_Header(true,0,fl_in,MainHeader,nm1,ver1) then
        begin
          close_file(fl_in);
          exit;
        end;
      end;
    2:;  // CatMan
    3:if not LerHeaderKyowa(nm1) then exit;   // Kyowa
    4:if not LerHeaderPadrao(nm1) then exit;   // Padrao
  end;

  if tp_in>1 then
    if not reset_file(fl_in,nm1,true) then exit;

  if not rewrite_file(fl_out,nm2,true) then
  begin
    close_file(fl_in);
    exit;
  end;

  Label2.Caption:=nm1;
  Label4.Caption:=nm2;
  AcessarDados.Show;


  new(data0);
  new(data1);
  new(data3);
  new(data4);

  arq_ok:=false;

  if EscreverHeaderDiadem(nm2) then
  begin
    nc1:=MainHeader^.nc;
    pt_blc:=(32768 div nc1);                    { pontos por bloco }
    tot_bl:=((MainHeader^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=MainHeader^.np - pt_blc*(tot_bl-1);


    ProgressBar1.Max:=tot_bl*MainHeader^.nc;
    ProgressBar1.Position:=0;


    for i1:=1 to tot_bl do
    begin
      if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;
      for i2:=1 to auxi do data4^[i2]:=((i1-1)*pt_blc + (i2-1))*MainHeader^.dt;

      blockwrite(fl_out,data4^,auxi*6);
      ior:=ioresult;
      if ior<>0 then goto 10;

      ProgressBar1.StepBy(1);
    end;


    for i0:=1 to MainHeader^.nc do
    begin
      for i1:=1 to tot_bl do
      begin
        if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;

        case tp_in of
          1:begin  // Spectra
              if not ler_dados_tempo(ver1,MainHeader,data0,(i1-1),nm1,fl_in,true) then exit;
            end;
          2:;  // CatMan
          3:begin  // Kyowa
              if not LerDadosKyowa(fl_in,(i1-1)*(pt_blc*nc1*2), (auxi*nc1*2), data3) then goto 10;
              for i2:=1 to auxi*nc1 do
              begin
                auxw:=(data3^[2*i2-1] shl 8 ) + data3^[2*i2];
                data0^[i2]:=ar1^*mainHeader^.pt_frame*0.0005;
              end;
            end;
          4:if not LerDadosPadrao(fl_in,(i1-1)*(pt_blc*nc1*4), (auxi*nc1*4), data0) then goto 10;  // Padrao
        end;


        for i2:=1 to auxi do data4^[i2]:=data0^[(i2-1)*MainHeader^.nc+i0];

        blockwrite(fl_out,data4^,auxi*6);
        ior:=ioresult;
        if ior<>0 then goto 10;

        ProgressBar1.StepBy(1);

      end;
    end;
  end;

10:

  dispose(data0);
  dispose(data1);
  dispose(data3);
  dispose(data4);

  close_file(fl_in);
  close_file(fl_out);
  Converter_Para_Diadem:=Arq_Ok;

  if ior<>0 then mensagem_erro(ior,'',nm2);

  AcessarDados.Hide;
end;
*)

end.


