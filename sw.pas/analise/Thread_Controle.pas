unit Thread_Controle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,Thread_Calculo,
  ComCtrls, StdCtrls, Buttons, ExtCtrls,Structure;

type

  TThreadControle = class(TForm)
    Label1: TLabel;
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    TrackBar3: TTrackBar;
    TrackBar4: TTrackBar;
    TrackBar5: TTrackBar;
    TrackBar6: TTrackBar;
    TrackBar7: TTrackBar;
    TrackBar8: TTrackBar;
    Label2: TLabel;
    Label3: TLabel;
    Suspender1: TBitBtn;
    Suspender2: TBitBtn;
    Suspender3: TBitBtn;
    Suspender4: TBitBtn;
    Suspender5: TBitBtn;
    Suspender6: TBitBtn;
    Suspender7: TBitBtn;
    Suspender8: TBitBtn;
    Abortar1: TBitBtn;
    Abortar2: TBitBtn;
    Abortar3: TBitBtn;
    Abortar4: TBitBtn;
    Abortar5: TBitBtn;
    Abortar6: TBitBtn;
    Abortar7: TBitBtn;
    Abortar8: TBitBtn;
    ProgressBar1: TProgressBar;
    ProgressBar2: TProgressBar;
    ProgressBar3: TProgressBar;
    ProgressBar4: TProgressBar;
    ProgressBar5: TProgressBar;
    ProgressBar6: TProgressBar;
    ProgressBar7: TProgressBar;
    ProgressBar8: TProgressBar;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    BotaoOk: TBitBtn;
    Tarefa1: TLabel;
    Tarefa3: TLabel;
    Tarefa4: TLabel;
    Tarefa5: TLabel;
    Tarefa6: TLabel;
    Tarefa7: TLabel;
    Tarefa8: TLabel;
    Tarefa2: TLabel;
    Timer1: TTimer;
    OpenDialog1: TOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure TrackBarChange(Sender: TObject);
    procedure SuspenderClick(Sender: TObject);
    procedure AbortarClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BotaoOkClick(Sender: TObject);

  private
    { Private declarations }
    procedure AtualizarTarefa(s1:string; n1:byte; Habilitar:boolean);
    procedure ThreadDone(Sender: TObject);

  public
    ThreadsRunning:integer;
    M_Thread:array [1..8] of TThreadCalculo;
    Thread_Running:array[1..8] of boolean;


    procedure Executar_Calculo(opt1:integer; pt1,pt2:integer; nc1:byte; arr1: byte_arr128);
//    procedure Analisar_diretorio(opt1:integer);

  end;



var
  ThreadControle: TThreadControle;

implementation

uses Preparar_ASD, dialogos_uteis, Preparar_CRO, Preparar_COH,
  preparar_estat, Preparar_TimeLevel, conf_f_escala_bandas, fat2mat_01,
  Preparar_Rainflow, Preparar_remover_media, Preparar_Atraso_Canais,
  Selecionar_Canais, Concatenar_Arquivos, Preparar_Roseta,
  Preparar_Retificar_Canais, Preparar_integracao, Preparar_derivacao,
  Preparar_remover_Blocos, Preparar_remover_Tempo, Converter_Arquivos01,
  Preparar_Combinar_Escalar, Preparar_filtro_Digital, Preparar_Ordem,
  Preparar_CRO_FTR, Preparar_geracao_regular, file_io, Selecionar_Diretorio,
  Preparar_COH_FT_Canais, Combinar_Canais, Preparar_Multi_Analise,
  Outros_Conversores, Preparar_Multi_Rainflow, Preparar_Multi_Filtro;

{$R *.DFM}


{var
  ThreadsRunning:integer;
  M_Thread:array [1..8] of TThreadCalculo;
  Thread_Running:array[1..8] of boolean;  }


procedure TThreadControle.FormCreate(Sender: TObject);
var i1:integer;
begin
  left:=50;
  top:=100;

  ThreadsRunning:=0;
  for i1:=1 to 8 do
  begin
    Thread_Running[i1]:=false;
    AtualizarTarefa('',i1,false);
  end;
end;


procedure TThreadControle.Executar_Calculo(opt1:integer; pt1,pt2:integer; nc1:byte; arr1: byte_arr128);

const
  arr_titulo_analise:array[401..410] of string[23] = ('Auto-Espectro','Espectro Cruzado','Coerência','Função de Transferência',
                                                    'Watter Fall','Análise de Ordem','','','','Estatísticas');

  arr_titulo_manipulacao:array[501..512] of string[25] = ('Remover Média','Remover Blocos','Remover Interv.Tempo',
                                                          'Selecionar Canais','Concatenar Arquivos','Combinar/Escalar Arquivos',
                                                          'Canais Derivados','Calcular Roseta','Atrasar Canais',
                                                          'Retificar Arquivo','Integrar Arquivo/Canais',
                                                          'Derivar Arquivo/Canais');

var i1,i2,result1,n1:integer;
    p1:ptr_Param_calculo;
    s0,s1,s2:string;
    cont1:boolean;

begin
  if ThreadsRunning=8 then
  begin
    mensagem_erro(400,'Numero Máximo de Tarefas Simultâneas Atingido.',
                      'Aborte ou aguarde a finalização de alguma.');
    exit;
  end;

  OpenDialog1.FilterIndex:=1;
  OpenDialog1.FileName:='*.RSP';
  if (opt1>400) and (opt1<=410) then OpenDialog1.Title:='Cálcular '+arr_titulo_analise[opt1]+' - Selecionar Arquivo';
  case opt1 of
    401 :OpenDIalog1.Filter:= PrepararASD.OpenDialog1.Filter;
    402 :OpenDIalog1.Filter:= PrepararCRO.OpenDialog1.Filter;
    403 :OpenDIalog1.Filter:= PrepararCoerenciaFTCanais.OpenDialog1.Filter;
    404 :OpenDIalog1.Filter:= PrepararCoerenciaFTCanais.OpenDialog1.Filter;
    405:; // waterfall
    406:OpenDIalog1.Filter:= PrepararOrdem.OpenDialog1.Filter; // analise de ordem N


    410:OpenDIalog1.Filter:= PrepararEstatisticas.OpenDialog1.Filter;
    420,421,422:
       begin
         OpenDIalog1.Filter:= PrepararTimeLevel.OpenDialog1.Filter;
         case opt1 of
           420:OpenDialog1.Title:='Calcular Tempo em Nível - Selecionar Arquivo';
           421:OpenDialog1.Title:='Calcular Cruzamento por Nível - Selecionar Arquivo';
           422:OpenDialog1.Title:='Calcular Densidade de Probabilidade - Selecionar Arquivo';
         end;
       end;
    423:OpenDialog1.Title:='Tabela ASCII dos Picos - Selecionar Arquivo';
    430:begin
         OpenDialog1.Title:='Calcular Rainflow - Selecionar Arquivo';
         OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
       end;
    501..512:
       begin
         OpenDialog1.Title:=arr_titulo_manipulacao[opt1]+' - Selecionar Arquivo';
         OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
       end;
    550:begin
          OpenDialog1.Title:='Selecionar Arquivo a Filtrar';
          OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
       end;
    605:begin
          OpenDialog1.Title:='Selecionar Arquivo a Filtrar para Criar Desejado';
          OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP';
       end;
    606:begin
          OpenDialog1.FileName:='*.DES';
          OpenDialog1.Title:='Selecionar Arquivo Desejado Para Gerar Novo Drive';
          OpenDialog1.Filter:='Sinal Temporal de Resposta|*.DES';
       end;
    6000..6999:begin // analise de multiplos arquivos
               end;
    7000..7003:;
    8000..8999:begin

               end;
    9001:;     // geração de rainflow de múltiplos arquivos
  end;

  if ((opt1>100)and(opt1<299)) or (opt1=504) or (opt1=505) or (opt1=1503) or
     ((opt1>=6000) and (opt1<=6999)) or ((opt1>=7000) and (opt1<7004)) or
     ((opt1>8000) and (opt1<8999)) or (opt1=9000) or (opt1=9001) or (opt1=9013) then cont1:=true
  else cont1:=OpenDialog1.Execute;

  if cont1 then
  begin
    new(p1);
    InicializarParametros(p1);
    s0:=OpenDialog1.FileName;
    n1:=OpenDialog1.FilterIndex;
    s1:=s0;
    if length(s0)>20 then
    begin
      i2:=length(s0)-20;
      for i1:=1 to 20 do s0[i1]:=s0[i2+i1];
      setlength(s0,20);  s0:='..'+s0;
    end;

    p1^.infile1:=s1; {OpenDialog1.FileName;}
    p1^.Tipo_Entrada:=n1;

    p1^.tot_sel1:=0;
    for i1:=1 to 128 do p1^.can_sel1[i1]:=i1;
    if (opt1>100) and (opt1<299) then // calculo de janela apartir do gráfico
    begin
      p1^.infile1:=MeuFileName;
      p1^.AbreGrafico:=opt1<200;

      if (opt1<200) then
      begin
        p1^.pt_ini:=pt1;
        p1^.pt_fin:=pt2;
        if nc1>0 then
        begin
          p1.tot_sel1:= nc1;
          p1^.can_sel1:=arr1;
        end;
      end
      else opt1:=opt1-100;
    end;
    p1^.tipo_calculo:=opt1;

    if opt1=1503 then
    begin
      p1^.infile1:=MeuFileName;
      p1^.AbreGrafico:=true;
    end;

    if (opt1>6000) and (opt1<7000) then p1^.tipo_calculo:=opt1-6000;

    result1:=0;
    case opt1 of
      101,
      401:begin
           result1:=PrepararASD.DefinirParametros(p1);
           s1:='Auto Espectro de: ';
         end;
      402:begin
           result1:=PrepararCro_FTR.DefinirParametros(p1);
           s1:='Espectro Cruzado de: ';
         end;
      403:begin
           result1:=PrepararCoerenciaFTCanais.DefinirParametros(p1);
           s1:='Coerencia de: ';
         end;
      404:begin
           result1:=PrepararCoerenciaFTCanais.DefinirParametros(p1);
           s1:='F.Transferência de: ';
         end;
      406:begin
           result1:=PrepararOrdem.DefinirParametros(p1);
           s1:='Análise de Ordem de: ';
         end;
      110,
      410:begin
           result1:=PrepararEstatisticas.DefinirParametros(p1);
           s1:='Estatísticas de: ';
         end;
      120,121,122,123,
      420,421,422,423:
         begin
           with PrepararTimeLevel do
           begin
             case opt1 of
               420,120:begin
                        s2:='(*.T_L)';
                        s1:='Tempo em Nivel';
                      end;
               421,121:begin
                        s2:='(*.L_C)';
                        s1:='Cruzamento p/Nível';
                      end;
               422,122:begin
                        s2:='(*.T_L)';
                        s1:='Dens Probabilidade';
                      end;
               423,123:begin
                        s2:='(*.PIC)';
                        s1:='ASC de Picos';
                      end;
             end;
             s2:='Nome do arquivo de '+s1+' a gerar '+s2;
             Caption:='Preparar Cálculo de '+s1;
             LabelArqEstat.Caption:=s2;
             result1 := DefinirParametros(p1);
           end;
           s1:=s1+' de: ';
         end;
      130,
      430:begin
           result1:=PrepararRainflow.DefinirParametros(p1);
           s1:='Rainflow de: ';
         end;
      501:result1:=PrepararRemoverMedia.DefinirParametros(p1);
      502:result1:=PrepararRemoverBlocos.DefinirParametros(p1);
      503,        { veio do menu principal }
      1503:begin  { veio do display temporal }
             if opt1=503 then
             begin
               for i1:=1 to 20 do
               begin
                 PrepararRemoverTempo.dt_Inicial[i1]:=0;
                 PrepararRemoverTempo.dt_Final[i1]:=0;
               end;
             end;
             result1:=PrepararRemoverTempo.DefinirParametros(p1);
           end;
      504:result1:=SelecionarCanais.DefinirParametros(p1);
      505:result1:=ConcatenarArquivos.DefinirParametros(p1);
      506:result1:=CombinarEscalarSinais.DefinirParametros(p1);
      507:result1:=CombinarCanais.DefinirParametros(p1);
      508:result1:=PrepararRoseta.DefinirParametros(p1);
      509:result1:=PrepararAtrasarCanais.DefinirParametros(p1);
      510:result1:=PrepararRetificarCanais.DefinirParametros(p1);
      511:result1:=PrepararIntegracao.DefinirParametros(p1);
      512:result1:=PrepararDerivacao.DefinirParametros(p1);

      550:result1:=PrepararFiltroDigital.Executar(1,p1);

      605:result1:=PrepararFiltroDigital.executar(2,p1);
      606:result1:=PrepararFiltroDigital.executar(3,p1);

      6000..6999:
      begin
        p1^.tipo_calculo:=opt1-6000;
        result1:=PrepararMultiAnalise.Executar(p1);
      end;
      7000..7003:result1:=PrepararGeracaoRegular.executar(p1);

      8000..8999:Result1:=PrepararConverterArquivos.Executar(s1,p1);
      9000:Result1:=OutrosConversores.executar(p1);    // dentro eu mudo o tipo de opt1
      9001:Result1:=PrepararMultiRainflow.executar(p1);
      9013:result1:=PrepararMultiFiltro.executar(p1);
    end;
    if (opt1>500) and (opt1<513) then s1:=arr_titulo_manipulacao[opt1]
    else if (opt1=550) then s1:='Filtro Digital';

    { checar se os arquivo tem nomes diferentes }
    {*******************************************}


    if (result1=mrOk) and (not Versao_demo) then       { devo lancar thread }
    begin
      s1:=s1+s0;
      for i1:=1 to 8 do
        if not Thread_Running[i1] then break;

      inc(ThreadsRunning);
      Thread_Running[i1]:=true;
      AtualizarTarefa(s1,i1,true);

      show;

      M_Thread[i1]:=TThreadCalculo.Create(true);
      M_Thread[i1].Priority:=tpLowest;
      M_Thread[i1].descricao:=s1;
      M_Thread[i1].ThreadNumber:=i1;
      M_Thread[i1].porcento:=0;
      M_Thread[i1].param0:=p1^;
      M_Thread[i1].FreeOnTerminate := True;
      M_Thread[i1].OnTerminate := ThreadDone;
      M_Thread[i1].Resume;
    end;

    dispose(p1);
  end;
end;

//******************************************************************************
//******************************************************************************
//******************************************************************************

procedure TThreadControle.TrackBarChange(Sender: TObject);
var t1,i1:integer;
begin
  t1:=(Sender as (TTrackBar)).tag;
  i1:=(Sender as (TTrackBar)).Position+1;
  M_Thread[t1].Priority:=TThreadPriority(i1);
end;

procedure TThreadControle.SuspenderClick(Sender: TObject);
var t1:integer;
    s1,s2:string;
begin
  t1:=(Sender as (TBitBtn)).tag;
  s2:=m_thread[t1].descricao;
  if M_Thread[t1].Suspended then s1:='Suspender'
  else
  begin
    s1:='Retomar';
    s2:=s2+'(Suspensa)';
  end;
  case t1 of
    1:begin
        Tarefa1.Caption:=s2;
        Suspender1.Caption:=s1;
        Abortar1.Enabled:=M_Thread[t1].Suspended;
      end;
    2:begin
        Tarefa2.Caption:=s2;
        Suspender2.Caption:=s1;
        Abortar2.Enabled:=M_Thread[t1].Suspended;
      end;
    3:begin
        Tarefa3.Caption:=s2;
        Suspender3.Caption:=s1;
        Abortar3.Enabled:=M_Thread[t1].Suspended;
      end;
    4:begin
        Tarefa4.Caption:=s2;
        Suspender4.Caption:=s1;
        Abortar4.Enabled:=M_Thread[t1].Suspended;
      end;
    5:begin
        Tarefa5.Caption:=s2;
        Suspender5.Caption:=s1;
        Abortar5.Enabled:=M_Thread[t1].Suspended;
      end;
    6:begin
        Tarefa6.Caption:=s2;
        Suspender6.Caption:=s1;
        Abortar6.Enabled:=M_Thread[t1].Suspended;
      end;
    7:begin
        Tarefa7.Caption:=s2;
        Suspender7.Caption:=s1;
        Abortar7.Enabled:=M_Thread[t1].Suspended;
      end;
    8:begin
        Tarefa8.Caption:=s2;
        Suspender8.Caption:=s1;
        Abortar8.Enabled:=M_Thread[t1].Suspended;
      end;
  end;
  if M_Thread[t1].Suspended then M_Thread[t1].Resume else M_Thread[t1].Suspend;
end;

procedure TThreadControle.AbortarClick(Sender: TObject);
var t1:integer;
    s1:string;
begin
  t1:=(Sender as (TBitBtn)).tag;
  str(t1:1,s1); s1:='Termina a Execução da Tarefa '+s1+'?';
  if confirmar_acao(s1,'',M_Thread[t1].descricao) then M_Thread[t1].Terminate;
end;

procedure TThreadControle.Timer1Timer(Sender: TObject);
var i1,i2:integer;
    s1:string;
begin
  if ThreadsRunning=0 then exit;
  for i1:=1 to 8 do
    if Thread_Running[i1] then
    begin
      i2:=M_Thread[i1].porcento;
      s1:=M_Thread[i1].Descricao;
      case i1 of
        1:begin
            ProgressBar1.Position:=i2;
            Tarefa1.Caption:=s1;
          end;
        2:begin
            ProgressBar2.Position:=i2;
            Tarefa2.Caption:=s1;
          end;
        3:begin
            ProgressBar3.Position:=i2;
            Tarefa3.Caption:=s1;
          end;
        4:begin
            ProgressBar4.Position:=i2;
            Tarefa4.Caption:=s1;
          end;
        5:begin
            ProgressBar5.Position:=i2;
            Tarefa5.Caption:=s1;
          end;
        6:begin
            ProgressBar6.Position:=i2;
            Tarefa6.Caption:=s1;
          end;
        7:begin
            ProgressBar7.Position:=i2;
            Tarefa7.Caption:=s1;
          end;
        8:begin
            ProgressBar8.Position:=i2;
            Tarefa8.Caption:=s1;
          end;
      end;
    end;
end;

procedure TThreadControle.AtualizarTarefa(s1:string; n1:byte; Habilitar:boolean);
begin
  case n1 of
    1:begin
        if not habilitar then Tarefa1.Caption:='Tarefa 1 Livre' else Tarefa1.Caption:=s1;
        Tarefa1.Enabled:=habilitar;
        TrackBar1.SetTick(0);       TrackBar1.Enabled:=habilitar;
        ProgressBar1.Position:=0;   ProgressBar1.enabled:=habilitar;
        Suspender1.Enabled:=habilitar;  Abortar1.Enabled:=habilitar;
      end;
    2:begin
        if not habilitar then Tarefa2.Caption:='Tarefa 2 Livre' else Tarefa2.Caption:=s1;
        Tarefa2.Enabled:=habilitar;
        TrackBar2.SetTick(0);       TrackBar2.Enabled:=habilitar;
        ProgressBar2.Position:=0;   ProgressBar2.enabled:=habilitar;
        Suspender2.Enabled:=habilitar;  Abortar2.Enabled:=habilitar;
      end;
    3:begin
        if not habilitar then Tarefa3.Caption:='Tarefa 3 Livre' else Tarefa3.Caption:=s1;
        Tarefa3.Enabled:=habilitar;
        TrackBar3.SetTick(0);       TrackBar3.Enabled:=habilitar;
        ProgressBar3.Position:=0;   ProgressBar3.enabled:=habilitar;
        Suspender3.Enabled:=habilitar;  Abortar3.Enabled:=habilitar;
      end;
    4:begin
        if not habilitar then Tarefa4.Caption:='Tarefa 4 Livre' else Tarefa4.Caption:=s1;
        Tarefa4.Enabled:=habilitar;
        TrackBar4.SetTick(0);       TrackBar4.Enabled:=habilitar;
        ProgressBar4.Position:=0;   ProgressBar4.enabled:=habilitar;
        Suspender4.Enabled:=habilitar;  Abortar4.Enabled:=habilitar;
      end;
    5:begin
        if not habilitar then Tarefa5.Caption:='Tarefa 5 Livre' else Tarefa5.Caption:=s1;
        Tarefa5.Enabled:=habilitar;
        TrackBar5.SetTick(0);       TrackBar5.Enabled:=habilitar;
        ProgressBar5.Position:=0;   ProgressBar5.enabled:=habilitar;
        Suspender5.Enabled:=habilitar;  Abortar5.Enabled:=habilitar;
      end;
    6:begin
        if not habilitar then Tarefa6.Caption:='Tarefa 6 Livre' else Tarefa6.Caption:=s1;
        Tarefa6.Enabled:=habilitar;
        TrackBar6.SetTick(0);       TrackBar6.Enabled:=habilitar;
        ProgressBar6.Position:=0;   ProgressBar6.enabled:=habilitar;
        Suspender6.Enabled:=habilitar;  Abortar6.Enabled:=habilitar;
      end;
    7:begin
        if not habilitar then Tarefa7.Caption:='Tarefa 7 Livre' else Tarefa7.Caption:=s1;
        Tarefa7.Enabled:=habilitar;
        TrackBar7.SetTick(0);       TrackBar7.Enabled:=habilitar;
        ProgressBar7.Position:=0;   ProgressBar7.enabled:=habilitar;
        Suspender7.Enabled:=habilitar;  Abortar7.Enabled:=habilitar;
      end;
    8:begin
        if not habilitar then Tarefa8.Caption:='Tarefa 8 Livre' else Tarefa8.Caption:=s1;
        Tarefa8.Enabled:=habilitar;
        TrackBar8.SetTick(0);       TrackBar8.Enabled:=habilitar;
        ProgressBar8.Position:=0;   ProgressBar8.enabled:=habilitar;
        Suspender8.Enabled:=habilitar;  Abortar8.Enabled:=habilitar;
      end;
  end;
end;



procedure TThreadControle.ThreadDone(Sender: TObject);
var i1:integer;
begin
  Dec(ThreadsRunning);
  i1:=(Sender as TThreadCalculo).ThreadNumber;
  Thread_Running[i1]:=false;
  AtualizarTarefa('',i1,false);
end;


procedure TThreadControle.BotaoOkClick(Sender: TObject);
begin
  close;
end;

{
procedure TThreadControle.Analisar_diretorio(opt1:integer);
var

    i1:integer;
    s1:string;
    p1:ptr_Param_calculo;
    tot1:integer;

    DirInfo: TSearchRec;         // For Windows, use TSearchRec
    FileAttrs: Integer;
    stat1:integer;

begin
  if ThreadsRunning=8 then
  begin
    mensagem_erro(400,'Numero Máximo de Tarefas Simultâneas Atingido.',
                      'Aborte ou aguarde a finalização de alguma.');
    exit;
  end;

  if not SelecionarDiretorio.executar then exit;

  FileAttrs := FileAttrs + faArchive;

  tot1:=0;
  stat1:=FindFirst('*.RSP', FileAttrs, DirInfo); // Same as DIR *.bus
  while (stat1=0) do
  begin
    inc(tot1);
    s1:=DirInfo.Name;
    stat1:=FindNext(DirInfo);
  end;
  FindClose(DirInfo);

  if tot1=0 then
  begin
    mensagem_erro(1410,'Nenhum Arquivo de Resposta encontrado no Diretório Selecionado.',
                       'Favor Verificar.');
    exit;
  end;

  new(p1);
  InicializarParametros(p1);

  p1^.infile1:='';
  p1^.TodoDiretorio:=true;  //
  p1^.total0:=tot1;

  case opt1 of
    1:begin             // estatisticas
        p1^.tipo_calculo:=401;
        p1^.infile1:=s1;
        if PrepararASD.DefinirParametros(p1)<>MrOK then exit;
        s1:='Estatisticas de Arquivos - Diretório';
      end;
    5:begin             // estatisticas
        p1^.tipo_calculo:=410;
        p1^.infile1:=s1;
        PrepararEstatisticas.DefinirParametros(p1);
        s1:='Estatisticas de Arquivos - Diretório';
      end;
    101:begin
        p1^.tipo_calculo:=501;
        p1^.infile1:=s1;
        PrepararRemoverMedia.DefinirParametros(p1);
        s1:='Remover Media de Arquivos - Diretório';
      end;
  end;


  for i1:=1 to 8 do
    if not Thread_Running[i1] then break;

  inc(ThreadsRunning);
  Thread_Running[i1]:=true;
  AtualizarTarefa(s1,i1,true);

  show;

  M_Thread[i1]:=TThreadCalculo.Create(true);
  M_Thread[i1].Priority:=tpLowest;
  M_Thread[i1].descricao:=s1;
  M_Thread[i1].ThreadNumber:=i1;
  M_Thread[i1].porcento:=0;
  M_Thread[i1].param0:=p1^;
  M_Thread[i1].FreeOnTerminate := True;
  M_Thread[i1].OnTerminate := ThreadDone;
  M_Thread[i1].Resume;

end;}


end.
