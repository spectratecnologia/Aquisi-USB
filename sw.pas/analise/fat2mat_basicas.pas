unit fat2mat_basicas;

interface
uses structure;



procedure inicializar_registro_tensao    (var regc:reg_tensao);
procedure inicializar_registro_deformacao(var regc:reg_deformacao);
procedure inicializar_header_Fat2Mat     (var regc:fat2Mat_head);

{
function  ler_header_Fat2Mat   (regc:ptr_Fat2Mat_head; get_fname:boolean):boolean;
procedure gravar_header_Fat2Mat(regc:ptr_Fat2Mat_head; get_fname:boolean);

function  acessar_registro_tensao    (is_read:boolean; pos1:integer; var regc:reg_tensao):boolean;
function  acessar_registro_deformacao(is_read:boolean; pos1:integer; var regc:reg_deformacao):boolean;
}
function  Ler_lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
function  gravar_lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;


function calcula_dano_banda0( reg_f2m: ptr_Fat2Mat_head;
                              reg_sig: ptr_reg_tensao;
                              reg_def: ptr_reg_deformacao;
                              ncic:longint; min1,max1:single):single;
procedure corrige_curva_kf( reg_f2m: ptr_Fat2Mat_head; reg_sig: ptr_reg_tensao);
procedure Calcular_dano ( reg_f2m: ptr_Fat2Mat_head;
                          reg_sig: ptr_reg_tensao;
                          reg_def: ptr_reg_deformacao;
                          regr:ptr_rain_type;
                          n_repet:integer;
                          var max_ampl_rain,max_ampl_dano,danot:single);

implementation

uses file_io,dialogos_uteis,dialogs,graphics;

procedure inicializar_registro_tensao    (var regc:reg_tensao);
var i1:integer;
begin
  with regc do
  begin

    codigo:='';
    descricao:='';
    unid_b    :='ustrain';
    arq_bmp_ok:=false;
    arq_bmp   :='';

    // analise por tensao

    E1:=0;               // modulo de elasticidade do material da junta
    ni:=0;               // coeficiente de poisson
    sig_esc:=0;          // tensao de escoamento do material principal
    sig_rup:=1500;          // tensao de ruptura do material principal
    sig_lf1:=500;          // tensao limite de fadiga (p/ R=0)
    sig_gd_lf1:=250;
    n_cicles1:=2000000;  // Num. de ciclos de d1
    sig_lf2:=0;          // tensao limite de fadiga do ponto p/ definir a inclinacao 2 da curva
    sig_gd_lf2:=0;
    n_cicles2:=10000000; //  Num. de ciclos de d2
    sn_slope_b1:=0.25;      // inclinacao da reta 1 da curva
    sn_slope_b2:=0;      // inclinacao da reta 2 da curva
    mgd_slope_m:=1;      // coef. M para goodman modificado
    d_padrao:=0;         // desvio padrao do ensaio

    for i1:=1 to 50 do reserv0[i1]:=0;
  end;
end;

procedure inicializar_registro_deformacao(var regc:reg_deformacao);
begin
  with regc do
  begin
    codigo:='';
    descricao:='';
    unid_b    :='ustrain';
    arq_bmp_ok:=false;
    arq_bmp   :='';

    // analise por deformacao

    n1:=0.14;          // n' - era 0.2
    k1:=490;           // k' - era 1200
    E1:=207000;        // E - modulo de elasticidade do material

    def_Ef:=0.15;     // E'f - coef. de ductilidade a fadiga - era 0.26
    c1:=-0.43;        // c   - expoente de ductilidade a fadiga  - era -0.47
    sig_lf:=579;      // tensao limite de fadiga                 - era 917
    b1:=-0.09;        // b   - inclinacao da reta de fadiga elastica - era-0.095
    def_max:=0.15;
    d_padrao:=0;

  end;
end;

procedure inicializar_header_Fat2Mat (var regc:fat2Mat_head);
var i1:integer;
begin
  with regc do
  begin
    ident := 'F2M001';
    for i1:=1 to 10 do descricao[i1]:='';

    BackColor:=clwhite;
    ScaleColor:=clblack;
    GridColor:=clLtGray;
    with Fonte0 do
    begin
      Fonte:=0;              { MainTitleFont }
      Negrito:=false;        { MainTitleBold }
      Italico:=false;        { MainTitleItalic }
      Sublinhado:=false;     { MainTitleUnderLine }
      Cor:=clblack;
    end;

    tipo_bar:=0;          // 0 - cheio; 1 -vazio
    for i1:=1 to 20 do arr_color[i1]:=clblue;
    arr_color[ 1]:=clDkGray;
    arr_color[ 2]:=clGray;
    arr_color[ 3]:=clMaroon;
    arr_color[ 4]:=clBlue;
    arr_color[ 5]:=clNavy;
    arr_color[ 6]:=clGreen;
    arr_color[ 7]:=clOlive;
    arr_color[ 8]:=clRed;
    arr_color[ 9]:=clRed;
    arr_color[10]:=clRed;

    tipo_analise:=0;

    fator_kt:=1;

//    kt_sig:=1;
//    kt_def:=1;
    lim_kt1:=0.1;
    lim_kt2:=2;
    nkt_div:=9;
    tot_pt_kt:=20;
    for i1:=1 to 32 do
    begin
      val_kt[i1]:=i1/10;
      val_kf2[i1]:=i1/10;
    end;

    fator_kf1:=1;
    fator_kf2:=1;
    n_kf1:=1000;
    n_kf2:=2000000;
    lim_kf2i:=0.1;
    lim_kf2f:=2;

    nkf_div:=9;
    tot_pt_kf:=20;

    tot_elem_sig:=0;
    tot_elem_def:=0;
    elem_sel_sig:=0;
    elem_sel_def:=0;
    forma_exp:=false;  // indica se o dano será mostrado em notacao cientifica

    for i1:=1 to 99 do reserv0[i1]:=0;
  end;
end;


function  acessar_registro_tensao (is_read:boolean; pos1:integer; var regc:reg_tensao):boolean;
begin


end;

function  acessar_registro_deformacao(is_read:boolean; pos1:integer;var regc:reg_deformacao):boolean;
begin

end;

function  ler_header_Fat2Mat   (regc:ptr_Fat2Mat_head; get_fname:boolean):boolean;
var
  fname:string;
  bool1:boolean;
  fl1:file;
  ior:integer;

begin
  ler_header_Fat2Mat:= false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Configuração do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Fat2Mat_Padrao.F2M';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
  ler_header_Fat2Mat:= (ior=0);
  if ior<>0 then inicializar_header_Fat2Mat(regc^);
end;


procedure gravar_header_Fat2Mat(regc:ptr_Fat2Mat_head; get_fname:boolean);
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Arquivo de Configuração do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
end;


function  Ler_Lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
var fname:string;
    bool1:boolean;
    fl1:file;
    ior,i1:integer;
begin
  Ler_Lib_FaT2mAT:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Biblioteca do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regh^,sizeof(regh^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    else
    begin
      blockread(fl1,regc^,sizeof(regc^));
      ior:=ioresult;
      if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    end;
    close_file(fl1);
  end;

  if (ior<>0) or (regh^.ident<>'F2M001') then
  begin
    inicializar_header_Fat2Mat(regh^);
    for i1:=1 to 50 do inicializar_registro_tensao    (regc^.sig_arr[i1]);
    for i1:=1 to 50 do inicializar_registro_deformacao(regc^.def_arr[i1]);
  end;

  Ler_Lib_Fat2Mat:= (ior=0);
end;


function  gravar_Lib_Fat2Mat ( get_fname:boolean;
                                regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  gravar_Lib_FaT2mAT:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Biblioteca do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  regh^.ident:='F2M001';
  ior:=100;
  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regh^,sizeof(regh^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    else
    begin
      blockwrite(fl1,regc^,sizeof(regc^));
      ior:=ioresult;
      if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    end;

    close_file(fl1);
    if (ior<>0) then erase_file(fname);
  end;
  gravar_Lib_Fat2Mat:= (ior=0);
end;




//******************************************************************************
//
//  Rotinas para calculo do dano
//
//******************************************************************************

function calcula_dano_banda0( reg_f2m: ptr_Fat2Mat_head;
                              reg_sig: ptr_reg_tensao;
                              reg_def: ptr_reg_deformacao;
                              ncic:longint; min1,max1:single):single;
var
  ri,
  dano,
  se,ni,
  med1,ampl1,
  r3,sig1,inc1,def_c,nc1,def_c1:extended;
  abort,pt_ok:boolean;

begin
  calcula_dano_banda0:=0;
  if ((reg_F2M^.tipo_analise=0) or  (reg_F2M^.metodo=0)) or
     ((reg_F2M^.tipo_analise=1) and (reg_F2m^.elem_sel_sig=0)) or
     ((reg_F2M^.tipo_analise=2) and (reg_F2m^.elem_sel_def=0)) then exit;

  min1:=min1*Reg_F2M^.fator_kt;
  max1:=max1*Reg_F2M^.fator_kt;

  if abs(min1) < 1e-5 then min1:= 0;
  if abs(max1) < 1e-5 then max1:= 0;
  dano:=0;

  ni:=0;
  med1:=(max1+min1)/2;
  ampl1:=(max1-min1)/2;

  if reg_F2M^.tipo_analise=1 then
  begin
    case reg_F2M^.metodo of
      1:begin     { goodman modificado }
          if ((abs(min1)>=abs(max1)) or (max1=0)) then     // Para R<-1 não vale a teoria de Goodman. Esta extrapolação foi implementada
          begin
            ri:=-1;
            max1 := ampl1; // (max1-min1)/2;
          end
          else ri := min1/max1;

          if (abs(1-reg_sig^.mgd_slope_m*ri)>1e-5) then
          begin
            se := reg_sig^.sig_lf1/(1-reg_sig^.mgd_slope_m*ri);
            if (max1/se)>1e-8 then
            begin
              if (max1>=se) then ni := reg_sig^.n_cicles1/exp((1/reg_sig^.sn_slope_b1)*ln(max1/se))
              else
              begin
// o calculo é feito apartir da tenso máxima. No caso de R=0 - os valores da curva s.n a serem imputados são Valor Máximo
//  Para o calculo, o primeiro ponto define o ponto de inflexao
//  somente é utilizada a inclinação do segundo trecho
//
                if (reg_sig^.sn_slope_b2>abs_zero) then
                begin
                  ni:=ln(max1/se);
                  ni:=ni*(1/reg_sig^.sn_slope_b2);
                  if abs(ni)>50 then ni:=0 else ni := reg_sig^.n_cicles1/exp(ni);
                end
                else ni:=0;
              end;
            end;
          end;
        end;
      2,        { goodman }
      3:        { gerber  }
      begin
        if (abs(reg_sig^.sig_rup)>abs(med1)) then
        begin
          if (med1<0) then med1:=0;

          if reg_F2M^.metodo=2 then max1:=ampl1*reg_sig^.sig_rup/(reg_sig^.sig_rup-med1)  // ok 01/11/2006
          else max1:=ampl1*sqr(reg_sig^.sig_rup)/(sqr(reg_sig^.sig_rup)-sqr(med1));       // ok 01/11/2006

          if max1>0 then
          begin
            if (max1>=reg_sig^.sig_gd_lf1) then
              ni := reg_sig^.n_cicles1/exp((1/reg_sig^.sn_slope_b1)*ln(max1/reg_sig^.sig_gd_lf1))
            else
            begin
              if (reg_sig^.sn_slope_b2>abs_zero) then
              begin
                ni:=ln(max1/reg_sig^.sig_gd_lf1);
                ni:=ni*(1/reg_sig^.sn_slope_b2);
                if abs(ni)>50 then ni:=0 else ni := reg_sig^.n_cicles1/exp(ni);
              end
              else ni:=0;
            end;
          end;
        end;
      end;
    end; // end case
  end
  else
  begin
    with reg_def^ do
    begin
       ampl1:=max1-min1;

       ampl1:=(ampl1*1e-6)*E1;

       ri:=sqr((1/reg_F2M^.fator_kf2)*ampl1)/(4*E1);

       abort:=false;
       pt_ok:=false;
       sig1:=(1/reg_F2M^.fator_kf2)*ampl1;
       inc1:=sig1/2;
       repeat
         r3:=sqr(sig1)/(4*E1)+(sig1/2)*exp(ln(sig1/(2*k1))/n1);

         pt_ok:=abs(r3-ri)<1e-6;
         if not pt_ok then
         begin
           if r3>ri then sig1:=sig1-inc1
           else sig1:=sig1+inc1;
         end;

         inc1:=inc1/2;

         abort:=inc1<1e-16;

       until pt_ok or abort;


       if pt_ok then
       begin
         def_c1:=ri/(sig1/2);  { ja esta dividido por 2 conforme formula }

         def_c:=sig1/(2*E1)+exp(ln(sig1/(2*k1))/n1);

         nc1:=exp(ln(def_c*E1/sig_lf)/b1);

         inc1:=ln(nc1/2);

         pt_ok:=false;
         repeat
           r3:=def_ef*exp(c1*ln(nc1)) + (sig_lf/E1)*exp(b1*ln(nc1));

           pt_ok:=abs(r3-def_c)<1e-14;

           if not pt_ok then
           begin
             if r3>def_c then nc1:=exp(ln(nc1)+inc1)
             else nc1:=exp(ln(nc1)-inc1);
           end;

           inc1:=inc1/2;
           abort:=inc1<1e-16;
         until pt_ok or abort;

       end
       else nc1:=0;

       if nc1<1e9 then ni:=round(nc1)
       else ni:=0;

     end;
  end;
  if (abs(ni)>1e-8) then dano := ncic/ni;
//  if dano<1e-12 then dano:=0;
  calcula_dano_banda0:=dano;
end;

//******************************************************************************
//
//******************************************************************************

procedure corrige_curva_kf( reg_f2m: ptr_Fat2Mat_head; reg_sig: ptr_reg_tensao);
var
  r1,  { Tensao para o ponto Kf1 }
  r2,  { tensao para o ponto Kf2 }
  r3,  { nova inclinacao da curva 1 }
  r4   { nova tensao limite de fadiga }
  :single;
begin
  { ja devo ter checado a validade dos pontos definidos }
  { vou definir os pontos atuais }

  with reg_sig^ do
  begin
    r1:=reg_F2M^.fator_kf1*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf1)) +ln(sig_lf1));
    r2:=reg_F2M^.fator_kf2*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)) +ln(sig_lf1));

    r3:=(ln(r1)-ln(r2))/(ln(reg_F2M^.n_kf2)-ln(reg_F2M^.n_kf1));
    r4:=exp(ln(r2)-r3*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)));

    sig_lf1:=r4;
    if r3<0.01 then r3:=0.01;
    sn_slope_b1:=r3;


    r1:=reg_F2M^.fator_kf1*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf1)) +ln(sig_gd_lf1));
    r2:=reg_F2M^.fator_kf2*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)) +ln(sig_gd_lf1));

    r3:=(ln(r1)-ln(r2))/(ln(reg_F2M^.n_kf2)-ln(reg_F2M^.n_kf1));
    r4:=exp(ln(r2)-r3*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)));

    sig_gd_lf1:=r4;

  end;
end;

//******************************************************************************
//
//******************************************************************************

procedure Calcular_dano ( reg_f2m: ptr_Fat2Mat_head;
                          reg_sig: ptr_reg_tensao;
                          reg_def: ptr_reg_deformacao;
                          regr:ptr_rain_type;
                          n_repet:integer;
                          var max_ampl_rain,max_ampl_dano,danot:single);
var
  dano:extended;
  i1,i2:longint;
  min1,max1:single;
  e1:single;

  sv1:reg_tensao;
//  fator_kt:single;

begin

  max_ampl_dano:=0;
  max_ampl_rain:=0;
  if n_repet=0 then n_repet:=1;

  danot:=0;
  E1:=1;
  if reg_F2M^.tipo_analise=1 then
  begin
    sv1:=reg_sig^;
    corrige_curva_kf(reg_f2m,reg_sig);
  end;

//  fator_kt:=reg_F2M^.fator_kt;
//  if reg_F2M^.tipo_analise=11 then fator_kt:=reg_F2M^.kt_def else fator_kt:=reg_F2M^.kt_sig;

  for i1:=1 to regr^.nbd do
    for i2:=1 to regr^.nbd do
    begin
      min1:=((i2-0.5)*regr^.d_fscale+regr.f_scale_min)*E1; { multiplico por E1 para}
      max1:=((i1-0.5)*regr^.d_fscale+regr.f_scale_min)*E1; { converter de ue para Kg/mm2}
      if (max1>min1) and (regr^.mat[i1,i2]>0) then
      begin
        dano:=calcula_dano_banda0(reg_f2m, reg_sig, reg_def, regr^.mat[i1,i2]*n_repet,min1,max1);
        if (dano>max_ampl_dano) then max_ampl_dano:= dano;
        if ((max1-min1)>max_ampl_rain) then max_ampl_rain:= (max1-min1);
        danot:=danot+dano;
      end;
    end;

  if danot<1e-12 then
  begin
    danot:=0;
    max_ampl_dano:=0;
  end;

  if reg_F2M^.tipo_analise=1 then reg_sig^ :=sv1;
end;


end.
