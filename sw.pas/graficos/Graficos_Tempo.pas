unit Graficos_Tempo;

interface

uses graphics,structure,windows,extctrls;

const

  REF_DB = 1;

  
type
  regiao_grafico = object

    x,y,w,h:integer;                    { limites para plotagem do grafico e escalas }
    gxi,gxf,gyi,gyf:integer;            { limites da area do grafico }

    gxi_f,gxf_f,gyi_f,gyf_f:integer;    { limites da area do grafico da fase }

    wx_aux,hy_aux:integer;      { valores auxiliares para colocacao de nomes e escalas }

    minx_dados,miny_dados,maxx_dados,maxy_dados:single;      { limites dos dados do grafico }
    minx,miny,maxx,maxy:single;  { limites das escalas do grafico}
    minx1,miny1,maxx1,maxy1:single;  { limites auxiliares das escalas do grafico}

//    ValorX_Inicial:single;

    Tempo_min_max:boolean;    { indica se no tempo tenho valores minimos e maximos }
    npt,bd_ini,bd_fin:integer;
    vetx:p_arr4096;
    vet_data:p_spectrum;      // contem dados c/ parte real e complexa p/ espectro e real para tempo
                              // para tempo: 0 - instante inicial;   (npt-1) - instante final
                              // p/ freq   : 0 - componente DC;      npt - nyquist

    ampl:arr4096;             { dados da amplitude quando espectro }

    largura_nome:integer;

    NomeCompleto:boolean;
    NomeArquivo:string;         { nome do arquivo do canal }
    nam1,mnem1,uni1:string;     { nome,mnemonico e unidade do canal }
    nam2,mnem2,uni2:string;     { nome,mnemonico e unidade do canal }
    Canal1,Coluna,tot_can:byte;


    Desenha_EscalaX,          { indica se a escala X deve ser desenhada }
    Desenha_EscalaY,          { indica se a escala Y deve ser desenhada }
    Desenha_GradeX,           { indica se a grade X  deve ser desenhada }
    Desenha_GradeY,           { indica se a garde Y  deve ser desenhada }
    Escala_autoX,             { Calcula escala automatica em X }
    Escala_AutoY,             { Calcula escala automatica em Y }
    Escala_Simetrica,         { A escala e' simetrica }
    Canal_Atual:boolean;    { indica se e' o grafico atual }

    tp_scalx,
    tp_scaly:byte;            { 1:lin    2: log;      3:1/3 oitava   4:2631XY;  5:2631Z }
    tp_arqu,
    tp_histo,
    tp_tracado,               { 0 - linear normal; 1: patamar; 2-bar graph; 3- bar graf cheio; 4-Spline }
    tp_disp:byte;             { 0:tempo; 1:amplitude; 2:phase; 3:amplitude e fase;
                                4:RMS  ; 5: dB    ;  6: 1/3 oitava  ; 7:real part; 8:imag part; 9:coherencia }

    NSeq:byte;                { posicao na seq. de overlap na regiao }
    NEscala:byte;             { numero do eixo Y atual }
    max_seq:byte;             { maximo de graficos no overlap sendo mostrados }
    Total_Escalas:byte;       { total de eixos a serem plotados em Y }
    NdivX,NdivY:byte;
    Cdecx,cdecy:byte;
    n_decax,n_decay:byte;     { numero de decadas para log apartir do maximo }

     deltaT,                  // dt do arquivo
     deltax1,
     deltaf,
     rms_total:single;
     scale_x,  scale_y, scale_y1:single;

    CorGrafico,
    CorEscala,
    CorGrade,
    CorFundoGrafico,
    CorFundoEscala:TColor;


    npt_aux:integer;
    aux_vx:p_arr4096;
    aux_data1,
    aux_data2:p_spectrum;
    aux_posx1:array[1..4098] of smallint;
    aux_posy1,aux_posy2:array[1..2,1..4098] of integer; //smallint;


    { variaveis auxiliares para localizar onde clicou o mouse }

    area_nm,area_escY:TRect;


    procedure Controle_Vetor_Dados (Criar:boolean);
    procedure preparar_janela (n1,mx1:byte; x1,y1,w1,h1,wx1,hy1:integer);


    procedure parametros_canal   (fn1,nm1,mn1,un1,nm2,mn2,un2:string; nmc:boolean; cn1,cn2,tot1,tp_a:byte);

    procedure ConfigurarCores (cfg,cfe,cgraf0,cgraf,cescala,cgrade:TColor);
    procedure parametros_escalas (simet,sc_autox,sc_autoy,poe_escx,poe_escy,poe_grx,poe_gry:boolean;
                                  nescy,scx,scy,tp1,tp2,tp3,cdx,cdy:byte; ndx,ndy,ndecx,ndecy:integer);

    procedure preparar_dados (tp_mn_mx,muda_lim:boolean; np1:integer; deltT,deltx,deltf,min_x,max_x,x_ini:single;
                              vet0:p_arr4096; vet1:p_spectrum);

    procedure Preparar_Escalas;
    procedure Acertar_Escalas;
    procedure Set_Limites_X(mnx,mxx:single);
    function  Get_limites_X(var mnx,mxx:single):boolean;
    procedure Set_Limites_Y(mny,mxy:single);
    function  Get_Limites_Y(var mny,mxy:single):boolean;

    procedure Colocar_Canal(MyMetafile:TMetafileCanvas);
    procedure definir_Atual(curr1:boolean; MyMetafile:TMetafileCanvas);

    procedure plotar_escala(MyMetafile:TMetafileCanvas);
    procedure plotar_grade(MyMetaFile:TMetaFileCanvas);
    procedure plotar_grafico(MyMetafile:TMetafileCanvas);


    procedure Valores_Reais(x1,y1:integer; var rx1,ry1:single);

    function  posicao_no_grafico(x1,y1:integer):byte;

    function  poe_cursor(limpar,com_cursor,PoeX:boolean; x1:integer; img1:TImage):boolean;

    procedure get_dados_zoom ( ComDados:boolean; var Valx1,deltx,deltf,mny,mxy:single;
                               var tot1,bd1,bd2:integer; var tp1:boolean; vet0:p_arr4096;  vet1:P_Spectrum);

    procedure set_dados_zoom ( ComDados:boolean; Valx1,deltx,mnx,mxx,mny,mxy:single;
                               tot1,bd1,bd2:integer; tp1:boolean; vet0:p_arr4096;  vet1:P_Spectrum);

    function  pt_unitario:boolean;

    procedure reescalar_eixos;


  end;



  procedure poe_cabecalho_rodape(tp_disp,tp_arqu,tp_histo:byte; clb,clf:TColor; cabec:string; w1,h1:integer; MyMetaFile:TMetaFileCanvas);

implementation

uses rotinas_uteis,file_io,math,sysutils;

{*******************************************************************************}
{*******************************************************************************}

function EscV(valor:single;gn:integer):single;     //  valor do log xy a plotar  - ok
begin
  if gn=0 then escV := valor
  else
  begin
    if valor<ABS_ZERO then valor:=ABS_ZERO;
    escV := ln(valor)/ln(10)
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure Converte_Real_String(val1:single;var str1:string);
var
  exp1:integer;
  s1,s2:string;
  auxi:single;
begin
  if abs(val1)<1e-9 then val1:=0;
  exp1:=get_pow(val1);
  if abs(exp1)<3 then
  begin
    if exp1<-1 then exp1:=-1;      str(val1:9:(3-exp1),str1);
  end
  else
  begin
    auxi:=val1/(exp(ln(10)*exp1));
    if (exp1<-4) then str1:='        0.0'
    else
    begin
      if exp1<0 then str(auxi:6:1,s1) else str(auxi:6:2,s1);
      str(exp1:2,s2);
      str1:=s1+'e'+s2;
    end;
  end;
  str1:='  '+str1+' ';
end;

{*******************************************************************************}
{*******************************************************************************}

function get_phase(x,y:single):single;         // determina o valor da fase entre -180 e 180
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


{*******************************************************************************}
{*******************************************************************************}

function  regiao_grafico.pt_unitario:boolean;
begin
  pt_unitario:= not tempo_min_max;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Controle_Vetor_Dados (Criar:boolean);
begin
  if Criar then
  begin
    new(aux_vx);
    new(vet_data);
    new(aux_data1);
    new(aux_data2);
    new(vetx);
    npt_aux:=0;
  end
  else
  begin
    dispose(aux_vx);
    dispose(vet_data);
    dispose(aux_data1);
    dispose(aux_data2);
    dispose(vetx);
  end;
end;


{*******************************************************************************}
{*******************************************************************************}
{ aqui defino o tamanho da janela. Nao associo com dados }

procedure regiao_grafico.preparar_janela(n1,mx1:byte; x1,y1,w1,h1,wx1,hy1:integer);
var aux1,auxh:integer;

begin
  x:=x1;         y:=y1;         w:=w1;      h:=h1;     hy_aux:=hy1;
  nseq:=n1;      max_seq:=mx1;

  gxi:=x+wx1+1;  gxf:=x+w;

  auxh:=max_seq*(hy_aux-1)+2;

  aux1:=(nseq-1)*(hy_aux-2);

  gyi:=y+auxh;

  gyf:=y+h;
  gyf_f:=y+h;

  if tp_disp=3 then { amplitude e fase }
  begin
    aux1:=h-round(2.2*auxh);
    aux1:=round(0.3*aux1);

    gyf_f:=gyf;
    gyf:=y+h-aux1-hy_aux;   {auxh;}

    gxi_f:=gxi;
    gxf_f:=gxf;
    gyi_f:=gyf_f-aux1; {+2*auxh;}
  end;

  if gyf<gyi then gyi:=gyf-1;
  if gyf_f<gyi_f then gyi_f:=gyf_f-1;

  with area_nm do
  begin
    Left:=x+wx1+1;       Right:=x+w;     top:=y+aux1;     bottom:=top+hy_aux-2;
  end;

  with Area_EscY do
  begin
    Left:=x+1;      Right:=x+wx1;      top:=y;   bottom:=y+h-1;
  end;

  largura_nome:=x1+w1-5;

end;

{*******************************************************************************}
{*******************************************************************************}
procedure regiao_grafico.reescalar_eixos;
var
  i1:integer;
  r1,r2,mny,mxy:single;

begin
  bd_ini:=0; bd_fin:=0;
  while (vetx^[bd_ini]<=minx_dados) and (bd_ini<=npt) do inc(bd_ini);
  if bd_ini>npt then exit;

//  if bd_ini>0 then dec(bd_ini);
  bd_fin:=bd_ini;
  while ((vetx^[bd_fin])<maxx_dados) and (bd_fin<npt) do inc(bd_fin);

  if Escala_autoY then
  begin
    case tp_disp of
      0:begin                            { tempo }
//          if bd_ini=0 then inc(bd_ini);

          mny:=vet_data^[bd_ini].a;
          mxy:=vet_data^[bd_ini].a;
          for i1:= bd_ini+1 to bd_fin do
          begin
            if mxy<vet_data^[i1].a then mxy:=vet_data^[i1].a;
            if mny>vet_data^[i1].a then mny:=vet_data^[i1].a;
            if tempo_min_max then
            begin
              if mxy<vet_data^[i1].b then mxy:=vet_data^[i1].b;
              if mny>vet_data^[i1].b then mny:=vet_data^[i1].b;
            end;
          end;

{
          if abs(mxy)<abs_zero then r1:=0 else r1:=log10(abs(mxy));
          if abs(mny)<abs_zero then r2:=0 else r2:=log10(abs(mny));

          if r2>r1 then r1:=r2;
          i2:=round(r1)-1;
          r2:=power(10,i2);
          if r2=0 then r2:=1;
          mxy:=r2*trunc(((mxy + r2 )/r2));
          mny:=r2*trunc(((mny - r2 )/r2));}
        end;
      1,3:begin                     { amplitude e (amplitude e fase) }
            mny:=ampl[bd_ini];
            mxy:=ampl[bd_ini];
            for i1:= bd_ini+1 to bd_fin do
            begin
              if mxy<ampl[i1] then mxy:=ampl[i1];
              if mny>ampl[i1] then mny:=ampl[i1];
            end;
          end;
      2:begin
          mny:=-180;
          mxy:=180;
        end;
      4,                                { RMS }
      5:begin                           { dB}
          mny:=sqrt(ampl[bd_ini]*deltaf);
          mxy:=sqrt(ampl[bd_ini]*deltaf);
          for i1:= bd_ini+1 to bd_fin do
          begin
            if mny>sqrt(ampl[i1]*deltaf) then mny:=sqrt(ampl[i1]*deltaf);
            if mxy<sqrt(ampl[i1]*deltaf) then mxy:=sqrt(ampl[i1]*deltaf);
          end;
          if tp_disp=5 then
          begin
            mny:=20*ln(mny/REF_DB)/ln(10);
            mxy:=20*ln(mxy/REF_DB)/ln(10);
          end;
        end;
      6:begin                            { 1/3 oitava bd }
        end;
      7:begin
          mny:=abs(vet_data[bd_ini].a);     { parte real }
          mxy:=abs(vet_data[bd_ini].a);     { parte real }
          for i1:= bd_ini+1 to bd_fin do
          begin
            if mny>abs(vet_data[i1].a) then mny:=abs(vet_data[i1].a);
            if mxy<abs(vet_data[i1].a) then mxy:=abs(vet_data[i1].a);
          end;
        end;
      8:begin
          mny:=abs(vet_data[bd_ini].b);     { parte complexa }
          mxy:=abs(vet_data[bd_ini].b);     { parte complexa }
          for i1:= bd_ini+1 to bd_fin do
          begin
            if mny>abs(vet_data[i1].b) then mny:=abs(vet_data[i1].b);
            if mxy<abs(vet_data[i1].b) then mxy:=abs(vet_data[i1].b);
          end;
        end;
      9:begin                          { Coherencia }
          mny:=0;
          mxy:=1;
        end;
    end;

    if tp_disp>0 then
    begin
      if mxy<abs_zero then mxy:=1;
    end
    else
    begin
      if Escala_simetrica then
      begin
        mxy:=abs(mxy);
        if abs(mny)>mxy then mxy:=abs(mny);
        mny:=-mxy;
      end;
    end;

    maxy_dados:=mxy;
    miny_dados:=mny;
    maxy:=mxy;
    miny:=mny;
    miny1:=mny;
    maxy1:=mxy;
  end;


end;


{*******************************************************************************}
{*******************************************************************************}
{ Nesta rotina so coloco os dados. Nao faco nenhuma associacao com a janela }


procedure regiao_grafico.preparar_dados (tp_mn_mx,muda_lim:boolean; np1:integer; deltT,deltx,deltf,min_x,max_x,x_ini:single;
                                         vet0:p_arr4096; vet1:p_spectrum);
var i1:integer;
    r1:single;

begin
  tempo_min_max:=tp_mn_mx;
//  ValorX_Inicial:=x_ini;

  minx_dados:=min_x;
  maxx_dados:=max_x;
  minx:=min_x;
  maxx:=max_x;
  minx1:=minx;
  maxx1:=maxx;

  npt:=np1;
  vetx^:=vet0^;
  deltax1:=deltx;
  deltaf:=deltf;

  DeltaT:=deltT;
  
  vet_data^:=vet1^;
  r1:=0;
  if tp_disp>0 then
  begin    {0}
    for i1:=1 to npt do
    begin
      if tp_disp in [1,3,4,5,6] then
      begin
        if abs(vet_data^[i1].a) < ABS_ZERO then vet_data[i1].a:=abs_zero;
        if abs(vet_data^[i1].b) < ABS_ZERO then vet_data[i1].b:=abs_zero;
      end;
      ampl[i1]:=sqrt(sqr(vet_data[i1].a)+sqr(vet_data[i1].b));
      r1:=r1+ampl[i1];
    end;
    r1 := sqrt(r1*deltaf);
  end;

  rms_total:=r1;

  reescalar_eixos;

end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.ConfigurarCores(cfg,cfe,cgraf0,cgraf,cescala,cgrade:TColor);
begin
  if (NSeq=1) and (Max_Seq=1) then CorGrafico:=cGraf0 else CorGrafico:=cgraf;
  CorEscala:=cescala;
  CorGrade:=cgrade;
  CorFundoGrafico:=cfg;
  CorFundoEscala:=cfe;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.parametros_canal(fn1,nm1,mn1,un1,nm2,mn2,un2:string; nmc:boolean; cn1,cn2,tot1,tp_a:byte);
begin
{  separo o nome do diretorio }

  NomeCompleto:=nmc;
  NomeArquivo:=fn1;
  nam1:=nm1;     mnem1:=mn1;   uni1:=un1;
  nam2:=nm2;     mnem2:=mn2;   uni2:=un2;
  canal1:=cn1;
  coluna:=cn2;
  tot_can:=tot1;
  tp_arqu:=tp_a;

end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.parametros_escalas(simet,sc_autoX,sc_autoY,poe_escx,poe_escy,poe_grx,poe_gry:boolean;
                                            nescy,scx,scy,tp1,tp2,tp3,cdx,cdy:byte; ndx,ndy,ndecx,ndecy:integer);
begin
  Escala_autoX:=sc_autoX;
  Escala_autoY:=sc_autoY;
  Escala_Simetrica:=simet;

  Desenha_EscalaX:=poe_escx;          { indica se a escala X deve ser desenhada }
  Desenha_EscalaY:=poe_escy;          { indica se a escala Y deve ser desenhada }
  Desenha_GradeX:=poe_grx;           { indica se a grade X  deve ser desenhada }
  Desenha_GradeY:=poe_gry;           { indica se a garde Y  deve ser desenhada }

  tp_scalX:=scx;
  tp_scalY:=scY;
  tp_disp:=tp1;
  tp_histo:=tp2;
  tp_tracado:=tp3;

  if not tp_disp in [1,3,4] then
    if tp_scalY>1 then tp_scalY:=1;

  if ndx<=0 then ndx:=10;
  NdivX:=ndx;
  if ndy<=0 then ndy:=10;
  NdivY:=ndy;

  n_DecaX:=ndecx;
  n_DecaY:=ndecy;

  cdecx:=cdx;
  cdecy:=cdy;
end;


{*******************************************************************************}
{*******************************************************************************}

function  regiao_grafico.Get_Limites_Y(var mny,mxy:single):boolean;
begin
  Get_Limites_Y:=false;
  if not Escala_AutoY then exit;

  mny:=miny_dados;
  mxy:=maxy_dados;

  Get_Limites_Y:=true;
end;


{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Colocar_Canal(MyMetafile:TMetafileCanvas);
var s0,s1,s2:string;
    i2,auxi:integer;
begin
  with MyMetafile do
  begin
    s0:=NomeArquivo;
    i2:=2*textwidth(s0);
    if Nomecompleto and (i2<w) then s0:=NomeArquivo
    else s0:=ExtractFileName(NomeArquivo);

    case tp_arqu of
      14:begin  { frf }
          str(canal1:2,s1);   Tiraespacos(s1);
          str(coluna:2,s2);   Tiraespacos(s2);
          s0:=s0+' ( L'+s1+'.C'+s2+' ) ['+uni1+'/'+uni2+']';
        end
      else
      begin
        str(Canal1:3,s1);
        str(tot_can:3,s2);   s2:=' - '+s2;
        s0:=s0+' :('+s1+s2+')';

        s0:=s0+nam1+' ['+uni1+']';
        if (tp_disp>0) and (tp_disp<>3) then
        begin
          convbs(rms_total,s2);   s2:='  RMS:'+s2;
          s0:=s0+s2;
        end;

      end;
    end;

    if Canal_atual then s0:=s0+' (Atual)' else s0:=s0+'             ';

    brush.Color :=CorFundoGrafico;
    font.Color:=CorGrafico;
    pen.color:=CorGrafico;


    auxi:=y+(nseq-1)*(hy_aux-2)+round(hy_aux*0.09);
    textout(gxi+1,auxi,s0);

    if tp_disp=3 then
    begin
      s1:='Gráfico da Fase';
      auxi:=gyi_f - textheight(s1);
      textout(gxi+1,auxi,s1);
    end;
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

function  regiao_grafico.posicao_no_grafico(x1,y1:integer):byte;
var i1:byte;
begin
  i1:=0;
  if (x1>=gxi) and (x1<=gxf) and (y1>=gyi) and (y1<=gyf) then i1:=1 { no grafico }
  else
    if (x1>=area_nm.Left) and (x1<=area_nm.Right) and (y1>=area_nm.Top) and (y1<=area_nm.Bottom) then i1:=2
    else
      if (x1>=area_escy.Left) and (x1<=area_escy.Right) and (y1>=area_escy.Top) and (y1<=area_escy.Bottom) then i1:=3;

  posicao_no_grafico:=i1;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.definir_Atual(curr1:boolean; MyMetaFile:TMetaFileCanvas);
begin
  Canal_atual:=curr1;
  colocar_canal(MyMetafile);
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Acertar_Escalas;
var r1,r2:single;
    i2:integer;
    h1:integer;


begin
  scale_x:=0;
  scale_y:=0;
  scale_y1:=0;
  if (maxx1-minx1)<1e-10 then exit;

  case tp_scalX of
    0:begin
        scale_x:=(gxf-gxi)/(maxx1-minx1);  { lin x }
      end;
    1:begin        { Log X }
        if minx<deltax1 then minx:=deltax1/2;
        minx1:=ln(minx)/ln(10);   if minx1<-1 then minx1:=-1;
        maxx1:=ln(maxx)/ln(10);
        scale_x:=(gxf-gxi)/(maxx1-minx1);
        ndivx:=round(maxx1-minx1);
      end;
    2:begin        { 1/3 0itava }
      end;
    3:;            { ISO 2631 XY }
    4:;            { ISO 2631 Z }
  end;

  case tp_scalY of
    0:begin
        if escala_AutoY then
        begin
          if abs(miny1)>ABS_ZERO then r1:=log10(abs(miny1)) else r1:=0;
          if abs(maxy1)>ABS_ZERO then r2:=log10(abs(maxy1)) else r2:=0;

          if r2>r1 then r1:=r2;
          i2:=round(r1)-1;
          r2:=power(10,i2);
          if tp_disp = 2 then ndivY:=8 else NdivY:= trunc((maxy1-miny1)/r2);

            if abs(hy_aux)>0  then h1:=round((gyf-gyi)/(1.2*hy_aux))else h1:=1;

            if NdivY>h1 then
            begin
              ndivy:=ndivy div 2;
              if ndivy>h1 then ndivy:=h1;
            end;
        end;

        r1:=(maxy1-miny1);
        if abs(r1)>ABS_ZERo then scale_y:=(gyi-gyf)/r1 else scale_y:=1;

      end;
    1:begin        { Log Y }

        maxy1:=trunc(ln(maxy)/ln(10))+1;
        miny1:=maxy1-N_decay;
        ndivy:=n_decay;

{        if miny<1e-6 then miny:=1e-6;
        miny1:=trunc(ln(miny)/ln(10));   if miny<-9 then miny1:=-9;
        maxy1:=trunc(ln(maxy)/ln(10))+1;}
        scale_y:=(gyi-gyf)/(maxy1-miny1);
{        ndivy:=round(maxy1-miny1);
        if ndivy>6 then
        begin
          ndivy:=6;
          miny1:=maxy1-5;
          scale_y:=(gyi-gyf)/(maxy1-miny1);
        end;}
      end;
    2:begin        { 1/3 oitava }
      end;
    3:;            { ISO 2631 XY }
    4:;            { ISO 2631 Z }
  end;

  if tp_disp=3 then scale_y1:=(gyi_f-gyf_f)/360;

  if ndivx=0 then ndivx:=1;
  if ndivy=0 then ndivy:=1;

end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Set_Limites_X(mnx,mxx:single);

begin
  minx:=mnx;
  maxx:=mxx;
  minx1:=mnx;
  maxx1:=mxx;

{  reescalar_eixos;}

  Acertar_Escalas;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Set_Limites_Y(mny,mxy:single);
begin
  miny:=mny;
  maxy:=mxy;
  miny1:=mny;
  maxy1:=mxy;

  Acertar_Escalas;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Preparar_Escalas;
begin
  minx1:=minx;
  maxx1:=maxx;
  miny1:=miny;
  maxy1:=maxy;

  Acertar_Escalas;

end;

{*******************************************************}
{*******************************************************}

{-------------------------------------------------------------------------}
procedure get_scal_str_lin(val1:single;var str1:string);
var
  exp1:integer;
  s1,s2:string;
  auxi:single;
begin
  if abs(val1)<1e-9 then val1:=0;
  exp1:=get_pow(val1);
  if abs(exp1)<3 then
  begin
    if exp1<-1 then exp1:=-1;      str(val1:5:(3-exp1),str1);
  end
  else
  begin
    auxi:=val1/(exp(ln(10)*exp1));
    if (exp1<-4) then str1:='  0.0'
    else
    begin
      if exp1<0 then str(auxi:3:1,s1) else str(auxi:4:2,s1);
      str(exp1:1,s2);
      str1:=s1+'e'+s2;
    end;
  end;
end;

{-------------------------------------------------------------------------}
procedure get_scal_str_log(val1:single;var str1:string);
var
  exp1:integer;
  s1,s2:string;
  auxi:single;
begin
  if abs(val1)<1e-9 then val1:=0;
  exp1:=get_pow(val1);
  if abs(exp1)<3 then
  begin
    if exp1<-1 then exp1:=-1;
    str(val1:5:(3-exp1),str1);
  end
  else
  begin
    auxi:=val1/(exp(ln(10)*exp1));
    if (exp1<-9) then str1:='  0.0'
    else
    begin
      if exp1<0 then str(auxi:3:1,s1)
      else str(auxi:4:2,s1);
      str(exp1:1,s2);
      str1:=s1+'e'+s2;
    end;
  end;
end;

{-------------------------------------------------------------------------}

procedure regiao_grafico.plotar_escala(MyMetafile:TMetafileCanvas);

  procedure lin_x;
  var
    dx,dxs,val1:single;
    j1:byte;
    auxx,auxi:integer;
    s1:string;

  begin
    if (not desenha_escalaX){ or (nseq<max_seq)} then exit;

    dx:=(gxf-gxi)/ndivx;
    dxs:=(maxx1-minx1)/ndivx;
    with MyMetafile do
    begin
{      r1:=abs(maxx1-minx1);
      if r1>10 then cdecx:=0
      else if r1>1 then cdecx:=1
      else if r1>0.1 then cdecx:=2
      else cdecx:=3;   }

      for j1:=0 to ndivx do            { coloco a escala }
      begin
        auxx:=round(gxi+j1*dx);             if auxx>gxf then auxx:=gxf;
        val1:=minx1+j1*dxs;
        str(val1:5:cdecx,s1);        TiraEspacos(s1);
        auxi:=textwidth(s1);
        if auxx>gxf then auxx:=gxf;
        if j1<ndivx then auxx:=auxx-round(auxi/2) else auxx:=auxx-round(1.15*auxi);
        auxi:=gyf_f + round(hy_aux*0.09);  {1; {round(incy);}
        textout(auxx,auxi,s1);
      end;
    end;
  end;

  procedure lin_y;
  var
    dy,dys:single;
    j1:byte;
    auxi,auxx,auxy:integer;
    s1:string;

  begin
    if (not desenha_escalaY) or (nseq>1) then exit;

    dy:=(gyf-gyi)/ndivy;
    dys:=(maxy1-miny1)/ndivy;
    with MyMetafile do
    begin
      for j1:=0 to ndivy do
      begin
        auxy:=round(gyi+j1*dy);          if auxy>gyf then auxy:=gyf;
        get_scal_str_lin(maxy1-j1*dys,s1);
        auxx:=gxi-textwidth(s1)-2;
        auxi:=textheight(s1);
        if j1<ndivy then auxi:=2*auxi div 5;

        auxy:=auxy-auxi;{+1;}
        textout(auxx,auxy,s1);
      end;
    end;
  end;


  procedure log_x;
  var
    j1:byte;
    auxi,ax,e1:integer;
    s1:string;
  begin
    if (not desenha_escalaX) or (nseq<max_seq) then exit;
    with MyMetafile do
    begin
      e1:=trunc(minx1);
      for j1:=1 to ndivx+1 do
      begin
        ax:=gxf - round(scale_x*(maxx1-e1));
        if (ax>=gxi) and (ax<=gxf) then
        begin
          str(e1:2,s1);         if ((e1>=0) and (e1<10)) then s1[1]:='+';
          s1:='1e'+s1;          TiraEspacos(s1);
          auxi:=textwidth(s1) div 2;
          if ax>(gxf-2*auxi) then ax:=ax-auxi else ax:=ax-round(2*auxi/3);
          auxi:=gyf_f+1;
          textout(ax,auxi,s1);
        end;
        inc(e1);
      end;
    end;
  end;

  procedure log_y;
  var
    j1:byte;
    auxi,ay,e1:integer;
    s1:string;
  begin
    if (not desenha_escalay) or (nseq>1) then exit;
    with MyMetafile do
    begin
      e1:=round(maxy1);
      for j1:=1 to ndivy+1 do
      begin
        ay:=gyi - round(scale_y*(maxy1-e1));
        if (ay>=gyi) and (ay<=gyf) then
        begin
          str(e1:2,s1);         if ((e1>=0) and (e1<10)) then s1[1]:='+';
          s1:='1e'+s1;          TiraEspacos(s1);

          auxi:=textheight(s1);
          if ay>=(gyf-auxi) then ay:=gyf-auxi else ay:=ay-round(2*auxi/3);
          auxi:=gxi-textwidth(s1) - 2;
          textout(auxi,ay,s1);
        end;
        dec(e1);
      end;
    end;
  end;

  procedure escala_fase;
  var i1,n1,auxi,auxx,auxy:integer;
      auxr,dr,di:single;
      s1:string;
  begin
    if tp_disp<>3 then exit;
    n1:=4;
    auxr:=(gyf_f-gyi_f)/n1;
    s1:='888';
    with MyMetaFile do
    begin
      i1:=round(1.5*textheight(s1));
      if auxr<i1 then n1:=2;
      di:=(gyf_f-gyi_f)/n1;
      dr:=360/n1;
      for i1:=0 to n1 do
      begin
        auxy:=gyi_f+round (i1*di);
        auxr:=180-i1*dr;

        str(auxr:4:0,s1);

        auxx:=gxi-textwidth(s1)-2;
        auxi:=textheight(s1);
        if (i1<n1) then auxi:=auxi div 2;
        auxy:=auxy-auxi;

        textout(auxx,auxy,s1);
      end;
    end;
  end;


begin
  with MyMetafile do
  begin
    pen.Color:=CorFundoEscala;
    brush.Color :=CorFundoEscala;
    if nseq=1 then
    begin
      rectangle(x+1,y+1,x+w-1,y+h-1); { limpar todo o grafico }
      pen.Color:=CorEscala;
      moveto(x,y); lineto(x+w,y);
    end;

    font.color:=CorEscala;

    pen.Color:=CorEscala;
    brush.Color :=CorFundoGrafico;
    if nseq=1 then rectangle(gxi,y,gxf,y+h+1);{gyf);}

    brush.Color :=CorFundoEscala;

    case tp_scalX of
      0:lin_x;
      1:log_x;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;

    escala_fase;

    case tp_scalY of
      0:begin        { Lin x Lin }
{          if tp_disp in [1,3,4,7] then miny:=0 else miny:=-maxy;  }
          lin_y;
        end;
      1:log_y;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;

    colocar_canal(MyMetaFile);
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.plotar_grade(MyMetafile:TMetafileCanvas);

  procedure lin_x;
  var
    dx:single;
    j1:byte;
    auxx:integer;

  begin
    if (not desenha_GradeX) or (nseq>1) then exit;

    dx:=(gxf-gxi)/ndivx;
    with MyMetafile do
    begin
      for j1:=0 to ndivx do            { coloco a escala }
      begin
        auxx:=round(gxi+j1*dx);             if auxx>gxf then auxx:=gxf;
        moveto(auxx,gyi+1);                 lineto(auxx,gyf-1);

        if tp_disp=3 then { ploto a fase }
        begin
          moveto(auxx,gyi_f);
          lineto(auxx,gyf_f);
        end;
      end;
    end;


  end;

  procedure lin_y;
  var
    dy:single;
    j1:byte;
    auxy:integer;

  begin
    if not desenha_GradeY or (nseq>1) then exit;

    dy:=(gyf-gyi)/ndivy;
    with MyMetafile do
    begin
      for j1:=0 to ndivy do
      begin
        auxy:=round(gyi+j1*dy);
        if auxy<=gyf_f then
        begin
          moveto(gxi+1,auxy);              lineto(gxf-1,auxy);
        end;
      end;
    end;
  end;


  procedure log_x;
  var
    e1,inc1,mx1,actu,auxr:single;
    dx,ax,auxi:integer;
    lb:integer;
    so_10:boolean;

  begin
    if (not desenha_gradeX) or (nseq>1) then exit;
    with MyMetafile do
    begin
      dx:= round((gxf-gxi)/ndivx);
      so_10 := (dx<50);
      lb:=trunc(minx1); if (minx1<0) then dec(lb);
      inc1:=power(10,lb);
      actu:=power(10,minx1);
      mx1:=power(10,maxx1);

      while actu<=mx1 do
      begin
        e1:=log10(actu);
        ax:=gxf - round(scale_x*(maxx1-e1));
        moveto (ax,gyi);
        if (ax>=gxi) and (ax<=gxf) and (not so_10) then lineto(ax,gyf);

        if tp_disp=3 then { ploto a fase }
        begin
          moveto(ax,gyi_f);
          lineto(ax,gyf_f);
        end;


        actu:=actu+inc1;
        auxr:=log10(actu);
        auxi:=trunc(auxr);       if (auxr<0) then dec(auxi);
        if auxi>lb then
        begin
          lb:=auxi;
          inc1:=power(10,lb);

          if (ax>=gxi) and (ax<=gxf) and so_10 then lineto(ax,gyf);
        end;
      end;
    end;
  end;


  procedure log_y;
  var
    dy,ay:integer;
    inc1,actu,mx1,e1:single;
    lb:integer;
    so_10:boolean;

  begin
    if not Desenha_GradeY or (nseq>1) then exit;

    with MyMetafile do
    begin
      dy:= round((gyf-gyi)/ndivy);
      so_10:= (dy<hy_aux);
      lb:=round(miny1)-1;
      inc1:=power(10,lb);
      actu:=power(10,miny1);
      mx1:=power(10,maxy1);

      while (actu<=mx1) do
      begin
        e1:=log10(actu);
        ay:=gyi - round(scale_y*(maxy1-e1));
        moveto(gxi+1,ay);
        if ((ay>=gyi) and (ay<=gyf) and (not so_10)) then lineto(gxf-1,ay);

        if (actu/inc1)>9.5 then
        begin
          inc(lb);
          inc1:=power(10,lb);
          if (ay>=gyi) and (ay<=gyf) and (so_10) then lineto(gxf-1,ay);
        end;
        actu:=actu+inc1;
      end;
    end;
  end;

  procedure grade_fase;
  var i1,n1,auxy:integer;
      auxr,di:single;
      s1:string;
  begin
    if (not Desenha_GradeY) or (tp_disp<>3) then exit;
    n1:=4;
    auxr:=(gyf_f-gyi_f)/n1;
    s1:='888';
    with MyMetaFile do
    begin
      i1:=round(1.5*textheight(s1));
      if auxr<i1 then n1:=2;
      di:=(gyf_f-gyi_f)/n1;
      for i1:=0 to n1 do
      begin
        auxy:=gyi_f+round (i1*di);
        moveto(gxi+1,auxy);
        if i1<=n1 then lineto(gxf-1,auxy);
      end;
    end;
  end;


begin
{  if nseq>1 then exit; }

  with MyMetafile do
  begin
    pen.Color:=CorGrade;
    case tp_scalX of
      0:lin_x;
      1:log_x;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;

    grade_fase;

    if ndivy=1 then ndivy:=2;
    case tp_scalY of
      0:lin_y;
      1:log_y;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;
  end;
end;

{******************************************************************************* }
{*******************************************************************************}

procedure regiao_grafico.plotar_grafico(MyMetafile:TMetafileCanvas);

  procedure get_ponto_grafico(pos1:integer; var x1,y1,y3:integer;var ry1,ry3:single);
  var r1:single;
  begin
    x1:=gxf - round(scale_x*(maxx1-EscV(vetx^[pos1]{+ValorX_Inicial},tp_scalX)));
{    x1:=gxf - round(scale_x*(maxx1-EscV(pos1*DeltaX+ValorX_Inicial,tp_scalX)));}
    ry3:=0;
    case tp_disp of
      0:begin  { tempo }
          ry1:=Vet_Data^[pos1].a;
          if Tempo_min_max then
          begin
            ry3:=Vet_Data^[pos1].b;
            r1:=ry3;
            if r1>maxy then r1:=maxy else if r1<miny then r1:=miny; { para evitar range-check }

            y3:=gyi-round(scale_y*(maxy1-EscV(r1,tp_scalY)));
            if y3<=(gyi+1) then y3:=gyi+1;  if y3>=(gyf-1) then y3:=gyf-1;
          end;
        end;
      1,3:begin { amplitude ;  amplitude e fase }
            ry1:=ampl[pos1];
            if tp_disp=3 then
            begin
              ry3:=get_phase( Vet_data^[pos1].a,Vet_data^[pos1].b );
              y3:=gyi_f-round( scale_y1*( 180- ry3));  { vou plotar a fase }
              if y3<=(gyi_f+1) then y3:=gyi_f+1;  if y3>=(gyf_f-1) then y3:=gyf_f-1;
            end;
          end;
      2:ry1:=get_phase(vet_data[pos1].a,vet_data[pos1].b); { phase }
      4,5:begin { rms, dB }
            ry1:=sqrt(ampl[pos1]*Deltaf);
            if tp_disp=5 then ry1:=20*ln(ry1/REF_DB)/ln(10);
          end;
      6:;  {1/3 oitava }
      7:ry1:=vet_data[pos1].a; { parte real }
      8:ry1:=vet_data[pos1].b; { parte complexa}
      9:;  { coerencia }
    end;


    r1:=ry1;
    if r1>maxy then r1:=maxy else if r1<miny then r1:=miny; { para evitar range-check }
    y1:=gyi-round(scale_y*(maxy1-EscV(r1,tp_scalY)));

    if x1<=(gxi+1) then x1:=gxi+1;  if x1>=(gxf-1) then x1:=gxf-1;
    if y1<=(gyi+1) then y1:=gyi+1;  if y1>=(gyf-1) then y1:=gyf-1;
  end;


var
  i1:integer;
  x1,y1,x2,y2,y3,y4:integer;
  r1,r2,rmn1,rmx1,rmn2,rmx2:single;
  mn1,mx1,mn2,mx2:integer;

begin
  if bd_ini>bd_fin then exit;

  with MyMetaFile do
  begin
    if tp_tracado=4 then pen.color:=CorGrade
    else pen.Color:=CorGrafico;
    font.color:=CorGrafico;
    brush.Color :=CorGrafico;

    npt_aux:=0;

    get_ponto_grafico(bd_ini,x1,y1,y3,r1,r2);

    mn1:=y1;  mx1:=y1;
    rmn1:=r1; rmx1:=r1;

    if Tempo_min_max then
    begin
      if mn1>y3 then mn1:=y3;        if mx1<y3 then mx1:=y3;
      if rmn1>r2 then rmn1:=r2;      if rmx1<r2 then rmx1:=r2;
    end
    else
      if tp_disp=3 then
      begin
        mn2 :=y3;       mx2 :=y3;
        rmn2:=r2;       rmx2:=r2;
      end;
    for i1:=1 to 4098 do aux_posx1[i1]:=-30000;

    for i1:=bd_ini+1 to bd_fin-1 do
    begin
      get_ponto_grafico(i1,x2,y2,y4,r1,r2);
      if (x1<>x2) then
      begin
        if (mn1=mx1) then
        begin
          moveto(x1,y1);
          if Tempo_min_max then
          begin
            lineto(x2,y2);  lineto(x2,y4);
            moveto(x1,y1); lineto(x1,y3);
            lineto(x2,y4);
          end
          else
          begin
            case tp_tracado of
              2:lineto(x2,y1);
              3:begin
                  lineto(x2,y1);
                  lineto(x2,gyf-1);
                end;
              4:begin
                  rectangle(x1,y1,x2,gyf-1);
                end;
            end;
            if tp_tracado<4 then lineto(x2,y2);
            if tp_disp=3 then
            begin
              moveto(x1,y3); lineto(x2,y4);
            end;
          end;
        end
        else
        begin
          moveto(x1,mn1);
          lineto(x1,mx1);
          lineto(x2,y2);
          if tp_disp=3 then
          begin
            moveto(x1,mn2);
            lineto(x1,mx2);
            lineto(x2,y4);
          end;
        end;

        inc(npt_aux);
        aux_posx1 [npt_aux]:=x1;
        aux_posy1 [1,npt_aux]:=mx1;          aux_posy1 [2,npt_aux]:=mn1;

        aux_vx^[npt_aux]:=(i1-1)*deltax1;

        aux_data1^[npt_aux].a:=rmx1;         aux_data1^[npt_aux].b:=rmn1;

        x1:=x2;                              y1:=y2;
        if Tempo_min_max or (tp_disp=3) then y3:=y4;

        mn1:=y1;    mx1:=y1;
        rmn1:=r1;   rmx1:=r1;
        if Tempo_min_max then
        begin
          if mn1 >y3 then mn1 :=y3;       if mx1 <y3 then mx1 :=y3;
          if rmn1>r2 then rmn1:=r2;       if rmx1<r2 then rmx1:=r2;
        end
        else
          if tp_disp=3 then
          begin
            aux_posy2 [1,npt_aux]:=mx2;         aux_posy2 [2,npt_aux]:=mn2;
            aux_data2^[npt_aux].a:=rmx2;        aux_data2^[npt_aux].b:=rmn2;
            mn2 :=y3;   mx2 :=y3;               rmn2:=r2;   rmx2:=r2;
          end;

      end
      else
      begin
        if mn1 >y2 then mn1:=y2;     if mx1 <y2 then mx1:=y2;
        if rmn1>r1 then rmn1:=r1;    if rmx1<r1 then rmx1:=r1;
        if Tempo_min_max then
        begin
          if mn1>y4 then mn1:=y4;        if mx1<y4 then mx1:=y4;
          if rmn1>r2 then rmn1:=r2;      if rmx1<r2 then rmx1:=r2;
        end
        else
          if tp_disp=3 then
          begin
            if mn2 >y4 then mn2 :=y4;     if mx2 <y4 then mx2 :=y4;
            if rmn2>r2 then rmn2:=r2;     if rmx2<r2 then rmx2:=r2;
          end;
      end;
    end;
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure poe_cabecalho_rodape(tp_disp,tp_arqu,tp_histo:byte; clb,clf:TColor; cabec:string; w1,h1:integer; MyMetaFile:TMetaFileCanvas);

var
  auxh,auxw:integer;
  s1:string;

begin
  with MyMetaFile do
  begin
    pen.Color:=Clf;
    brush.Color :=Clb;
    rectangle(0,0,w1,h1); {0,0,w1+2,h1+2); {LARGURA_META_GRAF,ALTURA_META_GRAF1); { limpar todo o grafico }

    auxw:=textwidth(cabec);
    auxw:= round((w1 - auxw)/ 2);

    auxh:=textheight(cabec);
    auxh:= round((h1 - auxh)/ 2);

    pen.Color:=Clf;
    TextOut(auxw,auxh,cabec);   

    case tp_disp of
      0:begin
          case tp_arqu of
             20:begin
                  s1:='Histogramas - Plotagem de ';
                  case tp_histo of
                    1:s1:=s1+'Mínimos';
                    2:s1:=s1+'Máximos';
                    3:s1:=s1+'Médias';
                    4:s1:=s1+'Variancia';
                    5:s1:='R.M.S.';
                    6:s1:='Crest Factor';
                  end;
                end;
             30:s1:='Tempo em Nível - Amplitude por Bandas';
             31:s1:='Cruzamentos por Nível - Amplitude por Bandas';
             32:s1:='Densidade de Probabilidade - Amplitude por Bandas';
             40:s1:='Range Pair - Numero de Ciclos';
             else s1:='Tempo (seg)';
          end;
        end;
      else s1:=Tipo_Resultado[tp_disp]+'  - Frequencia   (Hz)';
    end;
    auxw:=textwidth(s1);
    auxw:= round((w1-auxw)/ 2);
    auxh:=round(1.1*textheight(s1));
    textout(auxw,h1-auxh,s1);

    font.size:=font.size-1;

    s1:='8888888';
    auxw:=textwidth(s1);

//    textout(auxw,1,Tipo_Resultado[tp_disp]);
    textout(auxw,1,'Cabecalho');// Tipo_Resultado[tp_disp]);

  end;
end;

{*******************************************************************************}
{ retorn false se coloquei cursor vertical }
{*******************************************************************************}

function regiao_grafico.poe_cursor(limpar,com_cursor,PoeX:boolean; x1:integer; img1:TImage):boolean;
{var auxi:integer;
    s1:string;
    y1,y2,i1,i2,pos1:integer;
    rx1,r1,r2:single;  }

var i0,i1,i2,auxi,y1:integer;
    sv1:TPenMode;
    sv_c1,sv_c2:TColor;
    s1:string;

begin
  poe_cursor:=false;
  if (x1>=gxi) and (x1<=gxf) then
  begin
    i0:=1;
    while(aux_posx1[i0]<x1) and (i0<=npt_aux) do inc(i0);

    x1:=aux_posx1[i0];
    if x1=-30000 then exit;


    sv1:=Img1.Canvas.pen.Mode;
    sv_c1:=img1.Canvas.brush.Color;
    sv_c2:=img1.Canvas.pen.Color;

    img1.Canvas.pen.Color:=not CorFundoGrafico; // clblack; // clgreen; {not CorFundoGrafico;}
    Img1.Canvas.pen.Mode:=PmNot;

    if com_cursor then {and (x1>0) then {nseq=1 then}
    begin
      img1.Canvas.MoveTo(x1,gyi+1);
      img1.Canvas.LineTo(x1,gyf-1);
      if tp_disp=3 then
      begin
        img1.Canvas.MoveTo(x1,gyi_f+1);
        img1.Canvas.LineTo(x1,gyf_f-1);
      end;
      poe_cursor:=true;
    end;  

    auxi:=(gxf-gxi) div 40;
    y1:=aux_posy1[1,i0];        if y1<(gyi+1) then y1:=gyi+1;           if y1>(gyf-1) then y1:=gyf-1;
    img1.Canvas.MoveTo(x1-auxi,y1);
    img1.Canvas.LineTo(x1+auxi,y1);

    if aux_posy1[1,i0]<>aux_posy1[2,i0] then
    begin
      y1:=aux_posy1[2,i0];      if y1<(gyi+1) then y1:=gyi+1;           if y1>(gyf-1) then y1:=gyf-1;
      img1.Canvas.MoveTo(x1-auxi,y1);
      img1.Canvas.LineTo(x1+auxi,y1);
    end;

    if (tp_disp=3) and (nseq=1) then
    begin
      y1:=aux_posy2[1,i0];        if y1<(gyi_f+1) then y1:=gyi_f+1;           if y1>(gyf_f-1) then y1:=gyf_f-1;
      img1.Canvas.MoveTo(x1-auxi,y1);
      img1.Canvas.LineTo(x1+auxi,y1);

      if aux_posy2[1,i0]<>aux_posy2[2,i0] then
      begin
        y1:=aux_posy2[2,i0];      if y1<(gyi_f+1) then y1:=gyi_f+1;           if y1>(gyf_f-1) then y1:=gyf_f-1;
        img1.Canvas.MoveTo(x1-auxi,y1);
        img1.Canvas.LineTo(x1+auxi,y1);
      end;
    end;


    Img1.Canvas.pen.Mode:=sv1;
    img1.Canvas.brush.Color :=CorFundoGrafico;
    img1.Canvas.font.Color:=CorGrafico;

    if limpar then s1:='                   ' else Converte_Real_String(aux_data1^[i0].a,s1);
    i1:=largura_nome - img1.canvas.TextWidth(s1);

    auxi:=y+(nseq-1)*(hy_aux-2)+1;
    img1.canvas.textout(i1,auxi,s1);

    if (aux_posy1[1,i0]<>aux_posy1[2,i0]) or limpar then
    begin
      if limpar then s1:='               ' else Converte_Real_String(aux_Data1^[i0].b,s1);
      i2:=i1 - img1.canvas.TextWidth(s1);
      img1.canvas.textout(i2,auxi,s1);
    end;

    if (tp_disp=3) and (nseq=1) then
    begin
      if limpar then s1:='                   ' else Converte_Real_String(aux_data2^[i0].a,s1);
      i1:=largura_nome - img1.canvas.TextWidth(s1);

//      auxi:=y+(nseq-1)*(hy_aux-2)+1;
      auxi:=gyi_f-round(1.1*img1.canvas.Textheight(s1));
      img1.canvas.textout(i1,auxi,s1);

      if (aux_posy1[1,i0]<>aux_posy1[2,i0]) or limpar then
      begin
        if limpar then s1:='               ' else Converte_Real_String(aux_Data2^[i0].b,s1);
        i2:=i1 - img1.canvas.TextWidth(s1);
        img1.canvas.textout(i2,auxi,s1);
      end;
    end;


    if PoeX then
    begin
      img1.Canvas.brush.Color :=CorFundoGrafico;
      img1.Canvas.font.Color:=CorGrafico;
      if limpar then
      begin
        s1:='                   ';
        img1.Canvas.brush.Color :=CorFundoEscala;
      end
      else Converte_Real_String(Aux_VX^[i0]{+ValorX_Inicial},s1);
      i1:=gxf-img1.Canvas.Textwidth(s1);
      auxi:=gyf+ round(1.2*img1.Canvas.Textheight(s1));

      img1.canvas.textout(i1,auxi,s1);

    end;

    img1.Canvas.brush.Color :=sv_c1;
    img1.Canvas.pen.Color :=sv_c2;

  end;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure regiao_grafico.Valores_Reais(x1,y1:integer; var rx1,ry1:single);

begin
  rx1 := maxx1 - (gxf-x1)/scale_x;
  if tp_scalx=1 then rx1:=power(10,rx1);
  ry1:=0;
  ry1:= maxy1- (gyi-y1)/scale_y;
  if tp_scaly=1 then ry1:=power(10,ry1);

{  y1:=gyi-round(scale_y*(maxy1-EscV(r1,tp_scalY)));  }

end;

{*******************************************************************************}
{*******************************************************************************}

procedure Regiao_Grafico.get_dados_zoom ( ComDados:boolean;  var Valx1,deltx,deltf,mny,mxy:single;
                                          var tot1,bd1,bd2:integer;
                                          var tp1:boolean;
                                          vet0:p_arr4096;
                                          vet1:P_Spectrum);
begin
//  Valx1:=ValorX_Inicial;
  deltx:=deltax1;
  deltf:=deltaf;
  mny:=miny_dados;
  mxy:=maxy_dados;
{ if tp_scaly=1 then
  begin
    mny:=power(10,mny);
    mxy:=power(10,mxy);
  end;}
  tot1:=npt;
  bd1:=bd_ini;
  bd2:=bd_fin;
  tp1:=Tempo_Min_Max;
  if ComDados then
  begin
    vet0^:=vetx^;
    vet1^:=Vet_Data^;
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

function Regiao_Grafico.get_limites_X ( var mnx,mxx:single):boolean;
begin
  Get_Limites_X:=false;
  if not Escala_AutoX then exit;

  mnx:=minx;
  mxx:=maxx;
  Get_Limites_X:=true;
end;

{*******************************************************************************}
{*******************************************************************************}

procedure Regiao_Grafico.set_dados_zoom ( ComDados:boolean;  Valx1,deltx,mnx,mxx,mny,mxy:single; tot1,bd1,bd2:integer;
                                          tp1:boolean; vet0:p_arr4096; vet1:P_Spectrum);
begin
//  ValorX_Inicial:=Valx1;
  minx:=mnx;
  maxx:=mxx;
  deltax1:=deltx;
  miny_dados:=mny;
  maxy_dados:=mxy;
  miny:=mny;
  maxy:=mxy;
  npt:=tot1;
  bd_ini:=bd1;
  bd_fin:=bd2;
  tempo_min_max:=tp1;
  if ComDados then
  begin
    vet_data^:=vet1^;
    vetx^:=vet0^;
  end;

  preparar_escalas;
end;



end.
