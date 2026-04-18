unit Fat2Mat_02;

interface
uses graphics,structure,windows,extctrls;

const
  p_surv : array [1..13] of single = (99.95,99.4,97.7,93,84,69,50,31,16,6.7,2.3,0.6,0.15);

type

  plt_point = array [1..8,1..2] of integer;
  pt_type = array[1..8,1..3] of integer;


  RegiaoGrafico_3D = object

    textw,texth:integer;        // largura e altura do caracter padrao

    xd1,yd1,xd2,yd2,           // ## variaveis para colocacao dos dados de dano
    x0,y0,  // ## deslocam os valores que vao para as tabelas

    xi,xf,yi,yf:integer;        // limites da area do grafico
    offx_ax,offy_ax:integer;    // offset para deslocar o centro do gráfico

    Matriz:arr16;
    teta,gama:single;       { teta e gama da plotagem 3D }
    quadr:byte;
    ax_lim:array[1..3] of integer;


    is_preview,              // ## permite visualizacao exata
    is_printer:boolean;

    aux_meta:TMetaFileCanvas;

   // registro do rainflow

    n_repet:integer;

    Arquivo_ok:boolean;
    Nome_Arquivo:string;
    canal0:integer;

    tp_arq:byte;

    hd1:ptr_file_head;
    regr:ptr_rain_type;
    reg_f2m: ptr_Fat2Mat_head;
    reg_sig: ptr_reg_tensao;
    reg_def: ptr_reg_deformacao;

    val_dano:arr_32;
    dano_total:single;         // deve ser em porcentagem

    Fator_equiv:single;
    Desc_equiv:string;

    procedure inicializar_grafico;
    procedure terminar_grafico;

    procedure rot_pt(x1,y1,z1:single; var outx,outy:integer);

    procedure prep_mat;

    procedure limites_grafico(var xmin,ymin,xmax,ymax:integer);

    procedure line(x1,y1,x2,y2:integer);
    procedure draw_axx(zdiv:integer;maxz:single);
    procedure draw_axy(zdiv:integer;maxz:single);
    procedure draw_grid(nbx,nby:integer; dfscale,fscal_min,fscal_max:
                    single;binix,biniy:integer;rain1:boolean);
    procedure plot_bar(vet:plt_point;lv:integer);


    procedure get_limit_bands(var ini_bx,last_bx,ini_by,last_by:integer);


{   em 06/10/2005 - passei para Fat2Mat_basicas para unificar num lugar os procedimentos de calculo de dano
    function  calcula_dano_banda0(ncic:longint; min1,max1:single):single;
    procedure corrige_curva_kf;
    procedure calcular_dano (var max_ampl_rain,max_ampl_dano,danot:single);   }

    procedure plotar_dano_3d;
    procedure plotar_rainflow_3d;

    function  Selecionar_Canal(cn1:integer):boolean;

    function  checa_junta_material:boolean;
    procedure plota_monotonica;
    procedure plota_sn_tensao;
    procedure plota_sn_deform;

    procedure plota_kt_vida;
    procedure get_newb_newk(n1,n2:integer;r2,k1, kf1,kf2:single;
                                  var nr2,nk1:single);

    procedure plota_kf_vida;
    procedure plota_prob_falha;

  end;

  ptr_RegiaoGrafico_3D = ^RegiaoGrafico_3D;

implementation

uses file_io,Mathematic_FFT,fat2mat_basicas,rotinas_uteis, Math;


const
  seq_plt : array[1..4,1..10] of integer = ((2,6,5,8,4,3,6,7,8,3),
                                            (1,5,8,7,3,2,5,6,7,2),
                                            (4,8,7,6,2,1,8,5,6,1),
                                            (3,7,6,5,1,4,7,8,5,4));

  mat_zero : arr16 = ((0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
                      (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),(0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0));

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3d.inicializar_grafico;
begin
  teta:=pi/4;
  gama:=teta;

  is_printer:=false;
  is_preview:=false;    // ## criei e inicializei is_preview

  canal0:=0;
  Fator_equiv:=1;
  Desc_equiv:='Equivalente';


  new(hd1);
  new(regr);
  new(reg_f2m);
  new(reg_sig);
  new(reg_def);
  reg_F2M^:= reg_fat2Mat_head^;

  if (reg_F2m^.elem_sel_sig<1) then reg_F2m^.elem_sel_sig:=1;
  if (reg_F2m^.elem_sel_def<1) then reg_F2m^.elem_sel_def:=1;

  if reg_F2M^.elem_sel_sig>0 then reg_sig^:= reg_Fat2Mat_arr^.sig_arr[ reg_F2M^.elem_sel_sig];
  if reg_F2M^.elem_sel_def>0 then reg_def^:= reg_Fat2Mat_arr^.def_arr[ reg_F2M^.elem_sel_def];

  reg_F2M^.tipo_analise:=0;
  reg_F2M^.metodo:=0;
  Arquivo_ok:=false;

end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3d.Terminar_grafico;
begin

  reg_Fat2Mat_Head^:=reg_F2M^;

  dispose(hd1);
  dispose(regr);
  dispose(reg_f2m);
  dispose(reg_sig);
  dispose(reg_def);
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.rot_pt(x1,y1,z1:single; var outx,outy:integer);
var mat1,mat2:arr16;
begin
  mat1:=mat_zero;

  mat1[1,1]:=x1;
  mat1[1,2]:=y1;
  mat1[1,3]:=z1;
  mult_mat(mat1,matriz,4,4,mat2);
  outx:=offx_ax+round(mat2[1,1]);
  outy:=offy_ax+round(mat2[1,2]);
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3d.prep_mat;
var
  alfa,beta:extended;
  aux,inca:extended;
  vpt1:v_point;

begin
  vpt1[1]:=cos(teta);
  vpt1[2]:=sin(teta);
  if (abs(cos(gama))<0.05) then vpt1[3]:=100 else vpt1[3]:=sin(gama)/cos(gama);


  if ((vpt1[1]>=0)and(vpt1[2]>=0)) then quadr:=1
  else if ((vpt1[1]<0)and (vpt1[2]<0)) then quadr:= 3
    else if (vpt1[1]>=0) then quadr := 2
      else quadr := 4;

  if (abs(vpt1[1])<1e-8) then vpt1[1]:= 1e-12;
  if (abs(vpt1[2])<1e-8) then vpt1[2]:= 1e-12;
  if (vpt1[3]<1e-8) then vpt1[3]:= 1e-12;
  if (vpt1[1]>=0) then inca:= -pi/2 else inca:= pi/2;

  alfa :=inca-arctan(vpt1[2]/vpt1[1]);
  if (vpt1[3]=0) then beta:=0
  else
  begin
    aux :=sqr(vpt1[1]) + sqr(vpt1[2]);
    aux:=sqrt(aux)/vpt1[3];
    aux:=arctan(aux);
    beta:=pi-aux;
  end;
  if ((abs(vpt1[1])<1e-8)and(abs(vpt1[2])<1e-8))then alfa:=-pi/2;

  matriz[1,1]:=cos(alfa);              matriz[1,2]:=sin(alfa)*cos(beta);
  matriz[1,3]:=sin(alfa)*sin(beta);    matriz[1,4]:=0;

  matriz[2,1]:=-sin(alfa);             matriz[2,2]:=cos(alfa)*cos(beta);
  matriz[2,3]:=sin(beta);              matriz[2,4]:=0;

  matriz[3,1]:=0;                      matriz[3,2]:=-sin(beta);
  matriz[3,3]:=cos(beta);              matriz[3,4]:=0;

  matriz[4,1]:=0;                      matriz[4,2]:=0;
  matriz[4,3]:=0;                      matriz[4,4]:=1;

end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.line(x1,y1,x2,y2:integer);
begin
  with Aux_Meta do
  begin
    moveto(x1,y1);
    lineto(x2,y2);
  end;
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.draw_axx(zdiv:integer;maxz:single);
var
  i1:integer;
  vet : array [1..3,1..2] of integer;
  auxs:string[8];

  x1,y1,x2,y2,auxi:integer;
  aux1:single;

begin
  rot_pt(0,0,0,x1,y1);
  rot_pt(ax_lim[1],0,0,vet[1,1],vet[1,2]);
  rot_pt(0,0,ax_lim[3],vet[3,1],vet[3,2]);

  line (x1,y1,vet[1,1],vet[1,2]);
  line (x1,y1,vet[3,1],vet[3,2]);

  rot_pt(ax_lim[1],0,ax_lim[3],x1,y1);
  line (vet[3,1],vet[3,2],x1,y1);
  line (x1,y1,vet[1,1],vet[1,2]);


  Aux_Meta.pen.color:=reg_f2m^.GridColor;
  aux_meta.brush.Color := reg_f2m^.BackColor;

  for i1:=1 to zdiv do
  begin
    rot_pt(ax_lim[1],0,i1*ax_lim[3]/zdiv,x1,y1);

    rot_pt(0,0,i1*ax_lim[3]/zdiv,x2,y2);
    line (x1,y1,x2,y2);
    if (maxz>1) then
    begin
      auxi:= trunc(maxz*i1/zdiv);
      str(auxi:3,auxs);

      Aux_Meta.TextOut(x1-3*textw,y1,auxs);
    end
    else
    begin
      aux1:= maxz*i1/zdiv;
      str(aux1:7:5,auxs);
      Aux_Meta.TextOut(x1-7*textw,y1,auxs);
    end;
  end;
  Aux_Meta.pen.color:=reg_f2m^.ScaleColor;
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.limites_grafico(var xmin,ymin,xmax,ymax:integer);

var
  i1:integer;
  vet : array [1..3,1..2] of integer;
  x1,y1:integer;

begin

  rot_pt(0,0,0,x1,y1);

  xmin:=x1;  xmax:=x1;  ymin:=y1;  ymax:=y1;

  rot_pt(ax_lim[1],0,0,vet[1,1],vet[1,2]);
  rot_pt(0,ax_lim[2],0,vet[2,1],vet[2,2]);
  rot_pt(0,0,ax_lim[3],vet[3,1],vet[3,2]);

  for i1:=1 to 3 do
  begin
    if xmin>vet[i1,1] then xmin:=vet[i1,1];   if xmax<vet[i1,1] then xmax:=vet[i1,1];
    if ymin>vet[i1,2] then ymin:=vet[i1,2];   if ymax<vet[i1,2] then ymax:=vet[i1,2];
  end;


  rot_pt(ax_lim[1],0,ax_lim[3],vet[1,1],vet[1,2]);
  rot_pt(0,ax_lim[2],ax_lim[3],vet[2,1],vet[2,2]);
  rot_pt(ax_lim[1],ax_lim[3],0,vet[3,1],vet[3,2]);

  for i1:=1 to 3 do
  begin
    if xmin>vet[i1,1] then xmin:=vet[i1,1];   if xmax<vet[i1,1] then xmax:=vet[i1,1];
    if ymin>vet[i1,2] then ymin:=vet[i1,2];   if ymax<vet[i1,2] then ymax:=vet[i1,2];
  end;
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.draw_axy(zdiv:integer;maxz:single);

var
  i1:integer;
  vet : array [1..3,1..2] of integer;

  x1,y1,x2,y2:integer;

begin
  rot_pt(0,0,0,x1,y1);
  rot_pt(0,ax_lim[2],0,vet[2,1],vet[2,2]);
  rot_pt(0,0,ax_lim[3],vet[3,1],vet[3,2]);

  line (x1,y1,vet[2,1],vet[2,2]);
  line (x1,y1,vet[3,1],vet[3,2]);

  rot_pt(0,ax_lim[2],ax_lim[3],x1,y1);
  line (vet[3,1],vet[3,2],x1,y1);
  line (x1,y1,vet[2,1],vet[2,2]);


  Aux_Meta.pen.color:=reg_f2m^.GridColor;
  for i1:=1 to zdiv do
  begin
    rot_pt(0,ax_lim[2],i1*ax_lim[3]/zdiv,x1,y1);

    rot_pt(0,0,i1*ax_lim[3]/zdiv,x2,y2);
    line (x1,y1,x2,y2);

  end;
  Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.draw_grid(nbx,nby:integer; dfscale,fscal_min,fscal_max:
                    single;binix,biniy:integer;rain1:boolean);

var
  xysize : integer;
  i1,h2:integer;
  x1,y1,x2,y2:integer;
  auxc:string[12];

begin
  xysize := ax_lim[1];
  h2:= texth div 2;

  Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
  aux_meta.brush.Color := reg_f2m^.BackColor;

  for i1 := 1 to nbx do
  begin
    rot_pt(i1*xysize/nbx,xysize,0,x1,y1);
    rot_pt(i1*xysize/nbx,0,0,x2,y2);

    if (i1=nbx) then Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor else Aux_Meta.pen.color:=reg_f2m^.GridColor;

    line(x1,y1,x2,y2);

    if (i1=1) or (i1=nbx) then
    begin
      str((fscal_min+(binix+i1-1.5)*dfscale):8:2,auxc);
      Aux_Meta.TextOut(x1,y1,auxc);
    end;
  end;


  xysize := ax_lim[2];
  for i1 := 1 to nby do
  begin
    rot_pt(xysize,i1*xysize/nby,0,x1,y1);
      rot_pt(0,i1*xysize/nby,0,x2,y2);

    if(i1=nby) then Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor else Aux_Meta.pen.color:=reg_f2m^.GridColor;

    line(x1,y1,x2,y2);

    if (i1=1) or (i1=nby) then
    begin
      str((fscal_min+(biniy+(nby-(i1-1))-1.5)*dfscale):8:2,auxc);
      Aux_Meta.TextOut(x1-8*textw,y1+h2,auxc);
    end;
  end;

  Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;

  rot_pt(ax_lim[1],ax_lim[2]/2,0,x1,y1);
  Aux_Meta.TextOut(x1-6*textw,y1+texth,'Vales');

  rot_pt(ax_lim[1]/2,ax_lim[2],0,x1,y1);
  Aux_Meta.TextOut(x1+textw,y1+texth,'Picos');

  rot_pt(ax_lim[1],0,1.1*ax_lim[3],x1,y1);
  if (rain1) then auxc:= '% de Ciclos' else auxc:= '% de Dano';
  Aux_Meta.TextOut(x1-10*textw,y1-(texth div 2),auxc);
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.plot_bar(vet:plt_point;lv:integer);

var
  arr:array [1..6] of TPoint; // ,1..2] of integer;
  arr1:array [1..7] of TPoint; // ,1..2] of integer;

  i1:integer;

begin
  if lv>10 then lv:=10;
  if lv<1 then lv:=1;

  for i1:=1 to 6 do
  begin
    arr[i1].x:= vet[seq_plt[quadr,i1],1];
    arr[i1].y:= vet[seq_plt[quadr,i1],2];
  end;

  if reg_F2M^.tipo_bar=1 then
  begin
    aux_meta.pen.Color:= reg_F2M^.arr_color[lv];
    for i1:=1 to 6 do arr1[i1]:=arr[i1];
    arr1[7]:= arr[1];
    Aux_Meta.Polyline(arr1);
  end
  else
  begin
    aux_meta.pen.Color:= reg_f2m^.ScaleColor;
    aux_Meta.brush.Color:= reg_F2M^.arr_color[lv];
    Aux_Meta.Polygon(arr);

  end;

  line (vet[seq_plt[quadr,7],1],vet[seq_plt[quadr,7],2],vet[seq_plt[quadr,8],1],vet[seq_plt[quadr,8],2]);
  line (vet[seq_plt[quadr,9],1],vet[seq_plt[quadr,9],2],vet[seq_plt[quadr,8],1],vet[seq_plt[quadr,8],2]);
  line (vet[seq_plt[quadr,8],1],vet[seq_plt[quadr,8],2],vet[seq_plt[quadr,10],1],vet[seq_plt[quadr,10],2]);

end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.get_limit_bands(var ini_bx,last_bx,ini_by,last_by:integer);
var
  i1,i2:integer;
  cont:boolean;

begin
{ acho a banda inicial e a final para plotagem}
{ assim evito plotar bandas que nao tenham nenhum ciclo }

  ini_bx:=1;
  ini_by:=1;
  last_bx:=regr^.nbd;
  last_by:=regr^.nbd;

  cont := true;
  i1:=1;
  while ((i1<=regr^.nbd)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i1,i2]<>0) then cont:=false;
    if (not cont) then ini_bx:=i1;
    inc (i1);
  end;
  cont := true;
  i1:=regr^.nbd;
  while ((i1>0)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i1,i2]<>0) then cont:=false;
    if (not cont) then last_bx:=i1;
    dec (i1);
  end;

  cont := true;
  i1:=1;
  while ((i1<=regr^.nbd)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i2,i1]<>0) then cont:=false;
    if (not cont) then ini_by:=i1;
    inc (i1);
  end;

  cont := true;
  i1:=regr^.nbd;
  while ((i1>0)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i2,i1]<>0) then cont:=false;
    if (not cont) then last_by:=i1;
    dec (i1);
  end;
end;

//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.plotar_rainflow_3d;
var

  i1,i2,i3,aux:integer;
  zdiv:integer;
  maxz:single;
  nbx,nby:integer;
  maxcycl:cardinal;
  ini_bx,ini_by,last_bx,last_by:integer;
  auxx,dbx,dby:single;
  plt:pt_type;
  a1,a2,b1,b2:integer;
  vet:plt_point;

begin

  if not Arquivo_ok then exit;

  prep_mat;

  get_limit_bands(ini_bx,last_bx,ini_by,last_by);

  nbx := last_bx-ini_bx+1;
  nby := last_by-ini_by+1;

  maxcycl:=0;
  for i1:=1 to regr^.nbd do
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i1,i2]>maxcycl) then maxcycl:= regr^.mat[i1,i2];

  if regr^.total=0 then maxz:=1
  else maxz := trunc(100*maxcycl*n_repet/regr^.total)+1;

  if (maxz>11) then zdiv := trunc(maxz/10)
  else zdiv := trunc(maxz);

//   draw_scale(maxz);    // escala de cores

  if (quadr in [1,4]) then draw_axx(zdiv,maxz);
  if (quadr in [1,2]) then draw_axy(zdiv,maxz);

  draw_grid(nbx,nby,regr^.d_fscale,regr^.f_scale_min,regr^.f_scale_max,ini_bx,ini_by,true);

  dbx := ax_lim[1]/nbx;
  dby := ax_lim[2]/nby;



  for i1 :=ini_bx to last_bx do
  begin
    for i2:=ini_by to last_by do
    begin
      aux := last_by+ini_by-i2;
      auxx:= regr^.mat[i1,aux]*n_repet;

      if (auxx<>0) then
      begin
        if (regr^.total>0) then auxx :=100*auxx/regr^.total;

        for i3:=1 to 4 do
        begin
          plt[i3,3] :=0;
          plt[i3+4,3]:=round(auxx*ax_lim[3]/maxz);
        end;

        a1:= round(dbx*(i1-ini_bx));
        b1:= round(dby*(i2-ini_by));
        a2:= round(dbx*(i1-ini_bx+1));
        b2:= round(dby*(i2-ini_by+1));

        plt[1,1]:= a1;   plt[1,2]:= b1;
        plt[2,1]:= a2;   plt[2,2]:= b1;
        plt[3,1]:= a2;   plt[3,2]:= b2;
        plt[4,1]:= a1;   plt[4,2]:= b2;
        plt[5,1]:= a1;   plt[5,2]:= b1;
        plt[6,1]:= a2;   plt[6,2]:= b1;
        plt[7,1]:= a2;   plt[7,2]:= b2;
        plt[8,1]:= a1;   plt[8,2]:= b2;
        for i3:=1 to 8 do
        begin
          rot_pt(plt[i3,1],plt[i3,2],plt[i3,3],vet[i3,1],vet[i3,2]);
        end;

        aux := round(6*auxx/maxz)+1;
        if (aux>6) then aux := 6;
        plot_bar(vet,aux);

      end;
    end;
  end;

  if (quadr in [2,3]) then draw_axx(zdiv,maxz);
  if (quadr in [3,4]) then draw_axy(zdiv,maxz);

end;


//******************************************************************************
//
//******************************************************************************

procedure RegiaoGrafico_3D.plotar_dano_3d;
var

  i1,i2,i3,aux:integer;
  zdiv:integer;
  maxz:single;
  nbx,nby:integer;
  ini_bx,ini_by,last_bx,last_by:integer;
  auxx,dbx,dby:single;
  plt:pt_type;
  a1,a2,b1,b2:integer;
  vet:plt_point;

  max_ampl:single;
  sv1:reg_tensao;
  s1:string;

  min1,max1,r1:single;

begin

  if (reg_F2M^.tipo_analise=0) or (not Arquivo_ok) then exit;

  if ((reg_F2M^.tipo_analise=1) and (reg_F2m^.elem_sel_sig=0)) or
     ((reg_F2M^.tipo_analise=2) and (reg_F2m^.elem_sel_def=0)) then
  begin
    if reg_F2M^.elem_sel_sig=0 then s1:= 'Nenhum Componente Selecionado!'
    else s1:= 'Nenhum Material Selecionado!';
    i1:= Aux_Meta.textwidth(s1) div 2;
    Aux_Meta.TextOut(((xi+xf) div 2)-i1, (yi+yf)div 2,s1);
    exit;
  end;

  calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r1,max_ampl,dano_total);

  if (dano_total>100) then
  begin
    s1:= 'PARÂMETROS INVALIDOS PARA CÁLCULO';
    i1:= Aux_Meta.textwidth(s1) div 2;
    Aux_Meta.TextOut(((xi+xf) div 2)-i1, (yi+yf)div 2,s1);

    s1:= 'DANO CALCULADO EXTRAPOLA LIMITES';
    i1:= Aux_Meta.textwidth(s1) div 2;
    i2:= Aux_Meta.textheight(s1);
    Aux_Meta.TextOut(((xi+xf) div 2)-i1, ((yi+yf)div 2)+i2,s1);

    exit;
  end;


  prep_mat;

  dano_total:=dano_total*100;  { dano total em porcentagem }

  maxz := 100*max_ampl;

  if (maxz=0) then maxz:=1;
  auxx := ln(maxz)/ln(10);
  i1 := trunc(exp(abs(auxx)*ln(10)));

  zdiv := trunc(maxz/i1)+1;

  get_limit_bands(ini_bx,last_bx,ini_by,last_by);

  nbx := last_bx-ini_bx+1;
  nby := last_by-ini_by+1;

//   draw_scale(maxz);    // escala de cores

  if (quadr in [1,4]) then draw_axx(zdiv,maxz);
  if (quadr in [1,2]) then draw_axy(zdiv,maxz);

  with reg_F2M^ do
  begin

//    if tipo_analise=11 then fator_kt:=kt_def else fator_kt:=kt_sig;

    draw_grid(nbx,nby,regr^.d_fscale*fator_kt,regr^.f_scale_min*fator_kt,regr^.f_scale_max*fator_kt,ini_bx,ini_by,false);

    dbx := ax_lim[1]/nbx;
    dby := ax_lim[2]/nby;

    if tipo_analise=1 then
    begin
      sv1:=reg_sig^;
      corrige_curva_kf(reg_f2m, reg_sig);
    end;


    if dano_total>1e-9 then
    begin
      for i1 :=ini_bx to last_bx do
      begin
        for i2:=ini_by to last_by do
        begin
          aux := last_by+ini_by-i2;
//          min1:=((aux-0.5)*regr^.d_fscale-regr^.f_scale_max);// *fator_kt;
//          max1:=((i1-0.5)*regr^.d_fscale-regr^.f_scale_max); //*fator_kt;
          min1:=((aux-0.5)*regr^.d_fscale+regr.f_scale_min);// *fator_kt;
          max1:=((i1-0.5)*regr^.d_fscale+regr^.f_scale_min); //*fator_kt;
          auxx:=0;
          if (max1>min1) and (regr^.mat[i1,aux]>0) then
            auxx:=calcula_dano_banda0(reg_f2m, reg_sig, reg_def, regr^.mat[i1,aux]*n_repet,min1,max1);

          if (auxx<>0) then
          begin
            auxx :=100*auxx;
//            auxx :=auxx/regr^.total;

            for i3:=1 to 4 do
            begin
              plt[i3,3] :=0;
              plt[i3+4,3]:=round(auxx*ax_lim[3]/maxz);
            end;

            a1:= round(dbx*(i1-ini_bx));
            b1:= round(dby*(i2-ini_by));
            a2:= round(dbx*(i1-ini_bx+1));
            b2:= round(dby*(i2-ini_by+1));

            plt[1,1]:= a1;   plt[1,2]:= b1;
            plt[2,1]:= a2;   plt[2,2]:= b1;
            plt[3,1]:= a2;   plt[3,2]:= b2;
            plt[4,1]:= a1;   plt[4,2]:= b2;
            plt[5,1]:= a1;   plt[5,2]:= b1;
            plt[6,1]:= a2;   plt[6,2]:= b1;
            plt[7,1]:= a2;   plt[7,2]:= b2;
            plt[8,1]:= a1;   plt[8,2]:= b2;
            for i3:=1 to 8 do
            begin
              rot_pt(plt[i3,1],plt[i3,2],plt[i3,3],vet[i3,1],vet[i3,2]);
            end;

            aux := round(6*auxx/maxz)+1;
            if (aux>6) then aux := 6;
            plot_bar(vet,aux);

          end;
        end;
      end;
    end;
  end;

  if (dano_total=0) then
  begin
    s1:= 'SEM DANO NO BLOCO DE SINAL';
    i1:= Aux_Meta.textwidth(s1) div 2;

{    i1:= ((xi+xf-length(s1)*textw) div 2)  ;
    i2:= (yi+yf) div 2;}
    Aux_Meta.TextOut(((xi+xf) div 2) -i1, (yi+yf)div 2,s1);

{    settextstyle(2,horizdir,6);
    setcolor(egablue);
    outtextxy(20*xsize,16*ysize,);
    outtextxy(20*xsize+1,16*ysize,'SEM DANO NO BLOCO DE SINAL');
    settextstyle(2,horizdir,4);
    setcolor(egawhite);}
  end;
//  poe_dano(danot);

  if (quadr in [2,3]) then draw_axx(zdiv,maxz);
  if (quadr in [3,4]) then draw_axy(zdiv,maxz);

//  poe_metodo;

  if reg_F2M^.tipo_analise=1 then reg_sig^:=sv1;

end;

//******************************************************************************
//
//******************************************************************************

function RegiaoGrafico_3D.Selecionar_Canal(cn1:integer):boolean;
var
  fl1:file;
  d2:ptr_rain_type;

begin
  Selecionar_Canal:=false;
  if not Arquivo_ok then exit;

  if not reset_file(fl1,Nome_Arquivo,true) then exit;

  new(d2);
  if ler_dados_rainflow(d2,cn1,tp_arq,Nome_Arquivo,fl1,true) then
  begin
    canal0:=cn1;
    regr^:=d2^;
  end;
  dispose(d2);
  close_file(fl1);

end;

//******************************************************************************
//
//******************************************************************************

function RegiaoGrafico_3D.checa_junta_material:boolean;
{var
  s1,s2:string;
  xx1:integer;
  abort1:boolean;
  r1:single;
  m1,h1:integer;
  seg1:single;
}
begin
  checa_junta_material:=false;
(*

  with coor do
  begin
    setfillstyle(1,egalightgray);    setcolor(egawhite);
    x1:=3;          x2:=67*xsize-3;  y1:=2*ysize+3;  y2:=ymaxglb-ysize-2;
    bar(x1,y1,x2,y2);

    setfillstyle(1,m_light_gray);  setcolor(egawhite);

    if tip1 in [2,3,4,12,13,14] then
    begin
      x1:=3;  x2:=37*xsize;        y1:=3*ysize+2; y2:=5*ysize+3;
      draw_box(x1,y1,x2,y2);

      line(x1,y1+13,37*xsize,y1+13);
    end;

    x1:=3;  x2:=67*xsize-3;        y1:=2*ysize+3; y2:=y1+ysize;
    draw_box(x1,y1,x2,y2);

    setcolor(egablue);
    settextstyle(2,0,5);
    settextjustify(1,0);
    xx1:=(x1+x2)div 2;
    case tip1 of
      1 :begin
           s1:='Curva S.n para Dano por Tensao (R=0)';
           abort1:=not sel_reg;
         end;
      10:begin
           s1:='Curva Ciclica Monotonica (Tensao x Deformacao)';
           abort1:=not mat_def;
         end;
      11:begin
           s1:='Curva S.n para Dano por Deformacao';
           abort1:=not mat_def;
         end;
      2,12:begin
             s1:='Fator de Escala (Kt)  x  Vida ';
             abort1:=((tip1= 2) and (not sel_reg)) or
                     ((tip1=12) and (not mat_def));
         end;
      3,13:begin
             s1:='Fator de Escala (Kf)  x  Vida ';
             abort1:=((tip1= 2) and (not sel_reg)) or
                     ((tip1=12) and (not mat_def));
         end;
      4,14:begin
             s1:='Probabilidade de Falha x  Vida';
             abort1:=((tip1= 3) and (not sel_reg)) or
                     ((tip1=13) and (not mat_def));
           end;
    end;
    outtextxy(xx1  ,y2-3,s1);
    outtextxy(xx1+1,y2-3,s1);

    settextjustify(0,0);
    if tip1 in [2,3,4,12,13,14] then
    begin
      settextstyle(2,0,4);
      x1:=xsize+3;

      r1:=regh^.dt*regh^.npon;     h1:=trunc(r1/3600);
      m1:=trunc((r1-h1*3600)/60);  seg1:=r1-h1*3600-m1*60;
      str(h1:4,s2);   s1:=s2+'h ';
      str(m1:2,s2);   s1:=s1+s2+'m ';
      str(seg1:2:2,s2); s1:=s1+s2+'s';
      x1:=xsize;
      setcolor(egablack);
      outtextxy(x1,3*ysize+12,'Arquivo : "'+fname+'"');
      outtextxy(x1+16*xsize,3*ysize+12,'Duracao:'+s1);
    end;

    if abort1 then
    begin
      settextstyle(2,horizdir,8);
      if tip1<10 then s1:='Nenhum Componente Selecionado!'
      else s1:='Nenhum Material Selecionado!';
      outtextxy(10*xsize  ,15*ysize,s1);
      outtextxy(10*xsize+1,15*ysize,s1);
      settextstyle(2,horizdir,4);
      show_mouse;
      exit;
    end;
    setcolor(egadarkgray);
    setlinestyle(1,0,1);
  end;
  show_mouse;
*)
  checa_junta_material:=true;

end;

procedure RegiaoGrafico_3D.plota_monotonica;
var
  def1,sig_m:single;
  xx1,yy1,yy2:integer;
  dx,dy,r1,r2,kx,ky:single;
  i1:integer;
  s1:string;
  first:boolean;


begin
  if not checa_junta_material then exit;

  with reg_def^ do
  begin
//    xf:=xf-2*textw;

    dx:=(xf-xi)/10;
    yy2:=yf+texth;
    for i1:=0 to 10 do   // escala em x - numero de ciclos
    begin
      xx1:=xi+round(i1*dx);
      line(xx1,yf,xx1,yi);
      if i1=10 then xx1:=xx1-textw;
      r1:=def_max*i1/10;
      str(r1:6:2,s1);   // tiraEspacos(s1);
      Aux_Meta.TextOut(xx1-3*textw,yy2-texth,s1);
    end;


    r1:=0.1;    def1:=0;
    while def1<def_max do
    begin
      def1:=r1/E1+exp((1/n1)*ln(r1/k1));
      r1:=r1+1;
    end;

    i1:=trunc(ln(r1)/ln(10))-1;
    r2:=exp(i1*ln(10));
    r1:=trunc(r1/r2); sig_m:=(r1+1)*r2;
    dy:=(yf-yi)/8;

    for i1:=0 to 8 do   // escala em x - numero de ciclos
    begin
      yy1:=yi+round(i1*dy);
      line(xi,yy1,xf,yy1);
      r1:=sig_m*(8-i1)/8;
      if r1<1 then str(r1:7:3,s1)
      else str(r1:7:2,s1);
      Aux_Meta.TextOut(xi-7*textw,yy1-8,s1);
    end;

    line(xi,yi,xi,yf);
    line(xi,yf,xf,yf);

    r1:=0.1;    def1:=0;  kx:=(xf-xi)/def_max;  ky:=(yf-yi)/sig_m;
    first:=true;

    while def1<def_max do
    begin
      def1:=r1/E1+exp((1/n1)*ln(r1/k1));
      r1:=r1+1;

      xx1:=xi+round(def1*kx);
      yy1:=yf-round(r1*ky);

      if first then
      begin
        first:=false;
        Aux_Meta.moveto(xx1,yy1)
      end
      else
      begin
        if (xx1>xi) and (xx1<xf) and (yy1>yi) and (yy1<yf) then Aux_Meta.lineto(xx1,yy1);
      end;
    end;
  end;
end;


procedure  RegiaoGrafico_3D.plota_sn_tensao;
var
    aux1,yy1,xx2,yy2,auxi1,auxi2:integer;
    dx,dy,maxy,miny,auxr,rx2,ry1,ry2:single;
    ln10:double;
    i1:integer;
    s1:string;
    sig3:single;
    h1:integer;

    actu,mx1,inc1:single;
    auxi,lb:integer;

    auxy:integer;
    r_lf:single;

begin
  if not checa_junta_material then exit;

    with reg_sig^ do
    begin
      h1:= (yf-yi) div 60;
      dx:=(xf-xi)/9;

      actu:=1;
      inc1:=1;
      lb:=0;
      mx1:=9;
      auxy:=yi;

      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      while actu<=1e9 do
      begin
        auxr:=log10(actu);
        aux1:=xf - round(dx*(mx1-auxr));
        line(aux1,yf,aux1,auxy);

        actu:=actu+inc1;
        auxr:=log10(actu);
        auxi:=trunc(auxr);       if (auxr<0) then dec(auxi);
        if auxi>lb then
        begin
          lb:=auxi;
          inc1:=power(10,lb);
          auxy:=yi;

          aux1:=aux1-textw;
          Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
          Aux_Meta.TextOut(aux1,yf+(2*texth div 3),'10');
          str(lb:1,s1);
          Aux_Meta.TextOut(aux1+2*textw,yf,s1);
          Aux_Meta.pen.color:=reg_f2m^.GridColor;

        end
        else auxy:=yi; // yf-h1;
      end;

      // terminei X, vou começar Y

      ln10:=ln(10);

      if (reg_F2M^.metodo=1) then r_lf:= reg_sig^.sig_lf1 else r_lf:=reg_sig^.sig_gd_lf1;
      maxy:=exp( (ln(r_lf)+ln(n_cicles1)*sn_slope_b1));
      auxr:=ln(maxy)/ln10;
      auxi2:=trunc(auxr)+1;
      mx1:=power(10,auxi2);

      miny:=exp( (ln(r_lf)+(ln(n_cicles1)-ln(1e9))*sn_slope_b1))/10;
      auxr:=ln(miny)/ln10;
      auxi1:=trunc(auxr);
      dy:=(yf-yi)/(auxi2-auxi1);

      actu:=power(10,auxi1);
      lb:=round(auxi1)-1;
      inc1:=power(10,lb);

      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      while (actu<=mx1) do
      begin
        auxr:=log10(actu);
        aux1:=yi + round(dy*(auxi2-auxr));
        if (aux1>=yi) and (aux1<=yf) then line(xi+1, aux1, xf-1, aux1);

        if (actu/inc1)>9.5 then
        begin
          inc(lb);
          inc1:=power(10,lb);
          if (aux1>=yi) and (aux1<=yf) then line(xf-1, aux1, xf-1, aux1);
        end;
        actu:=actu+inc1;
      end;

      dy:=(yf-yi)/(auxi2-auxi1);

      for i1:=0 to (auxi2-auxi1) do
      begin
        yy1:=yi+round(i1*dy);

        Aux_Meta.pen.color:=reg_f2m^.GridColor;
        line(xi,yy1,xf,yy1);

        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        if i1=0 then yy1:=yy1+8;
        Aux_Meta.TextOut(xi-4*textw,yy1,'10');
        str((auxi2-i1):1,s1);
        Aux_Meta.TextOut(xi-2*textw,yy1-(2*texth div 3),s1);
      end;

      line(xi,yi,xi,yf);
      line(xi,yf,xf,yf);

      ry2:=ln(r_lf)/ln10;

      sig3:=1;

      i1:=0;

      rx2:=ln(n_cicles1+i1*sig3)/ln10;
      ry1:=ry2+rx2*sn_slope_b1;

      yy2:=yi+round(dy*(auxi2-ry2));
      yy1:=yi+round(dy*(auxi2-ry1));
      xx2:=xi+round(dx*rx2);
      line(xi+1,yy1,xx2,yy2);

      rx2:=(ln(1000000000+i1*sig3)-ln(n_cicles1+i1*sig3))/ln10;
      ry1:=ry2-rx2*sn_slope_b2;
      yy1:=yi+round(dy*(auxi2-ry1));
      line(xx2,yy2,xf-1,yy1);


      aux1:=(xi+xf) div 2;
      Aux_Meta.TextOut(aux1,yf+2*texth,'Vida em Numero de Ciclos');

//      aux1:=(yi+yf) div 2;
      if reg_F2M^.metodo>1 then s1:='(Amplitude)' else s1:='(Tensão Máxima)';
      Aux_Meta.TextOut(22*textw,yi-round(1.2*texth),'Unidade ['+unid_b+']  '+s1);

    end;

end;


procedure RegiaoGrafico_3D.plota_sn_deform;


var
    xx1,yy1,yy2,yy3,ox1,oy1,oy2,oy3,auxi1,auxi2:integer;
    dx,dy,miny,auxr,rx1,ry1,ry2,ry3:single;
    ln10:double;
    i1:integer;
    s1:string[3];

    first:boolean;

begin
  if not checa_junta_material then exit;

//    xf:=xf-2*textw;
//    yf:=yf-texth;

    dx:=(xf-xi)/9;
    for i1:=0 to 9 do   { escala em x - numero de ciclos }
    begin
      xx1:=xi+round(i1*dx);
      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      line(xx1,yf,xx1,yi);
      xx1:=xx1-textw;
      if i1=9 then xx1:=xx1-textw;
      Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
      Aux_Meta.TextOut(xx1,yf+(2*texth div 3),'10');
      str(i1:1,s1);
      Aux_Meta.TextOut(xx1+2*textw,yf,s1);
    end;

    ln10:=ln(10);

    with reg_def^ do
    begin

      auxi2:=trunc(ln(def_Ef)/ln10)+1;
      miny:=1e-6;

      auxr:=ln(miny)/ln10;
      auxi1:=trunc(auxr);

      dy:=(yf-yi)/(auxi2-auxi1);

      for i1:=0 to (auxi2-auxi1) do
      begin
        yy1:=yi+round(i1*dy);
        Aux_Meta.pen.color:=reg_f2m^.GridColor;
        line(xi,yy1,xf,yy1);

        if i1=0 then yy1:=yy1+texth;
        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        Aux_Meta.textout(xi-4*textw,yy1,'10');
        str((auxi2-i1):2,s1);
        Aux_Meta.textout(xi-2*textw,yy1-(2*texth div 3),s1);
      end;

      line(xi,yi,xi,yf);
      line(xi,yf,xf,yf);

      first:=true;
      xx1:=xi+1;
      while (xx1<xf) do
      begin
        rx1:=(xx1-xi)/dx;           rx1:=exp(rx1*ln10);
        ry1:=def_Ef*exp(c1*ln(rx1));
        ry2:=sig_lf/E1*exp(b1*ln(rx1));
        ry3:=ry1+ry2;

        ry1:=ln(ry1)/ln10;
        ry2:=ln(ry2)/ln10;
        ry3:=ln(ry3)/ln10;

        yy1:=yi+round(dy*(auxi2-ry1));
        yy2:=yi+round(dy*(auxi2-ry2));
        yy3:=yi+round(dy*(auxi2-ry3));
        if first then first:=false
        else
        begin
          if (yy1<yf) then line(ox1,oy1,xx1,yy1);
          if (yy2<yf) then line(ox1,oy2,xx1,yy2);
          if (yy3<yf) then line(ox1,oy3,xx1,yy3);
        end;
        ox1:=xx1; oy1:=yy1; oy2:=yy2; oy3:=yy3;

        inc(xx1);
      end;
    end;

    xx1:=(xi+xf) div 2;
    Aux_Meta.Textout(xx1,yf+2*texth,'Vida em Numero de Ciclos');

//    xx1:=(y1+y2) div 2;
    Aux_Meta.textout(22*textw,yi-round(1.2*texth),'Deformacao [ (delta strain)/2 ]');

end;


procedure RegiaoGrafico_3D.plota_kt_vida;
var
  r0,r1,r2,r3,r4,k1,k2,incr:single;
  i1:integer;

  s1:string;
  sv1:reg_tensao;

  xx1,yy1,lx1,ly1:integer;

  vida1,vida2:single;
  ln10:double;
  mx1,sv_kt:single;
  auxi:integer;

begin
  if not checa_junta_material then exit;

  for i1:=1 to 32 do val_dano[i1]:=0;

  with reg_F2M^ do
  begin
    sv_kt:=reg_F2M^.fator_kt;
    if tipo_analise=1 then
    begin
      sv1:=reg_sig^;
      corrige_curva_kf(reg_f2m, reg_sig);
    end;

    fator_kt:=lim_kt1;
    calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,vida1);
    if vida1>0 then vida1:=1/vida1 else vida1:=1e9;

    fator_kt:=lim_kt2;
    calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,vida2);
    if vida2>0 then vida2:=1/vida2 else vida2:=1e9;


    if abs(vida2-vida1)<1 then
    begin

      s1:= 'PARAMETROS INVALIDOS PARA CÁLCULO';
      i1:= Aux_Meta.textwidth(s1) div 2;

      Aux_Meta.TextOut(((xi+xf) div 2) -i1, (yi+yf)div 2,s1);
      exit;
    end;


    for i1:=1 to tot_pt_kt do
    begin
      fator_kt:=val_kt[i1];
      calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,r1);
      if r1>1e-9 then r1:=1/r1 else r1:=1e9;
      val_dano[i1]:=r1;
    end;

    ln10:=ln(10);


    { vou plotar a grade do grafico }
    { grade no eixo Y }

    r1:=lim_kt2-lim_kt1;           k1:=(yi-yf)/r1;
    i1:=trunc(ln(r1)/ln10);      incr:=exp(i1*ln10);

    r3:=r1/incr;
    if r3<1.2 then incr:=incr/10
    else if r3<5 then incr:=incr/2;

    r1:=incr;
    while r1<=lim_kt1 do r1:=r1+incr;

    repeat
      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      yy1:=yi-round(k1*(lim_kt2-r1));    line(xi,yy1,xf,yy1);
      Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
      str(r1:5:2,s1);                    Aux_Meta.textout(xi-5*textw,yy1-(texth div 2),s1);

      r1:= r1+incr;
    until (r1>=lim_kt2);

    Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
    str(lim_kt1:5:2,s1);      Aux_Meta.textout(xi-5*textw,yf-texth,s1);
    str(lim_kt2:5:2,s1);      Aux_Meta.textout(xi-5*textw,yi-1,s1);

    { grade no eixo X - atencao vd2<vd1 }

    if vida1>1e9 then vida1:=1e9; if vida1<1 then vida1:=1;
    if vida2>1e9 then vida2:=1e9; if vida2<1 then vida2:=1;

    r1:=trunc(ln(vida2)/ln10);  r2:=trunc(ln(vida1-1)/ln10)+1;
    k2:=(xf-xi)/(r2-r1);

    auxi:=texth div 3;
    r3:=exp(r1*ln10);         r2:=exp(r2*ln10);
    i1:=10;                   incr:=r3/10;
    repeat
      r4:=ln(r3)/ln10;
      xx1:=xi+round(k2*(r4-r1));
      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      if i1=10 then
      begin
        line(xx1,yi,xx1,yf);
        str(r4:2:0,s1);
        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        Aux_Meta.textout(xx1-2*textw,yf+auxi,s1);
        Aux_meta.textout(xx1-4*textw,yf+texth,'10');
        i1:=1;   incr:=incr*10;
      end
      else line(xx1,yf,xx1,yf-4);
      inc(i1);    r3:=r3+incr;
    until (r3>r2);


    Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;

//  grade externa
    line(xi,yi,xi,yf);  line(xi,yf,xf,yf);  line(xf,yf,xf,yi);  line(xf,yi,xi,yi);

//   comentarios dos eixos

    s1:='VIDA ( Repeticoes do Sinal)';
    xx1:=((xi+xf) div 2) - ((length(s1)*textw) div 2);
    Aux_Meta.TextOut(xx1,yf+2*texth+auxi,s1);

    Aux_Meta.textout(xi,yi-texth,'Fator de Correcao (Kt)');

//     vou colocar os pontos calculados e tracar o grafico

    r1:=trunc(ln(vida2)/ln10);
    r4:=ln(vida1)/ln10;
    lx1:=xi+round(k2*(r4-r1));
    ly1:=yf;
    for i1:=1 to tot_pt_kt do
    begin
      xx1:=xi+round(k2*(ln(val_dano[i1])/ln10-r1));
      yy1:=yi-round(k1*(lim_kt2-val_kt[i1]));

      if xx1<xi then xx1:=xi+1;   if xx1>xf then xx1:=xf;
      if yy1<yi then yy1:=yi;     if yy1>yf then yy1:=yf-1;

      if i1>1 then line(lx1,ly1,xx1,yy1);

      lx1:=xx1;
      ly1:=yy1;

    end;

    fator_kt:=sv_kt;
  end;

end;



procedure RegiaoGrafico_3D.get_newb_newk(n1,n2:longint;r2,k1, kf1,kf2:single;
                        var nr2,nk1:single);
var
  r1,nr1:double;

begin
  nr2:=r2;
  nk1:=k1;

  if (n1<=0) or (n2<=0) or (r2<=0) or (k1<=0) or (n1>=n2) then exit;

  r1:=exp(ln(r2)+k1*(ln(n2)-ln(n1)));

  nr1:=r1/kf1;
  nr2:=r2/kf2;

  nk1:=(ln(nr1)-ln(nr2))/(ln(n2)-ln(n1));

end;



procedure RegiaoGrafico_3D.plota_kf_vida;
var
  r0,r1,r2,r3,r4,k1,k2,incr:single;
  i1:integer;

  s1:string;
  xx1,yy1,lx1,ly1:integer;

  vida1,vida2,mx1:single;
  ln10:double;

  sv_kf1,sv_kf2:single;
  auxi:integer;

begin
  if not checa_junta_material then exit;

  for i1:=1 to 32 do val_dano[i1]:=0;

  with reg_F2M^ do
  begin
    sv_kf1:=fator_kf1;
    sv_kf2:=fator_kf2;


  //  sv1:=aar_sel^;

    fator_kf2:=lim_kf2i;
    calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,vida1);
    if vida1>0 then vida1:=1/vida1 else vida1:=1e9;

    fator_kf2:=lim_kf2f;
    calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,vida2);
    if vida2>0 then vida2:=1/vida2 else vida2:=1e9;



    if abs(vida2-vida1)<1 then
    begin
      fator_kf1:=sv_kf1;
      fator_kf2:=sv_kf2;

      s1:= 'PARAMETROS INVALIDOS PARA CALCULO';
      i1:= Aux_Meta.textwidth(s1) div 2;

      Aux_Meta.TextOut(((xi+xf) div 2) -i1, (yi+yf)div 2,s1);
      exit;
    end;

  //  setlinestyle(0,0,1);

    for i1:=1 to tot_pt_kf do
    begin
      val_dano[i1]:=0;

      fator_kf2:=val_kf2[i1];
      calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,r1);
      if r1>0 then r1:=1/r1 else r1:=1e9;
      val_dano[i1]:=r1;
    end;

    ln10:=ln(10);

    // vou plotar a grade do grafico
    //grade no eixo Y

    r1:=lim_kf2f-lim_kf2i;           k1:=(yi-yf)/r1;
    i1:=trunc(ln(r1)/ln10);      incr:=exp(i1*ln10);

    r3:=r1/incr;
    if r3<1.2 then incr:=incr/10
    else if r3<5 then incr:=incr/2;

//    settextstyle(2,0,4);  settextjustify(2,1);

    r1:=incr;
    while r1<=lim_kf2i do r1:=r1+incr;

    repeat
      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      yy1:=yi-round(k1*(lim_kf2f-r1));   line(xi,yy1,xf,yy1);

      Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
      str(r1:5:2,s1);                    Aux_Meta.textout(xi-5*textw,yy1-(texth div 2),s1);

      r1:= r1+incr;
    until (r1>=lim_kf2f);

    Aux_Meta.pen.color:=reg_f2m^.ScaleColor;

    str(lim_kf2i:5:2,s1);      Aux_Meta.textout(xi-5*textw,yf-texth,s1);
    str(lim_kf2f:5:2,s1);      Aux_Meta.textout(xi-5*textw,yi-1,s1);

    { grade no eixo X - atencao vd2<vd1 }

    if vida1>1e9 then vida1:=1e9; if vida1<1 then vida1:=1;
    if vida2>1e9 then vida2:=1e9; if vida2<1 then vida2:=1;

    r1:=trunc(ln(vida1)/ln10);  r2:=trunc(ln(vida2-1)/ln10)+1;
    k2:=(xf-xi)/(r2-r1);

    auxi:=texth div 3;
    r3:=exp(r1*ln10);         r2:=exp(r2*ln10);
    i1:=10;                   incr:=r3/10;
    repeat
      r4:=ln(r3)/ln10;
      xx1:=xi+round(k2*(r4-r1));
      Aux_Meta.pen.color:=reg_f2m^.GridColor;
      if i1=10 then
      begin
        line(xx1,yi,xx1,yf);
        str(r4:2:0,s1);
        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        Aux_Meta.textout(xx1-2*textw,yf+auxi,s1);
        Aux_Meta.textout(xx1-4*textw,yf+texth,'10');
        i1:=1;   incr:=incr*10;
      end
      else line(xx1,yf,xx1,yf-4);
      inc(i1);    r3:=r3+incr;
    until (r3>r2);

//  grade externa
    Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
    line(xi,yi,xi,yf);  line(xi,yf,xf,yf);  line(xf,yf,xf,yi);  line(xf,yi,xi,yi);

//   comentarios dos eixos

    s1:='VIDA ( Repeticoes do Sinal)';
    xx1:=((xi+xf) div 2) - ((length(s1)*textw) div 2);
    Aux_Meta.TextOut(xx1,yf+2*texth+auxi,s1);

    Aux_Meta.textout(xi,yi-texth,'Fator de Correcao (Kf)');

//   vou colocar os pontos calculados e tracar o grafico

    r1:=trunc(ln(vida1)/ln10);

    for i1:=1 to tot_pt_kf do
    begin
      xx1:=xi+round(k2*(ln(val_dano[i1])/ln10-r1));
      yy1:=yi-round(k1*(lim_kf2f-val_kf2[i1]));

      if xx1<xi then xx1:=xi+1;   if xx1>xf then xx1:=xf;
      if yy1<yi then yy1:=yi;     if yy1>yf then yy1:=yf-1;

      if i1>1 then line(lx1,ly1,xx1,yy1);

      lx1:=xx1;
      ly1:=yy1;

    end;

    fator_kf1:=sv_kf1;
    fator_kf2:=sv_kf2;

  end;

end;


procedure RegiaoGrafico_3D.plota_prob_falha;

var
  i1,i2:integer;
  r0,r1,r2,r3,r4,k1,k2,incr:single;
  mx1:single;
  ln10:double;
  s1:string;
  xx1,yy1,lx1,ly1:integer;

  sig1,n1:double;
  sv_sig_lf1,sv_sig_gd_lf1:single;
  auxi:integer;

begin

  if not checa_junta_material then exit;


  ln10:=ln(10);
  sv_sig_lf1:=reg_sig^.sig_lf1;
  sv_sig_gd_lf1:=reg_sig^.sig_gd_lf1;
  for i1:=1 to 13 do
  begin
    val_dano[i1]:=0;
    sig1:=((i1-1)*0.5-3);

    with reg_sig^ do
    begin

//      d_padrao:=0.5;//****************************


      n1:=exp(ln(n_cicles1) + sig1*d_padrao*ln10);

      if reg_F2M^.tipo_analise=1 then r2:=sig_lf1 else r2:=sig_gd_lf1;

      r1:=exp(ln(r2) - sn_slope_b1*(ln(n_cicles1)-ln(n1)));

      if r1>0 then
      begin
        if reg_F2M^.tipo_analise=1 then sig_lf1:=r1
        else sig_gd_lf1:=r1;
      end
      else r1:=0;

      calcular_dano(reg_f2m,reg_sig,reg_def,regr,n_repet,r0,mx1,r1);

      if r1>0 then r1:=1/r1 else r1:=1e9;
      val_dano[i1]:=r1;

      sig_lf1:=sv_sig_lf1;
      sig_gd_lf1:=sv_sig_gd_lf1;
    end;
  end;


    k1:=(yi-yf)/(p_surv[1]-p_surv[13]);

    for i1:=1 to 13 do
    begin

      r1:=p_surv[i1];
      Aux_Meta.Pen.Color:=reg_f2m^.GridColor;
      yy1:=yi-round(k1*(p_surv[1]-r1));  line(xi,yy1,xf,yy1);

      if i1 in [4,5,6,7,8,9,10] then
      begin
        if i1 in [1,13] then i2:=2 else i2:=1;
        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        str(r1:5:i2,s1);                        Aux_Meta.TextOut(xi-5*textw,yy1-(texth div 2),s1);
      end;
    end;

    Aux_Meta.pen.color:=reg_f2m^.ScaleColor;

    str(p_surv[13] :5:2,s1);      Aux_Meta.textout(xi-5*textw,yf-texth,s1);
    str(p_surv[1]:5:2,s1);        Aux_Meta.textout(xi-5*textw,yi-1,s1);

{    str(val_sig[tot_sig]:5:2,s1);      outtextxy(x1-1,y2-1,s1);
    str(val_sig[1]:5:2,s1);            outtextxy(x1-1,y1-1,s1);}

    { grade no eixo X - atencao vida2<vida1 }

    r1:=trunc(ln(val_dano[1])/ln10);  r2:=trunc(ln(val_dano[13])/ln10)+1;
    k2:=(xf-xi)/(r2-r1);

    auxi:=texth div 3;
    r3:=exp(r1*ln10);         r2:=exp(r2*ln10);
    i1:=10;                   incr:=r3/10;
    repeat
      r4:=ln(r3)/ln10;
      xx1:=xi+round(k2*(r4-r1));

      Aux_Meta.Pen.Color:=reg_f2m^.GridColor;
      if i1=10 then
      begin
        line(xx1,yi,xx1,yf);
        str(r4:2:0,s1);
        Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
        Aux_Meta.textout(xx1,yf+auxi,s1);
        Aux_Meta.textout(xx1-2*textw,yf+texth,'10');
        i1:=1;   incr:=incr*10;
      end
      else line(xx1,yf,xx1,yf-4);

      inc(i1);    r3:=r3+incr;
    until (r3>r2);

//  grade externa
    Aux_Meta.Pen.Color:=reg_f2m^.ScaleColor;
    line(xi,yi,xi,yf);  line(xi,yf,xf,yf);  line(xf,yf,xf,yi);  line(xf,yi,xi,yi);

//   comentarios dos eixos

    s1:='VIDA ( Repeticoes do Sinal)';
    xx1:=((xi+xf) div 2) - ((length(s1)*textw) div 2);
    Aux_Meta.TextOut(xx1,yf+2*texth+auxi,s1);

    Aux_Meta.textout(xi,yi-texth,'% Probabilidade de Falha');

//  vou colocar os pontos calculados e tracar o grafico }

    r1:=trunc(ln(val_dano[1])/ln10);

    for i1:=1 to 13 do
    begin
      xx1:=xi+round(k2*(ln(val_dano[i1])/ln10-r1));
      yy1:=yi-round(k1*(p_surv[1]-p_surv[i1]));

      if xx1<xi then xx1:=xi+1;   if xx1>xf then xx1:=xf;
      if yy1<yi then yy1:=yi;     if yy1>yf then yy1:=yf-1;

      if i1>1 then line(lx1,ly1,xx1,yy1);

      lx1:=xx1;
      ly1:=yy1;
    end;


    { vou colocar a tabela dos valores da probabilidade de falha }

(*
    x1:=44*xsize;    x2:=65*xsize;  y1:=6*ysize;    y2:=7*ysize;

    setcolor(egawhite);
    setfillstyle(1,m_light_gray); draw_box(x1,y1,x2,y1+2*ysize);

    ysize:=12;

    for i1:=1 to 13 do draw_box(x1,y1+ysize*(i1+1),x2,y1+ysize*(i1+2));

    xx1:=x1+7*xsize;
    line(xx1,y1,xx1,y1+15*ysize);

    xx1:=x1+13*xsize;
    line(xx1,y1,xx1,y1+15*ysize);

    settextstyle(2,0,5);  settextjustify(0,0);
    for i1:=0 to 1 do
    begin
      outtextxy(x1+6+i1,y1+ysize-2,'DPs da');
      outtextxy(x1+12+i1,y1+2*ysize-2,'Media');

      outtextxy(x1+7*xsize+i1+6,y1+ysize-2,'Prob.');
    outtextxy(x1+7*xsize+i1+6,y1+2*ysize-2,'Falha');

      outtextxy(xx1+9+i1,y1+ysize-2,'Vida');
      outtextxy(xx1+6+i1,y1+2*ysize-2,'Repet.');
    end;

    { vou colocar os dados dos pontos calculados }

    setcolor(egablack);

    settextstyle(2,0,4);
    settextjustify(2,0);

    sig1:=-3;
    i1:=1;
    for i1:=1 to 13 do
    begin
      yy1:=y1+21+ysize*i1;
      sig1:=(i1-1)*0.5-3;
      str(sig1:6:1,s1);
      outtextxy(x1+6*xsize,yy1,s1);
      str(p_surv[i1]:6:2,s1);
      outtextxy(x1+13*xsize-6,yy1,s1);

      if val_dano[i1]>0 then
      begin
        r1:=ln(val_dano[i1])/ln(10);
        i2:=round(r1);
        if i2>0 then
        begin
          if i2>8 then s1:='     1e9'
          else str(val_dano[i1]:8:2,s1);
        end
        else
        begin
          i2:=abs(i2);
          if i2>8 then s1:='     0.0'
          else str(val_dano[i1]:8:2,s1);
        end;
      end
      else s1:='    1e10';
      outtextxy(x2-6,yy1,s1);
    end;
    ysize:=16;
  end;

  settextjustify(0,0);
  poe_dados_kt_kf(3);
*)
end;




end.
