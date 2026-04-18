unit fat2mat_01;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, StdCtrls, Buttons, Menus, structure, Fat2Mat_02,clipBrd;

type
  TFat2MatChild = class(TForm)
    CoolBar1: TCoolBar;
    Panel1: TPanel;
    ToolBar2: TToolBar;
    NomeArquivo: TEdit;
    Label1: TLabel;
    CanalSelecionado: TComboBox;
    PanelTeclas: TPanel;
    PanelEixos: TPanel;
    Image2: TImage;
    Btn_Larr: TBitBtn;
    Btn_Rarr: TBitBtn;
    Btn_Uarr: TBitBtn;
    Btn_Darr: TBitBtn;
    BtnCalculo: TBitBtn;
    BtnGraficos: TBitBtn;
    BtnTabelas: TBitBtn;
    BtnImprimir: TBitBtn;
    BtnCores: TBitBtn;
    BtnKtKf: TBitBtn;
    Bevel1: TBevel;
    Tipo_Analise: TRadioGroup;
    Label2: TLabel;
    Metodo_Ativo: TComboBox;
    Label3: TLabel;
    BtnParametros: TBitBtn;
    PopupGraficos: TPopupMenu;
    PopupTabelas: TPopupMenu;
    Rainflow3D1: TMenuItem;
    Dano3D1: TMenuItem;
    N1: TMenuItem;
    CurvaMonotonica1: TMenuItem;
    CurvaSn1: TMenuItem;
    N2: TMenuItem;
    KtVida1: TMenuItem;
    KfVida1: TMenuItem;
    ProbabildeFalha1: TMenuItem;
    N3: TMenuItem;
    RangePair1: TMenuItem;
    Coletivo1: TMenuItem;
    RainflowporBandas1: TMenuItem;
    RainflowporAmplitude1: TMenuItem;
    RangePair2: TMenuItem;
    N4: TMenuItem;
    MatrizBi1: TMenuItem;
    DanoporBandas1: TMenuItem;
    N5: TMenuItem;
    MatrizBiDimensionalRainflow1: TMenuItem;
    MatrizBiDimensionalDano1: TMenuItem;
    OpenDialog1: TOpenDialog;
    Label4: TLabel;
    PanelDisplay: TPanel;
    Image1: TImage;
    Timer1: TTimer;
    PrinterSetupDialog1: TPrinterSetupDialog;
    Label5: TLabel;
    Label_kf1: TLabel;
    Label_kf2: TLabel;
    ValKt: TLabel;
    ValKf1: TLabel;
    ValKf2: TLabel;
    ResumodoDanodosCanais1: TMenuItem;
    SpeedButton1: TSpeedButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure BtnGraficosClick(Sender: TObject);
    procedure BtnTabelasClick(Sender: TObject);
    procedure MenuGraficoClick(Sender: TObject);
    procedure MenuTabelasClick(Sender: TObject);
    procedure AbrirArquivoRainflow(Sender: TObject);
    procedure BtnCalculoClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,NewHeight: Integer; var Resize: Boolean);
    procedure Btn_ArrDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Timer1Timer(Sender: TObject);
    procedure Btn_ArrUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Tipo_AnaliseClick(Sender: TObject);
    procedure Metodo_AtivoChange(Sender: TObject);
    procedure BtnKtKfClick(Sender: TObject);
    procedure BtnImprimirClick(Sender: TObject);
    procedure CanalSelecionadoChange(Sender: TObject);
    procedure BtnParametrosClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BtnCoresClick(Sender: TObject);
    function  Copiar_grafico(Sender: TObject; w1,h1:integer):boolean;

    function  ler_grafico(Sender: TObject; MetaF:TMetaFile;w1,h1: integer ):boolean;

  private

    infile1:string;

    // variaveis para desenho

    tipo_grafico:byte;
    grafico:^RegiaoGrafico_3D;

    MyMetafile1,
    MyMetafile2:Tmetafile;

    TipoMargem:integer;
    centralizar_tit:boolean;
    titulo0,
    observ0,
    descri1,
    descri2,
    descri3:string;

    font_printer_size:integer;


    btn_count:integer;
    btn_press:boolean;
    qual_botao:integer;
    conta_plota:boolean;


    function  verificar_arquivo_rainflow:boolean;

    procedure draw_axes;
    procedure Girar_Eixos(opt1:integer);


    procedure Preparar_plotagem(opt1,wd1,he1:integer);
    procedure Plotar_Grafico(opt1,wd1,he1:integer);

    procedure colocar_dados_rainflow(opt1:integer);

    procedure Colocar_Padrao_Cores(opt1:integer);

    procedure Colocar_tabela_kt_kf_dano(opt1:integer);
    procedure Colocar_Info_Junta_Material(opt1:integer);


  public

  end;

var
  Fat2MatChild: TFat2MatChild;

implementation

uses file_io, Rotinas_Uteis, Thread_Controle, TLevel_Numerico, Printers,
  Calculo_Rainflow, Preparar_Rainflow, Definir_Fator_Kt_Kt, dialogos_uteis,
  Fat2Mat_2d, Fat2Mat_Kt_Vida, Fat2Mat_Kf_Vida, Fat2Mat_Prep_impressao,
  Fat2Mat_elemento_sig, Fat2Mat_elemento_def, Fat2Mat_cores,Fat2Mat_Resumo,
  fat2mat_basicas;

{$R *.DFM}


// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.FormCreate(Sender: TObject);
var s1:string;
begin

  Tipo_Grafico:=100;

  new(grafico);
  grafico^.inicializar_grafico;
  grafico^.reg_F2M^.tipo_analise:=1;
  if conf_system^.F2M_metodo=0 then conf_system^.F2M_metodo:=1;

  grafico^.reg_F2M^.metodo:=conf_system^.F2M_metodo;

  MyMetafile1 := TMetafile.Create;
  MyMetafile2 := TMetafile.Create;

  height:=460;
  width:=620;
  left:=20;
  top:=10;

  Panel1.Width:=504;
  Panel1.Height:=398;
  PanelTeclas.Left:=504;

  btn_count:=0;
  btn_press:=false;
  qual_botao:=0;
  conta_plota:=false;
  timer1.enabled:=true;

  Metodo_ativo.ItemIndex:=grafico^.reg_F2M^.metodo-1;
  Tipo_Analise.ItemIndex:=0;
  Tipo_grafico:=0;          // rainflow 3D

  Girar_Eixos(0);

  TipoMargem:=0;
  Centralizar_tit:=true;
  titulo0:='';
  observ0:='';
  descri1:='';
  descri2:='';
  descri3:='';


  BtnTabelas.Enabled :=false;
  BtnGraficos.Enabled:=false;
  BtnImprimir.Enabled:= false;


  str(grafico^.reg_F2M^.fator_kt :10:2,s1); TiraEspacos(s1); ValKt.Caption:=s1;
  str(grafico^.reg_F2M^.fator_kf1:10:2,s1); TiraEspacos(s1); ValKf1.Caption:=s1;
  str(grafico^.reg_F2M^.fator_kf2:10:2,s1); TiraEspacos(s1); ValKf2.Caption:=s1;


  nomeArquivo.Width:=ToolBar2.Width-lABEL1.Width-CanalSelecionado.Width-SpeedButton1.Width-20;

end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  timer1.Enabled:=false;

  conf_system^.F2M_metodo := grafico^.reg_F2M^.metodo;

  grafico^.terminar_grafico;
  dispose(grafico);

  MyMetafile1.Free;
  MyMetafile2.Free;

  Action := caFree;
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.Preparar_plotagem(opt1,wd1,he1:integer);
var
{  kxy,escalaw:single;
  i1,i2:integer;
  cx,cy, x3,y3, x4,y4,
  w1,h1,w3,h3,w4,h4:integer;
}

  i1,i2,i3,i4:integer;
  auy,          // ## auxiliar para ajustar,fixar o preview
  xmed,    // ## x médio para centralizar titulo
  xini,xfim,yini,yfim,   // ## coordenadas dos extremos da tabela
  posx,posy,  // ## deslocadores de tabelas
  x1,y1,x2,y2:integer;
  s1:string;
  gw1,gh1:integer;
  rt1:TRect;

begin
  gw1:=0;  gh1:=0;

  case opt1 of
    0:begin
        gw1:=PanelDisplay.Width;
        gh1:=PanelDisplay.Height;
      end;
    1,2,                          // impressao de 1 grafico
    11,12,                        // impressao de 2 grafico - primeiro grafico
    21,22:begin                   // impressao de 2 graficos - segundo grafico
            gw1:=Printer.PageWidth;
            gh1:=Printer.PageHeight;
            if opt1>10 then
            begin
              if Printer.Orientation=poLandscape then gw1:=gw1 div 2
              else gh1:=gh1 div 2;
            end;
          end;
    100,200:begin  // grafico para montgem
          gw1:=wd1;
          gh1:=he1;
        end;
  end;

  MyMetafile1.width:=gw1;
  MyMetafile1.height:=gh1;


  s1:='8';
  with grafico^.aux_meta.Font do
  begin
    case opt1 of
      0:name :='MS Sans Serif'; {'Terminal'; {'Verdana';   {'MS Sans Serif'; {conf_system^.grafico.TipoFonte[2].Name;}
      1,2,11,12,21,22,
      100,200:name :='Arial';
    end;

    case opt1 of
      0:size:=8;       // display
      1,2,11,12,21,22,100:size:=32;    //printer e preview, para ajustar os eixos
      200:size:=font_printer_size;
    end;
  end;

  if (opt1 in [2,12,22]) then                     // ##recupera o size do programa original para preview
  begin
    grafico^.textw:=4;                             // ## FIXA os padroes w0 e h0, pois o preview é o mesmo
    grafico^.texth:=7;
  end
  else
  begin
    grafico^.textw:=grafico^.aux_meta.textwidth(s1);
    grafico^.texth:=grafico^.aux_meta.textheight(s1);
  end;


  if opt1 =0 then
  begin
    Image1.Canvas.brush.color:= grafico^.reg_f2m^.BackColor; // hard_cnf2^.cores[7];
    rt1.left:=0; rt1.right:=image1.Width;
    rt1.top:=0;  rt1.bottom:=image1.Height;
    image1.Canvas.FillRect(rt1);
  end;


  with Grafico^ do
  begin

    case opt1 of
      0,100,200:
        begin
          xi:=0;                      // ##alteracoes que irao encolher o display
          yi:=0;
          xf:=gw1;
          yf:=gh1; // PanelDisplay.Height;
        end;
      1,2,11,12,21,22:                           // ## printer e preview}
        begin
          if opt1 in [1,11,21] then              // printer
          begin
            xi:=0;    yi:=0;

            if opt1 in [21,22] then
            begin
              if printer.Orientation=poLandscape then xi:=gw1 else yi:=gh1-8*texth; // ## era só gh1, eu coloquei 6*texth porque a área diminuiu
            end;

            xf:=xi + gw1 - round(textw);
            yf:=yi + gh1 - round(0.1*texth);

            if (printer.Orientation=poportrait) then
            begin
              if tipomargem=2 then yf:=yf-8*texth   // ## area util do retrato é menor
              else yf:=yf-5*texth;
            end;
          end;

          aux_meta.Pen.Color:=clBlack;   aux_meta.pen.Width:=3;

          x1:=xi;
          y1:=yi;

          if tipo_grafico in [4,5,6] then  // ## traca as bordas das tabelas para os graficos
            with aux_meta do
            begin
              if printer.Orientation=polandscape then
              begin
                xini:=xf-32*textw; xfim:=xf-2*textw;
                yini:=yi+5*texth; yfim:=yi+26*texth;
                if tipo_grafico=6 then   // ## prob. falha, desloco a tabela
                begin
                  yini:=yini+round(3.5*texth); yfim:=yini+round(13.35*texth);
                end;
                if tipomargem=0 then posy:=0 else posy:=5*texth;
              end
              else
              begin
                xini:=13*textw; xfim:=43*textw;
                yini:=printer.PageHeight-round(33.5*texth); yfim:=printer.PageHeight-round(12.5*texth);
                if tipo_grafico=6 then   // ## prob. falha, desloco a tabela
                begin
                  yini:=yini+round(3.5*texth); yfim:=yini+round(13.35*texth);
                end;
                if tipomargem=0 then posy:=10*texth else posy:=5*texth;
              end;

              // ## tabela dos kt, kf ou prob.
              pen.Width:=3;    // ## grade principal
              moveto(xini,yini+posy);
              lineto(xini,yfim+posy);
              lineto(xfim,yfim+posy);
              lineto(xfim,yini+posy);
              lineto(xini,yini+posy);
              case tipo_grafico of
                4,5:begin     // ## Kt e Kf
                      moveto(xini,yini+2*texth+posy);
                      lineto(xfim,yini+2*texth+posy);
                      moveto(xini+15*textw,yini+posy);
                      lineto(xini+15*textw,yfim+posy);
                      pen.Width:=1;
                      font.Size:=24;
                      textout(xini+round(4.5*textw),yini+round(0.25*texth)+posy,'Valor de');
                      case tipo_grafico of
                      4:s1:='Kt';
                      5:s1:='Kf';
                      end;
                      textout(xini+6*textw,yini+round(1.25*texth)+posy,s1);
                      textout(xini+round(21.5*textw),yini+round(0.25*texth)+posy,'Vida');
                      textout(xini+18*textw,yini+round(1.25*texth)+posy,'(N° Repetições)');

                      for i1:=1 to 19 do  // ## linhas internas
                      begin
                        moveto(xini,yini+2*texth+i1*round(0.95*texth)+posy);  // ## altura da linha = 0.95*texth
                        lineto(xfim,yini+2*texth+i1*round(0.95*texth)+posy);
                      end;
                    end;
                6:begin   // ## prob. falha
                    moveto(xini,yini+texth+posy);
                    lineto(xfim,yini+texth+posy);
                    moveto(xini+8*textw,yini+posy);
                    lineto(xini+8*textw,yfim+posy);
                    moveto(xini+16*textw,yini+posy);
                    lineto(xini+16*textw,yfim+posy);
                    pen.Width:=1;
                    font.Size:=24;
                    textout(xini+round(2.5*textw),yini+round(0.25*texth)+posy,'n° DPs');
                    textout(xini+10*textw,yini+round(0.25*texth)+posy,'P. Falha');
                    textout(xini+17*textw,yini+round(0.25*texth)+posy,'Vida Calculada');

                    for i1:=1 to 12 do  // ## linhas internas
                    begin
                      moveto(xini,yini+texth+i1*round(0.95*texth)+posy);  // ## altura da linha = 0.95*texth
                      lineto(xfim,yini+texth+i1*round(0.95*texth)+posy);
                    end;
                  end;
              end;


              // ## tabela dos parametros
              if printer.Orientation=polandscape then
              begin
                xini:=xini+round(7.5*textw); xfim:=xini+round(15.5*textw);
                yini:=yfim+5*texth; if tipo_grafico=6 then yini:=yini+4*texth;
                yfim:=yini+10*texth;
              end
              else
              begin
                xini:=xfim+17*textw; xfim:=xini+15*textw;
                yini:=yfim-15*texth; if tipo_grafico=6 then yini:=yini+4*texth;
                yfim:=yini+10*texth;
              end;
              pen.Width:=3;
              moveto(xini,yini+posy);
              lineto(xini,yfim+posy);
              lineto(xfim,yfim+posy);
              lineto(xfim,yini+posy);
              lineto(xini,yini+posy);
              moveto(xini,yini+2*texth+posy);
              lineto(xfim,yini+2*texth+posy);
              font.Size:=28;              // ## titulo da tabela
              brush.Style:=bsclear;
              textout(xini+2*textw,yini+round(0.25*texth)+posy,'Parâmetros para');
              textout(xini+2*textw,yini+round(1.25*texth)+posy,'cálculo do dano');

            end;

          if TipoMargem=0 then     // sem margem
          begin
            aux_meta.pen.Width:=1;
            if opt1=2 then
            begin
              auy:=337;         {## troquei yf por auy para fixar no preview}
              aux_meta.moveto(0,0);
              for i1:= 0 to (xf div 10) do
              begin
                aux_meta.moveto(i1*10,0);aux_meta.lineto(i1*10+5,0);
                aux_meta.moveto((xf div 10-i1)*10,auy-1);aux_meta.lineto((xf div 10-i1)*10-5,auy-1);
              end;
              for i1:= 0 to (auy div 10) do
              begin
                aux_meta.moveto(0,i1*10);aux_meta.lineto(0,i1*10+5);
                aux_meta.moveto(xf,(auy div 10-i1)*10);aux_meta.lineto(xf,(auy div 10-i1)*10-5);
              end;
            end;
            aux_meta.pen.Width:=3;
          end
          else
          begin
            x1:=textw;  y1:=texth;
            x2:=Printer.PageWidth-textw;
            y2:=Printer.Pageheight-texth;

            xd1:=x1;   xd2:=x2;  yd1:=y1;  yd2:=y2;  //## salvando dimensoes do papel

            if opt1 in [1,2,11,12] then   //   margem completa
            begin
              with Aux_Meta do
              begin
                pen.Width:=3;
                moveto(x1,y1);
                lineto(x1,y2);
                lineto(x2,y2);
                lineto(x2,y1);
                lineto(x1,y1);

                if tipoMargem=2 then
                begin
                  moveto(x1,7*texth);             lineto(x2,7*texth);
                  moveto(15*textw,y1);            lineto(15*textw,7*texth);
                  moveto(15*textw,5*texth);       lineto(x2,5*texth);

                  if printer.Orientation=poLandscape then
                  begin
                    moveto(x2-30*textw,y1);         lineto(x2-30*textw,7*texth);
                    moveto(x2-30*textw,3*texth); lineto(x2,3*texth);
                  end
                  else
                  begin
                    moveto(x1,y2-6*texth);       lineto(x2,y2-6*texth);
                    moveto(x1,y2-4*texth);       lineto(x2,y2-4*texth);
                    moveto(x1,y2-2*texth);       lineto(x2,y2-2*texth);
                  end;

                  Font.Size:=24;
                  brush.Style:=bsclear;
                  textout(x1+round(textw/2),y1+6*texth,'Arq: '+nomearquivo.Text);   // ## nome do arquivo
                  textout(x1+round(textw/2),y1+7*texth,'Canal: '+canalselecionado.Text);   // ## canal escolhido

                  // ## inserindo título, observacao e campos
                  font.Size:=60;
                  if Centralizar_Tit then
                  begin
                    if printer.Orientation=poLandscape then xmed:=(x2-30*textw+15*textw) div 2
                    else xmed:=(x2+15*textw) div 2;   // ## média entre os 2 tracos verticais da margem
                    s1:=titulo0;
                    textout(xmed-(textwidth(s1) div 2),2*texth,s1);
                  end
                  else textout(16*textw,2*texth,titulo0);

                  font.Size:=32;
                  textout(16*textw,round(5.5*texth),'Obs: '+observ0);

                  if printer.Orientation=polandscape then
                  begin
                    textout(x2-29*textw,round(1.5*texth),descri1);
                    textout(x2-29*textw,round(3.5*texth),descri2);
                    textout(x2-29*textw,round(5.5*texth),descri3);
                  end
                  else
                  begin
                    textout(x1+textw,y2-round(5.5*texth),descri1);
                    textout(x1+textw,y2-round(3.5*texth),descri2);
                    textout(x1+textw,y2-round(1.5*texth),descri3);
                  end;
                end;
              end;
            end;
          end;

          // ## imprime spectra para qquer impressao
          aux_meta.Font.Size:=20;
          s1:='Spectra Tecnologia';
          i3:=Printer.PageWidth-textw-2*textw-aux_meta.TextWidth(s1);
          i4:=Printer.Pageheight-texth;//+(aux_meta.TextWidth(s1) div 2);
          aux_meta.TextOut(i3,i4,s1);
          aux_meta.Font.Size:=32;

          // colocar as caracteristicas da curva caso seja dano, monotonica ou S-n
          if tipo_grafico in [1,2,3] then
          begin
            i1:=font.Size;
            auy:=0;
            if (printer.orientation=poportrait) and (tipomargem=2) then auy:=6*texth;
//            if tipo_grafico in [2,3] then auy:=auy+4*texth;   // ## puxei tabela para baixo
            with Aux_Meta do
            begin
              moveto(Printer.PageWidth-17*textw,Printer.Pageheight-12*texth-auy);
              lineto(Printer.PageWidth-2*textw,Printer.Pageheight-12*texth-auy);
              lineto(Printer.PageWidth-2*textw,Printer.Pageheight-round(1.5*texth)-auy);
              lineto(Printer.PageWidth-17*textw,Printer.Pageheight-round(1.5*texth)-auy);
              lineto(Printer.PageWidth-17*textw,Printer.Pageheight-12*texth-auy);
              moveto(Printer.PageWidth-17*textw,Printer.Pageheight-10*texth-auy);
              lineto(Printer.PageWidth-2*textw,Printer.Pageheight-10*texth-auy);
              // ## caixa dupla
              moveto(Printer.PageWidth-17*textw-2,Printer.Pageheight-12*texth-auy-4);
              lineto(Printer.PageWidth-2*textw+2,Printer.Pageheight-12*texth-auy-4);
              lineto(Printer.PageWidth-2*textw+2,Printer.Pageheight-round(1.5*texth)-auy+4);
              lineto(Printer.PageWidth-17*textw-2,Printer.Pageheight-round(1.5*texth)-auy+4);
              lineto(Printer.PageWidth-17*textw-2,Printer.Pageheight-12*texth-auy-4);
              // ## poe titulo da caixa de dano
              font.Size:=28;
              brush.Style:=bsclear;
              textout(Printer.PageWidth-15*textw,Printer.Pageheight-round(11.75*texth)-auy,'Parâmetros para');
              textout(Printer.PageWidth-15*textw,Printer.Pageheight-round(10.75*texth)-auy,'cálculo do dano');
              font.Size:=32;
            end;
          end;
          // colocar o padrao de cores

        end;
    end;



    if (opt1>0) and (opt1<100) then                  // ## preview e impressao
    begin
      case tipo_grafico of   // ## xi e xf dependem do tipo de grafico e orientacao do papel, mas nao do tipo de margem
        0,1:begin
              xi:=xi+10*textw;
              xf:=xf-round(5*textw);
            end;
        2,3:begin
              xi:=xi+10*textw;
              xf:=xf-round(5*textw);
            end;
        4,5,6:begin
                if printer.Orientation=poportrait then
                begin
                  xi:=xi+21*textw;
                  xf:=xf-21*textw;
                end
                else
                begin
                  xi:=xi+8*textw;
                  xf:=xf-45*textw;
                end;
              end;
      end;

      case TipoMargem of   // ## valores de yi e yf variam com margem, tipo de grafico e orientacao
        0:begin        // ## sem margem
            if tipo_grafico in [0,1,2,3] then
            begin
              yi:=yi+round(3.4*texth);  if tipo_grafico in [2,3] then yi:=yi+2*texth;
              yf:=yf-round(5.5*texth);  if tipo_grafico in [2,3] then yf:=yf-8*texth;
            end
            else
            begin
              yi:=yi+7*texth;
              if printer.Orientation=poportrait then yf:=yf-25*texth
              else yf:=yf-5*texth;
              if tipo_grafico=6 then yf:=yf+2*texth;    // ## grafico ganha mais espaco no prob.falha
            end;
          end;
        2:begin       // ## margem completa
            if tipo_grafico in [0,1,2,3] then
            begin
              yi:=yi+round(12*texth);
              if printer.Orientation=polandscape then
              begin
                yf:=yf-7*texth;   if tipo_grafico in [2,3] then yf:=yf-8*texth;
                if opt1 in [11,21] then yf:=yf-4*texth;      // ## reducao acumulativa
              end
              else
              begin
                yf:=yf-8*texth;   if tipo_grafico in [2,3] then yf:=yf-6*texth;
                if opt1 in [11,21] then yf:=yf+15*texth;  // ## aumentei o desenho, estava muito pequeno
              end;
            end
            else
            begin
              if printer.Orientation=poportrait then
              begin
                yi:=yi+12*texth;
                yf:=yf-24*texth;
                if tipo_grafico=6 then yf:=yf+2*texth;     // ## grafico ganha mais espaco no prob.falha
              end
              else
              begin
                yi:=yi+12*texth;
                yf:=yf-5*texth;
              end;
            end;
          end;
      end;
    end
    else                             // ## só o display
    begin
      if tipo_grafico=0 then xi:=xi+3*textw else xi:=xi+22*textw;

      if tipo_grafico<3 then xf:=xf-5*textw else xf:=xf-2*textw;

      yi:=yi+round(1.2*texth);
      yf:=yf-2*texth;
      case tipo_grafico of
        1:begin
          end;
        2:begin
          end;
        3:begin
          end;
        4,5,6:begin
                xi:=xi+5*textw;
                yf:=yf-2*texth;
                if tipo_grafico=6 then xi:=xi+6*textw;
              end;
      end;
    end;


    offx_ax:= 0;
    offy_ax:= 0;

    i1:= 2*((xf-xi) div 3);
    i2:= 2*((yf-yi) div 3);

    if i2<i1 then i1:=i2;

    ax_lim[1]:= i1;
    ax_lim[2]:= i1;
    ax_lim[3]:= i1 div 2;

    limites_grafico(x1,y1,x2,y2);

    y1:= (y1+y2) div 2;   // ## y1 definido conforme a área útil
    if (opt1>0) and (opt1<100) then
      if (printer.Orientation=polandscape) and (tipomargem=2)  then y1:= (y1+6*texth+y2) div 2;
    x1:= (x1+x2) div 2;

    x2:= (xf+xi) div 2;
    y2:= (yf+yi) div 2;   // ## estava em yf-yi

    if opt1 in [0,100,200] then
    begin
      Grafico^.offx_ax:= x2 -x1;
      Grafico^.offy_ax:= y2 -y1 - 2*texth;
    end
    else
    begin
      Grafico^.offx_ax:= x2 -x1;
      if printer.Orientation=polandscape then
      begin
        if opt1=1 then auy:=9 else auy:=8;
      end
      else
      begin                                      // ## offset diferentes para cada tipo de impressao
        case opt1 of
          1:auy:=-5;      // ## OK, um só por pagina
          21,11:auy:=-2; //-2;
          else auy:=-1;    // ## outros graficos
        end;
      end;
      if tipomargem=0 then Grafico^.offy_ax:= y2 -y1 - 2*texth
      else Grafico^.offy_ax:= y2 -y1 + auy*texth;               //## mudei o offset vertical
    end;                                           // ## era yi +11 e offy+6

    if (opt1>0) and (opt1<100) then
    begin
      aux_meta.Font.Style:=[fsBold];    // ## poe titulo do grafico em negrito sob o respectivo
      case tipo_grafico of
        0,1:begin
              if tipo_grafico=0 then s1:='Rainflow' else s1:='Dano';
              if printer.Orientation=polandscape then
              begin
                if tipomargem=0 then
                begin
                  posx:=15*textw;             // ## em cima esquerda
                  posy:=3*texth;
                  if opt1>1 then
                  begin
                    posx:=xi+((xf-xi) div 2);
                    posy:=yi-2*texth;
                  end;
                end
                else
                begin
                  posx:=x2-(aux_meta.textwidth(s1) div 2);    // ## meio da figura em cima
                  posy:=yi-5*texth;
                  if opt1>1 then posy:=yi-2*texth;
                end;
                
              end
              else
              begin
                if tipomargem=0 then
                begin
                  posx:=printer.PageWidth div 2;       // ## no meio superior
                  posy:=2*texth;
                  if opt1>1 then
                  begin
                    posx:=3*textw;
                    posy:=y2;              // ## meio e esquerda
                  end;
                end
                else
                begin
                  posx:=x2-(aux_meta.textwidth(s1) div 2);
                  posy:=printer.PageHeight-8*texth;
                  if opt1>1 then
                  begin
                    posx:=xi-8*textw;
                    posy:=y2;              // ## meio e esquerda
                  end;
                end;
              end;
            end;
        else begin
               case tipo_grafico of
                 2:s1:='Curva Monotônica';
                 3:s1:='Curva S-n';
                 4:s1:='Kt Vida';
                 5:s1:='Kf Vida';
                 6:s1:='Prob. de Falha';
               end;
               posx:=(printer.pagewidth div 2)-(aux_meta.textwidth(s1) div 2); posy:=yi-3*texth;
             end;
      end;
      aux_meta.TextOut(posx,posy,s1);
      aux_meta.Font.Style:=[];
    end;
  end;
end;

// ***************************************************************************
//
// ***************************************************************************


procedure TFat2MatChild.colocar_dados_rainflow(opt1:integer);
var ax1,a1,a2:integer;
    s1,s2:string;
    r1:single;
begin

  with Grafico^ do
  begin

//    if (opt1>0) or (tipo_grafico>1) then exit;


    aux_meta.pen.Color   := reg_F2M^.scaleColor;
    aux_meta.font.color  := reg_f2m^.scaleColor ;
    aux_meta.brush.Color := reg_f2m^.BackColor;

    if opt1 in [0,100,200] then // display
    begin

      ax1:=xf-16*textw;
//      a1:=yf-round(3.4*texth/2);
      a1:=yf-round(5*texth/2);
      a2:=round(7.1*texth/8);

      aux_meta.textOut (ax1,a1       ,'Tot.Ciclos:');
      aux_meta.textOut (ax1,a1 +   a2,'Int. Banda:');
      aux_meta.textOut (ax1,a1 + 2*a2,'Tot.Bandas:');

      str((regr^.total*n_repet):10,s1);             aux_meta.textOut (ax1+10*textw,a1       ,s1);
      str(regr^.d_fscale:10:3,s1);                  aux_meta.textOut (ax1+10*textw,a1 +   a2,s1);
      str(regr^.nbd:10,s1);                         aux_meta.textOut (ax1+10*textw,a1 + 2*a2,s1);

      if tipo_grafico>0 then
      begin
        r1:=Dano_Total;

        if r1>10000 then s1:='XXXXXXXXX'
        else if r1<1e-12 then s1:='  Sem dano '
        else
        begin
          if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then
          begin
            ConvBs1(r1,s1);
            ConvBs1(100/r1,s2);
          end
          else
          begin
            str(r1:10:6,s1);
            str((100/r1):8:2,s2);
          end;
          s1:= 'Dano: '+s1+'%  - '+s2+' blocos';
        end;

//        if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then ConvBs1(r1,s1) else str(r1:10:6,s1);
//        if r1>1e-5 then str((100/r1):8:1,s2) else s2:='10000000';
        aux_meta.textOut (ax1-12*textw,a1 +round(3.1*a2),s1);

      end;

    end
    else
    begin   // impressao
      aux_meta.font.Size:=24;
      a1:=texth div 2;
      a2:=7*texth div 8;

      ax1:=4*textw; // Printer.PageWidth-20*textw;   // ## posicoes iniciais para plotagem
      a1:=Printer.Pageheight-6*texth;
      if (printer.Orientation=poportrait) and (tipomargem=2) then a1:=a1-6*texth;

      aux_meta.Brush.Style:=bsclear;

      aux_meta.textOut (ax1,a1       ,'Tot.Ciclos:');
      aux_meta.textOut (ax1,a1 +   a2,'Int. Banda:');
      aux_meta.textOut (ax1,a1 + 2*a2,'Tot.Bandas:');

      str((regr^.total*n_repet):10,s1);             aux_meta.textOut (ax1+10*textw,a1       ,s1);
      str(regr^.d_fscale:10:3,s1);                  aux_meta.textOut (ax1+10*textw,a1 +   a2,s1);
      str(regr^.nbd:10,s1);                         aux_meta.textOut (ax1+10*textw,a1 + 2*a2,s1);

     end;
  end;

end;


procedure TFat2MatChild.Colocar_Padrao_Cores(opt1:integer);
begin



end;


procedure TFat2MatChild.Colocar_Info_junta_material(opt1:integer);
var a0,a1,a2:integer;
    a3,a4:integer;   // ## variam conforme o grafico
    s1,s2:string;
begin

  with Grafico^ do
  begin

    if (reg_F2M^.metodo<1) and (reg_F2M^.Tipo_Analise = 1)then exit;

    aux_meta.pen.Color   := reg_F2M^.scaleColor;
    aux_meta.font.color  := reg_f2m^.scaleColor ;
    aux_meta.Font.Style  := aux_meta.Font.Style + [fsBold];
    aux_meta.brush.Color := reg_f2m^.BackColor;


    if opt1 in [0,100,200] then // display
    begin

      a1:=texth div 2;
      a2:=texth; //7*texth div 8;
      if reg_F2M^.Tipo_Analise = 1 then  // dano por tensao
      begin
        if (reg_F2M^.metodo=1)then begin aux_meta.textOut (textw,a1       ,'m  '); a1:=a1+a2; end;
        aux_meta.textOut (textw,a1,'n1 ');   a1:=a1+a2;
        aux_meta.textOut (textw,a1,'lf1');   a1:=a1+a2;
        aux_meta.textOut (textw,a1,'b1 ');   a1:=a1+a2;
        aux_meta.textOut (textw,a1,'n2 ');   a1:=a1+a2;
        aux_meta.textOut (textw,a1,'lf2');   a1:=a1+a2;
        aux_meta.textOut (textw,a1,'b2 ');   a1:=a1+a2;
        if reg_F2M^.metodo>1 then begin aux_meta.textOut (textw,a1,'rup'); a1:=a1+a2; end;
        aux_meta.textOut (textw,a1,'R =');   a1:=a1+a2;

        a0:=4*textw;
        a1:=texth div 2;
        if (reg_F2M^.metodo=1)then
        begin
          str(reg_sig^.mgd_slope_m:10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;
        end;
        str(reg_sig^.n_cicles1:12:0,s1);   TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

        if (reg_F2M^.metodo=1) then str(reg_sig^.sig_lf1:10:3,s1) else str(reg_sig^.sig_gd_lf1:10:3,s1);
                                           TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

        str(reg_sig^.sn_slope_b1:10:3,s1); TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;
        str(reg_sig^.n_cicles2:12:0,s1);   TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

        if (reg_F2M^.metodo=1) then str(reg_sig^.sig_lf2:10:3,s1) else str(reg_sig^.sig_gd_lf2:10:3,s1);
                                           TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

        str(reg_sig^.sn_slope_b2:10:3,s1); TiraEspacos(s1);     s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

        if reg_F2M^.metodo>1 then
        begin
          str(reg_sig^.sig_rup:10:3,s1); TiraEspacos(s1);       s1:=': '+s1;    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;
        end;

        if (reg_F2M^.metodo=1) then s1:=' 0' else s1:=' -1';                    aux_meta.textOut (a0,a1,s1);  a1:=a1+a2;

      end
      else
      begin
        aux_meta.textOut (textw,a1       ,'n');
        aux_meta.textOut (textw,a1 +   a2,'k');
        aux_meta.textOut (textw,a1 + 2*a2,'E');
        aux_meta.textOut (textw,a1 + 3*a2,'Ef');
        aux_meta.textOut (textw,a1 + 4*a2,'c ');
        aux_meta.textOut (textw,a1 + 5*a2,'lf');
        aux_meta.textOut (textw,a1 + 6*a2,'b ');
        aux_meta.textOut (textw,a1 + 7*a2,'def.Mx');

        a0:=4*textw;
        str(reg_def^.n1     :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1       ,s1);
        str(reg_def^.k1     :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 +   a2,s1);
        str(reg_def^.E1     :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 2*a2,s1);
        str(reg_def^.def_Ef :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 3*a2,s1);
        str(reg_def^.c1     :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 4*a2,s1);
        str(reg_def^.sig_lf :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 5*a2,s1);
        str(reg_def^.b1     :10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 6*a2,s1);
        str(reg_def^.def_max:10:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a0,a1 + 7*a2,s1);
      end;

{      if tipo_grafico =2 then
      begin
        str(dano_total:10:4,s1);
        aux_meta.textOut (textw,yf,'Danot Total do Bloco: '+s1);
      end;}
    end
    else
    begin   // impressao
      aux_meta.font.Size:=24;
      a1:=texth div 2;
      a2:=texth; // 7*texth div 8;
      if tipo_grafico in [1,2,3] then
      begin
        a3:=Printer.PageWidth-textw-15*textw;   // ## posicoes iniciais para plotagem
        a4:=Printer.Pageheight-texth-9*texth;
        if (printer.Orientation=poportrait) and (tipomargem=2) then a4:=a4-6*texth;
      end
      else
      begin
        if printer.Orientation=polandscape then
        begin
          a3:=printer.PageWidth-24*textw;
          a4:=round(32.8*texth);
          if tipomargem=2 then a4:=a4+5*texth;
        end
        else
        begin
          a3:=61*textw;
          a4:=printer.PageHeight-round(20.7*texth);
          if tipomargem=0 then a4:=a4+5*texth;
        end;
      end;
//      if printer.Orientation=poportrait then yd2:=yd2-6*texth;  // ## ajuste que terá que ser visto no retrato
      aux_meta.Brush.Style:=bsclear;
      if reg_F2M^.Tipo_Analise = 1 then  // dano por tensao
      begin
        if (reg_F2M^.metodo=1)then begin aux_meta.textOut (a3,a4+a1      ,'m  ');  a1:=a1+a2; end;
        aux_meta.textOut (a3,a4+a1,'n1 ');  a1:=a1+a2;
        aux_meta.textOut (a3,a4+a1,'lf1');  a1:=a1+a2;
        aux_meta.textOut (a3,a4+a1,'b1 ');  a1:=a1+a2;
        aux_meta.textOut (a3,a4+a1,'n2 ');  a1:=a1+a2;
        aux_meta.textOut (a3,a4+a1,'lf2');  a1:=a1+a2;
        aux_meta.textOut (a3,a4+a1,'b2 ');  a1:=a1+a2;

        a0:=4*textw;
        a1:=a4+(texth div 2);
        if (reg_F2M^.metodo=1)then
        begin
          str(reg_sig^.mgd_slope_m:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;
          aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;
        end;

        str(reg_sig^.n_cicles1:12:0,s1);   TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;

        if (reg_F2M^.metodo=1) then str(reg_sig^.sig_lf1:10:3,s1) else str(reg_sig^.sig_lf1:10:3,s1);
                                           TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;

        str(reg_sig^.sn_slope_b1:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;
        str(reg_sig^.n_cicles2:12:0,s1);   TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;

        if (reg_F2M^.metodo=1) then str(reg_sig^.sig_lf2:10:3,s1) else str(reg_sig^.sig_lf1:10:3,s1);
                                           TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;

        str(reg_sig^.sn_slope_b2:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a1,s1);    a1:=a1+a2;

      end
      else
      begin
        aux_meta.textOut (a3,a4+a1      ,'n');
        aux_meta.textOut (a3,a4+a1+   a2,'k');
        aux_meta.textOut (a3,a4+a1+ 2*a2,'E');
        aux_meta.textOut (a3,a4+a1+ 3*a2,'Ef');
        aux_meta.textOut (a3,a4+a1+ 4*a2,'c');
        aux_meta.textOut (a3,a4+a1+ 5*a2,'lf');
        aux_meta.textOut (a3,a4+a1+ 6*a2,'b');
        aux_meta.textOut (a3,a4+a1+ 7*a2,'def.Mx');

        a0:=4*textw;
        str(reg_def^.n1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1       ,s1);
        str(reg_def^.k1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 +   a2,s1);
        str(reg_def^.E1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 2*a2,s1);
        str(reg_def^.def_Ef :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 3*a2,s1);
        str(reg_def^.c1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 4*a2,s1);
        str(reg_def^.sig_lf :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 5*a2,s1);
        str(reg_def^.b1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 6*a2,s1);
        str(reg_def^.def_max:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 7*a2,s1);
      end;
      aux_meta.textOut (a3-round(0.5*textw),a4+a1+ 8*a2,'Método: '+metodo_ativo.Text);  // ## sempre mostra o método

      if tipo_grafico =1 then
      begin
//        aux_meta.Font.Size:=32;
        str(dano_total:10:6,s1);
        if dano_total>1e-5 then str((100/Dano_Total):8:1,s2) else s2:='10000000';
        a4:=yf+3*texth;
        if (tipomargem=2) and (printer.Orientation=polandscape) and (opt1>1) then  else a4:=printer.PageHeight-8*texth;
        aux_meta.textOut (xi+textw,a4,'Dano Total: '+s1+' - '+s2+' blocos');
        aux_meta.Font.Size:=24;
      end;
    end;
    aux_meta.Font.Style  := aux_meta.Font.Style - [fsBold];

  end;
end;



procedure TFat2MatChild.colocar_tabela_kt_kf_dano(opt1:integer);
var i1,i2,yy0,yy1,xx0,xx1,xx2:integer;
    s1:string;
    sig1,r1:single;
begin
  with Grafico^ do
  begin
    aux_meta.pen.Color   := reg_F2M^.scaleColor;
    aux_meta.font.color  := reg_f2m^.scaleColor ;
    aux_meta.brush.Color := reg_f2m^.BackColor;

    if opt1 in [0,100,200] then // display
    begin
      yy0:=9*texth-1;
      if tipo_grafico=6 then  // prob. falha
      begin
        xx0:=7*textw;
        xx1:=14*textw;
        xx2:=27*textw;
        yy1:=23*texth;
        Aux_Meta.MoveTo(0,yy0);    Aux_Meta.lineto(xx2,yy0);
        Aux_Meta.LineTo(xx2,yy1);  Aux_Meta.Lineto(0,yy1);
        Aux_Meta.MoveTo(xx0,yy0);  Aux_Meta.lineto(xx0,yy1);
        Aux_Meta.Moveto(xx1,yy0);  Aux_Meta.lineto(xx1,yy1);

        if reg_F2M^.tipo_analise=1 then str(reg_sig^.d_padrao:7:3,s1)
        else str(reg_def^.d_padrao:7:3,s1);
        Aux_Meta.TextOut(textw,yy0-texth,'Desvio Padrão: '+s1);


        Aux_Meta.TextOut(textw,yy0+1,'n DPs');
        Aux_Meta.TextOut(xx0+(textw div 2),yy0+1,'P.Falha');
        Aux_Meta.TextOut(xx1+(textw div 2),yy0+1,'Vida Calculada');

        Aux_Meta.Moveto(0,yy0+texth);  Aux_Meta.lineto(xx2,yy0+texth);

        inc(yy0);
        for i1:=1 to 13 do
        begin
          sig1:=(i1-1)*0.5-3;  str(sig1:6:1,s1); aux_meta.textOut(textw,yy0+i1*texth,s1);
          str(p_surv[i1]:5:2,s1);                aux_meta.textOut(xx0+textw,yy0+i1*texth,s1);

          if val_dano[i1]>0 then
          begin
            r1:=ln(val_dano[i1])/ln(10);
            i2:=round(r1);
            if i2>0 then
            begin
              if i2>8 then s1:='       1e9' else str(val_dano[i1]:10:3,s1);
            end
            else
            begin
              i2:=abs(i2);
              if i2>8 then s1:='       0.0' else str(val_dano[i1]:10:3,s1);
            end;
          end
          else s1:='      1e10';
           aux_meta.textOut(xx1+textw,yy0+i1*texth,s1);
        end;
      end
      else
      begin
        xx1:=21*textw;   yy1:=0;
        Aux_Meta.MoveTo(0,yy0-texth-1);  Aux_Meta.LineTo(xx1,yy0-texth-1);
        Aux_Meta.MoveTo(0,yy0);        Aux_Meta.LineTo(xx1,yy0);
        Aux_Meta.TextOut(8*textw,yy0-texth,'Vida Calculada');

        if tipo_grafico=4 then // kt vida
        begin
          Aux_Meta.TextOut(2*textw,yy0 - texth,'Kt');

          for i1:=1 to reg_F2M^.tot_pt_kt do
          begin
            yy1:= (8+i1)*texth;
            str(reg_F2M^.val_kt[i1]:6:2,s1);  aux_meta.textOut(textw,yy1,s1);
            str(val_dano[i1]:12:1,s1);        aux_meta.textOut(7*textw,yy1,s1);
//            Aux_Meta.MoveTo(0,yy1-1);         Aux_Meta.LineTo(xx1,yy1-1);
          end;
        end
        else
        begin  // kf vida

          Aux_Meta.TextOut(2*textw,yy0-texth,'Kf');
          for i1:=1 to reg_F2M^.tot_pt_kf do
          begin
            yy1:= (8+i1)*texth;
            str(reg_F2M^.val_kf2[i1]:5:2,s1);  aux_meta.textOut(textw,yy1,s1);
            str(val_dano[i1]:12:1,s1);        aux_meta.textOut(7*textw,yy1,s1);
//            Aux_Meta.MoveTo(0,yy1-1);         Aux_Meta.LineTo(xx1,yy1-1);
          end;
        end;

        yy1:=yy1+texth;
        Aux_Meta.MoveTo(0,yy1);     Aux_Meta.LineTo(xx1,yy1); Aux_Meta.lineto(xx1,yy0-texth-1);
        xx1:=7*textw-(textw div 3); Aux_Meta.MoveTo(xx1,yy0-texth-1); Aux_Meta.LineTo(xx1,yy1);
      end;
    end
    else
    begin  // impressao
      if tipo_grafico=6 then    // ## prob. falha
      begin
        aux_meta.Brush.Style:=bsclear;
        aux_meta.Font.Size:=24;
        if printer.Orientation=polandscape then
        begin
          xx0:=printer.PageWidth-31*textw;  // ## 1a. coluna desvios padrao
          xx1:=printer.PageWidth-20*textw;  // ## 2a. coluna probab.
          xx2:=printer.Pagewidth-11*textw;    // ## 3a. coluna vida
          yy0:=round(9.75*texth);   // ## ajuste vertical
        end
        else
        begin
          xx0:=16*textw;
          xx1:=25*textw;
          xx2:=36*textw;
          yy0:=printer.PageHeight-round(23.75*texth);
        end;

        if reg_F2M^.tipo_analise=1 then str(reg_sig^.d_padrao:7:3,s1)
        else str(reg_def^.d_padrao:7:3,s1);
        yy1:=yy0-2*texth;
        if ((tipomargem=2) and (printer.Orientation=polandscape)) or
        ((tipomargem=0) and (printer.Orientation=poportrait)) then yy1:=yy1+5*texth;
        Aux_Meta.TextOut(xx0-textw,yy1,'Desvio Padrão: '+s1);

        for i1:=1 to 13 do
        begin
          yy1:=yy0+round(((i1-1)*0.95)*texth);
          if ((tipomargem=2) and (printer.Orientation=polandscape)) or
          ((tipomargem=0) and (printer.Orientation=poportrait)) then yy1:=yy1+5*texth;
          sig1:=(i1-1)*0.5-3;  str(sig1:6:1,s1); aux_meta.textOut(xx0,yy1,s1);
          str(p_surv[i1]:5:2,s1);                aux_meta.textOut(xx1-(aux_meta.Textwidth(s1) div 2),yy1,s1);

          if val_dano[i1]>0 then
          begin
            r1:=ln(val_dano[i1])/ln(10);
            i2:=round(r1);
            if i2>0 then
            begin
              if i2>8 then s1:='1e9' else str(val_dano[i1]:10:1,s1);
            end
            else
            begin
              i2:=abs(i2);
              if i2>8 then s1:='0.0' else str(val_dano[i1]:10:1,s1);
            end;
          end
          else s1:='1e10';
          aux_meta.textOut(xx2-(aux_meta.TextWidth(s1) div 2),yy1,s1);
        end;
      end
      else
      begin
        aux_meta.Brush.Style:=bsclear;
        aux_meta.Font.Size:=24;
        if printer.Orientation=polandscape then
        begin
          xx0:=printer.PageWidth-27*textw; // ## 1a. coluna (Kt of Kf)
          xx1:=printer.PageWidth-5*textw;  // ## vida
          yy0:=round(7.25*texth);   // ## ajuste vertical
        end
        else
        begin
          xx0:=19*textw;
          xx1:=41*textw;
          yy0:=printer.PageHeight-round(26.25*texth);
        end;

        if tipo_grafico=4 then // ## Kt vida
        begin
          for i1:=1 to reg_F2M^.tot_pt_kt do
          begin
            yy1:=yy0+round(((i1-1)*0.95)*texth);
            if ((tipomargem=2) and (printer.Orientation=polandscape)) or
            ((tipomargem=0) and (printer.Orientation=poportrait)) then yy1:=yy1+5*texth;
            str(reg_F2M^.val_kt[i1]:6:2,s1);  aux_meta.textOut(xx0,yy1,s1);   // ## coluna Kt
            str(val_dano[i1]:14:3,s1);        aux_meta.textOut(xx1-(aux_meta.textwidth(s1)),yy1,s1);   // ## coluna vida
          end;
        end
        else  // ## Kf vida
        begin
          for i1:=1 to reg_F2M^.tot_pt_kf do
          begin
            yy1:=yy0+round(((i1-1)*0.95)*texth);
            if ((tipomargem=2) and (printer.Orientation=polandscape)) or
            ((tipomargem=0) and (printer.Orientation=poportrait)) then yy1:=yy1+5*texth;
            str(reg_F2M^.val_kf2[i1]:5:2,s1);  aux_meta.textOut(xx0,yy1,s1);  // ## coluna Kf
            str(val_dano[i1]:14:3,s1);        aux_meta.textOut(xx1-(aux_meta.textwidth(s1)),yy1,s1);  // ## coluna vida
          end;
        end;
      end;
    end;
  end;
end;


procedure TFat2MatChild.Plotar_Grafico(opt1,wd1,he1:integer);

begin

  nomeArquivo.Width:=ToolBar2.Width-lABEL1.Width-CanalSelecionado.Width-SpeedButton1.Width-20;

  if not grafico^.arquivo_ok then exit;

  Grafico^.Aux_Meta:=TMetafileCanvas.Create(MyMetafile1, 0) ;


  Preparar_Plotagem(opt1,wd1,he1);

  with grafico^ do  //  ploto os graficos
  begin

    is_printer:= (opt1 in [1,11,21]);
    is_preview:= (opt1 in [2,12,22]); //## is_preview permite tambem visualizacao fiel

    aux_meta.pen.Width:=1;
    aux_meta.pen.Color:= reg_f2m^.ScaleColor;
    aux_meta.font.color:= reg_F2M^.Fonte0.Cor;

    case tipo_grafico of
      0:Plotar_Rainflow_3D;                // Rainflow 3D
      1:Plotar_Dano_3D;                    // dano 3D
      2:plota_monotonica;                  // monotonica
      3:if Tipo_Analise.ItemIndex=0 then plota_sn_tensao   // sn
        else plota_sn_deform;
      4:plota_kt_vida;                                  // kt . vida
      5:plota_kf_vida;                                  // kf . vida
      6:plota_prob_falha;                                  // prob falha
    end;

    // if (opt1>0) or (tipo_grafico>1) then exit;


    if (tipo_grafico in [0,1]) then colocar_dados_rainflow(opt1);
    if (tipo_grafico in [0,1]) then Colocar_Padrao_Cores(opt1);// colocar padrao de cores
    if (tipo_grafico in [1..6]) then Colocar_Info_junta_material(opt1);// colocar informaoces do dano
    if (tipo_grafico in [4..6]) then colocar_tabela_kt_kf_dano(opt1);

  end;

  grafico^.Aux_Meta.Free;

  case opt1 of
    0:Image1.canvas.Draw(0,0,MyMetafile1);
    1,11,21:Printer.canvas.Draw(0,0,MyMetafile1);
    2,12,22:;
    3:;
  end;

  Font.name :='MS Sans Serif';
  font.size:=8;

//  Plotar_Grafico:=true;

end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.draw_axes;
var
  s1:string;
  Aux_meta0:TMetafileCanvas;
  rt1:TRect;
  x1,y1,x2,y2,x3,y3,x4,y4:integer;
  axl:integer;

begin
  Aux_Meta0:=TMetafileCanvas.Create(MyMetafile2, 0) ;

  MyMetafile2.width:=PanelEixos.width;
  MyMetafile2.height:=PanelEixos.Height;

  { preparo MyMetaFile }

  with aux_meta0 do
  begin
    s1:='8888888';
    Font.name :='MS Sans Serif'; {'Terminal'; {'Verdana';   {'MS Sans Serif'; {conf_system^.grafico.TipoFonte[2].Name;}
    font.size:=8; { display }
  end;

  { limpo grafico }

  rt1.left:=0; rt1.right:=image2.Width;
  rt1.top:=0;  rt1.bottom:=image2.Height;
  image2.Canvas.FillRect(rt1);

  { ploto os graficos }

  with aux_meta0 do
  begin
    pen.Color:=clblack;
    font.color:=clBlack;
    brush.Color :=clWhite;

    grafico.offx_ax:=PanelEixos.Width div 2;
    grafico.offy_ax:=PanelEixos.Height div 2;

    axl:= 28; {PanelEixos.Width div 3;}
    Grafico^.prep_mat;
    Grafico^.rot_pt(0,0,0,x1,y1);
    Grafico^.rot_pt(axl,0,0,x2,y2);
    Grafico^.rot_pt(0,axl,0,x3,y3);
    Grafico^.rot_pt(0,0,axl,x4,y4);

    moveto(x1,y1); lineto(x2,y2);
    moveto(x1,y1); lineto(x3,y3);
    moveto(x1,y1); lineto(x4,y4);

    case Grafico.quadr of
      1:begin
          textout(x2-2,y2,'X');
          textout(x3,y3,'Y');
          textout(x4-3,y4-12,'Z');
        end;
      2:begin
          textout(x2-2,y2,'X');
          textout(x3+2,y3,'Y');
          textout(x4-3,y4-12,'Z');
        end;
      3:begin
          textout(x2+2,y2,'X');
          textout(x3-8,y3,'Y');
          textout(x4-3,y4-12,'Z');
        end;
      4:begin
          textout(x2-8,y2,'X');
          textout(x3,y3,'Y');
          textout(x4-3,y4-12,'Z');
        end;
    end;
  end;

  Aux_Meta0.Free;

  Image2.canvas.Draw(0,0,MyMetafile2);
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.Girar_Eixos(opt1:integer);
var c1:single;
begin
  c1:=5*pi/180;

  case opt1 of
    0:;
    1:grafico.teta:=grafico.teta+c1;
    2:grafico.teta:=grafico.teta-c1;
    3:grafico.gama:=grafico.gama+c1;
    4:grafico.gama:=grafico.gama-c1;
  end;

  if (grafico.teta>(2*pi)) then grafico.teta :=0
  else
    if (grafico.teta<0) then grafico.teta:=2*pi;

  if (grafico.gama>pi/2) then grafico.gama :=0
  else
    if (grafico.gama<0) then grafico.gama:=pi/2; {/2;}
  draw_axes;
end;


// ***************************************************************************
//
// ***************************************************************************

function TFat2Matchild.verificar_arquivo_rainflow:boolean;
var
  fl1:file;
  cont1:boolean;
  tp1,i1:integer;
  s1,s2,s3:string;
  hd0:ptr_file_head;

begin

  cont1:=reset_file(fl1,infile1,true);
  if cont1 then
  begin
    new(hd0);
    cont1:=ler_header(true,8,fl1,hd0,infile1,tp1);
    close_file(fl1);
    if cont1 then
    begin
      CanalSelecionado.Clear;
      str(hd0^.nc:3,s1); TiraEspacos(s1);
      for i1:= 1 to hd0^.nc do
      begin
        str(i1:3,s2); TiraEspacos(s2);
        s3:=hd0^.desc_can[i1].mnemo+'          '; setlength(s3,10);
        s2:='('+s2+'.'+s1+') '+s3+'['+hd0^.desc_can[i1].unid+'] - '+hd0^.desc_can[i1].nome ;
        CanalSelecionado.items.Add(s2);
      end;

      s1:=infile1;
      NomeArquivo.Text:=s1;

      grafico^.Nome_Arquivo:=Infile1;
      grafico^.Arquivo_ok:=true;
      grafico^.hd1^ :=hd0^;
      grafico^.tp_arq:=tp1;

      if hd0^.nrepet=0 then grafico^.n_repet:=1 else grafico^.n_repet:=hd0^.nrepet;

      CanalSelecionado.ItemIndex:=0;
      grafico^.Selecionar_Canal(1);

      Tipo_Grafico:=0;  // rainflow 3d
      Plotar_grafico(0,0,0);

    end;
    dispose(hd0);
  end;
  Verificar_arquivo_rainflow:=cont1;

  BtnTabelas.Enabled  := grafico^.Arquivo_ok;
  BtnGraficos.Enabled := grafico^.Arquivo_ok;
  BtnImprimir.Enabled := grafico^.Arquivo_ok;

end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.AbrirArquivoRainflow(Sender: TObject);
begin
  OpenDialog1.Title:='Selecionar Arquivo Rainflow a Analisar';
  OpenDialog1.Filter:='Arquivo Rainflow|*.RNF';
  Opendialog1.FilterIndex:=1;
  if OpenDialog1.Execute then
  begin
    infile1:=OpenDialog1.FileName;
    Verificar_arquivo_Rainflow;

  end;
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.BtnGraficosClick(Sender: TObject);
var pos1:Tpoint;
begin
  pos1:=mouse.CursorPos;
  PopupGraficos.Popup(pos1.x,pos1.y);
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.BtnTabelasClick(Sender: TObject);
var pos1:Tpoint;
begin
  pos1:=mouse.CursorPos;
  PopupTabelas.Popup(pos1.x,pos1.y);
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.MenuGraficoClick(Sender: TObject);
var opt1:integer;
    cont1:boolean;
begin
  opt1:=(Sender as TMenuItem).Tag;

  if opt1<8 then
  begin
    cont1:=true;
    case opt1 of
      1:;   // Rainflow 3d
      2:;   // Dano 3D
      3:;   // Curva Monotônica
      4:;   // Curva S.n
      5:cont1:=PrepararKtVida.executar(grafico^.reg_F2M);   // Kt. Vida
      6:cont1:=PrepararKfVida.executar(grafico^.reg_F2M);   // Kf. Vida
      7:;   // Probabilidade de Falha
    end;

    if cont1 then
    begin
      Tipo_Grafico:=opt1-1;
      Plotar_Grafico(0,0,0);
    end;
  end
  else
  begin
    if grafico^.Arquivo_ok then
    begin
      if TotalJanelas<8 then
      begin
        inc(TotalJanelas);
        Tipo_Display[TotalJanelas]:=opt1+32;
        DisplayName[TotalJanelas]:= Infile1;
      end;
    end
    else mensagem_erro(889,'Selecionar Arquivo Rainflow.','');

//    8:;   // Range-Pair
//    9:;   // Coletivo
  end;

end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.MenuTabelasClick(Sender: TObject);
var opt1,cn1:integer;
    pt1:TPoint;
    sv1:reg_tensao;

begin
  opt1 := (Sender as TMenuItem).Tag;
  cn1  := CanalSelecionado.ItemIndex+1;
  pt1.x:= Panel1.left ; pt1.y:= Panel1.top;
  pt1  := ClientToScreen(pt1);

  case opt1 of
    1,                           // Rainflow p/ bandos
    2,                           // Rainflow por amplitude
    3,                           // Range Pair
    4,                           // Dano por bandas
    5:begin                      // Dano por amplitude

        if opt1 in [4,5] then
        begin
          new(LevelNumerico.reg_f2m);
          new(LevelNumerico.reg_sig);
          new(LevelNumerico.reg_def);

          if grafico^.reg_F2M^.tipo_analise=1 then
          begin
            sv1:=grafico^.reg_sig^;
            corrige_curva_kf(grafico^.reg_F2M,grafico^.reg_sig);
          end;

          LevelNumerico.reg_f2m^ := grafico^.reg_F2M^;
          LevelNumerico.reg_sig^ := grafico^.reg_sig^;
          LevelNumerico.reg_def^ := grafico^.reg_def^;

          grafico^.reg_sig^:= sv1;
        end;

        LevelNumerico.executar(false,pt1.x+5,pt1.y+3, opt1+2, cn1,infile1);

        if opt1 in [4,5] then
        begin
          dispose(LevelNumerico.reg_f2m);
          dispose(LevelNumerico.reg_sig);
          dispose(LevelNumerico.reg_def);
        end;

      end;
    6:Fat2MatResumo.executar(grafico); // resumo do dano dos canais
    7,                          // Matriz Rainflow
    8:Fat2Mat2d.executar ( opt1=8 , grafico^.reg_f2m , grafico^.reg_sig , grafico^.reg_def,
                           grafico^.Canal0, infile1);     // Matriiz Dano
  end;
end;

// ***************************************************************************
//
// ***************************************************************************

procedure TFat2MatChild.BtnCalculoClick(Sender: TObject);
var p1:ptr_param_Calculo;
    s1:string;
    i1:integer;
begin
  OpenDialog1.Title:='Calcular Rainflow - Selecionar Arquivo';
  OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';

  if OpenDialog1.Execute then
  begin

    new(p1);
    InicializarParametros(p1);
    p1^.infile1:=OpenDialog1.FileName;
    p1^.tipo_calculo:=430;
    p1^.Tipo_Entrada:=OpenDialog1.FilterIndex;

    if (PrepararRainflow.DefinirParametros(p1)=MrOk) and (not Versao_demo) then
    begin
      if CalculoRainflow.executar(p1^) then
      begin
        infile1:=p1^.outfile;
        Verificar_arquivo_Rainflow;
      end;
    end;
    dispose(p1);
  end;
end;

procedure TFat2MatChild.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  if (NewWidth<620) or (NewHeight<460) then
  begin
    NewWidth:=620;
    NewHeight:=460;
  end
  else
  begin
//    plotar_grafico(0,false); {,pl_Projeta,projetar); {,0,0,panelDisplay.Width,PanelDisplay.Height);}

  end;

end;

procedure TFat2MatChild.Btn_ArrDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button=MbLeft then
  begin
    btn_count:=0;
    btn_press:=true;
    qual_botao:= (Sender as TBitBtn).tag;
  end;
end;

procedure TFat2MatChild.Btn_ArrUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button=MbLeft then
  begin
    btn_press:=false;
    if (btn_count=0) then Girar_Eixos(qual_botao);

    // *****************  atualizar grafico

    if Tipo_grafico<2 then Plotar_grafico(0,0,0);

  end;
end;

procedure TFat2MatChild.Timer1Timer(Sender: TObject);
begin
  if btn_press then
  begin
    inc(btn_count);
    if (btn_count>10) or (btn_count=1) then
    begin
      Girar_Eixos(qual_botao);
      if Tipo_grafico<2 then Plotar_Grafico(0,0,0);
    end;
  end;

  if conta_plota then
  begin

  end;
end;


procedure TFat2MatChild.Tipo_AnaliseClick(Sender: TObject);
begin
  grafico^.reg_F2M^.tipo_analise:=Tipo_Analise.itemIndex+1;
  CurvaMonotonica1.Enabled:= (grafico^.reg_F2M^.tipo_analise = 2);

  if Tipo_Grafico in [1..6] then Plotar_Grafico(0,0,0);

  Label_Kf1.Visible:= (grafico^.reg_F2M^.tipo_analise = 1);
  ValKf1.Visible   := (grafico^.reg_F2M^.tipo_analise = 1);

end;

procedure TFat2MatChild.Metodo_AtivoChange(Sender: TObject);
begin
  grafico^.reg_F2M^.metodo:=Metodo_Ativo.itemIndex+1;
  if Tipo_Grafico in [1,2,3] then Plotar_Grafico(0,0,0);
end;

procedure TFat2MatChild.BtnKtKfClick(Sender: TObject);
var  Pt1:TPoint;
     n1,n2:integer;
     kt1,kf1,kf2:single;
     s1:string;

begin
  pt1.x:=BtnKtKf.Top;    pt1.y:=BtnKtKf.Left;
  Pt1:=BtnKtKf.ClientToScreen(Pt1);

  kt1:=grafico^.reg_f2m^.fator_kt;
  n1 :=grafico^.reg_f2m^.n_kf1;
  n2 :=grafico^.reg_f2m^.n_kf2;
  kf1:=grafico^.reg_f2m^.fator_kf1;
  kf2:=grafico^.reg_f2m^.fator_kf2;


  if DefinirFatorKtKf.executar(Pt1.x,Pt1.y,grafico^.reg_F2M^.Tipo_analise, n1,n2,kt1,kf1,kf2) then
  begin

    grafico^.reg_f2m^.fator_kt := kt1;
    grafico^.reg_f2m^.n_kf1    := n1;
    grafico^.reg_f2m^.n_kf2    := n2;
    grafico^.reg_f2m^.fator_kf1:= kf1;
    grafico^.reg_f2m^.fator_kf2:= kf2;

    str(grafico^.reg_F2M^.fator_kt :10:2,s1); TiraEspacos(s1); ValKt.Caption:=s1;
    str(grafico^.reg_F2M^.fator_kf1:10:2,s1); TiraEspacos(s1); ValKf1.Caption:=s1;
    str(grafico^.reg_F2M^.fator_kf2:10:2,s1); TiraEspacos(s1); ValKf2.Caption:=s1;

    Plotar_Grafico(0,0,0);



  end;
end;

procedure TFat2MatChild.BtnImprimirClick(Sender: TObject);
var s1:string;
    sv_tp1, sv_cn1:integer;
    fin1:integer;

    i1:integer;
    rnf1,dan1,duo1:integer;

    tit_cent:boolean;
    tip1,canal1,marg1:byte;
    tit0,obs1,msg1,msg2,msg3:string;


begin
//  s1:=ExtractFileName(file_name);
//  if com_caixa then Printer.Title:='IOTA - Croqui do Arquivo "'+s1+'"' else
  sv_tp1:=tipo_Grafico;
  sv_cn1:=grafico^.canal0;

  canal1:=0;
  tip1:= tipo_grafico;


  marg1:=TipoMargem;
  tit_cent:=centralizar_tit;
  tit0:=titulo0;
  obs1:=observ0;
  msg1:=descri1;
  msg2:=descri2;
  msg3:=descri3;


  if Fat2MatPrepImpressao.executar(tit_cent,tip1,canal1,marg1,tit0,obs1,msg1,msg2,msg3) then
  begin

    TipoMargem:=marg1;
    centralizar_tit:=tit_cent;
    Titulo0:=tit0;
    observ0:=obs1;
    descri1:=msg1;
    descri2:=msg2;
    descri3:=msg3;

    duo1:= (tip1 div 100);
    dan1:= ((tip1 - duo1*100) div 10);
    rnf1:= (tip1 - dan1*10 - duo1*100);

    case tipo_grafico of
      0,1:s1:='RPCPC_2000 - Gráfico do Arquivo "';
      2  :s1:='RPCPC_2000 - Monotonica: "';
      3  :s1:='RPCPC_2000 - Curva S-n: "';
      4  :s1:='RPCPC_2000 - Kt Vida: "';
      5  :s1:='RPCPC_2000 - Kf Vida: "';
      6  :s1:='RPCPC_2000 - Prob. Falha: "';
    end;

    Printer.Title:=s1+infile1+'"';

    if canal1=0 then fin1:=1 // somente o canal atual ou 1 canal
    else fin1 := grafico^.hd1^.nc;

    for i1:=1 to fin1 do
    begin
      if fin1<>1 then grafico^.Selecionar_Canal(i1);

      if tipo_grafico>1 then
      begin
        Printer.BeginDoc;
        plotar_grafico(1,0,0);
        Printer.EndDoc;
      end
      else
      begin
        if rnf1>0 then
        begin
          Printer.Title:='RPCPC_2000 - Rainflow do Arquivo "'+s1+'"';
          Printer.BeginDoc;
          Tipo_Grafico:=0;       // preparar gráfico Rainflow
          plotar_grafico(1,0,0);
          Printer.EndDoc;
        end;

        if dan1>0 then
        begin
          Printer.Title:='RPCPC_2000 - Dano do Arquivo "'+s1+'"';
          Printer.BeginDoc;
          Tipo_Grafico:=1;     // preparar gráfico Dano
          plotar_grafico(1,0,0);
          Printer.EndDoc;
        end;

        if duo1>0 then
        begin
          Printer.Title:='RPCPC_2000 - Rainflow e Dano:"'+s1+'"';
          Printer.BeginDoc;
          Tipo_Grafico:=0;      // preparar gráfico Rainflow
          plotar_grafico(11,0,0);
          Tipo_Grafico:=1;     // Preparar gráfico Dano
          plotar_grafico(21,0,0);
          Printer.EndDoc;
        end;
      end;
    end;
  end;
  Tipo_Grafico:=sv_tp1;
end;


procedure TFat2MatChild.CanalSelecionadoChange(Sender: TObject);
begin
//  if Tipo_Grafico>2 then exit;

  grafico^.Selecionar_Canal(CanalSelecionado.ItemIndex+1);
  Plotar_Grafico(0,0,0);

end;

procedure TFat2MatChild.BtnParametrosClick(Sender: TObject);
var i1:integer;
    bool1:boolean;

begin
  with grafico^ do
  begin
    if reg_F2M^.tipo_analise=1 then
    begin
      i1:=reg_F2M^.elem_sel_sig;
      bool1:=SelecionarElementoSig.executar(i1);
      if bool1 and (i1>0) then
      begin
        reg_F2M^.elem_sel_sig:=i1;
        reg_sig^:=reg_Fat2Mat_arr^.sig_arr[i1];
      end;
    end
    else
    begin
      i1:=reg_F2M^.elem_sel_def;
      bool1:=SelecionarElementoDef.executar(i1);
      if bool1 and (i1>0) then
      begin
        reg_F2M^.elem_sel_def:=i1;
        reg_def^:=reg_Fat2Mat_arr^.def_arr[i1];
      end;
    end;

    if bool1 then Plotar_Grafico(0,0,0);
  end;
end;

procedure TFat2MatChild.FormResize(Sender: TObject);
begin
   Plotar_Grafico(0,0,0);
end;

procedure TFat2MatChild.BtnCoresClick(Sender: TObject);
var cl1,cl2,cl3:TColor;
begin
  cl1:=grafico^.reg_F2M^.BackColor;
  cl2:=grafico^.reg_F2M^.GridColor;
  cl3:=grafico^.reg_F2M^.scaleColor;

  if Fat2MatCores.executar(cl1,cl2,cl3) then
  begin
    grafico^.reg_F2M^.BackColor:=cl1;
    grafico^.reg_F2M^.GridColor:=cl2;
    grafico^.reg_F2M^.scaleColor:=cl3;

    Plotar_Grafico(0,0,0);

  end;
end;
{******************************************************************************}

function TFat2MatChild.Copiar_grafico(Sender: TObject; w1,h1:integer):boolean;
var pt1:TPoint;

begin
  pt1.x:=w1;
  pt1.y:=h1;

  plotar_Grafico(100,w1,h1);

  clipboard.clear;
  clipboard.assign(MyMetafile1);
  copiar_grafico:=true;

end;

{******************************************************************************}

function TFat2MatChild.ler_grafico(Sender: TObject; MetaF:TMetaFile;w1,h1: integer ):boolean;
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


  plotar_Grafico(200,w1,h1);

  metaf.Assign(MyMetafile1);
  Ler_Grafico:=true;
end;


end.
