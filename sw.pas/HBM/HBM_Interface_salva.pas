unit HBM_Interface_salva;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleServer, catman_TLB, StdCtrls, Buttons, ComCtrls, Mask, Structure,
  ExtCtrls,ActiveX, SyncObjs;


const
  MaxDevType = 2;
  DevTypeDesc:array[0..MaxDevType] of string[12] = ('Desconhecido','MGCPlus','Spider8');
  DevTypeCode:array[0..MaxDevType] of integer    = (        0,     2000,        8);

  MaxCommType = 4;
  CommPortDesc:array[0..MaxCommType-1] of string[15] = ('Ethernet TCP-IP','USB','LPT1','LPT2');
  CommPortCode:array[0..MaxCommType-1] of integer    = (              100 , 200 ,   90 ,   91 );

//  HBM_MAX_BUFFERS = 64;
  HBM_MAX_PONTOS_BUFF = 5000;


type
//************************************
// janela de configuração da interface
//************************************
  TInterfaceHBM = class(TForm)
    Equipamento: TTabControl;
    NomeReferencia: TEdit;
    Label1: TLabel;
    DeviceType: TComboBox;
    InterfaceType: TComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    Address: TMaskEdit;
    BtnVerificar: TBitBtn;
    StatusCon: TStaticText;
    ModuloAtivo: TCheckBox;
    BtnListar: TBitBtn;
    BtnStart: TBitBtn;
    ValText: TStaticText;
    Timer1: TTimer;
    BtnStop: TBitBtn;
    BtnPreparar: TBitBtn;
    BtnDialog: TBitBtn;
    text1: TStaticText;
    Text2: TStaticText;
    Text3: TStaticText;
    TimerCmd: TTimer;
    procedure PrepararTab(Sender: TObject);
    procedure NomeReferenciaChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure InterfaceTypeChange(Sender: TObject);
    procedure EquipamentoDrawTab(Control: TCustomTabControl; TabIndex: Integer; const Rect: TRect; Active: Boolean);
    procedure DeviceTypeChange(Sender: TObject);
    procedure ModuloAtivoClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnVerificarClick(Sender: TObject);
    procedure AddressChange(Sender: TObject);
    procedure BtnListarClick(Sender: TObject);
    procedure BtnStartClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnStopClick(Sender: TObject);
    procedure BtnPrepararClick(Sender: TObject);
    procedure BtnDialogClick(Sender: TObject);
  private
    nao_alterar:boolean;

    valorc1:single;

     procedure DescricaoTabs(i1:integer);
    procedure AcertarCampoEndereco;
    procedure AtivarCampos;
  public


    function executar(var reg1:HBMConfigType):boolean;
  end;


var
  InterfaceHBM: TInterfaceHBM;

  HBM_AD_ok:boolean;
  HBM_Dados:array[1..TOTAL_BUFFERS_AD] of ptr_vetor_dados;


  // variaveis de teste

  LastAmo:integer;
  LastPos:integer;

//
// rotinas de acesso e configuração
//

procedure IniciarInterfaceHBM;
procedure EncerrarInterfaceHBM;


function ConectarEquipamentosHBM(reg1:HBMConfigType):boolean;

function ConfigurarCanalHBM (can1:integer):boolean;
function Configurar_Canais_Rack_HBM:boolean;



function  IniciarAquisicaoHBM(f_amost:single; npt:longint):boolean;
procedure TerminarAquisicaoHBM;

function AplicarAutobalanceHBM(nchn:integer):boolean; // ok
function Aplicar_CalibracaoHBM(nchn:integer; arr_chn:integer_arr128; ativar:boolean):boolean;
function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;

function  LerDadosHBM(var dat1:single_arr128):boolean;

function  LerStatusAquisicaoHBM(var npt:integer):byte;

procedure inicializar_HBM(var reg1:HBMConfigType);


implementation

uses HBM_Constantes;

{$R *.dfm}

type

  THBM_Read = class(TThread)    // Comandos
  private
    LastE:integer;
    buf0:OleVariant;
    vi,vf:OleVariant;
    d1:integer;   // contem o total de pontos lidos e passado para o CBFetch
    cn1:integer;  // contem o numero do canal a ser passado para o CBFetch

    s1:string;

  protected

  public
    procedure Execute; override;
  end;


var
  catman:TcatInterface;

  HBM_Read:THBM_Read;

  HBM:HBMConfigType;

  HBM_Terminei:boolean;
  Ultimo_Valor_HBM:single_arr128;
  seq_aq_ad:array[1..128] of integer;

  Comando_HBM:integer;       // codigo do comando enviado para a thread
  Comando_Executado:integer; // status de retorno do comando


  // parametros locais para utilização no controle de aquisicao

  f_amostragem:single;

//****************************************************************************************************************************
//****************************************************************************************************************************
//****************************************************************************************************************************
// THBM_Read - dados do AD
//

{ $R-}

//******************************************************************************
// Thread de leitura dos dados do MGC ou Spider
//
procedure THBM_Read.Execute;
var i1,i2:integer;
    b1,n1:integer;
    a1:variant;
    bool1:boolean;

begin
  i1:=0;

  catman:=TcatInterface.Create(nil);
  i1:=coInitialize(nil);
//  LastE:=catman.LastError;

  catman.IO.Clear; // limpo e resseto as conexões
  LastE:=catman.LastError;

  HBM_Terminei:=false;
  buf0 := VarArrayCreate([0,HBM_MAX_PONTOS_BUFF], varDouble);
  LastE:=0;
  while not Terminated do
  begin
    if (HBM_AD_ok) then
    begin
      if Comando_HBM>0 then     // tenho comandos a enviar para o HBM
      begin
        try
          case comando_HBM of
            1:begin        // conectar equipamentos

                catman.IO.Clear; // limpo e resseto as conexões
                bool1:=true;
                for i1:=1 to MaxEquipamentosHBM do
                  with HBM.Hard[i1] do
                  begin
                    if Ativo and (tipo>0) then
                    begin
                      catman.IO.CreateDevice ( descricao,          // mnemonico de descricaodescricao
                                                            DevTypeCode[tipo],  // tipo de equipamento: MGC/ Spider
                                                            CommPortCode[Comm], // Porta de comunicação:Ethernet, USB, Paralela
                                                            0, 0, 0, 0,         // Baud Rate, Paridade, data Bits, Stop Bits
                                                            64000,              // Receiver buffer TCP-IP
                                                            Endereco,           // Endereco ETHERNET ou USB
                                                            5000,               // timeout durante single read operation
                                                            100);               // taxa de amostragem - Configuro depois

                      i2:=catman.LastError;
                      if (i2=0) then
                      begin
                        catman.IO.AutoConnect(0);
                        i2:=catman.LastError;
                      end;
                      if (i2<>0) then bool1:=false;
                    end;
                  end;

                catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'TabelaIO.IOD');
              end;


          end;
        except
        end;
        LastE:=catman.LastError;
        if LastE<>0 then Comando_executado:=-Comando_HBM else comando_executado:=Comando_HBM;
        comando_hbm:=0;
      end;

      if (TesteRodando) then // aquisicao de dados
      begin
        if TesteTerminado then   // alguem mandou terminar o teste
        begin
          catman.ACQ.StopDAQ();
          LastE:=catman.LastError;
          if LastE<>0 then
            s1:=catman.LastErrorDescription;
          TesteRodando:=false;
        end
        else
        begin
          catman.ACQ.Read(-1,100,0,0);
          LastE:=catman.LastError;
          if LastE=0 then
          begin
            catman.IO.CBGetCounters (1,vi,vf);
            LastE:=catman.LastError;
          end;
          if LastE<>0 then
            s1:=catman.LastErrorDescription;

          d1:=vf-Pontos_transferidos;

          if (Total_Pontos_Aquisicao>0) then
          begin
            if (Pontos_Transferidos+d1)>= Total_Pontos_aquisicao then // atingi o total de pontos do teste
            begin
              TesteTerminado:=true;
              StatusTeste:=3;
              d1:= Total_Pontos_aquisicao-Pontos_Transferidos; // so transfiro os pontos necessários
            end;
          end;

          if (d1>0) and (LastE=0) then
          begin
            for i1:=1 to Total_Canais_ATIVOS do
            begin
              cn1:=i1;
              catman.IO.CBFetch(cn1,Pontos_transferidos,d1,buf0);
              LastE:=catman.LastError;
              if LastE<>0 then
                s1:=catman.LastErrorDescription;

              if (LastE=0) and (TesteRodando) and (not Terminated) then
              begin
                b1:=AD_nBuff;
                n1:=Pos_Data_in;
                for i2:=0 to d1-1 do    // preciso MULTIPLEXAR OS ARQUIVOS
                begin
                  if ((n1+Total_Canais_ativos) > SIZE_BUFF) then // o ponto não cabe completo neste buffer
                  begin
                    n1:=0;
                    inc(b1);
                    if (b1>TOTAL_BUFFERS_AD) then b1:=1;
                  end;

                  HBM_Dados[b1,n1+i1]:= buf0[i2];

                  n1:=n1+Total_Canais_ativos;
                end;
                Ultimo_Valor_HBM[i1]:= buf0[i2-1];
              end
              else
              begin
                // deu erro na transferência dos dados -  tratar adequadamente depois
                break;
              end;
            end;

            Pos_Data_In:=Pos_Data_in+ d1*Total_Canais_ativos;
            if (Pos_Data_In>SIZE_BUFF_AD) then
            begin
              Pos_Data_In:=Pos_Data_In-trunc(SIZE_BUFF_AD/Total_Canais_Ativos)*Total_Canais_Ativos;
              inc(AD_nBuff);
              if (AD_nBuff>TOTAL_BUFFERS_AD) then
              begin
                AD_nBuff:=1;
              end;
              if (AD_nBuff=AD_Save) then Data_Overrun:=true;
            end;
            Pontos_Transferidos:=Pontos_Transferidos + d1;
          end;
        end;
      end
      else
      begin
        if TesteIniciar then
        begin
          catman.ACQ.StopDAQ();
          LastE:=catman.LastError;
          if LastE=0 then
          begin
            catman.ACQ.StartDAQ( Total_Pontos_aquisicao,     // SampleCount: Integer;
                                              f_amostragem, // SampleRate: Single;
                                              1,       // RepCount: Integer;
                                              0,       // WithTriggers: Smallint;
                                              0,       // FullStart: Smallint;
                                              '',      // const DiskFile: WideString;
                                              0);      // Compress: Integer); safecall;
            LastE:=catman.LastError;
          end;
          if LastE<>0 then
            s1:=catman.LastErrorDescription;
          if LastE=0 then // start OK -  vou inicializar as variaveis
          begin
            TesteRodando:=true;
            TesteIniciar:=false;
            TesteTerminado:=false;

            AD_nBuff:=1;
            AD_Save :=1;
            First_buffer:=true;
            Pos_data_in:=0;
            Pontos_Transferidos:=0;
            Last_Ponto_pos:=0;
          end
          else sleep(10);
        end
        else sleep(10);
      end;
    end
    else sleep(10);
  end;

  VarClear(buf0);

  HBM_Terminei:=true;
end;

{$R+}

//******************************************************************************
//
procedure IniciarInterfaceHBM;
var i1:integer;
begin
  if HBM_AD_ok then exit;

  // variaveis da aquisicao de Dados

  for i1:=1 to TOTAL_BUFFERS_AD do
  begin
    new(HBM_Dados[i1]);
    fillchar(HBM_Dados[i1]^,sizeof(HBM_Dados[i1]^),0);
  end;

  AD_nBuff:=1;
  pos_data_in:=0;
  Pontos_Transferidos:=0;
  Last_Ponto_pos:=0;
  TesteTerminado:= false;
  TesteRodando:=false;

  Comando_HBM:=0;
  Comando_Executado:=0;

  // start da thread de leitura dos dados de aquisição
  HBM_Read:=THBM_Read.Create(true);
  HBM_Read.Priority:= tpHigher; //tpTimeCritical; // tpHighest;  // tpHigher; // tpnormal; //tpLowest;   tpHighest; //
  HBM_Read.FreeOnTerminate := True;
  HBM_Read.Resume;

  HBM_AD_ok:=true;
end;

//******************************************************************************
//
procedure EncerrarInterfaceHBM;
var i1:integer;
begin
  if not HBM_AD_ok then exit;

  HBM_Read.Terminate;

  for i1:=1 to TOTAL_BUFFERS_AD do dispose(HBM_Dados[i1]);
  HBM_AD_ok:=false;
end;


procedure enviar_comando;
begin
  comando_executado:=0;

  comando_HBM:=1;

  sleep(10);
end;

//******************************************************************************
//
function ConectarEquipamentosHBM(reg1:HBMConfigType):boolean;
var i1,i2:integer;
    bool1:boolean;
    tot1:integer;
    v1:OleVariant;
    r1:single;
    s1:string;

begin
  ConectarEquipamentosHBM:=false;

  HBM:=reg1;

{  enviar_comando;
  comando_executado:=0;}

  comando_HBM:=1;

  i1:=0;
  repeat
    bool1:=CheckSynchronize(50);
    inc(i1);
  until bool1 or (i1>100) or (comando_executado<>0);

(*  catman.IO.Clear; // limpo e resseto as conexões

  bool1:=true;
  for i1:=1 to MaxEquipamentosHBM do
    with reg1.Hard[i1] do
    begin
      if Ativo and (tipo>0) then
      begin
        catman.IO.CreateDevice ( descricao,          // mnemonico de descricaodescricao
                                              DevTypeCode[tipo],  // tipo de equipamento: MGC/ Spider
                                              CommPortCode[Comm], // Porta de comunicação:Ethernet, USB, Paralela
                                              0, 0, 0, 0,         // Baud Rate, Paridade, data Bits, Stop Bits
                                              64000,              // Receiver buffer TCP-IP
                                              Endereco,           // Endereco ETHERNET ou USB
                                              5000,               // timeout durante single read operation
                                              100);               // taxa de amostragem - Configuro depois

        i2:=catman.LastError;
        if (i2=0) then
        begin
          catman.IO.AutoConnect(0);
          i2:=catman.LastError;
        end;
        if (i2<>0) then bool1:=false;
      end;
    end;

  catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'TabelaIO.IOD');


(***********Retirar esta seção quando no programa de teste ************************************** )

  if bool1 then // vou configurar todos os canais
  begin
    tot1:=0;
    for i1:=1 to MAX_CANAIS_AD do
    begin
      try
        conf_system^.canais_ad[i1].Rack1:=   1;           // por enquanto mantenho so um rack

        catman.io.GetChannelProperty(i1,5,v1);
        conf_system^.canais_ad[i1].Modulo1:=v1;

        catman.io.GetChannelProperty(i1,6,v1);
        conf_system^.canais_ad[i1].canal_1:=v1;

        catman.io.GetChannelProperty(i1,1004,v1);
        if v1=0 then break;
        i2:=v1;
        i2:=i2-5400;

        conf_system^.canais_ad[i1].canal.tipo_modulo:=i2;

        if i2 in [IDS_AP814,IDS_AP815] then  // placa de 8 canais com compensação interna - vou ler o valor dos gages
        begin
          catman.io.GetChannelProperty(i1,18,v1);   // lendo o tipo de gage configurado
          i2:=v1;

          r1:=0;
          if ((i2=TRANSD_QUART_AP14_120_3W) or (i2=TRANSD_QUART_AP14_120_4W)) then r1:=120
          else if ((i2=TRANSD_QUART_AP14_350_3W) or (i2=TRANSD_QUART_AP14_350_4W)) then r1:=350
          else if ((i2=TRANSD_QUART_AP14_700_3W) or (i2=TRANSD_QUART_AP14_700_4W)) then r1:=700
          else if ((i2=TRANSD_QUART_AP14_1000_3W) or (i2=TRANSD_QUART_1000_4W)) then r1:=1000
          else if ((i2=TRANSD_QUART_USER_3W) or (i2=TRANSD_QUART_USER_4W)) then
          begin
            // preciso descobrir onde esta o valor
          end;

          conf_system^.canais_ad[i1].canal.rgage:=r1;
          conf_system^.canais_ad[i1].canal.bridge:=1; // 1/4 de ponte
        end;

        {
        catman.io.GetChannelProperty(i1,19,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,20,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,21,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,22,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,29,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,30,v1);   i2:=v1;
        catman.io.GetChannelProperty(i1,34,v1);   s1:=v1;
        catman.io.GetChannelProperty(i1,36,v1);   s1:=v1;
        catman.io.GetChannelProperty(i1,1,v1);    s1:=v1;
        catman.io.GetChannelProperty(i1,2,v1);    s1:=v1;
        catman.io.GetChannelProperty(i1,8,v1);    i2:=v1;
        catman.io.GetChannelProperty(i1,9,v1);    i2:=v1;
        }

        inc(tot1);

      except
        break;
      end;

    end;
  end;

  Total_Canais_Detectados:=tot1;

  //********** fim da seção a retirar em modo Teste   *)

  ConectarEquipamentosHBM:=bool1;
end;

//******************************************************************************
//
function ConfigurarCanalHBM ( can1:integer):boolean;
var n1,tp1,err1:integer;
begin
  ConfigurarCanalHBM:=false;

  with conf_system^.canais_ad[can1] do
  begin
    if Ativo then n1:=1 else n1:=0;

    try
      catman.IO.SetChannelActivation(can1,n1);
      if ativo then  // so configuro os canais ativos
      begin

        catman.IO.SetChannelProperty(can1,1,canal.Nome);
        err1:=catman.LastError;
        catman.IO.SetChannelProperty(can1,2,canal.unid);
        err1:=catman.LastError;
        catman.IO.SetChannelProperty(can1, PROP_SIZE_BUFFER, HBM_MAX_PONTOS_BUFF);
        err1:=catman.LastError;
        catman.IO.SetChannelProperty(can1, PROP_SAMPLE_RATE_GR, 0);
        err1:=catman.LastError;
        catman.IO.SetChannelProperty(can1, PROP_DT, 1/100);
        err1:=catman.LastError;
        catman.IO.SetChannelProperty(can1, PROP_TIME_UNIT, 1);
        err1:=catman.LastError;


        catman.IO.SetSensorProperty(can1,12,1); // seta automaticamente a frequencia do filtro
        err1:=catman.LastError;


        if ativo then  // se estiver ativo, programo as outras propriedades
        begin
          tp1:=canal.tipo_modulo - 5500; // subtraio 5500 para poder utilizar case
          case tp1 of
            IDS_AP801:             // 5506 - 8 canais pré amplificados
              begin
              end;

            IDS_AP809:             // 5507 - 8 canais tipo Termopar
              begin
              end;

            IDS_AP835:             // 5508 - 8 canais RTD Pt100
              begin
              end;

            IDS_AP409:             // 5509 - 4 canais tipo Termopar
              begin
              end;
            IDS_AP810:             // 5511 - 8 S.G. 1/2 ou ponte completa
              begin
              end;

            IDS_AP814:             // 5512 - exclusivamente 8 SG 1/4 de ponte - 3 fios
              begin         // configurar tipo de filtro, Freq Filtro, Vexc,
//                if canal.tipo_filtro=0 then n1:=FILTER_BUTTER else n1:=FILTER_BESSEL;
//                catman.IO.SetChannelProperty(can1,21,n1);

                case canal.excitacao of
                  1:n1:= EXCIT_50V;           // 18 -> 0.5 V excitation
                  2:n1:= EXCIT_100V;          // 11 -> 1,0 V excitation
                  3:n1:= EXCIT_250V;          // 13 -> 2.5 V excitation
                  else n1:=EXCIT_500V;         // 14 -> 5,0 V excitation
                end;
                catman.IO.SetSensorProperty(can1,3,n1);
              end;
            IDS_AP815:             // 5518 - 8 S.G. - 1/4, 1/2 ou ponte completa
              begin
              end;
            IDS_AP801S6:           // 5523 - 8 canais pré amplificados com geração de voltagem 8V/16V
              begin
              end;
          end;
        end;
      end;
    except
    end;
  end;
  ConfigurarCanalHBM:=true;
end;

//******************************************************************************
//
function Configurar_Canais_Rack_HBM:boolean;
var
  i0,i1:integer;

begin
  configurar_canais_rack_HBM:=false;

  try
    catman.IO.SetChannelActivation(0,0); // desativo todos os canais - depois ativo só os necessários
  except
    exit;
  end;

  for i1:=1 to MAX_CANAIS_AD do configurarCanalHBM(i1);

  configurar_canais_rack_HBM:=true;
end;


//******************************************************************************
//
procedure zerar_posicao_buffer;
var i1:integer;
begin
  for i1:=1 to TOTAL_BUFFERS_AD do fillchar(HBM_Dados[i1]^, sizeof(HBM_Dados[i1]^),0); // 10*i1);
end;

//******************************************************************************
//
procedure TerminarAquisicaoHBM;
begin
  TesteTerminado:=true;  // a Thread cuida de tudo
end;

//******************************************************************************
// os canais ja devem tersido configurados
//
function  IniciarAquisicaoHBM(f_amost:single; npt:longint):boolean;
var i1,i2:integer;
    vi,vf:OleVariant;
    s1:string;
begin

  TerminarAquisicaoHBM;

(************Retirar esta seção quando no programa de teste **************************************)
  zerar_posicao_buffer;
  fillchar(Ultimo_Valor_HBM,sizeof(Ultimo_Valor_HBM),0);

  for i1:=1 to 128 do seq_aq_ad[i1]:=i1;

  total_canais_ativos:=0;
  for i1:=1 to MAX_CANAIS_AD do
    if conf_system^.canais_ad[i1].ativo then
    begin
      inc(total_canais_ativos);
      seq_aq_ad[conf_system^.canais_ad[i1].seq_ad]:=i1;
      catman.IO.CBReset(i1);
    end;
//*********************************** Fim da secao a retirar *************************************)

  //Initialize all channels
  catman.ACQ.InitDAQ(0);
  i1:=catman.LastError;

  catman.ACQ.GlobalCBEnable:=1;  // habilita a utilizacao do buffer circular
  i1:=catman.LastError;

  LastPos:=0;

  Total_Pontos_aquisicao:=npt;
  f_amostragem:=f_amost;
  TesteIniciar:=true;   // o start acontece efetivamente na thread

  IniciarAquisicaoHBM:= true;
end;



//******************************************************************************
//
function AplicarAutobalanceHBM(nchn:integer):boolean; // ok
var
  i1,err1:integer;
  r1:double;
begin
  AplicarAutobalanceHBM:=false;
  if nchn=0 then  // global
  begin
    for i1:=1 to Total_Canais_Ativos do
    begin
      catman.IO.AutoZero(i1,r1,0,0);
      err1:=catman.LastError;
      if err1<>0 then break;
    end;
  end
  else
  begin
    catman.IO.AutoZero(nchn,r1,0,0);
    err1:=catman.LastError;
  end;
  AplicarAutobalanceHBM:= (err1=0);
end;

function Aplicar_CalibracaoHBM(nchn:integer; arr_chn:integer_arr128; ativar:boolean):boolean;
begin

  //****************************

  //****************************

end;

function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;
begin

  //****************************

  //****************************

end;

function  LerDadosHBM(var dat1:single_arr128):boolean;
var i1:integer;
begin
  fillchar(dat1,sizeof(dat1),0);
  for i1:=1 to total_canais_ativos do
    dat1[seq_aq_ad[i1]]:=Ultimo_Valor_HBM[i1];
end;

function  LerStatusAquisicaoHBM(var npt:integer):byte;
begin

  //****************************

  //****************************

end;

//***********************************************************************************************************
//***********************************************************************************************************
// Rotinas da janela de configuração
//***********************************************************************************************************
procedure inicializar_HBM(var reg1:HBMConfigType);
begin
  with reg1.Hard[1] do
  begin
    Ativo:=false;
    descricao:='m1';
    Tipo:=1;
    Comm:=0;
    Endereco:='192.168.000.134';
  end;

  with reg1.Hard[2] do
  begin
    Ativo:=false;
    descricao:='m2';
    Tipo:=1;
    Comm:=1;
    Endereco:='CP42p11317';
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.FormCreate(Sender: TObject);
var i1:integer;
begin
  inicializar_HBM(HBM);

  nao_alterar:=false;

  left:=200;
  top:=100;
  DeviceType.Items.Clear;
  for i1:=0 to MaxDevType do DeviceType.Items.Add(DevTypeDesc[i1]);
  DeviceType.ItemIndex:=-1;

  InterfaceType.Items.Clear;
  for i1:=0 to MaxCommType-1 do InterfaceType.Items.Add(CommPortDesc[i1]);
  InterfaceType.ItemIndex:=-1;

  Equipamento.TabIndex:=0;

//  catman.IO.Clear();    //Clear any existing I/O definition of Catman
//  i1:=catman.LastError;
  HBM_AD_ok:=false;
end;

//******************************************************************************
// ok
procedure TInterfaceHBM.DescricaoTabs(i1:integer);
var s1:string;
begin
  str(i1:1,s1);
  Equipamento.Tabs[i1-1]:='('+s1+')  '+HBM.Hard[i1].descricao;
end;

//******************************************************************************
// ok
procedure TInterfaceHBM.AtivarCampos;
begin
  with HBM.Hard[equipamento.TabIndex+1] do
  begin
    InterfaceType.Enabled:=(Tipo>0);
    Label3.Enabled:= (Tipo>0);
    Address.Enabled:=(Tipo>0);
    Label4.Enabled:=(Tipo>0);
    if (Tipo=0) then Ativo:=false;
    ModuloAtivo.Enabled:=(Tipo>0);
  end;
end;

//******************************************************************************
// ok
procedure TInterfaceHBM.AcertarCampoEndereco;
begin
  with HBM.Hard[equipamento.TabIndex+1] do
  begin
    if (Comm=0) then Address.EditMask:='999\.999\.999\.999;1'
    else Address.EditMask:='';

    Address.Text:=Endereco;
    Address.Visible:=(Comm<2);
    Label4.Visible:=(Comm<2);
  end;
end;

//******************************************************************************
// ok
procedure TInterfaceHBM.PrepararTab(Sender: TObject);
var i1:integer;
    bool1:boolean;
begin
  Nao_Alterar:=true;
  ModuloAtivo.Enabled:=false;

  for i1:=1 to MaxEquipamentosHBM do DescricaoTabs(i1);

  with HBM.Hard[equipamento.TabIndex+1] do
  begin
    AtivarCampos;
    NomeReferencia.Text:=descricao;
    DeviceType.ItemIndex:=Tipo;
    InterfaceType.ItemIndex:=Comm;
    AcertarCampoEndereco;
    ModuloAtivo.Checked:=Ativo;
    StatusCon.Color:=clMedGray;
    StatusCon.Caption:='Não Verificado';
    BtnListar.Enabled:=false;
  end;

  bool1:=false;
  for i1:=1 to MaxEquipamentosHBM do
    if HBM.Hard[i1].Ativo then bool1:=true;

  BtnVerificar.Enabled:=bool1;

  Nao_Alterar:=false;
end;

//******************************************************************************
// ok
function TInterfaceHBM.executar(var reg1:HBMConfigType): boolean;
begin
  // tirando os campos de trace
  width:=390;
  BtnPreparar.Visible:=false;
  BtnStart.Visible:=false;
  BtnStop.Visible:=false;
  BtnDialog.Visible:=false;
  ValText.Visible:=false;

  text1.Visible:=false;
  text2.Visible:=false;
  text3.Visible:=false;
 
  //***************************

  HBM:=reg1;
  showmodal;
  if ModalResult=MrOk then reg1:=HBM;
  executar:=(ModalResult=MrOk);

end;

//******************************************************************************
// ok
procedure TInterfaceHBM.NomeReferenciaChange(Sender: TObject);
begin
  if Nao_Alterar then exit;
  HBM.Hard[Equipamento.TabIndex+1].Descricao:=NomeReferencia.Text;
  descricaoTabs(Equipamento.TabIndex+1);
end;

//******************************************************************************
//
procedure TInterfaceHBM.DeviceTypeChange(Sender: TObject);
begin
  HBM.Hard[Equipamento.TabIndex+1].Tipo := DeviceType.ItemIndex;
  AcertarCampoEndereco;
  AtivarCampos;
end;

//******************************************************************************
//
procedure TInterfaceHBM.InterfaceTypeChange(Sender: TObject);
begin
  HBM.Hard[Equipamento.TabIndex+1].Comm := InterfaceType.ItemIndex;
  AcertarCampoEndereco;
end;

//******************************************************************************
//
procedure TInterfaceHBM.AddressChange(Sender: TObject);
begin
  if Nao_Alterar then exit;
  HBM.Hard[Equipamento.TabIndex+1].Endereco:=Address.Text;
end;

//******************************************************************************
//
procedure TInterfaceHBM.ModuloAtivoClick(Sender: TObject);
var i1:integer;
    bool1:boolean;
begin
  HBM.Hard[Equipamento.TabIndex+1].Ativo := ModuloAtivo.Checked;
  descricaoTabs(Equipamento.TabIndex+1);
  
  bool1:=false;
  for i1:=1 to MaxEquipamentosHBM do
    if HBM.Hard[i1].Ativo then bool1:=true;

  BtnVerificar.Enabled:=bool1;
end;

//******************************************************************************
//
procedure TInterfaceHBM.EquipamentoDrawTab(Control: TCustomTabControl;
  TabIndex: Integer; const Rect: TRect; Active: Boolean);
var s1:string;
    h1,w1:integer;
    cl1:TColor;
begin
  s1:=Equipamento.Tabs[TabIndex];

  h1:=(Rect.Top+Rect.Bottom - Equipamento.Canvas.textheight(s1)) div 2;
  w1:=(Rect.Left+Rect.Right - Equipamento.Canvas.textwidth(s1)) div 2;

  if HBM.Hard[TabIndex+1].ativo then cl1:=clblack else cl1:=clgray;
  Equipamento.Canvas.Font.Color:= cl1;
  Equipamento.Canvas.TextRect(Rect,w1,h1,s1);
end;

//******************************************************************************
//
procedure TInterfaceHBM.FormDestroy(Sender: TObject);
begin
  catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'MYFIRSTIODEF.IOD');
  catman.Disconnect();
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnVerificarClick(Sender: TObject);
begin
  if ConectarEquipamentosHBM(HBM) then
  begin
    StatusCon.Color:=clGreen;
    StatusCon.Caption:='Detectado';
    BtnListar.Enabled:=true;
  end
  else
  begin
    StatusCon.Color:=clred;
    StatusCon.Caption:='Não Detect.';
    BtnListar.Enabled:=false;
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnListarClick(Sender: TObject);
begin
  catman.ShowDialog(0);
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnPrepararClick(Sender: TObject);
var
  i,j,IOChan, DevID, Source, HWType, HWSlot, HWSubSlot, ScaleType : Integer;
  Port, Bit, Signal, SRGroup, dt : Integer;
  Formula : string;
  val1:double;
  i1:integer;

  lchn:array[0..128] of integer;
  ar1:array[0..127] of double;
  l1,p1:oleVariant;

begin
{  IOChan := 1;
  Source := 1 ;//'Device No. 1
  HWType := 0;// 'Analog input
  Port := 0;// 'No concern
  Bit := 0 ;//'No concern
  Signal := 1 ;//'NET signal (i.e. consider tare buffers)
  ScaleType := 0;// 'Engineering units
  SRGroup := 0;// 'Belongs to first samplerate group (we only have one: the 1200 Hz group)
  dt := 0;// //'No concern
  Formula := '';// 'No concern

  For i := 1 To 2 do
  begin
   HWSlot := i;
   For j := 1 To 8 do
   begin
    IOChan := IOChan + 1;
    HWSubSlot := j;
    catman.IO.ConnectChannel (IOChan, Source, HWType, HWSlot, HWSubSlot, Port, Bit, Signal, ScaleType, SRGroup, dt, Formula);
    //It's a good idea to provide a name for our channels
    catman.IO.SetChannelProperty (IOChan, 1, 'ML801_' + IntToStr(i) + '_CH_' + IntToStr(j));
   end;
  end;
}

  //Finally we activate our newly created I/O channels for data acquisition. This is
  //important, since only active channels participate in DAQ!
  For i := 1 To 16 do
  begin
    catman.IO.SetChannelProperty (i, PROP_NAME, 'ML801_CH_' + IntToStr(i));
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_ACTIVE, false);
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_SIZE_BUFFER, HBM_MAX_PONTOS_BUFF);
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_SAMPLE_RATE_GR, 0);
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_DT, 1/100);
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_TIME_UNIT, 1);
    i1:=catman.LastError;
  end;

  for i:=1 to 3 do
  begin
    catman.IO.SetChannelProperty (i, PROP_ACTIVE, true);
    i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP_SENSORTYPE, TRANSD_QUART_AP14_120_3W);
    i1:=catman.LastError;
  end;

//  catman.ACQ.GlobalCBEnable:=1;

  val1:=0;
//  catman.IO.AutoZero(1,val1,0,100);
//  i1:=catman.LastError;

  l1 := VarArrayCreate([0,127], varInteger);
  p1 := VarArrayCreate([0,127], varDouble);

  l1[0]:=1;
  l1[1]:=2;
  l1[2]:=3;
  l1[3]:=4;
  l1[4]:=5;


  catman.ACQ.AutoZero(0,5,l1,p1,1,1,100,0);
  fillchar(ar1,sizeof(ar1),0);


  i1:=catman.LastError;


  for i1:=0 to 127 do ar1[i1]:=p1[i1];

  VarClear(l1);
  VarClear(p1);

end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnStartClick(Sender: TObject);
var i1:integer;
begin

  valorc1:=0;
  IniciarInterfaceHBM;
  
  if IniciarAquisicaoHBM(1000,0) then
  begin

    LastAmo:=0;
    LastPos:=0;

    timer1.Enabled:=true;
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.Timer1Timer(Sender: TObject);
var s1:string;

    i3:smallint;
    r1:double;

    i1,i2,n1:integer;

    vi,vf:OleVariant;
    ani,anf:array[1..128] of integer;
    val0:OleVariant;
    arr1:array[1..3,0..16100] of double;
    d1:integer;

begin

  catman.ACQ.Read(-1,100,0,0);
  catman.IO.CBGetCounters (1,vi,vf);
  i2:=catman.LastError;
  d1:=vf-LastAmo;
  if d1>0 then
  begin

    val0 := VarArrayCreate([0,d1], varDouble);
    for i1 :=1 to 3 do
    begin
      catman.IO.CBFetch(i1,LastAmo,d1,val0);
      i2:=catman.LastError;

      n1:=LastPos;
      for i2:=0 to d1-1 do
      begin
        arr1[i1,n1]:= val0[i2];
        inc(n1); if (n1>16000) then n1:=0;
      end;
    end;
    LastPos:=LastPos+d1;
    if LastPos>16000 then LastPos:=LastPos-16000;
//    VarClear(val0);
    Val0:=Unassigned;

    if LastPos=0 then i1:=16000 else i1:=LastPos-1;
    r1:=arr1[1][i1];

    str(r1:8:3,s1);         ValText.Caption:=s1;
    str(lastAmo:6,s1);      Text1.Caption:=s1;
    str(vf:6:0,s1);         Text2.Caption:=s1;
    str(lastPos:6,s1);      Text3.Caption:=s1;


    LastAmo:=vf;

  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnStopClick(Sender: TObject);
begin
  timer1.Enabled:=false;
  EncerrarInterfaceHBM;
end;


//******************************************************************************
//
procedure TInterfaceHBM.BtnDialogClick(Sender: TObject);
begin
  catman.ShowDialog(3);

end;

end.


i1:=catman.FILEMGR.LastError;


//  i1:=catman.FILEMGR.OpenFile('Device.IOD',0);
//  i2:=catman.FILEMGR.LastError;



