unit FRF_Grafico_rotinas;

interface

uses graphics,Windows,math,extctrls,Structure,USB_Control;

type
  regiao_grafico = object

    x,y,w,h:integer;                    { limites para plotagem do grafico e escalas }
    gxi,gxf,gyi,gyf:integer;            { limites da area do grafico }

    hy_aux:integer;

    minx_dados,miny_dados,maxx_dados,maxy_dados:single;      { limites dos dados do grafico }
    minx ,miny, maxx, maxy:single;  { limites desejados das escalas do grafico}
    minx1,miny1,maxx1,maxy1:single;  { limites efetivos (corrigidos) das escalas do grafico}

    scale_x,  scale_y:single;
    tp_scalx, tp_scaly:byte;            { 1:lin    2: log;      3:1/3 oitava   4:2631XY;  5:2631Z }
//    tp_tracado:byte;


    largura_nome:integer;
    area_nm,area_escY:TRect;  { variaveis auxiliares para localizar onde clicou o mouse }


    DescricaoX,DescricaoY:string;
//    NomeArquivo,nome,mnemo,Unid:string;
//    mnemo_x,unid_x:string;

    Desenha_EscalaX,          { indica se a escala X deve ser desenhada }
    Desenha_EscalaY,          { indica se a escala Y deve ser desenhada }
    Desenha_GradeX,           { indica se a grade X  deve ser desenhada }
    Desenha_GradeY,           { indica se a garde Y  deve ser desenhada }
    Escala_autoX,             { Calcula escala automatica em X }
    Escala_AutoY,             { Calcula escala automatica em Y }
    Escala_Simetrica,         { A escala e' simetrica }
    Canal_Atual:boolean;      { indica se e' o grafico atual }

    NSeq:byte;                { posicao na seq. de overlap na regiao }
    NEscala:byte;             { numero do eixo Y atual }
    max_seq:byte;             { maximo de graficos no overlap sendo mostrados }
    Total_Escalas:byte;       { total de eixos a serem plotados em Y }
    NdivX,NdivY:byte;
    Cdecx,cdecy:byte;

    EspGrafico:byte;
    LinhaGrafico,
    LinhaGrade:TPenStyle;

    CorGrafico,
    CorEscala,
    CorGrade,
    CorFundoGrafico,
    CorFundoEscala:TColor;

    First_Pt:boolean;
    lastX,lastY:integer;  // ja em coordenadas de tela; drawlinwe

    ModoXY:boolean;
    LastPos,FirstDelta:boolean;
    lx1,ly1,lxi,lyi:integer;       // last do cursor


    procedure preparar_janela (n1,mx1:byte; x1,y1,w1,h1,wx1,hy1:integer);
//    procedure parametros_canal(fn1,nm1,mn1,un1,mn2,un2:string; nmc:boolean; cn1,tot1:byte);
    procedure parametros_canal(DescY,DescX:string);
    procedure ConfigurarCores (cfg,cfe,cgraf0,cgraf,cescala,cgrade:TColor; tp_graf,tp_grade:byte);
    procedure parametros_escalas (simet,sc_autox,sc_autoy,poe_escx,poe_escy,poe_grx,poe_gry,md_XY:boolean;
                                  scx,scy,cdx,cdy:byte; ndx,ndy:integer);

    procedure Set_Limites_X(mnx,mxx:single);
//    function  Get_limites_X(var mnx,mxx:single):boolean;
    procedure Set_Limites_Y(mny,mxy:single);
//    function  Get_Limites_Y(var mny,mxy:single):boolean;

    procedure Acertar_Escalas_X;
    procedure Acertar_Escalas_Y;

    procedure Colocar_Canal(MyMetafile:TMetafileCanvas);


    procedure plotar_escala(MyMetafile:TMetafileCanvas);
    procedure plotar_grade(MyMetaFile:TMetaFileCanvas);

    procedure definir_parametros_tracado(MyMetaFile:TMetaFileCanvas);


    function  posicao_no_grafico(em_z:boolean; var x1,y1:integer):byte;
    function  poe_cursor_xy(x1,y1,xi,yi:integer; img1:TImage):boolean;


    function  Linha_para(MyMetafile:TMetafileCanvas; x0,y0:single):boolean; // true redesenhei

//    procedure plotar_grafico(MyMetafile:TMetafileCanvas);

  end;



//******************************************************************************
// variaveis utilizadas pela janela em display
//
var
    FirstPlot:boolean;
    Congelar_Grafico:boolean;

    EmTimer:boolean;
    conta_timer:integer;
    nPID_Checa:integer;

    dados_prv:ptr_vetor_dados_int;
    seq_display:array[0..MAX_CANAIS_AD] of integer;     // posicao dos canais de display
    FScal_assoc:array[0..MAX_CANAIS_AD] of single;     // posicao dos canais de display


    filePrvOK:boolean;
    filePrvName:string;
    filePrv:file;

    dados_mem:ptr_vetor_dados_int;
    posic,Total_Blc,Total_pto,Total_chn:integer;

    Last_dt:single;

    TotalCanaisPlotar:byte;
    Graficos    : array[1..MAX_CANAIS_DISPLAY] of ^Regiao_Grafico;
    Maximizado:boolean;

    MyMetafile: array[0..1] of TMetafile; // MyMetafile1:Tmetafile;

    NTeste:byte;


    TemCursorGrafico,
    ComCursor:boolean;
    LastX,LastY:integer;

    // parametros para zoom

    NivelZoom:byte;
    dados_zoom:array[0..MAX_NIVEL_ZOOM] of type_zoom_reg;

    EmZoomIn:boolean;
    pt_ini_ok:boolean;
    last_rect:tRect;
    gr_xi,gr_xf,gr_yi,gr_yf,x_ini,y_ini:integer;



procedure Inicializar_variaveis_Grafico;
procedure Liberar_Variaveis_grafico;

Procedure Parametros_Cores;
procedure Parametros_Escalas;
procedure Preparar_Canais(opt1:byte; xini,yini:integer; Aux_Meta:TMetafileCanvas; limpar:boolean);

procedure Limpar_graficos(Zerar:boolean;Aux_meta:TMetafileCanvas);
function  preparar_display_grafico(opt1:byte; xini,yini,wd1,he1:integer; limpar:boolean;ImageGrf: TImage):boolean;
procedure Preparar_Sobrepor;

function  Atualizar_grafico(clr0:boolean; opt1:byte; xini,yini,wd1,he1:integer; ImageGrf: TImage):boolean;
procedure Preparar_Mouse_down(x,y:integer; ImageGrf: TImage);
procedure Em_Mouse_Move(x,y:integer; ImageGrf: TImage);
procedure Fast_escala_Tempo(n1:integer);

function  Imprimir_grafico(xini, yini, wd1, he1: integer): boolean;

procedure Escalar_Grafico;
function Salvar_Grafico(s1:string):boolean;


implementation

uses rotinas_uteis,file_io,FRF_Configurar_Graficos,printers,Rack_Basicas,mensagem_erro;
//, Configurar_Grafico18,file_io,mensagem_erro,rack_basicas,printers,Controle_Aquisicao;


procedure Inicializar_variaveis_Grafico;
var i1:integer;
begin
  EmZoomIn:=false;
  NivelZoom:=0;
  ComCursor:=false;
  FirstPlot:=true;
  Congelar_Grafico:=false;
  NTeste:=0;

  MyMetafile[0] := TMetafile.Create;
  MyMetafile[1] := TMetafile.Create;

  for i1:=1 to MAX_CANAIS_DISPLAY do new(graficos[i1]);
  new(dados_prv);
  new(dados_mem);

  FilePrvName:='';
  FilePrvOK:=false;
  posic:=0;
  total_pto:=0;
  total_chn:=0;
  Total_blc:=0;

  EmTimer:=false;
  Conta_Timer:=0;
  nPID_Checa:=1;
end;

procedure Liberar_Variaveis_grafico;
var i1:integer;
begin
  Congelar_Grafico:=false;

  for i1:=1 to MAX_CANAIS_DISPLAY do dispose(graficos[i1]);

  dispose(dados_prv);
  dispose(dados_mem);

  close_file(FilePrv);
  erase_file(FilePrvName);

  MyMetaFile[0].Free;
  MyMetaFile[1].Free;
end;

//******************************************************************************
//
procedure Parametros_Cores;
var i1:integer;
begin
  with conf_system^.FRF_grafico do
  begin
    for i1:=1 to MAX_CANAIS_DISPLAY do
      graficos[i1]^.ConfigurarCores (CorGraficoFundo, CorEscalaFundo, CorGrafico[1],
                                     CorGrafico[i1], CorEscala, CorGrade,TpLinha[i1], TipoLinhaGrade);
  end;
end;

//******************************************************************************
//
procedure Parametros_Escalas;
var i1,n1:integer;
begin
  with conf_system^.FRF_grafico do
  begin
    for i1:=1 to MAX_CANAIS_DISPLAY do
    begin
      if sobrep then n1:= axes_xty[tp_disp,0].n_div else n1:=axes_xty[tp_disp,i1].n_div;

          graficos[i1]^.parametros_escalas( axes_xty[tp_disp,i1].EscalaSim,
                                            axes_xty[tp_disp,-1].EscalaAuto,
                                            axes_xty[tp_disp,i1].EscalaAuto,
                                            axes_xty[tp_disp,-1].poeEscala,
                                            axes_xty[tp_disp,i1].PoeEscala,
                                            axes_xty[tp_disp,-1].PoeGrade,
                                            axes_xty[tp_disp,i1].PoeGrade,
                                            (tp_disp=1),
                                            axes_xty[tp_disp,-1].TipoEscala,
                                            axes_xty[tp_disp,i1].TipoEscala,
                                            axes_xty[tp_disp,-1].c_dec,axes_xty[tp_disp,i1].c_dec,
                                            axes_xty[tp_disp,-1].n_div,n1);

    end;
  end;
end;

//******************************************************************************
//
procedure Preparar_Canais(opt1:byte; xini,yini:integer; Aux_Meta:TMetafileCanvas; limpar:boolean);
//const nColunas:array[0..MAX_CANAIS_DISPLAY] of byte = (1,1,1,1,2,3,3,3,3,3,4,4,4,4,4,4,4);
//      nLinhas :array[0..MAX_CANAIS_DISPLAY] of byte = (1,1,2,3,2,2,2,3,3,3,4,4,4,4,4,4,4);

var i1,i2,i3,n1,n2,cn1:integer;
    w0,h0,w1,h1,h00,gh,gw:integer;
    s1,s2:string;
    ymn,ymx:single;
    nc1,nl1,x1,y1:integer;


begin
  with aux_meta do
  begin
    s1:='8888888';
    case opt1 of
      0:Font.name :='MS Sans Serif'; {'Terminal'; {'Verdana';   {'MS Sans Serif'; {conf_system^.grafico.TipoFonte[2].Name;}
      1,3,4:Font.name :='Arial';
      2:Font.name :='Small Fonts';
    end;
    case opt1 of
      0:font.size:=10; { display }
{      1:font.size:=60; { printer }
      1:font.size:=32; { printer }
      2:font.size:=16; { preview }
      3:Font.Size:=16;
//      4:Font.Size:=font_printer_size; {24;}
    end;

    w0:=textwidth(s1);
    h0:=textheight(s1);
    h00:=round(1.1*h0);

    case opt1 of
      0:font.size:=8; { display }
{      1:font.size:=60; { printer }
      1:font.size:=32; { printer }
      2:begin          { preview }
          font.size:=14;
        end;
    end;
  end;


  FRFConfigurarGraficos.acertar_sequencia_grafico(false); // so para ter certeza que esta ok;

  with conf_system^.FRF_grafico do
  begin

    // acerto do tamanho dos graficos


    gw:=MyMetaFile[opt1].Width;
    if sobrep then gh:=MyMetaFile[opt1].Height-2*h0
    else
    begin
      n1:=(TotSel[tp_disp]) div Colunas[tp_disp];   if n1=0 then n1:=1;
      gh:=(MyMetaFile[opt1].Height-2*h0*n1) div n1;
      gw:=gw div Colunas[tp_disp];
//      gh:=(MyMetaFile[opt1].Height-2*h0*nLinhas[TotSel[tp_disp]]) div nLinhas[TotSel[tp_disp]];
//      gw:=gw div nColunas[TotSel[tp_disp]];
    end;

    s2:='';
    if tp_disp=0 then s2:='Tempo [Seg]'    // eixo X
    else
    begin
      with axes_xty[tp_disp,-1] do
      begin
        if (ad_Ass>0) then
        begin
          i1:=ad_ass;
            str(i1:3,s2);
            s2:='AD'+s2+': '+conf_system^.Canais_AD[i1].canal.mnemo+
                ' ['+conf_system^.Canais_AD[i1].canal.unid+']';
        end
        else ad_ass:=0;
      end;
    end;


  { vou plotar os dados}


    gr_xi:=9999; // graficos[1].gxi;
    gr_yi:=9999; //graficos[1].gyi;
    gr_xf:=0;    //graficos[i0-1].gxf;
    gr_yf:=0;    //graficos[i0-1].gyf;


    for i1:=1 to MAX_CANAIS_DISPLAY do
      with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
      begin
        if (ad_Ass>0) then
        begin

          i2:=ad_ass;
            str(i2:3,s1);
            s1:='AD'+s1+': '+conf_system^.Canais_AD[i2].canal.mnemo+
                ' ['+conf_system^.Canais_AD[i2].canal.unid+']';
          graficos[i1]^.parametros_canal(s1,s2);

          if Sobrep then
          begin
            i2:=SeqSel[tp_disp,i1];
            i3:=TotSel[tp_disp];
            x1:=xini; y1:=yini;
            ymn:=axes_xty[tp_disp,0].limites[1];
            ymx:=axes_xty[tp_disp,0].limites[2];
          end
          else
          begin
            nc1:=SeqSel[tp_disp,i1];
            nl1:=(nc1-1) div Colunas[tp_disp];
            nc1:= (nc1-nl1*Colunas[tp_disp]);
//            nl1:=(nc1-1) div nColunas[TotSel[tp_disp]];
//            nc1:= (nc1-nl1*nColunas[TotSel[tp_disp]]);

            x1:=xini+(nc1-1)*gw;
            y1:=yini+(nl1)*(gh+2*h0);
            ymn:=limites[1];
            ymx:=limites[2];
            i2:=1;
            i3:=1;
          end;

          graficos[i1]^.preparar_janela(i2,i3,x1,y1,gw,gh,w0,h00);

          graficos[i1]^.Set_Limites_X(axes_xty[tp_disp,-1].limites[1],axes_xty[tp_disp,-1].limites[2]);
          graficos[i1]^.Set_Limites_Y(ymn,ymx);   // limites[1],limites[2]);

          if graficos[i1].gxi<gr_xi then gr_xi:=graficos[i1].gxi;
          if graficos[i1].gyi<gr_yi then gr_yi:=graficos[i1].gyi;
          if graficos[i1].gxf>gr_xf then gr_xf:=graficos[i1].gxf;
          if graficos[i1].gyf>gr_yf then gr_yf:=graficos[i1].gyf;

        end;
      end;

   if Limpar then
   begin
     for i1:=1 to MAX_CANAIS_DISPLAY do
      with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
      begin
        if (ad_Ass>0) then
        begin
          graficos[i1]^.Colocar_Canal(Aux_Meta);
          graficos[i1]^.Plotar_Escala(Aux_Meta);
          graficos[i1]^.Plotar_Grade(Aux_Meta);
        end;
      end;
    end;
  end;
end;

//***************************************************************************
// rotinas de plotagem grafica
//

procedure Limpar_graficos(Zerar:boolean;Aux_meta:TMetafileCanvas);
var i0,i1,i2,tot1,n1,cn1:integer;
  rh:ptr_file_head;
begin
//  sysutils.beep;
  with conf_system^.FRF_grafico do
  begin
    for i1:=1 to MAX_CANAIS_DISPLAY do
      if axes_xty[tp_disp,i1].ad_ass>0 then graficos[i1]^.Plotar_Grade(Aux_Meta);
    Last_dt:=0;
  end;

  // limpando os buffers provisorios

  if Zerar then
  begin
    // restarto a maquina de AD

//   ControleAquisicao.PararAquisicao;
//   ControleAquisicao.IniciarAquisicao;


    tot1:=0;
    if FilePrvOK then
    begin
      Seek_File(FilePrv,0,FilePrvName,true);

      //preparo e salvo o header
      new(rh);
      inicializar_header_file(1,rh);

      tot1:=0;
      for i1:=0 to MAX_CANAIS_DISPLAY do  // desde 0 para colocar tambem o eixo X
        with conf_system^.FRF_grafico do
        begin
          if i1=0 then i0:=-1 else i0:=i1;
          with axes_xty[tp_disp,i0] do  // acho se esta associado a algum grafico
          begin
            if (ad_Ass>0) and (( (tp_disp=0)and(i0>0) ) or (tp_disp=1))then
            begin
              inc(tot1);
              i2:=ad_ass;
                rh^.desc_can[tot1]:=conf_system^.Canais_AD[i2].canal;
            end;
          end;
        end;


      rh^.Descricao[1]:='Sinal Arquivado pelo Programa Controle';
      rh^.tipo_arqu :=1;
      rh^.nc:=tot1;
      rh^.np:=0;
      rh^.Freq_amo:=conf_system^.freq_amost;
      rh^.dt:=1/conf_system^.freq_amost;
      rh^.df:=(conf_system^.freq_amost/2)/pt_calc_freq[rh^.pt_frame];

      BlockWrite(FilePrv,rh^,sizeof(rh^));
      fillchar(dados_mem^,sizeof(dados_mem^),0);

      dispose(rh);
    end;

    posic:=0;
    total_pto:=0;
    total_chn:=tot1;
    Total_Blc:=0;
    Last_dt:=0;
  end;
end;

//******************************************************************************
//

function preparar_display_grafico(opt1:byte; xini,yini,wd1,he1:integer; limpar:boolean; ImageGrf: TImage):boolean;
var
  Aux_meta:TMetafileCanvas;
  rt1:TRect;
  i0,i1,i2,i3,n1,cn1,tot1:integer;


begin
  preparar_display_grafico:=false;

  Aux_Meta:=TMetafileCanvas.Create(MyMetafile[opt1], 0) ;

  MyMetafile[opt1].width:=wd1;
  MyMetafile[opt1].height:=he1;

  case opt1 of
    0:begin
        rt1.left:=0; rt1.right:=imageGrf.Width;
        rt1.top:=0;  rt1.bottom:=imageGrf.Height;

        if limpar then
        begin
          ImageGrf.Canvas.Brush.Color:=conf_system^.FRF_grafico.CorEscalaFundo; // clLtgray;
          imageGrf.Canvas.FillRect(rt1);
        end;
      end;
    1:begin
        rt1.left:=xini; rt1.right:=xini+wd1+2*xini;
        rt1.top:=yini;  rt1.bottom:=yini+he1+2*yini;
        Printer.Canvas.Brush.Color:=conf_system^.FRF_grafico.CorEscalaFundo;
        Printer.Canvas.FillRect(rt1);
//        Printer.canvas.Draw(x1,y1,MyMetafile0);
      end;
  end;


  Parametros_Cores;
  Parametros_Escalas;

  Preparar_Canais(opt1,xini,yini,Aux_Meta,limpar);

  // preparo os parametros para plotagem e salvamento.

  fillchar(seq_display,sizeof(seq_display),0);
  fillchar(FScal_assoc,sizeof(fScal_assoc),0);

  for i1:=0 to MAX_CANAIS_DISPLAY do  // desde 0 para colocar tambem o eixo X
    with conf_system^.FRF_grafico do
    begin
      if i1=0 then i0:=-1 else i0:=i1;
      with axes_xty[tp_disp,i0] do  // acho se esta associado a algum grafico
      begin
        if (ad_Ass>0) then
        begin
          i2:=ad_ass;
          // acerto a sequencia de display
          for i3:=1 to Total_Canais_Ativos do
            if seq_aq_ad[i3]=i2 then
            begin
              seq_display[i1]:=i3;

              FScal_Assoc[i1]:=conf_system^.Canais_AD[i2].canal.escala_v10/32768;

              break;
            end;
        end;
      end;
    end;


  with conf_system^.FRF_grafico do
  begin
    for i1:=1 to MAX_CANAIS_DISPLAY do
      if axes_xty[tp_disp,i1].ad_ass>0 then graficos[i1]^.Plotar_Grade(Aux_Meta);
    Last_dt:=0;

  end;

  if Limpar then Limpar_graficos((opt1=0),Aux_Meta);

  Aux_Meta.Free;

  case opt1 of
    0:ImageGrf.canvas.Draw(xini,yini,MyMetafile[0]);
    1:Printer.canvas.Draw(xini,yini,MyMetafile[1]);
    2:;
    3:;
  end;
end;


procedure Preparar_Sobrepor;
var max1,min1:single;
    i1:integer;
    bool1:boolean;
begin
  with conf_system^.FRF_grafico do
  begin
    sobrep:=not sobrep;

    if sobrep then
    begin
      bool1:=true;
      for i1:=1 to MAX_CANAIS_DISPLAY do
        with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
        begin
          if (ad_Ass>0) then
          begin
            if bool1 then
            begin
              bool1:=false;
              min1:=limites[1];
              max1:=limites[2];
            end;

            if max1<limites[2] then max1:=limites[2];
            if min1>limites[1] then min1:=limites[1];
          end;
        end;
      if not bool1 then
      begin
        axes_xty[tp_disp,0].limites[1]:=min1;
        axes_xty[tp_disp,0].limites[2]:=max1;
      end;
    end;
  end;
end;

//***************************************************************************
//
function Atualizar_grafico(clr0:boolean; opt1:byte; xini,yini,wd1,he1:integer; ImageGrf: TImage):boolean;
const MAX_PT_SIN = 1000;
var
  Aux_meta:TMetafileCanvas;
  i1,i2,i3,i4,ior:integer;
  dt1,r1:single;

  limpar:boolean;
  npt:integer;

begin

  with conf_system^.FRF_grafico do
  begin
    if (tp_disp>0) and (axes_xty[tp_disp,-1].ad_ass=0) then exit; // modo xy sem canal x definido

    if ((tp_disp=0) and (axes_xty[0,-1].limites[2]<=1)) then npt:=round((axes_xty[0,-1].limites[2])/dt_teste)
    else npt:=0;

//******************************************************************************
//
//    get_buffer_pt(npt,dados_prv,seq_display[1],FScal_Assoc[1]);


    if npt=0 then exit;

    Aux_Meta:=TMetafileCanvas.Create(MyMetafile[opt1], 0) ;

    dt1:=Last_dt + npt*dt_teste;

    limpar:=false;
    if (tp_disp=0) then limpar:= (axes_xty[0,-1].limites[2]<=1) or (dt1>axes_xty[0,-1].limites[2])
    else limpar:= (dt1>dt_clear);


    if limpar or clr0 then Limpar_graficos(true,Aux_Meta);

    for i1:=1 to MAX_CANAIS_DISPLAY do
      with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
      begin
        if (ad_Ass>0) and (seq_display[i1]>0) then
        begin
          graficos[i1]^.definir_parametros_tracado(Aux_Meta);

          if tp_disp=0 then
          begin
            for i2:=1 to npt-1 do
            begin
              graficos[i1]^.Linha_para(Aux_Meta,Last_dt+i2*dt_teste,
                                                dados_prv^[i2*Total_Canais_Ativos+seq_display[i1]]*FScal_Assoc[i1]);
            end;
          end
          else
          begin
            i3:=0;
            for i2:=1 to npt-1 do
            begin
              graficos[i1]^.Linha_para(Aux_Meta,dados_prv^[i3+seq_display[0]]*FScal_Assoc[0] ,
                                                dados_prv^[i3+seq_display[i1]]*FScal_Assoc[i1]);
              i3:= i3 + Total_Canais_Ativos;
            end;
          end;
        end;
      end;

    Last_dt:=Last_dt+npt*dt_teste;


  // Salvar os dados para o arquivo provisório

    i3:=0;
    for i1:=1 to npt-1 do
    begin
      i4:=0;
      for i2:=0 to MAX_CANAIS_DISPLAY do
        if seq_display[i2]>0 then
        begin
          inc(i4);
          Dados_Mem^[Posic+i4]:=dados_prv^[i3+seq_display[i2]];
        end;

      i3:=i3+Total_Canais_Ativos;
      Posic:=Posic+Total_chn;
      if (Posic+total_chn)>SIZE_BUFF then
      begin
        Blockwrite(FilePrv,dados_mem^,sizeof(dados_mem^));
        ior:=ioresult;
        if ior<>0 then MensagemErro.executar(ior,'Arquivo Provisório','');
        posic:=0;
        inc(Total_blc);
      end;
      inc(Total_pto);
    end;
  end;

  Aux_Meta.Free;

  case opt1 of
    0:ImageGrf.canvas.Draw(xini,yini,MyMetafile[0]);
    1:Printer.canvas.Draw(xini,yini,MyMetafile[1]);
    2:;
    3:;
  end;
end;


procedure Preparar_Mouse_down(x,y:integer; ImageGrf: TImage);
var i1,i2:integer;
    rx1,ry1:single;
    bool1,com_c0:boolean;
begin
    if EmZoomIn then
    begin
      i2:=1;
      with conf_system^.FRF_grafico do
      begin
        if (tp_disp>0) and (axes_xty[tp_disp,-1].ad_ass=0) then exit; // modo xy sem canal x definido

        for i1:=1 to MAX_CANAIS_DISPLAY do
          if (axes_xty[tp_disp,i1].ad_Ass>0) then
          begin
            i2:=graficos[i1]^.posicao_no_grafico(true,x,y);
            if i2=1 then break;
          end;
      end;

      if i2=1 then
      begin
        last_rect.Left:=X;
        last_rect.Top:=Y;
        last_rect.Right:=X;
        last_rect.Bottom:=Y;
        pt_ini_ok:=true;

        x_ini:=x;
        y_ini:=y;
      end;
    end
    else
    begin
      if ComCursor then
      begin
        with conf_system^.FRF_grafico do
        begin
          for i1:=1 to MAX_CANAIS_DISPLAY do
            if (axes_xty[tp_disp,i1].ad_Ass>0) then
            begin
              if Graficos[i1].poe_cursor_xy(X,Y,X,Y,imageGrf) then break;
            end;
          end;
      end;
    end;

end;


procedure Em_Mouse_Move(x,y:integer; ImageGrf: TImage);
var i1:integer;
    com_c0,com_c1:boolean;
    s1:string;
begin
  if pt_ini_ok and EmZoomIn then
  begin

    if x<gr_xi then x:=gr_xi;
    if x>gr_xf then x:=gr_xf;
    if y<gr_yi then y:=gr_yi;
    if y>gr_yf then y:=gr_yf;

    imageGrf.canvas.DrawFocusRect(last_rect);
    if x<x_ini then
    begin
      last_rect.Left:=x;
      last_rect.Right:=x_ini;
    end
    else
    begin
      last_rect.Left:=x_ini;
      last_rect.Right:=x;
    end;

    if y<y_ini then
    begin
      Last_rect.Top:=y;
      Last_rect.Bottom:=y_ini;
    end
    else
    begin
      last_rect.Top:=y_ini;
      last_rect.Bottom:=y;
    end;

    imageGrf.canvas.DrawFocusRect(last_rect);
  end
  else
  begin
    if ComCursor and ((LastX<>X) or (LastY<>Y)) then
    begin
      with conf_system^.FRF_grafico do
      begin
        if (tp_disp>0) and (axes_xty[tp_disp,-1].ad_ass=0) then exit; // modo xy sem canal x definido

        for i1:=1 to MAX_CANAIS_DISPLAY do
          if (axes_xty[tp_disp,i1].ad_Ass>0) then
          begin
            if Graficos[i1].poe_cursor_xy(X,Y,0,0,imageGrf) then break;
          end;
        temCursorGrafico:=true;
      end;
      lastx:=x;
      lastY:=Y;
    end;
  end;

end;

procedure Fast_escala_Tempo(n1:integer);
var inc1,e1:single;
begin
  with conf_system^.FRF_grafico do
  begin
    if (tp_disp=1) then exit;
    with axes_xty[tp_disp,-1] do
    begin
      if (limites[2]<0.01) and (n1=0) then exit;
      if limites[2]<0.11 then inc1:=0.01
      else if limites[2]<2.1 then inc1:=0.1
      else if limites[2]<20.1 then inc1:=1
      else if limites[2]<200.1 then inc1:=10
      else inc1:=100;

      e1:=log10(inc1);

      if n1=0 then limites[2]:=limites[2]-inc1 else limites[2]:=limites[2]+inc1;

      limites[2]:=round(limites[2]/power(10,e1))*power(10,e1);

      passo:=(limites[2]-limites[1])/n_div;

      if limites[2]<1 then c_dec:=3
      else if limites[2]<10 then c_dec:=2
      else c_dec:=1;

    end;
  end;
end;


function Imprimir_grafico(xini, yini, wd1, he1: integer): boolean;
var
  Aux_meta:TMetafileCanvas;
  i0,i1,i2,i3,i4,ior:integer;
  dt1,r1:single;

  npt:integer;
  sv_pos:integer;

  dados1:ptr_vetor_dados_int;
  bool1:boolean;

  pt_blc,pt_last,tot1:integer;


begin

  with conf_system^.FRF_grafico do
  begin
    if (tp_disp>0) and (axes_xty[tp_disp,-1].ad_ass=0) then exit; // modo xy sem canal x definido

    new(dados1);

    Aux_Meta:=TMetafileCanvas.Create(MyMetafile[1], 0) ;

    sv_pos:=filepos(FilePrv);

    bool1:=true;
    if Total_Blc=0 then dados1^:= dados_mem^
    else
    begin
      bool1:=seek_file(FilePrv,sizeof(file_head),FilePrvName,true);
      if bool1 then
      begin
        Blockread(FilePrv,dados1^,sizeof(dados1^));
        ior:=ioresult;
        if ior<>0 then MensagemErro.executar(ior,'Arquivo Provisório','');
        bool1:= (ior=0);
      end;
    end;

    if bool1 then
    begin
      pt_blc:=(SIZE_BUFF div total_chn);
      pt_last:=Total_pto - Total_BLC*pt_blc-1;
      dt1:=0;
      tot1:=0;
      for i2:=0 to MAX_CANAIS_DISPLAY do
        if seq_display[i2]>0 then inc(tot1);

      if tot1>0 then
      begin

        for i0:=0 to Total_BLC do
        begin
          if i0=Total_Blc then pt_blc:=pt_last;

          i4:=0;
          for i1:=1 to MAX_CANAIS_DISPLAY do
            with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
            begin
              if (ad_Ass>0) then
              begin
                inc(i4);
                graficos[i1]^.definir_parametros_tracado(Aux_Meta);

                i3:=i4;
                if tp_disp=0 then
                begin
                  for i2:=0 to pt_blc-1 do
                  begin
                    graficos[i1]^.Linha_para(Aux_Meta,dt1+i2*dt_teste,
                                                      dados1^[i3]*FScal_Assoc[i1]);
                    i3:=i3+tot1;
                  end;
                end
                else
                begin
                  for i2:=0 to pt_blc-1 do
                  begin
                    graficos[i1]^.Linha_para(Aux_Meta,dados1^[i3-i4]*FScal_Assoc[0] ,
                                                      dados1^[i3]*FScal_Assoc[i1]);
                    i3:= i3 + Tot1;
                  end;
                end;
              end;
            end;
          dt1:=dt1+pt_blc*dt_teste;

          if i0<Total_Blc then
          begin
            Blockread(FilePrv,dados1^,sizeof(dados1^));
            ior:=ioresult;
            if ior<>0 then
            begin
              MensagemErro.executar(ior,'Arquivo Provisório','');
              break;
            end;
          end;
        end;
      end;
    end;
    seek_file(FilePrv,sv_pos,FilePrvName,true);

  end;
  Aux_Meta.Free;

  Printer.canvas.Draw(xini,yini,MyMetafile[1]);
end;


procedure Escalar_Grafico;
var
  i0,i1,i2,i3,i4,ior:integer;
  r1:single;

  npt:integer;
  sv_pos:integer;

  dados1:ptr_vetor_dados_int;
  bool1:boolean;

  pt_blc,pt_last,tot1:integer;

  minv,maxv: single_arr128;
  max1,min1:single;

begin
  with conf_system^.FRF_grafico do
  begin
    new(dados1);
    sv_pos:=filepos(FilePrv);

    bool1:=true;
    if Total_Blc=0 then dados1^:= dados_mem^
    else
    begin
      bool1:=seek_file(FilePrv,sizeof(file_head),FilePrvName,true);
      if bool1 then
      begin
        Blockread(FilePrv,dados1^,sizeof(dados1^));
        ior:=ioresult;
        if ior<>0 then MensagemErro.executar(ior,'Arquivo Provisório','');
        bool1:= (ior=0);
      end;
    end;

    if bool1 then
    begin
      pt_blc:=(SIZE_BUFF div total_chn);
      pt_last:=Total_pto - Total_BLC*pt_blc-1;
      tot1:=0;
      for i2:=0 to MAX_CANAIS_DISPLAY do
        if seq_display[i2]>0 then inc(tot1);

      if tot1>0 then
      begin
        for i1:=1 to MAX_CANAIS_AD do minv[i1]:= 1e20;
        for i1:=1 to MAX_CANAIS_AD do maxv[i1]:=-1e20;
        for i0:=0 to Total_BLC do
        begin
          if i0=Total_Blc then pt_blc:=pt_last;

          i4:=0;
          for i1:=1 to MAX_CANAIS_DISPLAY do
            with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
            begin
              if (ad_Ass>0) then
              begin
                inc(i4);
                i3:=i4;
                if tp_disp=0 then
                begin
                  for i2:=0 to pt_blc-1 do
                  begin
                    if ((dados1^[i3]*FScal_Assoc[i1])<minv[i1]) then minv[i1]:=dados1^[i3]*FScal_Assoc[i1];
                    if ((dados1^[i3]*FScal_Assoc[i1])>maxv[i1]) then maxv[i1]:=dados1^[i3]*FScal_Assoc[i1];

                    i3:=i3+tot1;
                  end;
                end
              end;
            end;

          if i0<Total_Blc then
          begin
            Blockread(FilePrv,dados1^,sizeof(dados1^));
            ior:=ioresult;
            if ior<>0 then
            begin
              MensagemErro.executar(ior,'Arquivo Provisório','');
              break;
            end;
          end;
        end;


        if sobrep then
        begin
          bool1:=true;
          for i1:=1 to MAX_CANAIS_DISPLAY do
            with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
            begin
              if (ad_Ass>0) then
              begin
                if bool1 then
                begin
                  bool1:=false;
                  max1:=maxv[i1];
                  min1:=minv[i1];
                end
                else
                begin
                  if max1<maxv[i1] then max1:=maxv[i1];
                  if min1>minv[i1] then min1:=minv[i1];
                end;
              end;
            end;
          if min1<0 then min1:=min1*1.1 else min1:=min1*0.9;
          if max1<0 then max1:=max1*0.9 else max1:=max1*1.1;
          axes_xty[tp_disp,0].limites[1]:=min1;
          axes_xty[tp_disp,0].limites[2]:=max1;
        end
        else
        begin
          for i1:=1 to MAX_CANAIS_DISPLAY do
            with axes_xty[tp_disp,i1] do  // acho se esta associado a algum grafico
            begin
              if (ad_Ass>0) then
              begin
                if minv[i1]<0 then minv[i1]:=minv[i1]*1.1 else minv[i1]:=minv[i1]*0.9;
                if maxv[i1]<0 then maxv[i1]:=maxv[i1]*0.9 else maxv[i1]:=maxv[i1]*1.1;
                axes_xty[tp_disp,i1].limites[1]:=minv[i1];
                axes_xty[tp_disp,i1].limites[2]:=maxv[i1];
              end;
            end;
        end;
      end;
    end;
    seek_file(FilePrv,sv_pos,FilePrvName,true);
  end;
end;

function  Salvar_Grafico(s1:string):boolean;
var
  fh1:file;
  rh:ptr_file_head;
  i1,ior:integer;

begin
  Salvar_Grafico:=false;


  if rewrite_file(fh1,s1,true) then
  begin
    Close_File(fh1);
    if not Erase_File(s1) then MensagemErro.Executar(1550,'Erro Salvando Arquivo de Dados','')
    else
    begin

      if (Posic>0) then
      begin
        Blockwrite(FilePrv,dados_mem^,sizeof(dados_mem^));
        ior:=ioresult;
        if ior<>0 then MensagemErro.executar(ior,'Arquivo Provisório','');
        inc(Total_blc);
      end;

      Close_File(FilePrv);
      if not Rename_File(filePrvName,s1) then MensagemErro.Executar(1551,'Erro Salvando Arquivo de Dados','')
      else
      begin
        new(rh);
        if reset_file(fh1,s1,true) then
        begin
          if ler_header (true,1,fh1,rh,s1,i1) then
          begin
            rh^.np:=Total_Pto;
            escrever_header  (fh1,rh,s1,true);
          end;
          close_file(fh1);
        end;
        dispose(rh);
      end;

      Erase_File(filePrvName);
      Rewrite_File(FilePrv,filePrvName,false);

      Salvar_Grafico:=true;
    end;
  end;

end;


//*******************************************************************************
//*******************************************************************************
// aqui defino o tamanho da janela. Nao associo com dados

procedure regiao_grafico.preparar_janela(n1,mx1:byte; x1,y1,w1,h1,wx1,hy1:integer);
var aux1,auxh:integer;

begin
  x:=x1;         y:=y1;         w:=w1;      h:=h1;     hy_aux:=hy1;
  nseq:=n1;      max_seq:=mx1;

  auxh:=((max_seq+1)div 2)*(hy_aux-1)+2;
  aux1:=(nseq-1)*(hy_aux-2);

  gxi:=x+wx1+1;  gxf:=x+w;
  gyi:=y+auxh;   gyf:=y+h;

  if gyf<gyi then gyi:=gyf-1;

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


//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.parametros_canal(DescY,DescX:string);
begin
  DescricaoX:=Descx;
  DescricaoY:=DescY;
end;

//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.ConfigurarCores(cfg,cfe,cgraf0,cgraf,cescala,cgrade:TColor; tp_graf,tp_grade:byte);
begin
  CorGrafico:=cgraf;

  CorEscala:=cescala;
  CorGrade:=cgrade;
  CorFundoGrafico:=cfg;
  CorFundoEscala:=cfe;

  LinhaGrafico := TPenStyle(tp_graf);
  LinhaGrade:= TPenstyle(tp_grade);
end;

//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.parametros_escalas(simet,sc_autoX,sc_autoY,poe_escx,poe_escy,poe_grx,poe_gry,md_xy:boolean;
                                            scx,scy,cdx,cdy:byte; ndx,ndy:integer);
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
//  tp_tracado:=tp1;

  NdivX:=ndx;         if ndx<=0 then ndx:=10;
  NdivY:=ndy;         if ndy<=0 then ndy:=10;


  cdecx:=cdx;
  cdecy:=cdy;
  ModoXY:=md_xy;

  FirstDelta:=true;
  LastPos:=false;
  lx1:=0;   ly1:=0;
  lxi:=0;   lyi:=0;
end;

//*******************************************************************************
//*******************************************************************************
procedure regiao_grafico.Set_Limites_X(mnx,mxx:single);

begin
  minx:=mnx;
  maxx:=mxx;
  minx1:=mnx;
  maxx1:=mxx;

//  reescalar_eixos;// nao sei porque tirei *????????????????????????????


  Acertar_Escalas_X;
end;

//*******************************************************************************
//*******************************************************************************
procedure regiao_grafico.Set_Limites_Y(mny,mxy:single);
begin
  miny:=mny;
  maxy:=mxy;
  miny1:=mny;
  maxy1:=mxy;

  Acertar_Escalas_Y;
end;



//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.Acertar_Escalas_X;
var r1,r2:single;
    i2:integer;
    h1,i1:integer;

    first:boolean;
    mn1,mx1:single;

begin
  scale_x:=0;
  if (maxx1-minx1)<1e-10 then exit;

  case tp_scalX of
    0:begin
        scale_x:=(gxf-gxi)/(maxx1-minx1);  { lin x }
      end;
{    1:begin        // Log X
        if minx<deltax1 then minx:=9.9999*deltax1/10;
        minx1:=ln(minx)/ln(10);   if minx1<-1 then minx1:=-1;
        maxx1:=ln(maxx)/ln(10);
        scale_x:=(gxf-gxi)/(maxx1-minx1);
        ndivx:=round(maxx1-minx1);
      end;}
    2:begin        { 1/3 0itava }
      end;
    3:;            { ISO 2631 XY }
    4:;            { ISO 2631 Z }
  end;
  if ndivx=0 then ndivx:=1;
end;

//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.Acertar_Escalas_Y;
var r1,r2:single;
    i2:integer;
    h1,i1:integer;

    first:boolean;
    mn1,mx1:single;

begin
  scale_y:=0;
  if (maxy1-miny1)<1e-10 then exit;


  case tp_scalY of
    0:begin
        if escala_AutoY then
        begin
          if abs(miny1)>ABS_ZERO then r1:=log10(abs(miny1)) else r1:=0;
          if abs(maxy1)>ABS_ZERO then r2:=log10(abs(maxy1)) else r2:=0;
        end;

        r1:=(maxy1-miny1);
        if abs(r1)>ABS_ZERo then scale_y:=(gyi-gyf)/r1 else scale_y:=1;

      end;
{    1:begin        // Log Y

        maxy1:=trunc(ln(maxy)/ln(10))+1;
        miny1:=maxy1-N_decay;
        ndivy:=n_decay;
        scale_y:=(gyi-gyf)/(maxy1-miny1);
      end;}
    2:begin        { 1/3 oitava }
      end;
    3:;            { ISO 2631 XY }
    4:;            { ISO 2631 Z }
  end;

  if ndivy=0 then ndivy:=1;
end;

//*******************************************************************************
//*******************************************************************************

procedure regiao_grafico.Colocar_Canal(MyMetafile:TMetafileCanvas);
var s0:string;
    x1,y1:integer;
begin
  with MyMetafile do
  begin
    s0:=DescricaoY;

    if Canal_atual then s0:=s0+' (Atual)' else s0:=s0+'                                                      ';

    brush.Color :=CorFundoGrafico;
    font.Color:=CorGrafico;
    pen.color:=CorGrafico;

    if odd(nseq) then x1:=gxi+1 else x1:=((gxi+gxf) div 2)+1;
    y1:=((nseq-1) div 2)*(hy_aux-2);
    y1:=y+y1+round(hy_aux*0.09);
    textout(x1,y1,s0);

  end;
end;

//*******************************************************************************
//*******************************************************************************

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
          str(exp1:1,s2);    str1:=s1+'e'+s2;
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
        if exp1<-1 then exp1:=-1;      str(val1:5:(3-exp1),str1);
      end
      else
      begin
        auxi:=val1/(exp(ln(10)*exp1));
        if (exp1<-9) then str1:='  0.0'
        else
        begin
          if exp1<0 then str(auxi:3:1,s1) else str(auxi:4:2,s1);
          str(exp1:1,s2);  str1:=s1+'e'+s2;
        end;
      end;
    end;

//*******************************************************************************
//*******************************************************************************


procedure regiao_grafico.plotar_escala(MyMetafile:TMetafileCanvas);

  procedure lin_x;
  var
    dx,dxs,val1,r1:single;
    j1:byte;
    auxx,auxi:integer;
    s1:string;

  begin
    if (not desenha_escalaX)  or (nseq<max_seq) then exit;

    dx:=(gxf-gxi)/ndivx;
    dxs:=(maxx1-minx1)/ndivx;
    with MyMetafile do
    begin
      r1:=abs(maxx1-minx1);

      for j1:=0 to ndivx do            // coloco a escala
      begin
        auxx:=round(gxi+j1*dx);             if auxx>gxf then auxx:=gxf;
        val1:=minx1+j1*dxs;
        if abs(val1)>10000 then ConvBS(val1,s1)
        else
        begin
          if abs(val1)>1000 then cdecx:=0
          else if abs(val1)>100  then cdecx:=1;

          str(val1:5:cdecx,s1);
        end;

        TiraEspacos(s1);
        auxi:=textwidth(s1);
        if auxx>gxf then auxx:=gxf;
        if j1<ndivx then auxx:=auxx-round(auxi/2) else auxx:=auxx-round(1.15*auxi);
        auxi:=gyf + round(hy_aux*0.09);  //1; {round(incy);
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
          auxi:=gyf+1;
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

  var i1,i2:integer;
      s1:string;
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

    pen.Color:=CorEscala;
    brush.Color :=CorFundoGrafico;
    if nseq=1 then rectangle(gxi,y,gxf,gyi); // y+h+1);{gyf);}
    brush.Color :=CorFundoEscala;


    font.color:=CorEscala;
    pen.Color:=CorEscala;
    pen.Style:= LinhaGrade;

    case tp_scalX of
      0:lin_x;
      1:log_x;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;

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

//    pen.Style:= psSolid;

    if (nseq=max_seq) then
    begin
      s1:=DescricaoX; //mnemo_x+' ['+unid_x+']';
      i1:=gyf + round(hy_aux*0.9);  //1; {round(incy);
      i2:=((gxi+gxf) div 2) - (textwidth(s1) div 2);
      textout(i2,i1,s1);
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
        if auxy<=gyf then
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

var rt1:TRect;


begin
{  if nseq>1 then exit; }

  with MyMetafile do
  begin
    // limpar a area
    if nseq=1 then
    begin
      pen.Color:=CorEscala;
      brush.Color :=CorFundoGrafico;
      rt1.Left:=gxi; rt1.Right:=gxf; rt1.Top:=gyi; rt1.Bottom:=gyf;

      fillrect(rt1);
//      Rectangle(gxi,gyi,gxf,gyf); //y+h+1);
    end;

    pen.Color:=CorGrade;
    case tp_scalX of
      0:lin_x;
      1:log_x;
      2:begin        { 1/3 oitava }
        end;
      3:;            { ISO 2631 XY }
      4:;            { ISO 2631 Z }
    end;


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

  First_Pt:=true;
  LastX:=0;
  LastY:=0;

end;

procedure regiao_grafico.definir_parametros_tracado(
  MyMetaFile: TMetaFileCanvas);
begin
  with MyMetaFile do
  begin
//    s1:='X';
//    tw:=textwidth(s1) div 2;
//    th:=textheight(s1) div 2;
//    if tp_tracado=4 then pen.color:=CorGrade else

    pen.Color:=CorGrafico;
    font.color:=CorGrafico;
    brush.Color :=CorGrafico;
    pen.Style:= LinhaGrafico;
  end;
end;

{*******************************************************************************}
{*******************************************************************************}

function  regiao_grafico.posicao_no_grafico(em_z:boolean; var x1,y1:integer):byte;
var i1:byte;
begin
  i1:=0;
  if (x1>=gxi) and (x1<=gxf) and (y1>=gyi) and (y1<=gyf) then i1:=1 { no grafico }
  else
  begin
    if em_z then
    begin
      if x1<gxi then x1:=gxi;
      if x1>gxf then x1:=gxf;
      i1:=1;
    end
    else
    begin
      if (x1>=area_nm.Left) and (x1<=area_nm.Right) and (y1>=area_nm.Top) and (y1<=area_nm.Bottom) then i1:=2
      else
        if (x1>=area_escy.Left) and (x1<=area_escy.Right) and (y1>=area_escy.Top) and (y1<=area_escy.Bottom) then i1:=3;
    end;
  end;
  posicao_no_grafico:=i1;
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

{  str(val1:8:3,str1);
  exit;}

  exp1:=get_pow(val1);
  if abs(exp1)<3 then
  begin
    if exp1<-1 then exp1:=-1;      str(val1:9:(3-exp1),str1);
  end
  else
  begin
    auxi:=val1/(exp(ln(10)*exp1));
    if (exp1<-4) then str1:='   0.0000'
    else
    begin
      if exp1<0 then str(auxi:7:1,s1) else str(auxi:7:2,s1);
      str(exp1:2,s2);
      str1:=s1+'e'+s2;
    end;
  end;
  str1:='  '+str1+' ';
end;

{*******************************************************************************}
{ retorn false se coloquei cursor vertical }
{*******************************************************************************}

function regiao_grafico.poe_cursor_xy(x1,y1,xi,yi:integer; img1:TImage):boolean;
var
    sv1:TPenMode;
    sv_c1,sv_c2:TColor;
    rx,ry,dr:single;
    s0,s1,s2,s3:string;
    xpx,ypx,xpy,ypy:integer;

begin
  poe_cursor_xy:=false;

  with Img1.Canvas do
  begin
    sv1:=pen.Mode;  sv_c1:=brush.Color;  sv_c2:=pen.Color;
    pen.Color:=not CorFundoGrafico;      pen.Mode:=PmNot;
    brush.Color :=CorFundoGrafico;       font.Color:=CorGrafico;

    s0:= '                       ';
    s1:=s0;
    rx:=maxx1-(gxf-x1)/scale_x;                ry:=maxy1-(gyi-y1)/scale_y;
    ypx:=gyf+ round(1.2*Textheight(s1));      // Posic Label X
    ypy:=y+((nseq-1)div 2)*(hy_aux-2)+1;      // posic Label Y

    if LastPos then        // limpar
    begin
      MoveTo(lx1,gyi+1);                   LineTo(lx1,gyf-1);
      MoveTo(gxi+1,ly1);                   LineTo(gxf-1,ly1);

      xpy:= Largura_nome-TextWidth(s1);    textout(xpy,ypy,s1);                                       // Y
      xpx:=gxf-Textwidth(s1+' ');          brush.Color :=CorFundoEscala;  textout(xpx,ypx,s1);        // X

      LastPos:=false;
    end;

    brush.Color :=CorFundoGrafico;

    if ((x1>=gxi) and (x1<=gxf)) and ((y1>=gyi) and (y1<=gyf)) then
    begin
      MoveTo(x1,gyi+1);               LineTo(x1,gyf-1);
      MoveTo(gxi+1,y1);               LineTo(gxf-1,y1);

      lx1:=x1; ly1:=y1;               LastPos:=true;
      poe_cursor_xy:=true;

      brush.Color :=CorFundoGrafico;
      Converte_Real_String(rx,s1);    xpx:=gxf-Textwidth(s1+' ');              textout(xpx,ypx,s1);
      Converte_Real_String(ry,s1);    xpy:= Largura_nome - TextWidth(s1);      textout(xpy,ypy,s1);
    end;


    if (((x1>=gxi) and (x1<=gxf)) and ((y1>=gyi) and (y1<=gyf))) then
    begin
      if (xi=0) and (yi=0) then
      begin
        xi:=lxi;
        yi:=lyi;
      end;

      if (xi>0) and (yi>0) then
      begin
        if ((xi<>lxi) or (yi<>lyi)) and (not firstDelta) then   // mudei ponto
        begin
          MoveTo(lxi-10,lyi);         LineTo(lxi+10,lyi);
          MoveTo(lxi,lyi-10);         LineTo(lxi,lyi+10);
          FirstDelta:=true;
        end;

        if FirstDelta then
        begin
          FirstDelta:=false;
          MoveTo(xi-10,yi);         LineTo(xi+10,yi);
          MoveTo(xi,yi-10);         LineTo(xi,yi+10);
          lxi:=xi;                  lyi:=yi;
        end;

        if not FirstDelta then
        begin
          dr:=(x1-lxi)/scale_x;                                    Converte_Real_String(dr,s1);
          if ModoXY then s1:='dX: '+s1 else s1:='dt: '+s1;
          if (abs(dr)>1e-5) then Converte_Real_String(1/dr,s2);    s2:='df: '+s2;
          dr:=  (y1-lyi)/scale_y;                                  Converte_Real_String(dr,s3);  s3:= 'dy: '+s3;

          xpx:=gxi+Textwidth('X');               textout(xpx,ypx,s1);
          xpx:=gxi+14*Textwidth('X');            textout(xpx,ypx,s2);
          xpy:=Largura_nome -20 *Textwidth('X'); textout(xpy,ypy,s3);
        end;
      end;
    end
    else
    begin
      if not FirstDelta then       // sai do grafico - Limpar
      begin
        FirstDelta:=true;
        MoveTo(lxi-10,lyi);         LineTo(lxi+10,lyi);
        MoveTo(lxi,lyi-10);         LineTo(lxi,lyi+10);

        xpy:=Largura_nome -20 *Textwidth('X'); textout(xpy,ypy,s0);
        brush.Color :=CorFundoEscala; 
        xpx:=gxi+Textwidth('X');               textout(xpx,ypx,s0);
        xpx:=gxi+14*Textwidth('X');            textout(xpx,ypx,s0);

      end;
      if (x1=0) and (y1=0) then    // forca a limpada
      begin
        lxi:=0;
        lyi:=0;
      end;
    end;
    pen.Mode    :=sv1;
    brush.Color :=sv_c1;
    pen.Color   :=sv_c2;
  end;
end;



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

{******************************************************************************* }
{*******************************************************************************}

function regiao_grafico.Linha_Para(MyMetafile:TMetafileCanvas; x0,y0:single):boolean;
var x1,y1:integer;
begin
  x1:=gxf - round(scale_x*(maxx1-EscV(x0,tp_scalX)));
  y1:=gyi - round(scale_y*(maxy1-EscV(y0,tp_scalY)));

  if x1<gxi then x1:=gxi else if x1>gxf then x1:=gxf;
  if y1<gyi then y1:=gyi else if y1>gyf then y1:=gyf;

  if first_pt then
  begin
    First_pt:=false;
//    MyMetafile.moveto(x1,y1);
  end
  else
  begin
    MyMetafile.moveto(lastX,Lasty);
    MyMetafile.lineto(x1,y1);
  end;
  LastX:=x1;
  LastY:=y1;

end;

(*
  procedure get_ponto_grafico(pos1:integer; var x1,y1,y3:integer;var ry1,ry3:single);
  var r1:single;
  begin
    x1:=gxf - round(scale_x*(maxx1-EscV(vetx^[pos1]{+ValorX_Inicial},tp_scalX)));
{    x1:=gxf - round(scale_x*(maxx1-EscV(pos1*DeltaX+ValorX_Inicial,tp_scalX)));}
    ry3:=0;
          ry1:=Vet_Data^[pos1].a;
          if Tempo_min_max then
          begin
            ry3:=Vet_Data^[pos1].b;
            r1:=ry3;
            if r1>maxy then r1:=maxy else if r1<miny then r1:=miny; { para evitar range-check }

            y3:=gyi-round(scale_y*(maxy1-EscV(r1,tp_scalY)));
            if y3<=(gyi+1) then y3:=gyi+1;  if y3>=(gyf-1) then y3:=gyf-1;
          end;

    r1:=ry1;
    if r1>maxy then r1:=maxy else if r1<miny then r1:=miny; { para evitar range-check }
    y1:=gyi-round(scale_y*(maxy1-EscV(r1,tp_scalY)));

    if x1<=(gxi+1) then x1:=gxi+1;  if x1>=(gxf-1) then x1:=gxf-1;
    if y1<=(gyi+1) then y1:=gyi+1;  if y1>=(gyf-1) then y1:=gyf-1;
  end;


var
  i1,li1:integer;
  x1,y1,x2,y2,y3,y4:integer;
  r1,r2,ry1,auxr,rmn1,rmx1,rmn2,rmx2:single;
  mn_mx:boolean;
  mn1,mx1,mn2,mx2:integer;
  s1:string;
  tw,th:integer;

begin
  if bd_ini>bd_fin then exit;

  with MyMetaFile do
  begin
    s1:='X';
    tw:=textwidth(s1) div 2;
    th:=textheight(s1) div 2;

    if tp_tracado=4 then pen.color:=CorGrade
    else pen.Color:=CorGrafico;
    font.color:=CorGrafico;
    brush.Color :=CorGrafico;
    pen.Style:= LinhaGrafico;
//    pen.Width:=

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

    li1:=bd_ini+1;
    for i1:=bd_ini+1 to bd_fin-1 do
    begin
      get_ponto_grafico(i1,x2,y2,y4,r1,r2);
      if (x1<>x2) or (tp_tracado in [5,6]) then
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
              5,6:begin
                  moveto(x1-tw,y1+tw);   lineto(x1+tw+1,y1-tw);
                  moveto(x1-tw,y1-tw);   lineto(x1+tw+1,y1+tw);

                  moveto(x1-tw,y1);      lineto(x1+tw,y1);
                  moveto(x1,y1-tw);      lineto(x1,y1+tw);

                  moveto(x1,y1);
                end;
            end;
            if not (tp_tracado in [4,5]) then lineto(x2,y2);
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

        aux_vx^[npt_aux]:=vetx^[i1]; // (i1-1)*deltax1 + minx;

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
        li1:=i1+1;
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

    if tp_tracado in [5,6] then
    begin
      moveto(x1-tw,y1+tw);   lineto(x1+tw,y1-tw);
      moveto(x1-tw,y1-tw);   lineto(x1+tw,y1+tw);
      moveto(x1-tw,y1);      lineto(x1+tw,y1);
      moveto(x1,y1-tw);      lineto(x1,y1+tw);
    end;
  end;
end;
*)


(*









procedure plotar_escalas(MyMetafile:TMetafileCanvas);
begin
  with MyMetafile do
  begin
    pen.Color:=clred;  // CorFundoEscala;
    brush.Color :=  clgreen; // CorFundoEscala;


    moveto(0,0);
    lineto(100,100);

  end;
end;


function plotar_grafico(MyMetafile:TMetafileCanvas):boolean;
begin
  plotar_escalas(MyMetaFile);


end;

*)

end.
