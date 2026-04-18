unit Janela_Durabilidade;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls, RealEdit, Buttons, structure,
  Gauges;

type
  TJanelaDurabilidade = class(TForm)
    TabPerfil: TTabControl;
    BoxReferencia: TGroupBox;
    Label5: TLabel;
    GroupRMS: TGroupBox;
    Label1: TLabel;
    ToleranciaRMS: TSEdit;
    GroupPSD: TGroupBox;
    Label3: TLabel;
    ToleranciaPSD: TSEdit;
    BoxControle: TGroupBox;
    GroupResult: TGroupBox;
    Label6: TLabel;
    GroupRMS_PSD: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    ToleranciaRMS_PSD: TSEdit;
    GroupDano: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    ToleranciaDano: TSEdit;
    Label2: TLabel;
    Label4: TLabel;
    FreqFinal: TSEdit;
    FreqInicial: TSEdit;
    Percent: TSEdit;
    ValRMS: TStaticText;
    ValRMS_PSD: TStaticText;
    ValDano: TStaticText;
    TipoTolerPSD: TRadioGroup;
    TipoTolerRMS: TRadioGroup;
    TipoTolerRMS_PSD: TRadioGroup;
    TipoTolerDano: TRadioGroup;
    GroupSuave: TGroupBox;
    RefDano0: TStaticText;
    RefRMS0: TStaticText;
    RefRMS_PSD0: TStaticText;
    ValPSD0: TStaticText;
    ValDano0: TStaticText;
    ValRMS0: TStaticText;
    ValRMS_PSD0: TStaticText;
    StaticText14: TStaticText;
    StaticText15: TStaticText;
    Label11: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    GroupMedio: TGroupBox;
    StaticText16: TStaticText;
    StaticText17: TStaticText;
    RefDano1: TStaticText;
    RefRMS1: TStaticText;
    RefRMS_PSD1: TStaticText;
    ValPSD1: TStaticText;
    ValDano1: TStaticText;
    ValRMS1: TStaticText;
    ValRMS_PSD1: TStaticText;
    GroupSevero: TGroupBox;
    StaticText1: TStaticText;
    StaticText5: TStaticText;
    RefDano2: TStaticText;
    RefRMS2: TStaticText;
    RefRMS_PSD2: TStaticText;
    ValPSD2: TStaticText;
    ValDano2: TStaticText;
    ValRMS2: TStaticText;
    ValRMS_PSD2: TStaticText;
    BtnPrint: TBitBtn;
    BtnOk: TBitBtn;
    BtnReferencia: TSpeedButton;
    BtnControle: TSpeedButton;
    Label13: TLabel;
    CurvaFadiga: TStaticText;
    BtnDano: TBitBtn;
    LbCanal: TLabel;
    CanalReferencia: TComboBox;
    LbCanal2: TLabel;
    CanalControle: TComboBox;
    BtnLer: TBitBtn;
    BtnSalvar: TBitBtn;
    ArquivoReferencia: TStaticText;
    Label19: TLabel;
    ArquivoControle: TStaticText;
    Label20: TLabel;
    OpenDialog1: TOpenDialog;
    BtnCalcularRef: TBitBtn;
    BtnCalcularData: TBitBtn;
    Label14: TLabel;
    StaticText2: TStaticText;
    ErroDano0: TStaticText;
    ErroRMS0: TStaticText;
    ErroRMS_PSD0: TStaticText;
    StaticText7: TStaticText;
    ErroDano1: TStaticText;
    ErroRMS1: TStaticText;
    ErroRMS_PSD1: TStaticText;
    StaticText11: TStaticText;
    ErroDano2: TStaticText;
    ErroRMS2: TStaticText;
    ErroRMS_PSD2: TStaticText;
    Label18: TLabel;
    ParamAvaliacao: TComboBox;
    Timer1: TTimer;
    BtnLimpar: TBitBtn;
    Rodagem: TGroupBox;
    label30: TLabel;
    TextToler0: TLabel;
    NewVal0: TStaticText;
    OldVal0: TStaticText;
    GroupBox1: TGroupBox;
    Label21: TLabel;
    TextToler1: TLabel;
    NewVal1: TStaticText;
    OldVal1: TStaticText;
    GroupBox2: TGroupBox;
    Label23: TLabel;
    TextToler2: TLabel;
    NewVal2: TStaticText;
    OldVal2: TStaticText;
    procedure FormCreate(Sender: TObject);
    procedure BtnDanoClick(Sender: TObject);
    procedure CanalChange(Sender: TObject);
    procedure BtnReferenciaClick(Sender: TObject);
    procedure BtnControleClick(Sender: TObject);
    procedure TabPerfilChange(Sender: TObject);
    procedure PercentValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure TipoTolerClick(Sender: TObject);
    procedure ToleranciaValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure FreqValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure ParamAvaliacaoChange(Sender: TObject);
    procedure BtnCalcularRefClick(Sender: TObject);
    procedure BtnCalcularDataClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnLimparClick(Sender: TObject);
    procedure BtnLerClick(Sender: TObject);
    procedure BtnSalvarClick(Sender: TObject);
  private
    regS: arrSeveridade;
    Head_OK:array[0..2,1..2] of boolean;
    Head:array[0..2,1..2] of ptr_file_head;
    PSD:array [0..2,1..2] of p_spectrum;

    arr_th:array[1..4] of integer;

    procedure Atualizar_Dano;
    procedure Atualizar_RMS;
    procedure Atualizar_PSD;
    procedure Atualizar_RMS_PSD;
    procedure Atualizar_Referencia(echo1:boolean);
    procedure Atualizar_Controle(echo1:boolean);
    procedure Atualizar_Resultados;
    procedure Verificar_PSD(Ind1:integer;  IsRef,Calc:boolean);
    procedure Verificar_Dano(Ind1:integer; IsRef,Calc:boolean);

    procedure PrepararJanela;
  public
    procedure executar;
  end;

var
  JanelaDurabilidade: TJanelaDurabilidade;

implementation

uses file_io, dialogos_uteis, Rotinas_Uteis, Fat2Mat_elemento_sig,
  fat2mat_basicas, Thread_Controle;

{$R *.dfm}

//**************************************************************************************************
//
procedure TJanelaDurabilidade.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=100;
  fillchar (arr_th,sizeof(arr_th),0);
end;

procedure GetStringDano(r1:single; var s1,s2:string);
begin
  if r1>10000 then s1:='XXXXXXXXX'
  else if r1<1e-12 then s1:='  Sem dano '
  else
  begin
    str(r1:12:8,s1)
//    ConvBs1(r1,s1);
//    ConvBs1(100/r1,s2);
  end;
end;


//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_Dano;
var s1,s2:string;
    bool1:boolean;

begin
  with regS[TabPerfil.TabIndex] do
  begin
    bool1:=FileRefOK;
    GroupDano.Enabled:=bool1;
    Label13.Enabled:=bool1;
    CurvaFadiga.Enabled:=bool1;
    BtnDano.Enabled:=bool1;

    Label10.Enabled:=bool1;
    ValDano.Enabled:=bool1;
    Label9.Enabled:=bool1;
    ToleranciaDano.Enabled:=bool1;
    TipoTolerDano.Enabled:=bool1;

    ToleranciaDano.Value:=Toler[0];
    TipoTolerDano.ItemIndex:=TipoToler[0];

    if (CurvaDano>0) and (CurvaDano<=50) then
    begin
      CurvaFadiga.Caption:= reg_Fat2Mat_arr^.sig_arr[ CurvaDano ].descricao;
    end
    else
    begin
      RefOK[0]:=false;
      CurvaFadiga.Caption:= '';
    end;


    if RefOk[0] then GetStringDano(RefVal[0],s1,s2)
    else s1:='';

    ValDano.Caption:=s1;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_RMS;
var s1:string;
    bool1:boolean;
begin
  with regS[TabPerfil.TabIndex] do
  begin
    bool1:=FileRefOK;
    GroupRMS.Enabled:=bool1;
    Label6.Enabled:=bool1;
    Label1.Enabled:=bool1;

    ValRMS.Enabled:=bool1;
    if RefOK[1] then str(RefVal[1]:10:3,s1) else s1:='';
    ValRMS.Caption:=s1;
    ToleranciaRMS.Enabled:=bool1;       ToleranciaRMS.Value:=Toler[1];
    TipoTolerRMS.Enabled:=bool1;        TipoTolerRMS.ItemIndex:=TipoToler[1];
  end;
end;



//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_PSD;
var bool1:boolean;
begin
  with regS[TabPerfil.TabIndex] do
  begin
    bool1:=FileRefOK;
    GroupPSD.Enabled:=bool1;
    Label2.Enabled:=bool1;
    Label3.Enabled:=bool1;
    Label4.Enabled:=bool1;

    FreqInicial.Enabled:=bool1;         FreqInicial.Value:=FreqIni; FreqInicial.Maximum:=FreqFin;
    FreqFinal.Enabled:=bool1;           FreqFinal.Value:=FreqFin;   FreqFinal.Minimum:=FreqIni;
    ToleranciaPSD.Enabled:=bool1;       ToleranciaPSD.Value:=Toler[3];
    TipoTolerPSD.Enabled:=bool1;        TipoTolerPSD.ItemIndex:=TipoToler[3];

  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_RMS_PSD;
var s1:string;
    bool1:boolean;
begin
  with regS[TabPerfil.TabIndex] do
  begin
    bool1:=FileRefOK;
    GroupRMS_PSD.Enabled:=bool1;
    Label8.Enabled:=bool1;
    Label7.Enabled:=bool1;

    ValRMS_PSD.Enabled:=bool1;
    if RefOK[2] then str(RefVal[2]:10:3,s1) else s1:='';
    ValRMS_PSD.Caption:=s1;

    ToleranciaRMS_PSD.Enabled:=bool1;        ToleranciaRMS_PSD.Value:=Toler[2];
    TipoTolerRMS_PSD.Enabled:=bool1;         TipoTolerRMS_PSD.ItemIndex:=TipoToler[2];


  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Verificar_Dano(Ind1:integer; IsRef,Calc:boolean);
var s1,s2:string;
    tp1:integer;
    cont1:boolean;
    fl1:file;
    hd0:ptr_file_head;

    reg_f2m: ptr_Fat2Mat_head;
    reg_sig: ptr_reg_tensao;
    reg_def: ptr_reg_deformacao;
    regr:ptr_rain_type;
    n_repet:integer;
    ncic:longint;

    max_ampl_rain,max_ampl_dano:single;
    danot:single;
    cn1:integer;
    arr1: byte_arr128;
    i1:integer;

begin
  with regS[Ind1] do
  begin
    Danot:=0;
    cont1:=false;
    if (CurvaDano>0) and (CurvaDano<=50) then
    begin
      if IsRef then begin s1:=ChangeFileExt(RefName,'.RNF');  cn1:=RefCan;  end
      else          begin s1:=ChangeFileExt(DataName,'.RNF'); cn1:=DataCan; end;

      if reset_file(fl1,s1,false) then
      begin
        new(hd0);
        cont1:=ler_header(true,1,fl1,hd0,s1,tp1);
        if cont1 then
        begin
          new(reg_f2m);
          new(reg_sig);
          new(reg_def);

          reg_f2m^:=reg_Fat2Mat_head^;
          reg_sig^:=reg_Fat2Mat_arr^.sig_arr[CurvaDano];
          reg_def^:=reg_Fat2Mat_arr^.def_arr[CurvaDano];

          new(regr);

//          reg_F2M^.tipo_analise=1
          if ler_dados_rainflow(regr,cn1,tp1,s1,fl1,true) then
          begin
            n_repet:=1;
            Calcular_dano ( reg_f2m,reg_sig,reg_def,regr,n_repet,max_ampl_rain,max_ampl_dano,danot);

            cont1:=true;
          end;
          dispose(reg_f2m);
          dispose(reg_sig);
          dispose(reg_def);
          dispose(regr);
        end;
        dispose(hd0);
        close_file(fl1);
      end
      else
      begin
        if calc then
        begin
          i1:=ThreadControle.ThreadsRunning;
          MeuFileName:= ChangeFileExt(s1,'.RSP');
          ThreadControle.Executar_Calculo(230,0,0,0,arr1);  // vou calcular rainflow
          if (i1<8) then
          begin
            if IsRef then i1:=1 else i1:=2;
            arr_th[i1]:=ThreadControle.ThreadsRunning;
          end;
          sleep(500);
          Timer1.Enabled:=true;
        end;
      end;

    end;
    if IsRef then begin  RefVal[0]:=danot*100;   RefOK[0]:=cont1;   end
    else          begin  DataVal[0]:=danot*100;  DataOK[0]:=cont1;  end;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Verificar_PSD(Ind1:integer; IsRef,Calc:boolean);
var fl1:file;
    cont1,cont2:boolean;
    tp1,i1,auxi:integer;
    hd0:ptr_file_head;
    aux_v1:p_spectrum;
    r0,r1,r2:extended;
    s1:string;
    cn1:integer;
    arr1: byte_arr128;

begin
  with regS[Ind1] do
  begin
    cont1:=false;
    cont2:=false;
    r1:=0;
    r2:=0;
    if IsRef then begin s1:=ChangeFileExt(RefName,'.ASD');  cn1:=RefCan;  auxi:=1 end
    else          begin s1:=ChangeFileExt(DataName,'.ASD'); cn1:=DataCan; auxi:=2; end;

    Head_ok[Ind1,auxi]:=false;
    if reset_file(fl1,s1,false) then
    begin
      new(hd0);
      cont1:=ler_header(true,1,fl1,hd0,s1,tp1);
      if cont1 then
      begin
        new(aux_v1);
        cont1:=ler_dados_frequencia(tp1,cn1,0,aux_v1,hd0,s1,fl1);
        if cont1 then
        begin
          if (IsRef) then
          begin
            FreqFinal.Maximum:=hd0^.freq_amo/2;
            if ((FreqFin<1e-5) or (FreqFin>(hd0^.freq_amo/2))) then FreqFin:=hd0^.freq_amo/2;

            FreqInicial.Maximum:=FreqFin;
            FreqFinal.Minimum:=FreqIni;
          end;
          Head[Ind1,auxi]^:=hd0^;
          Head_ok[Ind1,auxi]:=true;

          r1:=0;
          r2:=0;
          for i1:=1 to hd0^.np do
          begin
            if abs(aux_v1^[i1].a) < ABS_ZERO then aux_v1^[i1].a:=abs_zero;
            if abs(aux_v1^[i1].b) < ABS_ZERO then aux_v1^[i1].b:=abs_zero;

            r0:=sqrt(sqr(aux_v1^[i1].a)+sqr(aux_v1^[i1].b));
            PSD[Ind1,auxi]^[i1].a:=r0;   // guardo a amplitude para utilizar depois

            if ((i1*hd0^.df)>=FreqIni) and ((i1*hd0^.df)<=FreqFin) then r2:=r2+r0;
            r1:=r1+r0;
          end;
          r1 := sqrt(r1*hd0^.df);
          r2 := sqrt(r2*hd0^.df);

        end;
        dispose(aux_v1);
      end;
      dispose(hd0);
      close_file(fl1);
    end
    else
    begin
      if Calc then
      begin
        i1:=ThreadControle.ThreadsRunning;
        MeuFileName:= ChangeFileExt(s1,'');
        ThreadControle.Executar_Calculo(201,0,0,0,arr1);  // vou calcular autoespectro
        if (i1<8) then
        begin
          if IsRef then i1:=3 else i1:=4;
          arr_th[i1]:=ThreadControle.ThreadsRunning;
        end;
        sleep(500);
        Timer1.Enabled:=true;
      end;
    end;

    if IsRef then begin RefOK[1]:=cont1;  RefOK[2]:=cont1;  RefVal[1]:=r1;  RefVal[2]:=r2; end
    else          begin DataOK[1]:=cont1; DataOK[2]:=cont1; DataVal[1]:=r1; DataVal[2]:=r2; end;
  end;
end;



//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_Referencia(echo1:boolean);
var fl1:file;
    cont1:boolean;
    tp1,i1:integer;
    hd0:ptr_file_head;
    s1,s2,s3:string;

begin
  new(hd0);
  with regS[TabPerfil.TabIndex] do
  begin
    if reset_file(fl1,RefName,echo1) then
    begin
      cont1:=ler_header(true,1,fl1,hd0,RefName,tp1);
      close_file(fl1);
    end
    else cont1:=false;

    CanalReferencia.Clear;
    if cont1 then
    begin
      str(hd0^.nc:3,s1); TiraEspacos(s1);
      for i1:= 1 to hd0^.nc do
      begin
        str(i1:3,s2); TiraEspacos(s2);
        s3:=hd0^.desc_can[i1].mnemo+'          '; setlength(s3,10);
        s2:='('+s2+'.'+s1+') '+s3+'['+hd0^.desc_can[i1].unid+'] - '+hd0^.desc_can[i1].nome ;
        CanalReferencia.items.Add(s2);
      end;
      if (RefCan>hd0^.nc) or (RefCan<1)then RefCan:=1;
      CanalReferencia.ItemIndex:=RefCan-1;
      Verificar_PSD(TabPerfil.TabIndex, true,echo1);
      Verificar_Dano(TabPerfil.TabIndex, true,echo1);
    end
    else
    begin
      RefName:='';
      fillchar(RefOK,sizeof(RefOK),0);
    end;
    FileRefOK:=cont1;

    ArquivoReferencia.Caption:=RefName;
    LbCanal.Enabled:=FIleRefOK;
    CanalReferencia.Enabled:=FileRefOK;

    Atualizar_Dano;
    Atualizar_RMS;
    Atualizar_PSD;
    Atualizar_RMS_PSD;
    Atualizar_Resultados;

    BtnCalcularRef.Enabled:=FileRefOK;
    Label5.Enabled:=FileRefOK;
    Percent.Enabled:=FileRefOK;
    Percent.Value:=porcento;

  end;
  dispose(hd0);
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_Controle(echo1:boolean);
var fl1:file;
    cont1:boolean;
    tp1,i1:integer;
    hd0:ptr_file_head;
    s1,s2,s3:string;
begin
  new(hd0);
  with regS[TabPerfil.TabIndex] do
  begin
    if reset_file(fl1,DataName,echo1) then
    begin
      cont1:=ler_header(true,1,fl1,hd0,DataName,tp1);
      close_file(fl1);
    end
    else cont1:=false;

    CanalControle.Clear;
    if cont1 then
    begin
      str(hd0^.nc:3,s1); TiraEspacos(s1);
      for i1:= 1 to hd0^.nc do
      begin
        str(i1:3,s2); TiraEspacos(s2);
        s3:=hd0^.desc_can[i1].mnemo+'          '; setlength(s3,10);
        s2:='('+s2+'.'+s1+') '+s3+'['+hd0^.desc_can[i1].unid+'] - '+hd0^.desc_can[i1].nome ;
        CanalControle.items.Add(s2);
      end;
      if (DataCan>hd0^.nc) or (DataCan<1)then DataCan:=1;
      CanalControle.ItemIndex:=DataCan-1;
      Verificar_PSD(TabPerfil.TabIndex,false,echo1);
      Verificar_Dano(TabPerfil.TabIndex,false,echo1);
    end
    else
    begin
      DataName:='';
      FileDataOK:=false;
      Fillchar(dataOK,sizeof(dataOK),0);
    end;

    ArquivoControle.Caption:= DataName;
    LbCanal2.Enabled:=FileDataOK;
    CanalControle.Enabled:=FileDataOK;
    BtnCalcularData.Enabled:=FileDataOK;

    Atualizar_Resultados;
  end;
  dispose(hd0);

end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Atualizar_Resultados;
var bool1,PSD_ok:boolean;
    cl1,cl2:TColor;
    s0,s1,s2,s3:string;
    err1:single;
    i0,i1,i2,i3:integer;
    r0,r1,r2:double;
    Qn,Kn,Qf:array[0..2] of double;
    Fora_Toler:boolean;
    Kr,Pr,d0,d1:double;

begin
  Fora_toler:=false;
  for i1:=0 to 2 do
  begin
    with regS[i1] do
    begin
      for i2:=0 to 2 do
      begin
        s1:=''; s2:=''; s3:=''; cl1:=clWindow;

        if RefOK[i2] then
        begin
          if i2=0 then GetStringDano(RefVal[i2],s1,s0) else str(RefVal[i2]:10:3,s1);
        end;

        if FileDataOK and DataOK[i2] then
        begin
          if i2=0 then GetStringDano(DataVal[0],s2,s0) else str(DataVal[i2]:10:3,s2);
//          err1:=RefVal[i2]-DataVal[i2];
          err1:=DataVal[i2] - RefVal[i2];
          if (TipoToler[i2]=0) then bool1:=abs(err1)>Toler[i2]
          else bool1:=abs(err1)>(Toler[i2]*RefVal[i2]/100);

          if bool1 then cl1:=clRed else cl1:=clgreen;
          str(err1:7:2,s3);
        end;

        case i2 of
          0:begin
              TStaticText(FindComponent('RefDano'+IntToStr(i1))).Caption  := s1;
              TStaticText(FindComponent('ValDano'+IntToStr(i1))).Caption  := s2;
              TStaticText(FindComponent('ErroDano'+IntToStr(i1))).Caption := s3;
              TStaticText(FindComponent('ErroDano'+IntToStr(i1))).Color   := cl1;
            end;
          1:begin
              TStaticText(FindComponent('RefRMS'+IntToStr(i1))).Caption  := s1;
              TStaticText(FindComponent('ValRMS'+IntToStr(i1))).Caption  := s2;
              TStaticText(FindComponent('ErroRMS'+IntToStr(i1))).Caption := s3;
              TStaticText(FindComponent('ErroRMS'+IntToStr(i1))).Color   := cl1;
            end;
          2:begin
              TStaticText(FindComponent('RefRMS_PSD'+IntToStr(i1))).Caption := s1;
              TStaticText(FindComponent('ValRMS_PSD'+IntToStr(i1))).Caption := s2;
              TStaticText(FindComponent('ErroRMS_PSD'+IntToStr(i1))).Caption := s3;
              TStaticText(FindComponent('ErroRMS_PSD'+IntToStr(i1))).Color   := cl1;
            end;
        end;
        if (i2=ParamAvaliacao.ItemIndex) and bool1 then Fora_toler:=true;
      end;

      s1:='';
      cl1:= clblack;
      cl2:= clWindow;

      //***********************************
      // verificando o espectro de potencia
      //
      if (RefOK[1] and DataOK[1] and Head_ok[i1,1] and Head_ok[i1,2]) then
      begin
        PSD_ok:=true;
        for i2:=1 to Head[i1,2]^.np do // loop nos dados de controle
        begin
          r0:= i2*Head[i1,2]^.df;
          if (r0>=FreqIni) and (r0<=FreqFin) then
          begin
            // procediemnto generico pois posso ter arquivos com taxas diferentes
            // vou achar um valor de referencia interpolado
            for i3:=2 to Head[i1,1]^.np do    // loop nos dados da referencia
            begin
              r1:=i3*Head[i1,1]^.df;
              if (r1>=r0) then   // cheguei no valor
              begin
                d0:=(PSD[i1,1]^[i3].a - PSD[i1,1]^[i3-1].a)/Head[i1,1]^.df;
                d0:=(r1-r0)*d0;
                d0:=PSD[i1,1]^[i3].a-d0;

                err1:= PSD[i1,2]^[i2].a - d0;

                if (TipoToler[3]=0) then bool1:=abs(err1)>Toler[3]
                else bool1:=abs(err1)>(Toler[3]*d0/100);

                if bool1 then
                  PSD_ok:=false;
                break;
              end;
            end;
          end;
        end;
        cl1:=clwhite;
        if PSD_ok then
        begin
          s1:='  PSD Dentro da Tolerância';
          cl2:=clGreen;
        end
        else
        begin
          s1:='  PSD FORA da Tolerância';
          cl2:=clRed;
        end;
      end;

      TStaticText(FindComponent('ValPSD'+IntToStr(i1))).Caption := s1;
      TStaticText(FindComponent('ValPSD'+IntToStr(i1))).Color   := cl2;
      TStaticText(FindComponent('ValPSD'+IntToStr(i1))).font.Color   := cl1;
    end;
  end;

  // acao a tomar ***************************
  // implementando o calculo da sujestão a dar
  bool1:=true;
  i0:=ParamAvaliacao.ItemIndex;
  for i1:=0 to 2 do
    if (not regS[i1].refOK[i0]) or (not regS[i1].DataOK[i0]) then bool1:=false;

  if bool1 and fora_toler then
  begin
    Kr:=0;
    Pr:=0;
    for i1:=0 to 2 do
    begin
      Kr:=Kr+regS[i1].RefVal[i0]*regS[i1].Porcento;
      Pr:=Pr+regS[i1].Porcento;
    end;

    r1:= regS[1].DataVal[i0] - regs[0].DataVal[i0];
    r2:= regS[2].DataVal[i0] - regs[0].DataVal[i0];

    fillchar(Qn,sizeof(Qn),0);
    fillchar(Qf,sizeof(Qf),0);
    d1:=1e20;
    for i1:=1 to trunc(regS[2].Porcento) do
    begin
      if abs(r1)>1e-5 then
      begin
        Qn[2]:=i1;
        Qn[1]:= (Kr - regS[0].DataVal[i0]*Pr - r2*Qn[2])/r1;
        Qn[0]:=Pr-Qn[1]-Qn[2];

        d0:=0; bool1:=true;
        for i2:=0 to 2 do begin if (Qn[i2]<0) then bool1:=false; d0:=d0+abs(regs[i2].Porcento-Qn[i2]); end;

        if (d0<d1) and bool1 then
        begin
          d1:=d0;
          Qf:=Qn;
        end;
      end;
    end;


    for i1:=1 to trunc(regS[1].Porcento) do
    begin
      if abs(r2)>1e-5 then
      begin
        Qn[1]:=i1;
        Qn[2]:= (Kr - regS[0].DataVal[i0]*Pr - r1*Qn[1])/r2;
        Qn[0]:=Pr-Qn[1]-Qn[2];

        d0:=0;
        bool1:=true;
        for i2:=0 to 2 do begin if (Qn[i2]<0) then bool1:=false; d0:=d0+abs(regs[i2].Porcento-Qn[i2]); end;

        if (d0<d1) and bool1 then
        begin
          d1:=d0;
          Qf:=Qn;
        end;
      end;
    end;

    for i1:=0 to 2 do
    begin
      str(Qf[i1]:8:2,s1);
      TStaticText(FindComponent('NewVal'+IntToStr(i1))).caption := s1;
      TLabel(FindComponent('TextToler'+IntToStr(i1))).Caption := 'Sugerida';
    end;

  end
  else
  begin
    for i1:=0 to 2 do
      TLabel(FindComponent('TextToler'+IntToStr(i1))).Caption := 'Dentro da Tolerância';
    Fora_Toler:=false;
  end;

  for i1:=0 to 2 do
  begin
    str(regS[i1].Porcento:8:2,s1);
    TStaticText(FindComponent('OldVal'+IntToStr(i1))).caption := s1;
    TStaticText(FindComponent('NewVal'+IntToStr(i1))).visible := Fora_toler;
  end;

end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.PrepararJanela;
const arr_c:array[0..4] of TColor =(clMoneyGreen,clSkyBlue,clSilver,clOlive,claqua);
var i1:integer;
begin
  BoxReferencia.Color:=arr_c[TabPerfil.TabIndex];
  BoxControle.Color:=arr_c[TabPerfil.TabIndex];

  for i1:=0 to 2 do
  begin
    Verificar_PSD(i1, true,false);
    Verificar_PSD(i1, false,false);
    Verificar_Dano(i1, true,false);
    Verificar_Dano(i1, false,false);
  end;

  Atualizar_Referencia(false);
  Atualizar_Controle(false);
  Atualizar_Resultados;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.executar;
var i1,i2:integer;
begin
  for i1:=0 to 2 do
    for i2:=1 to 2 do
    begin
      new(Head[i1,i2]);
      new(PSD[i1,i2]);
      Head_OK[i1,i2]:=false;
    end;

  fillchar (arr_th,sizeof(arr_th),0);
  TabPerfil.TabIndex:=0;
  Ler_SeveridadeFile(false,regS);
  prepararJanela;
  ShowModal;
  Timer1.Enabled:=false;
  Salvar_SeveridadeFile(false,regS);

  for i1:=0 to 2 do
    for i2:=1 to 2 do
    begin
      dispose(Head[i1,i2]);
      dispose(PSD[i1,i2]);
    end;

end;


//**************************************************************************************************
//
procedure TJanelaDurabilidade.ParamAvaliacaoChange(Sender: TObject);
begin
  Verificar_PSD(TabPerfil.TabIndex,true,false);
  Verificar_PSD(TabPerfil.TabIndex,false,false);
  Atualizar_RMS;
  Atualizar_Resultados;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnDanoClick(Sender: TObject);
var elem1:integer;
begin
  elem1:=regS[TabPerfil.TabIndex].CurvaDano;
  if SelecionarElementoSig.executar(elem1) then
  begin
    regS[TabPerfil.TabIndex].CurvaDano:=elem1;
    Verificar_Dano(TabPerfil.TabIndex,true,false);
    Verificar_Dano(TabPerfil.TabIndex,false,false);
    Atualizar_Dano;
    Atualizar_Resultados;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.CanalChange(Sender: TObject);
var isRef,bool1:boolean;

begin
  with regS[TabPerfil.TabIndex] do
  begin
    isRef:=((Sender as TComboBox).Tag=0);
    if (IsRef) then bool1:=(CanalReferencia.ItemIndex+1<>RefCan)
    else bool1:=(CanalControle.ItemIndex+1<>DataCan);
    if bool1 then
    begin
      if IsRef then RefCan:=CanalReferencia.ItemIndex+1
      else DataCan:=CanalControle.ItemIndex+1;

      Verificar_PSD(TabPerfil.TabIndex,IsRef,false);
      Verificar_Dano(TabPerfil.TabIndex,IsRef,false);

      Atualizar_Dano;
      Atualizar_RMS;
      Atualizar_PSD;
      Atualizar_RMS_PSD;

      Atualizar_Resultados;
    end;
  end;
end;


//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnReferenciaClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    regS[TabPerfil.TabIndex].RefName:=ChangeFileExt(OpenDialog1.FileName,'.RSP');
    regS[TabPerfil.TabIndex].FileRefOK:=true;
    Atualizar_Referencia(true);
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnControleClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    regS[TabPerfil.TabIndex].DataName:=ChangeFileExt(OpenDialog1.FileName,'.RSP');
    regS[TabPerfil.TabIndex].FileDataOK:=true;
    Atualizar_Controle(true);
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.TabPerfilChange(Sender: TObject);
begin
  PrepararJanela;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.PercentValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  regS[TabPerfil.TabIndex].Porcento:=value;
  Atualizar_Resultados;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.TipoTolerClick(Sender: TObject);
var i1,i2:integer;
begin
  i1:=(Sender as TRadioGroup).Tag;
  i2:=(Sender as TRadioGroup).ItemIndex;
  if ( regS[TabPerfil.TabIndex].TipoToler[i1]=i2) then exit;
  regS[TabPerfil.TabIndex].TipoToler[i1]:=i2;
  Atualizar_Resultados;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.ToleranciaValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  regS[TabPerfil.TabIndex].Toler[(Sender as TSEdit).Tag]:=value;
  Atualizar_Resultados;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.FreqValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  with regS[TabPerfil.TabIndex] do
  begin
    if ((Sender as TSEdit).Tag=0) then begin FreqIni:=value; FreqFinal.Minimum:=value; end
    else begin FreqFin:=value; FreqInicial.Maximum:=value; end;
    if RefOK[1] or RefOK[3] then
    begin
      Verificar_PSD(TabPerfil.TabIndex,true,false);
      Verificar_PSD(TabPerfil.TabIndex,false,false);
      Atualizar_RMS_PSD;
      Atualizar_Resultados;
    end;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnCalcularRefClick(Sender: TObject);
begin
  Atualizar_Referencia(true);
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnCalcularDataClick(Sender: TObject);
begin
  Atualizar_Controle(true);
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.Timer1Timer(Sender: TObject);
var bool1:boolean;
    i1,i2:integer;
begin
  bool1:=false;
  for i1:=1 to 4 do
  begin
    if arr_th[i1]>0 then
    begin
      if not ThreadControle.Thread_Running[arr_th[i1]] then
      begin
        bool1:=true;
        arr_th[i1]:=0;
      end;
    end;
  end;
  if bool1 then
  begin
    Atualizar_Referencia(false);
    Atualizar_Controle(false);
    Atualizar_Resultados;
  end;
  Timer1.Enabled:= bool1;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnLimparClick(Sender: TObject);
begin
  if Confirmar_Acao('Deseja Limpar Todos os Campos do Formulário?','','') then
  begin
    FillChar(RegS,sizeof(regs),0);
    TabPerfil.TabIndex:=0;
    prepararJanela;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnLerClick(Sender: TObject);
begin
  if Ler_SeveridadeFile(true,regS) then
  begin
    TabPerfil.TabIndex:=0;
    prepararJanela;
  end;
end;

//**************************************************************************************************
//
procedure TJanelaDurabilidade.BtnSalvarClick(Sender: TObject);
begin
  Salvar_SeveridadeFile(true,regS);
end;

end.
