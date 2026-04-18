unit ThPlotagem;

interface

uses
  Classes, SysUtils, Chart, Series, Windows, WinTypes, UConstantes;

type
  AgendamentoPlotagem = class(TObject)
    a: System.PWord;
    ponteiro_original: PByte;
    contagem: Integer;
    canal_inicial: Integer;
  end;

  ThreadPlotagem = class(TThread)
    procedure AgendaPlotagem(a: PByte; contagem: Integer);
    destructor Destroy(); override;
    procedure LimpaGrafico(grafico: TChart; canal: Integer);
    procedure Limpa_Graficos();
    procedure Congelar();
    procedure Descongelar();


  private
    lista_plotagens: TThreadList;
    contagem: array [1 .. NUM_CANAIS] of Integer;
    minimum, maximum: array [1 .. NUM_CANAIS] of Double;
    indice: array [1 .. NUM_CANAIS] of Integer;

    congelado: Boolean;

    // passados para o AdicionaPonto via Synchronize
    si: Smallint;
    canal: Integer;
    graf: TChart;

    procedure PlotaDados();
    procedure AdicionaPonto;
    

  protected
    procedure Execute; override;
  end;

implementation
  uses UGlobais, TeEngine;

procedure ThreadPlotagem.AgendaPlotagem(a: PByte; contagem: Integer);
var
   ap: AgendamentoPlotagem;
   pw: System.PWord;
   pb: PByte;
   canal_inicial: Integer;
//  l: TList;
begin
     //EnterCriticalSection(cs);
     //WriteLog('[ThreadPlotagem] Agendando... ');
     pb := a;
     Inc(pb);
     canal_inicial := pb^ + 1;

     pw := System.PWord(a);
     Inc(pw); // pula 2 bytes
     ap := AgendamentoPlotagem.Create();
     ap.a := pw;
     ap.ponteiro_original := a;
     ap.contagem := Trunc((contagem - 4)/2);
     ap.canal_inicial := canal_inicial;
     //WriteLog('[ThreadPlotagem] Comecando Add... ');
     lista_plotagens.Add(ap);
     //l := lista_plotagens.LockList;
     //WriteLog(Format('Agendou (Plotagens na fila = %d)', [l.Count]));
     //lista_plotagens.UnlockList();
     //LeaveCriticalSection(cs);
end;

procedure ThreadPlotagem.Congelar;
begin
     Congelado := True;
end;

procedure ThreadPlotagem.Descongelar;
begin
     Congelado := False;
end;

destructor ThreadPlotagem.Destroy;
begin
     FreeAndNil(lista_plotagens);
     inherited;
end;

procedure ThreadPlotagem.Execute;
var
  lista: TList;
  contagem_agendamentos: Integer;
  I: Integer;
  ap: AgendamentoPlotagem;
  J: Integer;
  p: System.PWord;
  w: System.Word;
  Z: Integer;
  pb: System.PByte;
begin

// nao sei pq mas nao consegui fazer um construtor... fazendo a construcao aqui...
  lista_plotagens := TThreadList.Create();
  lista_plotagens.Duplicates := dupAccept;
  congelado := False;
  WriteLog('[ThreadPlotagem] Inicializou thread de plotagem' + #13#10);

  while not Terminated do
  begin
     //WriteLog('[ThreadPlotagem] Comecou loop');
     //WriteLog('[ThreadPlotagem] Pegando Lock');
     lista := lista_plotagens.LockList();
     //WriteLog('[ThreadPlotagem] Peguei');
     contagem_agendamentos := lista.Count;
     lista_plotagens.UnlockList();
     //WriteLog('[ThreadPlotagem] Soltei');


     // vou fazer a escrrita para disco se necessário
     if (FBuffer_Atual<>FBuffer_Salvo) and (FEscreveEmDisco) then  // só salvo um bloco por vez se em aquisicao
     begin
       EscreveRegistroAD();
       inc(FBuffer_Salvo);
       if FBuffer_Salvo>High(FBufferAD) then FBuffer_Salvo:=Low(FBufferAD);
     end;
     // acabei de salvar os dados para disco

     if (contagem_agendamentos > 0) and (not congelado) then
     begin
        //WriteLog(Format('[ThreadPlotagem] Vou plotar %d agendamentos', [contagem_agendamentos]));
        for I := 0 to contagem_agendamentos - 1 do
        begin
          //WriteLog('[ThreadPlotagem] Plotando 1 agendamento');
          //WriteLog('[ThreadPlotagem] Esperando lock');
          lista := lista_plotagens.LockList();
          //WriteLog('[ThreadPlotagem] Entrou');

          ap := AgendamentoPlotagem(lista[0]);
          lista.Delete(0);

          lista_plotagens.UnlockList();
          //WriteLog('[ThreadPlotagem] Soltei denovo');

          p := ap.a;
          canal := ap.canal_inicial;
          //WriteLog ('[ThreadPlotagem] Comecando a adicionar');



          pb := PByte(ap.a);
          if (canal > NUM_CANAIS)  then
               begin
               WriteLog('[ThPlotagem] - PACOTE MAL FORMADO (canal zuado)!!!');
               for Z := 1 to 2*ap.contagem do
                   begin
                   WriteLog(IntToStr(pb^));
                   Inc(pb);
               end;
          end;



          for J := 0 to ap.contagem - 1 do
          begin
               graf := GetGrafico(canal);
               w := p^;
               si := Swap(w) - $8000;
               ultimo_ponto[canal] := si;
               //WriteLog(Format('[ThreadPlotagem] Ultimo ponto = %d (canal %d)', [w, canal]));
               graf.AutoRepaint := False;
               Synchronize(AdicionaPonto);
               graf.AutoRepaint := True;
               Inc(p);
               canal := GetProximoCanal(canal);
          end;

          //WriteLog ('[ThreadPlotagem] Terminei. Dando Free agora...');

          FreeMem(ap.ponteiro_original);
          FreeAndNil(ap);

          //WriteLog('[ThreadPlotagem] Adicionou e deu free');
          //WriteLog('[ThreadPlotagem] Plotou 1');
        end;


     //WriteLog('[ThreadPlotagem] Comecando repaints');
     Synchronize(PlotaDados);
     //WriteLog('[ThreadPlotagem] Acabaram os repaints');

     end else
     begin
         //WriteLog('[ThreadPlotagem] Dormindo...');
         Sleep(10);
         //WriteLog('[ThreadPlotagem] Acordei');
     end;
     //WriteLog('[ThreadPlotagem] Terminou loop');
  end;
  //WriteLog('[ThreadPlotagem] Terminou thread de plotagem');
end;

procedure ThreadPlotagem.AdicionaPonto;
var
  series: TFastLineSeries;
  limite: Integer;
  largura: Integer;
  ptos_por_pixel: Double;
  pixels_por_segundo: Double;
  coordenada_x: Double;
  coordenada_y: Double;
  I: Integer;

begin
    for I := 0 to graf.SeriesCount - 1 do
    begin
      FPontos := FPontos + 1;
      series := graf.Series[I] as TFastLineSeries;

      largura := graf.Width;
      limite := Trunc((graf.BottomAxis.Maximum - graf.BottomAxis.Minimum)*GetTaxaDeAquisicao());

      ptos_por_pixel := limite/largura;
      pixels_por_segundo := 2*largura/(graf.BottomAxis.Maximum - graf.BottomAxis.Minimum);

      coordenada_x := indice[canal]/pixels_por_segundo;
      coordenada_y := TransformaEmUE(si, canais[canal]);
      // essa conta só vale para limites simetricos dos FE a 00V e 10V}

  //    WriteLog('[ThreadPlotagem] Comecando o AddXY');
      if contagem[canal] = 0 then
      begin
           minimum[canal]:=coordenada_y;
           maximum[canal]:=coordenada_y;
           series.AddXY(coordenada_x, coordenada_y);
           series.AddXY(coordenada_x, coordenada_y);
      end;
  //    WriteLog('[ThreadPlotagem] Terminou o AddXY. Comecando o calculo de max/min');

      if minimum[canal] > coordenada_y then
      begin
           minimum[canal] := coordenada_y;
      end;

      if maximum[canal] < coordenada_y then
      begin
           maximum[canal] := coordenada_y;
      end;

      contagem[canal] := contagem[canal] + 1;

      if contagem[canal] >= ptos_por_pixel then
      begin
          series.YValue[indice[canal]] := minimum[canal];
          series.YValue[indice[canal]+1] := maximum[canal];
          indice[canal] := indice[canal] + 2;
          contagem[canal] := 0;
      end;

  //    WriteLog('[ThreadPlotagem] Comecando clear');
      if indice[canal] >= 2*largura then
      begin
           indice[canal] := 0;
           series.Clear();
      end;
  //    WriteLog('[ThreadPlotagem] return');
  end;

end;

procedure ThreadPlotagem.PlotaDados;
var
  J: Integer;
  grafico: TChart;
  I: Integer;
begin
     for J := Low(canais) to High(canais) do
     begin
          if canais[J].Ativo then
          begin
               grafico := GetGrafico(J);
               //WriteLog('[ThreadPlotagem] Comecando repaint ' + IntToStr(J));
               for I := 0 to grafico.SeriesCount - 1 do
               begin
                   grafico.Series[I].Repaint();
               end;
               //WriteLog('[ThreadPlotagem] Terminou repaint ' + IntToStr(J));
          end;
     end;
end;

procedure ThreadPlotagem.LimpaGrafico(grafico: TChart; canal: Integer);
var
  I: Integer;
begin
     indice[canal] := 0;
     for I := 0 to grafico.SeriesCount - 1 do
     begin
          grafico.Series[I].Clear();
          contagem[canal] := 0;
     end;
     
     grafico.Repaint();
end;

procedure ThreadPlotagem.Limpa_Graficos();
var
  c: Integer;
  grafico: TChart;
begin
     for c := Low(canais) to High(canais) do
     begin
         if canais[c].Ativo then
         begin
             grafico := GetGrafico(c);
             LimpaGrafico(grafico, c);
         end;
     end;
end;


end.
