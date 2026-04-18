unit UGlobais;

interface

uses
  ThPlotagem, UThreadEP1, UEP2, UThreadEp3, Classes, Chart, UMostrador,
  UConstantes, UTipos, UEP4, Wintypes, Structure_reduzido, FileIO, IO_BAS,Math;

type
    TIteradorGraficos  = class(TObject)
    public
        constructor Create();
        function    MoveNext(): Boolean;
        function    GetCurrent(): TChart;
    private
        contador: Integer;
    end;


var
  thread_plotagem: ThreadPlotagem;
  thread_ep1: TThreadEP1;
  ep2: TEP2;
  thread_ep3: ThreadUSBConversao;
  ep4: TEP4;

  escala_horizontal: Double;

  canal_ativo: Integer;
//  taxa_amostragem: Double;

  canais: Array [1 .. NUM_CANAIS] of TCanal;
  mostradores: Array [1 .. NUM_CANAIS] of TMostrador;
  graficos: Array [1 .. NUM_CANAIS] of TChart;
  ultimo_ponto: Array [1 .. NUM_CANAIS] of Smallint;

  CaminhoArquivoDados: String = 'C:/dados.st5000';


  // temporarios
//  canais_temporarios: array[1 .. NUM_CANAIS] of TCanal;


  // debug
  debug_mode: Boolean = True;

  // privados
  inicializacao_USB_ok: Boolean;
  FLog: TextFile;
  FRC_arquivo_log: TRTLCriticalSection;
  FileHeader: ptr_file_head;
  FArquivoDados: File;

  /// private RF
  FMatrizRF: array [1..NUM_CANAIS] of rain_type;
  FRainflowTerminado: array [1..NUM_CANAIS] of Boolean;
  FArquivoRF: File;

  /// privados AD

  InicioTeste:TdateTime;

  FBufferAD: array[1..128] of ivetor_dados;   // buffer com os dados de AD
  FBuffer_Atual: integer = Low(FBufferAD);    // Buffer atual dos dados chegando pela USB
  FBuffer_Salvo: integer = Low(FBufferAD);    // Próximo buffer de dados em memoria a salvar quando for necessário
  FContadorBufferAD: Integer = Low(FBufferAD);
  FMaxPontosBuffer: integer = High(FBufferAD[1]);  // maximo de dt completos por buffer (pontos*canais)
  FPontos: Integer;
  FEscreveEmDisco: Boolean;
  FRodandoAquisicao: Boolean;

  function GetGrafico(num_canal: Integer): TChart;


  function GetNumeroCanal(graf: TChart): Integer;
  function GetMostrador(num_canal: Integer): TMostrador;

  function GetEscalaHorizontal(): Double;
  procedure SetEscalaHorizontal(d: Double);
  procedure AvancaEscalaHorizontal(incremento: Integer);
  function GetProximoCanal(num_canal: Integer): Integer;
  function InicializaUSB(): Boolean;

  procedure IniciaThreads();
  procedure InicializaVariaveisGraficos();
  procedure SetTaxaAquisicao(t: Double);
  function  GetTaxaDeAquisicao(): Double;
  procedure SetCanalAtivo(i: Integer);
  procedure InicializaCanais();
  function TransformaEmUE(s: SmallInt; canal: TCanal): Extended;



  // Metodos callback do Controller
  procedure AumentaEscalaHorizontal();
  procedure DiminuiEscalaHorizontal();
  procedure ClicouNoGrafico(graf: TChart);
  procedure Destroi();
  procedure ConfirmouConfiguracaoDosCanais();
  procedure FechaAplicacao();
  procedure IniciaAquisicao(EscreveEmDisco: Boolean = True);
  procedure ParaAquisicao();
  procedure EscreveRegistroAD();
  procedure WriteLog(s: String; excecao: Boolean = False);
  procedure ConfiguraFundosDeEscala();
  procedure AjustaGraficoCanalAtivo(Auto:boolean);
  procedure AdicionaRegistroAD(buf: PByte; len: Integer);
  procedure CallbackPrepararTeste();
  procedure CallbackMostradoresTimer();
  procedure LimparDigitais();
  function  ContaCanaisAtivos(): Integer;  
  function  Checar_Escala_Canal(can1:byte):boolean;
  procedure ConfigurarOFFS_ST5200(can:byte);
  procedure ConfigurarCanalST5200(can:byte; checar:boolean);
  procedure ConfiguraMuxST5200;
  procedure ProgramarTipoCanaisST5200();


  // grafico
  procedure LimpaGrafico(grafico: TChart; canal: Integer);
  procedure CallbackCongelarGrafico();
  procedure CallbackDescongelarGrafico();


  // Rainflow
  procedure CallbackAtivaRainflow();
  procedure CallbackDesativaRainflow();
  procedure CallbackFechaRainflow();
  procedure CallbackBaixaRainflow();
  procedure CallbackZerarRainflow();
  procedure CallbackSetaPattern();
  procedure CallbackStatusRainflow();




implementation

uses
  SysUtils, Dialogs, FJanelaST5000, ExtCtrls,
  Windows, Forms, IniFiles, Preparar_Teste, Rotinas_Uteis, TeEngine, Mensagem_erro;

function USBDevice_new(hnd: THandle): Boolean; cdecl; far; external 'usb.dll';
procedure USBDevice_destroy(); cdecl; far; external 'usb.dll';
function USBDevice_Open(d: UCHAR): Boolean; cdecl; far; external 'usb.dll';
function USBDevice_DeviceCount(): Integer; cdecl; far; external 'usb.dll';
function USBDevice_EndPointCount(): Integer; cdecl; far; external 'usb.dll';
function USBDevice_VendorID(): Integer; cdecl; far; external 'usb.dll';
function USBDevice_ProductID(): Integer; cdecl; far; external 'usb.dll';
function USBDevice_LastLen(ep: Integer): Integer; cdecl; far; external 'usb.dll';
procedure USBDevice_Close(); cdecl; far; external 'usb.dll';

function USBEndPoint_Address(endpoint: Integer): UCHAR; cdecl; far; external 'usb.dll';
function USBEndPoint_Attributes(endpoint: Integer): UCHAR; cdecl; far; external 'usb.dll';
function USBEndPoint_BulkOutEndPtNumber(): Integer; cdecl; far; external 'usb.dll';
function USBEndPoint_BulkInEndPtNumber(): Integer; cdecl; far; external 'usb.dll';
function USBEndPoint_XferData(buf: PByte; len: Longint; ep: Integer): Boolean; cdecl; far; external 'usb.dll';
function USBEndPoint_IsIn(ep: Integer): Boolean; cdecl; far; external 'usb.dll';
procedure USBEndPoint_SetTimeout(ep: Integer; timeout: Integer); cdecl; far; external 'usb.dll';

function GetGrafico(num_canal: Integer): TChart;
begin
     result := graficos[num_canal];
end;

function GetMostrador(num_canal: Integer): TMostrador;
begin
     result := mostradores[num_canal];
end;

procedure IniciaThreads();
begin
   thread_ep1 := TThreadEP1.Create(True);
   thread_ep1.Priority := tpNormal;
   thread_ep1.Resume();

   ep2 := TEP2.Create(thread_ep1);
   ep4 := TEP4.Create();
end;

procedure InicializaEP3();
begin

   thread_plotagem := ThreadPlotagem.Create(True);
   thread_plotagem.Priority := tpNormal;

   thread_plotagem.Resume();

   thread_ep3 := ThreadUSBConversao.Create(ep4, True);
   thread_ep3.Priority := tpHighest;
   thread_ep3.SetThreadPlotagem(thread_plotagem);
   thread_ep3.Resume();
end;


procedure InicializaVariaveisGraficos();
begin
     escala_horizontal:= TABELA_ESCALAS[7];
     canal_ativo := -1;
//     taxa_amostragem := 100;
end;

procedure InicializaLog();
begin
     InitializeCriticalSection(FRC_arquivo_log);
     EnterCriticalSection(FRC_arquivo_log);
     if FileExists(CAMINHO_ARQUIVO_LOG) then
     begin
       DeleteFile(CAMINHO_ARQUIVO_LOG)
     end;

     AssignFile(FLog, CAMINHO_ARQUIVO_LOG);
     ReWrite(FLog);
     LeaveCriticalSection(FRC_arquivo_log);
end;

procedure FinalizaLog();
begin
    DeleteCriticalSection(FRC_arquivo_log);
end;

procedure WriteLog(s: String; excecao: Boolean = False);
var
  min: Word;
  sec: Word;
  msecs: Word;
  horas: Word;
  msg: String;
begin
  if debug_mode then
  begin
       EnterCriticalSection(FRC_arquivo_log);
       DecodeTime(Now, horas, min, sec, msecs);
       msg := Format('(%2d:%2d:%3d) - %s' + #13#10, [min, sec, msecs, s]);
       Write(FLog, msg);
       LeaveCriticalSection(FRC_arquivo_log);
       if excecao then
       begin
            raise Exception.Create(msg);
       end;
  end;
end;

function GetTaxaDeAquisicao(): Double;
begin
     result := conf_system^.freq_amost;
end;

procedure SetTaxaAquisicao(t: Double);
begin
  conf_system^.freq_amost := t;
end;

procedure AssociaCanalGraficoMostrador(num_canal: Integer; graf: TChart; mostrador: TMostrador);
begin
     graficos[num_canal] := graf;
     mostradores[num_canal] := mostrador;
end;

function GetProximoCanal(num_canal: Integer): Integer;
var
  I: Integer;
  canal: TCanal;
begin
     for I := num_canal + 1 to High(canais) do
     begin
       canal := canais[I];
       if canal.Ativo then
       begin
           result := I;
           Exit
       end;
     end;

     for I := Low(canais) to num_canal do
     begin
       canal := canais[I];
       if canal.Ativo then
       begin
           result := I;
           Exit
       end;
     end;

     WriteLog('Nao achei próximo canal nenhum!!!', true);
     result := NUM_CANAIS;
end;

function InicializaUSB: Boolean;
var
  devices: Integer;
  dev: Integer;
  vID: Integer;
  pID: Integer;

begin
  USBDevice_new(0);
  devices := USBDevice_DeviceCount();
  dev     := 0;

  while dev < devices do
  begin
    USBDevice_Open(dev);   // Open automatically  calls Close(  ) if necessary
    vID := USBDevice_VendorID();
    pID := USBDevice_ProductID();

    if ( (vID = VENDOR_ID) and (pID = PRODUCT_ID)) then
      break
    else
      dev := dev + 1;
  end;

  if dev = devices then
  begin
    ShowMessage(Format('Não achei dispositivo USB com Vendor ID = %s e Product ID = %s', [IntToHex(VENDOR_ID, 4), IntToHex(PRODUCT_ID, 4)]));
    result := False;
  end else
  begin
    result := True;
    USBEndPoint_SetTimeout(1,2000);
    USBEndPoint_SetTimeout(2,2000);
    USBEndPoint_SetTimeout(3,500);
    USBEndPoint_SetTimeout(4,500);
  end;
end;


procedure FinalizaUSB();
begin
     USBDevice_Close();
end;

procedure AvancaEscalaHorizontal(incremento: Integer);
var
  I: Integer;
begin
     for I := 0 to Length(TABELA_ESCALAS) - 1 do
     begin
          if GetEscalaHorizontal() = TABELA_ESCALAS[I] then
          begin
               if I+incremento  < 0 then
               begin
                    ShowMessage('Não é possível diminuir o passo da aquisição');
                    Exit;
               end;

               if I+incremento  >= Length(TABELA_ESCALAS) then
               begin
                    ShowMessage('Não é possível aumentar o passo da aquisição');
                    Exit;
               end;

               SetEscalaHorizontal(TABELA_ESCALAS[I+incremento]);
               break;
          end;

     end;
end;

function GetEscalaHorizontal(): Double;
begin
     result := escala_horizontal;
end;

function GetNumeroCanal(graf: TChart): Integer;
var
  I: Integer;
begin
     for I := Low(canais) to High(canais) do
     begin
       if graf = GetGrafico(I) then
       begin
         result := I;
         Exit
       end;
     end;
     raise Exception.Create('Não achei esse gráfico na lista de gráficos!');
end;

procedure SetEscalaHorizontal(d: Double);
var
  I: Integer;
  grafico: TChart;
begin
     escala_horizontal := d;
     for I := Low(canais) to High(canais) do
     begin
          if canais[I].Ativo then
          begin
              grafico := GetGrafico(I);
              grafico.BottomAxis.Maximum := GetEscalaHorizontal();
          end;
     end;
     thread_plotagem.Limpa_Graficos();
end;

function TestaSelecaoCanalAtivo(): Boolean;
begin
     result := (canal_ativo <> -1);
end;

procedure SetCanalAtivo(i: Integer);
var
   chart: TChart;
begin
     if TestaSelecaoCanalAtivo() then
     begin
          chart := GetGrafico(canal_ativo);
          chart.Title.Font.Color := COR_CANAL_INATIVO;
     end;

     canal_ativo := i;
     JanelaST5000.Label2.Caption := IntToStr(i);
     chart := GetGrafico(canal_ativo);
     chart.Title.Font.Color := COR_CANAL_ATIVO;

     if chart.LeftAxis.Automatic = True then
     begin
       JanelaST5000.BtnEscalaAuto.Checked := True;
       JanelaST5000.BtnFEscala.Checked := False;
     end else
     begin
       JanelaST5000.BtnEscalaAuto.Checked := False;
       JanelaST5000.BtnFEscala.Checked := True;
     end;

     chart.Repaint();
end;

procedure InicializaCanais();
var
  I: Integer;
begin
   for I := Low(canais) to High(canais) do
     begin
       canais[I] := TCanal.Create(I);
     end;
end;

function ContaCanaisAtivos(): Integer;
var
  I: Integer;
  contagem: Integer;
begin
     contagem := 0;
     for I := Low(canais) to High(canais) do
     begin
         if canais[I].Ativo then
         begin
             contagem := contagem + 1;
         end;
     end;
     result := contagem;
end;

procedure SobrepoeConfiguracaoDosCanais();  //*/********************************
var
  I: Integer;
  canal: TCanal;
begin
     inicializar_header_file(1, FileHeader);
     for I := Low(canais) to High(canais) do
     begin
         FreeAndNil(canais[I]);
         canais[I] := TCanal.Create();
         canais[I] .Mnemonico:=conf_system^.canais_ad[I].mnemo;
         canais[I] .Num:=I;
         canais[I] .Ativo:=conf_system^.Canais_ativos[I];
         canais[I] .FE10V:=conf_system^.canais_ad[I].escala_v10;

     end;

     FileHeader^.nc := ContaCanaisAtivos();
     FileHeader^.np := 0;
     FileHeader^.dt := 1/GetTaxaDeAquisicao();
     FileHeader^.freq_amo := GetTaxaDeAquisicao();

     for I := Low(canais) to High(canais) do
     begin
          canal := canais[I];
          if canal.Ativo then
          begin
               FileHeader^.desc_can[I].Nome := canal.Mnemonico;
               FileHeader^.desc_can[I].unid := canal.UE;
               FileHeader^.desc_can[I].mnemo := canal.Mnemonico;
               FileHeader^.desc_can[I].escala_v10 := canal.FE10V;
          end;
     end;
end;

procedure ParaELimpaThreads();
begin
  if Assigned(thread_ep1) then
  begin
       thread_ep1.Terminate();
  end;

  if Assigned(thread_ep3) then
  begin
       thread_ep3.Terminate();
  end;

  if Assigned(thread_plotagem) then
  begin
       thread_plotagem.Terminate();
  end;

  if Assigned(thread_ep1) then
  begin
       thread_ep1.WaitFor();
  end;

  if Assigned(thread_ep3) then
  begin
       thread_ep3.WaitFor();
  end;

  if Assigned(thread_plotagem) then
  begin
       thread_plotagem.WaitFor();
  end;

  if Assigned(thread_ep1) then
  begin
       FreeAndNil(thread_ep1);
  end;

  if Assigned(thread_ep3) then
  begin
       FreeAndNil(thread_ep3);
  end;

  if Assigned(thread_plotagem) then
  begin
       FreeAndNil(thread_plotagem);
  end;
end;

procedure CriaGraficos();
var
  I: Integer;
  canal: TCanal;
  grafico: TChart;
  mostrador: TMostrador;
begin
     JanelaST5000.LimpaGraficos();
     for I := Low(canais) to High(canais) do
     begin
          canal := canais[I];
          if Assigned(canal) then
          begin
              if canais[I].Ativo then
              begin
                   grafico := JanelaST5000.CriaGrafico(Format('Canal %d', [I]));
                   mostrador := JanelaST5000.CriaMostrador();
                   AssociaCanalGraficoMostrador(I, grafico, mostrador);

                   JanelaST5000.AdicionaGraficoEMostrador(grafico, mostrador);
              end;
          end;
     end;

     JanelaST5000.RedimensionaGridPanel();
     
     for I := Low(canais) to High(canais) do
     begin
          if canais[I].Ativo then
          begin
             Break;
          end;
     end;
     if (i<=High(canais)) then SetCanalAtivo(I);
end;

procedure ResetaST();
begin
  ep2.ResetaST();
end;

procedure InicializaArquivoDados();
begin
     FPontos := 0;
     AssignFile(FArquivoDados, CaminhoArquivoDados);
     rewrite_file(FArquivoDados, CaminhoArquivoDados,True);
end;

procedure FinalizaArquivoDados();
begin
     FileHeader^.np:=Trunc(FPontos/ContaCanaisAtivos());
     WriteLog('[Total de pontos do arquivo] = ' + IntToStr(FPontos));
     if FEscreveEmDisco then
     begin
         escrever_header(FArquivoDados, FileHeader, CaminhoArquivoDados, True);
         CloseFile(FArquivoDados);
     end;
end;

procedure EscreveRegistroAD();
begin
  escrever_dados_tempo_int(-1,FArquivoDados, @FBufferAD[FBuffer_Salvo], CaminhoArquivoDados, True);
end;

function TransformaEmUE(s: SmallInt; canal: TCanal): Extended;
begin
     result := (canal.FE10V/$8000)*s;
end;

procedure IniciaTeste();
begin
  ep2.IniciaTeste();
end;

// Callbacks
procedure AumentaEscalaHorizontal();
begin
     AvancaEscalaHorizontal(+1);
end;

procedure DiminuiEscalaHorizontal();
begin
     AvancaEscalaHorizontal(-1);
end;

procedure ClicouNoGrafico(graf: TChart);
begin
     SetCanalAtivo(GetNumeroCanal(graf));
end;

procedure Destroi();
var
  I: Integer;
  canal: TCanal;
begin
     for I := Low(canais) to High(canais) do
     begin
       canal := canais[I];
       if Assigned(canal) then
       begin
           if canal.Ativo then
           begin
                FreeAndNil(graficos[I]);
                FreeAndNil(mostradores[I]);
           end;
           FreeAndNil(canal);
       end;
     end;
     FreeAndNil(ep2);
     FreeAndNil(ep4);
     //CloseFile(log);
end;

procedure ConfigurarCanalST5200(can:byte; checar:boolean);
var vexc:byte;
begin
  vexc:=0; // sem excitacao no canal
  if conf_system^.Canais_ativos[can] then
    with conf_system^.canais_ad[can] do
    begin
      if (bridge in [1..5]) then // vou utilizar o pGA
      begin
        if checar then Checar_Escala_Canal(can);
        ep2.ConfiguraGanhoCanal(can, gage_gain, nganho, ganho1);
        vexc:=1;
      end;
    end;

    ep2.ConfiguraExcitacaoCanal(can,vexc);

     //

end;


procedure ConfigurarOFFS_ST5200(can:byte);
begin
  if conf_system^.Canais_ativos[can] then
    with conf_system^.canais_ad[can] do
    begin
      if (bridge in [1..5]) then // vou utilizar o pGA
      begin
        ep2.ConfiguraOffsetCanal(can, zero_grosso, zero1);
      end;
    end;
end;


procedure ConfiguraMuxST5200;
var i1,msk:word;
begin
  msk:=$FFFF; //  programando o tipo de canal. Se PGA ou +/- 10 Volts. Por default em +/- 10 Volts

  for i1:=1 to MAX_CANAIS_ST5000 do
    if conf_system^.Canais_ativos[i1] then
      if (conf_system^.canais_ad[i1].bridge in [1..5]) then msk:=msk and (not (1 shl (i1-1))); // baixo o bit para indicar PGA

  ep2.ConfiguraMux(msk);
end;


procedure ProgramarTipoCanaisST5200();
var i1:word;
begin
     for i1:=1 to MAX_CANAIS_ST5000 do ConfigurarCanalST5200(i1,false); // true);

     ConfiguraMuxST5200;

end;

procedure ConfirmouConfiguracaoDosCanais();
var
  FNumDTs: Integer;
  num_dts_double: Double;
  num_dts_inteiro: Integer;
begin
//     SetTaxaAquisicao(conf_system^.freq_amost);
     SobrepoeConfiguracaoDosCanais();

     ProgramarTipoCanaisST5200;

     CriaGraficos();
     ConfiguraFundosDeEscala();//Graficos

      num_dts_double := conf_system^.dur_teste/conf_system^.freq_amost;
      num_dts_inteiro := Trunc(num_dts_double);

      if num_dts_double > num_dts_inteiro then
      begin
           num_dts_inteiro := num_dts_inteiro + 1;
      end;

      FNumDTs := num_dts_inteiro;


     ep2.ConfiguraAD(GetTaxaDeAquisicao(), canais, FNumDTs);

end;

procedure FechaAplicacao();
begin
     ResetaST();
     ParaELimpaThreads();
     USBDevice_destroy();
     Destroi();
end;


procedure IniciaAquisicao(EscreveEmDisco:Boolean = True);
var i1:integer;
begin
     if ContaCanaisAtivos()=0 then exit;
     if FRodandoAquisicao then
     begin
          ParaAquisicao();
     end;

     for i1:= Low(fBufferAD) to High(fBufferAD) do fillchar(FBufferAD[i1],sizeof(FBufferAD[i1]),0);
     FBuffer_Atual := Low(fBufferAD);
     FBuffer_Salvo := Low(fBufferAD);
     FMaxPontosBuffer := (High(FBufferAD[1]) div ContaCanaisAtivos())*ContaCanaisAtivos();
     FContadorBufferAD := Low(FBufferAD);

//     JanelaST5000.MostradoresTimer.Enabled := True;


     FEscreveEmDisco := EscreveEmDisco;
     FRodandoAquisicao := True;
     InicializaEP3();
     if FEscreveEmDisco then
     begin
         InicializaArquivoDados();
         escrever_header(FArquivoDados, FileHeader, CaminhoArquivoDados, True);
     end;
     ep2.ConfiguraFIFO(True, True);
     IniciaTeste();

     thread_plotagem.Limpa_Graficos();

     if EscreveEmDisco then JanelaST5000.PararTesteBitBtn.BringToFront();
end;

procedure ParaAquisicao();
begin
     if not FRodandoAquisicao then exit;

     FRodandoAquisicao := False;
     ep2.ParaTeste();

     thread_plotagem.Terminate();
     thread_ep3.Terminate();

     if FEscreveEmDisco then
     begin
          EscreveRegistroAD();
     end;
     FinalizaArquivoDados();

     thread_plotagem.WaitFor();
     thread_ep3.WaitFor();

     FreeAndNil(thread_plotagem);
     FreeAndNil(thread_ep3);

end;

procedure AdicionaRegistroAD(buf: PByte; len: Integer);
var
  I: Integer;
  pw: System.PWord;
  num_amostras: Integer;
  w: System.Word;
begin
     //WriteLog('[UGlobais - AdicionaRegistroAD] len = ' + IntToStr(len));
     num_amostras := (len-4) div 2;
     //WriteLog('[UGlobais - AdicionaRegistroAD] num_amostras = ' + IntToStr(num_amostras));
     pw := System.PWord(buf);
     Inc(pw);

     for I := 0 to num_amostras - 1 do
     begin
          w := pw^;
          //WriteLog('[UGlobais - AdicionaRegistroAD] Amostra = ' + IntToStr(Swap(w) - $8000));
          FBufferAD[FBuffer_Atual,FContadorBufferAD] := Swap(w) - $8000;
          Inc(pw);
          FContadorBufferAD := FContadorBufferAD + 1;

          if (FContadorBufferAD > FMaxPontosBuffer) then
          begin
               if (FBuffer_Atual<High(FBufferAD)) then inc(FBuffer_Atual)
               else FBuffer_Atual:=Low(FBufferAD[1]); 
               
               FContadorBufferAD := Low(FBufferAD);
               WriteLog('[UGlobais - AdicionaRegistroAD] Comencando escrita de registro no disco!');
//               EscreveRegistroAD();
               WriteLog('[UGlobais - AdicionaRegistroAD] Acabou escrita de registro no disco!');
          end;          
     end;
end;

procedure AjustaGrafico(Auto:boolean; canal: TCanal);
var
  grafico: TChart;
  ajuste: Double;
begin
  grafico := GetGrafico(canal.Num);
  grafico.LeftAxis.Automatic := Auto;
  grafico.LeftAxis.AutomaticMinimum := Auto;
  grafico.LeftAxis.AutomaticMaximum := Auto;

  if (not Auto) then
  begin
    ajuste := canal.FE10V*0.05;
    grafico.LeftAxis.Minimum := -(canal.FE10V+ajuste);
    grafico.LeftAxis.Maximum := canal.FE10V+ajuste;
    grafico.LeftAxis.Title.Caption := canal.UE;
    grafico.Title.Text.Strings[0] := canal.Mnemonico;
  end;
end;

procedure ConfiguraFundosDeEscala();
var
  I: Integer;
  canal: TCanal;
begin
     for I := Low(canais) to High(canais) do
     begin
          canal := canais[I];
          if canais[I].Ativo then
          begin
               AjustaGrafico(true,canal);
          end;
     end;
end;

procedure AjustaGraficoCanalAtivo(Auto:boolean);
begin
  if TestaSelecaoCanalAtivo() then
  begin
       AjustaGrafico(Auto, canais[canal_ativo]);
  end;
end;


procedure CallbackPrepararTeste();
var
  NomeArquivo: string;
  duracao: Double;
begin
     if PrepararTeste.executar() then
      begin
          if UpperCase(ExtractFileExt(PrepararTeste.NomeArq.Text)) <> 'RSP' then
          begin
               NomeArquivo := PrepararTeste.NomeArq.Text + '.RSP';
          end;

          CaminhoArquivoDados := PrepararTeste.DirListBox.Directory + '/' + NomeArquivo;
          JanelaST5000.NomeArquivoLabel.Caption := NomeArquivo;

          if not Converte_string_double(PrepararTeste.EditDuracao.Text, duracao) then
          begin
               ShowMessage('A duração não é um número válido!');
          end;

          JanelaST5000.DuracaoTesteLabel.Caption := PrepararTeste.EditDuracao.Text;
          JanelaST5000.CanaisAtivosLabel.Caption := IntToStr(ContaCanaisAtivos());
          JanelaST5000.TotalCanaisLabel.Caption := IntToStr( NUM_CANAIS );

          JanelaST5000.IniciarTesteBitBtn.BringToFront();
      end;
end;

procedure CallbackMostradoresTimer();
var
  canal: Integer;
begin
     if not FRodandoAquisicao then exit;

     for canal := Low(canais) to High(canais) do
     begin
       if canais[canal].Ativo then
       begin
            GetMostrador(canal).Atual := TransformaEmUE(ultimo_ponto[canal],canais[canal]);
       end;
     end;
end;

procedure LimparDigitais();
var
  I: Integer;
begin
  for I := Low(canais) to High(canais) do
  begin
    if canais[I].Ativo then
    begin
      GetMostrador(I).Limpa();
    end;
  end;
end;



procedure CallbackAtivaRainflow();
begin
  if (ContaCanaisAtivos()=0) then mensagemErro.executar( 2200,'Não Foi selecionado nenhum canal para Teste','Favor Verificar!')
  else
  begin
     ep2.AtivaRainflow();
  end;
end;

procedure CallbackDesativaRainflow();
begin
     ep2.DesativaRainflow();
end;

procedure CallbackFechaRainflow();
begin
  ep2.FechaRainflow();
end;

procedure CallbackBaixaRainflow();
var
  I: Integer;
  nome_arquivo: String;
  tipo_anterior: Integer;
  quantidade_anterior: Integer;
  canal: TCanal;
  C1: Integer;
  C2: Integer;
begin
  if (ContaCanaisAtivos()=0) then mensagemErro.executar( 2200,'Não Foi selecionado nenhum canal para Teste','Favor Verificar!')
  else
  begin
     if JanelaST5000.RainflowSaveDialog.Execute() then
     begin
       nome_arquivo := JanelaST5000.RainflowSaveDialog.FileName;

       AssignFile(FArquivoRF, nome_arquivo);
       rewrite_file(FArquivoRF, nome_arquivo, True);

       tipo_anterior := FileHeader^.tipo_arqu;
       quantidade_anterior := FileHeader^.np;

       FileHeader^.tipo_arqu := 7; // 7 = Rainflow
       //FileHeader^.np := ep2.DTsCorridos() div ContaCanaisAtivos();
       FileHeader^.np := 64000;

       for I := Low(canais) to High(canais) do
       begin
         if canais[I].Ativo then
         begin
              FRainflowTerminado[I] := False;
              FMatrizRF[I].total := 0;
              ep2.BaixaRainflow(I);

              while not FRainflowTerminado[I] do
              begin
                   Sleep(5);
              end;
         end;
       end;

       escrever_header(FArquivoRF, FileHeader, nome_arquivo, True);

       for I := Low(canais) to High(canais) do
       begin
         canal := canais[I];
         if canal.Ativo then
         begin
              FMatrizRF[I].nbd := 64;
              FMatrizRF[I].f_scale_max := canal.FE10V;
              FMatrizRF[I].f_scale_min := -canal.FE10V;
              FMatrizRF[I].d_fscale := (FMatrizRF[I].f_scale_max - FMatrizRF[I].f_scale_min)/ FMatrizRF[I].nbd;
              for C1 := 2 to 64 do
              begin
                   for C2 := 2 to 64 do
                   begin
                   FMatrizRF[I].total := FMatrizRF[I].total + FMatrizRF[I].mat[C1,C2];
                   end;
              end;

              if FMatrizRF[I].total <> FMatrizRF[I].mat[1][64] then
              begin
                   //WriteLog(Format('MatrizRF[1][64] = %d não bate com o contado = %d', [FMatrizRF[I].mat[1][64], FMatrizRF[I].total]), true);
              end;

              FMatrizRF[I].mat[1][64] := 0;

              
              Escrever_dados_Rainflow(@FMatrizRF[I], I, nome_arquivo, FArquivoRF, True);
         end;
       end;

       FileHeader^.np := quantidade_anterior;
       FileHeader^.tipo_arqu := tipo_anterior;

     end;
  end;
end;


procedure CallbackZerarRainflow();
var
  msk:integer;
  I: Integer;
begin
  for I := Low(canais) to High(canais) do
  begin
     msk := Trunc(Power(2, I - 1));
  end;
  ep2.ZeraRainflow(msk);
end;

procedure CallbackSetaPattern();
begin
     ep2.SetaPattern();
end;

procedure CallbackStatusRainflow();
begin

     ep2.StatusRainflow;
end;



procedure CallbackCongelarGrafico();
begin
     thread_plotagem.Congelar();
end;

procedure CallbackDescongelarGrafico();
begin
     thread_plotagem.Descongelar();
end;

procedure LimpaGrafico(grafico: TChart; canal: Integer);
begin
     if Assigned(thread_plotagem) then
     begin
         thread_plotagem.LimpaGrafico(grafico, canal);
     end;
end;


function Checar_Escala_Canal(can1:byte):boolean;
//    ganho_dc1 : array[1..4] of integer = (1,10,100,1000);

var err1:byte;
    r1,fg1,fg2:extended;
    i1,ig1,og1:integer;
    gmax,Gtotal,GPrim:double;
    Vexc, Vmax_AD:single;
begin
  Checar_Escala_Canal:=false;

  err1:=0;
  with conf_system^.canais_ad[can1] do
  begin

    if bridge>7 then bridge:=0;
    if (not conf_system^.Canais_ativos[can1]) or (bridge=0) then exit;

    if (gage_factor0<0.1) then gage_factor0:=1;


    gmax:=PGA_IGAIN[8]*PGA_OGAIN[7]; // 1152
    Vmax_AD :=1.65;

    excitacao:=round(2.07*1000);
    Vexc:=excitacao/1000;  // armazenei como inteiro
    Gtotal := 1;
    GPrim:=1;
    if bridge in [1..5] then
    begin
      case bridge of
        1..3:   // gage 1/4, 1/2 e 1/1  - Vamplificador = (G/[1,2,4]*Vexc*gageFactor*1e-6
        begin
          if (rgage<100) or (rgage>400) then rgage:=120;
          r1:=4*Vmax_AD/(Vexc*gage_factor0*escala_v10*1e-6);
          Gtotal:=r1/PGA_CBRIDGE[bridge];
        end;
        4:    // 4-transdutor em mV/V
        begin
          r1 := (sensib * 1e-3) * Vexc;
          if (r1>0) then GPrim:=(3.3 - 1.65)/r1;            // ganho mínimo necessário

          GTotal:=GPrim*f_escala_total/escala_v10;
        end;
        5:    // 5-transdutor em UE/V
        begin
          f_escala_total:= sensib * Vexc;
          if (escala_v10>f_escala_Total) then escala_v10:=f_escala_Total;
          Gtotal:=f_escala_Total/escala_v10;    // ganho desejado
        end;
      end;

      if (Gtotal>Gmax) or (GTotal<4) then  // ganho máximo ou ganho mínimo
      begin

        if (Gtotal>Gmax) then  // ganho máximo ou ganho mínimo
        begin
          gage_gain:=HIGH(PGA_IGAIN);
          nganho:=HIGH(PGA_OGAIN);
          ganho1:=$FFFF;
          case bridge of
            1..3:   // gage 1/4, 1/2 e 1/1  - Vamplificador = (G/[1,2,4]*Vexc*gageFactor*1e-6
            begin
              escala_v10:=round(4*Vmax_AD/(Vexc*Gmax*gage_factor0*1e-6));
              f_escala_total:=escala_v10;
            end;
            4:escala_v10:=GPrim*f_escala_total/Gmax;
            5:escala_v10:=f_escala_Total/GMax;
          end;
        end
        else
        begin  // ganho mínimo
          gage_gain := Low(PGA_IGAIN);
          nganho    := Low(PGA_OGAIN);
          fg1:=(0.5 -1/3)*(3/2);
          ganho1    := round(fg1*65535);
          Gmax:=4;
          case bridge of
            1..3:   // gage 1/4, 1/2 e 1/1  - Vamplificador = (G/[1,2,4]*Vexc*gageFactor*1e-6
            begin
              escala_v10:=round(4*Vmax_AD/(Vexc*Gmax*gage_factor0*1e-6));
              f_escala_total:=escala_v10;
            end;
            4:escala_v10:=GPrim*f_escala_total/Gmax;
            5:escala_v10:=f_escala_Total/GMax;
          end;
        end;
      end
      else
      begin
          // achar o IGAIN máximo
          ig1:=0;
          for i1 := 1 to 8 do
            if PGA_IGAIN[i1]<Gtotal then inc(ig1) else break;
          if (ig1=0) then ig1:=1;

          r1:= Gtotal / PGA_IGAIN[ig1];

          // achar o OGAIN adequado
          og1:=0;
          for i1 := 1 to 7 do
            if PGA_OGAIN[i1]<r1 then inc(og1) else break;

          if (og1=7) then dec (og1);

          if (og1=7) then err1:=11
          else
          begin
            inc(og1);
            fg1:= Gtotal / (PGA_IGAIN[ig1] * PGA_OGAIN[og1]);
            if (fg1>1) then err1:=12
            else
            begin
              fg2:= (fg1 -1/3)*(3/2);
              if (fg2>1) then err1:=13
              else ganho1:=round(fg2*65535);

              gage_gain :=ig1;
              nganho    :=og1;
            end;
          end;
      end;
    end;
  end;
  Checar_Escala_Canal := (err1=0);
end;







{ TIteradorGraficos }

constructor TIteradorGraficos.Create;
begin
     contador := 0;
end;

function TIteradorGraficos.GetCurrent: TChart;
begin
     result := graficos[contador];
end;

function TIteradorGraficos.MoveNext: Boolean;
begin

end;

initialization
  System.ReportMemoryLeaksOnShutdown := True;
  InicializaLog();
  InicializaCanais();
  InicializaVariaveisGraficos();
  inicializacao_USB_ok := InicializaUSB();
  New(FileHeader);
  new(conf_system);
  ler_registro_configuracao(conf_system,false);

  if inicializacao_USB_ok then
  begin
       IniciaThreads();
  end;

  SetPriorityClass(GetCurrentProcess(), HIGH_PRIORITY_CLASS);

finalization
  FinalizaLog();
  gravar_registro_configuracao(conf_system,false);
  dispose(conf_system);

  if inicializacao_USB_ok then
  begin
       FinalizaUSB();
  end;

  Dispose(FileHeader);
end.
