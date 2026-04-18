unit RPC_Janela_display;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, structure;

type
  TRPCJanelaDisplay = class(TForm)
    PanelGrf: TPanel;
    BtnRMS: TBitBtn;
    BtnIniciar: TBitBtn;
    PanelRMS: TPanel;
    PanelMsg: TPanel;
    BtnGrafico: TBitBtn;
    BtnVerifica: TBitBtn;
    BtnEncerrar: TBitBtn;
    BtnSobrep: TBitBtn;
    Label1: TLabel;
    Titulo: TLabel;
    LbDRI: TLabel;
    Label3: TLabel;
    LbRSP: TLabel;
    Label2: TLabel;
    LbDurac: TLabel;
    Label8: TLabel;
    LbFRF: TLabel;
    Prog1: TProgressBar;
    Timer1: TTimer;
    PanelInfo: TPanel;
    LbPasso: TLabel;
    LbArquivo: TLabel;
    LbRepete: TLabel;
    Label11: TLabel;
    lb_PtDA: TLabel;
    Label14: TLabel;
    lb_DA_Buff_USB: TLabel;
    Label15: TLabel;
    lb_DA_Buff_File: TLabel;
    Label17: TLabel;
    lb_DA_Buff_Lido: TLabel;
    lb_PtAD: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    lb_AD_Pos_Buff: TLabel;
    lb_AD_Buff_file: TLabel;
    lb_AD_Buff_USB: TLabel;

    Panel01: TPanel;         DigDescricao01: TLabel;        DigPanel01: TPanel;   DigValor01: TLabel;   DigUnidade01: TLabel;   DigVolts01: TStaticText;
    Panel02: TPanel;         DigDescricao02: TLabel;        DigPanel02: TPanel;   DigValor02: TLabel;   DigUnidade02: TLabel;   DigVolts02: TStaticText;
    Panel03: TPanel;         DigDescricao03: TLabel;        DigPanel03: TPanel;   DigValor03: TLabel;   DigUnidade03: TLabel;   DigVolts03: TStaticText;
    Panel04: TPanel;         DigDescricao04: TLabel;        DigPanel04: TPanel;   DigValor04: TLabel;   DigUnidade04: TLabel;   DigVolts04: TStaticText;
    Panel05: TPanel;         DigDescricao05: TLabel;        DigPanel05: TPanel;   DigValor05: TLabel;   DigUnidade05: TLabel;   DigVolts05: TStaticText;
    Panel06: TPanel;         DigDescricao06: TLabel;        DigPanel06: TPanel;   DigValor06: TLabel;   DigUnidade06: TLabel;   DigVolts06: TStaticText;
    Panel07: TPanel;         DigDescricao07: TLabel;        DigPanel07: TPanel;   DigValor07: TLabel;   DigUnidade07: TLabel;   DigVolts07: TStaticText;
    Panel08: TPanel;         DigDescricao08: TLabel;        DigPanel08: TPanel;   DigValor08: TLabel;   DigUnidade08: TLabel;   DigVolts08: TStaticText;
    Panel09: TPanel;         DigDescricao09: TLabel;        DigPanel09: TPanel;   DigValor09: TLabel;   DigUnidade09: TLabel;   DigVolts09: TStaticText;
    Panel10: TPanel;         DigDescricao10: TLabel;        DigPanel10: TPanel;   DigValor10: TLabel;   DigUnidade10: TLabel;   DigVolts10: TStaticText;
    Panel11: TPanel;         DigDescricao11: TLabel;        DigPanel11: TPanel;   DigValor11: TLabel;   DigUnidade11: TLabel;   DigVolts11: TStaticText;
    Panel12: TPanel;         DigDescricao12: TLabel;        DigPanel12: TPanel;   DigValor12: TLabel;   DigUnidade12: TLabel;   DigVolts12: TStaticText;
    Panel13: TPanel;         DigDescricao13: TLabel;        DigPanel13: TPanel;   DigValor13: TLabel;   DigUnidade13: TLabel;   DigVolts13: TStaticText;
    Panel14: TPanel;         DigDescricao14: TLabel;        DigPanel14: TPanel;   DigValor14: TLabel;   DigUnidade14: TLabel;   DigVolts14: TStaticText;
    Panel15: TPanel;         DigDescricao15: TLabel;        DigPanel15: TPanel;   DigValor15: TLabel;   DigUnidade15: TLabel;   DigVolts15: TStaticText;
    Panel16: TPanel;         DigDescricao16: TLabel;        DigPanel16: TPanel;   DigValor16: TLabel;   DigUnidade16: TLabel;   DigVolts16: TStaticText;
    LbPerc: TLabel;
    PanelRampa: TPanel;
    Label4: TLabel;
    Label13: TLabel;

    procedure BtnRMSClick(Sender: TObject);
    procedure BtnVerificaClick(Sender: TObject);
    procedure BtnGraficoClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BtnSobrepClick(Sender: TObject);
    procedure BtnIniciarClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnEncerrarClick(Sender: TObject);
    procedure Label14Click(Sender: TObject);
  private
    DA_Fname:string;
    AD_Fname:string;
    DES_Fname:string;
    FRF_Dur_Fname:string;

    Com_DA:boolean;
    Com_AD:boolean;
    Com_DES:boolean;
    opt1:byte;

    totpt:integer;
    irep, lrep, trep:integer;
    ican:integer;
    lCrono:integer;
    lTempo:single;

    TesteRodando:boolean;
    adHead:ptr_file_head;
    daHead:ptr_file_head;

    regd:ptr_durab_reg;
    tolDes:integer;

    EmTimer:boolean;
    Abortar_Teste:boolean;



    procedure Atualizar_Botao_Sobrepor;
    procedure Preparar_Grafico;
    procedure Preparar_Digitais;
    procedure Atualizar_Digitais(val1:integer_arr16);

    procedure Parar_DA_Rampa;

    function  Preparar_Arquivos:boolean;
    function  Preparar_header_arquivos:boolean;
    procedure Atualizar_Campos_durab;
    procedure Preparar_Janela;
    function  Carregar_durabilidade:boolean;


  public
    procedure executar_teste(n1:byte; ComAD, ComDA:boolean; DAfname,FRFfname:string; nrep,npt:integer);
    procedure executar_iteracao;
    procedure durabilidade(durName:string);
  end;

var
  RPCJanelaDisplay: TRPCJanelaDisplay;

implementation

uses RPC_Janela_RMS, RPC_Janela_Verifica,FRF_Configurar_Graficos, FRF_Grafico_rotinas,
  Rotinas_Uteis, Mensagem_erro, file_io, AQPC7_Basicas, AQPC7_USB, RPC_calculo,
  RPC_Preparar_Durabilidade;

{$R *.DFM}

{ TRPCJanelaDisplay }



type
  Thread_Gestao_teste = class(TThread)
  protected
     procedure Execute; override;
  end;

var
  Em_Teste:boolean;
  Encerrar_Janela:boolean;
  Mod_Result:TModalResult;
  Aguardando_DAs:boolean;




//******************************************************************************
procedure TRPCJanelaDisplay.Preparar_Digitais;
var i1:integer;
    s1:string;

begin
  for i1:=1 to 16 do
  begin
    str(i1:2,s1); if i1<10 then s1[1]:='0';

    if (i1<=conf_system^.nc_ad) then
    begin
      with conf_system.canais_ad[i1].canal do
      begin
        TLabel(FindComponent('DigDescricao'+s1)).Caption:=mnemo;
        TLabel(FindComponent('DigUnidade'+s1)).Caption:=unid;
      end;
    end;

    TLabel(FindComponent('DigVolts'+s1)).Caption:='';
    TLabel(FindComponent('DigValor'+s1)).Caption:='';

    TLabel(FindComponent('DigPanel'+s1)).visible :=    (i1<=conf_system^.nc_ad) ;
    TLabel(FindComponent('DigDescricao'+s1)).Visible:= (i1<=conf_system^.nc_ad) ;
    TLabel(FindComponent('DigUnidade'+s1)).visible  := (i1<=conf_system^.nc_ad) ;

  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Digitais(val1:integer_arr16);
var i1:integer;
    r1:single;
    s1,s2:string;
begin
  for i1:=1 to conf_system^.nc_ad do
  begin
    str(i1:2,s1); if i1<10 then s1[1]:='0';

    r1:=val1[i1]/32768;
    str((r1*10):5:2,s2);                               
    TLabel(FindComponent('DigVolts'+s1)).Caption:=s2;
    
    r1:=r1*conf_system^.canais_ad[i1].canal.escala_v10;
    str(r1:10:3,s2);
    TLabel(FindComponent('DigValor'+s1)).Caption:=s2;
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Campos_durab;
var nm1,s1,s2:string;
begin
  nm1:= DA_Fname;          Limitar_descricao(70,nm1);     LbDRI.Caption:='. '+nm1;
  nm1:= AD_Fname;          Limitar_descricao(70,nm1);     LbRSP.Caption:='. '+nm1;
  if Com_DES then
  begin
    nm1:= DES_Fname;
    Limitar_descricao(70,nm1);
  end
  else nm1:='--------------------';
  LbFRF.Caption:='. '+nm1;

  Label8.Caption:='Sinal Desejado (DES)';

  str(regd^.Global_Count:5,s1);   Tiraespacos(s1);
  str(regd^.Global_Total:5,s2);   Tiraespacos(s2);
  LbPasso.Caption:= 'Passo '+s1+' de '+s2;

  with regd^.Bloco[regd^.iBlocos] do
  begin
    str(iPassos:5,s1);           Tiraespacos(s1);
    str(tPassos:5,s2);           Tiraespacos(s2);
    LbArquivo.Caption:='Arquivo '+s1+' de '+s2;

    str(Passo[iPassos].pRepeat:5,s1);    Tiraespacos(s1);
    str(Passo[iPassos].pTotal:5,s2);     Tiraespacos(s2);
    LbRepete.Caption:='Repetição '+s1+' de '+s2;
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Preparar_Janela;
var nm1,nm2,nm3,s1,s2:string;
begin

  EmTimer:=false;

  BtnGrafico.Visible:=false;
  BtnSobrep.Visible:=false;
  BtnRMS.Visible:=false;


  Label8.Visible:= (opt1 in [1,2]);
  LbFRF.visible:=  (opt1 in [1,2]);
  LbPasso.Visible := (opt1=3);
  LbArquivo.Visible := (opt1 in [2,3]);
  LbRepete.Visible := (opt1 in [0,3]);

  LbFRF.caption:='';
  LbDurac.Caption:='';
  LbPerc.Caption:='';
  Prog1.Position:=0;
  Label2.visible:=false;
  Prog1.visible:=false;

  if (opt1=3) then // playback durabilidade
  begin
    Titulo.Caption:= 'Durabilidade';
    Atualizar_Campos_durab;
  end
  else
  begin
    nm1:=DA_fname;
    nm2:=AD_fname;

    if conf_system^.dirTeste<>'' then FRF_Dur_Fname:=conf_system^.dirTeste+'\' + FRF_Dur_Fname;
    nm3:= FRF_Dur_Fname;

    case opt1 of
      0:begin   // Teste
           Titulo.Caption:= 'Execução de Teste';

           if not Com_DA then nm1:='--------------------';

           if Com_AD then
           begin
             if (not Com_DA) then
             begin
               if (conf_system^.dur_teste>0) then str(conf_system^.dur_teste:8:3,s1)
               else s1:='Indeterminada';

               LbArquivo.Caption:= 'Duração do Teste (seg): '+s1;
               LbArquivo.Visible:=true;

             end;
           end
           else nm2:='--------------------';

           nm3:='';
           LbPasso.Caption:= 'Executando Teste';
           LbRepete.caption:=' Aguardando Inicio do Teste.';
        end;
      1:begin   // FRF
           Titulo.Caption:= 'Função de Transferência';

           LbPasso.Caption:='';
           LbArquivo.Caption:='';
           LbRepete.Caption:= 'Levantamento do Canal 1';

        end;

      2:begin   // Iteracao
           Titulo.Caption:= 'Iteração';

           str(conf_system^.Itera_Atu:2,s1);
           str(conf_system^.Itera_Max:2,s2);

           LbArquivo.Caption:='Executando iteração '+s1+' de '+s2+'.';
           LbRepete.Caption:='';

        end;
    end;

    Limitar_descricao(70,nm1);  LbDRI.Caption:='. '+nm1;
    Limitar_descricao(70,nm2);  LbRSP.Caption:='. '+nm2;
    Limitar_descricao(70,nm3);  LbFRF.Caption:='. '+nm3;
  end;


  // Inicializar_variaveis_Grafico;

  Preparar_Grafico;
  Preparar_Digitais;

end;

//******************************************************************************
function TRPCJanelaDisplay.Preparar_Arquivos: boolean;
var i0:integer;
    fl1:file;
    bool1:boolean;
    tol0:integer;
    s1,s2:string;
begin
  bool1:=true;
  tol0:=0;
  lCrono:=-1;
  lTempo:=-1;

  AD_Fname:=conf_system^.fName;
  if conf_system^.dirTeste<>'' then AD_Fname:=conf_system^.dirTeste+'\'+AD_Fname;

  irep:=1;
  case opt1 of
    0:; // nao faço nada
    1:begin
        str(ican:2,s1);  if (ican<10) then s1[1]:='0';
        AD_Fname:=AD_fname+s1;
        trep:=1;
      end;
    2:begin
        with conf_system^ do
        begin
          str(itera_atu:2,s2); if (itera_atu<10) then s2[1]:='0';
          s1:=ChangeFileExt(LastFileName[2],'');
          SetLength(s1,length(s1)-3); // retiro o numero da iteração do nome
          DA_Fname:=s1+'_'+s2+'.DRI';
          AD_Fname:=AD_fname+'_'+s2;
          trep:=1;
        end;

{    with conf_system^ do
    begin
      conf_system^.fName:= fNames[1];
      dirTeste:=DirListBox.Directory;

      itera_max   := MaxItera.Value;
      itera_atu   := IniItera.Value;
      Filtrar_RSP := HabilitaFiltro.Checked;
      Recalc_FRF  := RecalcularFRF.Checked;
      RMS_min     := LimRMS.Value;
      for i1:=1 to 8 do canais_DA[i1].PesoR:=TmpPeso[i1];
    end; }



      end;
    3:begin
        with regd^.Bloco[regd^.iBlocos] do
        begin
          DA_Fname:=Passo[iPassos].drv_name;
          DES_Fname:= Passo[iPassos].des_name;

          irep:=Passo[iPassos].pRepeat;
          trep:=Passo[iPassos].pTotal;
          tolDes:=Passo[iPassos].toler;

          adHead^.freq_amo:= Passo[iPassos].drv_freq;
        end;

        AD_Fname:= 'Resp_Dur';
        tol0:=tolDes;

        bool1:=(irep<=trep);  // como já verifiquei o arquivo, esta condição indica teste terminado
        if not bool1 then  mensagemErro.executar(2500,'Arquivo de Durabilidade Selecionado Já Terminou.','Favor Verificar!!');

      end;
  end;

  if (bool1) then
  begin
    lrep:=irep;          // guardo o valor indicando a repetição inicial
    AD_Fname:=AD_fname+'.RSP';
    if rewrite_file(fl1,AD_fname,false) then
    begin
      bool1 := escrever_header  (fl1,adHead,AD_fName,true);
      close_file(fl1);               //por segurança mantenho o arquivo sempre fechado para não perder os dados

      if bool1 then
      begin
        if Com_DA then
        begin
          if reset_file(fl1,DA_fname,true) then
          begin
            bool1 := Ler_header(true,1,fl1, daHead,DA_fname,i0);
            close_file(fl1);

            if (opt1 in [2,3]) then totpt:=daHead^.np;

          end;
        end
        else
        begin
          totpt:=round(conf_system^.dur_teste*conf_system^.freq_amost);
        end;
      end;

      if not bool1 then erase_file(AD_fname);
    end;

    if bool1 then
    begin
      adHead^.np:= totpt * adHead^.nc * (trep-irep+1); // coloco no numero de pontos para passar para o teste programado.

      bool1:= Preparar_Teste_AQPC7(Com_AD, Com_DA, Com_DES, ican, irep, trep, AD_fname, DA_fname, DES_Fname, adHead, tol0);
//      if not bool1 then mensagemErro.executar(2500,'Erro Programando a Plca AQPC7.','Favor Verificar sua instalação!!')
    end;
  end;
  Preparar_Arquivos:=bool1;

end;

//******************************************************************************
function TRPCJanelaDisplay.Preparar_header_arquivos:boolean;
var i0,i1:integer;
begin
  preparar_header_arquivos:=false;

  inicializar_header_file(1, adHead);
  i0:=0;
  for i1:=1 to MAX_CANAIS_AD do
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        inc(i0);
        adHead^.desc_can[seq_ad]:=canal;
      end;
    end;

  if (i0=0) then mensagemErro.executar(2500,'Nenhum Canal Ativo para teste.','')
  else
  begin

    adHead^.pt_frame:=pt_calc_freq[conf_system^.npt_frame];
    adHead^.nc:=i0;
    adHead^.freq_amo:=conf_system^.freq_amost;
    adHead^.dt:=1/adHead^.freq_amo;
    adHead^.df:=adHead^.freq_amo/adHead^.pt_frame;
    if Com_DA then adHead.tipo_arqu:=daHead^.tipo_arqu;

    if (opt1=1) then ican:=1 else ican:=0;

    preparar_header_arquivos:=Preparar_Arquivos;
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.executar_iteracao;
begin
  new(adHead);
  new(dahead);
  new(regd);

  opt1:=2;
  Aguardando_DAs:=false;
  COM_AD:=true;
  Com_DA:=true;
  Com_DES:=false; // não vou fazer checagem dos pontos durante o teste

  if Preparar_Header_arquivos then
  begin
    Preparar_Janela;

    ShowModal;

  end;
  dispose(regd);          regd:=nil;
  dispose(adHead);        adHead:=nil;
  dispose(daHead);        daHead:=nil;
end;

//******************************************************************************
function TRPCJanelaDisplay.Carregar_durabilidade: boolean;
var bool1:boolean;
begin
  bool1:=false;
  if Ler_Arq_durabilidade(FRF_dur_Fname,regd,false) then
  begin
    Com_DA:=true;
    Com_AD:=true;
    Com_DES:=regd^.use_desejado;

    bool1:=Preparar_header_arquivos;

  end;

  Carregar_durabilidade:=bool1;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.durabilidade(durName: string);
begin
  new(adHead);
  new(dahead);
  new(regd);

  Aguardando_DAs:=false;

  opt1:=3;
  FRF_Dur_Fname:=durName;
  if Carregar_durabilidade then
  begin
    Preparar_Janela;
    ShowModal;

    gravar_Arq_durabilidade(3,durName,regd);

  end;

  dispose(regd);         regd:=nil;
  dispose(adHead);       adHead:=nil;
  dispose(daHead);       daHead:=nil;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Parar_DA_Rampa;

begin
  if not Aguardando_DAs then
  begin
    PanelRampa.Visible:=true;
    Aguardando_DAs:=true;
    SnapDA_Rampa_Zero;    // Executar Rampa para Zero

    Teste_Terminado:=true;       // como o tamanho é maior que zero, vai ler USB até esvaziar
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Timer1Timer(Sender: TObject);
var s0,s1:string;
    i1,auxi:integer;
    r1:single;
    iCrono:integer;
    bool1,Terminei:boolean;
    tol0:integer_arr128;

    val1:integer_arr16;

begin
  if EmTimer then exit;
  EmTimer:=true;

(*  if Encerrar_Janela then
  begin

  end
  else
  begin

  end;    *)

  if Aguardando_DAs then
  begin
    if SnapDA_Estavel then
    begin
      PanelRampa.Visible:=false;
      SnapDA_Encerrar_Thread;
      ModalResult:=Mod_Result;
      Terminar_Teste;
      USB_Terminar;
      Timer1.enabled:=false;
    end;
  end
  else
  begin
    Terminei := Teste_Encerrado();
    if Terminei then
    begin
      Terminar_Teste;
      case opt1 of
        0:Mod_Result:=MrOk;    // executar teste
        1:begin                 // levantar FRF
            inc (ican);
            if (ican>DAHead^.nc) then Mod_Result:=MrOk
            else
            begin
              if not Preparar_Arquivos then Mod_Result:=MrCancel
              else
              begin
                str(ican:2,s1);     TiraEspacos(s1);
                LbRepete.Caption:= 'Levantamento do Canal '+s1;
                s1:=AD_fname;       Limitar_descricao(70,s1);      LbRSP.Caption:='. '+s1;

                if Iniciar_Teste() then Terminei:=false
                else
                begin
                  mensagemErro.executar(2502,'Erro Programando a Plca AQPC7.','Favor Verificar sua instalação!!');
                  Mod_Result:=MrCancel;
                end;
              end;
            end;
          end;
        2:begin            // loop RPC
            ModalResult:=MrOk; // teste

          end;
        3:begin            // playback
            Terminei:=false;
            with regd^.Bloco[regd^.iBlocos] do
            begin
              if (iPassos<tPassos) then inc(iPassos)
              else
              begin
                if (regd^.Global_Count<regd^.Global_Total) then inc(regd^.Global_Count)
                else Terminei:=true;
                if not Terminei then iPassos:=1;
              end;
              if not Terminei then Passo[iPassos].pRepeat:=1;
            end;

            if Terminei then Mod_Result:=MrOk
            else
            begin
              Terminei := not Preparar_Arquivos;
              if Terminei then Mod_Result:=MrCancel
              else
              begin
                Atualizar_Campos_durab;

                Terminei := not Iniciar_Teste();
                if Terminei then
                begin
                  mensagemErro.executar(2502,'Erro Programando a Plca AQPC7.','Favor Verificar sua instalação!!');
                  Mod_Result:=MrCancel;
                end;
              end;
            end;
          end;
      end;
    end;

    if not Terminei then
    begin
      if Com_AD then
      begin
        auxi:= Pontos_Recebidos div adHead^.nc;
        r1:= auxi*adHead^.dt;        // tempo de teste
        if ((r1-lTempo)>0.1)  then
        begin
          lTempo:=r1;
          if (totpt>0) then r1:= (auxi mod totpt)*adHead^.dt;// posso ter repeticoes
          str(r1:10:3,s1);
          LbDurac.Caption := s1+' seg';
        end;

        if (totpt>0) then   // só coloco o crono se tenho DA e AD com tamanho conhecido
        begin
          iCrono:=  ((auxi mod totpt)*100) div totpt;
          if (iCrono<>lCrono)  then
          begin
            lCrono:=icrono;
            if Teste_Terminado then lCrono:=100;
            str(lCrono:3,s1); LbPerc.Caption:=s1+' %';
            Prog1.Position:=lCrono;
          end;

          case opt1 of
            0,3:begin
                  i1:= (auxi div totpt) + irep;
                  if i1>lrep then
                  begin
                    lrep:=i1;
                    if (opt1=3) then  with regd^.Bloco[regd^.iBlocos] do Passo[iPassos].pRepeat:=lrep;

                    str(lrep:4,s0);  TiraEspacos(s0);
                    str(trep:4,s1);  TiraEspacos(s1);
                    LbRepete.Caption:='Repetição '+s0+' de '+s1;
                  end;
                end;
          end;

        end
        else
        begin
        // Só DA - Colocar o crono

        end;
      end;


      if daHead^.nc>0 then
      begin
        str( trunc(Pontos_Enviados/daHead^.nc):8,s1);          lb_ptDA.caption:=s1;
        str( DA_Buff_USB:4,s1);                                 lb_DA_Buff_USB.Caption:=s1;
        str( DA_Buff_file:4,s1);                                lb_DA_Buff_file.Caption:=s1;
        str( DA_Buff_Lido:4,s1);                                lb_DA_Buff_Lido.Caption:=s1;
      end;

      if adHead^.nc>0 then
      begin
        str( trunc(Pontos_Recebidos/adHead^.nc):8,s1);     lb_ptAD.caption:=s1;
        str( AD_Buff_USB:6,s1);                                   lb_AD_Buff_USB.Caption:=s1;
        str( AD_Buff_file:6,s1);                                  lb_AD_Buff_file.Caption:=s1;
        str( AD_pos_Buff:6,s1);                                   lb_AD_pos_Buff.Caption:=s1;
      end;

      SnapAD_Teste(val1);
      Atualizar_Digitais(val1);

    end
    else
    begin
      Parar_DA_Rampa;
      Aguardando_DAs:=true;
    end;
  end;
  EmTimer:=false;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.executar_teste(n1:byte; ComAD, ComDA:boolean; DAfname,FRFfname:string; nrep,npt:integer);
var  s1:string;
     m1,m2:integer;
begin

  new(adHead);
  new(dahead);

  lrep:=1;
  trep:=nrep;
  totpt:=npt;

  opt1:=n1;
  DA_Fname:=DAfname;
  FRF_Dur_Fname:=FRFfname;

  Com_DA:=ComDA;
  Com_AD:=ComAD; // true;
  Com_DES:=false;

  Aguardando_DAs:=false;

  if Preparar_Header_arquivos then
  begin
    Preparar_Janela;

    showModal;
    if RPCJanelaRMS.Visible then RPCJanelaRMS.Close;

    Liberar_Variaveis_grafico;


    if (ModalResult=MrOk) and (opt1=1) then
    begin
      AD_Fname:=conf_system^.fName;
      if conf_system^.dirTeste<>'' then AD_Fname:=conf_system^.dirTeste+'\'+AD_Fname;

      RPCCalculo.Calcular_transf_function (0,DA_Fname,AD_Fname,FRF_Dur_Fname);
    end;

  end;

  dispose(adHead);        adHead:=nil;
  dispose(daHead);        daHead:=nil;
end;


//******************************************************************************
procedure TRPCJanelaDisplay.Preparar_Grafico;
begin
//  Preparar_display_Grafico(0,0,0,PanelGrf.width-5,PanelGrf.height,true,ImageGrf);
end;

//******************************************************************************
procedure TRPCJanelaDisplay.FormResize(Sender: TObject);
begin
  Preparar_Grafico;
end;

procedure TRPCJanelaDisplay.Label14Click(Sender: TObject);
begin

end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnVerificaClick(Sender: TObject);
begin
  RPCJanelaVerifica.executar;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnRMSClick(Sender: TObject);
var n1,nc1,i1,i2:integer;
    vet1:arr_RMS_Type;
begin
  fillchar(vet1,sizeof(vet1),0);
  n1:=15;
  nc1:=16;

  for i1:=1 to nc1 do
    for i2:=1 to n1 do
      vet1[i2,i1]:=i1;

  RPCJanelaRMS.executar(n1,nc1,vet1);
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnEncerrarClick(Sender: TObject);
begin
  Parar_DA_Rampa;
  Mod_Result:=MrCancel;
  Timer1.enabled:=true;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnGraficoClick(Sender: TObject);
begin
  if FRFConfigurarGraficos.executar(0) then
  begin
    Preparar_Grafico;
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnIniciarClick(Sender: TObject);
var s1:string;
begin
  if not Iniciar_Teste() then mensagemErro.executar(1100,'Erro na programação do Hardware:',' ')
  else
  begin
    Timer1.Enabled:=true;
    case opt1 of
      0:begin
          str(trep:4,s1);     TiraEspacos(s1);
          LbRepete.Caption:='Repetição 1 de '+s1;
        end;
        1:LbRepete.Visible :=true;
    end;
    Label2.visible:=true;
    Prog1.visible:=(totPt>0);
    BtnEncerrar.Caption:='Terminar';

  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Botao_Sobrepor;
begin
  with conf_system^.FRF_grafico do
  begin
    if sobrep then BtnSobrep.Caption:='Separar' else BtnSobrep.Caption:='Sobrep';
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnSobrepClick(Sender: TObject);
begin
  Preparar_Sobrepor;
  Atualizar_Botao_Sobrepor;
//  Preparar_display_Grafico(0,0,0,PanelGrf.width-5,PanelGrf.height,true,ImageGrf);
end;





{ Thread_Gestao_teste }

procedure Thread_Gestao_teste.Execute;
var terminei:boolean;

begin
  inherited;

(*

  while not (Terminated) do
  begin

    if Aguardando_DAs then
    begin
      begin

        PanelRampa.Visible:=false;
        Terminar_Teste();
        DA_Encerrar;
        ModalResult:=Mod_Result;
        Timer1.enabled:=false;
      end;
    end
    else
    begin
      Terminei := Teste_Encerrado();
      if Terminei then
      begin
        case opt1 of
          0:ModalResult:=MrOk;    // executar teste
          1:begin                 // levantar FRF
              inc (ican);
              if (ican>DAHead^.nc) then Mod_Result:=MrOk
              else
              begin
                if not Preparar_Arquivos then Mod_Result:=MrCancel
                else
                begin
                  str(ican:2,s1);     TiraEspacos(s1);
                  LbRepete.Caption:= 'Levantamento do Canal '+s1;
                  s1:=AD_fname;       Limitar_descricao(70,s1);      LbRSP.Caption:='. '+s1;

                  if Iniciar_Teste() then Terminei:=false
                  else
                  begin
                    mensagemErro.executar(2502,'Erro Programando a Plca AQPC7.','Favor Verificar sua instalação!!');
                    Mod_Result:=MrCancel;
                  end;
                end;
              end;
            end;
          2:begin            // loop RPC
              ModalResult:=MrOk; // teste

            end;
          3:begin            // playback
              Terminei:=false;
              with regd^.Bloco[regd^.iBlocos] do
              begin
                if (iPassos<tPassos) then inc(iPassos)
                else
                begin
                  if (regd^.Global_Count<regd^.Global_Total) then inc(regd^.Global_Count)
                  else Terminei:=true;
                  if not Terminei then iPassos:=1;
                end;
                if not Terminei then Passo[iPassos].pRepeat:=1;
              end;

              if Terminei then Mod_Result:=MrOk
              else
              begin
                Terminei := not Preparar_Arquivos;
                if Terminei then Mod_Result:=MrCancel
                else
                begin
                  Atualizar_Campos_durab;

                  Terminei := not Iniciar_Teste();
                  if Terminei then
                  begin
                    mensagemErro.executar(2502,'Erro Programando a Plca AQPC7.','Favor Verificar sua instalação!!');
                    Mod_Result:=MrCancel;
                  end;
                end;
              end;
            end;
        end;
      end;
    end;

    sleep(10); // atualizao os DAs a 100 Hz
  end;    *)

end;

end.


