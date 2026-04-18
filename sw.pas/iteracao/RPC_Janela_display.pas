unit RPC_Janela_display;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, structure, Grids, RPC_Janela_RMS;

type
  TRPCJanelaDisplay = class(TForm)
    PanelGrf: TPanel;
    BtnRMS: TBitBtn;
    BtnIniciar: TBitBtn;
    PanelMsg: TPanel;
    BtnContinuar: TBitBtn;
    BtnEncerrar: TBitBtn;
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
    PanelAviso: TPanel;
    LabelRed1: TLabel;
    LabelRed2: TLabel;
    TabRPC: TPageControl;
    TabERR: TTabSheet;
    TabDrive: TTabSheet;
    TabSheet3: TTabSheet;
    PanelRMS: TPanel;
    Label11: TLabel;
    lb_PtDA: TLabel;
    Label14: TLabel;
    lb_DA_USB: TLabel;
    Label15: TLabel;
    lb_DA_File: TLabel;
    Label17: TLabel;
    lb_DA_Lido: TLabel;
    lb_PtAD: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    lb_AD_Pos: TLabel;
    lb_AD_file: TLabel;
    lb_AD_USB: TLabel;
    Label6: TLabel;
    lb_ptDES: TLabel;
    Label10: TLabel;
    lb_DES_USB: TLabel;
    Label19: TLabel;
    lb_DES_file: TLabel;
    Label21: TLabel;
    lb_DES_lido: TLabel;
    Label7: TLabel;
    Label18: TLabel;
    Lb_AD_Buff: TLabel;
    lb_DES_Pos: TLabel;
    Label23: TLabel;
    lb_Des_AD_Pos: TLabel;
    Panel3: TPanel;
    TabelaErro: TStringGrid;
    Panel9: TPanel;
    TabelaDrive: TStringGrid;
    TabRealim: TTabSheet;
    Panel24: TPanel;
    TabelaRealim: TStringGrid;
    Panel25: TPanel;
    Panel26: TPanel;
    Panel27: TPanel;
    Panel28: TPanel;
    Panel29: TPanel;
    Panel30: TPanel;
    PanelEquiv: TPanel;
    Lb_DescEq: TLabel;
    Lb_ValEq: TLabel;
    CheckPausa: TCheckBox;
    BtnAtualizaItera: TButton;

    procedure BtnRMSClick(Sender: TObject);
    procedure BtnGraficoClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BtnSobrepClick(Sender: TObject);
    procedure BtnIniciarClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnEncerrarClick(Sender: TObject);
    procedure BtnContinuarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CheckPausaClick(Sender: TObject);
    procedure BtnAtualizaIteraClick(Sender: TObject);
    procedure TabelaRealimKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaRealimSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
  private
    DA_Fname:string;
    AD_Fname:string;
    DES_Fname:string;
    FRF_DUR_Fname:string;

    Com_DA:boolean;
    Com_AD:boolean;
    Com_DES:boolean;
    Tipo_Teste:byte;  // 0 - Teste com Ad/AD 1 Levantamento da função de transferência; 2 - Iteração; 3 - Durabilidade

    totpt:integer;
    irep, lrep, trep:integer;
    ican:integer;
    lCrono:integer;
    lTempo:single;

    TesteRodando:boolean;
    adHead:ptr_file_head;
    daHead:ptr_file_head;

    regd:ptr_durab_reg;

    EmTimer:boolean;
    wait_DA:integer;
    Abortar_Teste:boolean;

    Aguardando_Acao_Itera:integer;

    Itera_Ini:integer;    // Iteração inicial
    Itera_RMS_ERR,
    Itera_RMS_COR: arr_RMS_type; // Valores RMS calculados

    Itera_Prv_Realim: array[1..MAX_CANAIS_DA] of integer;
    Itera_Prv_LimRMS: array[1..MAX_CANAIS_DA] of single;




    procedure Atualizar_Botao_Sobrepor;
    procedure Preparar_Grafico;
    procedure Preparar_Digitais;
    procedure Atualizar_Digitais(val1:integer_arr16);

    procedure Parar_DA_Rampa;

    function  Preparar_Arquivos(echo1:boolean):boolean;
    function  Preparar_header_arquivos:boolean;
    procedure Atualizar_Campos_durab;
    procedure Atualizar_Equiv;
    function  Atualizar_RMS_Erro(first:boolean):boolean;
    function  Atualizar_RMS_Drive:boolean;
    procedure Preparar_Janela;
    function  Carregar_durabilidade:boolean;

    procedure Atualizar_Tabelas_Itera;
    procedure Atualizar_Trace;
    procedure Atualizar_Crono;
    function  Preparar_Prox_Playback:boolean;

    procedure Acerta_Valores_Tabela;
    procedure salvar_RMS_Iteracao_TXT(fname:string; it1:integer);
    procedure salvar_RMS_Durabilidade_TXT;

  public
    procedure executar_teste(n1:byte; ComAD, ComDA:boolean; DAfname,FRFfname:string; nrep,npt:integer);
    procedure executar_iteracao;
    procedure executar_durabilidade(durName:string);
  end;

var
  RPCJanelaDisplay: TRPCJanelaDisplay;

implementation

uses RPC_Janela_Verifica,FRF_Configurar_Graficos, FRF_Grafico_rotinas,
  Rotinas_Uteis, Mensagem_erro, file_io, AQPC7_Basicas, AQPC7_USB, RPC_calculo,
  RPC_Preparar_Durabilidade, dialogos_uteis;

{$R *.DFM}

{ TRPCJanelaDisplay }



var
  Em_Teste:boolean;
  Encerrar_Janela:boolean;
  Mod_Result:TModalResult;
  Aguardando_DAs:boolean;
  Erro_Banda:integer;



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
procedure TRPCJanelaDisplay.Salvar_RMS_Durabilidade_TXT;                // ATENCAO - SO vale quando
var txt1:textfile;
    i1, ior,tip1:integer;
    tm1:TDateTime;
    year,month,day,hr1,mn1,sc1,dc1:word;
    fname,nm1:string;

    fl1:file;
    hd1:ptr_file_head;


begin
  fname:=ChangeFileExt(FRF_DUR_fname,'');
  AssignFile (txt1,fname+'_RMS.TXT');
  append(txt1);
  ior:=ioresult;
  if ior<>0 then
  begin
    rewrite(txt1);                                                           ior:=ioresult;
    if (ior=0) then writeln(txt1,'Arquivo Durabilidade:',FRF_Dur_Fname);     ior:=ioresult;
    if (ior=0) then writeln(txt1,'Canais do Arquivo: ', adHead^.nc:3);       ior:=ioresult;
    if (ior=0) then write(txt1,'        Data;      Hora;    Passo; Arq;  Rep;                        Arquivo Desejado; ');   ior:=ioresult;

    for i1:=1 to adHead^.nc do
    begin
      if (ior=0) then write(txt1,adHead^.desc_can[i1].mnemo,' [',adHead^.desc_can[i1].unid,'];   '); ior:=ioresult;
      if (ior<>0) then break;
    end;
    if (ior=0) then writeln(txt1);                                                                   ior := ioresult;
  end;

  if (ior=0) then // pode ter dado errado algo durante a criacao do cabecalho
  begin
    tm1:=Now;
    DecodeDate(tm1, Year, Month, Day);
    decodeTime(tm1,hr1,mn1,sc1,dc1);
    if (ior=0) then write(txt1,'  ',day:2,'/',Month:2,'/',Year:2,';  ',hr1:2,':',mn1:2,':',sc1:2,';   ');  ior := ioresult;

    with regd^.Bloco[regd^.iBlocos] do
    begin
      write(txt1,'  ',regd^.Global_Count,'/',regd^.Global_Total,'; ',iPassos,'/',tPassos,';  ',Passo[iPassos].pRepeat,'/',Passo[iPassos].pTotal,'; ');
    end;

    new(hd1);
    if Com_DES then
    begin
      nm1:=DES_fname;
      Limitar_descricao(30,nm1);
      write(txt1,nm1,';');
      if reset_file(fl1,DES_fname,true) then
      begin
        if ler_header(false,0,fl1,hd1,DES_fname,tip1) then
        begin
          for i1:=1 to hd1^.nc do
          begin
            write(txt1,'  ',hd1^.desc_can[i1].stat[5]:10:3,'; ');
          end;
        end;
        close_file(fl1);
      end;
      if (ior=0) then writeln(txt1);
      if (ior=0) then write(txt1,'            ;          ;         ;    ;     ;                        Arquivo Resposta; ');   ior:=ioresult;
    end;

    if reset_file(fl1,AD_fname,true) then
    begin
      if ler_header(false,0,fl1,hd1,AD_fname,tip1) then
      begin
        for i1:=1 to hd1^.nc do
        begin
          write(txt1,'  ',hd1^.desc_can[i1].stat[5]:10:3,'; ');
        end;
      end;
      close_file(fl1);
    end;
    if (ior=0) then writeln(txt1);
    dispose(hd1);
  end;

  closefile(txt1);
  ior:=ioresult;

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

  Label8.visible:=Com_DES;
  LbFRF.visible:=Com_DES;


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

    Atualizar_Equiv;
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Equiv;
var
   s1,s2:string;
   auxr:single;
   i1,i2:integer;
begin
  with regd^.Bloco[regd^.iBlocos] do
  begin

    auxr:=0;
    for i1:=1 to iPassos do
      auxr:=auxr+(Passo[i1].pRepeat-1)*Passo[i1].dur_file;

    auxr:=auxr + (regd^.Global_Count-1)*dur_bloco;

    str((auxr*regd^.equiv_k+regd^.equiv_ini):8:1,s1); TiraEspacos(s1);
    str(((dur_bloco*regd^.Global_Total*regd^.equiv_k)+regd^.equiv_ini):8:1,s2); TiraEspacos(s2);
    Lb_ValEq.Caption:= s1+' de '+s2;

  end;
end;


//******************************************************************************
procedure TRPCJanelaDisplay.salvar_RMS_Iteracao_TXT(fname: string; it1:integer);
var txt1:textfile;
    i1, ior:integer;
    tm1:TDateTime;
    year,month,day,hr1,mn1,sc1,dc1:word;
    s1,s2,s3:string;

begin
  fname:=ChangeFileExt(fname,'');
  AssignFile (txt1,fname+'_RMS.TXT');
  append(txt1);
  ior:=ioresult;
  if ior<>0 then
  begin
    rewrite(txt1);                                                           ior:=ioresult;
    if (ior=0) then writeln(txt1,'Arquivo Desejado:',DES_fname);             ior:=ioresult;
    if (ior=0) then writeln(txt1,'Canais do Arquivo: ', adHead^.nc:3);       ior:=ioresult;
    if (ior=0) then write(txt1,' Iteracao;          Data;        Hora;   '); ior:=ioresult;
    for i1:=1 to adHead^.nc do
    begin
      if (ior=0) then write(txt1,adHead^.desc_can[i1].mnemo,' [',adHead^.desc_can[i1].unid,'];   '); ior:=ioresult;
      if ior<>0 then break;
    end;
    if (ior=0) then writeln(txt1);                                                                ior := ioresult;
  end;

  if (ior=0) then // pode ter dado errado algo durante a criacao do cabecalho
  begin
    tm1:=Now;
    DecodeDate(tm1, Year, Month, Day);
    decodeTime(tm1,hr1,mn1,sc1,dc1);
    if (ior=0) then write(txt1,'       ',it1+Itera_Ini:2,';    ',day:2,'/',Month:2,'/',Year:2,';    ',hr1:2,':',mn1:2,':',sc1:2,';   ');  ior := ioresult;
    for i1:=1 to adHead^.nc do
    begin
      if (ior=0) then write(txt1,Itera_RMS_ERR[it1,i1]:10:3,';         ');                                          ior := ioresult;
      if (ior<>0) then break;
    end;
    if (ior=0) then writeln(txt1);

  end;
  closefile(txt1);
  ior:=ioresult;

end;

//******************************************************************************
function  TRPCJanelaDisplay.Atualizar_RMS_Erro(First:boolean):boolean;
var
  hd1:ptr_file_head;
  fl1:file;
  i0,i1, tp1,c1,i2,mx1, nc1:integer;
  s0,s1:string;
  bool1:boolean;

begin
  c1:= conf_system^.Itera_Atu-Itera_Ini;
  nc1:=0;

  if not first then
  begin
    new(hd1);
    s0:=ChangeFileExt(AD_fname,'.ERR');
    bool1:=reset_file(fl1,s0,true);
    if bool1 then
    begin
      bool1:=ler_header(true,0,fl1,hd1,s0,tp1);
      close_file(fl1);
    end;
    if bool1 then
    begin
      for i1:=1 to hd1^.nc do Itera_RMS_ERR[c1,i1]:=hd1^.desc_can[i1].stat[5];

      // vou colocar as estatisticasnum arquivo txt
      salvar_RMS_Iteracao_TXT(DES_fname,c1);

    end;
    nc1:=hd1^.nc;
    dispose(hd1);
  end
  else bool1:=true;;

  if bool1 then
  begin
    TabelaErro.ColCount:=4+c1;
    for i1:=1 to 3+c1 do TabelaErro.ColWidths[i1]:=69;

    if (c1<5) then TabelaErro.LeftCol:=3 else TabelaErro.LeftCol:=c1-4+3;

    for i0:=0 to c1 do
    begin
      str((Itera_Ini+i0):2,s1); if (Itera_Ini+i0)<10 then s1[1]:='0';

      TabelaErro.Cells[i0+3,0] := '  Iteração ' + s1;

      for i1:=1 to 8 do
      begin
        if (i1>nc1) or First then s1:='---------------------'
        else Str(Itera_RMS_ERR[i0,i1]:10:3,s1);
        TabelaErro.Cells[3+i0,i1]:=s1;
      end;
    end;

    if (not First) then
    begin
      if (c1>0) then  // Checar se o RMS do Erro está aumentando e retornar true ou false em função do retorno do usuario, se ocorreu
      begin
        for i1:=1 to hd1^.nc do
          if (Itera_RMS_ERR[c1,i1]>Itera_RMS_ERR[c1-1,i1]) then bool1:=false;

        if not bool1 then
          bool1:=Confirmar_acao('RMS do Erro está AUMENTANDO !!!','','Deseja Continuar o processo de Iteração?');
      end;

      if bool1 then
      begin
        i0:=0;
        for i1:=1 to hd1^.nc do
          if (Itera_RMS_ERR[c1,i1]<conf_system^.canais_DA[i1].LimRMS) then inc(i0);

        if (i0=hd1^.nc) then
          bool1:=Confirmar_acao('RMS de Todos os Canais ABAIXO do Estabelecido!!','','Deseja Continuar o processo de Iteração?');
      end;
    end;
  end;
  if RMS_Inicializado then RPCJanelaRMS.Atualizar_RMS(Itera_Ini, c1+1,conf_system^.nc_ad,Itera_RMS_ERR);
  Atualizar_RMS_Erro:=bool1;
end;


//******************************************************************************
function TRPCJanelaDisplay.Atualizar_RMS_Drive:boolean;
var
  hd1:ptr_file_head;
  fl1:file;
  i0,i1, tp1,c1,i2,mx1:integer;
  s0,s1:string;
  bool1:boolean;

begin
  c1:= conf_system^.Itera_Atu-Itera_Ini;

  s0:=changeFileExt(LastFileName[2],'');
  str(conf_system^.Itera_Atu:2,s1); if (conf_system^.Itera_Atu<10) then s1[1]:='0';
  SetLength(s0,length(s0)-3);
  s0:=s0+'_'+s1;
  s0:= changeFileExt(s0,'.DRI');

  new(hd1);

  bool1:=reset_file(fl1,s0,true);
  if bool1 then
  begin
    bool1:=ler_header(true,0,fl1,hd1,s0,tp1);
    if bool1 then
    begin
      for i1:=1 to hd1^.nc do Itera_RMS_COR[c1,i1]:=hd1^.desc_can[i1].stat[5];
    end;
    close_file(fl1);
  end;
  dispose(hd1);


  if bool1 then
  begin
    TabelaDrive.ColCount:= 4+c1;
    for i1:=1 to 3+c1 do TabelaDrive.ColWidths[i1]:=69;


    if (c1<5) then TabelaDrive.LeftCol:=3 else TabelaDrive.LeftCol:=c1;

    for i0:=0 to c1 do
    begin
      str((Itera_Ini+i0):2,s1); if (Itera_Ini+i0)<10 then s1[1]:='0';

      TabelaDrive.Cells[i0+3,0] := '  Iteração ' + s1;

      for i1:=1 to 8 do
      begin
        if (i1>hd1^.nc) then s1:='---------------------'
        else Str(Itera_RMS_COR[i0,i1]:10:3,s1);
        TabelaDrive.Cells[3+i0,i1]:=s1;
      end;
    end;
  end;
  Atualizar_RMS_Drive:=bool1;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Preparar_Janela;
var nm1,nm2,nm3,s1,s2:string;
    i1:integer;
    val1:integer_arr16;

begin
  Top:=50;
  left:=100;
  EmTimer:=false;
  Wait_DA:=0;
  Aguardando_Acao_Itera:=0;

  TabRPC.Visible:= true;// (Tipo_Teste=2);           // ##################################################################16/10/2012
  BtnRMS.Visible:= false;

  Label8.Visible:= (Tipo_Teste in [1,2]);
  LbFRF.visible:=  (Tipo_Teste in [1,2]);
  LbPasso.Visible := (Tipo_Teste=3);
  LbArquivo.Visible := (Tipo_Teste in [2,3]);
  LbRepete.Visible := (Tipo_Teste in [0,3]);

  LbFRF.caption:='';
  LbDurac.Caption:='';
  LbPerc.Caption:='';
  Prog1.Position:=0;
  Label2.visible:=false;
  Prog1.visible:=false;
  PanelEquiv.Visible := (Tipo_Teste=3);
  BtnIniciar.enabled :=true;
  BtnContinuar.visible:=false;


  fillchar(val1,sizeof(val1),0);
  Atualizar_Digitais(val1);

  if (Tipo_Teste=3) then // playback durabilidade
  begin
    Titulo.Caption:= 'Durabilidade';
    Lb_DescEq.Caption:= regd^.equiv_desc + ' equivalente ('+regd^.equiv_unid+')';
    Atualizar_Campos_durab;
  end
  else
  begin
    nm1:=DA_fname;
    nm2:=AD_fname;

    if conf_system^.dirTeste<>'' then FRF_Dur_Fname:=conf_system^.dirTeste+'\' + FRF_Dur_Fname;
    nm3:= FRF_Dur_Fname;

    case Tipo_Teste of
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
           nm3:='';
           Titulo.Caption:= 'Iteração';

           Itera_ini:=conf_system^.Itera_atu;
           str((conf_system^.Itera_Atu):2,s1);
           str(conf_system^.Itera_Max:2,s2);

           LbArquivo.Caption:='Executando iteração '+s1+' de '+s2+'.';
           LbRepete.Caption:='';

           TabelaErro.Cells[0,0]:='Can';
           TabelaErro.Cells[1,0]:='  Mnemonico';
           TabelaErro.Cells[2,0]:='    Unidade';

           TabelaDrive.Cells[0,0]:='Can';
           TabelaDrive.Cells[1,0]:='  Mnemonico';
           TabelaDrive.Cells[2,0]:='    Unidade';

           Atualizar_Tabelas_Itera;
           Atualizar_RMS_Erro(true);
           Atualizar_RMS_Drive;
           CheckPausa.Checked:= conf_system^.Pausa_Loop;

           FillChar(Itera_Prv_Realim, sizeof(Itera_Prv_Realim),0);
           FillChar(Itera_Prv_LimRMS, sizeof(Itera_Prv_LimRMS),0);

           for i1:=0 to 7 do
           begin
             if i1<conf_system^.nc_da then
             begin
               str((i1+1):3,s1);
               TabelaRealim.Cells[0,i1]:=s1;
               TabelaErro.Cells[0,i1+1]:=s1;
               TabelaDrive.Cells[0,i1+1]:=s1;

               TabelaRealim.Cells[1,i1]:=conf_system^.canais_DA[i1+1].mnemo;
               TabelaRealim.Cells[2,i1]:=conf_system^.canais_DA[i1+1].unid;

               Itera_Prv_Realim[i1+1]:=conf_system^.canais_DA[i1+1].PesoR;
               Itera_Prv_LimRMS[i1+1]:=conf_system^.canais_DA[i1+1].LimRMS;

               str(Itera_Prv_Realim[i1+1]:3,s1);          TabelaRealim.Cells[3,i1]:=s1;    TabelaRealim.Cells[5,i1]:=s1;
               str(Itera_Prv_LimRMS[i1+1]:10:3,s1);       TabelaRealim.Cells[4,i1]:=s1;    TabelaRealim.Cells[6,i1]:=s1;


               TabelaErro.Cells[1,i1+1]:=conf_system^.canais_AD[i1+1].canal.mnemo;
               TabelaErro.Cells[2,i1+1]:=conf_system^.canais_AD[i1+1].canal.unid;

               TabelaDrive.Cells[1,i1+1]:=conf_system^.canais_DA[i1+1].mnemo;
               TabelaDrive.Cells[2,i1+1]:=conf_system^.canais_DA[i1+1].unid;
             end
             else
             begin
               TabelaRealim.Cells[0,i1]:='------';
               TabelaRealim.Cells[1,i1]:='----------------------------------';
               TabelaRealim.Cells[2,i1]:='---------------------';
               TabelaRealim.Cells[3,i1]:='---------------------';
               TabelaRealim.Cells[4,i1]:='---------------------';
               TabelaRealim.Cells[5,i1]:='---------------';
               TabelaRealim.Cells[6,i1]:='---------------';

               TabelaErro.Cells[0,i1+1]:='------';
               TabelaErro.Cells[1,i1+1]:='---------------------';
               TabelaErro.Cells[2,i1+1]:='---------------------';

               TabelaDrive.Cells[0,i1+1]:='------';
               TabelaDrive.Cells[1,i1+1]:='---------------------';
               TabelaDrive.Cells[2,i1+1]:='---------------------';
             end;
           end;
        end;
    end;

    Limitar_descricao(70,nm1);  LbDRI.Caption:='. '+nm1;
    Limitar_descricao(70,nm2);  LbRSP.Caption:='. '+nm2;
    Limitar_descricao(70,nm3);  LbFRF.Caption:='. '+nm3;
  end;
  Preparar_Grafico;
  Preparar_Digitais;

end;

//******************************************************************************
function TRPCJanelaDisplay.Preparar_Arquivos(echo1:boolean): boolean;
var i0:integer;
    fl1,fl2:file;
    bool1:boolean;
    tol0,T_acao:integer;
    s1,s2:string;
begin
  bool1:=true;
  tol0:=0;
  lCrono:=-1;
  lTempo:=-1;

  AD_Fname:=conf_system^.fName;
  if conf_system^.dirTeste<>'' then AD_Fname:=conf_system^.dirTeste+'\'+AD_Fname;

  irep:=1;
  case Tipo_Teste of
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
          DES_Fname:=LastFileName[5];
          FRF_Dur_fname:=LastFileName[4];

          trep:=1;
        end;
      end;
    3:begin
        with regd^.Bloco[regd^.iBlocos] do
        begin
          DA_Fname:=Passo[iPassos].drv_name;
          DES_Fname:= Passo[iPassos].des_name;

          irep:=Passo[iPassos].pRepeat;
          trep:=Passo[iPassos].pTotal;
          tol0:=Passo[iPassos].toler;
          t_acao:=Passo[iPassos].acao;

          adHead^.freq_amo:= Passo[iPassos].drv_freq;

          AD_Fname:= 'Resp_Dur';

          bool1:=(irep<=trep) and (regd^.Global_Count<=regd^.Global_Total);  // como já verifiquei o arquivo, esta condição indica teste terminado
          if (not bool1) and echo1 then  mensagemErro.executar(2500,'Arquivo de Durabilidade Selecionado Já Terminou.','Favor Verificar!!');
        end;

      end;
  end;

  if (bool1) then
  begin
    lrep:=irep;          // guardo o valor indicando a repetição inicial
    AD_Fname:=AD_fname+'.RSP';
    if rewrite_file(fl1,AD_fname,false) then
    begin
      if Com_DA then
      begin
        if reset_file(fl2,DA_fname,true) then
        begin
          bool1 := Ler_header(true,1,fl2, daHead,DA_fname,i0);
          close_file(fl2);

          if (Tipo_Teste in [2,3]) then totpt:=daHead^.np;
          adHead^.tipo_arqu:=daHead^.tipo_arqu;                 // acerto o tipo de arquivo para calculo do Auto Espectro desprezar as frames com PDS alterados na geração

        end;
      end
      else totpt:=round(conf_system^.dur_teste*conf_system^.freq_amost);

      if bool1 then bool1 := escrever_header  (fl1,adHead,AD_fName,true);

      close_file(fl1);               //por segurança mantenho o arquivo sempre fechado para não perder os dados
      if not bool1 then erase_file(AD_fname);
    end;

    if bool1 then
    begin
      adHead^.np:= totpt * adHead^.nc * (trep-irep+1); // coloco no numero de pontos para passar para o teste programado.
      bool1:= Preparar_Teste_AQPC7(Com_AD, Com_DA, Com_DES, ican, irep, trep, AD_fname, DA_fname, DES_Fname, adHead, tol0,t_acao);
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
  for i1:=1 to MAX_CANAIS_AD_RPC do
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

    adHead^.pt_frame:=conf_system^.npt_frame;
    adHead^.nc:=i0;
    adHead^.freq_amo:=conf_system^.freq_amost;
    adHead^.dt:=1/adHead^.freq_amo;
    adHead^.df:=adHead^.freq_amo/pt_calc_freq[adHead^.pt_frame];

    if (Tipo_Teste=1) then ican:=1 else ican:=0;

    preparar_header_arquivos:=Preparar_Arquivos(true);
  end;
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

  Tipo_Teste:=n1;
  DA_Fname:=DAfname;
  FRF_Dur_Fname:=FRFfname;

  Com_DA:=ComDA;
  Com_AD:=ComAD; // true;
  Com_DES:=false;

  Aguardando_DAs:=false;
  Erro_Banda:=0;

  if Preparar_Header_arquivos then
  begin
    Preparar_Janela;

    showModal;

    if (ModalResult=MrOk) and (Tipo_Teste=1) then
    begin
      AD_Fname:=conf_system^.fName;
      if conf_system^.dirTeste<>'' then AD_Fname:=conf_system^.dirTeste+'\'+AD_Fname;
      RPCCalculo.Calcular_transf_function (0,DA_Fname,AD_Fname,FRF_Dur_Fname);
    end;

  end;
  Timer1.Enabled:=false;

  dispose(adHead);        adHead:=nil;
  dispose(daHead);        daHead:=nil;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.executar_iteracao;
begin
  new(adHead);
  new(dahead);
  new(regd);

  Tipo_Teste:=2;
  Aguardando_DAs:=false;
  Erro_Banda:=0;

  COM_AD:=true;
  Com_DA:=true;
  Com_DES:=false; // não vou fazer checagem dos pontos durante o teste

  fillchar(Itera_RMS_ERR,sizeof(Itera_RMS_ERR),0);
  fillchar(Itera_RMS_COR,sizeof(Itera_RMS_COR),0);

  if Preparar_Header_arquivos then
  begin
    Preparar_Janela;

    ShowModal;
  end;
  Timer1.Enabled:=false;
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
procedure TRPCJanelaDisplay.executar_durabilidade(durName: string);
begin
  new(adHead);
  new(dahead);
  new(regd);

  Aguardando_DAs:=false;
  Erro_Banda:=0;

  Tipo_Teste:=3;
  FRF_Dur_Fname:=durName;
  if Carregar_durabilidade then
  begin
    Preparar_Janela;
    ShowModal;

    gravar_Arq_durabilidade(3,durName,regd);

  end;
  Timer1.Enabled:=false;
  dispose(regd);         regd:=nil;
  dispose(adHead);       adHead:=nil;
  dispose(daHead);       daHead:=nil;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Parar_DA_Rampa;

begin
  if not Aguardando_DAs then
  begin
    LabelRed1.Caption:='Por Favor, Aguarde !!';
    LabelRed2.Caption:='Rampeando DA´s para Zero.';
    PanelAviso.Visible:=true;
    Aguardando_DAs:=true;
    SnapDA_Rampa_Zero;    // Executar Rampa para Zero

    Teste_Terminado:=true;       // como o tamanho é maior que zero, vai ler USB até esvaziar
  end;
end;



//******************************************************************************

procedure TRPCJanelaDisplay.Timer1Timer(Sender: TObject);
var s0,s1:string;
    i1:integer;
    bool1,Terminei:boolean;
    tol0:integer_arr128;

    val1:integer_arr16;
    PesoCan:word_arr16;

begin
  if EmTimer then exit;
  EmTimer:=true;
  Terminei:=false;

  if Aguardando_DAs then   // encerrei a janela e estou fazendo rampeamento para zero
  begin
    if SnapDA_Estavel or (wait_DA>100) then // espero a rampa por, no máximo, 10 segundos
    begin
      PanelAviso.Visible:=false;
      SnapDA_Encerrar_Thread;
      Timer1.enabled:=false;   // já setei

      // Vou dar mensagem de Erro se abortei por erro na banda
      if (Tipo_Teste=3) and (Erro_Banda>0) then
      begin
        if Erro_Banda>100 then
        begin
          str((Erro_Banda-100):3,s1);
          mensagemErro.executar(3000+Erro_Banda,'Comparação com Arquivo Desejado!','Banda de Controle do Canal '+s1+ ' não respeitada.');
        end
        else mensagemErro.executar(3000+Erro_Banda,'Erro Acessando Arquivos de Teste.','Favor Verificar!!');
        Mod_Result:=MrCancel;
      end;
      Terminar_Teste;
      USB_Terminar;
      ModalResult:=Mod_Result;
    end
    else inc(wait_DA);
  end
  else
  begin
    if (Aguardando_acao_Itera=0) then // sempre inicializado como zero- Na iteração pode mudar
    begin
      Terminei := Teste_Encerrado();
      if Terminei then
      begin
        Terminar_Teste;
        case Tipo_Teste of
          0:Mod_Result:=MrOk;    // executar teste
          1:begin                 // levantar FRF
              inc (ican);
              if (ican>DAHead^.nc) then Mod_Result:=MrOk
              else
              begin
                if not Preparar_Arquivos(false) then Mod_Result:=MrCancel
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
          2:begin                                       // loop RPC
              with conf_system^ do
              begin
                bool1:=true;
                Aguardando_Acao_Itera:=2;               // default sem pausa
                if Filtrar_RSP then                    // filtro da resposta
                begin
                  for i1:=1 to 16 do PesoCan[i1]:=100;
                  s0:=ChangeFileExt(AD_fname,'');
                  s0:=s0+'_nf.RSP';
                  erase_file(s0);
                  bool1:=rename_file(AD_fname,s0);
                  if bool1 then bool1:=RPCCalculo.Calcular_Convolucao(0,s0, LastFileName[6],AD_fname,PesoCan, adHead^.descricao);
                end;

                if bool1 then bool1 := RPCCalculo.Calcular_Erro_Drive(0, 0, DES_Fname, AD_fname);   // calculo do erro - Desejado - rsp

                bool1:= Atualizar_RMS_Erro(false);      // checar o RMS do erro e colocar na tabela

                if bool1 and (Itera_Atu<Itera_Max) then // se desejo fazer pause antes da ultima iteração
                  if conf_system^.Pausa_Loop then Aguardando_Acao_Itera:=1;

                Terminei:= not bool1;
                if (Terminei) then Mod_Result:=MrCancel;

                BtnContinuar.Visible:=(Aguardando_Acao_Itera=1);
                LabelRed1.Caption:='Por Favor, Aguarde !!';
                LabelRed2.Caption:='Sistema em Pausa!! Aguardando Confirmação para Continuar.';
                PanelAviso.visible:=(Aguardando_Acao_Itera=1);
                BtnRMS.Visible:=true;


              end;
            end;
          3:Terminei:=Preparar_Prox_Playback;
        end;
      end;
    end;

    if (Tipo_Teste=2) and (not (Terminei)) then
    begin
      if (Aguardando_Acao_Itera=2) then
      begin

        bool1:=false;
        Mod_Result:=MrCancel;

        for i1:=1 to 16 do PesoCan[i1]:=conf_system^.canais_DA[i1].PesoR;
        s0:=ChangeFileExt(AD_fname,'.ERR');
        s1:=ChangeFileExt(AD_fname,'.COR');   erase_file(s1);

        if RPCCalculo.Calcular_Convolucao(1,s0, LastFileName[4],s1,PesoCan, DAHead^.descricao) then // calculo a correcao a partir do erro
        begin
          with conf_system^ do
          begin
            if (Itera_Atu>=Itera_Max) then Mod_Result:=MrOK
            else
            begin
              inc(Itera_Atu);
              s1:=ChangeFileExt(AD_fname,'.COR');
              if RPCCalculo.Calcular_Erro_Drive(1, Itera_Atu,LastFileName[2],s1) then    // Somando o COR no DRI do loop anterior
              begin
                if Atualizar_RMS_Drive then
                begin
                  if Preparar_Arquivos(false) then
                  begin
                    str(Itera_Atu:2,s0);
                    str(Itera_Max:2,s1);

                    LbArquivo.Caption:='Executando iteração '+s0+' de '+s1+'.';
                    LbRepete.Caption:='';
                    s1:=DA_fname;       Limitar_descricao(70,s1);      LbDRI.Caption:='. '+s1;
                    s1:=AD_fname;       Limitar_descricao(70,s1);      LbRSP.Caption:='. '+s1;

                    bool1:= Iniciar_Teste();
                    if not bool1 then  mensagemErro.executar(2502,'Erro Programando a Placa AQPC7.','Favor Verificar sua instalação!!');
                  end;
                end;
              end;
            end;
          end;
        end;

        Terminei:= (not bool1);
        if (not Terminei) then Aguardando_acao_Itera:=0;
        PanelAviso.visible:=false;

      end;
    end
    else
    begin
      if (Tipo_Teste=3) and (Erro_Banda=0) and (not Terminei) then  // checagem das bandas no playback
      begin
        Erro_Banda:=Status_Teste;
        Terminei:=(Erro_Banda>0);
      end;
    end;

    if not Terminei then
    begin
      if (Aguardando_acao_Itera=0) then
      begin
        Atualizar_Crono;
        Atualizar_Trace;
        SnapAD_Teste(val1);
        Atualizar_Digitais(val1);
      end;
    end
    else
    begin
      Parar_DA_Rampa;
      Aguardando_DAs:=true;
      Wait_DA:=0;
    end;
  end;
  EmTimer:=false;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Preparar_Grafico;
begin
//  Preparar_display_Grafico(0,0,0,PanelGrf.width-5,PanelGrf.height,true,ImageGrf);
end;

//******************************************************************************
procedure TRPCJanelaDisplay.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if RMS_Inicializado then RPCJanelaRMS.Fechar;
end;

procedure TRPCJanelaDisplay.FormResize(Sender: TObject);
begin
  Preparar_Grafico;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnRMSClick(Sender: TObject);
var
  c1:integer;
begin
  c1:= conf_system^.Itera_Atu-Itera_Ini;
  RPCJanelaRMS.executar(Itera_Ini, c1+1,conf_system^.nc_ad,Itera_RMS_ERR);
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnContinuarClick(Sender: TObject);
begin
  Aguardando_Acao_Itera:=2;
  BtnContinuar.Visible:=false;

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
    case Tipo_Teste of
      0:begin
          str(trep:4,s1);     TiraEspacos(s1);
          LbRepete.Caption:='Repetição 1 de '+s1;
        end;
        1:LbRepete.Visible :=true;
    end;
    Label2.visible:=true;
    Prog1.visible:=(totPt>0);
    BtnEncerrar.Caption:='Abortar';
    LabelRed1.Caption:='Por Favor, Aguarde !!';
    LabelRed2.Caption:='';
    BtnIniciar.Enabled:=false;
    PanelAviso.visible:=false;

  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Botao_Sobrepor;
begin
  with conf_system^.FRF_grafico do
  begin
//    if sobrep then BtnSobrep.Caption:='Separar' else BtnSobrep.Caption:='Sobrep';
  end;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.BtnSobrepClick(Sender: TObject);
begin
  Preparar_Sobrepor;
  Atualizar_Botao_Sobrepor;
//  Preparar_display_Grafico(0,0,0,PanelGrf.width-5,PanelGrf.height,true,ImageGrf);
end;

//******************************************************************************
procedure TRPCJanelaDisplay.CheckPausaClick(Sender: TObject);
begin
  conf_system^.Pausa_Loop := CheckPausa.Checked;
end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Tabelas_Itera;
var s1,s2:string;
    i1,i2,n1:integer;

begin
  str(conf_system^.Itera_Atu:2,s1);
  str(conf_system^.Itera_Max:2,s2);

  LabelRed1.Caption:='Pausa no Passo '+s1+' de '+s2;
  LabelRed2.Caption:='Aguardando Confirmação para inicio do Teste.';
  PanelAviso.Visible:=true;

  for i1:=0 to 7 do
  begin
    if i1<conf_system^.nc_da then
    begin
      str(conf_system^.canais_DA[i1+1].PesoR:3,s1);        TabelaRealim.Cells[5,i1]:=s1;
      str(conf_system^.canais_DA[i1+1].LimRMS:10:3,s1);    TabelaRealim.Cells[6,i1]:=s1;
    end
    else
    begin
      TabelaRealim.Cells[5,i1]:='---------------';
      TabelaRealim.Cells[6,i1]:='---------------';
    end;
  end;

end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Trace;
var s1:string;
begin

  if daHead^.nc>0 then
  begin
    str( trunc(Pontos_Enviados/daHead^.nc):8,s1);       lb_ptDA.caption:=s1;
    str( DA_Buff_USB:4,s1);                             lb_DA_USB.Caption:=s1;
    str( DA_Buff_file:4,s1);                            lb_DA_file.Caption:=s1;
    str( DA_Buff_Lido:4,s1);                            lb_DA_Lido.Caption:=s1;
  end;

  if adHead^.nc>0 then
  begin
    str( trunc(Pontos_Recebidos/adHead^.nc):8,s1);      lb_ptAD.caption:=s1;
    str( AD_Buff_USB:6,s1);                             lb_AD_USB.Caption:=s1;
    str( AD_Buff_file:6,s1);                            lb_AD_file.Caption:=s1;
    str( AD_pos_Buff:6,s1);                             lb_AD_pos.Caption:=s1;
  end;

  if (DES_Ativado) then
  begin
    str( DES_comparados:8,s1);                          lb_ptDES.caption:=s1;
    str( DES_Buff_USB:4,s1);                            lb_DES_USB.Caption:=s1;
    str( DES_Buff_file:4,s1);                           lb_DES_file.Caption:=s1;
    str( DES_Buff_Lido:4,s1);                           lb_DES_lido.Caption:=s1;

    str( DES_AD_Buff:4,s1);                             lb_AD_Buff.Caption:=s1;
    str( DES_pos_Buff:4,s1);                            lb_DES_pos.Caption:=s1;
    str( DES_AD_pos:4,s1);                              lb_DES_AD_Pos.Caption:=s1;
  end;

end;

//******************************************************************************
procedure TRPCJanelaDisplay.Atualizar_Crono;
var
  i1,auxi:integer;
  r1:single;
  iCrono:integer;
  s0,s1:string;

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
      s1:=s1+' seg';
      if (Tipo_Teste=3) then
      begin
        str((r1*regd^.equiv_k):8:2,s0); TiraEspacos(s0);
        s1:=s1+' ('+s0+' '+regd^.equiv_unid+')';
      end;
      LbDurac.Caption := s1;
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

      case Tipo_Teste of
        0,3:begin
              i1:= (auxi div totpt) + irep;
              if i1>lrep then
              begin
                lrep:=i1;
                if (Tipo_Teste=3) then
                begin
                  with regd^.Bloco[regd^.iBlocos] do Passo[iPassos].pRepeat:=lrep;
                  Atualizar_Equiv;
                end;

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
end;

//******************************************************************************
function TRPCJanelaDisplay.Preparar_Prox_Playback:boolean;
var terminei:boolean;
begin
  Terminei:=false;
  Salvar_RMS_Durabilidade_TXT;

  with regd^.Bloco[regd^.iBlocos] do
  begin
    if (iPassos<tPassos) then inc(iPassos)
    else
    begin
      if (regd^.Global_Count<=regd^.Global_Total) then inc(regd^.Global_Count)
      else Terminei:=true;
      if not Terminei then iPassos:=1;
    end;
    if not Terminei then Passo[iPassos].pRepeat:=1;
  end;

  if Terminei then Mod_Result:=MrOk
  else
  begin
    Terminei := not Preparar_Arquivos(false);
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
  Preparar_Prox_Playback:=Terminei;
end;

//*********************************************************************************
// quando em loop de iteração, posso alterar os valores da tabela de realimentação

procedure TRPCJanelaDisplay.BtnAtualizaIteraClick(Sender: TObject);
var i1:integer;
    s1:string;
begin
  for i1:=1 to MAX_CANAIS_DA do
  begin
    if i1<=conf_system^.nc_da then
    begin
      conf_system^.canais_DA[i1].PesoR := Itera_Prv_Realim[i1];
      conf_system^.canais_DA[i1].LimRMS:= Itera_Prv_LimRMS[i1];
      str(Itera_Prv_Realim[i1]:3,s1);              TabelaRealim.Cells[3,i1-1]:=s1;
      str(Itera_Prv_LimRMS[i1]:10:3,s1);           TabelaRealim.Cells[4,i1-1]:=s1;
    end;
  end;
end;

//*********************************************************************************
procedure TRPCJanelaDisplay.Acerta_Valores_Tabela;
var s1:string;
    i1:integer;
    r1:single;
begin
  if conf_system^.canais_DA[TabelaRealim.Row+1].ativo then
  begin
    with TabelaRealim do
    begin
      s1:=Cells[TabelaRealim.Col,Row];
      case col of
        5:begin
            if Converte_string_inteiro(s1,i1) then
            begin
              if i1>999 then i1:=999;
              Itera_Prv_Realim[Row+1] :=i1;
              str(i1:3,s1);
            end;
          end;
        6:begin
            if Converte_string_real(s1,r1) then
            begin
              if r1>999999 then r1:=999999;
              if r1<0.001 then r1:=0.001;
              Itera_Prv_LimRMS[Row+1]:= r1;
              str(r1:10:3,s1);
            end;
          end;
      end;
      TabelaRealim.Cells[Col,Row]:=s1;
    end;
  end;
end;

//*********************************************************************************
procedure TRPCJanelaDisplay.TabelaRealimKeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=false;
  with TabelaRealim do
  begin
    case col of
      5:begin
          if (key in ['0'..'9']) then
          begin
            if length(TabelaRealim.cells[Col,Row])>3 then bool1:=true
            else bool1:=false;
          end
          else
            if (ord(key)>31) then bool1:=true
            else if key=#13 then Acerta_Valores_Tabela;
        end;
      6:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(TabelaRealim.cells[Col,Row])>11 then bool1:=true
          end
          else
          begin
            if (ord(key)>31) then bool1:=true
            else if key=#13 then Acerta_Valores_Tabela;
          end;
        end;
    end;
    if bool1 then
    begin
      key:=#0;
      beep;
    end;
  end;
end;

//*********************************************************************************
procedure TRPCJanelaDisplay.TabelaRealimSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if (TabelaRealim.col<>Acol) or (TabelaRealim.row<>Arow) then Acerta_Valores_Tabela;
end;

end.


