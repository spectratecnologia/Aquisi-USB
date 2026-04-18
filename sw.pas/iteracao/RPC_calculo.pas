unit RPC_calculo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, structure;

type
  TRPCCalculo = class(TForm)
    Label1: TLabel;
    ArqName: TLabel;
    ProgressBar: TProgressBar;
    LbPorc: TLabel;
    Timer1: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private

    Param:Ptr_ParametrosGeracao; // para calculo da geracao aleatoria

    tipo1:byte;                  // para calculo da funcao de traansferencia e err
    loop1:byte;                  // para calculo do erro e correcao

    in1_name,in2_name,out_name:string;  // uso no calculo do erro e correção

    drive_name,resp_name,
    frf_name,Inv_name,           // para calculo da inversa da funcao de transferencia
    exp_name:string;    // para calculo da expandida
    zeror:ptr_zero_arr;

    NTipo_Calculo:byte;
    calc_ok:boolean;
    echo1:boolean;

    ganho: single_arr16;
    descricao:arr_string10;



    function gerar_sinal_aleatorio:boolean; // (Pa:Ptr_ParametrosGeracao);

    function transf_function:boolean;
    function Itransfer:boolean;             // Invert FRF
    function zero_clip_expend_bands:boolean;

    function Convolucao:boolean;
    function Erro_Loop:boolean;

  public
    { Public declarations }

    function Calcular_geracao_aleatoria (P0:Ptr_ParametrosGeracao):boolean;
    function Calcular_transf_function   (tp1:byte;drv_nm,rsp_nm,frf_nm:string):boolean;
    function Calcular_ITransfer         (frf_nm,Inv_nm:string; echo:boolean):boolean;
    function Calcular_zero_clip         (Inv_nm,exp_nm:string; zr:ptr_zero_arr):boolean;

    function Calcular_Convolucao (opt1:byte; des_nm,exp_nm,drv_nm:string; g0:word_arr16; desc:arr_string10):boolean;
    function Calcular_Erro_Drive(tp1, n1:byte; nm1, nm2:string):boolean; // tp1=0: calc. erro; tp1=1 - calc. novo drive  ; n0- iteração     nm1: rsp ou dri -  nm2: des ou cor
//    function Calcular_Estatisticas(nm1:string);

  end;

var
  RPCCalculo: TRPCCalculo;


  procedure inicializa_zero_reg(reg1:ptr_zero_arr);
  procedure InicializaParametrosGeracao(reg1:Ptr_ParametrosGeracao);

implementation

uses file_io, Mathematic_FFT, Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}



// *************************************************************************************************
procedure inicializa_zero_reg(reg1:ptr_zero_arr);
var i1,i2,i3:integer;
begin
  for i1:=1 to 16 do
    with reg1^[i1] do
    begin
      zband:=0;
      clipf:=3; // este valor limita o teto da inversa para evitar que bandas de potencia baica na FRF tenham peso na inversa
      for i2:=1 to 32 do
        for i3:=1 to 3 do zeroband[i2,i3]:=0;
    end;
end;

// *************************************************************************************************
procedure InicializaParametrosGeracao(reg1:Ptr_ParametrosGeracao);
var i1,i2:integer;
begin
  with reg1^ do
  begin
    fname:='';
    for i1:=1 to 10 do descricao[i1]:='';
    nchn:=1;
    freq_amost:=conf_system^.freq_amost;
    nframes:=1;
    nrepet:=1;
    pt_frame:=1;
    TpGeracao:=0; // 0-1/Fn; 1- PSD definido
    for i1:=1 to 16 do
      with PGeracao[i1] do
      begin
        nome:='';
        unid:='';
        mnemo:='';
        escala_v00:=0;
        escala_v10:=10;

        Comp_DC:=0;
        Usa_3Sig:=false;
        Usa_Exp:=true;
        N_Exp:=0.1;
        np_canal:=2;
        ini_val:=1;
        sigma3:=8;
        for i2:=1 to 64 do
        begin
          PSD0[1,i2]:=0;
          PSD0[2,i2]:=0;
        end;
      end;
  end;
end;

// *************************************************************************************************
function TRPCCalculo.gerar_sinal_aleatorio:boolean;// (param:Ptr_ParametrosGeracao);
label 10;

type
  prev =   array [1..16,1..128] of single;               { @8 - changed to 8 channels }
  savarr =array [1..64,1..2] of single;


var
  regdrv:ptr_file_head;
  fd1:file;
  nchn:integer;
  tapp:boolean;
  irep:integer;
  n_tapper:integer;
  lastpt:array[1..16] of single;
  xarr,yarr,sintable : p_arr8196;
  spectr,reg_arr:array[1..16] of p_arr4096;
  sav_arr :^savarr;


  log2_lines:integer;
  it,i1,i2,i3,i4,n0,n1,ip:integer;
  totfr,lines:integer;
  deltf,deltt,frequ,aux,ln10,prov,a,b : single;
  somat,auxr:double;
  regdrd:ptr_ivetor_dados;
  prev_point:^prev;

  file_ok:boolean;
  ind_buff, pt_drv,total_pt,nbuff,npt_fr:integer;
  kr1:single;
  porcento,lastp:integer;
  s1,fname:string;
  auxi:smallint;

  auxr0,auxr1,auxr2:double;


  ar1,ar2:single;

begin
  fName:=param^.fname+'.DRI';
  if not Rewrite_File(fd1,fname,true) then exit;

  new(regdrv);
  new(regdrd);
  new(sintable);
  new(prev_point);
  fillchar(prev_point^,sizeof(prev_point^),0);
  for i1:=1 to 16 do
  begin
    new(spectr[i1]);
    new(reg_arr[i1]);
    fillchar(spectr[i1]^,sizeof(spectr[i1]^),0);
    fillchar(reg_arr[i1]^,sizeof(reg_arr[i1]^),0);
  end;
  new(sav_arr);
  new(xarr);
  new(yarr);

  Inicializar_Header_file(1,regdrv);  // inicializo como arquivo de inteiros
  with regdrv^ do
  begin
    totfr:=param^.nframes*(param^.nrepet+1)+1;
    npt_fr:=pt_calc_freq[param^.pt_Frame];

    for i1:=1 to 10 do descricao[i1]:=param^.descricao[i1];
    tipo_arqu :=20+param^.nrepet;            { tipo de arquivo }
    nc        :=param^.nchn;                 { numero de canais do arquivo }
    np        :=totfr*npt_fr;         { numero de pontos para o tempo(sinal temporal) e numero de bandas em frequencia }
    dt        :=1/param^.freq_amost;          { intervalo no tempo sinais temporais }
    df        :=param^.freq_amost/npt_fr;          { intervelo da banda para psd e water }
    freq_amo  :=param^.freq_amost;           { frequencia de amostragem do arquivo }
    tot_fr    :=totfr;                       { numero total de frames para arquivos em frequencia }

    deltf:=df;
    deltt:=dt;
    lines:=npt_fr div 2;
    total_pt:=np;
    nchn:=nc;

    for i1:=1 to nc do
      with desc_can[i1] do
      begin
        nome:=param^.PGeracao[i1].nome;
        unid:=param^.PGeracao[i1].unid;
        mnemo:=param^.PGeracao[i1].mnemo;
        escala_v00:=param^.PGeracao[i1].escala_v00;
        escala_v10:=param^.PGeracao[i1].escala_v10;
      end;
  end;

  // devo checar se tenho espaco em disco
  file_ok:=false;
  if not escrever_header(fd1,regdrv,fname,true) then goto 10;

  tapp := true;
  n_tapper := 102; // trunc(npt_fr/10);
  irep := 0;
  for i1:= 1 to nchn do lastpt[i1] := 0;

  fft_prep(sintable,log2_lines,npt_fr);
  ln10:=ln(10);

  kr1:=100/totfr;
  lastp:=0;

  ind_buff:=1;
  pt_drv:=1;
  nbuff:=1;
  for it:=1 to totfr do
  begin
    if tapp and (it<totfr) then
    begin
      for i1 := 1 to nchn do
      begin
        with param^.pgeracao[i1] do
        begin
          if usa_exp  then                      { use 1/f^^n  }
          begin
           for i2 := 1 to lines do
           begin
             frequ:= deltf*i2;
             aux :=(exp(ln(frequ)*n_exp));
             if aux > 1e15 then aux := 1e15;
             spectr[i1]^[i2]:=ini_val/aux;
           end;
          end
          else
          begin
            for i2:= 1 to np_canal do
            begin
              sav_arr^[i2,1]:= ln(PSD0[1,i2]) / ln10;
              sav_arr^[i2,2]:= ln(PSD0[2,i2]/2.0) / ln10;
            end;

            for i2:= 1 to lines do                  {  Interpolate the values }
            begin
              frequ:= ln(deltf*i2) / ln10;
              if np_canal = 2 then
              begin
                spectr[i1]^[i2]:=sav_arr^[2,2]-((sav_arr^[2,2]-sav_arr^[1,2])/
                   (sav_arr^[2,1]-sav_arr^[1,1])*(sav_arr^[2,1]-frequ));
              end
              else
              begin
                n1:= np_canal-1;
                if sav_arr^[1,1]-sav_arr^[np_canal,1] < 0.0 then
                begin
                  n0:=2;
                  ip:=1;
                end
                else
                begin
                  n0:=n1;
                  ip:=-1;
                end;
                i4:=1;
                repeat
                  i4:= i4 + 1;
                  prov:=sav_arr^[n0,1]-frequ;
                  n0:= n0 + ip;
                until (prov >= 0.0) or (i4 >= n1);
                if prov >= 0.0 then n0:=n0-ip;
                n1:=n0-ip;
                a:=sav_arr^[n0,1]-frequ;
                b:=frequ-sav_arr^[n1,1];
                spectr[i1]^[i2]:= (a*sav_arr^[n1,2]+b*sav_arr^[n0,2]) / (a+b);
              end;
              if spectr[i1]^[i2] < -15.0 then spectr[i1]^[i2]:=-15.0;
              spectr[i1]^[i2]:= Exp( ln10*spectr[i1]^[i2] );
            end;
          end;
          if usa_3sig then
          begin
            somat := 0.5 * spectr[i1]^[lines];
            for i2 := 1 to lines-1 do
              somat:= somat + spectr[i1]^[i2];
            somat := 2.0 * deltf * somat;
            auxr := sqr(sigma3/3);
            auxr := auxr/somat;
            for i2:= 1 to lines do
              spectr[i1]^[i2] := spectr[i1]^[i2]*auxr;
          end;

          auxr:=sqrt(1.0/(deltt*(2.0*lines)));
          fillchar(xarr^,sizeof(xarr^),0);
          fillchar(yarr^,sizeof(yarr^),0);

          randomize;
          for i2:= 1 to lines-1 do                // Random generation of phase for each spectral band
          begin
            a:=random;
            a := pi * (2.0 * a - 1.0);
            xarr^[i2]:=cos(a)*Sqrt(spectr[i1]^[i2])*auxr;    // convert amplitude and phase to real and imag values
            yarr^[i2]:=sin(a)*Sqrt(spectr[i1]^[i2])*auxr;
          end;
          xarr^[0]:= comp_dc;
          yarr^[0]:= 0;
          xarr^[lines]:=sqrt(spectr[i1]^[lines])*auxr;
          yarr^[lines]:=0.0;

          FFT_new (xarr,yarr,sintable,log2_lines,2*lines,1);                   // Inverse Fourier Transform

          for i2:=1 to 2*lines do
          begin
            reg_arr[i1]^[i2]:=xarr^[i2-1];                   // save registers for tapper between frames

            if reg_arr[i1]^[i2] > (escala_v10*0.995)  then reg_arr[i1]^[i2] :=  escala_v10*0.995;
            if reg_arr[i1]^[i2] < (-escala_v10*0.995) then reg_arr[i1]^[i2] := -escala_v10*0.995;
          end;

          porcento:=round(it*kr1);
          if porcento<>lastp then
          begin
            lastp:=porcento;
            ProgressBar.Position:=porcento;
            str(porcento:3,s1);
            LbPorc.Caption:=s1+' %';
            LbPorc.repaint;
          end;

        end;
      end;
    end;

    for i1:=1 to 2*lines do
    begin
      for i2 := 1 to nchn do
      begin
        auxr:=reg_arr[i2]^[i1];

        if tapp and (i1<(n_tapper-1)) and ((it<totfr)) then
        begin                                   { does the tapper }
          aux := (n_tapper-1-i1)/(n_tapper-1);
          prov := auxr;
          auxr:=auxr + (prev_point^[i2,i1]-auxr)*(aux-(sin(2*pi*aux)/(2*pi)));
          auxr0:=auxr;
          prev_point^[i2,i1]:= prov;
        end;

        if pt_drv>=(total_pt-n_tapper) then
          auxr:= auxr*(1-cos(pi*(total_pt-pt_drv)/(2*n_tapper)));

        auxr:=auxr/param^.pgeracao[i2].escala_v10;
        if abs(auxr)>1 then auxr:=auxr/abs(auxr);
        regdrd^[ind_buff] := round(32767*auxr); // 32768*auxr/param^.pgeracao[i2].escala_v10);

        inc(ind_buff);
      end;

      if (ind_buff-1)>(size_buff-nchn) then  { escrevo o buffer em disco}
      begin
        escrever_dados_tempo_int(nbuff,fd1,regdrd,fname,true);
        inc(nbuff);
        ind_buff:=1;
      end;

      inc(pt_drv);
    end;

    tapp := false;
    irep := irep + 1;
    if irep>param^.nrepet then
    begin
      irep := 0;
      tapp := true;
    end;
  end;

  if ind_buff>1 then  { escrevo o buffer em disco}
  begin
    escrever_dados_tempo_int(nbuff,fd1,regdrd,fname,true);
    inc(nbuff);
    ind_buff:=1;
  end;


  file_ok:=true;

10:
  close_file(fd1);

  dispose(regdrv);
  dispose(regdrd);
  dispose(sintable);
  for i1:=1 to 16 do
  begin
    dispose(spectr[i1]);
    dispose(reg_arr[i1]);
  end;
  dispose(sav_arr);
  dispose(xarr);
  dispose(yarr);
  dispose(prev_point);

  if not file_ok then erase_file(fname);
end;


// *************************************************************************************************
procedure TRPCCalculo.FormCreate(Sender: TObject);
begin
  top:=150;
  left:=150;
end;

//******************************************************************************
// tipo1=0 - resposta da trf em multiplos arquivos;
// tipo1=1 - drive multiplo
//******************************************************************************
function TRPCCalculo.transf_function:boolean;
label 10;
var
  arqr,arqs,arqd:file;
  regd,regr,regs:ptr_file_head;
  dreg,dregd,dregs :ptr_vetor_dados;
  fname:string;
  tipo_drv,tipo_rsp:integer;

  data_drv1,data_rsp1,data_drv2,data_rsp2:ptr_vetor_dados;

  mfrf:array[1..16] of p_spectrum;

  x2,y2,xarr,yarr,sintable : p_arr8196;
  log2_lines:integer;


  i1,i2,i3,i4:integer;

  s1:string;
  file_ok:boolean;

  nrepeat,lines,nframes:integer;
  npfr,npoint:integer;
  select_frame:boolean;
  aux1,aux2:integer;
  tot_bl,pt_blc,bl_ini,bl_fin,bl_atu,bl1:integer;
  rsp_file_open:boolean;
  use_frame:boolean;
  ind_fr,pt1_atu,ar1,n_fr:integer;
  pos1:integer;

  //fs0,fs1,
  r1,r2,auxr:single;
  a,b,c,d:extended;

  kr1:single;
  porcento,lastp:integer;


begin
  transf_function:=false;

  frf_name:=ChangeFileExt(frf_name,'.FRF');
  resp_name:=ChangeFileExt(resp_name,'');

  file_ok:=false;
  if not Reset_File(arqd,drive_name,true) then exit;

  new(regd);
  file_ok:=ler_header(true,0,arqd,regd,drive_name,tipo_drv);
  if file_ok then file_ok:=Rewrite_File(arqs,frf_name,true);

  if not file_ok then
  begin
    dispose(regd);
    close_file(arqd);
    exit;
  end;

  new(regr);
  new(regs);
  new(sintable);
  new(x2);
  new(y2);
  new(xarr);
  new(yarr);
  new(data_drv1);
  new(data_drv2);
  new(data_rsp1);
  new(data_rsp2);
  for i1:=1 to 16 do new(mfrf[i1]);

  nrepeat := 0;
  if regd^.tipo_arqu >= 20 then nrepeat := regd^.tipo_arqu - 20;
  npfr := trunc(regd^.freq_amo/regd^.df);
  lines:=npfr div 2;
  npoint := regd^.np;

  regs^:=regd^;
  with regs^ do                                   { create drive header }
  begin
    nc2:=nc;
    tipo_arqu:=4;   // FRF
    nframes:=trunc(np/npfr);
    n_fr:=nframes;

    select_frame := false;
    if nrepeat <> 0 then                           { get # of repeats and indep frames }
    begin
      if (nframes > 2) then
      begin
        aux1 := trunc(nframes/(nrepeat+1));
        aux2 := nframes - aux1*(nrepeat+1);
        if aux2 >1 then aux2 := 2 else aux2 := 1;
        n_fr := nframes-trunc(nframes/(nrepeat+1))-aux2;
        select_frame := true;
      end;
    end;

    pt_blc:=(32768 div nc);                     { pontos por bloco }
    tot_bl:=((np-1) div pt_blc) + 1;  { total de blocos do arquivo }

    bl_ini:=0;                                      { bloco que contem o ponto inicial }
    bl_fin:=((np-1) div pt_blc)+1;                    { bloco que contem o ponto final }

    np:=lines;

  end;

  { devo checar se tenho espaco em disco }

  { devo tambem montar um vetor com os canais de controle associados aos DA para poder adquirir + canais }

  file_ok:=false;
  if not escrever_header(arqs,regs,frf_name,true) then goto 10;

  fft_prep(sintable,log2_lines,npfr);

  file_ok:=false;
  for i1:=1 to regd^.nc do
  begin
    for i2:=1 to 16 do fillchar(mfrf[i2]^,sizeof(mfrf[i2]^),0);

    bl_atu:=0;
    bl1:=bl_ini;
    pt1_atu:=0;

    use_frame := true;
    ind_fr := 0;
    ar1:=0;

    rsp_file_open:=false;
    if (tipo1=0) or (i1=1) then
    begin
      if tipo1=0 then
      begin
        str(i1:2,s1); if s1[1]=' ' then s1[1]:='0';
        fname:=resp_name+s1;
      end
      else fname:=resp_name;
      fname:=fname + '.rsp';


      if not Reset_File(arqr,fname,true) then goto 10;
      rsp_file_open:=true;

      if not ler_header(true,0,arqr,regr,fname,tipo_rsp) then goto 10;

      { comparar parametros dos arquivos }

      if (i1=1) then
      begin
        for i2:=1 to regd^.nc do
          regs^.desc_can[i2+64]:=regr^.desc_can[i2];
        if not escrever_header(arqs,regs,frf_name,true) then goto 10;
      end;

    end;

    if not ler_dados_tempo(tipo_drv,regd,data_drv2,bl1,drive_name,arqd,true) then goto 10;
    if not ler_dados_tempo(tipo_rsp,regr,data_rsp2,bl1,fname,arqr,true) then goto 10;

    for i2:=1 to 16 do fillchar(mfrf[i2]^,sizeof(mfrf[i2]^),0);


    // fs0:=regd^.desc_can[i1].escala_v10/32768;

    for i2:= 1 to nframes do
    begin
      bl_atu:=(pt1_atu div pt_blc)+1;                    { bloco que contem o ponto inicial da frame atual }

      if bl_atu<>bl1 then
      begin
        data_drv1^:= data_drv2^;
        data_rsp1^:=data_rsp2^;
        inc(bl1);
        ar1:=0;
        if bl1<bl_fin then
        begin
          if not ler_dados_tempo(tipo_drv,regd,data_drv2,bl1,drive_name,arqd,true) then goto 10;
          if not ler_dados_tempo(tipo_rsp,regr,data_rsp2,bl1,fname,arqr,true) then goto 10;
        end;
      end;

      if select_frame then                         { skip frames with tapper }
      begin
        use_frame:= not ((ind_fr = 0) or (i2=nframes));
        ind_fr := ind_fr + 1;
        if ind_fr > nrepeat then ind_fr := 0;
      end;
      if use_frame then                            { frames without tapper }
      begin

        for i3:=1 to regd^.nc do
        begin
          fillchar (xarr^,sizeof(xarr^),0);    fillchar (yarr^,sizeof(yarr^),0);
          fillchar (x2^,sizeof(x2^),0);        fillchar (y2^,sizeof(y2^),0);

          // fs1:=regr^.desc_can[i3].escala_v10/32768;          já está em unidades de engenharia
          for i4:=1 to npfr do
          begin
            pos1:=(npfr*ar1 + (i4-1))*regr^.nc + i3;
            if pos1>32768 then r1:=data_rsp2^[pos1-32768] else r1:=data_rsp1^[pos1];
            xarr^[i4-1]:=r1; //*fs1;

            pos1:=(npfr*ar1 + (i4-1))*regd^.nc + i1;
            if pos1>32768 then r1:=data_drv2^[pos1-32768] else r1:=data_drv1^[pos1];
            x2^[i4-1]:=r1; // *fs0;
          end;

          FFT_new (xarr,yarr,sintable,log2_lines,npfr,0);                       { calculate FFT on each frame }
          FFT_new (x2,y2,sintable,log2_lines,npfr,0);                       { calculate FFT on each frame }

          for i4:= 0 to lines do
          begin
            a:=x2^[i4];
            b:=-y2^[i4];
            c:=xarr^[i4];
            d:=yarr^[i4];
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
            mfrf[i3]^[i4].a:= mfrf[i3]^[i4].a+r1;
            mfrf[i3]^[i4].b:= mfrf[i3]^[i4].b+r2;
          end;
        end;
      end;
      pt1_atu:=pt1_atu+npfr;
      inc(ar1);
    end;
    if (tipo1=0) then
    begin
      close_file(arqr);
      rsp_file_open:=false;
    end;

    for i2:=1 to regd^.nc do
    begin
      for i3:=0 to lines do
      begin
        mfrf[i2]^[i3].a:= mfrf[i2]^[i3].a/n_fr;
        mfrf[i2]^[i3].b:= mfrf[i2]^[i3].b/n_fr;
      end;
      if not escrever_dados_frequencia (-1,regs,mfrf[i2],frf_name,true,arqs) then goto 10;
    end;
  end;
  file_ok:=true;

10:

  close_file(arqd);
  if rsp_file_open then close_file(arqr);
  close_file(arqs);
  if not file_ok then erase_file(frf_name);

  dispose(regd);
  dispose(regr);
  dispose(regs);
  dispose(sintable);
  dispose(x2);
  dispose(y2);
  dispose(xarr);
  dispose(yarr);
  dispose(data_drv1);
  dispose(data_drv2);
  dispose(data_rsp1);
  dispose(data_rsp2);
  for i1:=1 to 16 do dispose(mfrf[i1]);

end;

// *************************************************************************************************
function TRPCCalculo.Itransfer:boolean;     { Invert FRF }
label 10;
var
  regh:ptr_file_head;
  arqs,arqd:file;
  file_ok:boolean;
  tipo1:integer;
  prv1:channel_ad_cnf;
  ik,i,j,k:integer;
  x1,y1:ptr_arr_inv;
  reg1:p_spectrum;
  pos1:integer;
  I1,I2,I3,I4,I5,I6,I7,I8,ID :arr16;

  nl:integer;
  inv_ok:boolean;

begin
  itransfer:=false;

  frf_name:=ChangeFileExt(frf_name,'.FRF');
  inv_name:=ChangeFileExt(inv_name,'.INV');

  file_ok:=false;
  if not Reset_File(arqd,frf_name,true) then exit;

  new(regh);

  file_ok:=ler_header(true,4,arqd,regh,frf_name,tipo1);

  if file_ok then file_ok:=Rewrite_File(arqs,inv_name,false);

  if not file_ok then
  begin
    dispose(regh);
    close_file(arqd);
    exit;
  end;

  { checar espaco em disco }

   new(x1);
   new(y1);
   new(reg1);

{  inverto os nomes do canais }

  file_ok:=false;
  for ik:=1 to regh^.nc do
  begin
    prv1:=regh^.desc_can[ik];
    regh^.desc_can[ik]:=regh^.desc_can[ik+64];
    regh^.desc_can[ik+64]:=prv1;
  end;

  if not escrever_header(arqs,regh,inv_name,true) then goto 10;

  for i:=1 to regh^.nc do
    for j:=1 to regh^.nc do
    begin
//      pos1:=(i-1)*regh^.nc + j;
      if not ler_dados_frequencia(tipo1,j,i,reg1,regh,frf_name,arqd) then goto 10;

      for k:=0 to regh^.np do
      begin
        x1^[k][i,j]:=reg1^[k].a;
        y1^[k][i,j]:=reg1^[k].b;
      end;
    end;

  nl:=regh^.nc;

  for ik:= 0 to regh^.np do
  begin
    for i:= 1 to nl do
      for j:= 1 to nl do
      begin
        I1[j,i]:= x1^[ik][i,j];    { A }
        I2[j,i]:= y1^[ik][i,j];    { B }
      end;

    inv_ok := inv_mat (I2,nl,I5);    { i5=1/i2 }
    if inv_ok then                   { imag part <>0 }
    begin
      mult_mat(I1,I5,nl,nl,I3);  { I3 = C}
      mult_mat(I2,I5,nl,nl,ID);
      nprod_mat(I3,1,nl,nl,I4);  {I4=C=I3}
      mult_mat(i3,I4,nl,nl,I6);  {I6=C*C}
      ad_mat(I6,ID,nl,nl,I7);
      inv_ok := inv_mat (I7,nl,I8);
      mult_mat(I5,I3,nl,nl,I1);
      mult_mat(I1,I8,nl,nl,I2);   { real }
      mult_mat(I5,I8,nl,nl,I4);
      nprod_mat(i4,-1,nl,nl,I5);   { imag }
    end
    else
    begin
      inv_ok := inv_mat(I1,nl,I2);
      for i:=1 to nl do
        for j:=1 to nl do
          I5[i,j] := 0;    { zero imag part }
    end;
    for i:= 1 to nl do
      for j:= 1 to nl do
      begin
        x1^[ik][i,j]:= I2[j,i];
        y1^[ik][i,j]:= I5[j,i];
      end;
  end;

  for i:=1 to regh^.nc do
    for j:=1 to regh^.nc do
    begin
      for k:=0 to regh^.np do
      begin
        reg1^[k].a:= x1^[k][i,j];
        reg1^[k].b:= y1^[k][i,j];
      end;
      if not escrever_dados_frequencia(-1,regh,reg1,inv_name,true,arqs) then goto 10;
    end;

  file_ok:=true;
10:

  close_file(arqs);
  close_file(arqd);
  if not file_ok then erase_file(frf_name);

  dispose(regh);
  dispose(x1);
  dispose(y1);
  dispose(reg1);

  itransfer:=file_ok;
end;

// *************************************************************************************************
function TRPCCalculo.zero_clip_expend_bands:boolean;
label 10;
var
  xarr,yarr,xarr1,sintable,sintable2 : p_arr8196;
  log2_lines,log2_lines2:integer;
  file_ok:boolean;
  ftrf,ztrf:file;
  regf:ptr_file_head;
  regd:p_spectrum;

  tipo1,t_row,t_col:integer;
  i1,i2,i3,i4,nbd,pos1,npoints,nbands:integer;
  u_clip:boolean;                { seto por enquanto com true porque sempre clip. no futuro posso deixar setar }
  bdi,bdf:integer;
  maxampl,auxd:extended;

  kr1,deltf:single;
  porcento,lastp:integer;
  s1:string;


begin
  zero_clip_expend_bands:=false;
  inv_name:=ChangeFileExt(inv_name,'.INV');
  exp_name:=ChangeFileExt(exp_name,'.EXP');

  file_ok:=false;
  if not Reset_File(ftrf,inv_name,true) then exit;

  new(regf);

  file_ok:=ler_header(true,4,ftrf,regf,inv_name,tipo1);
  if file_ok then file_ok:=Rewrite_File(ztrf,exp_name,true);

  if not file_ok then
  begin
    dispose(regf);
    close_file(ftrf);
    exit;
  end;

  file_ok:=false;

  new(xarr);
  new(yarr);
  new(xarr1);
  new(regd);
  new(sintable);
  new(sintable2);

  t_row:=regf^.nc;
  t_col:=regf^.nc2;   if t_col=0 then t_col:=t_row;
  nbands:=regf^.np;
  npoints:=2*nbands;

  deltf := regf^.df;

  regf^.df := regf^.df/2;
  regf^.np:=2*regf^.np;
  regf^.tipo_arqu:=5;

  if not escrever_header(ztrf,regf,exp_name,true) then goto 10;

  fft_prep(sintable,log2_lines,npoints);
  fft_prep(sintable2,log2_lines2,2*npoints);

  kr1:=100/(t_row*t_col);
  lastp:=0;

  for i1 :=1 to t_row do
  begin
    for i2 := 1 to t_col do
    begin

      // Read inverse FRF

//      pos1:=(i1-1)*regf^.nc + i2;
//      if not ler_dados_frequencia(tipo1,pos1,pos1,regd,regf,inv_name,ftrf) then goto 10;
      if not ler_dados_frequencia(tipo1,i2,i1,regd,regf,inv_name,ftrf) then goto 10;

      fillchar(xarr^,sizeof(xarr^),0);
      fillchar(yarr^,sizeof(yarr^),0);
      fillchar(xarr1^,sizeof(xarr1^),0);

      {* zerar as bandas *}

      u_clip:=true;
      maxampl := 1e30;
      nbd:=0;

      for i3:=1 to zeror^[i2].zband do
      begin
        bdi:=round((zeror^[i2].zeroband[i3,1])/deltf);
        bdf:=round((zeror^[i2].zeroband[i3,2])/deltf);
        if bdi>nbands then bdi:=nbands;
        if bdf>nbands then bdf:=nbands;
        if u_clip then
        begin
          for i4:=nbd to bdi-1 do
          begin
            xarr1^[i4] := sqrt(sqr(regd^[i4].a)+sqr(regd^[i4].b));
            if xarr1^[i4]<maxampl then maxampl := xarr1^[i4];
          end;
        end;
        for i4:= bdi to bdf do
        begin
          regd^[i4].a := ABS_ZERO;
          regd^[i4].b := 0;
        end;
        nbd:=bdf+1;
      end;

      if u_clip then  { clip }
      begin
        if nbd<nbands then
        begin
          for i4:=nbd to nbands do
          begin
            xarr1^[i4] := sqrt(sqr(regd^[i4].a)+sqr(regd^[i4].b));
            if (xarr1^[i4]<maxampl) then maxampl := xarr1^[i4];
          end;
        end;

        nbd:=0;
        maxampl := maxampl*exp(zeror[i2].clipf*ln(10));
        for i3:=1 to zeror^[i2].zband do
        begin
          bdi:=trunc((zeror^[i2].zeroband[i3,1]-deltf*0.1)/deltf)+1;
          bdf:=trunc(zeror^[i2].zeroband[i3,2]/deltf);
          if bdi>nbands then bdi:=nbands;
          if bdf>nbands then bdf:=nbands;
          for i4:=nbd to bdi-1 do
            if (xarr1^[i4] > maxampl) and (i1<>i2) then
            begin
              auxd := maxampl/xarr1^[i4];
              regd^[i4].a := regd^[i4].a*auxd;
              regd^[i4].b := regd^[i4].b*auxd;
            end;

          nbd:=bdf+1;
        end;

        if nbd<nbands then
        begin
          for i3:=nbd to nbands do
            if (xarr1^[i3] > maxampl) and (i1<>i2) then
            begin
              auxd := maxampl/xarr1^[i3];
              regd^[i3].a := regd^[i3].a*auxd;
              regd^[i3].b := regd^[i3].b*auxd;
            end;
        end;
      end;

      for i3 := 0 to nbands do
      begin
        xarr^[i3]:=regd^[i3].a;
        yarr^[i3]:=regd^[i3].b;
        if (abs(xarr^[i3]) < ABS_ZERO) then xarr^[i3] := ABS_ZERO;
        if (abs(yarr^[i3]) < ABS_ZERO) then yarr^[i3] := 0;
      end;

      ifrf_hann( xarr, yarr, nbands);                              // Hann in frequency domain, in place.
      FFT_new( xarr, yarr, sintable, log2_lines, npoints, 1);      // IFRF Expand

      for i3 := 0 to nbands-1 do xarr^[i3] := xarr^[i3] / npoints; // expand impulse response
      for i3 := nbands to 2*nbands-1 do xarr^[npoints+i3] := xarr^[i3] / npoints;
      for i3 := nbands to 3*nbands-1 do xarr^[i3] := 0;

      FFT_new( xarr, yarr, sintable2, log2_lines2, 2*npoints, 0);            { FRF }

      for i3 := 0 to npoints do
      begin
        regd^[i3].a:=xarr^[i3];
        regd^[i3].b:=yarr^[i3];
      end;

      if not escrever_dados_frequencia(-1,regf,regd,exp_name,true,ztrf) then goto 10;

      porcento:=round(((i1-1)*t_col+i2)*kr1);
      if porcento<>lastp then
      begin
        lastp:=porcento;
        ProgressBar.Position:=porcento;
        str(porcento:3,s1);
        LbPorc.Caption:=s1+' %';
        LbPorc.repaint;
      end;

    end;
  end;

  file_ok:=true;
10:

  close_file(ztrf);
  close_file(ftrf);
  if not file_ok then erase_file(exp_name);


  dispose(sintable);
  dispose(sintable2);
  dispose(regf);
  dispose(xarr);
  dispose(xarr1);
  dispose(yarr);
  dispose(regd);

  zero_clip_expend_bands:=file_ok;
end;

// *************************************************************************************************
function TRPCCalculo.Calcular_Geracao_Aleatoria(P0:Ptr_ParametrosGeracao):boolean;
var s0:string;
    i1,i2:integer;
begin
  param:=p0;
  s0:=Param.fname+'.DRI';
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  ArqName.Caption:=s0;
  Caption:='Geração de Sinal Aleatório';
  lbPorc.Caption:='';

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=1;

  Timer1.Enabled:=true;
  showModal;
  Calcular_Geracao_Aleatoria:=calc_ok;
end;

// *************************************************************************************************
function TRPCCalculo.Calcular_transf_function(tp1:byte;drv_nm,rsp_nm,frf_nm:string):boolean;
var s0:string;
    i1,i2:integer;
begin
  tipo1:=tp1;
  drive_name:=drv_nm;
  resp_name:=rsp_nm;
  frf_name:=frf_nm;

  s0:=frf_name;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  ArqName.Caption:=s0;
  Caption:='Geração da Função da Transferência';
  lbPorc.Caption:='';

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=2;

  Timer1.Enabled:=true;
  showModal;
  Calcular_transf_function:=calc_ok;
end;

// *************************************************************************************************
function TRPCCalculo.Calcular_ITransfer(frf_nm,Inv_nm:string; echo:boolean):boolean;
var s0:string;
    i1,i2:integer;
begin
  frf_name:=frf_nm;
  Inv_Name:=Inv_nm;

  s0:=frf_name;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  ArqName.Caption:=s0;
  Caption:='Cálculo da Inversa da Função de Transferência';
  lbPorc.Caption:='';

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=3;
  echo1:=echo;

  Timer1.Enabled:=true;
  showModal;
  Calcular_ITransfer:=calc_ok;
end;

// *************************************************************************************************
function TRPCCalculo.Calcular_zero_clip(Inv_nm,exp_nm:string; zr:ptr_zero_arr):boolean;
var s0:string;
    i1,i2:integer;
begin
  Inv_Name:=Inv_nm;
  exp_name:=exp_nm;
  zeror:=zr;

  s0:=inv_name;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  ArqName.Caption:=s0;
  Caption:='Removendo Bandas da Inversa da Função de Transferência';

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=4;

  Timer1.Enabled:=true;
  showModal;
  Calcular_zero_clip:=calc_ok;
end;

// *************************************************************************************************
procedure TRPCCalculo.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=false;
  case Ntipo_calculo of
    1:calc_ok := Gerar_Sinal_Aleatorio;
    2:calc_ok := transf_function;
    3:calc_ok := Itransfer;
    4:calc_ok := zero_clip_expend_bands;
    5:calc_ok := Convolucao;
    6:calc_ok := Erro_Loop
  end;
  ModalResult:=MrOk;

end;

// *************************************************************************************************
function TRPCCalculo.Calcular_Convolucao(opt1:byte; des_nm, exp_nm, drv_nm: string;g0: word_arr16; desc: arr_string10): boolean;

var s0,s1:string;
    i1,i2:integer;
begin

  Tipo1:=opt1;
  resp_name:=des_nm;
  exp_name:=exp_nm;
  drive_name:=drv_nm;
  for i1:=1 to 16 do ganho[i1]:=g0[i1]/100;          // passo de porcento para multiplicador
  descricao:=desc;

  s0:=drive_name;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  if (opt1=0) then Caption:='Filtrando Resposta'
  else Caption:='Criando Drive Inicial';

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=5;

  Timer1.Enabled:=true;

  showModal;

  Calcular_Convolucao:=calc_ok;

end;

// *************************************************************************************************
function TRPCCalculo.Convolucao:boolean;
label 10;
var
  xy_exp:array [1..16,1..16] of p_spectrum;
  d1,d2,dx:ptr_vetor_dados;

  x_out,y_out,ovlap,fr_atual:array[1..16] of p_arr8196;
  x_in,y_in,sintable:p_arr8196;


  fExp,fDrv,fDes:file;
  regExp,regDrv,RegDes:ptr_file_head;

  file_ok:boolean;
  tipoE,tipoD,err1,iFr,nFr,npt_fr,npt_fr2,npoints,n_tapper:integer;
  ar1,pt1_atu,pt_blc,bl_atu,bl_tot,bl_last,PosOut:integer;
  s1:string;

  i1,pos1,aux1,iCol,iLin, tCol,tLin:integer;

  log2_lines:integer;
  pi_2,r1,x1,y1,a,b,c,d:double;

  porcento,lastp:integer;

  minimum,maximum,mean,rms: array [1..128] of extended;
  pmin,pmax:array[1..128] of integer;


begin
  convolucao:=false;
  file_ok:=false;
  if not Reset_File(fExp,exp_name,true) then exit;
  if not Reset_File(fDes,resp_name,true) then
  begin
    close_file(fExp);
    exit;
  end;

  fillchar(minimum,sizeof(minimum),0);
  fillchar(maximum,sizeof(maximum),0);
  fillchar(mean,sizeof(mean),0);
  fillchar(rms,sizeof(rms),0);
  fillchar(pmin,sizeof(pmin),0);
  fillchar(pmax,sizeof(pmax),0);

  new(RegExp);
  new(RegDes);
  new(RegDrv);

  file_ok:=ler_header(true,4,fExp,regExp,exp_name,tipoE);
  if File_ok then file_ok:= ler_header(true,4,fDes,regDes,Resp_name,tipoD);

  npt_fr:=round(RegDes^.freq_amo/regDes^.df);  // *** number of points per analysis frame ***

  // checando os parametros dos arquivos
  err1 := 0;
  if (abs(regExp^.freq_amo - regDes^.freq_amo)>1e-3) then err1 := 1
  else if regExp^.dt<>regDes^.dt then err1 := 2
  else if regExp^.nc<>regDes^.nc then err1 := 3
  else if regExp^.np<>npt_fr  then err1 := 4;

  if err1>0 then
  begin
    case err1 of
      1:s1:='Freqüências de amostragem';
      2:s1:='Intervalos de Amostragem';
      3:s1:='Numero de Canais';
      4:s1:='Número de Bandas';
    end;
    s1:=s1+' incompativeis (F.Transf e Desejado)';
    mensagem_erro(7100,s1,'Favor Verificar os Arquivos.');
    file_ok:=false;
  end;

  if file_ok then file_ok:= Rewrite_File(fDrv,Drive_name,true);

  if not file_ok then
  begin
    dispose(regExp);   close_file(fExp);
    dispose(regDes);   close_file(fDes);
    dispose(regDrv);
    exit;
  end;

  // arquivos OK e pronto para comecar

  npt_fr2:=npt_fr div 2;
  npoints:=2*npt_fr;
  n_tapper := npt_fr div 4;              // number of points to taper

  nfr:=trunc(RegDes^.np/npt_fr);         // *** number of frames for analysis

  pt_blc:=(32768 div regDes^.nc);            // pontos por bloco
  bl_tot:=((RegDes^.np-1)div pt_blc) + 1;    // total de blocos do arquivo }

  tLin:=regExp^.nc;                                 // canais do drive
  tCol:=regExp^.nc2;   if tCol=0 then tCol:=tLin;   // canais do desejado


  file_ok:=false;
  regDrv^:=RegDes^;
  regDrv^.nc:=RegExp^.nc;
  regDrv^.ident:= 'RPCWR1';               // valor dos canais real
  if (tipo1=1) then // alterar as descrições dos canais
  begin
    for i1:=1 to regDrv^.nc do regdrv^.desc_can[i1]:=regExp^.desc_can[64+i1];
  end;


  for iLin:=1 to tLin do
  begin
    new(x_out[iLin]);
    new(y_out[iLin]);
    new(ovlap[iLin]);
    new(fr_atual[iLin]);
    for iCol:=1 to tCol do new(xy_exp[ilin,icol]);  // aloco memoria
  end;
  new(x_in);
  new(y_in);
  new(d1);
  new(d2);
  new(dx);
  new(SinTable);

  if not escrever_header(fDrv,regDrv,Drive_Name,true) then goto 10;

  if (tipo1=0) then // filtro de canal
  begin
    for iLin:=1 to tLin do        // leio a expandida para memoria
      for iCol:=1 to tCol do
      begin
        fillchar(xy_exp[iLin,iCol]^,sizeof(xy_exp[iLin,iCol]^),0);
        if (iLin=iCol) then
          if not ler_dados_frequencia(tipoE,iCol,1,xy_exp[iLin,iCol],regExp,exp_name,fExp) then goto 10;
      end;
  end
  else
  begin  // convolução
    for iLin:=1 to tLin do        // leio a expandida para memoria
      for iCol:=1 to tCol do
      begin
        fillchar(xy_exp[iLin,iCol]^,sizeof(xy_exp[iLin,iCol]^),0);
        if not ler_dados_frequencia(tipoE,iLin,iCol,xy_exp[iLin,iCol],regExp,exp_name,fExp) then goto 10;
      end;
  end;

  FFT_prep(sintable,log2_lines,npoints);

  bl_last:=0;
  if not ler_dados_tempo(tipoD,RegDes,d2,bl_last,Resp_Name,fDes,true) then goto 10;

  pt1_atu:=0;
  pi_2:=pi/2;
  ar1:=pt1_atu;

  PosOut:=0;
  lastp:=0;
  for ifr:=1 to nFr do
  begin
    bl_atu:=(pt1_atu div pt_blc)+1;                    { bloco que contem o ponto inicial da frame atual }

    if bl_atu<>bl_last then
    begin
      d1^:= d2^;
      ar1:=(ifr-1)*npt_fr - (bl_last*pt_blc);
      inc(bl_last);

      if bl_last<bl_tot then
        if not ler_dados_tempo(tipoD,RegDes,d2,bl_last,Resp_Name,fDes,true) then goto 10;
    end;

              
    for ilin := 1 to tlin do
    begin
      fillchar(x_out[iLin]^,sizeof(x_out[iLin]^),0);  //  Initialize (xdrv[*]^,ydrv[*]^) *}
      fillchar(y_out[iLin]^,sizeof(y_out[iLin]^),0);  //  Initialize (xdrv[*]^,ydrv[*]^) *}
    end;

    for icol := 1 to tCol do
    begin
      fillchar(x_in^,sizeof(x_in^),0);  //  Initialize (xdrv[*]^,ydrv[*]^) *}
      fillchar(y_in^,sizeof(y_in^),0);  //  Initialize (xdrv[*]^,ydrv[*]^) *}

      for i1:=1 to npt_fr do
      begin
        pos1:=(ar1 + (i1-1))*tCol;
        if (pos1+tCol)>32768 then
        begin
          pos1:=pos1 - pt_blc*tCol;
          r1:=d2^[pos1+iCol];
        end
        else r1:=d1^[pos1+iCol];

        x_in^[i1+npt_fr2-1]:=r1*ganho[iCol];
      end;

      FFT_new (x_in,y_in,sintable,log2_lines,npoints,0);                       { calculate FFT on each frame }

      for iLin:=1 to tLin do
      begin
        if ((tipo1=0) and (iLin=iCol)) or (Tipo1=1) then
        begin

          // Expanded drv spectrum = sum over (expanded rsp spectrum times exp matrix).
          for i1:= 0 to npt_fr do
          begin    // i1 loop over expanded spectral lines
            a:=xy_exp[iLin,icol]^[i1].a;
            b:=xy_exp[iLin,icol]^[i1].b;
            c:=x_in^[i1];
            d:=y_in^[i1];
            x1:=(a*c-b*d)/npoints;
            y1:=(a*d+b*c)/npoints;
            if abs(x1)<ABS_ZERO then x1 := ABS_ZERO;
            if abs(y1)<ABS_ZERO then y1 := ABS_ZERO;
            x_out[iLin]^[i1] := x_out[iLin]^[i1] + x1;
            y_out[iLin]^[i1] := y_out[iLin]^[i1] + y1;
          end;    // i1 loop over expanded spectral lines
         end;
      end;
    end;

    for iLin:=1 to tLin do
    begin
      FFT_new(x_out[iLin],y_out[iLin],sintable,log2_lines,npoints,1);  // Inverse FFT:  get expanded time history frame. *}

      if (ifr = 1) then
      begin  {ifr=1}
        {* Taper the initial half frame. *}
        { Note that xdrv[drvchn]^[1]...xdrv[drvchn]^[nbl div 2] }
        { contains the leading half-frame, which gets discarded. }
        { Hence the taper starts at xdrv[drvchn]^[1+(nbl div 2)].}
        for i1 := 0 to n_tapper-1 do  { Tapper na 1 frame }
        begin {taper beginning of first frame}
          aux1 := npt_fr2+i1;
          x_out[iLin]^[aux1]:=x_out[iLin]^[aux1]*(1-sin((pi*i1/n_tapper)+pi/2))/2;
        end; {taper beginning of first frame}
      end  { ifr=1; first frame}
      else
      begin     { ifr<>1 }
        {* Overlap-add.  (ovlap array contains data from prior frame). *}
        for i1 := 0 to npt_fr-1 do
          x_out[iLin]^[i1] := x_out[iLin]^[i1] + ovlap[iLin]^[i1];
      end;      { ifr<>1 }

     {* Save data for overlap-add with next frame. *}
      for i1 := 0 to npt_fr-1 do  ovlap[iLin]^[i1] := x_out[iLin]^[i1+npt_fr];

      fr_atual[iLin]^:=x_out[iLin]^;
    end;

    // escrevo os dados do bloco de saida

    if ifr=1 then aux1:= npt_fr2+1 else aux1:=1;

    for i1:=aux1 to npt_fr do
    begin
      for iLin:=1 to tLin do
      begin
        r1:=fr_atual[iLin]^[i1-1];
        inc(PosOut);
        dx^[PosOut]:=r1;

        // calcular estatisticas

        if r1>maximum[iLin] then begin maximum[iLin]:=r1; pmax[iLin]:=pt1_atu+i1; end;
        if r1<minimum[iLin] then begin minimum[iLin]:=r1; pmin[iLin]:=pt1_atu+i1; end;

        mean[iLin]:=mean[iLin]+r1;
        rms[iLin]:=rms[iLin]+sqr(r1);
      end;

      if (PosOut+tLin)>32768 then // escrevo o bloco
      begin
        if not escrever_dados_tempo (-1,fDrv,dx,drive_name,true) then goto 10;
        PosOut:=0;
        fillchar (dx^,sizeof(dx^),0);
      end;
    end;

    pt1_atu:=pt1_atu+npt_fr;
    ar1:=ar1+npt_fr;

    porcento:=round((iFr-1)*100/nfr);
    if porcento<>lastp then
    begin
      lastp:=porcento;
      ProgressBar.Position:=porcento;
      str(porcento:3,s1);
      LbPorc.Caption:=s1+' %';
      LbPorc.repaint;
    end;
  end;

  // escrever o ultimo bloco

  for iLin:=1 to tLin do
  begin
    for i1 := 0 to n_tapper-1 do
    begin  // point loop over points in taper
      aux1 := npt_fr2-n_tapper+i1;
      ovlap[iLin]^[aux1]:= ovlap[iLin]^[aux1] * (1+sin((pi*i1/n_tapper)+pi/2))/2;
    end;  // point loop over points in taper}
    for i1:=0 to npt_fr2-1 do fr_atual[iLin]^[i1]:=ovlap[iLin]^[i1];
  end;

  for i1:=1 to npt_fr do
  begin
    for iLin:=1 to tLin do
    begin
      inc(PosOut);
      dx^[PosOut]:=fr_atual[iLin]^[i1-1];
    end;

    if (PosOut+tLin)>32768 then { escrevo o bloco }
    begin
      if not escrever_dados_tempo (-1,fDrv,dx,Drive_name,true) then goto 10;
      PosOut:=0;
      fillchar (dx^,sizeof(dx^),0);
    end;
  end;

  if posOut>0 then  { salvo dados arquivo 2 }
    if not escrever_dados_tempo (-1,fDrv,dx,Drive_name,true) then goto 10;


  // salvar as estatísticas no header do arquivo
  for i1:=1 to regDrv^.nc do
  begin
    with regDrv^.desc_can[i1] do
    begin
      dt_min:=pmin[i1];
      dt_max:=pmax[i1];

      mean[i1]:=mean[i1]/regDrv^.np;
      rms[i1]:=rms[i1]/regDrv^.np;


      stat[1] := minimum[i1];
      stat[2] := maximum[i1];
      stat[3] := mean[i1];
      stat[4] := abs(rms[i1]-sqr(mean[i1]));
      stat[5] := sqrt(rms[i1]);
      if stat[2]-stat[3] > stat[3]-stat[1] then stat[6] := stat[2]-stat[3] else stat[6] := stat[3]-stat[1];
      if abs(stat[4])<ABS_ZERO then stat[6] := 0 else stat[6] := stat[6]/sqrt(abs(stat[4]));

    end;
  end;
  if not escrever_header(fDrv,regDrv,Drive_Name,true) then goto 10;


  File_ok:=true;
  
10:

  for iLin:=1 to tLin do
  begin
    dispose(x_out[iLin]);
    dispose(y_out[iLin]);
    dispose(ovlap[iLin]);
    dispose(fr_atual[iLin]);
    for iCol:=1 to tCol do dispose(xy_exp[ilin,icol]);
  end;

  dispose(x_in);
  dispose(y_in);

  dispose(d1);
  dispose(d2);
  dispose(dx);

  dispose(SinTable);

  dispose(regExp);   close_file(fExp);
  dispose(regDes);   close_file(fDes);
  dispose(regDrv);   close_file(fDrv);

  if not file_ok then erase_file(drive_name);

  Convolucao:=file_ok;

end;

// *************************************************************************************************
function TRPCCalculo.Erro_Loop: boolean;
var i0,i1,i2,k1:integer;
    hd1,hd2,hd_out:ptr_file_head;
    fl1,fl2,fl_out:file;
    tp1,tp2,tp3:integer;
    d1,d2:ptr_vetor_dados;

    err1:integer;
    s1,s2:string;

    pos1,pos2:integer;
    tot_bl,pt_blc,pt_last:integer;
    NErro:integer;

    auxr:stat_type;

    r1:single;
    minimum,maximum,mean,rms: array [1..128] of extended;
    pmin,pmax:array[1..128] of integer;

    porcento,lastp:integer;
    File_OK:boolean;

begin
  new(hd1);
  new(hd2);
  new(hd_out);

  new(d1);
  new(d2);
  File_ok:=false;

  fillchar(minimum,sizeof(minimum),0);
  fillchar(maximum,sizeof(maximum),0);
  fillchar(mean,sizeof(mean),0);
  fillchar(rms,sizeof(rms),0);
  fillchar(pmin,sizeof(pmin),0);
  fillchar(pmax,sizeof(pmax),0);

  if rewrite_file(fl_out,out_name,false) then
  begin
    if reset_file(fl1,in1_name,true) then
    begin
      if ler_header(true,0,fl1,hd1,in1_name,tp1) then
      begin
        if reset_file(fl2,in2_name,true) then
        begin
          if ler_header(true,0,fl2,hd2,in2_name,tp2) then
          begin
            err1:=0;
            if (hd1^.nc<>hd1^.nc) then err1:=1
            else if (hd1^.dt<>hd1^.dt) then err1:=2
            else if (hd1^.np<>hd1^.np) then err1:=3;

            if err1>0 then
            begin
              case err1 of
                1:s1:='Com Total de Canais Diferentes.';
                2:s1:='Com Taxas de amostragem diferentes';
                3:s1:='Com Duracao Total Incompativel.';
               end;
               if (tipo1=0) then s2:='Arquivo de Resposta do Loop e Sinal Desejado.'
               else s2:='Arquivo de Comando e Correção,';

              mensagem_Erro(2501,s2,s1+' Favor Verificar!!');
            end;
            File_ok:=(err1=0);
          end;
        end;
      end
    end;
  end;


  hd1^.ident:= 'RPCWR1';               // valor dos canais real
  if File_ok then File_ok := escrever_header(fl_out,hd1,out_name,true);

  if File_ok then
  begin

    pt_blc:=(32768 div hd1^.nc);                    { pontos por bloco }
    tot_bl:=((hd1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
    pt_last:=hd1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

    fillchar (d1^,sizeof(d1^),0);
    fillchar (d2^,sizeof(d2^),0);

    for i1:=1 to hd1^.nc do
    begin
      minimum[i1]:=1e100;     maximum[i1]:=-1e100;    mean[i1]:=0;    rms[i1]:=0;
      pmin[i1]:=0;            pmax[i1]:=0;
    end;

    if (tipo1=0) then k1:=-1 else k1:=1;    // se for cálculo do erro - subtraio, senão estou somando a correção ao drive

    pos2:=0;
    lastp:=0;
    NErro:=0;
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tp1,hd1,d1,i0,in1_name,fl1,true) then NErro:=1
      else
        if not ler_dados_tempo(tp2,hd2,d2,i0,in2_name,fl2,true) then NErro:=2
        else
        begin

          if i0=(tot_bl-1) then pt_blc:=pt_last;

          for i1:= 1 to pt_blc do
          begin
            pos1:= (i1-1)*hd1^.nc;
            inc(pos2);
            for i2:= 1 to hd1^.nc do
            begin
              r1:=d1^[pos1+i2] + k1*d2^[pos1+i2];
              d2^[pos1+i2]:=r1;

              // calcular estatisticas

              if r1>maximum[i2] then begin maximum[i2]:=r1; pmax[i2]:=pos2; end;
              if r1<minimum[i2] then begin minimum[i2]:=r1; pmin[i2]:=pos2; end;

              mean[i2]:=mean[i2]+r1;
              rms[i2]:=rms[i2]+sqr(r1);
            end;
          end;
        end;

      if (NErro=0) then
        if not escrever_dados_tempo (i0+1,fl_out,d2,out_name,true) then NErro:=5;

      if NErro>0 then
      begin
        Nerro:=10;
        break;
      end;

      porcento:=round( i0 * 100/ tot_bl);
      if porcento<>lastp then
      begin
        lastp:=porcento;
        ProgressBar.Position:=porcento;
        str(porcento:3,s1);
        LbPorc.Caption:=s1+' %';
        LbPorc.repaint;
      end;
    end;


    if (NErro=0) then        // salvar as estatísticas no header do arquivo
    begin
      for i1:=1 to hd1^.nc do
      begin
        with hd1^.desc_can[i1] do
        begin
          dt_min:=pmin[i1];
          dt_max:=pmax[i1];

          mean[i1]:=mean[i1]/hd1^.np;
          rms[i1]:=rms[i1]/hd1^.np;

          stat[1] := minimum[i1];
          stat[2] := maximum[i1];
          stat[3] := mean[i1];
          stat[4] := abs(rms[i1]-sqr(mean[i1]));
          stat[5] := sqrt(rms[i1]);
          if stat[2]-stat[3] > stat[3]-stat[1] then stat[6] := stat[2]-stat[3] else stat[6] := stat[3]-stat[1];
          if abs(stat[4])<ABS_ZERO then stat[6] := 0 else stat[6] := stat[6]/sqrt(abs(stat[4]));

        end;
      end;
      if not escrever_header(fl_out,hd1,out_name,true) then NErro:=6;
    end;
    File_ok:= (NErro=0);
  end;

  close_file(fl1);
  close_file(fl2);
  close_file(fl_out);
  if not File_ok then erase_file(out_name);

  dispose(d1);
  dispose(d2);

  dispose(hd1);
  dispose(hd2);
  dispose(hd_out);

  Erro_Loop:=File_ok;

end;

// *************************************************************************************************
function TRPCCalculo.Calcular_Erro_Drive(tp1,n1:byte; nm1, nm2: string): boolean;
var s0,s1:string;
    i1,i2:integer;

begin
  in1_name:=nm1;
  in2_name:=nm2;
  case tp1 of
    0: out_name:=changeFileExt(nm2,'.ERR');
    1:begin
        out_name:=changeFileExt(nm1,'');
        str(n1:2,s1); if (n1<10) then s1[1]:='0';
        SetLength(out_name,length(out_name)-3);
        out_name:=out_name+'_'+s1;
        out_name:= changeFileExt(out_name,'.DRI');
      end;
    2:begin
        in1_name:= changeFileExt(nm1,'.DRI');
        in2_name:= changeFileExt(nm1,'');
        in2_name:= in2_name+'a';
        in2_name:= changeFileExt(in2_name,'.COR');
        out_name:=changeFileExt(nm2,'.DRI');

      end;
  end;

  tipo1:=tp1;
  loop1:=n1;

  s0:=resp_name;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  str(n1:3,s1);
  ArqName.Caption:=s0;
  if (tp1=0) then Caption:='Calculando Erro da Resposta'+s1
  else Caption:='Calculando Drive Corrigido '+s1;

  ProgressBar.Position:=0;
  calc_ok:=false;
  NTipo_Calculo:=6;

  Timer1.Enabled:=true;

  showModal;

  Calcular_Erro_Drive:=calc_ok;

  if (Calc_OK and (tp1=1)) then LastFileName[2]:=out_name;


end;








end.

