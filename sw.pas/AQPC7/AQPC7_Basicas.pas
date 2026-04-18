 unit AQPC7_Basicas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, ExtCtrls,
  Structure, AQPC7_USB; //_reduzido;

type
  TAQPC7Basicas = class(TForm)
    Timer1: TTimer;
    procedure Timer1Timer(Sender: TObject);
  private
  public
    Esperar_TH:integer;
    Em_Timer:boolean;
  end;

  SnapDA_Thread = class(TThread)
  protected
     procedure Execute; override;
  end;


var
  AQPC7Basicas: TAQPC7Basicas;

  // provisoriamente globais para poder ver - retornar para area local depois

  // variaveis para comparação com arquivo desejado

  DES_Ativado:boolean;
  DES_Filename:string;
  DES_FileHeader : ptr_file_head;
  DES_Tipo       :integer;
  DES_Buffer     : array [1..MAX_BUFF_MEM] of ptr_ivetor_dados; // buffer de dados a serem comparados com AD
  DES_Buff_USB   : Cardinal;                                    // Buffer sendo comparado com a TH de AD
  DES_Buff_File  : Cardinal;                                    // Posição do Ultimo buffer DA lido do disco no vetor em memória
  DES_Buff_Lido  : Cardinal;                                    // Ultimo buffer DES lido do disco
  DES_pos_buff   : Cardinal;                                    // Posicao no buffer do ultimo ponto desejado comparado
  DES_Comparados : Cardinal;                                    // total de pontos já comparados (para n repetiçoes
  DES_Comp_Arq   : Cardinal;                                    // total de pontos do arquivo já comparados
  DES_Toler      : integer;                                     // tolerancia dos canais em % do fundo de escala
  DES_Acao       : integer;                                     // Acao a tomar se tolerancia for atingida
  DES_AD_Buff    : integer;                                     // Buffer do AD sendo comparado com desejado
  DES_AD_pos     : integer;                                     // Ponto do Bufeer de AD sendo comparado com desejado


function  Preparar_Teste_AQPC7(Com_AD, Com_DA, Com_DES:boolean; DA_ch, DA_irep, DA_trep:integer; AD_fname, DA_fname, DES_fname:string; AD_hd:ptr_file_head; tol0,t_acao:integer):boolean;
function  Iniciar_Teste():boolean;
procedure Terminar_Teste();
function  Status_Teste:integer;
function  Teste_Encerrado():boolean;

function  SnapAD_Preparar:boolean;
procedure SnapAD_Ler(var val1:integer_arr16);
procedure SnapAD_Encerrar;

procedure SnapAD_Teste(var val1:integer_arr16);

procedure Seta_DA(val1:single_arr08);
function  SnapDA_Preparar(PassoDA:single; val1:single_arr08):boolean;   // passo definido em volts por segundo
function  SnapDA_Rampa_Zero:boolean;
procedure SnapDA_Encerrar_Thread;


function  SnapDA_Erro:boolean;
function  SnapDA_Estavel:boolean;

implementation


uses File_IO, Mensagem_erro;

// type

const
  PT_FORA_TOLER = 3;                         // quantidade de pontos tolerados fora da regiao de controle

var
  Calib_DA_AD: Reg_Cal_AQPC7;                        // valor a remover do AD para corrigir o zero da AQPC - 7
  AD_Ativado:boolean;                        // indica que o AD está ativado - obvio
  AD_salvar: boolean;                        // indica se estou fazendo AD e vou salvar os dados - durante o playback não preciso salvar os dados depois de comparar com o desejado. Só salvo o buffer anterior ao erro
  AD_Filename:string;
  AD_FileHeader : ptr_file_head;

  DA_Ativado:boolean;
  DA_Filename:string;
  DA_FileHeader : ptr_file_head;
  DA_Tipo:integer;
  DA_nch:integer;                            // 0-DA de todos os canais; <>0 - DA do canal indicado
  DA_iRepet:integer;                         // repetição atual do arquivo de DA
  DA_tRepet:integer;                         // total de repetições do arquivo de DA


  DES_pt_fora_toler:integer_arr128;          // pontos consecutivos fora da região de tolerÂncia - por canal
  Erro_Timer:integer;                                  // 1: Erro salvando AD; 2 - Erro Lendo DA;  3 - Erro Lendo DES; >100: 100 + canal que fugiu da tolerancia

  Com_SnapAD : boolean;                                // variavel que indica se estou amostrando o AD para display
  Last_ValAD : integer_arr16;

  SnapDA_TH:SnapDA_Thread;
  SnapDA_TH_ok:boolean = false;             // indica que a TH de Snap do DA está ativa

  Step_DA:array[1..8] of word;



  DA_Atual, DA_Desejado:word_arr08;
  DA_TH_Erro:boolean;
  DA_TH_Estavel:boolean;


{$R *.dfm}



//******************************************************************************  OK
function Corrige_AD(cn1,val1:integer):integer;
var r1:single;
begin
  with Calib_DA_AD.CAL_AD[cn1] do
  begin
    r1:=val1;

    if r1<V_Zero then r1:=(r1 - V_min)/K_neg
    else r1:=(r1 - (v_Max - 65535*K_Pos))/K_Pos;
  end;
  r1:=r1-32767;

  if (r1>32767) then r1:=32767
  else if (r1<-32767) then r1:=-32767;

  Corrige_AD:= round(r1);
end;

//******************************************************************************  OK
function Corrige_DES(cn1,val1:integer):integer;
var r1:single;
begin
  with Calib_DA_AD.CAL_AD[cn1] do
  begin
    r1:=val1+32767;

    if r1<V_Zero then r1:=V_Min+ r1*K_neg
    else r1:=(V_Max - 65535*k_pos) + r1*k_pos;
  end;

  if (r1>65535) then r1:=65535
  else if (r1<0) then r1:=0;

  Corrige_DES:= round(r1);
end;


//******************************************************************************  OK
function Corrige_DA(cn1:integer; r1:Single):word;  // entra em Volts e sai em bits corrigidos
begin
  with Calib_DA_AD.CAL_DA[cn1] do
  begin

    r1:=r1/10*32767+32767;

    if r1<32767 then r1:=r1*K_Neg + V_min
    else r1:= r1*K_pos + (v_Max - 65535*K_Pos);

    if r1<V_min then r1:= v_min else
    if r1>V_Max then r1:= V_Max;

    Corrige_DA:=round(r1);
  end;
end;

//******************************************************************************  OK
function AD_Salvar_Dados(Last_buff:boolean):boolean;
var i1,i2,max_pt,cn1:integer;
    fh:file;
    bool1:boolean;
    nchn:integer;
    r1:single;
    buff0:ptr_ivetor_dados;
    media, RMS :array[1..128] of  extended;

begin

  if AD_ativado and ((AD_Buff_USB <> AD_Buff_File) or Last_buff) then
  begin
    nchn:=ad_FileHeader^.nc;

    fillchar (media, sizeof(media),0);
    fillchar (RMS, sizeof(RMS),0);
    for i1:=1 to ad_fileHeader.nc do
    begin
      media[i1]:=ad_fileHeader.desc_can[i1].stat[3] * ad_fileHeader.np;
      RMS[i1]  := sqr(ad_fileHeader.desc_can[i1].stat[5]) * ad_fileHeader.np;;
    end;

    bool1:=reset_file(fh,AD_Filename,true);
    if bool1 then
    begin
      new (buff0);
      while((AD_Buff_USB <> AD_Buff_File) or Last_buff) and bool1 do  // dados para disco
      begin
        max_pt:= (32768 div nchn)*nchn;
        cn1:=1;
        for i1:=1 to  max_pt do
        begin
          i2:= AD_Buffer0[AD_Buff_File]^[i1] + $8000;
          buff0^[i1] := corrige_AD(cn1,i2);      // procedimento para corrigir os dados do AD para remover offset

          // calcular estatisticas
          with ad_fileheader^.desc_can[cn1] do
          begin
            r1:= buff0^[i1]/32768*escala_v10 + escala_v00;

            if (r1<stat[1]) then stat[1]:=r1;
            if (r1>stat[2]) then stat[2]:=r1;
            media[cn1]:=media[cn1]+r1;
            RMS[cn1]:=RMS[cn1]+sqr(r1);
          end;

          if cn1<nchn then inc(cn1) else cn1:=1;
        end;

        bool1 := escrever_dados_tempo_int (AD_Buff_File, fh, buff0, AD_Filename, true);

        if Last_buff then break
        else
        begin
          if (AD_Buff_File<MAX_BUFF_MEM) then inc(AD_Buff_File) else AD_Buff_File:=1;
        end;
      end;

      if bool1 then
      begin
        if Last_buff then
        begin
          if (Pontos_Programados>0) then AD_FileHeader.np:=Pontos_Programados div nchn
          else AD_FileHeader^.np := Trunc(Pontos_Recebidos/nchn);
        end
        else AD_FileHeader^.np := Trunc( trunc(Pontos_Recebidos/32768)*32768/nchn);

        // acerto as estatisticas.
        if (ad_fileHeader.np>0) then
        begin
          for i1:=1 to ad_fileHeader.nc do
          begin
            ad_fileHeader.desc_can[i1].stat[3]:= media[i1]/ad_fileHeader.np;
            ad_fileHeader.desc_can[i1].stat[5]  := sqrt(RMS[i1] / ad_fileHeader.np);
          end;
        end;
        bool1:=escrever_header(fh, AD_FileHeader, AD_Filename, True);
      end;
      dispose(buff0);
      close_file(fh);
    end;
  end
  else bool1:=true;
  AD_Salvar_Dados:=bool1;
end;

//******************************************************************************  OK - testar implementação
function DA_Carregar_Dados:boolean;
var fh:file;
    d1:ptr_vetor_dados;
    i1,i2,i3, i4, ind1, DA_prox:integer;
    bool1,bool2:boolean;
    buff_total, mx_pt_buff:cardinal;
    r1:single;
begin
  if reset_file(fh,DA_Filename,true) then
  begin
    new(d1);
    bool1:=true;
    if (DA_Buff_file=MAX_BUFF_MEM) then DA_prox:=1 else DA_Prox:=DA_Buff_file+1;

    mx_pt_buff := (32768 div DA_Fileheader^.nc);
    Buff_total:=((DA_Fileheader^.np-1) div mx_pt_buff)+1;

    ind1:=1;
    if (DA_Prox>DA_Buff_USB) then bool2 := (DA_Prox-DA_Buff_USB)<8 else bool2:=(DA_Prox-DA_Buff_USB+MAX_BUFF_MEM)<8;
    while((DA_Buff_Lido<Buff_Total) and (bool2) and (ind1<3) and bool1) do // para não ficar travado, só leio 2 blocos de cada vez
    begin
      bool1:= ler_dados_tempo ( DA_tipo, DA_Fileheader, d1, DA_Buff_lido, DA_filename, fh,true);
      if bool1 then
      begin

        for i1:=0 to mx_pt_buff-1 do
          for i2:=1 to DA_Fileheader^.nc do
          begin
            i3:=i1*DA_Fileheader^.nc+i2;

            if ((DA_nch=0) or (i2=DA_nch)) then
            begin
              r1:= d1^[i3]/DA_FileHeader^.desc_can[i2].escala_v10*10;
              if r1>10 then r1:=10 else if (r1<-10) then r1:=-10;

            end
            else r1:=0;

            DA_Buffer[DA_Buff_File]^[i3]:= Corrige_DA(i2,r1);

          end;

        inc(DA_Buff_Lido);
        if (DA_Buff_LIdo>=Buff_Total) then
        begin
          // calcular os pontos do último buffer
          DA_Max_pt_Buff[DA_BUff_File]:= (DA_Fileheader^.np - mx_pt_buff*(Buff_Total-1))*DA_Fileheader^.nc;

          inc(DA_iRepet);
          if (DA_iRepet<=DA_tRepet) then  DA_Buff_Lido:=0;                       // vou fazer a proxima repetição
        end
        else DA_Max_pt_Buff[DA_BUff_File]:=mx_pt_buff*DA_Fileheader^.nc;

        if DA_Buff_File<MAX_BUFF_MEM then inc(DA_Buff_file)else DA_Buff_file:=1;          // posicção do ultimo buffer lido do disco

        inc(ind1);

        if (DA_Prox>DA_Buff_USB) then bool2 := (DA_Prox-DA_Buff_USB)<8 else bool2:=(DA_Prox-DA_Buff_USB+MAX_BUFF_MEM)<8;

      end;
    end;
    dispose(d1);
    close_file(fh);
    DA_Carregar_Dados:=bool1;
  end
  else DA_Carregar_Dados:=false;
end;

//******************************************************************************  OK - testar implementação
function DES_Carregar_Dados:boolean;
var fh:file;
    d1:ptr_vetor_dados;
    ind1,i1,i2,i3, auxi, DES_prox:integer;
    bool1:boolean;
    buff_total, mx_pt_buff:cardinal;
    r1,r2:single;
    auxi1,auxi2:integer;

begin
  bool1:=true;
  if (DES_Buff_Lido<DA_Buff_Lido) or(DA_Buff_Lido=0) then
  begin
    if reset_file(fh,DES_Filename,true) then
    begin
      new(d1);
      if (DES_Buff_file=MAX_BUFF_MEM) then DES_prox:=1 else DES_Prox:=DES_Buff_file+1;

      mx_pt_buff := (32768 div DES_Fileheader^.nc);
      Buff_total:=((DES_Fileheader^.np-1) div mx_pt_buff)+1;

      ind1:=1;
      while((DES_Buff_Lido<Buff_Total) and (DES_Prox<>DES_Buff_USB) and (ind1<3) and bool1) and ((DES_Buff_File<=DA_Buff_Lido) or (DA_Buff_Lido=0))do // para não ficar travado, só leio 2 blocos de cada vez e me mantenho sincronizado com o DA
      begin
        bool1:= ler_dados_tempo ( DES_tipo, DES_Fileheader, d1, DES_Buff_lido, DES_filename, fh,true);
        if bool1 then
        begin

          for i1:=0 to mx_pt_buff-1 do
            for i2:=1 to DES_Fileheader^.nc do
            begin
              i3:=i1*DES_Fileheader^.nc+i2;
              r1:= d1^[i3]/DES_FileHeader^.desc_can[i2].escala_v10;
              if r1>1 then r1:=1 else if (r1<-1) then r1:=-1;

              auxi:=round(r1*32767);
              DES_Buffer[DES_Buff_File]^[i3]:= corrige_DES(i2,auxi) - $8000;    // guardo em memória os dados em inteiros para comparar.
            end;

          inc(DES_Buff_Lido);

          if DES_Buff_File<MAX_BUFF_MEM then inc(DES_Buff_file)else DES_Buff_file:=1;
          inc(ind1);
        end;
      end;
      dispose(d1);
      close_file(fh);
    end
    else DES_Carregar_Dados:=false;
  end;
  DES_Carregar_Dados:=bool1;
end;

//******************************************************************************  OK - testar implementação
function preparar_arquivo_AD(fname:string; hd1 : ptr_file_head):boolean;
var fh:file;
    i1:integer;
begin
  AD_ativado := rewrite_file(fh, fname, false);
  if AD_ativado then
  begin
    if escrever_header(fh, hd1, fname, True) then
    begin
      Pontos_recebidos  := 0;
      Pontos_Programados:= hd1^.np;     // usei temporariamente com o total de amostras do AD
      hd1^.np:=0;

      AD_Filename:= fname;
      new (AD_fileheader);
      AD_FileHeader^ := hd1^;

      for i1:=1 to MAX_BUFF_MEM do
      begin
        new(AD_Buffer0[i1]);
        fillchar(AD_Buffer0[i1]^, sizeof(AD_Buffer0[i1]^),0);
        AD_Buff_OK:=true;
      end;
    end
    else AD_ativado:=false;
    close_file(fh);
  end;

  preparar_arquivo_ad:=AD_ativado;
end;


//******************************************************************************
function Checar_Limites_Arquivo (fname:string; opt1:integer):boolean;      // opt1:0 - drive;  1- desejado

var fh:file;
    hd1:ptr_file_head;
    d1:ptr_vetor_dados;
    i0,i1,i2,i3 :integer;
    bool1:boolean;
    buff_total, mx_pt_buff:cardinal;
    tp1,n1:integer;
    r1:single;
    s1:string;

begin
  bool1:=false;
  if reset_file(fh,fname,true) then
  begin
    new(hd1);
    if  ler_header(true, 1, fh, hd1, fname, tp1) then
    begin
      new(d1);

      if opt1=0 then n1:=conf_system^.nc_da else n1:=conf_system^.nc_ad;

      if (hd1^.nc<>n1) then
      begin
        if (opt1=0) then s1:='de drive' else s1:='Desejado';

        MensagemErro.executar(2105,'Erro Processando Arquivo '+s1+'. Favor verificar!', 'Canais do Arquivo diferentes da configuração do Sistema!')
      end
      else
      begin

        mx_pt_buff := (32768 div hd1^.nc);
        Buff_total:=((hd1^.np-1) div mx_pt_buff)+1;

        for i0:=1 to Buff_Total do
        begin
          bool1:= ler_dados_tempo(tp1, hd1, d1, i0-1, fname, fh,true);
          if bool1 then
          begin
            if i0=Buff_Total then mx_pt_buff := hd1^.np - mx_pt_buff*(Buff_Total-1);

            for i1:=0 to mx_pt_buff-1 do
            begin
              for i2:=1 to hd1^.nc do
              begin
                i3:=i1*hd1^.nc+i2;
                if (opt1=0)  then  r1:=conf_system^.canais_DA[i2].escala_v10 else r1:=conf_system^.canais_AD[i2].canal.escala_v10;

                if (abs(d1^[i3])>(0.9995*r1)) then
                begin
                  bool1:=false;
                  str(i2:2,s1);
                  if (opt1=0) then s1:='de drive' else s1:='Desejado';
                  MensagemErro.executar(2106,'Erro Processando Arquivo '+s1+'. Favor verificar!', 'Canal '+s1+' ('+hd1^.desc_can[i2].mnemo+') excedeu o Fundo de Escala!!')
                end;
                if not bool1 then break;
              end;
              if not bool1 then break;
            end;
          end;
          if not bool1 then break;
        end;
      end;
      dispose(d1);
    end;
    dispose(hd1);
    close_file(fh);
  end;
  Checar_Limites_Arquivo:=bool1;
end;

//******************************************************************************  OK - Testar implementação
function preparar_arquivo_DA(DA_ch, DA_irep, DA_trep:integer; fname:string):boolean;
var fh:file;
    i1:integer;
begin
  DA_Ativado:=false;

        // verificando se nehum ponto do arquivo satura

  if Checar_Limites_Arquivo(fname,0) then
    if reset_file(fh,fname,true) then       // ler o header do DA
    begin
      new(DA_Fileheader);
      DA_Ativado:=ler_header (true, 1, fh, DA_FileHeader, fname, DA_Tipo);
      close_file(fh);
      if DA_Ativado then
      begin
        DA_Ativado := (DA_ch <= DA_FileHeader^.nc);
        if not DA_Ativado then MensagemErro.executar(2102,'Canal DA Selecionado Inválido.','Favor verificar Configuração!')
        else
        begin
          for i1:=1 to MAX_BUFF_MEM do
          begin
            new(DA_Buffer[i1]);
            fillchar(DA_buffer[i1]^, sizeof(DA_buffer[i1]^), 0);
            DA_Buff_OK:=true;
          end;

          DA_filename:=fname;
          DA_Buff_USB :=1;
          DA_Buff_file:=1;
          DA_Buff_Lido :=0;
          DA_iRepet :=DA_irep;
          DA_tRepet :=DA_trep;
          DA_nch    :=DA_ch;

          Pontos_Enviados    := 0;
          Max_pontos_enviados:= DA_Fileheader^.np*DA_Fileheader^.nc*(DA_trep-DA_irep+1);

          DA_Ativado:=DA_Carregar_Dados();
        end;
      end;
      if not DA_Ativado then begin dispose (DA_Fileheader); DA_FileHeader:=nil; end;
    end;

  preparar_arquivo_da:=DA_ativado;
end;

//******************************************************************************
function preparar_arquivo_DES(fname:string; tol0,t_acao:integer):boolean;
var i1:integer;
    fh:file;
begin
  DES_ativado:=false;
  if AD_ativado then // só faz sentdo com AD
  begin
    if Checar_Limites_Arquivo(fname,1) then
      if reset_file(fh,fname,true) then       // ler o header do Desejado
      begin
        new(DES_Fileheader);
        DES_Ativado := ler_header (true, 1, fh, DES_FileHeader, fname, DES_Tipo);
        close_file(fh);

        if DES_Ativado then
        begin
          DES_filename  := fname;
          DES_Buff_USB  := 1;
          DES_Buff_file := 1;
          DES_Buff_Lido := 0;
          DES_pos_buff  := 1;
          DES_Comparados:= 0;
          DES_Comp_Arq  := 0;

          if (tol0<1) then tol0:=1 else if (tol0>99)  then tol0:=99;
          DES_Toler     := (32768 div 100) * tol0;
          DES_acao      :=t_acao;

          DES_AD_Buff := 1;
          DES_AD_pos  := 1;
          fillchar(DES_pt_fora_toler,sizeof(DES_pt_fora_toler),0);

          for i1:=1 to MAX_BUFF_MEM do
          begin
            new(DES_buffer[i1]);
            fillchar(DES_buffer[i1]^, sizeof(DES_buffer[i1]^), 0);
          end;

          DES_Ativado:=DES_Carregar_Dados();
        end;
        if not DES_Ativado then
        begin
          dispose (DES_Fileheader);     DES_FileHeader:=nil;
          for i1:=1 to MAX_BUFF_MEM do  begin  dispose(DES_buffer[i1]);   DES_Buffer[i1]:=nil;  end;
        end;
      end;
  end;
  preparar_arquivo_DES:=DES_ativado;
end;

//******************************************************************************
function Preparar_Teste_AQPC7(Com_AD, Com_DA, Com_DES:boolean; DA_ch, DA_irep, DA_trep:integer; AD_fname, DA_fname, DES_fname:string; AD_hd:ptr_file_head; tol0,t_acao:integer):boolean;
var Bool1:boolean;

    nc1,nc2:integer;
begin

  bool1:= USB_Inicializar;
  if not bool1 then     // posso ter desconectado. Vou tentar reconectar
  begin
    USB_Terminar;
    bool1 := USB_Inicializar;
    if not bool1 then MensagemErro.executar(2201,'Falha na comunicação com o módulo AQPC7','');

  end;

  Com_SnapAD:=false;  // inicializo "just in case" pois não posso ter snapshot durante aquisição

  if bool1  then bool1 := USB_PedeCalibracao(Calib_DA_AD);
  if Com_AD  and bool1 then bool1 := preparar_arquivo_AD(AD_fname, AD_hd);        // As variaveis da AD são inicializadas no inicio da Thread de leitura.
  if Com_DA  and bool1 then bool1 := preparar_arquivo_DA(DA_ch,DA_irep,DA_trep,DA_fname);               // Inicialização das variaveis de DA
  if Com_DES and bool1 then bool1 := preparar_arquivo_DES(DES_fname, tol0, t_acao);       // Inicialização das variaveis Desejado

  if bool1 then                     // linkar com ST7000 e pedir offset dos ADs
  begin
    if Com_AD then nc1:=AD_fileheader^.nc else nc1:=0;
    if Com_DA then nc2:=DA_fileheader^.nc else nc2:=0;

    bool1:= Program_Test(Com_AD, Com_DA, nc1,nc2,AD_hd^.freq_amo);            // sempre passo a freq no header com ou sem AD
    if not bool1 then
    begin
      Terminar_Teste();
      MensagemErro.executar(2201,'Falha na comunicação com o módulo AQPC7','');
    end;
  end;

  if not bool1 then
  begin
    Terminar_Teste();
    erase_file(AD_filename); // apago pois algo deu errado
  end;
  Preparar_Teste_AQPC7:=bool1;
end;

//******************************************************************************
function Iniciar_Teste():boolean;
var bool1:boolean;
begin
  bool1 :=Start_Test(AD_Ativado,DA_Ativado);

  if not bool1 then
  begin
    Terminar_Teste();
    erase_file(AD_filename); // apago pois algo deu errado
    MensagemErro.executar(2102,'Erro Iniciando o Teste.','Favor verificar a conexão com a AQPC7!')
  end;

  AQPC7Basicas.Timer1.Enabled:=bool1;
  Iniciar_Teste:=bool1;
end;

//******************************************************************************
procedure Terminar_Teste();
var i1:integer;
begin

  AQPC7Basicas.Timer1.Enabled:=false;
  terminar_Threads_AD_DA;

  if DA_Ativado then begin dispose(DA_Fileheader); DA_FileHeader:=nil; end;
  if AD_ativado then begin dispose(AD_Fileheader); AD_FileHeader:=nil; end;
  if DES_Ativado then
  begin
    dispose(DES_Fileheader);  DES_FileHeader:=nil;
    for i1:=1 to MAX_BUFF_MEM do begin dispose(DES_Buffer[i1]);  DES_Buffer[i1]:=nil; end;
  end;
  
  DA_Ativado:=false;
  AD_Ativado:=false;
  DES_Ativado:=false;
  Com_SnapAD:=false;  // inicializo "just in case" pois não posso ter snapshot durante aquisição

end;

//******************************************************************************
function Teste_Encerrado():boolean;
begin
  Teste_Encerrado:= (Teste_Terminado and (not AQPC7Basicas.Timer1.Enabled));
end;

//******************************************************************************
function Status_Teste:integer;
var ret0:integer;
begin
  ret0:=0;
  if Erro_Timer>0 then ret0:=Erro_Timer
  else
  begin
    if AD_USB_Erro>0 then ret0:=10+AD_USB_Erro
    else if (DA_USB_ERRO>0) then ret0:=100+DA_USB_Erro;
  end;

  if (ret0>0) then
  begin
    Erro_Timer:=0;
    AD_USB_Erro:=0;
    DA_USB_Erro:=0;
  end;
  Status_Teste:=ret0;
end;

//******************************************************************************
procedure TAQPC7Basicas.Timer1Timer(Sender: TObject);
var auxv:integer_arr16;
    ind1,i1:integer;
    pt_AD:cardinal;
    auxi,auxi1,auxi2,Max_pt:integer;

begin
  if Em_Timer then exit;  // para evitar reentrancia
  Em_Timer:=true;
  Erro_Timer:=0;

  if Com_SnapAD then
  begin
    if USB_LeAD (auxv) then Last_ValAD := auxv;
  end
  else
  begin

    if AD_Ativado then
    begin
      if not AD_Salvar_Dados(false) then Erro_timer:=1;// deu erro. mensagem e abrtar teste
    end;

    if (DA_Ativado) then
    begin
      if not DA_Carregar_Dados() then Erro_Timer:=2;
    end;

    if (DES_Ativado) then
    begin
      DES_Carregar_Dados;

//    Vou comparar os dados lidos com o desejado

      Max_pt := (32768 div DES_FileHeader^.nc) * DES_FileHeader^.nc;            // nc do AD e DES são iguais sempre.

      pt_AD :=  (Pontos_Recebidos div AD_FileHeader^.nc); // mod DES_Fileheader^.np;
//      if (pt_AD<DES_Comparados) then pt_AD:=pt_AD+DES_Fileheader^.np; // o ponto do AD está na próxima repeticao do arquivo


        ind1:=1;
        while (ind1<1000) and (DES_Comparados<pt_AD) and (erro_Timer=0) do
        begin

          for i1:=1 to DES_FileHeader^.nc do
          begin
            auxi  := DES_Buffer[DES_Buff_USB]^[DES_pos_buff];
            auxi2 := AD_Buffer0[DES_AD_Buff]^[DES_AD_pos];

            if (abs(auxi-auxi2)>DES_Toler) and (DES_acao>0) then
            begin
              inc(DES_pt_fora_toler[i1]);
              if( DES_pt_fora_toler[i1]>PT_FORA_TOLER) then Erro_Timer := 100+i1;
            end
            else DES_pt_fora_toler[i1]:=0;

            Inc(DES_pos_buff);
            if (DES_pos_buff > Max_Pt) then     // utilizo pois tenho o mesmo numero de canais
            begin
              DES_pos_buff := 1;
              if( DES_Buff_USB < MAX_BUFF_MEM) then inc(DES_Buff_USB) else DES_Buff_USB:= 1;
            end;

            Inc(DES_AD_pos);                  // ponto sobre os buffers de AD a ser comparado com o desejado
            if (DES_AD_pos > Max_Pt) then     // utilizo pois tenho o mesmo numero de canais
            begin
              DES_AD_pos := 1;
              if( DES_AD_Buff < MAX_BUFF_MEM) then inc(DES_AD_Buff) else DES_AD_Buff:= 1;
            end;
          end;

          inc(ind1);
          inc(DES_Comparados);
          inc(DES_Comp_Arq);

          if (DES_Comp_Arq>=DES_Fileheader.np) then
          begin
            DES_Buff_USB  := 1;
            DES_Buff_file := 1;
            DES_Buff_Lido := 0;
            DES_pos_buff  := 1;
            DES_Comp_Arq  := 0;
//            DES_Comparados:= 0;

            ind1:=1001; // caio fora do loop para carregar o desejado no proximo loop
          end;
        end;
    end;


    if Teste_Terminado then
    begin
      inc(Esperar_TH);
      if (not AD_USB_TH_OK) or (Esperar_TH>3) then
      begin
        Timer1.Enabled:=false;
        if not AD_Salvar_Dados(true) then Erro_Timer:=1 // deu erro. mensagem e abrtar teste
      end;
    end
    else Esperar_TH:=0;          // inicializo a espera para encerrar a thread
  end;

  if (Erro_Timer>0) then
  begin
    Timer1.Enabled:=false; // paro o timer;
  end;

  Em_Timer:=false;

  // tratar erros

end;

//******************************************************************************
function  SnapAD_Preparar:boolean;
begin
  if USB_Inicializar() then
  begin
    if USB_PedeCalibracao(Calib_DA_AD) then
    begin
      Com_SnapAD:=true;
      AQPC7Basicas.Timer1.Enabled:=true;
      SnapAD_Preparar:=true;
    end;
  end;
end;

//******************************************************************************
procedure SnapAD_Ler(var val1:integer_arr16);
var i1:integer;
begin
  for i1:=1 to  16 do
    val1[i1] := Corrige_AD(i1,Last_valAD[i1]);
end;

//******************************************************************************
procedure SnapAD_Encerrar;
begin
  USB_Terminar;
  Com_SnapAD:=false;
  AQPC7Basicas.Timer1.Enabled:=false;
end;

//******************************************************************************
procedure SnapAD_Teste(var val1:integer_arr16);
var i1,auxi, auxb:integer;
begin
  auxb:= AD_Buff_USB;
  auxi:= AD_pos_buff;

  // como por enquanto tenho no máximo 16 canais, volto para 4 pontos
  if AD_FileHeader^.nc=0 then
  begin
    i1:=1;
  end
  else
  begin
    auxi:= ((auxi div AD_FileHeader^.nc) - 4) * AD_FileHeader^.nc;
    if (auxi<0) then
    begin
      if (auxb>1) then dec(auxb) else auxb:=MAX_BUFF_MEM;
      auxi:= ((32768 div AD_FileHeader^.nc) - 3) * AD_FileHeader^.nc;
    end;

    for i1:=1 to  AD_FileHeader^.nc do
    begin
      Last_valAD[i1] := AD_Buffer0[auxb]^[auxi+i1]+ $8000;
      val1[i1] := Corrige_AD(i1,Last_valAD[i1]);
    end;
  end;
end;

//******************************************************************************
function SnapDA_Preparar(PassoDA:single; val1:single_arr08):boolean;
var bool1:boolean;
    i1:integer;
begin
  if PassoDA>9 then PassoDA:=9;
  for i1:=1 to 8 do Step_DA[i1]:= round((passoDA/10*32768)/20); // divido por 100 por a th está a 50 Hz

  Seta_DA(val1);                 // preparo o próximo valor
  DA_Atual:=DA_Desejado;              // igualo o atual ao desejado antes de liberar a TH
  bool1:=USB_Seta_DA(DA_Atual);      // efetivo o valor atual

  if bool1 and (not SnapDA_TH_ok) then
  begin
    SnapDA_TH   := SnapDA_Thread.Create(true);
    SnapDA_TH.Priority := tphigher; // Normal;
    SnapDA_TH.FreeOnTerminate:=true;
    SnapDA_TH.Resume;
  end;
  SnapDA_Preparar:=bool1;
end;


//******************************************************************************
function SnapDA_Rampa_Zero:boolean;
var bool1:boolean;
    i1:integer;
    pt1, pt2:integer;

    DA_pos0, DA_Buff0: integer;
    val1:word_arr08;
begin

  USB_Start_Stop(false,false);

  DA_pos0  := DA_pos_Last;
  DA_Buff0 := DA_Buff_Last;
  pt2      := DA_env_Last;

  pt1:=USB_Pontos_DA;
  if DA_Buff_Extra then pt1:=pt1 -(Tamanho_Pacote_DA div 2); // Enviei pacote extra. Subtraio o seu tamanho do total de pontos lido
  pt2:= pt2-(Tamanho_Pacote_DA div 2);


  for i1:=1 to 8 do
  begin
    DA_Desejado[i1]:= Calib_DA_AD.CAL_DA[i1].V_Zero;
    Step_DA[i1]:=100;
  end;

  val1:= DA_Desejado;

  if (pt1>0) and (pt2>0) and (pontos_recebidos>0)then                               //  vou achar ultimo ponto colocado no DA
  begin
    DA_pos0:= DA_pos0-pt1;
    if (DA_pos0<0) then
    begin
      dec(DA_Buff0);
      if (DA_Buff0<1) then DA_Buff0:=MAX_BUFF_MEM;
      DA_pos0:= DA_max_pt_buff[DA_Buff0]- DA_pos0;
    end;

    for i1:=1 to 8 do
    begin
      if (i1<=DA_Fileheader^.nc) then
      begin
        val1[i1]:=DA_Buffer[DA_buff0]^[DA_pos0+i1-1];
        Step_DA[i1]:= abs(val1[i1] - DA_Desejado[i1]) div 100;//       round((0.5/10*32768)/20); // divido por 100 por a th está a 50 Hz
        if (Step_DA[i1]<5) then Step_DA[i1]:=5;
        
      end;
    end;
  end;

  DA_Atual:=val1;

  bool1:=USB_Seta_DA(DA_Atual);      // efetivo o valor atual

  if bool1 and (not SnapDA_TH_ok) then
  begin
    SnapDA_TH   := SnapDA_Thread.Create(true);
    SnapDA_TH.Priority := tphigher; // Normal;
    SnapDA_TH.FreeOnTerminate:=true;
    SnapDA_TH.Resume;
  end;
  SnapDA_Rampa_Zero:=bool1;
end;


//******************************************************************************
procedure SnapDA_Encerrar_thread;
begin
  if SnapDA_TH_ok then SnapDA_TH.Terminate;
end;

//******************************************************************************
procedure Seta_DA(val1:single_arr08);    // veio de + a - 10 Voltss
var i1:integer;
    arrw:word_arr08;
begin
  for i1:=1 to  8 do
    arrw[i1] := corrige_DA(i1,val1[i1]);

  DA_Desejado:=arrw;  // preparo para a atualização na Thread
end;

//******************************************************************************
function SnapDA_Erro:boolean;
begin
  SnapDA_Erro:=DA_Th_Erro;
end;

//******************************************************************************
function SnapDA_Estavel:boolean;
begin
  SnapDA_Estavel:=DA_Th_Estavel;
end;


//******************************************************************************
procedure SnapDA_Thread.Execute;
var i1,df1:integer;
    bool1:boolean;
begin
  inherited;

  SnapDA_TH_ok :=true;
  DA_TH_Erro:=false;
  DA_TH_Estavel:=false;

  while not (Terminated) do
  begin
    bool1:=false;
    for i1:= 1 to 8 do
    begin
      df1:= abs(DA_Desejado[i1] - DA_atual[i1]);
      if df1>0 then
      begin
        if df1>STEP_DA[i1] then df1:=Step_DA[i1];
        if (DA_Desejado[i1] < DA_atual[i1]) then df1:=-df1;
        DA_atual[i1]:=DA_Atual[i1]+df1;
        bool1:=true;
      end;
    end;


    if bool1 and not (DA_Th_Erro) then DA_Th_Erro := not USB_Seta_DA(DA_Atual);
    DA_TH_Estavel:=not bool1;

    sleep(10); // atualizao os DAs a 100 Hz
  end;
  SnapDA_TH_ok := false;
end;



end.


