unit Janela_grafico;

interface

uses Windows, Classes, Graphics, Forms, Controls,structure,grids,
  Buttons, ToolWin, ComCtrls, ExtCtrls, StdCtrls, Menus, Dialogs,
  Grafico_Rotinas, ImgList,Clipbrd,SysUtils;

type
  TMDIChild = class(TForm)
    Panel1: TPanel;
    PopupMenu1: TPopupMenu;
    ConfigurarGrfico1: TMenuItem;
    ParmetrosGerais1: TMenuItem;
    Escalas1: TMenuItem;
    ConfigurarGrade1: TMenuItem;
    MarcarPontois1: TMenuItem;
    HabilitarPosiodoCurosr1: TMenuItem;
    SelecionarRegioaApagar1: TMenuItem;
    VisualizarRegiesSelecionadas1: TMenuItem;
    N1: TMenuItem;
    Imprimir1: TMenuItem;
    PrintDialog1: TPrintDialog;
    ZoomXY1: TMenuItem;
    N2: TMenuItem;
    ZoomX1: TMenuItem;
    MenosZoom1: TMenuItem;
    ZoomInicial1: TMenuItem;
    CorTracoGrafico: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    PosicaodaBarra: TMenuItem;
    Copiar1: TMenuItem;
    Image1: TImage;
    ImageList1: TImageList;
    CoolBar1: TCoolBar;
    ToolBar1: TToolBar;
    ButtonMaisCanais: TToolButton;
    ButtonMenosCanais: TToolButton;
    ButtonDecrementaCanal: TToolButton;
    ToolButton4: TToolButton;
    ButtonDecrementaNCanais: TToolButton;
    ButtonIncrementaNCanais: TToolButton;
    ButtonIncrementaCanal: TToolButton;
    ButtonSobrepor: TToolButton;
    ToolButton9: TToolButton;
    ButtonSeparar: TToolButton;
    ButtonZoomX: TToolButton;
    ToolButton12: TToolButton;
    ButtonZoomXY: TToolButton;
    ButtonZoomIn: TToolButton;
    ButtonZoomOut: TToolButton;
    ButtonCancelarZoom: TToolButton;
    ButtonClip: TToolButton;
    ToolButton18: TToolButton;
    ButtonMostraClip: TToolButton;
    ButtonConfigurarGrafico: TToolButton;
    ToolButton21: TToolButton;
    ButtonCoresGraficos: TToolButton;
    BtnTipoEscalas: TToolButton;
    ButtonGrade: TToolButton;
    ButtonPrint: TToolButton;
    ToolButton26: TToolButton;
    ButtonPosicaoCursor: TToolButton;
    ToolButton28: TToolButton;
    ButtonGlobal: TToolButton;
    ButtonCalculo: TToolButton;
    Panel2: TPanel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Sel_Calculo: TRadioGroup;
    Timer1: TTimer;
    ToolButton1: TToolButton;
    Panel4: TPanel;
    Tipo_Tracado: TRadioGroup;
    BitBtn4: TBitBtn;
    ToolButton2: TToolButton;
    BtnLeft: TToolButton;
    BtnRigth: TToolButton;
    BtnMaisGraficos: TToolButton;
    BtnMenosGraficos: TToolButton;
    BtnLimitesEscalas: TToolButton;
    ToolButton3: TToolButton;
    ButtonEditar: TToolButton;
    ButtonInterp: TToolButton;
    ButtonCopiar: TToolButton;
    N5: TMenuItem;
    Cancelar1: TMenuItem;
    PopupMenu2: TPopupMenu;
    Cancelar2: TMenuItem;
    CopiarGrficoparareadeTransferncia1: TMenuItem;
    SairdoModoCursor1: TMenuItem;
    ToolButton5: TToolButton;
    BtnMat1: TToolButton;
    BtnMat2: TToolButton;
    BtnMat3: TToolButton;
    BtnMat4: TToolButton;
    BtnMat5: TToolButton;
    BtnMat6: TToolButton;
    BtnMat7: TToolButton;
    BtnMat8: TToolButton;
    BtnMatGlobal: TToolButton;
    BtnSn1: TToolButton;
    Metodo_Ativo: TComboBox;
    Tipo_Analise: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure ButtonConfigurarGraficoClick(Sender: TObject);
    procedure ButtonSobreporClick(Sender: TObject);
    procedure ButtonSepararClick(Sender: TObject);

    procedure ZoomXY(Sender:TObject);
    procedure ZoomX(Sender:TObject);
    procedure ButtonGradeClick(Sender: TObject);
    procedure ButtonGlobalClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure AlterarSequenciaCanais(Sender:TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton;Shift: TShiftState; X, Y: Integer);
    procedure ZoomOutClick(Sender: TObject);
    procedure ButtonAlteraCanaisClick(Sender: TObject);
    procedure ButtonCalculoClick(Sender: TObject);
    procedure CalculoClick(Sender: TObject);
    procedure ZoomInClick(Sender: TObject);
    procedure ImageMouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
    procedure PosicaoCursor(Sender: TObject);
    procedure ButtonClipClick(Sender: TObject);

    function ler_grafico(Sender: TObject; MetaF:TMetaFile; w1,h1: integer ):boolean;
    function Copiar_grafico(Sender: TObject; w1,h1:integer):boolean;
    procedure ButtonPrintClick(Sender: TObject);
    procedure ButtonCoresGraficosClick(Sender: TObject);
    procedure BtnTipoEscalasClick(Sender: TObject);
    procedure Tipo_TracadoClick(Sender: TObject);
    procedure PosicaodaBarraClick(Sender: TObject);
    procedure Image1MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure TracadoClick(Sender: TObject);
    procedure BtnLimitesEscalasClick(Sender: TObject);
    procedure BtnMaisGraficosClick(Sender: TObject);
    procedure BtnMenosGraficosClick(Sender: TObject);
    procedure Image1DblClick(Sender: TObject);
    procedure BtnMoveClick(Sender: TObject);
    procedure ButtonEditarClick(Sender: TObject);
    procedure ButtonMostraClipClick(Sender: TObject);
    procedure ButtonCopiarClick(Sender: TObject);
    procedure SairdoModoCursor1Click(Sender: TObject);
    procedure BtnMatClick(Sender: TObject);
    procedure BtnSn1Click(Sender: TObject);
    procedure Metodo_AtivoChange(Sender: TObject);
    procedure Tipo_AnaliseChange(Sender: TObject);
    procedure MenosZoom1Click(Sender: TObject);

  private


{    Pontos_Grafico:integer;}

    Global_ativado,
    grafico_ok:boolean;

    CanalAtual:byte;

    Graficos    : array[1..MAX_CANAIS_DISPLAY] of ^Regiao_Grafico;

    Atualizar_Header,
    Atualizar_Canal:bool_disp_arr;

//    MostraPosicaoCursor:boolean;
    conf_grafico:reg_config_grafico;
    Reg_Arquivos:arr_registro_arquivos;

    Total_Arquivos,Total_Canais,Total_Canais_Plotar:byte;

    ListaArquivos:Type_Lista_Arquivos;
    ListaCanais:Type_Lista_Canais;
    ListaGraficos:Type_Lista_Graficos;

    MyMetafile0:Tmetafile;

    LastX,LastY:integer;

    EmOpt:byte; // 1- EmZoom; 2:ComCursor; 3-EmClip; 4-EmEdit; 5-interpolar  ; 14 - alterando Y

    pt_ini_ok:boolean;
    gr_pt_ini:byte;
    last_rect:tRect;
    gr_xi,gr_xf,gr_yi,gr_yf,x_ini,y_ini:integer;


    NivelZoom:byte;
    dados_zoom:array[0..MAX_NIVEL_ZOOM] of type_zoom_reg;

    font_printer_size:integer;
    tem_cursor_grafico:boolean;

    Ultima_Selecao_Ok:boolean;
    Ultima_Canais_plotar:byte;
    Ultima_Selecao:type_lista_graficos; { 1:grafico; 2:posicao na lista de canais}
    sv_linhas,sv_colunas:byte;

    nClip:integer;  // numero de regioes para clip - maximo 20
    regClip:arr_excluir; //

    ArqAlterado:boolean;

    PlotarSn:boolean;

    procedure Liberar_Zoom;
    procedure Retornar_Zoom(opt1:integer);

    function  Preparar_Headers:boolean;
    Procedure Limites_Maximos_X(first:boolean);

    procedure PrepararCoresTracos;

    function  preparar_dados_tempo:boolean;
    function  preparar_dados_frequencia:boolean;
    function  preparar_dados_histogramas:boolean;
    function  preparar_dados_TLevel:boolean;
    function  preparar_dados_RangePair:boolean;

    function  Preparar_Dados(is_printer:boolean):boolean;


    Procedure PrepararEscalas;

    function  Plotar_Todos_Graficos(opt1:byte; xini,yini,wd1,he1:integer):boolean;{Plotar_Todos_Graficos(opt1:byte):boolean;}
    Procedure MudarCanalAtual(novo:integer);


    procedure HabilitaDesabilitaCursor(cursor0:boolean);

    procedure atualizar_zoom_in(Sender:TObject);
    procedure Limpar_Cursores_Grafico;

    procedure AcertarCanaisSobrepostos;
    procedure AcertarCanaisSeparados;


    procedure SalvarPontosAlterados;
    procedure AtualizarRegioesClip(n1:integer; reg1:arr_excluir);

  public

  end;

implementation

uses grafico_configurar, file_io, dialogos_uteis, Graficos_cores, Printers,math,
     Grafico_Grade, grafico_preparar_FTransf, Escalas_Histogramas,
  Tipo_Escalas, Thread_Calculo, Thread_Controle, Selecionar_Canal_Lista,
  Preparar_remover_Tempo, Regiao_Excluir;

{$R *.DFM}

function TMDIChild.Preparar_Headers :boolean;
var i1,i2,tp1:integer;
    bool1,f_ok:boolean;
    s1:string;
    fl1:file;
    h1:ptr_file_head;

begin

  SalvarPontosAlterados;

  new(h1);
  f_ok:=true;
  for i1:=1 to Total_Canais_Plotar do
  begin
    if Atualizar_Header[i1] then
    begin
      with Reg_Arquivos[i1] do
      begin
        bool1:=true;
        for i2:=1 to i1-1 do       // vou ver se ja tenho o header em memoria
          if ListaCanais[ListaGraficos[i1,2],1]=ListaCanais[ListaGraficos[i2,2],1] then
          begin
            bool1:=false;
            break;
          end;

        if bool1 then
        begin
          s1:=ListaArquivos[ListaCanais[ListaGraficos[i1,2],1]];
          if reset_file(fl1,s1,true) then
          begin
            if ler_header(true,conf_grafico.tipo_arquivo,fl1,h1,s1,tp1) then
            begin
              file_ok:=true;
              tp_arq:=tp1;
              fHeader^:=h1^;
            end
            else f_ok:=false;
            close_file(fl1);
          end
          else f_ok:=false;
        end
        else
        begin
          fHeader^:=Reg_Arquivos[i2].fHeader^;
          file_ok:=true;
          tp_arq:=Reg_Arquivos[i2].tp_arq;
        end;
      end;
      Atualizar_Canal[i1]:=true;      // devo atualizar o display
    end;
    Atualizar_Header[i1]:=false;      // mudei o header
    if not f_ok then break;
  end;
  dispose(h1);
  Preparar_Headers:=f_ok;
end;

//******************************************************************************
Procedure TMDIChild.Limites_Maximos_X(first:boolean);
var i1,i2:integer;
    max1,aux1,xmin,xmax:single;

begin
  if (NivelZoom>0) and (not first) then exit;

  if conf_grafico.EscalaX[1].EscalaAuto then
  begin
    if conf_grafico.UsaEixoXTempo then
    begin
      for i1:=1 to Total_Canais_Plotar do
      begin
        i2:= ListaCanais[ListaGraficos[1,2],2];
        with Reg_Arquivos[i1] do
        begin
          if file_ok then
          begin
            case conf_grafico.tipo_arquivo of
              0..9:aux1:=fHeader^.dt*fHeader^.np;
              10..19:aux1:=fHeader^.df*fHeader^.np;
              20:begin
                   aux1:=abs(fHeader^.desc_can[i2].stat[1]);
                   if aux1<abs(fHeader^.desc_can[i2].stat[2]) then aux1:=abs(fHeader^.desc_can[i2].stat[2]);
                 end;
              else aux1:=0;
            end;
            if i1=1 then max1:=aux1
            else if max1<aux1 then max1:=aux1;
          end;
        end;
      end;
      if conf_grafico.tipo_arquivo=20 then xmin:=-max1 else xmin:=0;
      xmax:=max1;
    end
    else
    begin
      i1:= ListaCanais[ListaGraficos[1,2],2];
      xmin:=Reg_Arquivos[1].fHeader^.desc_can[i1].stat[1];
      xmax:=Reg_Arquivos[1].fHeader^.desc_can[i1].stat[2];
    end;
  end
  else
  begin
    xmin:=conf_grafico.EscalaX[1].min;
    xmax:=conf_grafico.EscalaX[1].max;
  end;

  if (not first) then
  begin
    if (abs(Dados_zoom[0].xmin-xmin)>1e-4) or (abs(Dados_zoom[0].xmax-xmax)>1e-4) then
    begin
      for i1:=1 to Total_Canais_Plotar do Atualizar_Canal[i1]:=true;
      first:=true;
    end;
  end;

  if first then
  begin
    NivelZoom:=0;
    Dados_Zoom[0].xmin:=xmin;
    Dados_Zoom[0].xmax:=xmax;
  end;

  BtnLeft. Enabled:= (NivelZoom>0);
  BtnRigth.Enabled:= (NivelZoom>0);

end;

//******************************************************************************
function TMDIChild.preparar_dados_tempo:boolean;
var
  graf_ok:boolean;
  aux1,total_canais:integer;
  i0,i1,i2,i3,i4:integer;
  max_pt,aux_pt:integer;
  arr_val  :array[1..MAX_CANAIS_DISPLAY] of single;

  d0:p_arr4096;
  d1:ptr_vetor_dados;

  ler_arquivo,sv_ler:bool_disp_arr;
  canal,seq1   :array[1..MAX_CANAIS_DISPLAY] of byte;
  s1:string;
  hArquivo1:file;

  pt_atu,last_pt:integer;
  tot_bl,pt_blc:integer;
  pt_ini,pt_fin,pt_max:integer;
  bl_ini,bl_fin:integer;
  aux,pos_bl_ini:integer;
  auxi:integer;
  dado_xt:array[1..MAX_CANAIS_DISPLAY] of p_spectrum;
  r1:single;

  dt_ini,dt_fin,auxr:single;

  total_bl_crono,bl_crono,last_crono:integer;
  k_crono:single;

begin
  preparar_dados_tempo:=false;
  new(d0);
  new(d1);
  for i0:=1 to Total_Canais_Plotar do
  begin
    new(dado_xt[i0]);
    fillchar(dado_xt[i0]^,sizeof(dado_xt[i0]^),#0);
    i1:=ListaCanais[ListaGraficos[i0,2],2];
    ler_arquivo[i0]:=Atualizar_Canal[i0];
  end;


  sv_ler:=ler_arquivo;
//***********************
// estimativa para crono
// devo otimizar depois
//***********************

  graf_ok:=true;
  max_pt:=0;
  total_bl_crono:=0;

  for i0:=1 to Total_Canais_Plotar do
  begin
    if ler_arquivo[i0] then
    begin
      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         // canais do mesmo arquivo
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
          ler_arquivo[i1]:=false;

      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0].fHeader^ do
      begin
        if Reset_File(HArquivo1,s1,true) then
        begin
          if conf_grafico.UsaEixoXTempo then
          begin
            dt_ini:=Dados_Zoom[NivelZoom].xmin;
            dt_fin:=Dados_Zoom[NivelZoom].xmax;
          end
          else
          begin
            dt_ini:=0;
            dt_fin:=np*dt;
          end;

          i1:= trunc((dt_fin-dt_ini)/dt);

          Reg_Arquivos[i0].pt_band:=(i1+1)/MAXPONTOSGRAF1;
          if Reg_Arquivos[i0].pt_band<1 then Reg_Arquivos[i0].pt_band:=1;

          pt_blc:=(32767 div nc);                      // pontos por bloco
          tot_bl:=((np-1) div pt_blc) + 1;             // total de blocos do arquivo

          auxr:=np*dt;
          if dt_ini>auxr then auxr:=dt_ini;
          if dt_fin>auxr then auxr:=dt_fin;

          pt_ini:=trunc(dt_ini/dt);                    // ponto inicial a plotar
          pt_fin:=trunc(dt_fin/dt);                    // ponto final a plotar

          if pt_ini<np then
          begin
            aux:=pt_ini div pt_blc;
            pos_bl_ini:=pt_ini - (aux*pt_blc);
            bl_ini:=( pt_ini div pt_blc);              // bloco que contem o ponto inicial
            bl_fin:=((pt_fin-1) div pt_blc);           // bloco que contem o ponto final


            total_bl_crono:=total_bl_crono + (bl_fin-bl_ini)+1;
          end;
          Close_File(HArquivo1);
        end;
      end;
    end;
  end;
//**********************
// fim do crono
//**********************

  ler_arquivo:=sv_ler;

  bl_crono:=0;
  last_crono:=0;
  if total_bl_crono>0 then k_crono:=100/total_bl_crono else k_crono:=100;
  DialogoUtil.msg1.Caption:='Por Favor, Aguarde... Preparando Graficos.';
  if total_bl_crono>0 then crono(0);

  graf_ok:=true;
  max_pt:=0;

  for i0:=1 to Total_Canais_Plotar do
  begin
    if ler_arquivo[i0] then
    begin
      total_canais:=0;
      for i1:=1 to Total_Canais_Plotar do
      begin
        canal    [i1]:=0;
        arr_val  [i1]:=0;
        seq1     [i1]:=0;
      end;

      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         // canais do mesmo arquivo
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
        begin
          inc(total_canais);
          canal[total_canais]:=ListaCanais[ListaGraficos[i1,2],2];
          seq1 [total_canais]:=i1;
          ler_arquivo[i1]:=false;
        end;

      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0].fHeader^ do
      begin
        if Reset_File(HArquivo1,s1,true) then
        begin
          if conf_grafico.UsaEixoXTempo then
          begin
            dt_ini:=trunc(Dados_Zoom[NivelZoom].xmin/dt)*dt;
            dt_fin:=round(Dados_Zoom[NivelZoom].xmax/dt)*dt;
          end
          else
          begin
            dt_ini:=0;
            dt_fin:=np*dt;
          end;

          i1:= trunc((dt_fin-dt_ini)/dt);

          Reg_Arquivos[i0].pt_band:=(i1+1)/MAXPONTOSGRAF1;
          if Reg_Arquivos[i0].pt_band<1 then Reg_Arquivos[i0].pt_band:=1;


          pt_blc:=(32768 div nc);                    // pontos por bloco
          tot_bl:=((np-1) div pt_blc) + 1;           // total de blocos do arquivo

          auxr:=np*dt;
          if dt_ini>auxr then dt_ini:=auxr;
          if dt_fin>auxr then dt_fin:=auxr;

          pt_ini:=trunc(dt_ini/dt);                  // ponto inicial a plotar
          pt_fin:=trunc(dt_fin/dt);                  // ponto final a plotar

          if pt_ini<np then
          begin
            aux:=pt_ini div pt_blc;
            pos_bl_ini:=pt_ini - (aux*pt_blc);
            bl_ini:=( pt_ini div pt_blc);            // bloco que contem o ponto inicial 
            bl_fin:=((pt_fin-1) div pt_blc);         // bloco que contem o ponto final

            fillchar(d1^,sizeof(d1^),#0);
            pt_atu:=pt_ini+1;
            last_pt:=0;
            graf_ok:=true;
            for i1:=bl_ini to bl_fin do
            begin
              auxi:=round(100*(i1-bl_ini)/(bl_fin-bl_ini+1));
              if ler_dados_tempo(Reg_arquivos[i0].tp_arq,Reg_Arquivos[i0].fHeader,d1,i1,s1,HArquivo1,true) then
              begin
                for i2:=pos_bl_ini to pt_blc-1 do
                begin
                  if (pt_atu>pt_fin) then break
                  else
                  begin
                    aux_pt:=trunc((pt_atu-pt_ini)/Reg_Arquivos[i0].pt_band); //+1;
                    for i3:=1 to total_canais do
                    begin
                      r1:=d1^[i2*nc + canal[i3]];

                      if Reg_Arquivos[i0].pt_band=1 then
                      begin
                        dado_xt[i3]^[pt_atu-pt_ini].a:=r1;
                        dado_xt[i3]^[pt_atu-pt_ini].b:=r1; // para poder restaurar na edição
                      end
                      else
                      begin
                        if aux_pt<>last_pt then
                        begin
                          dado_xt[i3]^[aux_pt].a:=r1;
                          dado_xt[i3]^[aux_pt].b:=r1;
                          if i3=total_canais then last_pt:=aux_pt;
                        end;

                        if dado_xt[i3]^[aux_pt].a<r1 then dado_xt[i3]^[aux_pt].a:=r1;
                        if dado_xt[i3]^[aux_pt].b>r1 then dado_xt[i3]^[aux_pt].b:=r1;
                      end;
                    end;
                    inc(pt_atu);
                  end;
                end;
                pos_bl_ini:=0;
              end
              else
              begin
                if (bl_fin>1) and (i1<bl_fin) then graf_ok:=false;
                break;
              end;

              inc(bl_crono);
              aux1:=round(bl_crono*k_crono);
              if aux1<>last_crono then
              begin
                last_crono:=aux1;
                crono(aux1);
              end;
            end;

            if graf_ok then
            begin
              auxi:=trunc((pt_atu-pt_ini)/Reg_Arquivos[i0].pt_band);// + 1;
              if reg_arquivos[i0].pt_band=1 then r1:=dt else r1:=(dt_fin-dt_ini)/aux_pt;

              for i1:=0 to auxi do d0^[i1]:=dt_ini + i1*r1;
              for i1:=1 to total_canais do
                graficos[seq1[i1]]^.preparar_dados_dsp((reg_arquivos[i0].pt_band>1),nivelZoom=0,auxi,
                                                    dt,r1,r1,dt_ini,dt_fin,dt_ini,d0,dado_xt[i1]);
            end;
          end;
          Close_File(HArquivo1);
        end;
      end;
    end;
  end;

  if total_bl_crono>0 then crono(-1);
  for i1:=1 to Total_Canais_Plotar do dispose(dado_xt[i1]);
  dispose(d0);
  dispose(d1);
  preparar_dados_tempo:=graf_ok;

end;

//******************************************************************************
function TMDIChild.preparar_dados_frequencia:boolean;
var
  fl1:file;
  i0,i1,i2,nl1,nc1:integer;
  d0:p_arr4096;
  aux_v1,aux_v2:p_spectrum;
  cont1:boolean;
  regd:ptr_arr256;
  ler_arquivo:bool_disp_arr;

  canal,coluna,seq1   :array[1..MAX_CANAIS_DISPLAY] of integer;
  aux1,total_canais:byte;
  s1:string;
  mn1,mx1:single;

  minv,max_df,df1:single;
  n2:integer;

  dx1:single;

begin
  new(d0);
  new(regd);
  new(aux_v1);
  new(aux_v2);
  max_df:=0;
  minv:=1e20;
  for i0:=1 to Total_Canais_Plotar do
  begin
    ler_arquivo[i0]:= Atualizar_Canal[i0];
    if reg_arquivos[i0].fHeader.df>max_df then max_df:=reg_arquivos[i0].fHeader.df;
    if reg_arquivos[i0].fHeader.df<minv   then minv:=reg_arquivos[i0].fHeader.df;
  end;

  max_df:=2*max_df;

  for i0:=1 to Total_Canais_Plotar do
  begin
    if ler_arquivo[i0] then
    begin

      total_canais:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        canal    [i1]:=1;
        coluna   [i1]:=1;
        seq1     [i1]:=0;
      end;

      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         { canais do mesmo arquivo }
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
        begin
          inc(total_canais);
          canal[total_canais]:=ListaCanais[ListaGraficos[i1,2],2];
          if conf_grafico.tipo_arquivo=15 then coluna[total_canais]:=ListaCanais[ListaGraficos[i1,2],3]
          else coluna[total_canais]:=canal[total_canais];

          seq1 [total_canais]:=i1;
          ler_arquivo[i1]:=false;
        end;

      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0] do
      begin
        if reset_file(fl1,s1,true) then
        begin
          mn1:=fHeader^.df;
          mx1:=fHeader^.np*fHeader^.df;
          dx1:=mn1;
          df1:=mn1;

//          for i1:=0 to fHeader^.np do d0^[i1]:=i1*max_df;
          for i1:=0 to fHeader^.np do d0^[i1]:=i1*fHeader^.df;

          for i1:=1 to Total_Canais do
          begin
            fillchar(aux_v1^,sizeof(aux_v1^),0);

            aux_v1^[0].a:=ABS_ZERO;       aux_v1^[0].b:=ABS_ZERO;

            nc1:=canal[i1]; nl1:=coluna[i1];
            cont1:=ler_dados_frequencia(tp_arq,nc1,nl1,aux_v1,fHeader,s1,fl1);
            if not cont1 then break;

            if (conf_grafico.tipo_arquivo=13) then // analise de ordem
            begin
              mn1:=Reg_Arquivos[i0].fHeader^.delta_rpm +fHeader^.valor_ini;
              mx1:=Reg_Arquivos[i0].fHeader^.np*fHeader^.delta_rpm + fHeader^.valor_ini;
              dx1:=Reg_Arquivos[i0].fHeader^.delta_rpm;

              for i2:=0 to fHeader^.np do d0^[i2]:=i2*fHeader^.delta_rpm + fHeader^.valor_ini;

{              for i2:=1 to fHeader^.np-1 do aux_v1^[i2].a:= (aux_v1^[i2-1].a + aux_v1^[i2].a +aux_v1^[i2+1].a)/3;}



(*
              if (i0=total_canais_plotar) and (i1=Total_canais) then  // provisório para analise da Renault
              begin
                for i2:=0 to fHeader^.np do
                begin
                  if fHeader^.tipo_ref=1 then r1:=d0^[i2] else r1:=d0^[i2]/60;
                  r1:= sqr(2*pi*r1*2);

                  aux_v1^[i2].a:= sqr((8.785455e-5) * r1)/ Reg_Arquivos[i0].fHeader^.df ;
                  aux_v1^[i2].b:= 0;

                end;
              end;*)

            end
            else
            begin

(*

              if Reg_Arquivos[i0].fHeader.df<max_df then
              begin
                df1:=0;
                aux_v2^:=aux_v1^;

                aux_a:=0;
                aux_b:=0;
                n1:=1;    n2:=1;
                for i2:=1 to fHeader^.np do
                begin
                  aux_a:=aux_a+aux_v1^[i2].a;
                  aux_b:=aux_b+aux_v1^[i2].b;
                  inc(n1);
                  if i2*fHeader^.df>=n2*max_df then
                  begin

                    aux_v2^[n2].a:=aux_a; ///(n1-1);
                    aux_v2^[n2].b:=aux_b; ///(n1-1);
                    inc(n2);
                    n1:=1;
                    aux_a:=0;
                    aux_b:=0;
                  end;
                end;
                Reg_Arquivos[i0].fHeader^.np:=n2-1;
                Reg_Arquivos[i0].fHeader^.df:=max_df;
                df1:=max_df;
                aux_v1^:=aux_v2^;
              end;*)
              
            end;

//            graficos[seq1[i1]]^.preparar_dados_dsp(false,nivelZoom=0,fHeader^.np,fHeader^.dt,dx1,df1,mn1,mx1,0,d0,aux_v1);  18/08/2005
            graficos[seq1[i1]]^.preparar_dados_dsp(false,nivelZoom=0,fHeader^.np,fHeader^.dt,minv,df1,minv,mx1,0,d0,aux_v1);

          end;
          close_file(fl1);
        end;
      end;
    end;

  end;
  dispose(d0);
  dispose(regd);
  dispose(aux_v1);
  dispose(aux_v2);

  preparar_dados_frequencia:=true;

end;

//******************************************************************************
function TMDIChild.preparar_dados_histogramas:boolean;
var
  fl1:file;
  i0,i1,i2,i3,pos1:integer;
  d0:p_arr4096;
  aux_v1:p_spectrum;
  first:boolean;
  d1:ptr_stat_type;
  ler_arquivo:bool_disp_arr;

  canal,coluna,seq1   :array[1..MAX_CANAIS_DISPLAY] of integer;
  aux1,total_canais:byte;
  elem1:byte;
  s1:string;
  mx1:single;
  total,tip1,n1,aux:integer;
  maxim,minim:single;
  delt:single;


begin
  new(d0);
  new(d1);
  new(aux_v1);

  for i0:=1 to Total_Canais_Plotar do
    ler_arquivo[i0]:= Atualizar_Canal[i0];


  for i0:=1 to Total_Canais_Plotar do
  begin

    conf_grafico.EscalaY[ListaGraficos[i0,1]] .EscalaSimetrica:=false;

    if ler_arquivo[i0] then
    begin

      total_canais:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        canal    [i1]:=1;
        coluna   [i1]:=1;
        seq1     [i1]:=0;
      end;

      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         { canais do mesmo arquivo }
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
        begin
          inc(total_canais);
          canal[total_canais]:=ListaCanais[ListaGraficos[i1,2],2];
          if conf_grafico.tipo_arquivo=15 then
            coluna[total_canais]:=ListaCanais[ListaGraficos[i1,2],3];

          seq1 [total_canais]:=i1;
          ler_arquivo[i1]:=false;
        end;


      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0] do
      begin
        if reset_file(fl1,s1,true) then
        begin
          total:=fHeader^.np div fheader^.stat_w_size;
          tip1:=conf_grafico.TipoHistograma;

          for i1:=1 to Total_Canais do
          begin
            fillchar(aux_v1^,sizeof(aux_v1^),0);
            aux_v1^[0].a:=ABS_ZERO;       aux_v1^[0].b:=ABS_ZERO;

            pos1:=1024+canal[i1];
            n1:=1;
            first:=true;
            for i2:=1 to total do
            begin
              if pos1>1024 then
              begin
                if not ler_dados_Estatisticas(d1,n1,s1,fl1,true) then break;
                inc(n1);
                pos1:=pos1-1024;
                if first then
                begin
                  minim:=d1[pos1,tip1];
                  maxim:=d1[pos1,tip1];
                  first:=false;
                end;
              end;

              if minim>d1[pos1,tip1] then minim:=d1[pos1,tip1];
              if maxim<d1[pos1,tip1] then maxim:=d1[pos1,tip1];

              pos1:=pos1+fHeader^.nc;
            end;

            if abs(maxim)>abs(minim) then
            begin
              maxim := abs(maxim); minim := -abs(maxim);
            end
            else
            begin
              maxim := abs(minim); minim := -abs(minim);
            end;

            delt:= (maxim-minim)/conf_grafico.NBandasHistogramas;
            for i2:= 1 to total do aux_v1[i2].a:=0;

            pos1:=1024+canal[i1];
            n1:=1;
            for i2:=1 to total do
            begin
              if pos1>1024 then
              begin
                if not ler_dados_Estatisticas(d1,n1,s1,fl1,true) then break;
                inc(n1);
                pos1:=pos1-1024;
              end;

              aux := trunc((d1[pos1,tip1]-minim)/delt);
              aux_v1[aux].a:=aux_v1[aux].a+1;

              pos1:=pos1+fHeader^.nc;
            end;

            for i3:=0 to conf_grafico.NBandasHistogramas do d0^[i3]:=minim+i3*delt;

            graficos[seq1[i1]]^.preparar_dados_dsp(false,nivelZoom=0,conf_grafico.NBandasHistogramas,fHeader^.dt,delt,delt,minim,maxim,minim,d0,aux_v1);

          end;
          close_file(fl1);
        end;
      end;
    end;

  end;
  dispose(d0);
  dispose(d1);
  dispose(aux_v1);

  preparar_dados_histogramas:=true;

end;

//******************************************************************************
function TMDIChild.preparar_dados_TLevel:boolean;
var
  i0,i1,i2,n1:integer;
  delt,maxim,minim:single;
  d0:p_arr4096;
  d1:ptr_level_type;
  aux_v1:p_spectrum;
  ler_arquivo:bool_disp_arr;
  canal,coluna,seq1   :array[1..MAX_CANAIS_DISPLAY] of integer;
  aux1,total_canais:byte;
  s1:string;
  fl1:file;
  k1:single;
  total0:double;

begin
  new(d0);
  new(d1);
  new(aux_v1);

  for i0:=1 to Total_Canais_Plotar do
    ler_arquivo[i0]:= Atualizar_Canal[i0];


  for i0:=1 to Total_Canais_Plotar do
  begin
    if ler_arquivo[i0] then
    begin

      total_canais:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        canal    [i1]:=1;
        coluna   [i1]:=1;
        seq1     [i1]:=0;
      end;

      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         { canais do mesmo arquivo }
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
        begin
          inc(total_canais);
          canal[total_canais]:=ListaCanais[ListaGraficos[i1,2],2];
          if conf_grafico.tipo_arquivo=15 then
            coluna[total_canais]:=ListaCanais[ListaGraficos[i1,2],3];

          seq1 [total_canais]:=i1;
          ler_arquivo[i1]:=false;
        end;


      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0] do
      begin
        if reset_file(fl1,s1,true) then
        begin
          for i1:=1 to Total_Canais do
          begin
            fillchar(aux_v1^,sizeof(aux_v1^),0);
            aux_v1^[0].a:=ABS_ZERO;       aux_v1^[0].b:=ABS_ZERO;

            n1:=canal[i1];
            if (n1<1) then n1:=1;
            if (n1>fHeader^.nc) then n1:=fHeader^.nc;

            if ler_dados_TLevel(d1,n1,s1,fl1,true) then
            begin
              k1:=1;
              case conf_grafico.tipo_arquivo of
                30:k1:=fHeader^.dt;
                31:;                              // level crossing
                32,33:k1:=100/fHeader.np;
              end;

              if conf_grafico.tipo_arquivo=33 then
              begin
                total0:=0;
                for i2:=1 to d1^.nbd do
                begin
                  total0:=total0+d1^.val_bd[i2]*k1;
                  aux_v1[i2].a:=total0;
                end;
              end
              else
              begin
                for i2:=1 to d1^.nbd do
                  aux_v1[i2].a:=d1^.val_bd[i2]*k1;
              end;

              delt:=(d1^.f_scale_max-d1^.f_scale_min)/d1^.nbd;
              maxim:=d1^.f_scale_max;
              minim:=d1^.f_scale_min;

              for i2:=0 to d1^.nbd do d0^[i2]:=minim+i2*delt;

              graficos[seq1[i1]]^.preparar_dados_dsp(false,nivelZoom=0,d1^.nbd,0 ,delt,delt,minim,maxim,minim,d0,aux_v1);

            end;
          end;
          close_file(fl1);
        end;
      end;
    end;
  end;
  dispose(d0);
  dispose(d1);
  dispose(aux_v1);
  preparar_dados_TLevel:=true;
end;

//******************************************************************************
function TMDIChild.preparar_dados_RangePair:boolean;
var
  i0,i1,i2,i3,n1,n2:integer;
  ler_arquivo:bool_disp_arr;
  canal,coluna,seq1   :array[1..MAX_CANAIS_DISPLAY] of integer;
  aux1,total_canais:byte;
  s1:string;
  fl1:file;
  min1,max1,max2,df1:single;

  d0:p_arr4096;
  aux_v1:p_spectrum;
  d1:ptr_rain_type;
  bd1:ptr_aux_rainf;
  aux_bd:aux_rainf_disp;
  totb,tott:integer;

begin
  for i0:=1 to Total_Canais_Plotar do
    ler_arquivo[i0]:= Atualizar_Canal[i0];

  new(d0);
  new(d1);
  new(bd1);
  new(aux_v1);

  for i0:=1 to Total_Canais_Plotar do
  begin
    if ler_arquivo[i0] then
    begin

      total_canais:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        canal    [i1]:=1;
        coluna   [i1]:=1;
        seq1     [i1]:=0;
      end;

      aux1:=ListaCanais[ListaGraficos[i0,2],1];
      for i1:=i0 to Total_Canais_Plotar do         { canais do mesmo arquivo }
        if aux1=ListaCanais[ListaGraficos[i1,2],1] then
        begin
          inc(total_canais);
          canal[total_canais]:=ListaCanais[ListaGraficos[i1,2],2];
          if conf_grafico.tipo_arquivo=15 then
            coluna[total_canais]:=ListaCanais[ListaGraficos[i1,2],3];

          seq1 [total_canais]:=i1;
          ler_arquivo[i1]:=false;
        end;


      s1:=ListaArquivos[ListaCanais[ListaGraficos[i0,2],1]];
      with Reg_Arquivos[i0] do
      begin
        if reset_file(fl1,s1,true) then
        begin
          for i1:=1 to Total_Canais do
          begin
            fillchar(aux_v1^,sizeof(aux_v1^),0);
            fillchar(d0^,sizeof(d0^),0);
            fillchar(bd1^,sizeof(bd1^),0);
            aux_v1^[0].a:=ABS_ZERO;       aux_v1^[0].b:=ABS_ZERO;

            n1:=canal[i1];
            if (n1<1) then n1:=1;
            if (n1>fHeader^.nc) then n1:=fHeader^.nc;

            if ler_dados_rainflow(d1,n1,tp_arq,s1,fl1,true) then
            begin
              df1:=(d1^.f_scale_max-d1^.f_scale_min)/d1^.nbd;

              for i2:=1 to d1^.nbd do bd1^[i2].ncyc:=0;

              for i2:= 1 to d1^.nbd-1 do
                for i3:=1 to d1^.nbd-1 do
                  if (d1^.mat[i2,i3]<>0) and (i2<>i3) then
                  begin
                    min1:= (i3-0.5)*df1+d1^.f_scale_min;
                    max1:= (i2-0.5)*df1+d1^.f_scale_min;
                    n1:=abs(i3-i2);
                    bd1^[n1+1].rl1:=(max1-min1);
                    bd1^[n1+1].ncyc:=bd1^[n1+1].ncyc+d1^.mat[i2,i3];
                  end;

              { ordeno ciclos }


              if conf_grafico.tipo_arquivo=40 then
              begin
                for i2:=1 to d1^.nbd-1 do
                  for i3:= i2+1 to d1^.nbd do
                  begin
                    if  (bd1^[i3].ncyc>bd1^[i2].ncyc) then
                    begin
                      aux_bd:=bd1^[i2];
                      bd1^[i2]:=bd1^[i3];
                      bd1^[i3]:=aux_bd;
                    end;
                  end;

{                for i2:=1 to d1^.nbd-1 do
                  for i3:= i2+1 to d1^.nbd do
                  begin
                    if  (bd1^[i3].ncyc=bd1^[i2].ncyc) and (bd1^[i3].rl1<bd1^[i2].rl1) then
                    begin
                      aux_bd:=bd1^[i2];
                      bd1^[i2]:=bd1^[i3];
                      bd1^[i3]:=aux_bd;
                    end;
                  end;}

                n2:=0;
                max1:=0;
                max2:=0;
                for i2:=1 to d1^.nbd do
                  if bd1^[i2].ncyc>0 then
                  begin
                    if  bd1^[i2].ncyc>max1 then max1:=bd1^[i2].ncyc;
                    if  bd1^[i2].rl1 >max2 then max2:=bd1^[i2].rl1;
                    inc(n2);
                  end;

                tott:=0; {bd1^[n2].ncyc;}
                for i2:=0 to n2-1 do
                begin
                  d0^[i2]:=bd1^[n2-i2].ncyc;
                  tott:=tott+bd1^[n2-i2].ncyc;
                  aux_v1^[i2].a:=bd1^[n2-i2].rl1;
                end;

              end
              else
              begin
                for i2:=1 to d1^.nbd-1 do
                  for i3:= i2+1 to d1^.nbd do
                  begin
                    if  (bd1^[i3].rl1<bd1^[i2].rl1) then
                    begin
                      aux_bd:=bd1^[i2];
                      bd1^[i2]:=bd1^[i3];
                      bd1^[i3]:=aux_bd;
                    end;
                  end;

                for i2:=1 to (d1^.nbd  div 2) do
                begin
                  aux_bd:=bd1^[i2];
                  bd1^[i2]:=bd1^[d1^.nbd-i2+1];
                  bd1^[d1^.nbd-i2+1]:=aux_bd;
                end;

                n2:=0; // d1^.nbd;     ###### 06/03/2007
                max1:=0;
                max2:=0;
                for i2:=1 to d1^.nbd do
                  if bd1^[i2].ncyc>0 then
                  begin
                    if  bd1^[i2].ncyc>max1 then max1:=bd1^[i2].ncyc;
                    if  bd1^[i2].rl1 >max2 then max2:=bd1^[i2].rl1;
                    inc(n2);
                  end;

                tott:=0;
                for i2:=0 to n2-1 do
                begin
                  tott:=tott+bd1^[i2+1].ncyc;
                  d0^[i2]:=tott;
                  aux_v1^[i2].a:=bd1^[i2+1].rl1;
                end;
              end;

              if conf_grafico.tipo_arquivo=41 then max1:=d1^.total;

              graficos[seq1[i1]]^.preparar_dados_dsp(false,nivelZoom=0,n2-1,0,1,df1,0,max1,0,d0,aux_v1);

            end;
          end;
          close_file(fl1);
        end;
      end;
    end;
  end;

  dispose(d0);
  dispose(d1);
  dispose(bd1);
  dispose(aux_v1);
  preparar_dados_RangePair:=true;
end;

//******************************************************************************
function TMDIChild.Preparar_Dados(is_printer:boolean):boolean;
begin
  case conf_grafico.tipo_arquivo of
    0..9:Preparar_dados:=preparar_dados_tempo;
    10..19:Preparar_dados:=preparar_dados_frequencia;
    20:Preparar_dados:=preparar_dados_histogramas;
    30,31,32,33:Preparar_dados:=Preparar_dados_TLevel;
    40,41:Preparar_dados:=Preparar_dados_RangePair;
  end;
end;

//******************************************************************************
procedure TMDIChild.PrepararCoresTracos;
var i1:integer;
begin
  for i1:=1 to Total_Canais_Plotar do
    graficos[i1]^.ConfigurarCores (conf_grafico.CorFundoGrafico,conf_grafico.CorFundoExterno,
                                   conf_grafico.grafico_sel[1].CorGrafico,
                                   conf_grafico.grafico_sel[i1].CorGrafico,
//                                   conf_grafico.EscalaX[1].CorEscala,
                                   conf_grafico.CorTexto,
                                   conf_grafico.CorGrade,
//                                   conf_grafico.TipoLinha,
                                   conf_grafico.grafico_sel[i1].TipoGrafico,
                                   conf_grafico.TipoLinhaGrade);
end;

//******************************************************************************
Procedure TMDIChild.PrepararEscalas;
var s1,S2:string;
    i1,cn1,cn20,cn21,lin1,col1,gr1,gr_atu:integer;

    sv1:integer;
    esc_sim:boolean;

begin
  with conf_grafico do
  begin
    sv1:=TipoTracado;
    case tipo_arquivo of
      40:TipoTracado:=5;
      41:TipoTracado:=6;
    end;

    lin1:=1;
    col1:=1;
    for i1:=1 to Total_Canais_Plotar do
    begin
      if Atualizar_Canal[i1] then
      begin
        gr1:=(lin1-1)*colunas+col1;

        gr_atu:=ListaGraficos[i1,1];
        if gr1<>gr_atu then
        begin
          if col1<colunas then inc(col1)
          else
          begin
            col1:=1;
            inc(lin1);
          end;
        end;
        cn1:=ListaCanais[ListaGraficos[i1,2],2];
        cn20:=ListaCanais[ListaGraficos[i1,2],3];
        if cn20=0 then cn20:=cn1;

        if (conf_grafico.tipo_arquivo=15) then cn21:=cn20+64
        else cn21:=cn20;


        if tipo_arquivo>=20 then esc_sim:=false else esc_sim:=EscalaY[gr_atu] .EscalaSimetrica;
        with Reg_Arquivos[i1].fHeader^ do
        begin
          s1:=ListaArquivos[ListaCanais[ListaGraficos[i1,2],1]];
          S2:= desc_can[cn1].nome;

{          if i1=total_canais_plotar then s2:='Referencia Renault';  //****************************}
          try
          graficos[i1]^.parametros_canal (s1,
                                          S2,desc_can[cn1].mnemo,desc_can[cn1].unid,
                                          desc_can[cn21].nome,desc_can[cn21].mnemo,desc_can[cn21].unid,
//                                          true, { indica se coloco nome completo comdiretorio }
                                          (tipo_arquivo<20), { indica se coloco nome completo comdiretorio }
                                          cn1,cn20,nc,conf_grafico.tipo_arquivo);

          graficos[i1]^.parametros_escalas( esc_sim,                  //EscalaY[gr_atu] .EscalaSimetrica,
                                            conf_grafico.EscalaX[1] .EscalaAuto,
                                            conf_grafico.EscalaY[gr_atu].EscalaAuto,
                                            lin1=linhas,
                                            conf_grafico.EscalaY[gr_atu].PoeEscala,
                                            conf_grafico.MostraGrade in [0,1],
                                            conf_grafico.MostraGrade in [0,2],

{                                            EscalaX[1] .PoeGrade,
                                            EscalaY[i1].PoeGrade,}
                                            0,
                                            conf_grafico.EscalaX[1].TipoEscala,
                                            conf_grafico.EscalaY[gr_atu].TipoEscala,
                                            tipo_grafico, {arquivo,}
                                            TipoHistograma,
                                            tipoTracado,
                                            EscalaX[1].cDecim,         EscalaY[gr_atu].cDecim,
                                            EscalaX[1].NDivisoes,      EscalaY[gr_atu].NDivisoes,
                                            EscalaX[1].NDecadas,       EscalaY[gr_atu].NDecadas);
          except
            cn1:=1;
          end;
        end;
      end;
    end;
    TipoTracado:=sv1;
  end;

end;

//******************************************************************************
function  TMDIChild.Plotar_Todos_Graficos(opt1:byte; xini,yini,wd1,he1:integer):boolean;
var
  i0,i00,i1,i2:integer;
  m1,h1,l1, tot1:integer;
  Aux_meta:TMetafileCanvas;
  x1,y1,w0,w1,h0,h00:integer;
  s1:string;

  n_can,mx_can:array[1..MAX_CANAIS_DISPLAY] of byte;
  tot_graf:byte;
  mnx1,mxx1:array[1..16] of single;
  mny1,mxy1,rmn,rmx:single;
  rt1:TRect;
  r1,r2:single;
  auxh,auxw:single;
  il,ic:integer;

  gr_atu:integer;

  wi,wf,hi,hf:integer;
  first_mx,first_mn:boolean;

begin
  Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;

  MyMetafile0.width:=wd1;
  MyMetafile0.height:=he1;

  for i1:=1 to 16 do mx_can[i1]:=0;
  for i1:=1 to Total_Canais_Plotar do inc(mx_can[ListaGraficos[i1,1]]);
  tot_graf:=0;
  for i1:=1 to Total_Canais_Plotar do
    if (mx_can[i1]>0) then inc(tot_graf);

  { preparo MyMetaFile }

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
      3:Font.Size:=14; // clipboard
      4:Font.Size:=font_printer_size; {24;}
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
      3:font.size:=14; //clipboard
    end;

  end;

  for i1:=1 to Total_Canais_Plotar do n_can[i1]:=0;


  h1:=MyMetaFile0.Height-h0-2*h00;
  w1:=MyMetaFile0.Width-5;

  auxw:=w1/conf_grafico.colunas;
  wi:=trunc(auxw);
  wf:=w1- (conf_grafico.colunas-1)*wi;

  auxh:=h1/conf_grafico.linhas;
  hi:=trunc(auxh);
  hf:=h1 - (conf_grafico.linhas-1)*hi;

  w1:=wi;
  h1:=hi;
  y1:=h0;


  gr_atu:=1;
  for i1:=1 to 16 do
  begin
    mnx1[i1]:=0;
    mxx1[i1]:=0;
  end;

  i0:=1;
  i1:=1;


  for il:=1 to conf_grafico.linhas do
  begin
    for ic:=1 to conf_grafico.colunas do
    begin
      first_mx:=true;
      first_mn:=true;
      for i2:=1 to mx_can[i1] do
      begin
        if graficos[i0]^.Get_limites_X(rmn,rmx) or (i2=1) then
        begin
          if (mnx1[ic]>rmn) or (first_mn) then
          begin
            mnx1[ic]:=rmn;
            first_mn:=false;
          end;
          if (mxx1[ic]<rmx) or first_mx then
          begin
            mxx1[ic]:=rmx;
            first_mx:=false;
          end;
        end;

        inc(i0);
      end;
    end;
    inc(i1);
  end;

  i0:=1;
  i1:=1;
  tot1:=0;
  for il:=1 to conf_grafico.linhas do
  begin
    x1:=0;
    if conf_grafico.EscalaX[1].FixaPorc then
    begin
      if il=conf_grafico.linhas then h1:=hf;
    end
    else
    begin
      if (il=conf_grafico.linhas) then h1:= (MyMetaFile0.Height-h0-2*h00)-tot1
      else h1:= trunc((MyMetaFile0.Height-h0-2*h00)*conf_grafico.EscalaY[il].Porcent/100);
      hi:=h1;
      tot1:=tot1+h1;
    end;

    for ic:=1 to conf_grafico.colunas do
    begin
      if ic=conf_grafico.colunas then w1:=wf;

{      mnx1:=0;  mxx1:=0;}
      mny1:=0;  mxy1:=0;
      i00:=i0;
      for i2:=1 to mx_can[i1] do
      begin
        graficos[i0]^.preparar_janela (i2,mx_can[i1],x1,y1,w1,h1,w0,h00);

        if graficos[i0]^.Get_limites_Y(rmn,rmx) or (i2=1) then
        begin
          if (mny1>rmn) or (i2=1) then mny1:=rmn;
          if (mxy1<rmx) or (i2=1) then mxy1:=rmx;
        end;

{        if graficos[i0]^.Get_limites_X(rmn,rmx) or (i2=1) then
        begin
          if (mnx1>rmn) or (i2=1) then mnx1:=rmn;
          if (mxx1<rmx) or (i2=1) then mxx1:=rmx;
        end;}

        inc(i0);
      end;

      if abs(mxy1)<abs_zero then r1:=0 else r1:=log10(abs(mxy1));
      if abs(mny1)<abs_zero then r2:=0 else r2:=log10(abs(mny1));

      if conf_grafico.tipo_grafico<>2 then
      begin
        if r2>r1 then r1:=r2;
        i2:=round(r1)-1;
        r2:=power(10,i2);
        if r2=0 then r2:=1;
        mxy1:=r2*trunc(((mxy1 + r2 )/r2));
        if conf_grafico.tipo_arquivo<10 then mny1:=r2*trunc(((mny1 - r2 )/r2))
        else
        begin
          if NivelZoom=0 then mny1:=0;
        end;
      end;


      Dados_Zoom[NivelZoom].xmin:=mnx1[ic];
      Dados_Zoom[NivelZoom].xmax:=mxx1[ic];


      for i2:=0 to mx_can[i1]-1 do
      begin
        if conf_grafico.EscalaX[1].escalaAuto {or (NivelZoom>0)} then graficos[i00+i2].Set_Limites_X(mnx1[ic],mxx1[ic])
        else graficos[i00+i2].Set_Limites_X(conf_grafico.EscalaX[1].min,conf_grafico.EscalaX[1].max);

        if conf_grafico.EscalaY[gr_atu].escalaAuto{ or (NivelZoom>0)} then graficos[i00+i2].Set_Limites_Y(mny1,mxy1)
        else graficos[i00+i2].Set_Limites_Y(conf_grafico.EscalaY[gr_atu].min,conf_grafico.EscalaY[gr_atu].max);


{        if conf_grafico.EscalaY[i00+i2].escalaAuto then graficos[i00+i2].Set_Limites_Y(mny1,mxy1)
        else graficos[i00+i2].Set_Limites_Y(conf_grafico.EscalaY[i00+i2].min,conf_grafico.EscalaY[i00+i2].max);
}

      end;
      x1:=x1+wi;
      inc(gr_atu);
    end;

    y1:=y1+hi;
    inc(i1);
  end;

  { vou plotar os dados}

  gr_xi:=graficos[1].gxi;
  gr_yi:=graficos[1].gyi;
  gr_xf:=graficos[i0-1].gxf;
  gr_yf:=graficos[i0-1].gyf;


  if opt1=0 then
  begin
    rt1.left:=0; rt1.right:=image1.Width;
    rt1.top:=0;  rt1.bottom:=image1.Height;
    image1.Canvas.FillRect(rt1);
  end;

  PrepararCoresTracos;

  poe_cabecalho_rodape( conf_grafico.tipo_grafico,
                        conf_grafico.tipo_arquivo,
                        conf_grafico.tipoHistograma,
                        conf_grafico.CorFundoExterno,
                        conf_grafico.CorTexto,
                        conf_grafico.Titulo,
                        MyMetaFile0.width,
                        MyMetaFile0.Height,
                        Aux_Meta);


  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    if (i1<=total_canais_plotar) and {Atualizar_Canal[i1] and }(ListaGraficos[i1,2]>0) then
    begin
      graficos[i1]^.plotar_Escala(aux_Meta);
      if not conf_grafico.GradeFrente then graficos[i1]^.Plotar_Grade(aux_Meta);
      graficos[i1]^.plotar_grafico(aux_Meta);

      if conf_grafico.GradeFrente then graficos[i1]^.Plotar_Grade(aux_Meta);

      if (conf_grafico.tipo_arquivo=41) and PlotarSn  then graficos[i1]^.plotar_sn(aux_Meta);

    end;
    Atualizar_Canal[i1]:=false;

  end;


  graficos[CanalAtual]^.Definir_atual(true,Aux_Meta);

  if tem_cursor_grafico then
  begin
      if (emOpt in [2,4]) then
      begin
        for i1:=1 to Total_Canais_Plotar do
          Graficos[i1].imprimir_cursor((i1=Total_Canais_Plotar),LastX,Aux_Meta);
      end;
  end;

  Aux_Meta.Free;

  case opt1 of
    0:begin
        EmOpt:=0;
        Image1.Cursor:=crDefault;

        Image1.canvas.Draw(xini,yini,MyMetafile0);

        ButtonEditar.Enabled:= not graficos[CanalAtual]^.Tempo_min_max;
        ButtonInterp.Enabled:= not graficos[CanalAtual]^.Tempo_min_max;

        ButtonClip.Enabled:=(Total_Arquivos=1);
        ButtonMostraClip.Enabled:=(Total_Arquivos=1);

        if (Total_Arquivos=1) then AtualizarRegioesClip(nClip,RegClip)
        else nClip:=0;
      end;
    1:Printer.canvas.Draw(xini,yini,MyMetafile0);
    2:;
    3:;
  end;

  Plotar_Todos_Graficos:=true;

//  tem_cursor_grafico:=false;


end;

//******************************************************************************
procedure TMDIChild.FormCreate(Sender: TObject);
var i1,i2:byte;
begin
  grafico_ok:=false;
  Global_ativado:=false;
  width:=620;
  height:=400;
  MyMetafile0 := TMetafile.Create;
  NivelZoom:=0;

  EmOpt:=0;
  PlotarSn:=false;
//  EmZoom:=false;
//  EmClip:=false;
//  EmEdit:=false;
//  ComCursor:=false;

  nClip:=0;
  for i1:=1 to 20 do
    for i2:=1 to 2 do regClip[i1,i2]:=0;


  ArqAlterado:=false;

  BtnLeft.Enabled:=false;
  BtnRigth.Enabled:=false;

  CanalAtual:=1;

  inicializar_registro_arquivos(Reg_Arquivos);

  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    new(graficos[i1]);
    fillchar(graficos[i1]^,sizeof(graficos[i1]^),0);
    graficos[i1]^.Controle_Vetor_Dados(true);
    with Reg_Arquivos[i1] do new(fHeader);
  end;

  conf_grafico:=conf_system^.grafico;

//  ButtonCalculo.Visible   := (conf_grafico.tipo_arquivo=0); // so para sinais temporais
  ButtonCalculo.Enabled   := (conf_grafico.tipo_arquivo<5); // so para sinais temporais

  ToolButton18.Visible    := (conf_grafico.tipo_arquivo<5); // so para sinais temporais
  ButtonClip.Visible      := (conf_grafico.tipo_arquivo<5); // so para sinais temporais
  ButtonMostraClip.Visible:= (conf_grafico.tipo_arquivo<5); // so para sinais temporais

  ToolButton21.Visible    := (conf_grafico.tipo_arquivo<5); // so para sinais temporais
  ButtonEditar.Visible    := (conf_grafico.tipo_arquivo<5); // so para sinais temporais
  ButtonInterp.Visible    := (conf_grafico.tipo_arquivo<5); // so para sinais temporais

  for i1:=1 to 8 do
    TToolButton(FindComponent('BtnMat'+IntToStr(i1))).visible:=(conf_grafico.tipo_arquivo=15);

  BtnMatGlobal.visible:=(conf_grafico.tipo_arquivo=15);

  BtnMaisGraficos.Visible:=        (conf_grafico.tipo_arquivo<>15);
  BtnMenosGraficos.Visible:=       (conf_grafico.tipo_arquivo<>15);
  ButtonMaisCanais.Visible:=       (conf_grafico.tipo_arquivo<>15);
  ButtonMenosCanais.Visible:=      (conf_grafico.tipo_arquivo<>15);
  ButtonDecrementaCanal.Visible:=  (conf_grafico.tipo_arquivo<>15);
  ButtonDecrementaNCanais.Visible:=(conf_grafico.tipo_arquivo<>15);
  ButtonIncrementaNCanais.Visible:=(conf_grafico.tipo_arquivo<>15);
  ButtonIncrementaCanal.Visible:=  (conf_grafico.tipo_arquivo<>15);
  ButtonGlobal.Visible:=           (conf_grafico.tipo_arquivo<>15);
  BtnLeft.Visible:=                (conf_grafico.tipo_arquivo<>15);
  BtnRigth.visible:=               (conf_grafico.tipo_arquivo<>15);


  case conf_grafico.tipo_arquivo of
    15:begin
        Total_Arquivos:=     Configurar_Grafico_FTrans.total_arquivos;
        Total_Canais:=       Configurar_Grafico_FTrans.Total_Canais;
        Total_Canais_Plotar:=Configurar_Grafico_FTrans.Total_Canais_Plotar;

        ListaArquivos:=Configurar_Grafico_FTrans.arr_arquivos;
        ListaCanais:=  Configurar_Grafico_FTrans.arr_canais;
        ListaGraficos:=Configurar_Grafico_FTrans.Canais_Plotar;

      end;
    else
    begin
      Total_Arquivos:=     Configurar_Grafico.total_arquivos;
      Total_Canais:=       Configurar_Grafico.Total_Canais;
      Total_Canais_Plotar:=Configurar_Grafico.Total_Canais_Plotar;

      ListaArquivos:=Configurar_Grafico.arr_arquivos;
      ListaCanais:=  Configurar_Grafico.arr_canais;
      ListaGraficos:=Configurar_Grafico.Canais_Plotar;
    end;
  end;

  case conf_grafico.tipo_arquivo of
    20,30,31,32,33,40,41:
       begin
         ButtonCalculo.Visible:=false;
         ButtonClip.Visible:=false;
         ButtonMostraClip.Visible:=false;
         if conf_grafico.tipo_arquivo=20 then BtnTipoEscalas.Hint:='Alterar Número de Bandas e Tipo de Histograma'
         else BtnTipoEscalas.Hint:='Alterar Tipo de Traçado';
       end;
  end;

  reg_fat2Mat_head^.tipo_analise:=1;
  reg_Fat2MAt_head^.metodo:=1;

  BtnSn1.Visible:= (conf_grafico.tipo_arquivo=41) and (Com_Fat2Mat);         BtnSn1.Down:=false;
  Tipo_Analise.Visible:= (conf_grafico.tipo_arquivo=41) and (Com_Fat2Mat);   Tipo_Analise.Enabled:=false;
  Metodo_Ativo.Visible:= (conf_grafico.tipo_arquivo=41) and (Com_Fat2Mat);   Metodo_Ativo.Enabled:= (reg_fat2Mat_head^.tipo_analise=1) and (Tipo_Analise.Enabled);
;


//  PanelRegiao1.Visible:=false;
  Panel2.Visible:=false;
//  Panel3.Visible:=false;
  Panel4.Visible:=false;
  Panel4.Top:=5;

  ButtonSobrepor.Down:=conf_grafico.sobrepoe_graficos;
  ButtonSeparar.Down:=not conf_grafico.sobrepoe_graficos;




  if Total_Canais_Plotar=0 then
  begin
    mensagem_erro(998,'Nenhum Canal foi selecionado.','');
    exit;  { nenhum arquivo selecionado }
  end;


  for i1:=1 to MAX_CANAIS_DISPLAY do Atualizar_Header[i1]:=true;

{  Pontos_Grafico:=panel1.width;}
  if Preparar_Headers then
  begin
    PrepararEscalas;
    Limites_Maximos_X(true);
    if Preparar_Dados(false) then  plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
  end;

  grafico_ok:=true;
end;

//******************************************************************************
procedure TMDIChild.Liberar_Zoom;
var i0,i1:integer;
begin
  // liberar a memoria alocada no Zoom
  for i0:= 0 to NivelZoom-1 do
  begin
    for i1:=1 to Total_Canais_plotar do
    begin
      with dados_Zoom[i0].graf[i1] do
      begin
        if data_ok then
        begin
          dispose(vet0);
          dispose(vet1);
        end;
      end;
    end;
  end;

end;

//******************************************************************************
procedure TMDIChild.FormClose(Sender: TObject; var Action: TCloseAction);
var i0,i1:byte;
begin

  MyMetafile0.Free;

  Liberar_Zoom;

  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    graficos[i1]^.Controle_Vetor_Dados(false);
    dispose(graficos[i1]);
    dispose(Reg_Arquivos[i1].fHeader);
  end;

  Action := caFree;
end;

//******************************************************************************
procedure TMDIChild.FormResize(Sender: TObject);
begin

  if width<540 then width:=540;
  if height<350 then height:=350;

  if grafico_ok then
  begin
{    for i1:=1 to Total_Canais_plotar do Atualizar_Canal[i1]:=true;      { devo atualizar o display }

    timer1.Enabled:=false;
    timer1.Interval:=50;
    timer1.Enabled:=true;
  end;
end;

//******************************************************************************
// 1- EmZoom; 2:ComCursor; 3-EmClip; 4-EmEdit; 5-interpolar
procedure TMDIChild.HabilitaDesabilitaCursor(cursor0:boolean);
var i1:integer;
    com_c0:boolean;
begin
  pt_ini_ok:=false;
  case EmOpt of
    0:Image1.Cursor:=crDefault;
    1,
    3:begin
        gr_pt_ini:=0;
        Image1.Cursor:=crCross;
      end;
    2,4,5:Image1.Cursor:=CrNone;
  end;

  if cursor0 then
  begin
    com_c0:=true;
    for i1:=1 to Total_Canais_Plotar do
      if Graficos[i1].poe_cursor((EmOpt=0),(i1=Total_Canais_Plotar),LastX,image1) then com_c0:=false;

    lastX:=0;
    LastY:=0;
  end;

  ButtonZoomIn.Down:= (EmOpt=1);             ButtonZoomIn.Marked:=(EmOpt=1);
  ButtonPosicaoCursor.Down:= (EmOpt=2);      ButtonPosicaoCursor.Marked:= (EmOpt=2);
  ButtonClip.Down:= (EmOpt=3);               ButtonClip.Marked:= (EmOpt=3);
  ButtonEditar.Down:= (EmOpt=4);             ButtonEditar.Marked:= (EmOpt=4);
  ButtonInterp.Down:= (EmOpt=5);             ButtonInterp.Marked:= (EmOpt=5);

end;

//******************************************************************************
procedure TMDIChild.Limpar_Cursores_Grafico;
var l1:integer;
begin
  l1:=EmOpt;
  EmOpt:=0;
  HabilitaDesabilitaCursor((l1=2));

  Graficos[Total_Canais_Plotar].limpa_marca_dx(image1);

end;

//******************************************************************************
procedure TMDIChild.ButtonSobreporClick(Sender: TObject);
begin

  if conf_grafico.sobrepoe_graficos then exit;

  conf_grafico.sobrepoe_graficos:=true;

  Limpar_cursores_Grafico;

  AcertarCanaisSobrepostos;
  conf_grafico.sobrepoe_graficos:=true;

  PrepararEscalas;
  Plotar_Todos_Graficos(0,0,0,panel1.Width,panel1.Height);
end;

//******************************************************************************
procedure TMDIChild.ButtonSepararClick(Sender: TObject);
begin
  if not conf_grafico.sobrepoe_graficos then exit;

  conf_grafico.sobrepoe_graficos:=false;
  Limpar_cursores_Grafico;

  AcertarCanaisSeparados;
  conf_grafico.sobrepoe_graficos:=false;

  PrepararEscalas;

  Plotar_Todos_Graficos(0,0,0,panel1.Width,panel1.Height);
end;

//******************************************************************************
procedure TMDIChild.ZoomXY(Sender:TObject);
begin
  ButtonZoomXY.Down:= true;
  ButtonZoomX .Down:= false;
  ButtonSobrepor.Enabled:=false;
  ButtonSeparar.Enabled:=false;
end;

//******************************************************************************
procedure TMDIChild.ZoomX(Sender:TObject);
begin
  ButtonZoomXY.Down:= false;
  ButtonZoomX .Down:= true;
  ButtonSobrepor.Enabled:=true;
  ButtonSeparar.Enabled:=true;
end;

//******************************************************************************
procedure TMDIChild.ButtonConfigurarGraficoClick(Sender: TObject);
var i1,lastl:integer;
begin
  case conf_grafico.tipo_arquivo of
    15:begin
        Configurar_Grafico_FTrans.Total_Arquivos:=     Total_Arquivos;
        Configurar_Grafico_FTrans.Total_Canais  :=     Total_Canais;
        Configurar_Grafico_FTrans.Total_Canais_Plotar:=Total_Canais_Plotar;

        Configurar_Grafico_FTrans.arr_arquivos:=ListaArquivos;
        Configurar_Grafico_FTrans.arr_canais:=ListaCanais;
        Configurar_Grafico_FTrans.Canais_Plotar:=ListaGraficos;

        if Configurar_grafico_FTrans.executar(false,conf_grafico) then
        begin
          if Configurar_Grafico.Total_Canais_Plotar=0 then
          begin
            mensagem_erro(998,'Nenhum Canal foi selecionado.','');
            exit;  { nenhum arquivo selecionado }
          end;

          Total_Arquivos:=     Configurar_Grafico_FTrans.total_arquivos;
          Total_Canais:=       Configurar_Grafico_FTrans.Total_Canais;
          Total_Canais_Plotar:=Configurar_Grafico_FTrans.Total_Canais_Plotar;

          ListaArquivos:=Configurar_Grafico_FTrans.arr_arquivos;
          ListaCanais:=  Configurar_Grafico_FTrans.arr_canais;
          ListaGraficos:=Configurar_Grafico_FTrans.Canais_Plotar;

          conf_system^.grafico:=conf_grafico; //colocado em 17/08/2005
          for i1:=1 to Total_Canais_Plotar do
          begin
            Atualizar_Header[i1]:=true;
            Atualizar_Canal[i1]:=true;
          end;
          if Preparar_Headers then
          begin
            PrepararEscalas;
            Limites_Maximos_X(false);
            if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
          end;
        end;
      end;
    else
    begin
      Configurar_Grafico.Total_Arquivos:=     Total_Arquivos;
      Configurar_Grafico.Total_Canais  :=     Total_Canais;
      Configurar_Grafico.Total_Canais_Plotar:=Total_Canais_Plotar;

      Configurar_Grafico.arr_arquivos:=ListaArquivos;
      Configurar_Grafico.arr_canais:=ListaCanais;
      Configurar_Grafico.Canais_Plotar:=ListaGraficos;

      Configurar_Grafico.grafico:=conf_grafico;

      Configurar_Grafico.primeira_vez:=false;
      Configurar_Grafico.Atualizar_BtnIncluir;

      Configurar_Grafico.ShowModal;
      if Configurar_Grafico.ModalResult=mrOK then
      begin

        if Configurar_Grafico.Total_Canais_Plotar=0 then
        begin
          mensagem_erro(998,'Nenhum Canal foi selecionado.','');
          exit;  { nenhum arquivo selecionado }
        end;

        Total_Arquivos:=     Configurar_Grafico.total_arquivos;
        Total_Canais:=       Configurar_Grafico.Total_Canais;
        Total_Canais_Plotar:=Configurar_Grafico.Total_Canais_Plotar;

        ListaArquivos:=Configurar_Grafico.arr_arquivos;
        ListaCanais:=  Configurar_Grafico.arr_canais;
        ListaGraficos:=Configurar_Grafico.Canais_Plotar;

        conf_grafico:=Configurar_Grafico.grafico;
        conf_system^.grafico:=conf_grafico; //colocado em 17/08/2005
        conf_grafico.linhas:=1;
        lastl:=1;
        for i1:=1 to Total_Canais_Plotar do
        begin
          Atualizar_Header[i1]:=true;
          Atualizar_Canal[i1]:=true;
          if listaGraficos[i1,1]<>lastl then
          begin
            lastl:=listaGraficos[i1,1];
            inc(conf_grafico.linhas);
          end;
        end;

        if Preparar_Headers then
        begin
          PrepararEscalas;
          Limites_Maximos_X(false);
          if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
        end;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TMDIChild.ButtonGradeClick(Sender: TObject);
var i1:integer;
begin
  with config_grade do
  begin
    Mostra_Grade.ItemIndex:=conf_grafico.MostraGrade;
    SelTracado.ItemIndex:=conf_grafico.TipoLinhaGrade;
    MostraCor.Color:=conf_grafico.CorGrade;
    GradeSobreGrafico.checked:=conf_grafico.GradeFrente;

    ShowModal;
    if modalResult=mrOk then
    begin
      conf_grafico.MostraGrade:=Mostra_Grade.ItemIndex;
      conf_grafico.TipoLinhaGrade:=SelTracado.ItemIndex;
      conf_grafico.CorGrade:=MostraCor.Color;
      conf_grafico.GradeFrente:=GradeSobreGrafico.checked;

      for i1:=1 to Total_Canais_Plotar do Atualizar_Canal[i1]:=true;
      PrepararEscalas;
      plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

    end;

  end;
end;

//******************************************************************************
procedure TMDIChild.ButtonGlobalClick(Sender: TObject);
begin
  global_ativado:=not global_ativado;
  if (conf_grafico.tipo_arquivo=15) then ButtonGlobal.Down:=Global_ativado
  else BtnMatGlobal.Down:=Global_ativado;
end;

//******************************************************************************
Procedure TMDIChild.MudarCanalAtual(novo:integer);
var Aux_meta:TMetafileCanvas;
begin
  if novo=CanalAtual then exit;

  SalvarPontosAlterados;

  Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;
  graficos[CanalAtual]^.Definir_atual(false,Aux_Meta);

  CanalAtual:=Novo;
  graficos[CanalAtual]^.Definir_atual(true,Aux_Meta);
  Aux_Meta.Free;
  Image1.Canvas.Draw(0,0,MyMetafile0);

end;

//******************************************************************************
procedure TMDIChild.FormKeyPress(Sender: TObject; var Key: Char);
var i1:integer;
begin
  i1:=0;
  case key of
    '+' :i1:=1;
    '-' :i1:=-1;
  end;
  if (i1<>0) then
  begin
    repeat
      i1:=CanalAtual+i1;
      if i1>MAX_CANAIS_DISPLAY then i1:=1;
      if i1<1 then i1:=MAX_CANAIS_DISPLAY;
    until (ListaGraficos[i1,2]>0);
    MudarCanalAtual(i1);
  end;
end;

//******************************************************************************
procedure TMDIChild.AlterarSequenciaCanais(Sender:TObject);
var
  i1,i2,inc1,ini1,fin1:integer;
  Atualizar_Janela:boolean;
  Aux_meta:TMetafileCanvas;

begin
  Limpar_cursores_Grafico;


  case (Sender as TToolButton).Tag of
    0:inc1:=-1;
    1:inc1:=-Total_Canais_Plotar;
    2:inc1:=Total_Canais_Plotar;
    3:inc1:=1;
  end;

  Atualizar_Janela:=false;

  if Global_Ativado then
  begin
    ini1:=1;
    fin1:=MAX_CANAIS_DISPLAY;
  end
  else
  begin
    ini1:=CanalAtual;
    fin1:=CanalAtual;
  end;

  for i1:=ini1 to fin1 do
  begin
    i2:=ListaGraficos[i1,2];
    if (i2>0) and (ListaGraficos[i1,2]>0) then
    begin
      i2:=i2+inc1;
      if (i2>0) and (i2<=Total_Canais)then
      begin
        if ListaCanais[ListaGraficos[i1,2],1]<>ListaCanais[i2,1] then Atualizar_Header[i1]:=true
        else Atualizar_Canal[i1]:=true;
        ListaGraficos[i1,2]:=i2;
        Atualizar_Janela:=true;
      end;
    end;
  end;

  if atualizar_janela then
  begin
    Timer1.Enabled:=false;

    if Preparar_Headers then
    begin
      PrepararEscalas;

      Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;

      for i1:=1 to Total_Canais_Plotar do
        if Atualizar_Canal[i1] then
          graficos[i1]^.Colocar_Canal(Aux_Meta);

      Aux_Meta.Free;
      Image1.Canvas.Draw(0,0,MyMetafile0);

      Timer1.Interval:=2000;
      Timer1.Enabled:=true;
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.Timer1Timer(Sender: TObject);

begin
  Timer1.Enabled:=false;
  Timer1.Interval:=1000;

  PrepararEscalas;
  if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

end;

//**************************************************************************************************
procedure TMDIChild.Atualizar_Zoom_in(Sender: TObject);
var i1:integer;
begin
  Timer1.Enabled:=false;

  for i1:=1 to Total_Canais_Plotar do
  begin
    if graficos[i1].pt_unitario then
    begin
      graficos[i1]^.Set_Limites_X(Dados_Zoom[NivelZoom].xmin,Dados_Zoom[NivelZoom].xmax);
    end
    else Atualizar_canal[i1]:=true;
  end;
  PrepararEscalas;
  if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

end;

//**************************************************************************************************
procedure TMDIChild.Image1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var i1,i2:integer;
    pt1:tPoint;
begin
  if (button=mbLeft) then
  begin
    case EmOpt of
      1,3:
      begin
        i2:=1;
        for i1:=1 to Total_Canais_Plotar do
        begin
          i2:=graficos[i1]^.posicao_no_grafico(true,x,y);
          if i2=1 then break;
        end;

        if i2=1 then
        begin
          gr_pt_ini:=i1;
          last_rect.Left:=X;
          last_rect.Top:=Y;
          last_rect.Right:=X;
          last_rect.Bottom:=Y;
          pt_ini_ok:=true;

          x_ini:=x;
          y_ini:=y;

        end;
      end;
      2:begin
          if (conf_grafico.tipo_arquivo in [0..9]) then
          begin
            Graficos[Total_Canais_Plotar].poe_marca_dx(x,image1);


          end
          else Limpar_Cursores_Grafico;
        end;
      4:begin
          EmOpt:=14;
          LastX:=X;
          LastY:=Y;
          ArqAlterado:=false;
        end;
      14:begin
           plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
           emOpt:=4;
           HabilitaDesabilitaCursor(false);
           ArqAlterado:=true;
         end;
      else
      begin
        for i1:=1 to Total_Canais_Plotar do
        begin
          i2:=graficos[i1]^.posicao_no_grafico(false,x,y);
          if i2>0 then
          begin
            if i2=3 then { escala Y }
            begin
            end
            else
            begin
              MudarCanalAtual(i1);
              break;
            end;
          end;
        end;
      end;
    end;
  end
  else
  begin
    if (button=mbRight) then
    begin
      pt1.X:=x;  pt1.Y:=y;
      pt1:=image1.ClientToScreen(pt1);

      case emOpt of
        1,3:begin
              if pt_ini_ok then image1.canvas.DrawFocusRect(last_rect);
              Limpar_Cursores_Grafico;
            end;
        2:PopupMenu2.Popup(pt1.x, pt1.y);
        4:PosicaoCursor(Sender);
        14:emOpt:=4;
        else
        begin
          if ToolBar1.Visible then PosicaodaBarra.Caption:='Esconder &Barra de Botões'
          else PosicaodaBarra.Caption:='Mostar &Barra de Botões';
          PopupMenu1.Popup(pt1.x,pt1.y);
        end;
      end;
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.Image1MouseUp(Sender: TObject; Button: TMouseButton;  Shift: TShiftState; X, Y: Integer);
var i1,i2,n1:integer;
    bool1:boolean;
    rx1,ry1,rx2,ry2:single;

begin
  if pt_ini_ok then
  begin
    image1.canvas.DrawFocusRect(last_rect);

    graficos[gr_pt_ini].valores_reais(last_rect.Left,last_rect.Top,rx1,ry1);
    graficos[gr_pt_ini].valores_reais(last_rect.Right,last_rect.Bottom,rx2,ry2);

    case emOpt of
      1:begin
          EmOpt:=0;
          HabilitaDesabilitaCursor(false);

          if (abs(rx2-rx1)<1e-6) or (abs(ry2-ry1)<1e-6) then mensagem_erro(1300,'Limites de Zoom Invalidos','')
          else
          begin
            dados_Zoom[NivelZoom].TotCan:=Total_Canais_Plotar;

            for i1:=1 to Total_Canais_Plotar do
            begin
              if NivelZoom>0 then bool1:=dados_zoom[NivelZoom-1].graf[i1].com_min_max
              else bool1:=true;

              with dados_Zoom[NivelZoom].graf[i1] do
              begin
                Canal:=ListaGraficos[i1,2];
                if bool1 then
                begin
                  new(vet0);
                  new(vet1);
                end;
                data_ok:=bool1;

                graficos[i1].get_dados_zoom ( bool1,ValX_Ini,deltx,deltx,miny,maxy,Total_Pt,band_ini,band_fin,com_min_max,vet0,vet1);

                com_min_max:= not graficos[i1].pt_unitario;
              end;
            end;

            inc(NivelZoom);
            Dados_Zoom[NivelZoom].xmin:=rx1;      Dados_Zoom[NivelZoom].xmax:=rx2;

            atualizar_zoom_in(Sender);

            BtnLeft. Enabled:= (NivelZoom>0);     BtnRigth.Enabled:= (NivelZoom>0);

          end;
          ButtonCancelarZoom.Enabled:= (NivelZoom>0);
          ButtonZoomOut.Enabled:=(NivelZoom>0);
          ButtonZoomIn.Enabled:=(NivelZoom<9);
        end;
      3:begin
          HabilitaDesabilitaCursor(false); //Zoom(Sender);

          if nClip=20 then mensagem_erro(6010,'Limite máximo de 20 regiões de clip alcançado.','')
          else
          begin
            if (abs(rx2-rx1)<1e-6) then mensagem_erro(1300,'Limites de Clip Invalidos','')
            else
            begin
              AtualizarRegioesClip(nClip,RegClip);  // limpo as atuais

              n1:=0;
              if (nClip>0) and (rx1<=RegClip[1,1]) then n1:=1;

              if n1=0 then
              begin
                for i1:=1 to nClip-1 do  // procuro bandas para manter em ordem
                begin
                  if (rx1>=regClip[i1,1]) and (rx1<=regClip[i1+1,1]) then  // achei ponto de inserção
                  begin
                    n1:=i1+1;
                    break;
                  end;
                end;
              end;

              if n1=0 then n1:=nClip+1
              else
              begin
                for i1:=NClip downto n1 do regClip[i1+1]:=regClip[i1];
              end;

              inc(nClip);
              regClip[n1,1]:= rx1;
              regClip[n1,2]:= rx2;

              // vou eliminar bandas sobrepostas

              i1:=1;
              while (i1<nClip) do
              begin
                if (regClip[i1,2]>=regClip[i1+1,1]) then
                begin
                  if (regClip[i1,2]<regClip[i1+1,2]) then regClip[i1,2]:=regClip[i1+1,2];

                  for i2:=i1+1 to NClip do regClip[i2]:=regClip[i2+1];
                  dec(nClip);
                  i1:=1;
                end
                else inc(i1);
              end;

              AtualizarRegioesClip(nClip,RegClip);  // redesenho as regioes selecionadas
            end;
          end;
        end;
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.ImageMouseMove(Sender: TObject; Shift: TShiftState; X,  Y: Integer);
var i1:integer;
begin
  if pt_ini_ok then
  begin

    if x<gr_xi then x:=gr_xi;
    if x>gr_xf then x:=gr_xf;
    if y<gr_yi then y:=gr_yi;
    if y>gr_yf then y:=gr_yf;

    image1.canvas.DrawFocusRect(last_rect);

    if x<x_ini then begin last_rect.Left:=x;      last_rect.Right:=x_ini; end
    else            begin last_rect.Left:=x_ini;  last_rect.Right:=x;     end;

    if y<y_ini then begin Last_rect.Top:=y;       Last_rect.Bottom:=y_ini;end
    else            begin last_rect.Top:=y_ini;   last_rect.Bottom:=y;    end;

    image1.canvas.DrawFocusRect(last_rect);
  end
  else
  begin
    if (emOpt=14) then
    begin
      if (LastY<>Y) then
      begin
        x:=LastX;

        if tem_cursor_grafico then
          Graficos[CanalAtual].poe_cursor(true,(i1=Total_Canais_Plotar),LastX,image1);

        Graficos[CanalAtual].Alterar_Valor_xy(x, y);
        Graficos[CanalAtual].poe_cursor(false,(i1=Total_Canais_Plotar),X,image1);

        tem_cursor_grafico:=true;
        lasty:=y;
      end;
    end
    else
    begin
      if ((emOpt in [2,4]) and (LastX<>X)) then
      begin
        for i1:=1 to Total_Canais_Plotar do
        begin
          if tem_cursor_grafico then
            Graficos[i1].poe_cursor(true,(i1=Total_Canais_Plotar),LastX,image1);

          Graficos[i1].poe_cursor(false,(i1=Total_Canais_Plotar),X,image1);
        end;
        tem_cursor_grafico:=true;
        lastx:=x;
      end;
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.Retornar_Zoom(opt1:integer);
var  i1:integer;

begin
  if NivelZoom=0 then exit;

  Limpar_cursores_Grafico;

  SalvarPontosAlterados;

  if opt1=0 then dec(NivelZoom)
  else
  begin
    NivelZoom:=0;
    Liberar_Zoom;
  end;

  for i1:=1 to Total_Canais_plotar do
  begin
    if i1<= dados_Zoom[NivelZoom].totcan then
    begin
      with dados_Zoom[NivelZoom].graf[i1] do
      begin
        if (Canal=ListaGraficos[i1,2]) then
        begin
          graficos[i1].set_dados_zoom (data_ok,ValX_Ini,deltx,dados_Zoom[NivelZoom].xmin,dados_Zoom[NivelZoom].xmax,miny,maxy,
                                       Total_Pt,band_ini,band_fin,com_min_max,vet0,vet1);

        end
        else atualizar_header[i1]:=true;
        if data_ok then
        begin
          dispose(vet0);
          dispose(vet1);
        end;
      end;
    end
    else atualizar_canal[i1]:=true;
  end;

  Preparar_headers;
  PrepararEscalas;
  if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

  ButtonCancelarZoom.Enabled:=(NivelZoom>0);
  ButtonZoomOut.Enabled:=(NivelZoom>0);

  BtnLeft. Enabled:= (NivelZoom>0);
  BtnRigth.Enabled:= (NivelZoom>0);
end;

//**************************************************************************************************
procedure TMDIChild.ZoomOutClick(Sender: TObject);
begin
  Retornar_Zoom((Sender as TToolButton).tag);
end;

//**************************************************************************************************
procedure TMDIChild.MenosZoom1Click(Sender: TObject);
begin
  Retornar_Zoom((Sender as TMenuItem).tag);
end;



//**************************************************************************************************
procedure TMDIChild.AcertarCanaisSobrepostos;
var i1:integer;
begin
  Ultima_Selecao:=ListaGraficos;
  Ultima_Selecao_Ok:=true;
  Ultima_Canais_Plotar:=Total_Canais_Plotar;

  sv_linhas:=conf_grafico.linhas;
  sv_colunas:=conf_grafico.colunas;

  conf_grafico.linhas:=1;
  conf_grafico.colunas:=1;

  for i1:=1 to MAX_CANAIS_DISPLAY do
    if (ListaGraficos[i1,2]>0) then
    begin
      ListaGraficos[i1,1]:=1;
      atualizar_canal[i1]:=true;
    end;
end;

//**************************************************************************************************
procedure TMDIChild.AcertarCanaisSeparados;
var i1:integer;
begin


  if (Ultima_Selecao_Ok) then
  begin
    ListaGraficos:=Ultima_Selecao;
    Total_Canais_Plotar:=Ultima_Canais_Plotar;
    Ultima_Selecao_ok:=false;

    conf_grafico.linhas:=sv_linhas;
    conf_grafico.colunas:=sv_colunas;

  end
  else
  begin
    for i1:=1 to Total_Canais_Plotar do ListaGraficos[i1,1]:=i1;
    conf_grafico.colunas:=1;
  end;

  if conf_grafico.colunas=1 then conf_grafico.linhas:=1;

  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    if (ListaGraficos[i1,2]>0) then
    begin
      atualizar_canal[i1]:=true;
      if (i1>1) then
        if (ListaGraficos[i1,1]<>ListaGraficos[i1-1,1]) and (conf_grafico.colunas=1) then inc(conf_grafico.linhas);
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.ButtonAlteraCanaisClick(Sender: TObject);
var i1,i2,gr1,N_atual:integer;

begin
  Limpar_cursores_Grafico;

  i1:=(Sender as TToolButton).tag;

  if i1=0 then
  begin
    if Total_Canais_Plotar>=MAX_CANAIS_DISPLAY then exit;

    SelecionarCanalLista.ListaCanais.Items.Clear;
    for i1:=1 to Total_Canais do
      SelecionarCanalLista.ListaCanais.Items.Add(Configurar_Grafico.ListaCanais.Items[i1-1]);

    i2:= SelecionarCanalLista.executar;
    if i2>0 then
    begin
      inc(Total_Canais_Plotar);

      for i1:=Total_Canais_Plotar downto CanalAtual+2 do
      begin
        ListaGraficos[i1]:=ListaGraficos[i1-1];
        Atualizar_Header[i1]:=true;
      end;

      ListaGraficos[CanalAtual+1,1]:= ListaGraficos[CanalAtual,1];
      ListaGraficos[CanalAtual+1,2]:=i2;

      Atualizar_Header[CAnalAtual+1]:=true;
    end;
  end
  else
  begin
    if Total_Canais_Plotar=1 then exit;

    i2:=0;
    for i1:=1 to Total_Canais_Plotar do
      if ListaGraficos[i1,1]=ListaGraficos[CanalAtual,1] then inc(i2);

    if i2>1 then
    begin
      N_atual:=CanalAtual;
      gr1:= ListaGraficos[CanalAtual,1];
      for i1:=CanalAtual to Total_Canais_Plotar-1 do
      begin
        ListaGraficos[i1]:=ListaGraficos[i1+1];
        Atualizar_Header[i1]:=true;
      end;

      if (ListaGraficos[CanalAtual,1]<>gr1) and (CanalAtual>1) then dec(N_Atual);
      ListaGraficos[Total_Canais_Plotar,1]:=0;
      ListaGraficos[Total_Canais_Plotar,2]:=0;
      dec(Total_Canais_Plotar);
      if N_Atual>Total_Canais_Plotar then N_Atual:=Total_Canais_Plotar;
      Ultima_Selecao_ok:=false;

      MudarCanalAtual(N_Atual);

    end;
  end;

  if Preparar_Headers then
  begin
    Timer1.Enabled:=false;
    Timer1.Interval:=400;
    Timer1.Enabled:=true;
  end;
end;


{******************************************************************************}
{******************************************************************************}
{                  rotinas dos menu de calculo                                 }
{******************************************************************************}
{******************************************************************************}

procedure TMDIChild.ButtonCalculoClick(Sender: TObject);
begin
  Panel2.visible:=true;
  ToolBar1.Enabled:=false;
  Sel_Calculo.SetFocus;
end;

//**************************************************************************************************
procedure TMDIChild.CalculoClick(Sender: TObject);
const opt_calculo:array[0..6] of byte=(1,10,20,21,22,30,23);
var n1,n2,i1,i2,tot1:integer;
    arr1: byte_arr128;
begin
  if (Sender as TBitBtn).tag=0 then  { OK }
  begin
    MeuFileName:= graficos[1].NomeArquivo;
    n1:=round(graficos[1].minX / graficos[1].deltaT);
    n2:=round(graficos[1].maxX / graficos[1].deltaT);

    for i1:=1 to 128 do arr1[i1]:=0;
    tot1:=0;
    for i1:=1 to Total_Canais_Plotar do
    begin
      if ListaCanais[ListaGraficos[CanalAtual,2],1]=ListaCanais[ListaGraficos[i1,2],1] then
      begin
        i2:= ListaCanais[ListaGraficos[i1,2],2];
        if i2>0 then
        begin
          inc(tot1);
          arr1[tot1]:=i2;
        end;
      end;
    end;
    ThreadControle.Executar_Calculo(opt_calculo[Sel_Calculo.ItemIndex]+100 , n1,n2,tot1,arr1);
  end;
  Panel2.visible:=false;
  ToolBar1.Enabled:=true;

end;

{******************************************************************************}
{******************************************************************************}
{                  rotinas do zoom                                             }
{******************************************************************************}
{******************************************************************************}

//**************************************************************************************************
procedure TMDIChild.ZoomInClick(Sender: TObject);
var n1:integer;
begin
  if (NivelZoom<MAX_NIVEL_ZOOM) then
  begin
    n1:=emOpt; //not EmZoom;
    Limpar_cursores_Grafico;

    if n1<>1 then EmOpt:=1;      // n1=1 - estava em zoom e saí
    HabilitaDesabilitaCursor(false);
  end;
end;

//**************************************************************************************************
procedure TMDIChild.ButtonEditarClick(Sender: TObject);
var n1:integer;
begin
  n1:=emOpt;
  Limpar_cursores_Grafico;

  if n1<>4 then EmOpt:=4;
  HabilitaDesabilitaCursor(true);

end;

//**************************************************************************************************
procedure TMDIChild.PosicaoCursor(Sender: TObject);
var n1:integer;
begin
  n1:=emOpt;
  Limpar_cursores_Grafico;

  if n1<>2 then EmOpt:=2;
  HabilitaDesabilitaCursor(true);

//  PopupMenu1.AutoPopup:=(emOpt<>2);
end;

//**************************************************************************************************
procedure TMDIChild.ButtonClipClick(Sender: TObject);
var n1:integer;
begin
  n1:=emOpt;
  Limpar_cursores_Grafico;

  if n1<>3 then EmOpt:=3;
  HabilitaDesabilitaCursor(false);
end;

//**************************************************************************************************
function TmdiChild.ler_grafico(Sender: TObject; MetaF:TMetaFile; w1,h1: integer ):boolean;
var pt1:TPoint;

begin
  Ler_Grafico:=false;
  pt1.x:=w1;
  pt1.y:=h1;

  if w1>5000 then font_printer_size:=60
  else if w1>4000 then font_printer_size:=48
  else if w1>3000 then font_printer_size:=36
  else if w1>2000 then font_printer_size:=24
  else if w1>1000 then font_printer_size:=18
  else font_printer_size:=12;


  plotar_todos_graficos(4,0,0,w1,h1);

  metaf.Assign(MyMetafile0);
  Ler_Grafico:=true;
end;

//**************************************************************************************************
function TmdiChild.Copiar_grafico(Sender: TObject; w1,h1:integer):boolean;
var pt1:TPoint;

begin
  pt1.x:=w1;
  pt1.y:=h1;

  plotar_todos_graficos(2,0,0,w1,h1);

  clipboard.clear;
  clipboard.assign(MyMetafile0);
  copiar_grafico:=true;

end;

//**************************************************************************************************
procedure TMDIChild.ButtonPrintClick(Sender: TObject);
var x1,y1,ftx,fty:integer;

begin
  Printer.Orientation := poLandscape;

  if PrintDialog1.Execute then
  begin
    with Printer do
    begin
      ftx:=GetDeviceCaps(Printer.Handle,LOGPIXELSX);
      fty:=GetDeviceCaps(Printer.Handle,LOGPIXELSY);

      if Printer.Orientation = poPortrait then
      begin
         x1:=round(3*ftx/2);
         y1:=fty;
      end
      else
      begin
        x1:=ftx;
        y1:=round(3*fty/2);
      end;


      BeginDoc;


        plotar_todos_graficos(1,x1,y1,PageWidth-x1-ftx,PageHeight-y1-fty);

      EndDoc;
    end;
{    plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);}
  end;
end;

//**************************************************************************************************
procedure TMDIChild.ButtonCoresGraficosClick(Sender: TObject);
var i1:integer;
begin
  with CoresTracados do
  begin
    CorFundo:=conf_grafico.CorFundoGrafico;
    CorEscalas:=conf_grafico.CorTexto;
    CorFEscalas:=conf_grafico.CorFundoExterno;
    for i1:=1 to MAX_CANAIS_DISPLAY do
    begin
      CorCurva[i1]:=conf_grafico.grafico_sel[i1].CorGrafico;
      Estilo[i1]:=conf_grafico.grafico_sel[i1].TipoGrafico;
//      Espes[i1]:=conf_grafico.grafico_sel[i1].TipoLinha;
    end;

    ShowModal;

    if modalREsult=mrOk then
    begin
      conf_grafico.CorFundoGrafico:=CorFundo;
      conf_grafico.CorTexto := CorEscalas;
      conf_grafico.CorFundoExterno := CorFEscalas;

      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        conf_grafico.grafico_sel[i1].CorGrafico:=CorCurva[i1];
        conf_grafico.grafico_sel[i1].TipoGrafico:=Estilo[i1];
//        conf_grafico.grafico_sel[i1].TipoLinha:=Espes[i1];
      end;
      plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

      conf_system^.grafico:=conf_grafico;   // colocado em 17/8/2005
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.BtnTipoEscalasClick(Sender: TObject);
var i1:integer;
begin
  case conf_grafico.tipo_arquivo of
     20:begin
          with ConfigurarEscalasHistogramas do
          begin
            TotalBandas.Value:=conf_grafico.NBandasHistogramas;
            TipoHisto.ItemIndex:=conf_grafico.TipoHistograma-1;
            TipoTracado1.ItemIndex:=conf_grafico.TipoTracado-2;
            ShowModal;
            if ModalResult=mrOk then
            begin
              conf_grafico.NBandasHistogramas:=TotalBandas.Value;
              conf_grafico.TipoHistograma:=TipoHisto.ItemIndex+1;
              conf_grafico.TipoTracado:=TipoTracado1.ItemIndex+2;


              for i1:=1 to Total_Canais_Plotar do Atualizar_Canal[i1]:=true;

              prepararEscalas;

              for i1:=1 to Total_Canais_Plotar do graficos[i1].Preparar_Escalas;

              preparar_Dados(false);
              plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);



            end;
          end;
        end;  
     30,31,32,33:begin
          Panel4.visible:=true;
          ToolBar1.Enabled:=false;
          if conf_grafico.TipoTracado=0 then inc(conf_grafico.TipoTracado);
          Tipo_Tracado.ItemIndex:=conf_grafico.TipoTracado-1;
//          Tipo_Tracado.SetFocus;
        end;  
     else
     begin
       if TipoEscalas.executar(CanalAtual,conf_grafico) then
       begin
         if conf_grafico.tipo_grafico=2 then
           conf_grafico.EscalaY[CanalAtual].TipoEscala:=0;

         for i1:=1 to Total_Canais_Plotar do
         begin
           conf_grafico.EscalaY[i1]:=conf_grafico.EscalaY [CanalAtual];
           Atualizar_Canal[i1]:=true;
         end;
         prepararEscalas;

         for i1:=1 to Total_Canais_Plotar do
         begin
           graficos[i1].reescalar_Eixos;
           graficos[i1].Preparar_Escalas;
         end;

         plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

       end;
     end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.Tipo_TracadoClick(Sender: TObject);
var i1:integer;
begin
  conf_grafico.TipoTracado:=Tipo_Tracado.ItemIndex+1;
  for i1:=1 to Total_Canais_Plotar do Atualizar_Canal[i1]:=true;
  preparar_Dados(false);
  prepararEscalas;
  for i1:=1 to Total_Canais_Plotar do graficos[i1].Preparar_Escalas;
  plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

  Panel4.visible:=false;
  ToolBar1.Enabled:=true;

end;

//**************************************************************************************************
procedure TMDIChild.PosicaodaBarraClick(Sender: TObject);
begin
  ToolBar1.Visible:=not ToolBar1.Visible;
  PrepararEscalas;
  if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

end;

//**************************************************************************************************
procedure TMDIChild.TracadoClick(Sender: TObject);
var i1:integer;
begin
  if (Sender as TBitBtn).tag=0 then  { OK }
  begin
    conf_grafico.TipoTracado:=Tipo_Tracado.ItemIndex+1;
    for i1:=1 to Total_Canais_Plotar do Atualizar_Canal[i1]:=true;
    preparar_Dados(false);
    prepararEscalas;
    for i1:=1 to Total_Canais_Plotar do graficos[i1].Preparar_Escalas;
    plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
  end;
  Panel4.visible:=false;
  ToolBar1.Enabled:=true;

end;

//**************************************************************************************************
procedure TMDIChild.BtnLimitesEscalasClick(Sender: TObject);
var bool1:boolean;
    lastl,i1:integer;
begin
  bool1:=false;
  case conf_grafico.tipo_arquivo of
    0..4,10,11..17,30,31,32,33,40,41:
    begin
      Configurar_Grafico.Total_Arquivos:=     Total_Arquivos;
      Configurar_Grafico.Total_Canais  :=     Total_Canais;
      Configurar_Grafico.Total_Canais_Plotar:=Total_Canais_Plotar;

      Configurar_Grafico.arr_arquivos:=ListaArquivos;
      Configurar_Grafico.arr_canais:=ListaCanais;
      Configurar_Grafico.Canais_Plotar:=ListaGraficos;

      Configurar_Grafico.grafico:=conf_grafico;

      Configurar_Grafico.primeira_vez:=false;

      if Configurar_Grafico.Configurar_Escalas_Tempo_freq then
      begin
        conf_grafico:=Configurar_Grafico.grafico;
        bool1:=true;
      end;
    end;
    20:with ConfigurarEscalasHistogramas do
       begin
         TotalBandas.Value:=conf_grafico.NBandasHistogramas;
         TipoHisto.ItemIndex:=conf_grafico.TipoHistograma-1;
         TipoTracado1.ItemIndex:=conf_grafico.TipoTracado;
         ShowModal;
         if ModalResult=mrOk then
         begin
           bool1:=true;
           conf_grafico.NBandasHistogramas:=TotalBandas.Value;
           conf_grafico.TipoHistograma:=TipoHisto.ItemIndex+1;
           conf_grafico.TipoTracado:=TipoTracado1.ItemIndex+1;
           if conf_grafico.TipoTracado<1 then conf_Grafico.TipoTracado:=1;
         end;
       end;
  end;

  if not bool1 then exit;

  conf_grafico.linhas:=1;
  lastl:=1;
  for i1:=1 to Total_Canais_Plotar do
  begin
    Atualizar_Header[i1]:=true;
    Atualizar_Canal[i1]:=true;
    if listaGraficos[i1,1]<>lastl then
    begin
      lastl:=listaGraficos[i1,1];
      inc(conf_grafico.linhas);
    end;
  end;

  if Preparar_Headers then
  begin
    PrepararEscalas;
    Limites_Maximos_X(false);
    if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
  end;
end;

//**************************************************************************************************
procedure TMDIChild.BtnMaisGraficosClick(Sender: TObject);
var i1,aux1:integer;
begin
  if (Total_Canais_plotar>=MAX_CANAIS_DISPLAY)  then exit;
  if (conf_grafico.tipo_arquivo=15) then // matrizes
  begin
    if (conf_grafico.linhas<4) then inc(conf_grafico.linhas);
    conf_grafico.colunas:=conf_grafico.linhas;

    for i1:=Total_Canais_Plotar+1 to conf_grafico.linhas*conf_grafico.colunas do
    begin
      if (ListaGraficos[Total_Canais_Plotar+1,1]=0) or (ListaGraficos[Total_Canais_Plotar+1,2]=0) then
      begin
        aux1:=ListaGraficos[Total_Canais_Plotar,2];      if aux1<Total_Canais then inc(aux1);
        ListaGraficos[Total_Canais_Plotar+1,1]:=ListaGraficos[Total_Canais_Plotar,1]+1;
        ListaGraficos[Total_Canais_Plotar+1,2]:=aux1;
      end;
      inc(Total_Canais_Plotar);
      Atualizar_Header[Total_Canais_Plotar]:=true;
    end;

  end
  else
  begin
    aux1:=ListaGraficos[Total_Canais_Plotar,2];      if aux1<Total_Canais then inc(aux1);
    ListaGraficos[Total_Canais_Plotar+1,1]:=ListaGraficos[Total_Canais_Plotar,1]+1;
    ListaGraficos[Total_Canais_Plotar+1,2]:=aux1;
    inc(Total_Canais_Plotar);
    Atualizar_Header[Total_Canais_Plotar]:=true;
    inc(conf_grafico.linhas);
  end;

  conf_grafico.sobrepoe_graficos:=false;
  ButtonSeparar.Down:=true;

  if Preparar_Headers then
  begin
    Timer1.Enabled:=false;
    Timer1.Interval:=400;
    Timer1.Enabled:=true;
  end;

end;

//**************************************************************************************************
procedure TMDIChild.BtnMenosGraficosClick(Sender: TObject);
var i1,i2,graf1,N_Atual:integer;
begin
  if Total_Canais_Plotar<1 then exit;
  if ListaGraficos[Total_Canais_Plotar,1]=1 then exit;

  if (conf_grafico.tipo_arquivo=15) then // matrizes
  begin
    if conf_grafico.linhas>1 then dec(conf_grafico.linhas);
    conf_grafico.colunas:=conf_grafico.linhas;
    Total_Canais_Plotar:= conf_grafico.colunas*conf_grafico.linhas;


  end
  else
  begin
    i1:=CanalAtual;
    if i1>Total_Canais_Plotar then i1:=Total_Canais_Plotar;
    if i1<1 then i1:=1;
    graf1:=ListaGraficos[i1,1];

    i1:=1;
    repeat
      if (ListaGraficos[i1,1]=graf1) then
      begin
        for i2:=i1 to Total_Canais_Plotar-1 do ListaGraficos[i2]:=ListaGraficos[i2+1];
        ListaGraficos[Total_Canais_Plotar,1]:=0;
        ListaGraficos[Total_Canais_Plotar,2]:=0;
        if (Total_Canais_Plotar>1) then dec(Total_Canais_Plotar);
      end
      else inc(i1);
    until (ListaGraficos[Total_Canais_Plotar,1]=1) or (i1>Total_Canais_plotar);

    for i1:=1 to Total_Canais_Plotar do
      if ListaGraficos[i1,1]>graf1 then dec(ListaGraficos[i1,1]);

    if conf_grafico.linhas>1 then dec(conf_grafico.linhas);
  end;


  N_Atual:=canalAtual;
  if Total_Canais_Plotar=0 then Total_Canais_Plotar:=1;
  if CanalAtual> Total_Canais_Plotar then N_Atual:=Total_Canais_Plotar;
  MudarCanalAtual(N_Atual);

  for i1 :=1 to Total_Canais_Plotar do Atualizar_Header[i1]:=true;

  if Preparar_Headers then
  begin
    Timer1.Enabled:=false;
      Timer1.Interval:=400;
      Timer1.Enabled:=true;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.Image1DblClick(Sender: TObject);
var i1:integer;
begin
  if conf_grafico.tipo_arquivo=15 then exit;// se for matriz caio fora

  SelecionarCanalLista.ListaCanais.Items.Clear;
  for i1:=1 to Total_Canais do
    SelecionarCanalLista.ListaCanais.Items.Add(Configurar_Grafico.ListaCanais.Items[i1-1]);

  i1:= SelecionarCanalLista.executar;
  if i1>0 then
  begin
    Limpar_cursores_Grafico;

    if ListaCanais[ListaGraficos[CanalAtual,2],1]<>ListaCanais[i1,1] then Atualizar_Header[CanalAtual]:=true
    else Atualizar_Canal[CanalAtual]:=true;
    ListaGraficos[CanalAtual,2]:=i1;

    Timer1.Enabled:=false;

    if Preparar_Headers then
    begin
      PrepararEscalas;
      Limites_Maximos_X(false);
      if Preparar_Dados(false) then plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
    end;
  end;
end;

//**************************************************************************************************
procedure TMDIChild.BtnMoveClick(Sender: TObject);
var dx,mnx,mxx:single;
    i1,opt1:integer;
    Aux_meta:TMetafileCanvas;

begin
  if NivelZoom=0 then exit;
  Limpar_Cursores_Grafico;

  opt1:=(Sender as TToolButton).tag;
  mnx:=Dados_Zoom[NivelZoom].xmin;
  mxx:=Dados_Zoom[NivelZoom].xmax;

  dx:=mxx-mnx;

  if opt1=0 then
  begin
    mxx:=mnx;
    mnx:=mnx-dx;
    if mnx<Dados_Zoom[0].xmin then
    begin
      mnx:=Dados_Zoom[0].xmin;
      mxx:=mnx+dx;
    end;
  end
  else
  begin
    mnx:=mxx;
    mxx:=mxx+dx;
    if mxx>Dados_Zoom[0].xmax then
    begin
      mxx:=Dados_Zoom[0].xmax;
      mnx:=mxx-dx;
    end;
  end;

  Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;

  graficos[Total_Canais_Plotar]^.Colocar_Escala_X(mnx,mxx,Aux_Meta);

  Aux_Meta.Free;
  Image1.Canvas.Draw(0,0,MyMetafile0);

  Dados_Zoom[NivelZoom].xmin:=mnx;
  Dados_Zoom[NivelZoom].xmax:=mxx;

  Timer1.Enabled:=false;

  for i1:=1 to Total_Canais_Plotar do Atualizar_canal[i1]:=true;

  Timer1.Enabled:=false;
  Timer1.Interval:=1000;
  Timer1.Enabled:=true;
 
end;

//**************************************************************************************************
procedure TMDIChild.Tipo_AnaliseChange(Sender: TObject);
begin
  reg_fat2Mat_head^.tipo_analise:=Tipo_Analise.itemIndex+1;
  Metodo_Ativo.Enabled:= (reg_fat2Mat_head^.tipo_analise=1) and (PlotarSn);

  plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

end;

//**************************************************************************************************
procedure TMDIChild.Metodo_AtivoChange(Sender: TObject);
begin
  reg_fat2Mat_head^.metodo:=Metodo_Ativo.itemIndex+1;
  plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
end;

//**************************************************************************************************
procedure TMDIChild.BtnSn1Click(Sender: TObject);
begin
  PlotarSn := not PlotarSn;
  Tipo_analise.enabled:=PlotarSn;
  Metodo_Ativo.Enabled:= (reg_fat2Mat_head^.tipo_analise=1) and (PlotarSn);

  plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);

  BtnSn1.down:= PlotarSn;

end;

//**************************************************************************************************
procedure TMDIChild.ButtonMostraClipClick(Sender: TObject);
var sv1:integer;
    sv2:arr_excluir;
begin

  sv1:=nClip;
  sv2:=RegClip;

  MeuFileName:= graficos[1].NomeArquivo;
  if RegiaoExcluir.executar(nClip,RegClip) then
  begin
    AtualizarRegioesClip(sv1,sv2);
    AtualizarRegioesClip(nClip,RegClip);
  end;

end;

//**************************************************************************************************
procedure TMDIChild.AtualizarRegioesClip(n1:integer; reg1:arr_excluir);
var i1:integer;
begin
  for i1:=1 to Total_Canais_Plotar do
  begin
    if Graficos[i1]^.NSeq=1 then Graficos[i1].plotar_regiao_clip(n1,reg1,Image1);
  end;
end;

//**************************************************************************************************
procedure TMDIChild.SalvarPontosAlterados;
var
  s1:string;
  hArquivo1:file;
  dt_ini,dt_fin,auxr:single;
  pt_ini,pt_fin:integer;
  bl_ini,bl_fin:integer;
  tot_bl,pt_blc:integer;
  i1,i2,aux,pos_bl_ini:integer;
  pt_atu,last_pt:integer;
  d1:ptr_vetor_dados;

  canal:integer;

begin
  if not ArqAlterado then exit;

  ArqAlterado:=false;

  if not confirmar_acao('Pontos do Canal Atual foram Alterados','Salvar as Alterações para Disco?',
     'Esta Ação é Irreversivel.') then
  begin
    Graficos[CanalAtual].Restaurar_Valor_xy;
    plotar_todos_graficos(0,0,0,panel1.Width,panel1.Height);
    exit;
  end;

  new(d1);

  s1:=ListaArquivos[ListaCanais[ListaGraficos[CanalAtual,2],1]];
  with Reg_Arquivos[CanalAtual].fHeader^ do
  begin

    if Reg_arquivos[CanalAtual].tp_arq<>1 then
    begin
      Mensagem_Erro(8000,'Formato de Arquivo Invalido para edição.','Converter para formato MI.');
      exit;
    end;

    if Reset_File(HArquivo1,s1,true) then
    begin
      auxr:=np*dt;
      dt_ini:=Graficos[CanalAtual]^.minx_dados;   if dt_ini>auxr then dt_ini:=auxr;    pt_ini:=trunc(dt_ini/dt);
      dt_fin:=Graficos[CanalAtual]^.maxx_dados;   if dt_fin>auxr then dt_fin:=auxr;    pt_fin:=trunc(dt_fin/dt);

      pt_blc:=(32768 div nc);                    // pontos por bloco
      tot_bl:=((np-1) div pt_blc) + 1;           // total de blocos do arquivo

      if pt_ini<np then
      begin
        canal:=ListaCanais[ListaGraficos[CanalAtual,2],2];

        aux:=pt_ini div pt_blc;
        pos_bl_ini:=pt_ini - (aux*pt_blc);
        bl_ini:=( pt_ini div pt_blc);            // bloco que contem o ponto inicial
        bl_fin:=((pt_fin-1) div pt_blc);         // bloco que contem o ponto final

        fillchar(d1^,sizeof(d1^),#0);
        pt_atu:=pt_ini+1;
        last_pt:=0;
        for i1:=bl_ini to bl_fin do
        begin
          if ler_dados_tempo(Reg_arquivos[CanalAtual].tp_arq,Reg_Arquivos[CanalAtual].fHeader,d1,i1,s1,HArquivo1,true) then
          begin
            for i2:=pos_bl_ini to pt_blc-1 do
            begin
              if (pt_atu>pt_fin) then break
              else
              begin
                d1^[i2*nc + canal]:=Graficos[CanalAtual]^.vet_data^[pt_atu-pt_ini].a;
                inc(pt_atu);
              end;
            end;
            pos_bl_ini:=0;

            if not escrever_dados_tempo(i1+1,HArquivo1,d1,s1,true) then break;
          end
          else break;
        end;
      end;
      Close_File(HArquivo1);
    end;
  end;
  dispose(d1);
  dados_Zoom[NivelZoom].graf[CanalAtual].Canal:=0;
//  Atualizar_Canal[CanalAtual]:=true;      // devo atualizar o display

end;

//**************************************************************************************************
procedure TMDIChild.ButtonCopiarClick(Sender: TObject);
var sv1:integer;
begin
  sv1:=emOpt;
  plotar_todos_graficos(3,0,0,screen.Width,screen.Height);
  clipboard.clear;
  clipboard.assign(MyMetafile0);

  Plotar_Todos_Graficos(0,0,0,panel1.Width,panel1.Height); // restaurando a janela e as variaveis

  if sv1=2 then
  begin
    emOpt:=2;
    HabilitaDesabilitaCursor(false);
  end;
end;

//**************************************************************************************************
procedure TMDIChild.SairdoModoCursor1Click(Sender: TObject);
begin
  Limpar_Cursores_Grafico;
end;

//**************************************************************************************************
procedure TMDIChild.BtnMatClick(Sender: TObject);
var
  i1,i2,ini1,fin1,n1,n2:integer;
  Atualizar_Janela:boolean;
  Aux_meta:TMetafileCanvas;
  incv:array[1..2] of integer;

begin
  Limpar_cursores_Grafico;

  incv[1]:=0; incv[2]:=0;
  case (Sender as TToolButton).Tag of
    0:incv[2]:=-1;
    1:begin incv[1]:=-1; incv[2]:=-1; end;
    2:incv[1]:=-1;
    3:begin incv[1]:=-1;  incv[2]:=1; end;
    4:incv[2]:=1;
    5:begin incv[1]:=1; incv[2]:=-1;  end;
    6:incv[1]:=1;
    7:begin incv[1]:=1; incv[2]:=1; end;
  end;

  Atualizar_Janela:=false;

  if Global_Ativado then
  begin
    ini1:=1;
    fin1:=Total_Canais_Plotar;
  end
  else
  begin
    ini1:=CanalAtual;
    fin1:=CanalAtual;
  end;

  for i1:=ini1 to fin1 do
  begin
    if (ListaGraficos[i1,1]>0) and (ListaGraficos[i1,2]>0)then
    begin
      for i2:=1 to 2 do
      begin
        n1:= ListaCanais[ ListaGraficos[i1,2] ,i2+1];
        if (i2=1) then n2:=Reg_Arquivos[ ListaCanais[ListaGraficos[i1,2] ,1]].fHeader^.nc2
        else n2:=Reg_Arquivos[ ListaCanais[ListaGraficos[i1,2] ,1]].fHeader^.nc;

        n1:=n1+incv[i2];
        if (n1<1)  then n1:=1;
        if (n1>n2) then n1:=n2;

        ListaCanais[ ListaGraficos[i1,2] ,i2+1]:=n1;
      end;
      Atualizar_Janela:=true;
      Atualizar_Canal[i1]:=true;
    end;
  end;

  if atualizar_janela then
  begin
    Timer1.Enabled:=false;

    if Preparar_Headers then
    begin
      PrepararEscalas;

      Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;

      for i1:=1 to Total_Canais_Plotar do
        if Atualizar_Canal[i1] then
          graficos[i1]^.Colocar_Canal(Aux_Meta);

      Aux_Meta.Free;
      Image1.Canvas.Draw(0,0,MyMetafile0);

      Timer1.Interval:=2000;
      Timer1.Enabled:=true;
    end;
  end;
end;


end.


