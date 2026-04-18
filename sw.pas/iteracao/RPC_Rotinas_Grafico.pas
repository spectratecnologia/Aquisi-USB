unit RPC_Rotinas_Grafico;

interface

uses graphics,structure,windows,extctrls,math;  {## inclusao de math para fazer conta de mínimos}

type

  RegiaoGrafico = object
    xi,xf,yi,yf:integer;    { limites da area do grafico }
    numdiv1,numdiv2,        { nº de divisões }
    textw,texth:integer;
    numera_pt,
    liga_pontos,
    ComGrade:boolean;

    offx,offy:longint;

    gx1,gy1,gx2,gy2:single;   { limites em coordenadas }
    klx,kly: single;

    act_wind:byte;    {----- variaveis para execucao do zoom na projecao -----}
    wind_lim:array[1..10,1..4] of single;

    aux_meta:TMetaFileCanvas;

    procedure inicializar_dados(MyMetafile1:TMetafile; Image1:TImage);
    procedure finalizar_grafico;

    procedure write_numb(x1,y1,i1:integer);
    procedure line_clip(x1,y1,x2,y2:integer;n1:integer;last_pt,wr_pt:boolean);
    procedure point_clip(x1,y1,n1:integer);

    procedure calcula_k;
    function eixo_X_no_meio:boolean;
    function in_pt(x1,y1:single): boolean;

    procedure draw_line(x1,y1,x2,y2:single;n1:integer;lpt,wr_pt:boolean);
    procedure draw_point(x1,y1:single;n1:integer);
    procedure draw_escala;
    procedure plota_pts;
    procedure plota_elementos;
  end;


implementation

uses Rotinas_Uteis;

procedure RegiaoGrafico.inicializar_dados(MyMetafile1:TMetafile; Image1:TImage);
var i1:integer;
begin
  numera_pt:=false;  liga_pontos:=true;
  act_wind:=0;

  gx1:=0;     gx2:=2000;  // eixo X
  gy1:=-10;   gy2:=10;    // eixo Y
  numdiv1:=10;  numdiv2:=10;  // divisões por eixo

//  for i1:=0 to 2000 do dados[i1]:=sin(2*pi*i1/2000);  //seno[i1]:=sin(2*pi*i1/2000);  // simulo sinal senoidal
//  dados^:=seno^;
end;

{******************************************************************************}
procedure RegiaoGrafico.finalizar_grafico;
begin
//
end;

{******************************************************************************}
procedure RegiaoGrafico.write_numb(x1,y1,i1:integer);
var
  ms1:string;
  p1,p2:word;
  exp:byte;
  k1:single;
  sv1:TBrushStyle;
  j1:byte;

begin
  if (x1>xi) and (x1<xf) and (y1>yi) and (y1<yf) then
  begin
    with Aux_Meta do
    begin
      if (i1<>0) and numera_pt then
      begin
        j1:=texth div 3;   moveto(x1,y1-j1);  lineto(x1,y1+j1);
        j1:=textw div 3;   moveto(x1-j1,y1);  lineto(x1+j1,y1);
        moveto(x1,y1);

        ms1:='';

        // ????

        sv1:=Brush.style;
        Brush.Style:=bsclear;

        textout(x1,y1,ms1);
        Brush.Style:=sv1;
      end;
    end;
  end;
end;

{******************************************************************************}
procedure RegiaoGrafico.point_clip(x1,y1,n1:integer);
begin
  if ((x1>xi) and (x1<xf) and (y1>yi) and (y1<yf)) then write_numb(x1,y1,n1);
end;

{******************************************************************************}
procedure RegiaoGrafico.line_clip(x1,y1,x2,y2:integer;n1:integer;last_pt,wr_pt:boolean); { make sure that vector is in the window }
begin
  if ((x1<>x2)  or (y1<>y2)) then
  begin
    if wr_pt then
    begin
      write_numb(x1,y1,n1);
      if last_pt then write_numb(x2,y2,n1+1);
    end;
    Aux_Meta.moveto(x1,y1); Aux_Meta.lineto(x2,y2);
  end;
end;

{******************************************************************************}
procedure RegiaoGrafico.draw_line(x1,y1,x2,y2:single;n1:integer;lpt,wr_pt:boolean);
var a1,a2,b1,b2:integer;
begin
  a1:=xi+round((x1-gx1)*klx);
  a2:=xi+round((x2-gx1)*klx);
  b1:=yf+round((y1-gy1)*kly);
  b2:=yf+round((y2-gy1)*kly);

  line_clip(a1,b1,a2,b2,n1,lpt,wr_pt);
end;

{******************************************************************************}
procedure RegiaoGrafico.draw_point(x1,y1:single;n1:integer);
var a1,b1:integer;
begin
  a1:=xi+round((x1-gx1)*klx);
  b1:=yf+round((y1-gy1)*kly);

  point_clip(a1,b1,n1);
end;

{******************************************************************************}
procedure RegiaoGrafico.calcula_k;
begin
  if abs(gx2-gx1)>0 then klx:=(xf-xi)/(gx2-gx1) else klx:=1;
  if abs(gy2-gy1)>0 then kly:=(yi-yf)/(gy2-gy1) else kly:=1;
end;

{******************************************************************************}
function RegiaoGrafico.eixo_X_no_meio: boolean;
begin
  if gy1<>0 then
  begin
    eixo_X_no_meio:=(gy2/gy1)<0;
  end
  else eixo_X_no_meio:=false;
end;

{******************************************************************************}
function RegiaoGrafico.in_pt(x1,y1:single): boolean;
begin
  in_pt:=(x1>=gx1) and (x1<=gx2) and (y1>=gy1) and (y1<=gy2);
end;

{******************************************************************************}
procedure RegiaoGrafico.draw_escala;
var
  ch1:char;
  ndiv,    {## plotador de divisao}
  pos_eixo,
  stepx2,stepy2,   {## step em pixels}
  b2,b3:integer;
  stepx,stepy,
  b2t,b3t, {## valores teoricamente corretos para b2 e b3}
  x11,x22,y11,y22:single;
  auxs,auxs1:string;
  i1,i2,n1,n2:byte;
  aux1,mx1:single;
  h1,w1,w2:integer;
  cd1:byte;
  ClG,ClE:TColor;
  StG,StE:TPenStyle;
  kc:single;   {## fator de correcao}

begin
  ClG:=clSilver; //hard_cnf2^.cores[5];
  StG:=psDot;  //TPenStyle(Hard_cnf2^.TpTraco[5]);

  ClE:=clBlack;  //hard_cnf2^.cores[6];
  StE:=psSolid;  //TPenStyle(0);


  with Aux_Meta do
  begin
    pen.Color:=ClE;
    pen.Style:=StE;
    font.color:=ClE;

    calcula_k;

    if numdiv1>1 then stepx:=abs(gx2-gx1)/(numdiv1) else stepx:=abs(gx2-gx1);   // gx1 vai ficar em zero
    if numdiv2>1 then stepy:=abs(gy2-gy1)/(numdiv2) else stepy:=abs(gy2-gy1);

    y22:=gy1/stepy;
    y22:=gy1-stepy*trunc(y22);
    y11:=gy1-y22;

    x22:=gx1/stepx;
    x22:=gx1-stepx*trunc(x22);
    x11:=gx1-x22;

    stepx2:=round(stepx*klx);    // calcula o passo em pixels, para que nao propague o erro em muliplicacao
    stepy2:=round(stepy*kly);


    //****** EIXO X ************
    // eixo pode estar no meio da tela ou no canto de baixo
    //if eixo_X_no_meio then pos_eixo:=yi-round(gy2*kly) else
    pos_eixo:=yf;  // por enquanto, vai ficar sempre abaixo

    moveto(xi,pos_eixo);
    lineto(xf,pos_eixo);  //lineto(xf,yf);

    TextOut(xf+textw,pos_eixo-(texth div 2),'t');  //    TextOut(xf+textw,yf-(texth div 2),'t');


    w1:=textw div 2;
    h1:=texth div 2;

    ndiv:=0;
    b3:=xi+round((x11-gx1)*klx);
    b3t:=xi+(x11-gx1)*klx;

    cd1:=0;
    if abs(stepx)<1 then
    begin
      if abs(stepx)<0.1 then cd1:=2 else cd1:=1;
    end;

    repeat
      if (x11>=gx1) then
      begin
        b2:=b3+ndiv*stepx2;         {## passos em stepx2}
        b2t:=b3t+ndiv*stepx*klx;  {## calcula valor teorico}
        kc:=b2t/b2;    {## recalcula kc}
        b2:=round(b2*kc);  {## aplica fator de correcao em b2}

        if comGrade then
        begin
          pen.Color:=ClG;     Pen.Style:=StG;
          moveto(b2,yi);      lineto(b2,pos_eixo);
          pen.Color:=ClE;     Pen.Style:=StE;
        end
        else moveto(b2,pos_eixo); //moveto(b2,yf);
        lineto(b2,pos_eixo+h1);  //lineto(b2,yf+h1);

        str(x11:6:cd1,auxs);  TiraEspacos(auxs);
        w2:=textwidth(auxs) div 2;
        textout(b2-w2,pos_eixo+h1,auxs);  //textout(b2-w2,yf+h1,auxs);
      end;
      x11:=x11+stepx;
      inc(ndiv);  {## acrescenta passo}
    until (x11>gx2);


    //****** EIXO Y ************
    moveto(xi,yi);
    lineto(xi,yf);  // eixo y

    textout(xi,yi-texth,'V');

    ndiv:=0;
    b3:=yf+round((y11-gy1)*kly);
    b3t:=yf+(y11-gy1)*kly;

    cd1:=0;
    if abs(stepy)<1 then
    begin
      if abs(stepy)<0.1 then cd1:=2 else cd1:=1;
    end;

    repeat
      if (y11>=gy1) then
      begin

        b2:=b3+ndiv*stepy2;           {## passos em stepy2}
        b2t:=b3t+ndiv*stepy*kly;  {## calcula valor teorico}
        kc:=b2t/b2;    {## recalcula kc}
        b2:=round(b2*kc);  {## aplica fator de correcao em b2}

        if comGrade then
        begin
          pen.Color:=ClG;     Pen.Style:=StG;
          moveto(xf,b2);      lineto(xi,b2);
          pen.Color:=ClE;     Pen.Style:=StE;
        end
        else moveto(xi,b2);
        lineto(xi-w1,b2);

        str(y11:6:cd1,auxs);  TiraEspacos(auxs);
        w2:=textwidth(auxs);
        textout(xi-w2-textw,b2-h1,auxs);
      end;
      y11:=y11+stepy;
      inc(ndiv);   {## acrescenta passo}
    until (y11>gy2);
  end;
end;

{******************************************************************************}
procedure RegiaoGrafico.plota_pts;
var
  i1:integer;
  x1,y1,x2,y2,x3,y3:single;
  last_pt:boolean;
  plano_e:byte;
  cota_e:single;
  tote:integer;
  n1,n2:byte;
  el_in:boolean;
  i2:byte;

begin
  Aux_Meta.pen.Color:=clBlue;   //hard_cnf2^.cores[1];
  Aux_Meta.Pen.Style:=psSolid;  //TPenStyle(Hard_cnf2^.TpTraco[1]);

  last_pt:=false;
  tote:=2000;

  for i1:=0 to tote-1 do
  begin
    x1:=i1;
    y1:=dados^[i1];
    x2:=i1+1;
    y2:=dados^[i1+1];

    if in_pt(x1,y1) and in_pt(x2,y2) then
    begin
      if liga_pontos then
      begin
        if (i1=(tote-1)) then last_pt:=true;
        draw_line(x1,y1,x2,y2,i1,last_pt,true);
      end
      else draw_point(x1,y1,i1);
    end;
  end;

  if numera_pt then draw_point(x2,y2,tote);

  Aux_Meta.Pen.Style:=TPenStyle(0);
end;

{******************************************************************************}
procedure RegiaoGrafico.plota_elementos;
var
  i1:integer;
begin
  draw_escala;

  plota_pts;

end;



end.
