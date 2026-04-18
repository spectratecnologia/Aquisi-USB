unit Janela_Aquisicao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBCGrids, StdCtrls, DBCtrls, Mask, Grids, DBGrids, ExtCtrls,
  Buttons, Structure, AxCtrls, DbOleCtl, STRIPLib_TLB, OleCtrls,
  CWUIControlsLib_TLB, TOGGLELib_TLB;

type
  TJanelaAquisicao = class(TForm)
    Timer1: TTimer;
    PanelDigital: TPanel;
    Panel01: TPanel;

    DigDescricao01: TLabel;    DigPanel01: TPanel;  DigValor01: TLabel;  DigUnidade01: TLabel;  DigVolts01: TStaticText;
    Panel02: TPanel;
    DigDescricao02: TLabel;    DigPanel02: TPanel;  DigValor02: TLabel;  DigUnidade02: TLabel;  DigVolts02: TStaticText;
    Panel03: TPanel;
    DigDescricao03: TLabel;    DigPanel03: TPanel;  DigValor03: TLabel;  DigUnidade03: TLabel;  DigVolts03: TStaticText;
    Panel04: TPanel;
    DigDescricao04: TLabel;    DigPanel04: TPanel;  DigValor04: TLabel;  DigUnidade04: TLabel;  DigVolts04: TStaticText;
    Panel05: TPanel;
    DigDescricao05: TLabel;    DigPanel05: TPanel;  DigValor05: TLabel;  DigUnidade05: TLabel;  DigVolts05: TStaticText;
    Panel06: TPanel;
    DigDescricao06: TLabel;    DigPanel06: TPanel;  DigValor06: TLabel;  DigUnidade06: TLabel;  DigVolts06: TStaticText;
    Panel07: TPanel;
    DigDescricao07: TLabel;    DigPanel07: TPanel;  DigValor07: TLabel;  DigUnidade07: TLabel;  DigVolts07: TStaticText;
    Panel08: TPanel;
    DigDescricao08: TLabel;    DigPanel08: TPanel;  DigValor08: TLabel;  DigUnidade08: TLabel;  DigVolts08: TStaticText;
    Panel13: TPanel;
    DigDescricao09: TLabel;    DigPanel09: TPanel;  DigValor09: TLabel;  DigUnidade09: TLabel;  DigVolts09: TStaticText;
    Panel10: TPanel;
    DigDescricao10: TLabel;    DigPanel10: TPanel;  DigValor10: TLabel;  DigUnidade10: TLabel;  DigVolts10: TStaticText;
    Panel11: TPanel;
    DigDescricao11: TLabel;    DigPanel11: TPanel;  DigValor11: TLabel;  DigUnidade11: TLabel;  DigVolts11: TStaticText;
    Panel12: TPanel;
    DigDescricao12: TLabel;    DigPanel12: TPanel;  DigValor12: TLabel;  DigUnidade12: TLabel;  DigVolts12: TStaticText;
    Panel29: TPanel;
    DigDescricao13: TLabel;    DigPanel13: TPanel;  DigValor13: TLabel;  DigUnidade13: TLabel;  DigVolts13: TStaticText;
    Panel14: TPanel;
    DigDescricao14: TLabel;    DigPanel14: TPanel;  DigValor14: TLabel;  DigUnidade14: TLabel;  DigVolts14: TStaticText;
    Panel15: TPanel;
    DigDescricao15: TLabel;    DigPanel15: TPanel;  DigValor15: TLabel;  DigUnidade15: TLabel;  DigVolts15: TStaticText;
    Panel16: TPanel;
    DigDescricao16: TLabel;    DigPanel16: TPanel;  DigValor16: TLabel;  DigUnidade16: TLabel;  DigVolts16: TStaticText;
    Panel09: TPanel;
    DigDescricao17: TLabel;    DigPanel17: TPanel;  DigValor17: TLabel;  DigUnidade17: TLabel;  DigVolts17: TStaticText;
    Panel18: TPanel;
    DigDescricao18: TLabel;    DigPanel18: TPanel;  DigValor18: TLabel;  DigUnidade18: TLabel;  DigVolts18: TStaticText;
    Panel19: TPanel;
    DigDescricao19: TLabel;    DigPanel19: TPanel;  DigValor19: TLabel;  DigUnidade19: TLabel;  DigVolts19: TStaticText;
    Panel20: TPanel;
    DigDescricao20: TLabel;    DigPanel20: TPanel;  DigValor20: TLabel;  DigUnidade20: TLabel;  DigVolts20: TStaticText;
    Panel24: TPanel;
    DigDescricao21: TLabel;    DigPanel21: TPanel;  DigValor21: TLabel;  DigUnidade21: TLabel;  DigVolts21: TStaticText;
    Panel17: TPanel;
    DigDescricao22: TLabel;    DigPanel22: TPanel;  DigValor22: TLabel;  DigUnidade22: TLabel;  DigVolts22: TStaticText;
    Panel26: TPanel;
    DigDescricao23: TLabel;    DigPanel23: TPanel;  DigValor23: TLabel;  DigUnidade23: TLabel;  DigVolts23: TStaticText;
    Panel22: TPanel;
    DigDescricao24: TLabel;    DigPanel24: TPanel;  DigValor24: TLabel;  DigUnidade24: TLabel;  DigVolts24: TStaticText;
    Panel32: TPanel;
    DigDescricao25: TLabel;    DigPanel25: TPanel;  DigValor25: TLabel;  DigUnidade25: TLabel;  DigVolts25: TStaticText;
    Panel21: TPanel;
    DigDescricao26: TLabel;    DigPanel26: TPanel;  DigValor26: TLabel;  DigUnidade26: TLabel;  DigVolts26: TStaticText;
    Panel30: TPanel;
    DigDescricao27: TLabel;    DigPanel27: TPanel;  DigValor27: TLabel;  DigUnidade27: TLabel;  DigVolts27: TStaticText;
    Panel23: TPanel;
    DigDescricao28: TLabel;    DigPanel28: TPanel;  DigValor28: TLabel;  DigUnidade28: TLabel;  DigVolts28: TStaticText;
    DigDescricao29: TLabel;    DigPanel29: TPanel;  DigValor29: TLabel;  DigUnidade29: TLabel;  DigVolts29: TStaticText;
    Panel25: TPanel;
    DigDescricao30: TLabel;    DigPanel30: TPanel;  DigValor30: TLabel;  DigUnidade30: TLabel;  DigVolts30: TStaticText;
    Panel28: TPanel;
    DigDescricao31: TLabel;    DigPanel31: TPanel;  DigValor31: TLabel;  DigUnidade31: TLabel;  DigVolts31: TStaticText;
    Panel27: TPanel;
    DigDescricao32: TLabel;    DigPanel32: TPanel;  DigValor32: TLabel;  DigUnidade32: TLabel;  DigVolts32: TStaticText;
    Panel31: TPanel;

    ScrollBar1: TScrollBar;
    BtnConfigurar: TBitBtn;
    BtnFreq: TBitBtn;
    BtnPreparar: TBitBtn;
    Label1: TLabel;
    NomeArquivo: TLabel;
    Label2: TLabel;
    DataInicio: TLabel;
    Label3: TLabel;
    LbDuracao: TLabel;
    LbPorc: TLabel;
    BtnTerminar: TBitBtn;

    LimPanel01: TPanel;   Bevel1: TBevel;    Bevel2: TBevel;    Label4:TLabel;    Label5:TLabel;    MinVal01:TLabel;   MaxVal01: TLabel;
    LimPanel02: TPanel;   Bevel3: TBevel;    Bevel4: TBevel;    Label6:TLabel;    Label7:TLabel;    MinVal02:TLabel;   MaxVal02: TLabel;
    LimPanel03: TPanel;   Bevel5: TBevel;    Bevel6: TBevel;    Label10:TLabel;   Label11:TLabel;   MinVal03:TLabel;   MaxVal03: TLabel;
    LimPanel04: TPanel;   Bevel7: TBevel;    Bevel8: TBevel;    Label14:TLabel;   Label15:TLabel;   MinVal04:TLabel;   MaxVal04: TLabel;
    LimPanel05: TPanel;   Bevel9: TBevel;    Bevel10: TBevel;   Label18:TLabel;   Label19:TLabel;   MinVal05:TLabel;   MaxVal05: TLabel;
    LimPanel06: TPanel;   Bevel11: TBevel;   Bevel12: TBevel;   Label22:TLabel;   Label23:TLabel;   MinVal06:TLabel;   MaxVal06: TLabel;
    LimPanel07: TPanel;   Bevel13: TBevel;   Bevel14: TBevel;   Label26:TLabel;   Label27:TLabel;   MinVal07:TLabel;   MaxVal07: TLabel;
    LimPanel08: TPanel;   Bevel15: TBevel;   Bevel16: TBevel;   Label30:TLabel;   Label31:TLabel;   MinVal08:TLabel;   MaxVal08: TLabel;
    LimPanel09: TPanel;   Bevel17: TBevel;   Bevel18: TBevel;   Label34:TLabel;   Label35:TLabel;   MinVal09:TLabel;   MaxVal09: TLabel;
    LimPanel10: TPanel;   Bevel19: TBevel;   Bevel20: TBevel;   Label38:TLabel;   Label39:TLabel;   MinVal10:TLabel;   MaxVal10: TLabel;
    LimPanel11: TPanel;   Bevel21: TBevel;   Bevel22: TBevel;   Label42:TLabel;   Label43:TLabel;   MinVal11:TLabel;   MaxVal11: TLabel;
    LimPanel12: TPanel;   Bevel23: TBevel;   Bevel24: TBevel;   Label46:TLabel;   Label47:TLabel;   MinVal12:TLabel;   MaxVal12: TLabel;
    LimPanel13: TPanel;   Bevel25: TBevel;   Bevel26: TBevel;   Label50:TLabel;   Label51:TLabel;   MinVal13:TLabel;   MaxVal13: TLabel;
    LimPanel14: TPanel;   Bevel27: TBevel;   Bevel28: TBevel;   Label54:TLabel;   Label55:TLabel;   MinVal14:TLabel;   MaxVal14: TLabel;
    LimPanel15: TPanel;   Bevel29: TBevel;   Bevel30: TBevel;   Label58:TLabel;   Label59:TLabel;   MinVal15:TLabel;   MaxVal15: TLabel;
    LimPanel16: TPanel;   Bevel31: TBevel;   Bevel32: TBevel;   Label62:TLabel;   Label63:TLabel;   MinVal16:TLabel;   MaxVal16: TLabel;
    LimPanel17: TPanel;   Bevel33: TBevel;   Bevel34: TBevel;   Label66:TLabel;   Label67:TLabel;   MinVal17:TLabel;   MaxVal17: TLabel;
    LimPanel18: TPanel;   Bevel35: TBevel;   Bevel36: TBevel;   Label70:TLabel;   Label71:TLabel;   MinVal18:TLabel;   MaxVal18: TLabel;
    LimPanel19: TPanel;   Bevel37: TBevel;   Bevel38: TBevel;   Label74:TLabel;   Label75:TLabel;   MinVal19:TLabel;   MaxVal19: TLabel;
    LimPanel20: TPanel;   Bevel39: TBevel;   Bevel40: TBevel;   Label78:TLabel;   Label79:TLabel;   MinVal20:TLabel;   MaxVal20: TLabel;
    LimPanel21: TPanel;   Bevel41: TBevel;   Bevel42: TBevel;   Label82:TLabel;   Label83:TLabel;   MinVal21:TLabel;   MaxVal21: TLabel;
    LimPanel22: TPanel;   Bevel43: TBevel;   Bevel44: TBevel;   Label86:TLabel;   Label87:TLabel;   MinVal22:TLabel;   MaxVal22: TLabel;
    LimPanel23: TPanel;   Bevel45: TBevel;   Bevel46: TBevel;   Label90:TLabel;   Label91:TLabel;   MinVal23:TLabel;   MaxVal23: TLabel;
    LimPanel24: TPanel;   Bevel47: TBevel;   Bevel48: TBevel;   Label94:TLabel;   Label95:TLabel;   MinVal24:TLabel;   MaxVal24: TLabel;
    LimPanel25: TPanel;   Bevel49: TBevel;   Bevel50: TBevel;   Label98:TLabel;   Label99:TLabel;   MinVal25:TLabel;   MaxVal25: TLabel;
    LimPanel26: TPanel;   Bevel51: TBevel;   Bevel52: TBevel;   Label102:TLabel;  Label103:TLabel;  MinVal26:TLabel;   MaxVal26: TLabel;
    LimPanel27: TPanel;   Bevel53: TBevel;   Bevel54: TBevel;   Label106:TLabel;  Label107:TLabel;  MinVal27:TLabel;   MaxVal27: TLabel;
    LimPanel28: TPanel;   Bevel55: TBevel;   Bevel56: TBevel;   Label110:TLabel;  Label111:TLabel;  MinVal28:TLabel;   MaxVal28: TLabel;
    LimPanel29: TPanel;   Bevel57: TBevel;   Bevel58: TBevel;   Label114:TLabel;  Label115:TLabel;  MinVal29:TLabel;   MaxVal29: TLabel;
    LimPanel30: TPanel;   Bevel59: TBevel;   Bevel60: TBevel;   Label118:TLabel;  Label119:TLabel;  MinVal30:TLabel;   MaxVal30: TLabel;
    LimPanel31: TPanel;   Bevel61: TBevel;   Bevel62: TBevel;   Label122:TLabel;  Label123:TLabel;  MinVal31:TLabel;   MaxVal31: TLabel;
    LimPanel32: TPanel;   Bevel63: TBevel;   Bevel64: TBevel;   Label126:TLabel;  Label127:TLabel;  MinVal32:TLabel;   MaxVal32: TLabel;
    PanelTemporal: TPanel;

    Grafico1: TStrip;
    Grafico2: TStrip;
    Grafico3: TStrip;
    Grafico4: TStrip;
    Grafico5: TStrip;
    Grafico6: TStrip;
    Grafico7: TStrip;
    Grafico8: TStrip;
    BtnMaisGrf: TBitBtn;
    BtnMenosGrf: TBitBtn;
    BtnTempo: TBitBtn;
    BtnDigital: TBitBtn;
    BtnMaximos: TBitBtn;
    CondGroup: TGroupBox;
    BtnGlobal: TToggle;
    BtnAutoBal: TBitBtn;
    Label8: TLabel;
    LbTotA: TLabel;
    Label9: TLabel;
    LbTotC: TLabel;
    CalStat02: TStaticText;
    CalStat03: TStaticText;
    CalStat04: TStaticText;
    CalStat05: TStaticText;
    CalStat06: TStaticText;
    CalStat07: TStaticText;
    CalStat08: TStaticText;
    CalStat01: TStaticText;
    CalStat09: TStaticText;
    CalStat10: TStaticText;
    CalStat11: TStaticText;
    CalStat12: TStaticText;
    CalStat13: TStaticText;
    CalStat14: TStaticText;
    CalStat15: TStaticText;
    CalStat16: TStaticText;
    CalStat17: TStaticText;
    CalStat18: TStaticText;
    CalStat19: TStaticText;
    CalStat20: TStaticText;
    CalStat21: TStaticText;
    CalStat22: TStaticText;
    CalStat23: TStaticText;
    CalStat24: TStaticText;
    CalStat25: TStaticText;
    CalStat29: TStaticText;
    CalStat30: TStaticText;
    CalStat26: TStaticText;
    CalStat27: TStaticText;
    CalStat31: TStaticText;
    CalStat32: TStaticText;
    CalStat28: TStaticText;
    BtnCalNeg: TCWButton;
    BtnCalibra: TCWButton;
    BtnRainflow: TBitBtn;
    BtnEscalas: TBitBtn;
    LbPontos: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    LbProg: TLabel;
    Label17: TLabel;

    procedure Timer1Timer(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure BtnFreqClick(Sender: TObject);
    procedure BtnMaisGrfClick(Sender: TObject);
    procedure BtnMenosGrfClick(Sender: TObject);
    procedure AlterarDisplay(Sender: TObject);
    procedure BtnPrepararClick(Sender: TObject);
    procedure BtnTerminarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure Grafico1Click(Sender: TObject);
    procedure BtnAutoBalClick(Sender: TObject);
    procedure BtnCalibraClick(Sender: TObject);
    procedure BtnConfigurarClick(Sender: TObject);
    procedure BtnGlobalClick(Sender: TObject);
    procedure DescricaoCanalClick(Sender: TObject);
    procedure GraficoDblClick(Sender: TObject);
    procedure BtnEscalasClick(Sender: TObject);
    procedure BtnRainflowClick(Sender: TObject);
  private
    nb01:integer;

    DigValor,
    MinVal,MaxVal:array[1..32] of ^TLabel;
    DigVolts:array[1..32] of ^TStaticText;
    GrfArray:array[1..8]  of ^TStrip;



    TotCanaisAtivos:byte;
    LstCanaisAtivos:integer_arr128;

    can_ass_graf:array[1..8] of integer;
    TotalGraficos:byte;


    TipoDisplay:byte;   // 0 - time history; 1 - disp digital; 2 - min max


    LastVal,
    min0,max0:single_arr128;

    OffsDig,
    GrafAtual,
    DispAtual:integer;

    tstHead:ptr_File_Head;
    tstFile:file;

    TimeIni:TDateTime;

    Em_Timer:boolean;
    Aux_Timer:integer;
    FreqTeste:single; // frequencia de amostragem progrmada no HBM
//    rk_ST9000:array[1..4,1..8] of integer;

    Procedure PrepararDisplayGrafico;
    procedure PrepararDisplayDigital;

    procedure PrepararListaCanais;


    Procedure AtualizarGraficoAtual(ativar:boolean);
    Procedure AtualizarDigitalAtual(ativar:boolean);
    procedure PrepararJanela;

    procedure AtualizarValoresGraficos;
    procedure AtualizarValoresDigitais;

    function PrepararInicioTeste:boolean;
    procedure  Atualizar_AutoBalance;
    Procedure Atualizardescricao(cn1:byte);

    procedure Atualizar_Cal_Status(glb0:boolean;cn1:integer);


  public
    { Public declarations }

    ind1:integer;

    procedure executar;

  end;

var
  JanelaAquisicao: TJanelaAquisicao;

implementation

uses Rack_basicas, USB_Control, configurar_Frequencia, Preparar_Teste,
  file_io, dialogos_uteis, Configurar_AD0, Selecionar_Canal_Lista,rotinas_uteis,
  Confirmar_Descricao, Serial_ST9000, HBM_Interface, HBM_Constantes,
  Reamostrar_Arquivo, Configurar_Escalas_Graficos, Controle_Aquisicao,
  Janela_Rainflow;


{$R *.DFM}



//*****************************************************************************
//  ok
//
procedure TJanelaAquisicao.FormCreate(Sender: TObject);
var i1:integer;
begin
  for i1:=1 to 32 do
  begin
    case i1 of
       1:begin    DigValor[ 1]:=@DigValor01;     DigVolts[ 1]:=@DigVolts01;    MinVal[ 1]:=@MinVal01;   MaxVal[ 1]:=@MaxVal01;  end;
       2:begin    DigValor[ 2]:=@DigValor02;     DigVolts[ 2]:=@DigVolts02;    MinVal[ 2]:=@MinVal02;   MaxVal[ 2]:=@MaxVal02;  end;
       3:begin    DigValor[ 3]:=@DigValor03;     DigVolts[ 3]:=@DigVolts03;    MinVal[ 3]:=@MinVal03;   MaxVal[ 3]:=@MaxVal03;  end;
       4:begin    DigValor[ 4]:=@DigValor04;     DigVolts[ 4]:=@DigVolts04;    MinVal[ 4]:=@MinVal04;   MaxVal[ 4]:=@MaxVal04;  end;
       5:begin    DigValor[ 5]:=@DigValor05;     DigVolts[ 5]:=@DigVolts05;    MinVal[ 5]:=@MinVal05;   MaxVal[ 5]:=@MaxVal05;  end;
       6:begin    DigValor[ 6]:=@DigValor06;     DigVolts[ 6]:=@DigVolts06;    MinVal[ 6]:=@MinVal06;   MaxVal[ 6]:=@MaxVal06;  end;
       7:begin    DigValor[ 7]:=@DigValor07;     DigVolts[ 7]:=@DigVolts07;    MinVal[ 7]:=@MinVal07;   MaxVal[ 7]:=@MaxVal07;  end;
       8:begin    DigValor[ 8]:=@DigValor08;     DigVolts[ 8]:=@DigVolts08;    MinVal[ 8]:=@MinVal08;   MaxVal[ 8]:=@MaxVal08;  end;
       9:begin    DigValor[ 9]:=@DigValor09;     DigVolts[ 9]:=@DigVolts09;    MinVal[ 9]:=@MinVal09;   MaxVal[ 9]:=@MaxVal09;  end;
      10:begin    DigValor[10]:=@DigValor10;     DigVolts[10]:=@DigVolts10;    MinVal[10]:=@MinVal10;   MaxVal[10]:=@MaxVal10;  end;
      11:begin    DigValor[11]:=@DigValor11;     DigVolts[11]:=@DigVolts11;    MinVal[11]:=@MinVal11;   MaxVal[11]:=@MaxVal11;  end;
      12:begin    DigValor[12]:=@DigValor12;     DigVolts[12]:=@DigVolts12;    MinVal[12]:=@MinVal12;   MaxVal[12]:=@MaxVal12;  end;
      13:begin    DigValor[13]:=@DigValor13;     DigVolts[13]:=@DigVolts13;    MinVal[13]:=@MinVal13;   MaxVal[13]:=@MaxVal13;  end;
      14:begin    DigValor[14]:=@DigValor14;     DigVolts[14]:=@DigVolts14;    MinVal[14]:=@MinVal14;   MaxVal[14]:=@MaxVal14;  end;
      15:begin    DigValor[15]:=@DigValor15;     DigVolts[15]:=@DigVolts15;    MinVal[15]:=@MinVal15;   MaxVal[15]:=@MaxVal15;  end;
      16:begin    DigValor[16]:=@DigValor16;     DigVolts[16]:=@DigVolts16;    MinVal[16]:=@MinVal16;   MaxVal[16]:=@MaxVal16;  end;
      17:begin    DigValor[17]:=@DigValor17;     DigVolts[17]:=@DigVolts17;    MinVal[17]:=@MinVal17;   MaxVal[17]:=@MaxVal17;  end;
      18:begin    DigValor[18]:=@DigValor18;     DigVolts[18]:=@DigVolts18;    MinVal[18]:=@MinVal18;   MaxVal[18]:=@MaxVal18;  end;
      19:begin    DigValor[19]:=@DigValor19;     DigVolts[19]:=@DigVolts19;    MinVal[19]:=@MinVal19;   MaxVal[19]:=@MaxVal19;  end;
      20:begin    DigValor[20]:=@DigValor20;     DigVolts[20]:=@DigVolts20;    MinVal[20]:=@MinVal20;   MaxVal[20]:=@MaxVal20;  end;
      21:begin    DigValor[21]:=@DigValor21;     DigVolts[21]:=@DigVolts21;    MinVal[21]:=@MinVal21;   MaxVal[21]:=@MaxVal21;  end;
      22:begin    DigValor[22]:=@DigValor22;     DigVolts[22]:=@DigVolts22;    MinVal[22]:=@MinVal22;   MaxVal[22]:=@MaxVal22;  end;
      23:begin    DigValor[23]:=@DigValor23;     DigVolts[23]:=@DigVolts23;    MinVal[23]:=@MinVal23;   MaxVal[23]:=@MaxVal23;  end;
      24:begin    DigValor[24]:=@DigValor24;     DigVolts[24]:=@DigVolts24;    MinVal[24]:=@MinVal24;   MaxVal[24]:=@MaxVal24;  end;
      25:begin    DigValor[25]:=@DigValor25;     DigVolts[25]:=@DigVolts25;    MinVal[25]:=@MinVal25;   MaxVal[25]:=@MaxVal25;  end;
      26:begin    DigValor[26]:=@DigValor26;     DigVolts[26]:=@DigVolts26;    MinVal[26]:=@MinVal26;   MaxVal[26]:=@MaxVal26;  end;
      27:begin    DigValor[27]:=@DigValor27;     DigVolts[27]:=@DigVolts27;    MinVal[27]:=@MinVal27;   MaxVal[27]:=@MaxVal27;  end;
      28:begin    DigValor[28]:=@DigValor28;     DigVolts[28]:=@DigVolts28;    MinVal[28]:=@MinVal28;   MaxVal[28]:=@MaxVal28;  end;
      29:begin    DigValor[29]:=@DigValor29;     DigVolts[29]:=@DigVolts29;    MinVal[29]:=@MinVal29;   MaxVal[29]:=@MaxVal29;  end;
      30:begin    DigValor[30]:=@DigValor30;     DigVolts[30]:=@DigVolts30;    MinVal[30]:=@MinVal30;   MaxVal[30]:=@MaxVal30;  end;
      31:begin    DigValor[31]:=@DigValor31;     DigVolts[31]:=@DigVolts31;    MinVal[31]:=@MinVal31;   MaxVal[31]:=@MaxVal31;  end;
      32:begin    DigValor[32]:=@DigValor32;     DigVolts[32]:=@DigVolts32;    MinVal[32]:=@MinVal32;   MaxVal[32]:=@MaxVal32;  end;
    end;
    DigValor[i1].Anchors:=[aKRight,akBottom];
  end;

  for i1:=1 to 8 do
  begin
    case i1 of
      1:GrfArray[1]:= @Grafico1;
      2:GrfArray[2]:= @Grafico2;
      3:GrfArray[3]:= @Grafico3;
      4:GrfArray[4]:= @Grafico4;
      5:GrfArray[5]:= @Grafico5;
      6:GrfArray[6]:= @Grafico6;
      7:GrfArray[7]:= @Grafico7;
      8:GrfArray[8]:= @Grafico8;
    end;

    with GrfArray[i1]^ do
    begin
//      Tag:=i1;
      XSpan:=400;
      LastX:=401;
      XMajorTics:=4;
      VariableDeltaX:=1;
      VariableLastX:=401;
      TrackBackColor:=clBlack;
      VariableColor:=clyellow;
      GridColor:=clgray;
      VariableId:=0;
      DisplayMode:= WrapMode;
      AreaLeft:=0.06;

//      EnablePanning:=false;

    end;
  end;

  Em_Timer:=false;
  Aux_Timer:=0;
  top:=20;
  left:=10;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.PrepararDisplayDigital;
var s1:string;
    i1,i2,l1,c1:integer;
    pDigP,pLim, pPan:TPanel;
    pDesc,pUnid:TLabel;
    h0,w0:integer;
    pBev1,pBev2:tBevel;
    bool1:boolean;
begin

  h0:=PanelDigital.Height div 8;
  w0:=PanelDigital.Width div 4;
  for i1:=1 to 32 do
  begin
    i2:=ScrollBar1.Position+i1;
    str(i2:3,s1);

    l1:=(i1-1) div 4;
    c1:=(i1 - l1*4) - 1;

    with conf_system^.canais_Ad[ScrollBar1.Position+i1] do
    begin
      bool1:= active and (canal.tipo_modulo in [1,2,5,9]);
    end;

    case i1 of
       1:begin  pDesc:=DigDescricao01;   pUnid:=DigUnidade01;    pLim:=LimPanel01;  pDigP:=DigPanel01; pPan:=Panel01;  pBev1:=Bevel1;  pBev2:=Bevel2;  CalStat01.Visible:=bool1; end;
       2:begin  pDesc:=DigDescricao02;   pUnid:=DigUnidade02;    pLim:=LimPanel02;  pDigP:=DigPanel02; pPan:=Panel02;  pBev1:=Bevel3;  pBev2:=Bevel4;  CalStat02.Visible:=bool1; end;
       3:begin  pDesc:=DigDescricao03;   pUnid:=DigUnidade03;    pLim:=LimPanel03;  pDigP:=DigPanel03; pPan:=Panel03;  pBev1:=Bevel5;  pBev2:=Bevel6;  CalStat03.Visible:=bool1; end;
       4:begin  pDesc:=DigDescricao04;   pUnid:=DigUnidade04;    pLim:=LimPanel04;  pDigP:=DigPanel04; pPan:=Panel04;  pBev1:=Bevel7;  pBev2:=Bevel8;  CalStat04.Visible:=bool1; end;
       5:begin  pDesc:=DigDescricao05;   pUnid:=DigUnidade05;    pLim:=LimPanel05;  pDigP:=DigPanel05; pPan:=Panel05;  pBev1:=Bevel9;  pBev2:=Bevel10; CalStat05.Visible:=bool1; end;
       6:begin  pDesc:=DigDescricao06;   pUnid:=DigUnidade06;    pLim:=LimPanel06;  pDigP:=DigPanel06; pPan:=Panel06;  pBev1:=Bevel11;  pBev2:=Bevel12;  CalStat06.Visible:=bool1; end;
       7:begin  pDesc:=DigDescricao07;   pUnid:=DigUnidade07;    pLim:=LimPanel07;  pDigP:=DigPanel07; pPan:=Panel07;  pBev1:=Bevel13;  pBev2:=Bevel14;  CalStat07.Visible:=bool1; end;
       8:begin  pDesc:=DigDescricao08;   pUnid:=DigUnidade08;    pLim:=LimPanel08;  pDigP:=DigPanel08; pPan:=Panel08;  pBev1:=Bevel15;  pBev2:=Bevel16;  CalStat08.Visible:=bool1; end;
       9:begin  pDesc:=DigDescricao09;   pUnid:=DigUnidade09;    pLim:=LimPanel09;  pDigP:=DigPanel09; pPan:=Panel09;  pBev1:=Bevel17;  pBev2:=Bevel18;  CalStat09.Visible:=bool1; end;
      10:begin  pDesc:=DigDescricao10;   pUnid:=DigUnidade10;    pLim:=LimPanel10;  pDigP:=DigPanel10; pPan:=Panel10;  pBev1:=Bevel19;  pBev2:=Bevel20;  CalStat10.Visible:=bool1; end;
      11:begin  pDesc:=DigDescricao11;   pUnid:=DigUnidade11;    pLim:=LimPanel11;  pDigP:=DigPanel11; pPan:=Panel11;  pBev1:=Bevel21;  pBev2:=Bevel22;  CalStat11.Visible:=bool1; end;
      12:begin  pDesc:=DigDescricao12;   pUnid:=DigUnidade12;    pLim:=LimPanel12;  pDigP:=DigPanel12; pPan:=Panel12;  pBev1:=Bevel23;  pBev2:=Bevel24;  CalStat12.Visible:=bool1; end;
      13:begin  pDesc:=DigDescricao13;   pUnid:=DigUnidade13;    pLim:=LimPanel13;  pDigP:=DigPanel13; pPan:=Panel13;  pBev1:=Bevel25;  pBev2:=Bevel26;  CalStat13.Visible:=bool1; end;
      14:begin  pDesc:=DigDescricao14;   pUnid:=DigUnidade14;    pLim:=LimPanel14;  pDigP:=DigPanel14; pPan:=Panel14;  pBev1:=Bevel27;  pBev2:=Bevel28;  CalStat14.Visible:=bool1; end;
      15:begin  pDesc:=DigDescricao15;   pUnid:=DigUnidade15;    pLim:=LimPanel15;  pDigP:=DigPanel15; pPan:=Panel15;  pBev1:=Bevel29;  pBev2:=Bevel30;  CalStat15.Visible:=bool1; end;
      16:begin  pDesc:=DigDescricao16;   pUnid:=DigUnidade16;    pLim:=LimPanel16;  pDigP:=DigPanel16; pPan:=Panel16;  pBev1:=Bevel31;  pBev2:=Bevel32;  CalStat16.Visible:=bool1; end;
      17:begin  pDesc:=DigDescricao17;   pUnid:=DigUnidade17;    pLim:=LimPanel17;  pDigP:=DigPanel17; pPan:=Panel17;  pBev1:=Bevel33;  pBev2:=Bevel34;  CalStat17.Visible:=bool1; end;
      18:begin  pDesc:=DigDescricao18;   pUnid:=DigUnidade18;    pLim:=LimPanel18;  pDigP:=DigPanel18; pPan:=Panel18;  pBev1:=Bevel35;  pBev2:=Bevel36;  CalStat18.Visible:=bool1; end;
      19:begin  pDesc:=DigDescricao19;   pUnid:=DigUnidade19;    pLim:=LimPanel19;  pDigP:=DigPanel19; pPan:=Panel19;  pBev1:=Bevel37;  pBev2:=Bevel38;  CalStat19.Visible:=bool1; end;
      20:begin  pDesc:=DigDescricao20;   pUnid:=DigUnidade20;    pLim:=LimPanel20;  pDigP:=DigPanel20; pPan:=Panel20;  pBev1:=Bevel39;  pBev2:=Bevel40;  CalStat20.Visible:=bool1; end;
      21:begin  pDesc:=DigDescricao21;   pUnid:=DigUnidade21;    pLim:=LimPanel21;  pDigP:=DigPanel21; pPan:=Panel21;  pBev1:=Bevel41;  pBev2:=Bevel42;  CalStat21.Visible:=bool1; end;
      22:begin  pDesc:=DigDescricao22;   pUnid:=DigUnidade22;    pLim:=LimPanel22;  pDigP:=DigPanel22; pPan:=Panel22;  pBev1:=Bevel43;  pBev2:=Bevel44;  CalStat22.Visible:=bool1; end;
      23:begin  pDesc:=DigDescricao23;   pUnid:=DigUnidade23;    pLim:=LimPanel23;  pDigP:=DigPanel23; pPan:=Panel23;  pBev1:=Bevel45;  pBev2:=Bevel46;  CalStat23.Visible:=bool1; end;
      24:begin  pDesc:=DigDescricao24;   pUnid:=DigUnidade24;    pLim:=LimPanel24;  pDigP:=DigPanel24; pPan:=Panel24;  pBev1:=Bevel47;  pBev2:=Bevel48;  CalStat24.Visible:=bool1; end;
      25:begin  pDesc:=DigDescricao25;   pUnid:=DigUnidade25;    pLim:=LimPanel25;  pDigP:=DigPanel25; pPan:=Panel25;  pBev1:=Bevel49;  pBev2:=Bevel40;  CalStat25.Visible:=bool1; end;
      26:begin  pDesc:=DigDescricao26;   pUnid:=DigUnidade26;    pLim:=LimPanel26;  pDigP:=DigPanel26; pPan:=Panel26;  pBev1:=Bevel51;  pBev2:=Bevel52;  CalStat26.Visible:=bool1; end;
      27:begin  pDesc:=DigDescricao27;   pUnid:=DigUnidade27;    pLim:=LimPanel27;  pDigP:=DigPanel27; pPan:=Panel27;  pBev1:=Bevel53;  pBev2:=Bevel54;  CalStat27.Visible:=bool1; end;
      28:begin  pDesc:=DigDescricao28;   pUnid:=DigUnidade28;    pLim:=LimPanel28;  pDigP:=DigPanel28; pPan:=Panel28;  pBev1:=Bevel55;  pBev2:=Bevel56;  CalStat28.Visible:=bool1; end;
      29:begin  pDesc:=DigDescricao29;   pUnid:=DigUnidade29;    pLim:=LimPanel29;  pDigP:=DigPanel29; pPan:=Panel29;  pBev1:=Bevel57;  pBev2:=Bevel58;  CalStat29.Visible:=bool1; end;
      30:begin  pDesc:=DigDescricao30;   pUnid:=DigUnidade30;    pLim:=LimPanel30;  pDigP:=DigPanel30; pPan:=Panel30;  pBev1:=Bevel59;  pBev2:=Bevel60;  CalStat30.Visible:=bool1; end;
      31:begin  pDesc:=DigDescricao31;   pUnid:=DigUnidade31;    pLim:=LimPanel31;  pDigP:=DigPanel31; pPan:=Panel31;  pBev1:=Bevel61;  pBev2:=Bevel62;  CalStat31.Visible:=bool1; end;
      32:begin  pDesc:=DigDescricao32;   pUnid:=DigUnidade32;    pLim:=LimPanel32;  pDigP:=DigPanel32; pPan:=Panel32;  pBev1:=Bevel63;  pBev2:=Bevel64;  CalStat32.Visible:=bool1; end;
    end;

    with conf_system^.canais_Ad[i2] do
    begin
      if i1=DispAtual then
      begin
        pPan.Color:=clLime;
        pDesc.Font.Color:=clblack; 
        pDesc.Font.Style:= pDesc.Font.Style + [fsbold];
        if active and (canal.tipo_modulo in [1,2,5,10]) then BtnCalibra.Value:=(calib_ativa>0);
      end
      else
      begin
        pPan.Color:=clBtnFace;
        if ativo then pDesc.Font.Color:=clblack else pDesc.Font.Color:=clwhite;
        pDesc.Font.Style:= pDesc.Font.Style - [fsbold];
      end;
      if ativo then pUnid.Font.Color:=clwhite else pUnid.Font.Color:=clgray;

      if (canal.tipo_modulo>0) then
      begin
        pDesc.Caption := s1+'. '+canal.mnemo;
        pUnid.Caption := canal.unid;
      end
      else
      begin
        pDesc.Caption := s1+'. ';
        pUnid.Caption := '';
      end;
      pDesc.Tag     :=i1;

      pLim.left:=3;
      pLim.Top:=18;

      pLim.Visible  := (TipoDisplay=2);
      pDigP.Visible := (TipoDisplay=1);

      pPan.Width:=w0;
      pPan.Height:=h0;
      pPan.Left:=2+w0*c1;
      pPan.Top:=2+h0*l1;

      pDigP.Width:=w0-6;    pDigP.Height:=h0-21;
      pLim.Width:=w0-6;     pLim.Height:=h0-21;


      pBev1.Width:=w0;
      pBev2.Left:=w0 div 2;
      pBev2.Height:=h0;

    end;

    Atualizar_Cal_Status(BtnGlobal.value,i1);
  end;

  AtualizarValoresDigitais;

end;



//*****************************************************************************
//
//

Procedure TJanelaAquisicao.PrepararDisplayGrafico;
const a_bott:array[1..8] of integer = (985,970,960,950,940,930,910,890);
      a_top :array[1..8] of integer = ( 30, 70, 90,110,130,150,170,190);
      h_heig:array[1..8] of integer = (70,70,70,70,70,70,70,70);

var i1:integer;
    h1:integer;
    y1:single;
    s1:string;
    bool1:boolean;
    can0:integer;
begin

  // panelgrafico h = 564;

  h1:=panelTemporal.Height div TotalGraficos;

  if GrafAtual>TotalGraficos then GrafAtual:=TotalGraficos;

  for i1:=1 to 8 do
    With GrfArray[i1]^ do
    begin

      Visible:= (i1<=TotalGraficos);

      if i1<=TotalGraficos then
      begin

        ClearVariable(0);
        LastX:=401;
        VariableLastX:=401;
        if can_ass_graf[i1]>0 then can0:= LstCanaisAtivos[can_ass_graf[i1]] else can0:=0;
        str(can0:3,s1);
        AreaBottom:=a_bott[TotalGraficos]/1000;
        AreaTop   :=a_top [TotalGraficos]/1000;
        Height:=h1;
        Top:=1+ (i1-1)*h1;
        width:=PanelTemporal.width;

        if TotalGraficos=1 then y1:=0.015 else y1:=(TotalGraficos+1)/100;

        if can0=0 then bool1:=false
        else bool1:=conf_system^.canais_ad[can0].ativo;

        CaptionID:=0;  CaptionY:=y1;
        if bool1 then
        begin
          with conf_system^.canais_ad[can0] do
          begin
            Caption:=s1+' . ('+canal.mnemo+') '+canal.nome + '[ '+canal.unid+']';
            if i1=GrafAtual then Caption:=Caption+' - (Atual)';
            TrackDisplayMax := disp_lim[1]; //  canal.escala_v10;
            TrackDisplayMin := disp_lim[2]; // -canal.escala_v10;
          end;
        end
        else
        begin
          Caption:=' . [ ]';
          if i1=GrafAtual then Caption:=Caption+' - (Atual)';
          TrackDisplayMax := 10;
          TrackDisplayMin := -10;
        end;
        CaptionID:=1;  CaptionY:=y1;
      end;
    end;

  ScrollBar1.LargeChange:=TotalGraficos;

  AtualizarValoresGraficos;

end;




//*****************************************************************************
//
//

Procedure TJanelaAquisicao.AtualizarDigitalAtual(ativar:boolean);
var cn1:integer;
    s1,s2:string;
    cl1,cl2:tColor;

begin
  if DispAtual=0 then exit;
  cn1:=ScrollBar1.position+DispAtual;
  str(cn1:3,s1);

  str(dispAtual:2,s2); if (dispAtual<10) then s2[1]:='0';

  cl2:=clblack;
  with conf_system^.canais_Ad[cn1] do
  begin
    if ativar then cl1:= cllime
    else
    begin
      cl1:=clBtnFace;
      if not ativo then cl2:= clwhite;
    end;
    TLabel(FindComponent('DigDescricao'+s2)).Caption := s1+'. '+canal.mnemo;

    if ativar then
      if (canal.tipo_modulo in [1,2,5,10]) then BtnCalibra.Value:=(calib_ativa>0);
  end;

  TPanel(FindComponent('Panel'+s2)).color  := cl1;
  with TLabel(FindComponent('DigDescricao'+s2)).Font do
  begin
    color  := cl2;
    if ativar then style := Style + [fsbold] else Style:=Style-[fsbold];
  end;
end;



//*****************************************************************************
//
//

Procedure TJanelaAquisicao.AtualizarGraficoAtual(ativar:boolean);
var s1:string;
    bool1:boolean;
    can0:integer;
begin
  With GrfArray[GrafAtual]^ do
  begin
    can0:= LStCanaisAtivos[can_ass_graf[GrafAtual]];

    str(can0:3,s1);

    if can0=0 then bool1:=false
    else bool1:=conf_system^.canais_ad[can0].ativo;

    CaptionID:=0;
    if bool1 then
    begin
      with conf_system^.canais_ad[can0] do
      begin
        Caption:=s1+' . ('+canal.mnemo+') '+canal.nome + '[ '+canal.unid+']';
        if ativar then Caption:=Caption+' - (Atual)';
        TrackDisplayMax := disp_lim[1]; //  canal.escala_v10;
        TrackDisplayMin := disp_lim[2]; // -canal.escala_v10;

        if ativar then
          if (canal.tipo_modulo in [1,2,5,10]) then BtnCalibra.Value:=(calib_ativa>0);

      end;
    end
    else
    begin
      Caption:=' . [ ]';
      if ativar then Caption:=Caption+' - (Atual)';
      TrackDisplayMax := 10;
      TrackDisplayMin := -10;
    end;
    CaptionID:=1;

  end;
end;


Procedure TJanelaAquisicao.Atualizardescricao(cn1:byte);
var s1:string;
    bool1:boolean;
    can0:integer;
begin
  With GrfArray[cn1]^ do
  begin
    can0:= LStCanaisAtivos[can_ass_graf[cn1]];

    str(can0:3,s1);

    if can0=0 then bool1:=false
    else bool1:=conf_system^.canais_ad[can0].ativo;

    CaptionID:=0;
    if bool1 then
    begin
      with conf_system^.canais_ad[can0] do
      begin
        Caption:=s1+' . ('+canal.mnemo+') '+canal.nome + '[ '+canal.unid+']';
        TrackDisplayMax := disp_lim[1];  //  canal.escala_v10;
        TrackDisplayMin := disp_lim[2];  // -canal.escala_v10;
      end;
    end
    else
    begin
      Caption:=' . [ ]';
      TrackDisplayMax := 10;
      TrackDisplayMin := -10;
    end;
    CaptionID:=1;
  end;
end;



//*****************************************************************************
//
//
procedure TJanelaAquisicao.PrepararJanela;
begin
  timer1.Enabled:=false;
  PanelDigital.Visible := (TipoDisplay>0);
  PanelTemporal.Visible:= (TipoDisplay=0);
  BtnEscalas.Visible   := (TipoDisplay=0);
  BtnMaisGrf.Enabled   := (TipoDisplay=0);
  BtnMenosGrf.Enabled  := (TipoDisplay=0);

  BtnCalibra.Visible:= Aquisicao_Spectra;

  BtnCalNeg.Visible:=(SerialST9000.Total_Racks>0);

  if BtnCalNeg.Visible then CondGroup.Height:=126 else CondGroup.Height:=96;

  if TipoDisplay=0 then PrepararDisplayGrafico else PrepararDisplayDigital;

  timer1.Enabled:=true;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.AtualizarValoresGraficos;
var
  i1,i2,i3:integer;
//  dat1:data_arr;
  s1:string;
  r1:single;
  valores:single_arr128;

begin

  if Aquisicao_Spectra then ControleAquisicao.Ler_dados_AD(valores)     // retorna em -1 a 1
  else LerDadosHBM(valores);

  for i1:=1 to TotalGraficos do
  begin
    if can_ass_graf[i1]>0 then
    begin
      i3:=LstCanaisAtivos[can_ass_graf[i1]];
      if i3>0 then
      begin
        if conf_system^.canais_ad[i3].ativo then
        begin
          if Aquisicao_Spectra then
          begin
            with conf_system^.canais_ad[i3].canal do
            begin
              if tipo_modulo =3 then r1:=conv_volt_temper_real(tp_termopar,valores[i3])
              else r1:=valores[i3]*escala_v10*conv_factor;
              GrfArray[i1].AddY(0,r1);
            end;
          end
          else
          begin
            r1:= valores[i3];
            GrfArray[i1].AddY(0,r1);
          end;

          str(r1:12:3,s1);
          GrfArray[i1].CaptionID:=1;
          GrfArray[i1].Caption:=s1;
        end;
      end;  
    end;
  end;
end;





//*****************************************************************************
//
//
procedure TJanelaAquisicao.AtualizarValoresDigitais;
var
  i1,i2:integer;
  s1:string;

//  Volts0,Valor0:data_arr; //single_arr128;

//  dat1:data_arr;
  valores,Volts0,Valor0:single_arr128;

begin

  if Aquisicao_Spectra then
  begin
    ControleAquisicao.Ler_dados_AD(valores);     // retorna em volts

    Volts0:=valores;
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
    begin
      with conf_system^.canais_ad[i1] do
      begin
        if (canal.tipo_modulo =3) and ativo then Valor0[i1]:=conv_volt_temper_real(canal.tp_termopar,valores[i1])
        else Valor0[i1]:=valores[i1]*canal.escala_v10*canal.conv_factor;
      end;
      Volts0[i1]:=Volts0[i1]*10;
    end;

  end
  else
  begin
    LerDadosHBM(valores);

    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
    begin
      with conf_system^.canais_ad[i1] do
      begin
        Volts0[i1]:= valores[i1]*10/(canal.escala_v10*canal.conv_factor);
        Valor0[i1]:=valores[i1];
      end;
    end;
  end;


  if TipoDisplay=2 then
  begin
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
    begin
      if Min0[i1]>Valor0[i1] then Min0[i1]:=Valor0[i1];
      if Max0[i1]<Valor0[i1] then Max0[i1]:=Valor0[i1];
    end;
  end;

  LastVal:=Valor0;

  for i1:=1 to 32 do
  begin
    i2:=ScrollBar1.Position+i1;

    if conf_system^.canais_AD[i2].ativo then
    begin
      if TipoDisplay=2 then
      begin
        str(Min0[i2]:10:3,s1);     MinVal[i1]^.Caption:=s1;
        str(Max0[i2]:10:3,s1);     MaxVal[i1]^.Caption:=s1;
      end
      else
      begin
        str(Volts0[i2]:6:2,s1);     DigVolts[i1]^.Caption:=s1+' V ';
        str(Valor0[i2]:10:3,s1);    DigValor[i1]^.Caption:=s1;
      end;
    end
    else
    begin
      if TipoDisplay=2 then
      begin
        MinVal[i1]^.Caption:=' ';
        MaxVal[i1]^.Caption:=' ';
      end
      else
      begin
        DigVolts[i1]^.Caption:='V ';
        DigValor[i1]^.Caption:=' ';
      end;
    end;
  end;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.PrepararListaCanais;
var i1:integer;
    s1:string;
begin
  SelecionarCanalLista.ListaCanais.Items.Clear;

  TotCanaisAtivos:=0;
  for i1:=1 to MAX_CANAIS_AD_ATIVOS do
  begin
    LstCanaisAtivos[i1]:=0;
    if conf_system^.canais_ad[i1].ativo then
    begin
      inc(TotCanaisAtivos);
      LstCanaisAtivos[TotCanaisAtivos]:=i1;
      with conf_system^.canais_ad[i1].canal do
        SelecionarCanalLista.ListaCanais.Items.Add(mnemo+' - '+Nome+' ['+unid+']');
    end;
  end;

  for i1:=1 to 8 do
    if i1<=TotCanaisAtivos then can_ass_graf[i1]:=i1 else Can_ass_graf[i1]:=0;

  Str(TotCanaisAtivos:3,s1);           LbTotA.Caption:=s1;
  Str(Total_Canais_Detectados:3,s1);   LbTotC.Caption:=s1;
end;

//*****************************************************************************
//
//
procedure TJanelaAquisicao.executar;
var i1,i2,n1:integer;
    bool1:boolean;
    ADTot:integer;
    ADSeq:integer_arr128;


begin
  top:=50;
  left:=50;
  BtnGlobal.value:=false;
  BtnCalibra.Value:=false;
  StatusTeste:=0;
  TotalGraficos:=1;
  TipoDisplay:=0;

  OffsDig:=0;
  DispAtual:=1;
  GrafAtual:=1;

  new(tstHead);
  inicializar_header_file(1,tstHead);

  if Aquisicao_Spectra then
  begin
    // preparo a possivel existencia dos racks ST9000
    SerialST9000.detectar_racks;

    n1:=0;
    for i1:=1 to TotalRacks_ST7000 do
      for i2:=0 to 7 do
        if (cpu_e2p[Rack_Ass[i1]-1].tipo[i2] in [9]) and (n1<4)then inc(n1);

    ConfigurarAD1.Total_Mux:=n1;
    ConfigurarAD1.Acertar_Racks_ST9000;

  // impor a sequencia de aquisicao
    ADTot:=0;
    fillchar(ADSeq,sizeof(ADSeq),0);
    for i1:=1 to MAX_CANAIS_AD do
    begin
      conf_system^.canais_ad[i1].Calib_ativa:=0;  // sempre cancelo a calibracao
      if (conf_system^.canais_ad[i1].ativo) then
      begin
        inc(ADTot);
        ADSeq[ADTot]:=i1;

        conf_system^.canais_ad[i1].seq_ad:=ADTot;
      end;
    end;

    configurar_canais_rack;

    if first_conf_Rack then
    begin
      SerialST9000.configurar_Canais_ST9000;
      first_conf_Rack:=false;
    end;

    PrepararListaCanais;
    ScrollBar1.SmallChange:=1;
    ScrollBar1.Max:=TotCanaisAtivos;

    ControleAquisicao.Iniciar_Consulta_AD;
    ControleAquisicao.Preparar_Seq_AD(ADTot,ADSeq);

    BtnRainflow.Visible:=RealTime_Rainflow;

{    Iniciar_Aquisicao(1000,0);
    sleep(100);
    Terminar_Aquisicao(true);

    Iniciar_Aquisicao(300,0); }
  end
  else
  begin
  // impor a sequencia de aquisicao
    n1:=1;
    for i1:=1 to MAX_CANAIS_AD do
    begin
      conf_system^.canais_ad[i1].Calib_ativa:=0;  // sempre cancelo a calibracao
      if (conf_system^.canais_ad[i1].ativo) then
      begin
        conf_system^.canais_ad[i1].seq_ad:=n1;
        inc(n1);
      end;
    end;

    DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
    crono(20);

    bool1 := Configurar_Canais_Rack_HBM;
    if bool1 then
    begin
      crono (50);
      PrepararAquisicaoHBM;

      IniciarAquisicaoHBM(30,0);
    end;
    crono (-1);
    if not bool1 then exit;
    
    PrepararListaCanais;
    ScrollBar1.SmallChange:=1;
    ScrollBar1.Max:=TotCanaisAtivos;

  end;

  PrepararJanela;

  Min0:=LastVal;
  Max0:=LastVal;

  Label1.Visible :=false;  NomeArquivo.Visible:=false;
  Label2.Visible :=false;  DataInicio.Visible:=false;
  Label3.Visible :=false;  LbDuracao.Visible:=false;      LbPorc.Visible:=false;
  Label12.Visible:=false;  LbPontos.Visible:=false;
  Label13.Visible:=false;  Label17.Visible:=false;
  LbProg.Visible :=false;

  ind1:=0;

  Timer1.Enabled:=true;

  ShowModal;

  Timer1.Enabled:=false;

  if Aquisicao_Spectra then
  begin
    ControleAquisicao.Terminar_Consulta_AD;
//    Terminar_Aquisicao(true);
    for i1:=1 to TotalRacks_ST7000 do Acionar_Global(Rack_ASS[i1],false);
    SerialST9000.fechar_racks;
  end
  else
  begin
    TerminarAquisicaoHBM;
    EncerrarInterfaceHBM;
  end;


  dispose(tstHead);
end;



//*****************************************************************************
//
//
procedure TJanelaAquisicao.Timer1Timer(Sender: TObject);
var i1,i2:integer;
    tm2:TDateTime;
    s1,s2:string;
begin
  inc(Aux_Timer);
  if Em_Timer and (Aux_Timer<10) then exit
  else Em_Timer:=true;
  inc(ind1);

  if not Aquisicao_Spectra then Ler_Dados_HBM;

  if TipoDisplay=0 then AtualizarValoresGraficos else AtualizarValoresDigitais;

  if StatusTeste=2 then // devo checar o buffer para salvar os dados p/ disco
  begin

    if (AD_Save<>AD_nBuff) then
    begin
      timer1.Enabled:=false;

      s1:=conf_system^.fName;
      if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+s1;
      if reset_file(tstFile,s1,true) then
      begin
        if not seek_file(tstFile,fileSize(tstFile),s1,true) then TesteTerminado:=true
        else
        begin

          repeat
            if Aquisicao_Spectra then Blockwrite(tstFile,AD_Buffer[AD_Save]^,sizeof(AD_Buffer[AD_Save]^))
            else Blockwrite(tstFile,HBM_dados[AD_Save]^,sizeof(HBM_Dados[AD_Save]^));
            inc(nb01);

            i1:=ioresult;
            if i1<>0 then
            begin
              mensagem_erro(i1,'Erro acessando arquivo:',conf_system^.fname);

            // devo abortar o teste

            end;
            inc(AD_Save);
            if AD_Save>TOTAL_BUFFERS_AD then AD_Save:=1;
          until (AD_Save=AD_nBuff);

//          str(pontos_transferidos:10,s1);
//          LbPontos.Caption:=s1;

          tstHead^.np:= Pontos_Transferidos; // div (SIZE_BUFF_AD div tstHead^.nc);
          if not escrever_header (tstFile,tstHead,conf_system^.fName,true) then TesteTerminado:=true;
        end;
        close_file(tstFile);
      end
      else TesteTerminado:=true;

      Timer1.enabled:=true;

    end;

    if (Pontos_transferidos<>Last_Pontos) then
    begin
      Last_pontos:=Pontos_transferidos;
      Satura_Pontos:=0;
    end
    else
    begin
      inc(satura_pontos);
      if (satura_pontos>100) then // espero 10 segundos para dar erro
      begin
        timer1.Enabled:=false;
        mensagem_erro(2501,'Erro na Comunicação com o Rack.','Favor Verificar.');
        timer1.Enabled:=true;
      end;
    end;

    str(pontos_transferidos:10,s1);
    LbPontos.Caption:=s1;

    tm2:=now;
    tm2:=tm2-TimeIni;
    i1:=round(24*3600*tm2);
    i2:=i1 div 3600;     str(i2:2,s1);   if (i2<10) then s1[1]:='0';     i1:=i1 - i2*3600;
    i2:=i1 div 60;       str(i2:2,s2);   if (i2<10) then s2[1]:='0';     s1:=s1+':'+s2;
    i1:=i1 - i2*60;      str(i1:2,s2);   if (i1<10) then s2[1]:='0';     s1:=s1+':'+s2;

    LbDuracao.Caption:=s1;
  end;

  if TesteTerminado and (StatusTeste=3) then // só saio aqui se tiver abortado na thread
  begin
    beep;
    BtnTerminarClick(Sender);
  end;

  Aux_Timer:=0;
  Em_Timer:=false;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.ScrollBar1Change(Sender: TObject);
var i1,i2:integer;
begin
  if TipoDisplay=0 then
  begin
    if BtnGlobal.Value then
    begin

      for i1:=1 to TotalGraficos do
      begin
        i2:=can_ass_graf[i1];
        can_ass_graf[i1]:=ScrollBar1.Position+i1;
        if can_ass_graf[i1]>128 then can_ass_graf[i1]:=i2;
        Atualizardescricao(i1);

        With GrfArray[i1]^ do
        begin
          ClearVariable(0);
          LastX:=401;
          VariableLastX:=401;
        end;
      end;
      AtualizarGraficoAtual(true);
    end
    else
    begin
      can_ass_graf[GrafAtual]:=ScrollBar1.Position+1;
      AtualizarGraficoAtual(true);

      for i1:=1 to TotalGraficos do
        With GrfArray[i1]^ do
        begin
          ClearVariable(0);
          LastX:=401;
          VariableLastX:=401;
        end;
    end;
  end
  else
  begin
    PrepararJanela;
    OffsDig:=ScrollBar1.Position;
  end;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.BtnFreqClick(Sender: TObject);
begin
  Frequencia_Teste.executar;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.BtnMaisGrfClick(Sender: TObject);
begin
  if TotalGraficos<8 then
  begin
    inc(TotalGraficos);
    PrepararDisplayGrafico;
  end;
end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.BtnMenosGrfClick(Sender: TObject);
begin
  if TotalGraficos>1 then
  begin
    dec(TotalGraficos);
    PrepararDisplayGrafico;
  end;

end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.AlterarDisplay(Sender: TObject);
begin

  TipoDisplay:=(Sender as TBitBtn).tag;

  Min0:=lastVal;
  Max0:=lastVal;

  with ScrollBar1 do
  begin
    if TipoDisplay=0 then
    begin
      OffsDig:=Position;

      Position:=can_ass_graf[GrafAtual]-1;
      Max:=MAX_CANAIS_AD_ATIVOS;
      LargeChange:= TotalGraficos;
      Smallchange:=1;

    end
    else
    begin
      Position:=OffsDig;
      Max:=96;
      LargeChange:= 32;
      Smallchange:=4;
    end;
  end;
  PrepararJanela;

end;

//*****************************************************************************
//
//
function TJanelaAquisicao.PrepararInicioTeste:boolean;
var
  bool1,bool2:boolean;
  i0,i1:integer;
  s1:string;

begin
  PrepararInicioTeste:=false;

  i0:=0;     bool1:=false;   bool2:=false;
  for i1:=1 to MAX_CANAIS_AD do
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        inc(i0);
        tstHead^.desc_can[seq_ad]:=canal;
        if (canal.tipo_modulo in [1,2,10]) and (Calib_ativa>0) then bool1:=true;
        if (canal.tipo_modulo = 10) and (not canal.gage_ok) then bool2:=true;
      end;
    end;

  if (i0=0) then
  begin
    mensagem_erro(2500,'Nenhum Canal Ativo para teste.','');
    exit;
  end;
  if bool1 then
    if not confirmar_acao('Existem canais com a Calibração aplicada.','','Continuar?') then exit;

  if bool2 then
    if not confirmar_acao('Existem canais ST9000 não Calibrados.','','Continuar?') then exit;

  if conf_system^.freq_amost>(MAX_FREQ_AMOSTRAGEM/i0) then Conf_system^.Freq_amost:=round(MAX_FREQ_AMOSTRAGEM/i0);

  if PrepararTeste.executar then
  begin

    if Aquisicao_Spectra then
    begin
      tstHead^.ident :='RPCWI1';
      FreqTeste:=conf_system^.freq_amost
    end
    else
    begin
      tstHead^.ident :='RPCWR1';
      FreqTeste:=conf_system^.freq_amost;
      if conf_system^.Reamostrar_Arq then
      begin
        for i1:=1 to TOT_SAMPLE_RATE do
          if FreqTeste<=VALID_SAMPLE_RATE[i1] then
          begin
            FreqTeste:=VALID_SAMPLE_RATE[i1];
            break;
          end;
      end;
    end;

    tstHead^.pt_frame:=pt_calc_freq[conf_system^.npt_frame];
    tstHead^.nc:=i0;
    tstHead^.freq_amo:=FreqTeste;
    tstHead^.dt:=1/tstHead^.freq_amo;
    tstHead^.df:=tstHead^.freq_amo/tstHead^.pt_frame;

    s1:=conf_system^.fName;
    if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+s1;
    if not rewrite_file(tstFile,s1,true) then exit;

    if not escrever_header  (tstFile,tstHead,conf_system^.fName,true) then
    begin
      close_file(tstFile);
      erase_file(s1);
    end
    else close_file(tstFile); //por segurança mantenho o arquivo sempre fechado para não perder os dados


    BtnConfigurar.Enabled:=false;
    BtnFreq.Enabled:=false;

    BtnPreparar.Caption:='Iniciar Teste';
    NomeArquivo.Caption:=conf_system^.fName;
    Label1.Visible:=true;  NomeArquivo.Visible:=true;

    if not Aquisicao_Spectra then // vou programar para no start ser rapido
    begin
      TerminarAquisicaoHBM;
      Timer1.Enabled:=false;
      crono(0);
      DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
      PrepararAquisicaoHBM;
      crono(50);
      IniciarAquisicaoHBM(30,0);

      crono(-1);
      Timer1.Enabled:=true;
    end;

    PrepararInicioTeste:=true;
  end;


end;



//*****************************************************************************
//
//
procedure TJanelaAquisicao.BtnPrepararClick(Sender: TObject);
var i1:integer;
    s1:string;

begin
  case StatusTeste of
    0:if not PrepararInicioTeste then exit;
    1:begin

        BtnPreparar.Enabled:=false;

        DataInicio.Caption:=DateToStr(Now)+'-'+TimeToStr(Now);
//        HoraInicio.Caption:=TimeToStr(Now);
        LbDuracao.caption:='00:00:00';
        Label2.Visible:=true;  DataInicio.Visible:=true;
        Label3.Visible:=true;  LbDuracao.Visible:=true;
        Label12.Visible:=true; LbPontos.Visible:=true;
        Label17.Visible:=true;

        Label13.Visible:=conf_system^.dur_teste>0; // (Total_pontos_Aquisicao<800000000);
        LbProg.Visible :=conf_system^.dur_teste>0; // (Total_pontos_Aquisicao<800000000);
        LbPorc.Visible:= conf_system^.dur_teste>0;

        TimeIni:=Now;

        if Aquisicao_Spectra then
        begin
          i1:=round(conf_system^.dur_teste*conf_system^.freq_amost);
          if not Iniciar_Aquisicao(conf_system^.freq_amost,i1) then
          begin
            mensagem_erro(2200,'Erro Iniciando Teste','Verifique as configurações.');
            exit;
          end;
        end
        else
        begin
          i1:=round(conf_system^.dur_teste*FreqTeste);
          IniciarAquisicaoHBM(FreqTeste,i1);
        end;
        nb01:=0;

        str(Total_Pontos_aquisicao:10,s1);
        LbProg.Caption:=s1;
        LbPontos.Caption:='0';
      end;
  end;
  inc(StatusTeste);
end;



//*****************************************************************************
//
//

procedure TJanelaAquisicao.BtnTerminarClick(Sender: TObject);
var s1:string;
    bool1,b2:boolean;
    i1:integer;
begin
  Timer1.Enabled:=false;

  if Aquisicao_Spectra then Terminar_Aquisicao(false)
  else TerminarAquisicaoHBM;

  if StatusTeste=0 then
  begin
    ModalResult:=MrOk;
    Exit;
  end;

  s1:=conf_system^.fName;
  if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+s1;

  if StatusTeste >= 2 then // salvar os dados do teste
  begin

    StatusTeste:=0;

    if reset_file(tstFile,s1,true) then
    begin
      if not seek_file(tstFile,fileSize(tstFile),s1,true) then
      begin
        TesteTerminado:=true;
        close_file(tstFile);
      end
      else
      begin
        if (AD_Save<>AD_nBuff) then
        begin
          repeat
//            Blockwrite(tstFile,AD_Buffer[AD_Save]^,sizeof(AD_Buffer[AD_Save]^));
            if Aquisicao_Spectra then Blockwrite(tstFile,AD_Buffer[AD_Save]^,sizeof(AD_Buffer[AD_Save]^))
            else Blockwrite(tstFile,HBM_dados[AD_Save]^,sizeof(HBM_Dados[AD_Save]^));

            inc(nb01);

            i1:=ioresult;
            if i1<>0 then
            begin
              mensagem_erro(i1,'Erro acessando arquivo:',conf_system^.fname);
              break;
            end;
            inc(AD_Save);
            if AD_Save>TOTAL_BUFFERS_AD then AD_Save:=1;
          until (AD_Save=AD_nBuff);
        end;

//        Blockwrite(tstFile,AD_Buffer[AD_Save]^,sizeof(AD_Buffer[AD_Save]^)); // salvo o atual
        if Aquisicao_Spectra then Blockwrite(tstFile,AD_Buffer[AD_Save]^,sizeof(AD_Buffer[AD_Save]^))
        else Blockwrite(tstFile,HBM_dados[AD_Save]^,sizeof(HBM_Dados[AD_Save]^));

        inc(nb01);
        i1:=ioresult;
        if i1<>0 then
        begin
          mensagem_erro(i1,'Erro acessando arquivo:',conf_system^.fname);
        end;

        tstHead^.np:=Pontos_Transferidos;

        ConfirmarDescricao.executar(conf_system^.descricao);
        tstHead^.descricao:=conf_system^.descricao;
        bool1:=escrever_header  (tstFile,tstHead,conf_system^.fName,true);
        close_file(tstFile);

        if conf_system^.Reamostrar_Arq then
        begin
          b2:=erase_file('provisorio.rsp');
          if ReamostrarArquivo.executar(false,conf_system^.fName,'provisorio.rsp',conf_system^.freq_amost) then
          begin
            b2:=erase_file(conf_system^.fName);
            b2:=rename_file('provisorio.rsp',conf_system^.fName);
          end;
        end;
      end;
    end;
  end
  else bool1:=false;

  if not bool1 then erase_file(s1);

  if tstHead^.freq_amo<35 then reamostrar_arquivo_lowFreq(s1);

  if Aquisicao_Spectra then
  begin
//    Iniciar_Aquisicao(300,0)
  end
  else
  begin
//    PrepararAquisicaoHBM;
    IniciarAquisicaoHBM(30,0);
  end;

  BtnPreparar.Caption:='Preparar Teste';
  BtnPreparar.Enabled:=true;
  BtnTerminar.Enabled:=true;

  Label1.Visible:=false;  NomeArquivo.Visible:=false;
  Label2.Visible:=false;  DataInicio.Visible:=false;
  Label3.Visible:=false;  LbDuracao.Visible:=false;      LbPorc.Visible:=false;
  Label12.Visible:=false; LbPontos.Visible:=false;
  Label13.Visible:=false;  Label17.Visible:=false;
  LbProg.Visible:=false;

  BtnConfigurar.Enabled:=true;
  BtnFreq.Enabled:=true;
  BtnPreparar.SetFocus;

  StatusTeste:=0;

  Timer1.Enabled:=true;

end;


//*****************************************************************************
//
//
procedure TJanelaAquisicao.FormResize(Sender: TObject);
begin
  PrepararJanela;
end;


//*****************************************************************************
//
procedure TJanelaAquisicao.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  if NewHeight<595 then NewHeight:=595;
  if NewWidth<756 then NewWidth:=756;
end;

//*****************************************************************************
//
procedure TJanelaAquisicao.Grafico1Click(Sender: TObject);
var i1:integer;
begin
  i1:= (Sender as TStrip).tag+1;
  if can_ass_graf[i1]=0 then exit;
  AtualizarGraficoAtual(false);
  GrafAtual:=i1;
  AtualizarGraficoAtual(True);
  ScrollBar1.Position:=can_ass_graf[GrafAtual]-1;
end;

//*****************************************************************************
//
procedure TJanelaAquisicao.BtnAutoBalClick(Sender: TObject);
var cn1:integer;

begin
  if BtnCalibra.Value then
    if not confirmar_acao('Calibracao Aplicada.','','Continua Balanceamento?') then exit;

  Timer1.Enabled:=false;

  if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]] else cn1:= ScrollBAr1.Position+DispAtual;

  ConfigurarAD1.AplicarAutoBalance(BtnGlobal.Value,cn1);

  Timer1.Enabled:=true;

{
  if BtnGlobal.Value then
  begin
    for i1:=1 to TotalRacks_ST7000 do
      Aplicar_AutoBalance(Rack_Ass[i1],1,1,BtnGlobal.Value);

    SerialST9000.Autobalance(1,true);

    delay_joao(5000);
    Atualizar_Autobalance;
  end
  else
  begin
    if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]] else cn1:= ScrollBAr1.Position+DispAtual;
    if cn1=0 then bool1:=false else bool1:=conf_system^.canais_ad[cn1].ativo;
    if not bool1 then exit;
    with conf_system^.canais_ad[cn1] do
    begin
      if multi_rack then
      begin
        if bloq_remoto then mensagem_erro(765,'Canal Bloqueado na Configuracao.','')
        else
        begin
          if canal.tipo_modulo=9 then
          begin
            if ConfigurarAD1.Rk_ST9000[rack1,modulo1]>0 then
              SerialST9000.Autobalance(ConfigurarAD1.Rk_ST9000[rack1,modulo1],canal_1,false);
          end
          else
          begin
            Aplicar_AutoBalance(rack1,modulo1,canal_1,BtnGlobal.Value);

            if BtnGlobal.Value then delay_joao(3000) else delay_joao(500);
            Atualizar_AutoBalance;
          end;
        end;
      end
      else
      begin
      end;
    end;
  end;}
end;

//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.Atualizar_Autobalance;
var cn1:integer;
begin
  if BtnGlobal.Value then Ler_Registro_Racks(false)
  else
  begin
    if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]]
    else cn1:= ScrollBar1.Position+DispAtual;
    with conf_system^.canais_ad[cn1] do rd_e2p_cfg(rack1-1,modulo1-1);
  end;
end;

//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.Atualizar_Cal_Status(glb0:boolean; cn1:integer);
var i1:integer;
    cl1:TColor;
begin
  if Glb0 then
  begin
    for i1:=1 to 32 do
    begin
      with conf_system^.canais_Ad[ScrollBar1.Position+i1] do
      begin
        if active then
        begin
          cl1:=0;
          if (canal.tipo_modulo in [1,2,5,10]) then
          begin
            if (Calib_ativa>0) then cl1:=clLime else cl1:=clSilver;
          end;
          if cl1>0 then
          begin
            case i1 of
               1:CalStat01.Color:=cl1;
               2:CalStat02.Color:=cl1;
               3:CalStat03.Color:=cl1;
               4:CalStat04.Color:=cl1;
               5:CalStat05.Color:=cl1;
               6:CalStat06.Color:=cl1;
               7:CalStat07.Color:=cl1;
               8:CalStat08.Color:=cl1;
               9:CalStat09.Color:=cl1;
              10:CalStat10.Color:=cl1;
              11:CalStat11.Color:=cl1;
              12:CalStat12.Color:=cl1;
              13:CalStat13.Color:=cl1;
              14:CalStat14.Color:=cl1;
              15:CalStat15.Color:=cl1;
              16:CalStat16.Color:=cl1;
              17:CalStat17.Color:=cl1;
              18:CalStat18.Color:=cl1;
              19:CalStat19.Color:=cl1;
              20:CalStat20.Color:=cl1;
              21:CalStat21.Color:=cl1;
              22:CalStat22.Color:=cl1;
              23:CalStat23.Color:=cl1;
              24:CalStat24.Color:=cl1;
              25:CalStat25.Color:=cl1;
              26:CalStat26.Color:=cl1;
              27:CalStat27.Color:=cl1;
              28:CalStat28.Color:=cl1;
              29:CalStat29.Color:=cl1;
              30:CalStat30.Color:=cl1;
              31:CalStat31.Color:=cl1;
              32:CalStat32.Color:=cl1;
            end;
          end;
        end;
      end;
    end;
  end
  else
  begin
    if TipoDisplay=0 then
    begin

    end
    else
    begin
      if cn1>0 then
      begin
        with conf_system^.canais_Ad[ScrollBar1.Position+cn1] do
        begin
          if active then
          begin
            cl1:=0;
            if (canal.tipo_modulo in [1,2,5,10]) then
            begin
              if (Calib_ativa>0) then cl1:=clLime else cl1:=clSilver;
            end;
            if cl1>0 then
            begin
              case cn1 of
                 1:CalStat01.Color:=cl1;
                 2:CalStat02.Color:=cl1;
                 3:CalStat03.Color:=cl1;
                 4:CalStat04.Color:=cl1;
                 5:CalStat05.Color:=cl1;
                 6:CalStat06.Color:=cl1;
                 7:CalStat07.Color:=cl1;
                 8:CalStat08.Color:=cl1;
                 9:CalStat09.Color:=cl1;
                10:CalStat10.Color:=cl1;
                11:CalStat11.Color:=cl1;
                12:CalStat12.Color:=cl1;
                13:CalStat13.Color:=cl1;
                14:CalStat14.Color:=cl1;
                15:CalStat15.Color:=cl1;
                16:CalStat16.Color:=cl1;
                17:CalStat17.Color:=cl1;
                18:CalStat18.Color:=cl1;
                19:CalStat19.Color:=cl1;
                20:CalStat20.Color:=cl1;
                21:CalStat21.Color:=cl1;
                22:CalStat22.Color:=cl1;
                23:CalStat23.Color:=cl1;
                24:CalStat24.Color:=cl1;
                25:CalStat25.Color:=cl1;
                26:CalStat26.Color:=cl1;
                27:CalStat27.Color:=cl1;
                28:CalStat28.Color:=cl1;
                29:CalStat29.Color:=cl1;
                30:CalStat30.Color:=cl1;
                31:CalStat31.Color:=cl1;
                32:CalStat32.Color:=cl1;
              end;
            end;
          end;
        end;
      end;
    end;
  end;

end;

procedure TJanelaAquisicao.BtnCalibraClick(Sender: TObject);
var cn1,opt1:integer;
begin
  if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]] else cn1:= ScrollBar1.Position+DispAtual;
  if BtnCalibra.Value then opt1:=1 else opt1:=0;
  ConfigurarAD1.AplicarCalibracao(opt1,BtnGlobal.Value,cn1);
  if TipoDisplay=1 then atualizar_cal_Status(BtnGlobal.Value,DispAtual);
end;

//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.BtnConfigurarClick(Sender: TObject);
var bool1:boolean;
    cn1,opt1:integer;
begin

  if Aquisicao_Spectra then
  begin
//    Terminar_Aquisicao(true);
    if BtnCalibra.Value then  // vou cancelar a calibracao
    begin
      BtnCalibra.Value:=false;
      if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]] else cn1:= ScrollBar1.Position+DispAtual;
      if BtnCalibra.Value then opt1:=1 else opt1:=0;
      ConfigurarAD1.AplicarCalibracao(opt1,BtnGlobal.Value,cn1);
      if TipoDisplay=1 then atualizar_cal_Status(BtnGlobal.Value,DispAtual);
    end;

  end
  else
  begin
    Timer1.Enabled:=false;
    TerminarAquisicaoHBM;
    bool1:=CheckSynchronize(5);
//    cn1:=WakeMainThread;
  end;


  bool1:=BtnGlobal.Value;
  ConfigurarAD1.Executar(bool1);
  BtnGlobal.Value:=bool1;

  PrepararListaCanais;
  PrepararJanela;

  if Aquisicao_Spectra then
  begin
//    Iniciar_Aquisicao(300,0)
  end
  else
  begin
    crono(50);
    DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
    PrepararAquisicaoHBM;
    IniciarAquisicaoHBM(30,0);
    crono(-1);
    Timer1.Enabled:=true;
  end;
end;


//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.BtnGlobalClick(Sender: TObject);
var i1,opt1,cn1:integer;
begin
  if Aquisicao_Spectra then
  begin
    if BtnCalibra.Value then  // vou cancelar a calibracao
    begin
      BtnCalibra.Value:=false;
      if TipoDisplay=0 then cn1:=LstCanaisAtivos[can_ass_graf[GrafAtual]] else cn1:= ScrollBar1.Position+DispAtual;
      if BtnCalibra.Value then opt1:=1 else opt1:=0;
      ConfigurarAD1.AplicarCalibracao(opt1,not BtnGlobal.Value,cn1);
      if TipoDisplay=1 then atualizar_cal_Status(not BtnGlobal.Value,DispAtual);
    end;

    for i1:=1 to TotalRacks_ST7000 do
      Acionar_Global(Rack_ASS[i1],BtnGlobal.Value);
  end;
end;


//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.DescricaoCanalClick(Sender: TObject);
var cn1,i1:integer;
begin
  cn1:=(Sender as TLabel).tag;
  AtualizarDigitalAtual(false);
  DispAtual:=cn1;
  AtualizarDigitalAtual(true);

  for i1:=1 to TotCanaisAtivos do
    if LstCanaisAtivos[i1]=cn1 then
    begin
      can_ass_graf[GrafAtual]:=i1;     // alteracao solicitada pelo Aurelio  12/09/2002
      break;
    end;
end;


//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.GraficoDblClick(Sender: TObject);
var i1,i2:integer;
begin
  i2:=(Sender as TStrip).tag+1;
  i1:= SelecionarCanalLista.executar;
  if i1>0 then
  begin
    ScrollBar1.Position:=i1-1;
    can_ass_graf[i2]:=i1;
    AtualizarGraficoAtual(false);
    GrafAtual:=i2;
    AtualizarGraficoAtual(true);

    for i1:=1 to TotalGraficos do
      With GrfArray[i1]^ do
      begin
        ClearVariable(0);
        LastX:=401;
        VariableLastX:=401;
      end;

  end;
end;

//********************************************************************
//********************************************************************

procedure TJanelaAquisicao.BtnEscalasClick(Sender: TObject);
begin
  ConfigurarEscalasGraficos.executar;
  PrepararDisplayGrafico;
end;

procedure TJanelaAquisicao.BtnRainflowClick(Sender: TObject);
begin
  JanelaRainflow.executar;
end;

end.
