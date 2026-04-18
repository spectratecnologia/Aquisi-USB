unit HBM_Interface;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleServer, catman_TLB, StdCtrls, Buttons, ComCtrls, Mask, Structure,
  ExtCtrls,ActiveX, SyncObjs;


const
  MaxDevType = 2;
  DevTypeDesc:array[0..MaxDevType] of string[12] = ('Desconhecido','MGCPlus','Spider8');
  DevTypeCode:array[0..MaxDevType] of integer    = (        0,     2000,        8);

  MaxCommType = 8;
  CommPortDesc:array[0..MaxCommType-1] of string[15] = ('Ethernet TCP-IP','USB','LPT1','LPT2','COM1','COM2','COM3','COM4');
  CommPortCode:array[0..MaxCommType-1] of integer    = (              100 , 200 ,   90 ,   91,     1,     2,     3,    4 );
  CommBaudRate:array[0..4] of integer = (9600,19200,38400,57600,115200);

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
    ValText1: TStaticText;
    Timer1: TTimer;
    BtnStop: TBitBtn;
    BtnPreparar: TBitBtn;
    BtnDialog: TBitBtn;
    text1: TStaticText;
    Text2: TStaticText;
    Text3: TStaticText;
//    catman: TcatInterface;
    ValText2: TStaticText;
    BtnConfigDB: TBitBtn;
    BaudList: TComboBox;
    BaudLabel: TLabel;
    Baud2Label: TLabel;
    procedure PrepararTab(Sender: TObject);
    procedure NomeReferenciaChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure InterfaceTypeChange(Sender: TObject);
    procedure EquipamentoDrawTab(Control: TCustomTabControl; TabIndex: Integer; const Rect: TRect; Active: Boolean);
    procedure DeviceTypeChange(Sender: TObject);
    procedure ModuloAtivoClick(Sender: TObject);
    procedure BtnVerificarClick(Sender: TObject);
    procedure AddressChange(Sender: TObject);
    procedure BtnListarClick(Sender: TObject);
    procedure BtnStartClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnStopClick(Sender: TObject);
    procedure BtnPrepararClick(Sender: TObject);
    procedure BtnDialogClick(Sender: TObject);
    procedure BtnConfigDBClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure BaudListChange(Sender: TObject);
  private
    Programa_Teste:boolean;

    catman: TcatInterface;

    nao_alterar:boolean;
    HBM:HBMConfigType;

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


function ConectarEquipamentosHBM(Init:boolean; reg1:HBMConfigType):boolean;

function ConfigurarCanalHBM (canal0:integer ):boolean;
function Configurar_Canais_Rack_HBM:boolean;


function  PrepararAquisicaoHBM:boolean;
function  IniciarAquisicaoHBM(f_amost:single; npt:longint):boolean;
procedure TerminarAquisicaoHBM;

procedure Ler_Dados_HBM;

function AplicarAutobalanceHBM(nchn:integer):boolean; // ok
function AplicarCalibracaoHBM(nchn:integer; IsGlobal:boolean; ativar:integer):boolean;
function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;

function  LerDadosHBM(var dat1:single_arr128):boolean;

function  LerStatusAquisicaoHBM(var npt:integer):byte;

procedure inicializar_HBM(var reg1:HBMConfigType);


implementation

uses HBM_Constantes, Mensagem_erro, Senha;

{$R *.dfm}

var
  bufTemp:OleVariant;
  Ultimo_Valor_HBM:single_arr128;
  seq_aq_ad:integer_arr128;
  Fator_Escala:single_arr128;

//****************************************************************************************************************************
//****************************************************************************************************************************
//****************************************************************************************************************************
// THBM_Read - dados do AD
//

{ $R-}

function Tratar_Erro_HBM:boolean;
var LastE:integer;
    v1:oleVariant;
    s1:widestring;
begin
  LastE:=InterfaceHBM.catman.LastError;
  if LastE<>0 then
  begin
    s1:=InterfaceHBM.catman.LastErrorDescription;
    MensagemErro.executar(LastE,s1,'Verificar Sistema.');
    InterfaceHBM.catman.LastError:=0;
  end;

  Tratar_Erro_HBM:= (LastE=0);

end;

//******************************************************************************
// Thread de leitura dos dados do MGC ou Spider
//
procedure Ler_Dados_HBM;
var i1,i2:integer;
    b1,n1:integer;
    LastE:integer;
    s1:string;

    vi,vf:OleVariant;
    d1:integer;   // contem o total de pontos lidos e passado para o CBFetch
    cn1:integer;  // contem o numero do canal a ser passado para o CBFetch

begin
  if (TesteRodando) then // aquisicao de dados
  begin
    if TesteTerminado then   // alguem mandou terminar o teste
    begin
      InterfaceHBM.catman.ACQ.StopDAQ();    Tratar_Erro_HBM;
      TesteRodando:=false;
    end
    else
    begin
      InterfaceHBM.catman.ACQ.Read(-1,1000,0,0);
      if InterfaceHBM.catman.LastError=0 then
        InterfaceHBM.catman.IO.CBGetCounters (1,vi,vf);

      if not Tratar_Erro_HBM then TesteTerminado:=true;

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
        fillchar(Ultimo_Valor_HBM,sizeof(Ultimo_Valor_HBM),0);
        for i1:=1 to Total_Canais_ATIVOS do
        begin
          cn1:=seq_aq_ad[i1];
          if (cn1>0) and (cn1<128) and (TesteRodando) then
          begin
            InterfaceHBM.catman.IO.CBFetch(cn1,Pontos_transferidos,d1,bufTemp);
            LastE:=InterfaceHBM.catman.LastError;
            if LastE<>0 then
              s1:=InterfaceHBM.catman.LastErrorDescription;

            if (LastE=0) and (TesteRodando) then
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

                HBM_Dados[b1,n1+i1]:= bufTemp[i2]*Fator_Escala[cn1];

                n1:=n1+Total_Canais_ativos;
              end;
              Ultimo_Valor_HBM[cn1]:= bufTemp[i2-1]*Fator_Escala[cn1];
            end
            else
            begin
              // deu erro na transferência dos dados -  tratar adequadamente depois
              break;
            end;
          end
          else break;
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
  end;
end;

//******************************************************************************
//
procedure IniciarInterfaceHBM;
var i1:integer;
begin
  if HBM_AD_ok then exit;

  InterfaceHBM.catman:=TCatInterface.Create(nil);
  InterfaceHBM.catman.AutoConnect:=true;
  InterfaceHBM.catman.ConnectKind:=ckRunningOrNew;

  // variaveis da aquisicao de Dados

  bufTemp := VarArrayCreate([0,HBM_MAX_PONTOS_BUFF], varDouble);

  for i1:=1 to TOTAL_BUFFERS_AD do
  begin
    new(HBM_Dados[i1]);
    fillchar(HBM_Dados[i1]^,sizeof(HBM_Dados[i1]^),0);
  end;

  AD_nBuff:=1;
  pos_data_in:=0;
  Pontos_Transferidos:=0;
  Last_Pontos:=0;
  Satura_pontos:=0;

  Last_Ponto_pos:=0;
  TesteTerminado:= false;
  TesteRodando:=false;

  HBM_AD_ok:=true;
end;

//******************************************************************************
//
procedure EncerrarInterfaceHBM;
var i1:integer;
begin
  if not HBM_AD_ok then exit;

  for i1:=1 to TOTAL_BUFFERS_AD do dispose(HBM_Dados[i1]);
  VarClear(bufTemp);

  InterfaceHBM.catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'MYFIRSTIODEF.IOD');
  InterfaceHBM.catman.Disconnect;
  InterfaceHBM.catman.Free;

  HBM_AD_ok:=false;
end;

//******************************************************************************
//
function ConectarEquipamentosHBM(Init:boolean; reg1:HBMConfigType):boolean;
var i0,i1,i2,ind1:integer;
    bool1:boolean;
    tot1:integer;
    v1:OleVariant;
    r1:single;
    s1:string;

begin
  ConectarEquipamentosHBM:=false;

  if Init then
  begin
    InterfaceHBM.catman.IO.Clear; // limpo e resseto as conexões

    i1:=InterfaceHBM.catman.db.MaxChannels;

    bool1:=true;
    ind1:=0;
    for i0:=1 to MaxEquipamentosHBM do
      with reg1.Hard[i0] do
      begin
        if Ativo and (tipo>0) then
        begin
          InterfaceHBM.catman.IO.CreateDevice ( descricao,          // mnemonico de descricaodescricao
                                                DevTypeCode[tipo],  // tipo de equipamento: MGC/ Spider
                                                CommPortCode[Comm], // Porta de comunicação:Ethernet, USB, Paralela
                                                CommBaudRate[BaudR],// Baud Rat, so vale para serial
                                                1, 8, 1,            // Paridade Even, data Bits, Stop Bits
                                                64000,              // Receiver buffer TCP-IP
                                                Endereco,           // Endereco ETHERNET ou USB
                                                5000,               // timeout durante single read operation
                                                100);               // taxa de amostragem - Configuro depois

          i2:=InterfaceHBM.catman.LastError;
          if (i2=0) then
          begin
            inc(ind1);
            nDevID:=ind1;
            InterfaceHBM.catman.IO.AutoConnect(nDevID-1); // ##### era 0
            i2:=InterfaceHBM.catman.LastError;
          end;
          if (i2<>0) then bool1:=false;
        end;
      end;

    InterfaceHBM.catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'TabelaIO.IOD');
  end
  else bool1:=true;

(***********Retirar esta seção quando no programa de teste ********************************************************************)
  if not InterfaceHBM.Programa_Teste then
  begin
    if bool1 then // vou configurar todos os canais
    begin
      tot1:=0;
      for i1:=1 to MAX_CANAIS_AD do
      begin
        try
          InterfaceHBM.catman.io.GetChannelProperty(i1,3,v1);   // lendo o numero do rack
          if v1>0 then
          begin
            inc(tot1);
            conf_system^.canais_ad[tot1].Physic_AD:= i1;               // indice do rack
            conf_system^.canais_ad[tot1].Rack1:= 1;// v1;               // indice do rack

            InterfaceHBM.catman.io.GetChannelProperty(i1,1,v1);   // lendo a descricao
            InterfaceHBM.catman.io.GetChannelProperty(i1,3,v1);   // lendo a unidade


            InterfaceHBM.catman.io.GetChannelProperty(i1,5,v1);   // lendo o numero do modulo
            conf_system^.canais_ad[tot1].Modulo1:=v1;

            InterfaceHBM.catman.io.GetChannelProperty(i1,6,v1);   // lendo o numero do canal do modulo
            conf_system^.canais_ad[tot1].canal_1:=v1;

            InterfaceHBM.catman.io.GetChannelProperty(i1,1004,v1);  // lendo o tipo do módulo
            if v1=0 then break;
            i2:=v1;
            i2:=i2-5400;

            conf_system^.canais_ad[tot1].canal.tipo_modulo:=i2;

            case i2 of
              IDS_AP814,IDS_AP815:  // placa de 8 canais com compensação interna - vou ler o valor dos gages
              begin
                InterfaceHBM.catman.io.GetChannelProperty(i1,18,v1);   // lendo o tipo de gage configurado
                i2:=v1;

                r1:=120;
                if ((i2=TRANSD_QUART_AP14_120_3W) or (i2=TRANSD_QUART_AP14_120_4W)) then r1:=120
                else if ((i2=TRANSD_QUART_AP14_350_3W) or (i2=TRANSD_QUART_AP14_350_4W)) then r1:=350
                else if ((i2=TRANSD_QUART_AP14_700_3W) or (i2=TRANSD_QUART_AP14_700_4W)) then r1:=700
                else if ((i2=TRANSD_QUART_AP14_1000_3W) or (i2=TRANSD_QUART_1000_4W)) then r1:=1000
                else if ((i2=TRANSD_QUART_USER_3W) or (i2=TRANSD_QUART_USER_4W)) then
                begin
                  // preciso descobrir onde esta o valor
                end;

                conf_system^.canais_ad[tot1].canal.rgage:=r1;
                conf_system^.canais_ad[tot1].canal.bridge:=1; // 1/4 de ponte
              end;
              IDS_AP801,IDS_AP801S6:
              begin

              end;

              IDS_AP809: // Termopar
              begin

              end;

              IDS_AP810: // 1/2 ponte e ponte completa
              begin

              end;
            end;

{          end
          else
          begin
            InterfaceHBM.catman.IO.SetChannelActivation(i1,0);}
          end;
        except
  //        On EaccessViolation do
            break;
        end;

      end;
    end;

    Total_Canais_Detectados:=tot1;
  end;
  //********** fim da seção a retirar em modo Teste  ********************************************************************** *)

  ConectarEquipamentosHBM:=bool1;
end;

//******************************************************************************
//
function ConfigurarCanalHBM ( canal0:integer ):boolean;
var n1,tp1,err1:integer;
    r1:single;
    v1,ar1:OleVariant;
    s1:widestring;
    bool1:boolean;
    can1:integer;
//  bufTemp := VarArrayCreate([0,HBM_MAX_PONTOS_BUFF], varDouble);

begin
  ConfigurarCanalHBM:=false;
  bool1:=true;

  with conf_system^.canais_ad[canal0].canal do
  begin
    if conf_system^.canais_ad[canal0].Ativo then n1:=1 else n1:=0;
    can1:=conf_system^.canais_ad[canal0].Physic_AD;

    try
      InterfaceHBM.catman.IO.SetChannelActivation(can1,n1);
      if conf_system^.canais_ad[canal0].Ativo then
      begin
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP01_NAME , Nome);                          if not Tratar_Erro_HBM then exit;
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP02_UNIT , unid);                          if not Tratar_Erro_HBM then exit;
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP08_SIGNAL, 1 );                           if not Tratar_Erro_HBM then exit;

        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP_SIZE_BUFFER, HBM_MAX_PONTOS_BUFF);       if not Tratar_Erro_HBM then exit;
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP07_SAMPLE_RATE_GR, 0);                    if not Tratar_Erro_HBM then exit;
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP14_DT, 1/100);                            if not Tratar_Erro_HBM then exit;
        InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP13_TIME_UNIT, 1);                         if not Tratar_Erro_HBM then exit;

        InterfaceHBM.catman.IO.SetSensorProperty(can1,0,0);                                           if not Tratar_Erro_HBM then exit;

        tp1:=tipo_modulo; // ja subtraí 5500 para poder utilizar case

        case tp1 of
          IDS_AP801,             // 5506 - 8 canais pré amplificados
          IDS_AP801S6:           // 5523 - 8 canais pré amplificados com geração de voltagem 8V/16V
            begin
              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP09_SIGNAL_TYPE, 1 );                     if not Tratar_Erro_HBM then exit;

//              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 426);                         if not Tratar_Erro_HBM then exit;

//              InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'DC Voltage 10V');           if not Tratar_Erro_HBM then exit;
            end;
          IDS_AP809:             // 5507 - 8 canais tipo Termopar
            begin
              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP09_SIGNAL_TYPE, 0 );                     if not Tratar_Erro_HBM then exit;

              if not (tp_termopar in [0,1,3,4]) then tp_termopar:=0;

              case tp_termopar of
                0:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 450);
                1:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 451);
                3:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 452);
                4:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 453);
              end;
{
              case tp_termopar of
                0:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'Thermocouple Typ J');
                1:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'Thermocouple Typ K');
                3:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'Thermocouple Typ S');
                4:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'Thermocouple Typ T');
              end;  }
            end;
          IDS_AP810,             // 5511 - 8 S.G. 1/2 ou ponte completa
          IDS_AP815:             // 5518 - 8 S.G. - 1/4, 1/2 ou ponte completa
            begin
              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP09_SIGNAL_TYPE, 0 );                     if not Tratar_Erro_HBM then exit;

              if (tp1=IDS_AP810) and (bridge=1) then bridge:=0;   // não posso ter 1/4 de ponte nesta placa

              if (bridge in [0,4]) then
              begin

                if (bridge=0) then InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE,353) // 'SG fullbridge sensor')
                else InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE, 354);             // 'SG halfbridge sensor');

//                InterfaceHBM.catman.IO.SetChannelProperty(can1, 29 ,0);
//                InterfaceHBM.catman.IO.SetChannelProperty(can1, 30 ,0);
                
               end
              else
              begin
                case bridge of
                  1:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE,368); // 'SG 4 wire 120 Ohms');
                  2:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE,354); // 'SG half bridge');
                  3:InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE,353); // 'SG full bridge');
                end;
                if not Tratar_Erro_HBM then exit;

                InterfaceHBM.catman.IO.SetChannelProperty(can1, 29 ,gage_factor0);
                InterfaceHBM.catman.IO.SetChannelProperty(can1, 30 ,1);

              end;
              if not Tratar_Erro_HBM then exit;
              


{              if (bridge in [0,4]) then
              begin
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 14 ,0);

                if (bridge=0) then InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG fullbridge sensor')
                else InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG halfbridge sensor');

                InterfaceHBM.catman.IO.SetSensorProperty(can1, 20 ,0);
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 21 ,0);
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 22 ,sensib);
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 23 ,f_escala_total);
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 8 ,escala_v10);
              end
              else
              begin
                case bridge of
                  1:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG 4 wire 120 Ohms');
                  2:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG half bridge');
                  3:InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG full bridge');
                end;
                if not Tratar_Erro_HBM then exit;

                InterfaceHBM.catman.IO.SetSensorProperty(can1, 14 ,gage_factor0);
                InterfaceHBM.catman.IO.SetSensorProperty(can1, 15 ,1);

              end;
              if not Tratar_Erro_HBM then exit;
              }
            end;
          IDS_AP814:             // 5512 - exclusivamente 8 SG 1/4 de ponte - 3 fios
            begin
              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP09_SIGNAL_TYPE, 0 );                     if not Tratar_Erro_HBM then exit;
              InterfaceHBM.catman.IO.SetChannelProperty(can1, PROP18_SENSORTYPE,371); // 'SG 3 wire 120 Ohms');

{              InterfaceHBM.catman.IO.SetSensorProperty(can1, PROP_SENSORFROMDB,'SG 3 wire 120 Ohms');           if not Tratar_Erro_HBM then exit;
              InterfaceHBM.catman.IO.SetSensorProperty(can1, 02,371);                                           if not Tratar_Erro_HBM then exit;
              InterfaceHBM.catman.IO.SetSensorProperty(can1, 14 ,gage_factor0);
              InterfaceHBM.catman.IO.SetSensorProperty(can1, 15 ,1);
                }


            end;
        end;

        err1:=InterfaceHBM.catman.LastError;
        if err1<>0 then
          s1:=InterfaceHBM.catman.LastErrorDescription;

//        if (conf_system^.canais_ad[canal0].canal_1=1) or (is_one) then  // se estiver ativo e for o primeiro canal do módulo, programo as outras propriedades
        begin
          if tp1 in [IDS_AP801,IDS_AP801S6,IDS_AP809,IDS_AP810,IDS_AP814,IDS_AP815] then // configurar o filtro
          begin
            // seto uma frequencia comum para evitar erro
            InterfaceHBM.catman.IO.SetChannelProperty (can1, PROP22_FILTER_FREQ, 935);                          if not Tratar_Erro_HBM then exit;

            if tipo_filtro=0 then  v1:=FILTER_BUTTER else v1:=FILTER_BESSEL;
            InterfaceHBM.catman.IO.SetChannelProperty (can1, PROP21_FILTER_CHARAC, v1);                         if not Tratar_Erro_HBM then exit;
            InterfaceHBM.catman.IO.SetChannelProperty (can1, PROP22_FILTER_FREQ, FILTER_AP8xx_COD[f_corte]);    if not Tratar_Erro_HBM then exit;
          end;


          case tp1 of
            IDS_AP801,             // 5506 - 8 canais pré amplificados
            IDS_AP801S6:           // 5523 - 8 canais pré amplificados com geração de voltagem 8V/16V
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
                case excitacao of
                  1:n1:= EXCIT_50V;           // 18 -> 0.5 V excitation
                  2:n1:= EXCIT_250V;          // 13 -> 2.5 V excitation
                  3:n1:= EXCIT_500V;          // 14 -> 5,0 V excitation
                  else n1:= EXCIT_1000V;      // 15 -> 10,0 V excitation
                end;
                InterfaceHBM.catman.IO.SetChannelProperty (can1, PROP20_EXCITATION, n1);                            if not Tratar_Erro_HBM then exit;

//                InterfaceHBM.catman.IO.SetSensorProperty(can1, 3 ,n1);                                          if not Tratar_Erro_HBM then exit;
              end;

            IDS_AP814,             // 5512 - exclusivamente 8 SG 1/4 de ponte - 3 fios
            IDS_AP815:             // 5518 - 8 S.G. - 1/4, 1/2 ou ponte completa
              begin
                case excitacao of
                  1:n1:= EXCIT_50V;           // 18 -> 0.5 V excitation
                  2:n1:= EXCIT_100V;          // 11 -> 1,0 V excitation
                  3:n1:= EXCIT_250V;          // 13 -> 2.5 V excitation
                  else n1:=EXCIT_500V;         // 14 -> 5,0 V excitation
                end;
                InterfaceHBM.catman.IO.SetChannelProperty (can1, PROP20_EXCITATION, n1);                            if not Tratar_Erro_HBM then exit;

//              InterfaceHBM.catman.IO.SetSensorProperty(can1, 3 ,n1);                                            if not Tratar_Erro_HBM then exit;

              end;
          end;
        end;
      end;
    except
      bool1:=false;
    end;
  end;

  ConfigurarCanalHBM:=bool1;
  sleep(20);
end;

//******************************************************************************
//
function Configurar_Canais_Rack_HBM:boolean;
var
  i0,i1:integer;

begin
  configurar_canais_rack_HBM:=false;

  try
    InterfaceHBM.catman.IO.SetChannelActivation(0,0); // desativo todos os canais - depois ativo só os necessários
  except
    exit;
  end;
  if not Tratar_Erro_HBM then exit;

  for i1:=1 to Total_Canais_Detectados do
    if not configurarCanalHBM(i1) then
    begin
      i0:=1;
      exit;
    end;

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
var i1:integer;
begin
  TesteRodando:=false;
  TesteTerminado:=false;

  InterfaceHBM.catman.ACQ.StopDAQ;
  i1:=InterfaceHBM.catman.LastError;
end;

//******************************************************************************
//
function  PrepararAquisicaoHBM:boolean;
var i1:integer;
    r1:single;
begin

  TerminarAquisicaoHBM;

  (************Retirar esta seção quando no programa de teste ****************************************************************)

  if not InterfaceHBM.Programa_Teste then
  begin
    InterfaceHBM.catman.db.ClearAllChannels;

    zerar_posicao_buffer;
    fillchar(Ultimo_Valor_HBM,sizeof(Ultimo_Valor_HBM),0);

    for i1:=1 to Total_Canais_Detectados do seq_aq_ad[i1]:=i1;

    total_canais_ativos:=0;
    for i1:=1 to Total_Canais_Detectados do
    begin
      if conf_system^.canais_ad[i1].ativo then
      begin
        inc(total_canais_ativos);
        seq_aq_ad[conf_system^.canais_ad[i1].seq_ad]:=i1;

        with conf_system^.canais_ad[i1].canal do
        begin
          case tipo_modulo of
            IDS_AP801,             // 5506 - 8 canais pré amplificados
            IDS_AP801S6:           // 5523 - 8 canais pré amplificados com geração de voltagem 8V/16V
                 Fator_Escala[i1]:=escala_v10/10;
            IDS_AP810,
            IDS_AP814,
            IDS_AP815:
              begin
                if tipo_modulo=IDS_AP810 then r1:= AP810_V[excitacao]
                else r1:=AP814B_V[excitacao];

                 case bridge of
                   0:Fator_Escala[i1]:=escala_v10/sensib;
                   1:Fator_Escala[i1]:=1;
                   2:Fator_Escala[i1]:=1;
                   3:Fator_Escala[i1]:=1;
                   4:Fator_Escala[i1]:=1; //escala_v10*sensib/(1000*r1);
                 end;

              end;

            else Fator_Escala[i1]:=1;
          end;
          Fator_Escala[i1]:=Fator_Escala[i1]*conv_factor;
        end;
      end;
      InterfaceHBM.catman.IO.CBReset(i1);
    end;
  end;
  //*********************************** Fim da secao a retirar ****************************************************************)

  //Initialize all channels
  InterfaceHBM.catman.ACQ.InitDAQ(0);
  i1:=InterfaceHBM.catman.LastError;

  InterfaceHBM.catman.ACQ.GlobalCBEnable:=1;  // habilita a utilizacao do buffer circular
  i1:=InterfaceHBM.catman.LastError;
end;

//******************************************************************************
// os canais ja devem tersido configurados
//
function  IniciarAquisicaoHBM(f_amost:single; npt:longint):boolean;
var i1,i2:integer;
    s1:string;
begin
  IniciarAquisicaoHBM:=false;
  if (Total_Canais_Ativos=0) then exit;

  TerminarAquisicaoHBM;

  for i1:=1 to Total_Canais_Detectados do
  begin
    InterfaceHBM.catman.IO.CBReset(i1);
    if not Tratar_Erro_HBM then
    begin
      i2:=0;
      exit;
    end;
  end;

  Total_Pontos_aquisicao:=npt;
  InterfaceHBM.catman.ACQ.StartDAQ( Total_Pontos_aquisicao,     // SampleCount: Integer;
                                    f_amost, // SampleRate: Single;
                                    1,       // RepCount: Integer;
                                    0,       // WithTriggers: Smallint;
                                    1,       // FullStart: Smallint;
                                    '',      // const DiskFile: WideString;
                                    0);      // Compress: Integer); safecall;
  i1:=InterfaceHBM.catman.LastError;

  if i1=0 then // start OK -  vou inicializar as variaveis
  begin
    TesteRodando:=true;
    TesteIniciar:=false;
    TesteTerminado:=false;

    LastPos:=0;
    AD_nBuff:=1;
    AD_Save :=1;
    First_buffer:=true;
    Pos_data_in:=0;
    Pontos_Transferidos:=0;
    Last_pontos:=0;
    Satura_Pontos:=0;
    Last_Ponto_pos:=0;
  end;

  if i1<>0 then
    s1:=InterfaceHBM.catman.LastErrorDescription;
  IniciarAquisicaoHBM:=(i1=0);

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
      InterfaceHBM.catman.IO.AutoZero(seq_aq_ad[i1],r1,0,0);
      err1:=InterfaceHBM.catman.LastError;
      if err1<>0 then break;
    end;
  end
  else
  begin
    InterfaceHBM.catman.IO.AutoZero(nchn,r1,0,0);
    err1:=InterfaceHBM.catman.LastError;
  end;
  AplicarAutobalanceHBM:= (err1=0);
end;

//******************************************************************************
//
function AplicarCalibracaoHBM(nchn:integer; IsGlobal:boolean; ativar:integer):boolean;
var
  i1,err1:integer;
  r1:double;
  n1:OleVariant;

begin
  AplicarCalibracaoHBM:=false;
  if (ativar=1) then n1:=44 else n1:=42;
  if IsGlobal then  // global
  begin
    for i1:=1 to Total_Canais_Ativos do
    begin
      InterfaceHBM.catman.IO.AutoZero(seq_aq_ad[i1],r1,0,0);
      err1:=InterfaceHBM.catman.LastError;
      if err1<>0 then break;
    end;
  end
  else
  begin
    if conf_system^.canais_ad[nchn].canal.tipo_modulo in [IDS_AP814] then
    begin
      conf_system^.canais_ad[nchn].Calib_ativa:=ativar;
      InterfaceHBM.catman.IO.GetChannelProperty(nchn,25,n1);


      InterfaceHBM.catman.IO.SetChannelProperty(nchn,25,n1);
      err1:=InterfaceHBM.catman.LastError;
    end;
  end;
  AplicarCalibracaoHBM:= (err1=0);
end;

function Rack_Remoto_Local(rck:byte; rem1:boolean):boolean;
begin

  //****************************

  //****************************

end;

function  LerDadosHBM(var dat1:single_arr128):boolean;
begin
  dat1:=Ultimo_Valor_HBM;
end;

function  LerStatusAquisicaoHBM(var npt:integer):byte;
begin

  //****************************

  //****************************

end;

//**************************************************************************************
//**************************************************************************************
// Rotinas da janela de configuração
//**************************************************************************************
procedure inicializar_HBM(var reg1:HBMConfigType);
begin
  with reg1.Hard[2] do
  begin
    Ativo:=false;
    descricao:='m2';
    Tipo:=1;
    Comm:=0;
    Endereco:='192.168.000.134';
  end;

  with reg1.Hard[1] do
  begin
    Ativo:=false;
    descricao:='m1';
    Tipo:=1;
    Comm:=1;
    Endereco:='CP42p11314';
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.FormCreate(Sender: TObject);
var i1:integer;
begin
  inicializar_HBM(HBM);

  Programa_Teste:=true;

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

    BaudList.ItemIndex:=BaudR;
    BaudList.Visible:= (Comm>3);
    BaudLabel.Visible:=(Comm>3);
    Baud2Label.Visible:=(Comm>3);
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
//
procedure TInterfaceHBM.BaudListChange(Sender: TObject);
begin
  HBM.Hard[equipamento.TabIndex+1].BaudR:=BaudList.ItemIndex;
end;


//******************************************************************************
// ok
procedure TInterfaceHBM.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Programa_Teste then EncerrarInterfaceHBM;
end;

//******************************************************************************
// ok
procedure TInterfaceHBM.FormActivate(Sender: TObject);
begin
  if Programa_teste then IniciarInterfaceHBM;  // preciso fazer aqui senao nao consiguo acessar a interface. Limpo na JanelaAquisicao
  PrepararTab(Sender);
end;


//******************************************************************************
// ok
function TInterfaceHBM.executar(var reg1:HBMConfigType): boolean;
begin
  Programa_Teste:=false;
  BtnOK.Enabled:=false;
  
  // tirando os campos de trace
  width:=390;
  BtnPreparar.Visible:=false;
  BtnStart.Visible:=false;
  BtnStop.Visible:=false;
  BtnDialog.Visible:=false;
  ValText1.Visible:=false;
  ValText2.Visible:=false;

  text1.Visible:=false;
  text2.Visible:=false;
  text3.Visible:=false;
 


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
procedure TInterfaceHBM.BtnVerificarClick(Sender: TObject);
begin
  if ConectarEquipamentosHBM(true, HBM) then
  begin
    StatusCon.Color:=clGreen;
    StatusCon.Caption:='Detectado';
    BtnListar.Enabled:=true;
    BtnOk.Enabled:=true;
    BtnPreparar.Enabled:=true;
  end
  else
  begin
    StatusCon.Color:=clred;
    StatusCon.Caption:='Não Detect.';
    BtnListar.Enabled:=false;
    BtnOk.Enabled:=false;
    BtnPreparar.Enabled:=false;
  end;


  BtnListar.Enabled:=true;
//  BtnOk.Enabled:=true;


end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnListarClick(Sender: TObject);
var bool1:boolean;
    i0,i1,n1:integer;
    v1:OleVariant;
    s1:string;

begin
  if Programa_Teste then bool1:=true else bool1:=senha1.executar;
  if bool1 then
  begin
{    InterfaceHBM.catman.LastError;
    InterfaceHBM.catman.LastErrorDescription;

    InterfaceHBM.catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'TabelaIO.IOD');}

    InterfaceHBM.catman.ShowDialog(0);

{    InterfaceHBM.catman.LastError :=0;
    InterfaceHBM.catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'TabelaIO.IOD');

    // Acertar as caracteristicas da interface
    i0:=1;
    with HBM.Hard[i0] do
    begin
      InterfaceHBM.catman.io.GetDeviceProperty(i0,0,v1);  s1:=v1;// descricao da interface
      if s1<>descricao then
        descricao:=s1;

      InterfaceHBM.catman.io.GetDeviceProperty(i0,1,v1);  // tipo de equipamento
      n1:=v1;
      if (n1<>DevTypeCode[tipo]) then
      begin
        for i1:=0 to MaxDevType do
          if (n1=DevTypeCode[i1]) then begin tipo:=i1; break; end;
      end;

      InterfaceHBM.catman.io.GetDeviceProperty(i0,2,v1);  // tipo de interface
      n1:=v1;
      if (n1<>CommPortCode[Comm]) then
      begin
        for i1:=0 to MaxCommType do
          if (n1=CommPortCode[i1]) then begin Comm:=i1; break; end;
      end;

      InterfaceHBM.catman.io.GetDeviceProperty(i0,3,v1);  // taxa da Interface
      n1:=v1;
      if (n1<>CommBaudRate[BaudR]) then
      begin
        for i1:=0 to 4 do
          if (n1=CommBaudRate[i1]) then begin BaudR:=i1; break; end;
      end;

      InterfaceHBM.catman.io.GetDeviceProperty(i0,9,v1);  s1:=v1;// Endereco IP ou USB
      if s1<>Endereco then
        Endereco:=s1;

      PrepararTab(Sender);
    end;           }

{    for i1:=1 to 16 do
    begin
      InterfaceHBM.catman.io.GetChannelProperty(i1,1,v1);   // lendo o numero do modulo
    end;
 }
//   BtnOK.Enabled:=true;
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnConfigDBClick(Sender: TObject);
var bool1:boolean;
begin
  if Programa_Teste then bool1:=true else bool1:=senha1.executar;
  if bool1 then
  begin
    catman.ShowDialog(6);
    EncerrarInterfaceHBM;  // necessario pois o DB em memoria fica incompativel
    IniciarInterfaceHBM;
    BtnOk.Enabled:=false;
    StatusCon.Color:=clMedGray;
    StatusCon.Caption:='Não Verificado';
  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnPrepararClick(Sender: TObject);
var
  i,j1,IOChan, DevID, Source, HWType, HWSlot, HWSubSlot, ScaleType : Integer;
  Port, Bit, Signal, SRGroup : Integer;
  val1:double;
  i1:integer;

  ar1:array[0..127] of double;
  l1,p1:oleVariant;
  s1:string;

begin
  BtnStart.Enabled:=false;
  BtnStop.Enabled:=false;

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
    InterfaceHBM.catman.IO.ConnectChannel (IOChan, Source, HWType, HWSlot, HWSubSlot, Port, Bit, Signal, ScaleType, SRGroup, dt, Formula);
    //It's a good idea to provide a name for our channels
    InterfaceHBM.catman.IO.SetChannelProperty (IOChan, 1, 'ML801_' + IntToStr(i) + '_CH_' + IntToStr(j));
   end;
  end;
}

  //Finally we activate our newly created I/O channels for data acquisition. This is
  //important, since only active channels participate in DAQ!

  catman.ACQ.ClearIOActivation;

  For i := 1 To 16 do
  begin
    catman.IO.SetChannelProperty (i, PROP01_NAME, 'ML801_CH_' + IntToStr(i));
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP02_UNIT, 'Unid_' + IntToStr(i));
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP00_ACTIVE, false);
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP_SIZE_BUFFER, HBM_MAX_PONTOS_BUFF);
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP07_SAMPLE_RATE_GR, 0);
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP14_DT, 1/100);
    i1:=catman.LastError;

    catman.IO.SetChannelProperty (i, PROP13_TIME_UNIT, 1);
    i1:=catman.LastError;
  end;

//  catman.IO.SetChannelProperty (1, PROP_ACTIVE, true);                           i1:=catman.LastError;

  for i:=1 to 3 do
  begin
    catman.IO.SetChannelProperty (i, PROP00_ACTIVE, true);                           i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP08_SIGNAL, 0 );                             i1:=catman.LastError;
    catman.IO.SetChannelProperty (i, PROP09_SIGNAL_TYPE, 0 );                        i1:=catman.LastError;
{    catman.IO.SetChannelProperty (i, PROP_SENSORTYPE, TRANSD_QUART_AP14_120_3W);   i1:=catman.LastError;

    if i=1 then
    begin
      catman.IO.SetChannelProperty (i, PROP_EXCITATION, EXCIT_500V);                 i1:=catman.LastError;
//      catman.IO.SetChannelProperty (i, PROP_FILTER_CHARAC, FILTER_BUTTER);           i1:=catman.LastError;
//      catman.IO.SetChannelProperty (i, PROP_FILTER_FREQ, 929);                       i1:=catman.LastError;


      catman.IO.SetSensorProperty (i ,0,1);                                               if not Tratar_Erro_HBM then exit;
      catman.IO.SetSensorProperty (i , PROP_SENSORFROMDB,'SG 3 wire 120 Ohms');           if not Tratar_Erro_HBM then exit;
      catman.IO.SetSensorProperty (i, 12 , FILTER_BUTTER );            {tipo de filtro }         i1:=catman.LastError;
//      catman.IO.SetSensorProperty (i, 13 , 929 );            { valor do filtro}        i1:=catman.LastError;

{    end;
    catman.IO.SetChannelProperty (i, PROP_GAGE_FACTOR, 2 );                        i1:=catman.LastError;
}

(*

    catman.IO.SetSensorProperty(i, PROP_INUSE, 1);                                 i1:=catman.LastError;
    catman.IO.SetSensorProperty(i, PROP_SENSORFROMDB,'SG 3 wire 120 Ohms');        i1:=catman.LastError;

    if i=1 then
    begin
      catman.IO.SetSensorProperty (i, 3 , 0);              {excitacao em Volts}      i1:=catman.LastError;
      catman.IO.SetSensorProperty (i, 16 , 5);             {Valor da excitacao}      i1:=catman.LastError;
//    catman.IO.SetSensorProperty (i, 3 , EXCIT_500V);

      catman.IO.SetSensorProperty (i, 12 , 142 );            {tipo de filtro }         i1:=catman.LastError;
      catman.IO.SetSensorProperty (i, 13 , 929 );            { valor do filtro}        i1:=catman.LastError;
    end;

    catman.IO.SetSensorProperty (i, 14 , 2 );            {gage factor}             i1:=catman.LastError;
    catman.IO.SetSensorProperty (i, 15 , 1 );            {bridge factor}           i1:=catman.LastError;
*)


    InterfaceHBM.catman.ACQ.InitDAQ(i);
    i1:=InterfaceHBM.catman.LastError;

{    for j1:=0 to 37 do
    begin
      catman.IO.GetchannelProperty(i, j1, p1);
      i1:=catman.LastError;
    end;  }

    s1:=InterfaceHBM.catman.LastErrorDescription;

  end;

  Total_Canais_Ativos:=3;
  Total_Canais_Detectados:=3;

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

  s1:=InterfaceHBM.catman.LastErrorDescription;

  BtnStart.Enabled:=true;
  BtnPreparar.Enabled:=false;

end;

//******************************************************************************
//
procedure TInterfaceHBM.BtnStartClick(Sender: TObject);
begin
  valorc1:=0;
  if IniciarAquisicaoHBM(1000,0) then
  begin

    LastAmo:=0;
    LastPos:=0;

    timer1.Enabled:=true;

    BtnStart.Enabled:=false;
    BtnStop.Enabled:=true;

  end;
end;

//******************************************************************************
//
procedure TInterfaceHBM.Timer1Timer(Sender: TObject);
var s1:string;
    r1:double;

    i1,i2,n1:integer;

    vi,vf:OleVariant;
    val0:OleVariant;
    arr1:array[1..3,0..16100] of double;
    d1:integer;

begin
  catman.ACQ.Read(-1,1000,0,0);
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
    Val0:=Unassigned;

    if LastPos=0 then i1:=16000 else i1:=LastPos-1;
    r1:=arr1[1][i1];        str(r1:8:3,s1);         ValText1.Caption:=s1;
    r1:=arr1[2][i1];        str(r1:8:3,s1);         ValText2.Caption:=s1;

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
// *****  BtnPreparar.Enabled:=true;

end;


//******************************************************************************
//
procedure TInterfaceHBM.BtnDialogClick(Sender: TObject);
begin
  catman.ShowDialog(3);
end;


end.


