unit Thread_Calculo;

{$R+}

interface

uses
  SysUtils,Classes,structure;

type
  TThreadCalculo = class(TThread)
  private
    { Private declarations }

    function Preparar_Arquivos(opt1,nArq,TotArq:integer):boolean;

  protected
    retorno_sinc:boolean;
    tipo_acao:byte;
    fl1,flx:file;
    fx_ok,f1_ok:boolean;
    h1,hx :ptr_file_head;
    tipo1:integer;
    aux_erro:integer;
    msg_aux1,msg_aux2:string;

    procedure Execute; override;

    // Thread Calculo 1

    function Analise_espectral:boolean;
    function Analise_Ordem:boolean;
    function Estatisticas:boolean;
    function Time_At_Level:boolean;
    function Rainflow:boolean;
    function RemoverMedia:boolean;
    function RemoverBlocos:boolean;
    function RemoverTempo:boolean;
    function SelecionarCanais:Boolean;
    function ConcatenarArquivos:boolean;

    function CalcularRoseta:boolean;
    function AtrasarCanais:boolean;
    function RetificarCanais:boolean;
    function IntegrarCanais:boolean;
    function DerivarCanais :boolean;
    function CombinarEscalarDados:boolean;
    function CalcularPicos:boolean;

    function CalcularCanaisDerivados:boolean;

    function Calculo_de_Ordem:boolean;

    function  Converte_RSP_ASC(var txt1:text; d1:ptr_vetor_dados):integer;
    function  Converte_RNF_ASC(tp1:byte; ampl_plt:boolean; var txt1:text; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
    function  Converte_RangeP_ASC(tp1:byte; var txt1:text; d2:ptr_rain_type; bd1:ptr_aux_rainf):integer;
    function  Converte_TL_LC_ASC(opt1:byte; var txt1:text; d3:ptr_level_type):integer;
    function  Converte_PSD_ASC(tipo_sp:byte; var txt1:text):integer;
    function  Converte_RSP_Nastran(var txt1:text; d1:ptr_vetor_dados):integer;
    function  Converte_RSP_Nastran2(var txt1:textFile; d1:ptr_vetor_dados):integer;

    procedure nastran_RSP;

    function  ler_bloco_rpciii(var bl1:head_rpciii):boolean;
    procedure Converte_rpciii;

    procedure converter_formato;

    procedure Converte_LogBookASC;
    procedure Converte_LogBookBin;

    procedure Converte_ASCII;

    function ler_linha_ASCII_De(var s1:string):boolean;
    procedure Converte_ASCII_De;
    procedure Converte_ASCII_TXT;
    procedure Converte_ASCII_Sem_Header;

    procedure Converte_CatMan(opt1:integer);
    procedure Converte_CatMan2;

    procedure Converte_ASCII_Instron;
    // Thread_Calculo 3

    function  GerarSinalRegular:boolean;
    function  Analise_Coerencia_FT:boolean;

    Function CalcularDados:boolean;



    function filtrar_arquivo:boolean;

    procedure Sincronizar;

  public
    ThreadNumber:byte;
    Param0:type_param_calculo;
    Descricao:string;
    porcento:integer;
    Status_calculo:integer;

  end;

implementation

uses file_io,dialogos_uteis, mathematic_fft,Executar_Conversao_io,Rotinas_Uteis, Menu_Principal, conf_f_escala_bandas;

{ *************************************************************************** }
{ *************************************************************************** }

{ *************************************************************************** }
{ *************************************************************************** }

procedure TThreadCalculo.Sincronizar;
begin
  case tipo_acao of
    0:retorno_sinc:= reset_file(fl1,Param0.infile1,true);
    1:retorno_sinc:= ler_header(true,0,fl1,h1,Param0.infile1,tipo1);
    2:retorno_sinc:= rewrite_file(flx,Param0.outfile,true);
    3:retorno_sinc:= escrever_header ( flx, hx, Param0.outfile,true);
    4:mensagem_erro(100,Param0.infile1,'');
    5:mensagem_erro(101,Param0.outfile,'');
    6:mensagem_erro(aux_erro,Param0.outfile,'');
    7:mensagem_erro(aux_erro,msg_aux1,msg_aux2);
    8:mensagem_erro(100,Param0.infile2,'');
    20:retorno_sinc:= escrever_header ( fl1, h1, Param0.infile1,true);
    30:begin
         retorno_sinc:=ConfigurarFEscalaBandas.DefinirParametros(@Param0)=1;
       end;
  end;
end;

// ***************************************************************************
// ***************************************************************************
// ***************************************************************************
// ***************************************************************************

{$I Thread_calculo01.pas}                   // outros calculos

// ***************************************************************************

{$I Thread_calculo02.pas}                    // contem as rotinas de conversao

// ***************************************************************************

{$I Thread_calculo03.pas}                    // contem as rotinas de geração de sinais regulares e
                                             
// ***************************************************************************
//  ***************************************************************************
// ***************************************************************************
// ***************************************************************************


function TThreadCalculo.filtrar_arquivo:boolean;
label 10,20;
const MAX_BUFF_DAD = 12;
var
  ffil:file; { arquivo com definicao do filtro }
  hfil:ptr_file_head;

  log2_lines:integer;
  x_out,y_out,x_in,y_in,sintable:p_arr8196;     // , aux_xin
  xy_exp:array [1..128] of p_spectrum;
  ovlap,fr_atual:array[1..128] of p_arr8196;

  aux1:integer;

  cont1,calculo_ok:boolean;
  tipo2:integer;
  r1:single;

  ifr,i1,i2,i3,i4,line,point,aux3:integer;
  pos1,pos2,n1:integer;
  nerro:integer;
  npt_fr,npt_fr2,npoints,n_tapper,TotalFrames:integer;

  ar1,pt1_atu,pt_blc,tot_bl,bl1,bl_atu, ptframe:integer;
  pi_2:single;

  d1,d2,dx:ptr_vetor_dados;
  dad:array[1..MAX_BUFF_DAD] of ptr_vetor_dados;
  a,b,c,d,x1,y1:double;
  PosOut:integer;

  txt1:text;
  i9:integer;

  i0,ii2:integer;
  aux_pos:integer_arr128;
  aux_ofse:single_arr128;

  nArq,TotArq:integer;

begin
  Filtrar_arquivo:=false;
  if Param0.Total_Arquivos>0 then TotArq:=Param0.Total_Arquivos else TotArq:=1;

  new(hfil);
  cont1:=false;
  cont1:=reset_file(ffil,Param0.infile2,false);    // abro o arquivo do filtro - ele é unico para todos os arquivos

  if cont1 then
    cont1:=ler_header(false,0,ffil,hfil,Param0.infile2,tipo2);

  if not cont1 then
  begin
    aux_erro:=700;                              tipo_acao:=7;
    msg_aux1:='Erro de Leitura do Arquivo:';    msg_aux2:=Param0.infile2;
    Synchronize(sincronizar);
    dispose(hfil);
    exit;
  end;

  new(x_out);
  new(y_out);
  new(x_in);
  new(y_in);
  new(SinTable);
  for i1:=1 to hfil^.nc do
  begin
    new(xy_exp[i1]);
    new(ovlap[i1]);
    new(fr_atual[i1]);
  end;
  for i1:=1 to MAX_BUFF_DAD do new(dad[i1]);
  new(d1);
  new(d2);
  new(dx);


  for nArq:=1 to TotArq do
  begin
    if not seek_file(ffil,0,Param0.infile2,false) then goto 20;
    
    if not Preparar_arquivos(13,nArq,TotArq) then goto 20;

    with Param0 do         // preparo os canais que interessam
    begin
      i0:=0;
      for i1:=1 to h1^.nc do
        if RemoveValor[i1] then
        begin
          inc(i0);
          aux_pos[i0]:=i1;
          hx^.desc_can[i0]:=h1^.desc_can[i1];
          aux_ofse[i0]:=FEscalaMax[i1];
        end;

      if i0=0 then
      begin
        NErro:=30;
        goto 10;
      end;
      hx^.nc:=i0;

      npt_fr:= pt_calc_freq[Param0.npt_calculo];   { ponto por frame p/ calculo da fft }
      hx^.np:= (hx^.np div npt_fr) * npt_fr;

      if hx^.tipo_arqu in [10..19] then hx^.tipo_arqu:=hx^.tipo_arqu+10;  // para manter compatibilidade
    end;


    calculo_ok:=false;
    cont1:=false;

    { devo acertar o numero de canais }

    tipo_acao:=2;                   Synchronize(Sincronizar);         fx_ok:=retorno_sinc;   { abro o arquivo de saida }

    if fx_ok then
    begin
      tipo_acao:=3;                 Synchronize(Sincronizar);         cont1:=retorno_sinc;   { escrevo o header de saida }
    end;

    nerro:=0;
    if cont1 then
    begin
      { checagem da consistencia dos parametros: freq_amo, dt,df,nchn, np da exp e npffr }

      if h1^.freq_amo<>hfil^.freq_amo then nerro:=21
      else if hx^.dt<>hfil^.dt then nerro:=22
  //    else if hx^.df<>hfil^.df then nerro:=23
      else if h1^.nc<>hfil^.nc then nerro:=24;

      if nerro>0 then
      begin
        Case nerro of
          21:msg_aux1:='Frequencias de Amostragem incompativeis.';
          22:msg_aux1:='Intervalos de Amostragem incompativeis';
          23:msg_aux1:='Bandas em Frequencia incompativeis.';
          24:msg_aux1:='Número de canais incompativeis.';
        end;
        msg_aux2:='Favor Verificar.';
        goto 10;
      end;

      npt_fr:= pt_calc_freq[Param0.npt_calculo];   { ponto por frame p/ calculo da fft }
      npt_fr2:=npt_fr div 2;
      npoints:=2*npt_fr;
      n_tapper := npt_fr div 4;                          { number of points to taper }

      TotalFrames:=h1^.np div (npt_fr);

      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      ptframe:=pt_blc*h1^.nc;

      tot_bl:=((h1^.np-1)div pt_blc) + 1;  { total de blocos do arquivo }

      { devo ler os dados do arquivo de filtragem }

      FFT_prep(sintable,log2_lines,npoints);

      for i1:=1 to hfil^.nc do
        if not ler_dados_frequencia(1,i1,0,xy_exp[i1],hfil,Param0.infile2,ffil) then goto 10;

      bl1:=1;
      for i1:=1 to MAX_BUFF_DAD do
      begin
        if i1<=tot_bl then
        begin
          if not ler_dados_tempo(tipo1,h1,dad[i1],i1-1,Param0.infile1,fl1,false) then
          begin
            NErro:=1;
            goto 10;
          end;
        end;
      end;


      pt1_atu:=0;

      pi_2:=pi/2;
      ar1:=pt1_atu;

      PosOut:=0;

      for ifr:=1 to TotalFrames do
      begin
        bl_atu:=(pt1_atu div pt_blc)+1;                    { bloco que contem o ponto inicial da frame atual }

        while (bl_atu>bl1) do
        begin
          ar1:=(ifr-1)*npt_fr - (bl1*pt_blc);

          for i1:=2 to MAX_BUFF_DAD do dad[i1-1]^:= dad[i1]^;

          if (bl1+MAX_BUFF_DAD)<=tot_bl then
          begin
            if not ler_dados_tempo(tipo1,h1,dad[MAX_BUFF_DAD],(bl1+MAX_BUFF_DAD-1),Param0.infile1,fl1,false) then
            begin
              NErro:=2;
              goto 10;
            end;
          end;

          inc(bl1);
        end;

        fillchar(x_out^,sizeof(x_out^),0);
        fillchar(y_out^,sizeof(y_out^),0);

        for ii2:=1 to hx^.nc do
        begin
          i2:=aux_pos[ii2];

          fillchar (x_in^,sizeof(x_in^),0);
          fillchar (y_in^,sizeof(y_in^),0);

  {        if Param0.RemoveValor[i2] then
          begin }
            for i3:=1 to npt_fr do
            begin

              pos1:=(ar1 + (i3-1))*h1^.nc;
              n1:= pos1 div ptframe;
              pos2:= pos1 - n1*ptframe;

              r1:=dad[n1+1]^[pos2+i2];

              x_in^[i3+npt_fr2-1]:=r1;
            end;

            FFT_new (x_in,y_in,sintable,log2_lines,npoints,0);                       { calculate FFT on each frame }

            {* Expanded drive spectrum = sum over (expanded rsp spectrum times exp matrix). *}
            for line:= 0 to npt_fr do
            begin    { line loop over expanded spectral lines}
              a:=xy_exp[i2]^[line].a;
              b:=xy_exp[i2]^[line].b;
              c:=x_in^[line];
              d:=y_in^[line];
              x1:=(a*c-b*d)/npoints;
              y1:=(a*d+b*c)/npoints;
              if abs(x1)<ABS_ZERO then x1 := ABS_ZERO;
              if abs(y1)<ABS_ZERO then y1 := ABS_ZERO;
              x_out^[line] :=  x1;
              y_out^[line] :=  y1;
            end;    { line loop over expanded spectral lines}


            {* Inverse FFT:  get expanded time history frame. *}
            FFT_new(x_out,y_out,sintable,log2_lines,npoints,1);


            if (ifr = 1) then
            begin  {ifr=1}
              if Param0.TapperInicial then
              begin

                //* Taper the initial half frame.
                // Note that xdrv[drvchn]^[1]...xdrv[drvchn]^[nbl div 2]
                // contains the leading half-frame, which gets discarded.
                // Hence the taper starts at xdrv[drvchn]^[1+(nbl div 2)].
                for point := 0 to n_tapper-1 do  // Tapper na 1 frame
                begin //     taper beginning of first frame
                  aux3 := npt_fr2+point;
                  x_out^[aux3]:=x_out^[aux3]*(1-sin((pi*(point)/n_tapper)+pi/2))/2;
                end; //   taper beginning of first frame
              end;
            end   // ifr=1; first frame
            else
            begin     { ifr<>1 }
              {* Overlap-add.  (ovlap array contains data from prior frame). *}
              for point := 0 to npt_fr-1 do
                x_out^[point] := x_out^[point] + ovlap[i2]^[point];
            end;      { ifr<>1 }

            {* Save data for overlap-add with next frame. *}
            for point := 0 to npt_fr-1 do  ovlap[i2]^[point] := x_out^[point+npt_fr];

  {        end
          else
          begin
            if ifr=1 then aux1:=npt_fr
            else
            begin
              for i3:=npt_fr2+1 to npt_fr+npt_fr2 do x_out^[i3]:=x_out^[i3+npt_fr];
              aux1:=npt_fr2;
            end;
            for i3:=1 to npt_fr do
            begin
              pos1:=(ar1 + (i3-1))*h1^.nc;
              if (pos1+h1^.nc)>32768 then
              begin
                pos1:=pos1 - pt_blc*h1^.nc;
                r1:=d2^[pos1+i2];
              end
              else r1:=d1^[pos1+i2];

              x_out^[i3+aux1]:=r1;
            end;
          end; }
          fr_atual[i2]^:=x_out^;
        end;


        // escrevo os dados do bloco de saida

        if ifr=1 then aux1:= npt_fr2+1 else aux1:=1;

        for i2:=aux1 to npt_fr do
        begin
          for i3:=1 to hx^.nc do
          begin
            inc(PosOut);
            dx^[PosOut]:=fr_atual[aux_pos[i3]]^[i2-1];
  //          dx^[PosOut]:=fr_atual[i3]^[i2-1];
          end;

          if (PosOut+hx^.nc)>32768 then { escrevo o bloco }
          begin
            if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
            begin
              NErro:=4;
              goto 10;
            end;
            PosOut:=0;
            fillchar (dx^,sizeof(dx^),0);
          end;
        end;

        pt1_atu:=pt1_atu+npt_fr;

        porcento:=round((ifr-1)*100/TotalFrames);
        if Terminated then
        begin
          NErro:=3;
          goto 10;
        end;

        ar1:=ar1+npt_fr;

      end;

      // escrever o ultimo bloco

      for ii2:=1 to hx^.nc do
      begin
        i2:=aux_pos[ii2];
        if Param0.RemoveValor[i2] then
        begin
          // Taper end of last frame.
          if Param0.TapperInicial then
          begin
            for point := 0 to n_tapper-1 do
            begin  // point loop over points in taper
              aux3 := npt_fr2-n_tapper+point;
              ovlap[i2]^[aux3]:= ovlap[i2]^[aux3] * (1+sin((pi*(point)/n_tapper)+pi/2))/2;
            end;  // point loop over points in taper
          end;
          for point:=0 to npt_fr2-1 do
            fr_atual[i2]^[point]:=ovlap[i2]^[point];
        end;
      end;

      for i2:=1 to npt_fr do
      begin
        for i3:=1 to hx^.nc do
        begin
          inc(PosOut);
          dx^[PosOut]:=fr_atual[aux_pos[i3]]^[i2-1];
        end;

        if (PosOut+hx^.nc)>32768 then { escrevo o bloco }
        begin
          if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
          begin
            NErro:=4;
            goto 10;
          end;
          PosOut:=0;
          fillchar (dx^,sizeof(dx^),0);
        end;
      end;

      if posOut>0 then  { salvo dados arquivo 2 }
        if not escrever_dados_tempo (-1,flx,dx,Param0.outfile,false) then
        begin
          NErro:=4;
          goto 10;
        end;

      calculo_ok:=true;
    end;

  10:
    dispose(h1);
    dispose(hx);

    if f1_ok then close_file(fl1);
    if fx_ok then
    begin
      close_file(flx);
      if not calculo_ok then
      begin
        erase_file(Param0.outfile);
        if nerro<>0 then
        begin
          if nerro=3 then
          begin
            msg_aux1:='Processamento abortado pelo operador.';
            msg_aux2:='';
            tipo_acao:=7; aux_erro:=nerro;   Synchronize(Sincronizar);
          end
          else
          begin
            tipo_acao:=6; aux_erro:=nerro;   Synchronize(Sincronizar);
          end;
        end;
      end;
    end;
20:
    if Terminated then break;
  end;
  close_file(ffil);

  for i1:=1 to MAX_BUFF_DAD do dispose(dad[i1]);
  dispose(d1);
  dispose(d2);
  dispose(dx);
  dispose(x_out);
  dispose(y_out);
  dispose(x_in);
  dispose(y_in);
  dispose(SinTable);
  for i1:=1 to h1^.nc do
  begin
    dispose(xy_exp[i1]);
    dispose(fr_atual[i1]);
    dispose(ovlap[i1]);
  end;
  dispose(hfil);

  filtrar_arquivo:=calculo_ok;

end;






procedure TThreadCalculo.Execute;
begin
  case Param0.tipo_calculo of
    401,101:Analise_espectral;

    402:; //  cross espectro
    403:Analise_Coerencia_FT; //  coerencia em canais de mesmo arquivo
    404:Analise_Coerencia_FT; //  funcao de transferencia entre canais do mesmo arquivo
    405:; //  water fall
    406:Analise_Ordem; //  calculo de Ordem n

    410,110:Estatisticas;
    420,421,422,
    120,121,122:Time_at_Level;
    423,123:CalcularPicos;

    430,130:Rainflow;
    501:RemoverMedia;
    502:RemoverBlocos;
    503,1503:RemoverTempo;
    504:SelecionarCanais;
    505:ConcatenarArquivos;
    506:CombinarEscalarDados;
    507:;
    550,9013:Filtrar_Arquivo;
    508:CalcularRoseta;
//  508:CalcularDados;
    509:AtrasarCanais;
    510:RetificarCanais;
    511:IntegrarCanais;
    512:DerivarCanais;

    7000..7003:GerarSinalRegular;

    8002:Converte_LogBookASC;
    8003:Converte_LogBookBin;
    8006:Converte_ASCII_De;
    8007,8008,8010:Converte_Catman(Param0.tipo_calculo-8007);
    8009:Converte_Catman2;
//    8008:Converte_ASCII_TXT;
    //    8004,8005: Converte_Nastran_RPCPC;}
    8401..8403:converte_rpciii;
    8501..8503:converte_ASCII;
    8601..8603:converte_ASCII_Instron;
    8701..8704:converte_ASCII_TXT;
    8710:Converte_ASCII_Sem_Header;
    8100..8399,8800..8999:Converter_Formato;
    9001:rainflow;
  end;



end;

end.


