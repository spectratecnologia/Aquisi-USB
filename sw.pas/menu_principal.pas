unit menu_principal;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, Buttons, ExtCtrls, ComCtrls, XPMan;

type
  TMainForm = class(TForm)
    MenuPrincipal: TMainMenu;
    Window1: TMenuItem;
    Display_Sinal_Temporal: TMenuItem;
    SinaldeControleDriveDRV2: TMenuItem;
    SinalDesejadoDES2: TMenuItem;
    ErroE1: TMenuItem;
    Correono1: TMenuItem;
    Display_Auto_Espectro: TMenuItem;
    AutoEspectro2: TMenuItem;
    EspectroCruzado2: TMenuItem;
    Coerencia3: TMenuItem;
    FTranfernciaentreCanais1: TMenuItem;
    FiltroDigitalFIL1: TMenuItem;
    Display_ISO2631: TMenuItem;
    Display_Waterfall: TMenuItem;
    N3: TMenuItem;
    FuncaodeTransferenciafrf1: TMenuItem;
    N1: TMenuItem;
    ImprimirJanelas1: TMenuItem;
    JanelasCascata: TMenuItem;
    JanelasLadoLado: TMenuItem;
    MinimizarJanelas: TMenuItem;
    OrdenarIcones: TMenuItem;
    ANlise1: TMenuItem;
    AutoEspectro1: TMenuItem;
    EspectroCruzado1: TMenuItem;
    Coerncia2: TMenuItem;
    FTransfernciaentreCanais1: TMenuItem;
    WaterFall1: TMenuItem;
    N4: TMenuItem;
    Estatsticas1: TMenuItem;
    TimeatLevel1: TMenuItem;
    Level1: TMenuItem;
    DensidadedeProbabilidade1: TMenuItem;
    Fat2Mat1: TMenuItem;
    N7: TMenuItem;
    ProgramarSeqClculo1: TMenuItem;
    N10: TMenuItem;
    VerificarTarefas1: TMenuItem;
    Manipulao1: TMenuItem;
    RemoverMdia1: TMenuItem;
    SeleodeBlocos1: TMenuItem;
    SeleodeCanais1: TMenuItem;
    ConcatenarArquivos1: TMenuItem;
    CombinarEscalarArquivos1: TMenuItem;
    CanaisDerivados1: TMenuItem;
    N8: TMenuItem;
    PrepararFiltroDigital1: TMenuItem;
    CriarFil1: TMenuItem;
    FiltrarArquivoCanais1: TMenuItem;
    N9: TMenuItem;
    CalcularRoseta1: TMenuItem;
    AtrasarCanais1: TMenuItem;
    RetificarArquivo1: TMenuItem;
    IntegrarArquivoCanais1: TMenuItem;
    DerivarArquivoCanais1: TMenuItem;
    PeakSlice1: TMenuItem;
    DefinirSequenciadeManipulao1: TMenuItem;
    Iteracao1: TMenuItem;
    GeraoAleatria1: TMenuItem;
    LevantarFTransferncia1: TMenuItem;
    EliminarBandasClip1: TMenuItem;
    N2: TMenuItem;
    FiltrarSinalDesejado1: TMenuItem;
    CriarDriveInicial1: TMenuItem;
    SequnciadeIterao1: TMenuItem;
    Durabilidade1: TMenuItem;
    DefinirSequncia1: TMenuItem;
    ExecutarSequncia1: TMenuItem;
    Utilitrios1: TMenuItem;
    Help1: TMenuItem;
    HelpAboutItem: TMenuItem;
    StatusBar: TStatusBar;
    SinalDeResposta: TMenuItem;
    N11: TMenuItem;
    Histogramas2: TMenuItem;
    Estatsticas2: TMenuItem;
    TempoemNvel1: TMenuItem;
    CruzamentosporNvel1: TMenuItem;
    DensidadedeProbabilidade2: TMenuItem;
    Tabelas1: TMenuItem;
    Estatsticas3: TMenuItem;
    TempoemNvel2: TMenuItem;
    CruzamentoporNvel1: TMenuItem;
    DensidadedeProbabilidade3: TMenuItem;
    N12: TMenuItem;
    RangeP1: TMenuItem;
    Coletivo1: TMenuItem;
    N13: TMenuItem;
    AQuisio1: TMenuItem;
    CalibrarSistema1: TMenuItem;
    DigitalizarSinais1: TMenuItem;
    DigitalizarcomExcitacao1: TMenuItem;
    PlayBacksemDigitalizar1: TMenuItem;
    VerificarTarefas2: TMenuItem;
    N14: TMenuItem;
    ParametrosdeArquivosTempo1: TMenuItem;
    ConverterArquivos1: TMenuItem;
    Aquisi1: TMenuItem;
    Aquisi2: TMenuItem;
    RPCPC1: TMenuItem;
    Aquisi3: TMenuItem;
    RPCPC2: TMenuItem;
    Nastran2: TMenuItem;
    RPC991: TMenuItem;
    RPCPC3: TMenuItem;
    Nastran3: TMenuItem;
    RPC992: TMenuItem;
    Aquisi4: TMenuItem;
    NastranRPC991: TMenuItem;
    RemoverIntervalodeArquivo1: TMenuItem;
    RPCIII1: TMenuItem;
    ASCIISinalTemporal1: TMenuItem;
    ASCIIRainflow1: TMenuItem;
    ASCIIRangePair1: TMenuItem;
    ASCIITempoemNvel1: TMenuItem;
    ASCIICruzampNvel1: TMenuItem;
    ASCIIAutoEspectro1: TMenuItem;
    ASCIISinalTemporal2: TMenuItem;
    ASCIIRainflow2: TMenuItem;
    ASCIIRangePair2: TMenuItem;
    ASCIITempoemNvel2: TMenuItem;
    ASCIICruzampNvel2: TMenuItem;
    ASCIIAutoEspectro2: TMenuItem;
    RPCIII2: TMenuItem;
    RPCIII3: TMenuItem;
    RPCIIIpara1: TMenuItem;
    RPCPC991: TMenuItem;
    AQUISI5: TMenuItem;
    RPCPC4: TMenuItem;
    Timer1: TTimer;
    AnalisedeOrdem: TMenuItem;
    ASCIIpara1: TMenuItem;
    RPCPC20001: TMenuItem;
    AQUISI321: TMenuItem;
    RPCPC81: TMenuItem;
    N15: TMenuItem;
    AnlisedeOrdem1: TMenuItem;
    GeracaodeSinaisRegulares1: TMenuItem;
    Seno1: TMenuItem;
    Quadrada1: TMenuItem;
    Rampa1: TMenuItem;
    Si1: TMenuItem;
    ParametrosDrive1: TMenuItem;
    ParametrosDesejado1: TMenuItem;
    ParametrosErro1: TMenuItem;
    ParametrosCorrecao1: TMenuItem;
    N16: TMenuItem;
    AutoEspectroASD1: TMenuItem;
    ParametrosFRF2: TMenuItem;
    ParametrosINV1: TMenuItem;
    ParametrosEXP1: TMenuItem;
    ParametrosCOH1: TMenuItem;
    FiltroDigitalDIG1: TMenuItem;
    N17: TMenuItem;
    ArquivodeRainflowRNF1: TMenuItem;
    ArquivodeEstatsticasSTA1: TMenuItem;
    WaterFalldeAnlisedeOrdem1: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    SweepdeSeno1: TMenuItem;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    LoogBookASCparaRPCPCAQUISIMe1: TMenuItem;
    LogBookBINparaRPCPC1: TMenuItem;
    ASCII_DE: TMenuItem;
    CatManparaRPCPCAquisiMi1: TMenuItem;
    AnlisedeDIretrio1: TMenuItem;
    AutoEspectro3: TMenuItem;
    Coerencia1: TMenuItem;
    AnlisedeOrdem2: TMenuItem;
    WatterFalldoAutoEspectro1: TMenuItem;
    Estatisticas4: TMenuItem;
    TempoemNivel1: TMenuItem;
    CruzamentosporNivel1: TMenuItem;
    DensidadedeProbabilidade4: TMenuItem;
    Rainflow1: TMenuItem;
    N6: TMenuItem;
    N20: TMenuItem;
    AnlisedeDIretrio2: TMenuItem;
    RemoverMdia2: TMenuItem;
    FTranfernciaentreCanaisFTR1: TMenuItem;
    ASCIIRainflowPicoxVale1: TMenuItem;
    ASCIIRainflowAmplitudexMdia1: TMenuItem;
    N21: TMenuItem;
    MatrizdeDistribuioentre2Canais1: TMenuItem;
    ASCIIdosPicos1: TMenuItem;
    ArquivoASCIIdosPicos1: TMenuItem;
    CalcularRoseta2: TMenuItem;
    IntegrarArquivos1: TMenuItem;
    DerivarArquivos1: TMenuItem;
    ConverterMultiplosArquivos1: TMenuItem;
    N22: TMenuItem;
    ASCIIInstronSchenckpara1: TMenuItem;
    RPCPCAQUISIMi1: TMenuItem;
    AQUISI322: TMenuItem;
    RPCPC5: TMenuItem;
    ASCIITipo3paraRPCPCAQUISIMi1: TMenuItem;
    CatMan31paraRPCPCAquisiMi1: TMenuItem;
    CatmanArquivotipo50031: TMenuItem;
    N23: TMenuItem;
    DigitalizaodeSinaisHBM1: TMenuItem;
    ReAmostrarArquivo1: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    AnalisedeSeveridade1: TMenuItem;
    DensidadedeProbAcumulada1: TMenuItem;
    CatmanBINparaAquisiXP1: TMenuItem;
    ASCIIsemseparadoresemcabealho1: TMenuItem;
    RainflowdeMltiplosArquivos1: TMenuItem;
    N5: TMenuItem;
    FiltroDigital1: TMenuItem;
    XPManifest1: TXPManifest;
    DigitalizaodeSinaisST52001: TMenuItem;
    Preparar: TMenuItem;
    N26: TMenuItem;
    ConfigurarSenhadeAcesso2: TMenuItem;
    ConfigurarCondicionadores1: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    VerificaodoSistema1: TMenuItem;
    ExecutarTeste1: TMenuItem;
    CriarSequnciadeDUrabilidade1: TMenuItem;
    N27: TMenuItem;
    DigitalizaodeSinaisAQPC71: TMenuItem;
    ASCIIcomBasedeTempoIPEV1: TMenuItem;
    CalcularFRFdeArquivos1: TMenuItem;
    CriarDriveIntermediario1: TMenuItem;
    procedure UpdateMenuItems(Sender: TObject);
    procedure JanelasCascataClick(Sender: TObject);
    procedure JanelasLadoLadoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HelpAboutItemClick(Sender: TObject);
    procedure SinalDeRespostaClick(Sender: TObject);
    procedure ExecutarThreadClick(Sender: TObject);
    procedure VerificarTarefas1Click(Sender: TObject);
    procedure DispFrequenciaClick(Sender: TObject);
    procedure GeraoAleatria1Click(Sender: TObject);
    procedure ImprimirJanelas1Click(Sender: TObject);
    procedure FTranfernciaRPCClick(Sender: TObject);
    procedure LevantarFTransferncia1Click(Sender: TObject);
    procedure TempoemNvel2Click(Sender: TObject);
    procedure CruzamentoporNvel1Click(Sender: TObject);
    procedure DensidadedeProbabilidade3Click(Sender: TObject);
    procedure Estatsticas3Click(Sender: TObject);
    procedure Fat2Mat1Click(Sender: TObject);
    procedure Estatsticas2Click(Sender: TObject);
    procedure AnaliseBandasDisplay(Sender: TObject);
    procedure RangeP1Click(Sender: TObject);
    procedure ParametrosArquivoClick(Sender: TObject);
    procedure CriarFil1Click(Sender: TObject);
    procedure EliminarBandasClip1Click(Sender: TObject);
    procedure FiltroDigitalFIL1Click(Sender: TObject);
    procedure CruzamentosporNvel1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure DigitalizarSinais1Click(Sender: TObject);
    procedure AnlisedeOrdem1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Coerencia3Click(Sender: TObject);
    procedure FTranfernciaentreCanaisFTR1Click(Sender: TObject);
    procedure ConfigurarSenhadeAcesso1Click(Sender: TObject);
    procedure TestarSenha1Click(Sender: TObject);
    procedure MatrizdeDistribuioentre2Canais1Click(Sender: TObject);
    procedure ConverterMultiplosArquivos1Click(Sender: TObject);
    procedure CriarDriveInicial1Click(Sender: TObject);
    procedure DefinirSequenciaClick(Sender: TObject);
    procedure SequnciadeIterao1Click(Sender: TObject);
    procedure ExecutarSequncia1Click(Sender: TObject);
    procedure ReAmostrarArquivo1Click(Sender: TObject);
    procedure AnalisedeSeveridade1Click(Sender: TObject);
    procedure DigitalizaST5200Click(Sender: TObject);
    procedure VerificaodoSistema1Click(Sender: TObject);
    procedure ExecutarTeste1Click(Sender: TObject);
    procedure PrepararClick(Sender: TObject);
    procedure EspectroCruzado2Click(Sender: TObject);
    procedure ASCIIcomBasedeTempoIPEV1Click(Sender: TObject);
    procedure CalcularFRFdeArquivos1Click(Sender: TObject);
    procedure CriarDriveIntermediario1Click(Sender: TObject);
    procedure Iteracao1Click(Sender: TObject);

  private
    procedure CreateMDIChild(const Name: string);
    procedure ShowHint(Sender: TObject);

  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses structure, file_io, Janela_grafico, grafico_configurar, grafico_preparar_FTransf,
  Thread_Controle, TLevel_Numerico, Estat_Numerico, About, fat2mat_01,
  CONF_IMPRESSORA, ParametrosTempo, Concatenar_Arquivos, Selecionar_Canais,
  Preparar_Roseta, Preparar_Atraso_Canais, Converter_Arquivos01,
  Montar_filtro_Digital, RPC_Geracao_Aleatoria, RPC_Eliminar_Bandas,
  Janela_Aquisicao, USB_Control, Rack_basicas,
  Preparar_geracao_regular, fat2mat_basicas, Check_SSD, Outros_Conversores,
  Configurar_AD0,rotinas_uteis, dialogos_uteis, Alterar_senha, Senha, Matriz_distribuicao,
  RPC_Preparar_Durabilidade, RPC_Sequencia_Iteracao,
  Preparar_filtro_Digital, RPC_calculo, RPC_Janela_display, HBM_Interface,
  Reamostrar_Arquivo, Janela_Durabilidade, ParametrosFreq, RPC_Janela_Verifica, RPC_Preparar_Teste,
  RPC_Preparar_Sistema, RPC_Calcular_FRF, RPC_Drive_Intermediario;


{$R *.DFM}

//variaveis a utilizar no timer para verificar o status do modulo de protecao
var counter_chave:integer;
    checando_chave:boolean;

//******************************************************************************
//              opcoes da unit
//***********************************************

procedure TMainForm.FormCreate(Sender: TObject);
var s1,s2:string;
begin

  ForceCurrentDirectory:=true;  // para abrir sempre no diretorio atual;

{  tm1:=Now;
  DecodeDate(tm1, Year, Month, Day);
  if ((year=2001) and (month>04)) or (year<>2001) then halt;
}

//  Tipo_sistema:=1;

  Application.OnHint := ShowHint;
  Screen.OnActiveFormChange := UpdateMenuItems;

  case tipo_sistema of
    0,1:begin
        s1:=' Spectra Tecnologia - Sistema de Controle RPC-PC ';
        dir_instalacao:='c:\RPCPC\';
        str_programa:='RPCPC XP';
      end;
    2:begin
        s1:=' Spectra Tecnologia - Sistema de Aquisição de Dados AQUISI ';
        dir_instalacao:='c:\AQUISI\';
        str_programa:='Aquisi XP';

        Max_Canais_AD_Ativos:=128;

      end;
  end;
  s1:=s1+ ' - V1.90b_22';

  str(usuario:3,s2);
  case usuario of
    20..30: MainForm.Caption:=s1+' [Volvo do Brasil - Licença:'+s2+']';
    31,32,33,
    41,42,43: MainForm.Caption:=s1+' [Daimler Chrysler - Licença:'+s2+']';
    60,61,62: MainForm.Caption:=s1+' [Whirlpool - Licença:'+s2+']';
    70,71,72: MainForm.Caption:=s1+' [Volkswagen Brasil - Licença:'+s2+']';
    else MainForm.Caption:=s1+' [Licença:'+s2+']';
  end;


  if not DirectoryExists(dir_instalacao) then createdir(dir_instalacao);

  new(conf_system);
  new(conf_ST9000);
  ler_registro_configuracao(conf_system,false);
  ler_registro_ST9000(conf_ST9000,false);
  Acessar_Last_FileName(true);

  First_Conf_Rack:=true;

  DigitalizaodeSinaisHBM1.Visible:= Habilitar_HBM;

  AnalisedeSeveridade1.Enabled:=Habilitar_Severidade;

  if tipo_sistema=2 then
  begin
    ConfigurarCondicionadores1.Visible:=false;

    Iteracao1.Visible:=false;
    Durabilidade1.Visible:=false;

    Calibrarsistema1.Visible:=false;
    DigitalizarcomExcitacao1.visible:=false;
    PlayBacksemDigitalizar1.Visible:=false;
    FuncaodeTransferenciafrf1.visible:=false;
    n11.visible:=false;

    GeracaodeSinaisRegulares1.Visible:=false;
    N15.Visible:=false;

    Display_Sinal_Temporal.Visible:=false;
    EspectroCruzado2.Visible:=false;

    ParametrosDrive1.Visible:=false;
    ParametrosDesejado1.Visible:=false;
    ParametrosErro1.Visible:=false;
    ParametrosCorrecao1.Visible:=false;
    ParametrosFRF2.Visible:=false;
    ParametrosInv1.Visible:=false;
    ParametrosExp1.Visible:=false;
    ParametrosCOH1.visible:=false;
  end;

  case usuario of
    40:begin // Bosch
         Display_Auto_Espectro.Enabled:=false;
         RangeP1.Enabled:=false;
         Coletivo1.Enabled:=false;

         AutoEspectro1.Enabled:=false;
         Analisedeordem.enabled:=false;
         Fat2Mat1.Enabled:=false;
         CalcularRoseta1.Enabled:=false;
         AtrasarCanais1.Enabled:=false;
         RetificarArquivo1.Enabled:=false;
         IntegrarArquivoCanais1.Enabled:=false;
         DerivarArquivoCanais1.Enabled:=false;
       end;
    51:begin // MWM
         com_Fat2Mat:=false;
         Fat2Mat1.Enabled:=false;
       end;
    60:begin
         AnalisedeSeveridade1.Enabled:=true;
       end;
  end;


  if not em_desenvolvimento then
  begin
    ConfigurarCondicionadores1.Enabled := Com_hardware;

    CalibrarSistema1.Enabled := Com_hardware;
    DigitalizarSinais1.Enabled := Com_hardware;
    DigitalizarcomExcitacao1.Enabled := Com_hardware;
    PlayBacksemDigitalizar1.Enabled := Com_hardware;
  end;


  if Com_Fat2Mat then
  begin
    new( reg_Fat2Mat_head);
    new( reg_Fat2Mat_arr );
    ler_lib_Fat2Mat (false,reg_Fat2Mat_Head,reg_Fat2Mat_arr);
  end;

  Fat2Mat1.Enabled:= Com_Fat2Mat;

  top:=0;
  left:=0;

  TotalJanelas:=0;
  Timer1.Enabled:=true;

  counter_chave:=0;
  checando_chave:=false;

end;

//******************************************************************************
procedure TMainForm.FormDestroy(Sender: TObject);
begin
  Screen.OnActiveFormChange := nil;
end;

//******************************************************************************
procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
var i1:integer;
    s1:string;
begin

  str(Total_arquivos_abertos:4,s1);  s1:='Arquivos: '+s1;
  if not confirmar_acao('ATENÇÃO',s1,'Deseja Terminar o Programa?') then
  begin
    Action:=caNone;
    exit;
  end;

  for i1:=1 to MDIChildCount do MDIChildren[i1-1].Close;

  gravar_registro_configuracao(conf_system,false);
  gravar_registro_ST9000 (conf_ST9000,false);
  Acessar_Last_FileName(false);

  dispose(conf_system);
  dispose(conf_ST9000);

  if Com_Fat2Mat then
  begin
    gravar_lib_Fat2Mat (false,reg_Fat2Mat_Head,reg_Fat2Mat_arr);
    dispose( reg_Fat2Mat_head);
    dispose( reg_Fat2Mat_arr );
  end;

  Encerrar_Driver_USB;
  
end;


//***********************************************
//       opcoes do menu de configuracao
//***********************************************


//************************************************
//            opcoes do menu de Display
//************************************************
procedure TMainForm.UpdateMenuItems(Sender: TObject);
begin
  JanelasCascata.Enabled:=MDIChildCount > 0;
  JanelasLadoLado.enabled:=MDIChildCount > 0;
  ImprimirJanelas1.enabled:=MDIChildCount>0;
  MinimizarJanelas.enabled:=MDIChildCount>0;
  OrdenarIcones.Enabled:=MDIChildCount>0;
end;

//******************************************************************************
procedure TMainForm.CreateMDIChild(const Name: string);
var
  Child: TMDIChild;
begin
  { create a new MDI child window }
  Child := TMDIChild.Create(Application);
  child.tag:=1;
  Child.Caption := Name;
end;

//******************************************************************************
procedure TMainForm.ShowHint(Sender: TObject);
begin
  StatusBar.SimpleText := Application.Hint;
end;

//******************************************************************************
procedure TMainForm.JanelasCascataClick(Sender: TObject);
begin
  Cascade;
end;

//******************************************************************************
procedure TMainForm.JanelasLadoLadoClick(Sender: TObject);
begin
  tile;
end;

//******************************************************************************
procedure TMainForm.SinalDeRespostaClick(Sender: TObject);
var st1:string;
    i1:integer;
begin
  i1:=(Sender as TMenuItem).Tag - 1300;

  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - Sinal no Tempo';
  if Configurar_Grafico.executar(Sender,false,i1,0,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;

end;

//******************************************************************************
procedure TMainForm.DispFrequenciaClick(Sender: TObject);
var st1:string;
begin
  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - AutoEspectro';
  if Configurar_Grafico.executar(Sender,false,10,1,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;
end;

//******************************************************************************
procedure TMainForm.FiltroDigitalFIL1Click(Sender: TObject);
var st1:string;
begin
  Configurar_Grafico.LimparListas(Sender,false,true);
  Configurar_Grafico.grafico.tipo_arquivo:=17;
  if Configurar_Grafico.LerArquivos(Sender) then
  begin
    str((MDIChildCount+1):2,st1);
    with Configurar_Grafico do
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=14;
      grafico.tipo_grafico:=1;
      grafico.TituloJanela:='Janela '+st1+' - Filtro Digital';

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;
end;

//******************************************************************************
procedure TMainForm.FTranfernciaRPCClick(Sender: TObject);
var st1:string;
begin
  if Configurar_Grafico_FTrans.executar(true, conf_system^.grafico) then
  begin
    str(MDIChildCount:2,st1);
    conf_system^.grafico.TituloJanela:='Janela '+st1;
    CreateMDIChild(conf_system^.grafico.TituloJanela);
  end;
  

{  Configurar_Grafico_FTrans.LimparListas(Sender,false,true);
  if Configurar_Grafico_FTrans.LerArquivos(Sender) then
  begin
    str(MDIChildCount:2,st1);
    with Configurar_Grafico_Ftrans do
    begin
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=15;
      grafico.tipo_grafico:=3;
      grafico.EscalaX[1].TipoEscala:=1;
      grafico.EscalaY[1].TipoEscala:=1;
      grafico.TituloJanela:='Janela '+st1;
      primeira_vez:=true;

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;  }
end;

//***********************************************
//       opcoes do menu de Analise
//***********************************************

//******************************************************************************
procedure TMainForm.ExecutarThreadClick(Sender: TObject);
var i1:integer;
    arr1: byte_arr128;
begin
  i1:=(Sender as TMenuItem).Tag;
  ThreadControle.Executar_Calculo(i1,0,0,0,arr1);
end;

//******************************************************************************
procedure TMainForm.VerificarTarefas1Click(Sender: TObject);
begin
  ThreadControle.Show;
end;

//******************************************************************************
procedure TMainForm.TempoemNvel2Click(Sender: TObject);
begin
  LevelNumerico.executar(true,0,0,0,0,'');
end;

//******************************************************************************
procedure TMainForm.CruzamentoporNvel1Click(Sender: TObject);
begin
  LevelNumerico.executar(true,0,0,1,0,'');
end;

//******************************************************************************
procedure TMainForm.DensidadedeProbabilidade3Click(Sender: TObject);
begin
  LevelNumerico.executar(true,0,0,2,0,'');
end;

//******************************************************************************
procedure TMainForm.Estatsticas3Click(Sender: TObject);
begin
  with EstatNumerico do
  begin
    if not OpenDialog1.Execute then exit;
    TipoDisplay:=1;
    NomeArquivo:=OpenDIalog1.FileName;
    executar;
  end;
end;

//******************************************************************************
procedure TMainForm.Fat2Mat1Click(Sender: TObject);
var
  Child: TFat2MatChild;
  s1:string;
begin
  str((MDIChildCount+1):2,s1);
  s1:='Janela '+s1+' - Fat2Mat' ;

  // create a new MDI child window
  Child := TFat2MatChild.Create(Application);
  Child.Tag:=100;
  Child.Caption := s1;
end;

//******************************************************************************
procedure TMainForm.EspectroCruzado2Click(Sender: TObject);
var st1:string;
begin
  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - Espectro Cruzado';
  if Configurar_Grafico.executar(Sender,false,11,1,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;
end;

procedure TMainForm.Estatsticas2Click(Sender: TObject);
var st1:string;
begin
  Configurar_Grafico.LimparListas(Sender,false,true);
  Configurar_Grafico.grafico.tipo_arquivo:=20;
  if Configurar_Grafico.LerArquivos(Sender) then
  begin
    str((MDIChildCount+1):2,st1);
    with Configurar_Grafico do
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=20;
      grafico.tipo_grafico:=0;
      grafico.TituloJanela:='Janela '+st1+' - Histograma';

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;
end;


//***********************************************
//       opcoes do menu de Manipulacao
//***********************************************


//***********************************************
//       opcoes do menu de Iteracao
//***********************************************

//******************************************************************************
procedure TMainForm.PrepararClick(Sender: TObject);
begin
  RPCPrepararSistema.executar;
end;

//******************************************************************************
procedure TMainForm.VerificaodoSistema1Click(Sender: TObject);
begin
  RPCJanelaVerifica.executar
end;

//******************************************************************************
procedure TMainForm.ExecutarTeste1Click(Sender: TObject);
begin
  RPC_PrepararTeste.executar(0);
end;

//******************************************************************************
procedure TMainForm.GeraoAleatria1Click(Sender: TObject);
begin
  RPCGeracaoAleatoria.Executar;
end;

//******************************************************************************
procedure TMainForm.LevantarFTransferncia1Click(Sender: TObject);
begin
  RPC_PrepararTeste.executar(1);
// RPCCalculo.Calcular_transf_function (0,'white8.dri','Resp','joao');
// RPCCalculo.Calcular_transf_function (1,'white8.dri','Resp8','joaoM');
//  RPCMedirFRF.Executar;
end;

//******************************************************************************
procedure TMainForm.CalcularFRFdeArquivos1Click(Sender: TObject);
begin
  RPC_CalcularFRF.executar;
end;


//******************************************************************************
procedure TMainForm.EliminarBandasClip1Click(Sender: TObject);
begin
  RPCEliminarBandas.Executar;
end;

//******************************************************************************
procedure TMainForm.CriarDriveInicial1Click(Sender: TObject);
var p1:ptr_Param_calculo;
    PesoCan:word_arr16;
    i1:integer;

    s1,s2:string;
begin
  new(p1);
  InicializarParametros(p1);
  p1^.InFile1:=LastFileName[5];  // DES
  p1^.InFile2:=LastFileName[4];  // EXP
  p1^.GanhoInicial:=conf_system^.Ganho_Ini; // em %

  if PrepararFiltroDigital.executar(3,p1)=MrOk then
  begin
    with p1^ do
    begin
      for i1:=1 to 16 do PesoCan[i1]:=GanhoInicial;
      if RpcCalculo.Calcular_Convolucao(1,Infile1,InFile2,OutFile,PesoCan,aux_descricao) then
      begin
        LastFileName[5]:=InFile1;  // DES
        LastFileName[4]:=InFile2;  // EXP
        LastFileName[2]:=OutFile;  // DRI
        conf_system^.Ganho_Ini:=GanhoInicial;
      end;
    end;
  end;
  dispose(p1);
end;

procedure TMainForm.CriarDriveIntermediario1Click(Sender: TObject);
begin
  //
  if RPCDriveIntermediario.executar() then
  begin



  end;

end;

//******************************************************************************
procedure TMainForm.SequnciadeIterao1Click(Sender: TObject);
begin
  if SequenciaIteracao.executar(true) then
  begin
    RPCJanelaDisplay.executar_iteracao;
//    RPC_PrepararTeste.executar(2);
  end;
end;

//***********************************************
//       opcoes do menu de Durabilidade
//***********************************************

//******************************************************************************
procedure TMainForm.DefinirSequenciaClick(Sender: TObject);
begin
  PrepararDurabilidade.executar((Sender as TmenuItem).tag);
end;

//******************************************************************************
procedure TMainForm.ExecutarSequncia1Click(Sender: TObject);
var fname:string;
begin
  if PrepararDurabilidade.Selecionar(fname) then RPCJanelaDisplay.Executar_Durabilidade(fname);
end;


//***********************************************
//       opcoes do menu de Utilitarios
//***********************************************

//******************************************************************************
procedure TMainForm.ParametrosArquivoClick(Sender: TObject);
begin
  if ((Sender as TMenuItem).Tag<10) or ((Sender as TMenuItem).Tag>=20) then
    ParametrosArquivoTempo.executar(true,(Sender as TMenuItem).Tag,'')
  else
    ParametrosArquivoFreq.executar(true,(Sender as TMenuItem).Tag,'')
end;

//***********************************************
//       opcoes do menu de Help
//***********************************************
procedure TMainForm.HelpAboutItemClick(Sender: TObject);
begin
  AboutBox.executar;
end;

//******************************************************************************
procedure TMainForm.ImprimirJanelas1Click(Sender: TObject);
begin
  if mainform.MDIChildCount=0 then exit;
  Configurar_Impressora.executar;
end;

procedure TMainForm.Iteracao1Click(Sender: TObject);
begin

end;

//******************************************************************************
procedure TMainForm.AnaliseBandasDisplay(Sender: TObject);
var st1:string;
    n1:integer;
begin
  n1:= (Sender as TMenuItem).tag;
  Configurar_Grafico.LimparListas(Sender,false,true);
  Configurar_Grafico.grafico.tipo_arquivo:=n1;
  if Configurar_Grafico.LerArquivos(Sender) then
  begin
    str((MDIChildCount+1):2,st1);
    with Configurar_Grafico do
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=n1;
      grafico.tipo_grafico:=0;
      case n1 of
        30:grafico.TituloJanela:='Janela '+st1+' - Histograma de Tempo em Nível';
        31:grafico.TituloJanela:='Janela '+st1+' - Histograma de Cruzamento por Nível';
        32:grafico.TituloJanela:='Janela '+st1+' - Histograma de Densidade de Probabilidade';
        33:grafico.TituloJanela:='Janela '+st1+' - Histograma de Densidade de Probabilidade Acumulada';
      end;

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;
end;

//******************************************************************************
procedure TMainForm.RangeP1Click(Sender: TObject);
var st1:string;
    i1:integer;
begin
  i1:=(Sender as TMenuItem).Tag;
  Configurar_Grafico.LimparListas(Sender,false,true);
  Configurar_Grafico.grafico.tipo_arquivo:=i1;
  if Configurar_Grafico.LerArquivos(Sender) then
  begin
    str((MDIChildCount+1):2,st1);
    with Configurar_Grafico do
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=i1;
      grafico.tipo_grafico:=0;
      grafico.TituloJanela:='Janela '+st1+' - Range-Pair';
      if i1=41 then grafico.TituloJanela:=grafico.TituloJanela + ' Acumulativo';

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;
end;


//******************************************************************************
procedure TMainForm.CriarFil1Click(Sender: TObject);
var s1:string;
begin
  PrepararFiltro.Executar(false,0,0,s1);
end;


//******************************************************************************
procedure TMainForm.CruzamentosporNvel1Click(Sender: TObject);
var st1:string;
begin
  Configurar_Grafico.LimparListas(Sender,false,true);
  Configurar_Grafico.grafico.tipo_arquivo:=31;
  if Configurar_Grafico.LerArquivos(Sender) then
  begin
    str((MDIChildCount+1):2,st1);
    with Configurar_Grafico do
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=31;
      grafico.tipo_grafico:=0;
      grafico.TituloJanela:='Janela '+st1+' - Histograma de Cruzamento por Nível';

      ShowModal;

      if ModalResult=mrOK then
      begin
        conf_system^.grafico:=grafico;
        CreateMDIChild(grafico.TituloJanela);
      end;
    end;
  end;
end;

//******************************************************************************
procedure TMainForm.Timer1Timer(Sender: TObject);
var st1:string;
begin
  if TotalJanelas>0 then
  begin
    Timer1.enabled:=false;

    while TotalJanelas>0 do
    begin
      Case Tipo_Display[TotalJanelas] of
        1:begin   // Sinal Temporal
            str((MDIChildCount+1):2,st1);
            st1:='Janela '+st1+' - Sinal no Tempo';
            if Configurar_Grafico.executar(Sender,true,0,0,st1,DisplayName[TotalJanelas]) then
            begin
              conf_system^.grafico:=Configurar_Grafico.grafico;
              CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
            end;
          end;
        3:begin   // Estatisticas
            with EstatNumerico do
            begin
              TipoDisplay:=1;
              NomeArquivo:=DisplayName[TotalJanelas];
              executar;
            end;
          end;
        4,         // Time at Level
        5,         // Level crossing
        6:begin    // densidade de probabilidade
            LevelNumerico.executar(false,left+10,top+40,Tipo_Display[TotalJanelas]-4,1,DisplayName[TotalJanelas]);
          end;
        7:begin     // Rainflow
          end;
        40,         // Range-Pair
        41:begin    // coletivo
             str((MDIChildCount+1):2,st1);
             st1:='Janela '+st1+' - Range-Pair';
             if Tipo_Display[TotalJanelas] =41 then st1:=st1 + ' Acumulativo';

            if Configurar_Grafico.Executar(Sender,true,Tipo_Display[TotalJanelas],0,st1,DisplayName[TotalJanelas]) then
            begin
              conf_system^.grafico:=Configurar_Grafico.grafico;
              CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
            end;
          end;
        10,         // AutoEspectro
        12,         // Coerencia
        14,         // F. Transferencia
        13:begin    // Analise de ordem
            str((MDIChildCount+1):2,st1);
            st1:='Janela '+st1+' - AutoEspectro';
            if Configurar_Grafico.executar(Sender,true,Tipo_Display[TotalJanelas],1,st1,DisplayName[TotalJanelas]) then
            begin
              conf_system^.grafico:=Configurar_Grafico.grafico;
              CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
            end;
          end;
      end;
      dec(TotalJanelas);
    end;

    Timer1.Enabled:=true;
  end;

  inc (counter_chave);
  if (counter_chave>300) and (not checando_chave) and (not em_desenvolvimento) then
  begin
    checando_chave:=true;
    if not Status_SSD then Application.Terminate;
    checando_chave:=false;
    counter_chave:=0;
  end;
  
end;

//******************************************************************************
procedure TMainForm.DigitalizaST5200Click(Sender: TObject);
begin
  //
end;

procedure TMainForm.DigitalizarSinais1Click(Sender: TObject);
var reg1:HBMConfigType;
begin
  Aquisicao_Spectra:=(Sender as TMenuItem).tag =202;
  Timer1.Enabled:=false;

  if Aquisicao_Spectra then
  begin
    if com_hardware then USBControl.Iniciar_USB;

    Ler_Configuracao_Rack;

    if SemRack and (not Em_Desenvolvimento) then mensagem_erro(9900,'Rack Externo não detectado.','Verificar Conexões e cabos.')
    else JanelaAquisicao.Executar;

  end
  else
  begin
    reg1:=conf_system^.HBM;

    //***************************

    IniciarInterfaceHBM;  // preciso fazer aqui senao nao consiguo acessar a interface. Limpo na JanelaAquisicao

    if InterfaceHBM.executar(reg1) then
    begin
      DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
      crono(0);

      SemRack:= not ConectarEquipamentosHBM(false, reg1);
      if SemRack and (not Em_Desenvolvimento) then mensagem_erro(9900,'Rack Externo não detectado.','Verificar Conexões e cabos.')
      else
      begin
        conf_system^.HBM:=reg1;
        JanelaAquisicao.Executar;
      end;
    end;
    EncerrarInterfaceHBM;

  end;

  Timer1.Enabled:=true;
end;

//******************************************************************************
procedure TMainForm.AnlisedeOrdem1Click(Sender: TObject);
var st1:string;
begin
  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - Análise de Ordem';
  if Configurar_Grafico.executar(Sender,false,13,1,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;
end;


procedure TMainForm.ASCIIcomBasedeTempoIPEV1Click(Sender: TObject);
begin

end;

//******************************************************************************
procedure TMainForm.FormActivate(Sender: TObject);
begin
  checando_chave:=true;
  if not Status_SSD then Application.Terminate;
  checando_chave:=false;
end;

//******************************************************************************
procedure TMainForm.Coerencia3Click(Sender: TObject);
var st1:string;
begin
  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - Coerencia';
  if Configurar_Grafico.executar(Sender,false,12,1,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;
end;

//******************************************************************************
procedure TMainForm.FTranfernciaentreCanaisFTR1Click(Sender: TObject);
var st1:string;
begin
  str((MDIChildCount+1):2,st1);
  st1:='Janela '+st1+' - Função de Tranferência entre Canais';
  if Configurar_Grafico.executar(Sender,false,14,3,st1,'') then
  begin
    conf_system^.grafico:=Configurar_Grafico.grafico;
    CreateMDIChild(Configurar_Grafico.grafico.TituloJanela);
  end;
end;

//******************************************************************************
procedure TMainForm.ConfigurarSenhadeAcesso1Click(Sender: TObject);
begin
  AlterarSenha.Executar;
end;

//******************************************************************************
procedure TMainForm.TestarSenha1Click(Sender: TObject);
begin
  Senha1.executar;
end;

//******************************************************************************
procedure TMainForm.MatrizdeDistribuioentre2Canais1Click(Sender: TObject);
begin
  MatrizDistribuicao.executar;
end;

//******************************************************************************
procedure TMainForm.ConverterMultiplosArquivos1Click(Sender: TObject);
var  arr1: byte_arr128;
begin
  ThreadControle.Executar_Calculo(9000,0,0,0,arr1);
end;


//******************************************************************************
procedure TMainForm.ReAmostrarArquivo1Click(Sender: TObject);
begin
  ReamostrarArquivo.executar(true,'','',0);
end;

//******************************************************************************
procedure TMainForm.AnalisedeSeveridade1Click(Sender: TObject);
begin
  JanelaDurabilidade.executar;
end;

end.

