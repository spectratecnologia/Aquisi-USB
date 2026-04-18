unit Configurar_AD0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, ExtCtrls, Buttons, Menus, OleCtrls, CWUIControlsLib_TLB,structure,
  AxCtrls, DbOleCtl, TOGGLELib_TLB, RealEdit;

type
  TConfigurarAD1 = class(TForm)
    TabelaAD1: TStringGrid;
    Panel8: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    Panel9: TPanel;
    Label18: TLabel;
    Label19: TLabel;
    Panel10: TPanel;
    Label20: TLabel;
    Label21: TLabel;
    Panel12: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    Panel13: TPanel;
    Label26: TLabel;
    Label27: TLabel;
    Panel14: TPanel;
    Label28: TLabel;
    Label29: TLabel;
    Panel16: TPanel;
    Label32: TLabel;
    Label33: TLabel;
    Panel19: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Bevel2: TBevel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    Timer1: TTimer;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Panel21: TPanel;
    Label44: TLabel;
    Panel22: TPanel;
    Label45: TLabel;
    GroupSt9000: TGroupBox;
    BtnST9000: TBitBtn;
    Stat1: TStaticText;
    Stat2: TStaticText;
    Stat3: TStaticText;
    Stat4: TStaticText;
    Panel26: TPanel;
    Label43: TLabel;
    Panel28: TPanel;
    Label51: TLabel;
    Label52: TLabel;
    CnfCanal: TGroupBox;
    Label1: TLabel;
    LstTipo: TComboBox;
    LbVal1: TLabel;
    LbVal2: TLabel;
    Label4: TLabel;
    DescricaoCanal: TEdit;
    LbVal3: TLabel;
    Label6: TLabel;
    LstVExcitacao: TComboBox;
    Label7: TLabel;
    LstFiltro: TComboBox;
    CWVal1: TCWNumEdit;
    CWVal2: TCWNumEdit;
    BtnAtualizaModulo: TBitBtn;
    BtnAtualizaCanais: TBitBtn;
    PopupTermopar: TPopupMenu;
    TipoJ1: TMenuItem;
    TipoK1: TMenuItem;
    TipoR1: TMenuItem;
    TipoS1: TMenuItem;
    TipoT1: TMenuItem;
    Cancelar4: TMenuItem;
    PopupTipo: TPopupMenu;
    Gage14dePonte1: TMenuItem;
    Gage12ponte1: TMenuItem;
    gagePteCompleta1: TMenuItem;
    TransdutorTipo11: TMenuItem;
    TransdutorTipo21: TMenuItem;
    Cancelar1: TMenuItem;
    Label8: TLabel;
    BloqRemoto: TComboBox;
    CnfST9000: TGroupBox;
    Label9: TLabel;
    DescricaoST9000: TEdit;
    BtnAtualizaModuloST9000: TBitBtn;
    BtnAtualizaCanaisST9000: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label22: TLabel;
    CWGage1: TCWNumEdit;
    CWGageFactor: TCWNumEdit;
    LstPonte: TComboBox;
    CWFiltro: TCWNumEdit;
    LstExcitacao: TComboBox;
    Label23: TLabel;
    LstBloq: TComboBox;
    LstGanho: TComboBox;
    LstCriterio: TComboBox;
    CWFatorMult: TCWNumEdit;
    LstResCalib: TComboBox;
    CWMaximo: TCWNumEdit;
    Label30: TLabel;
    LbGanho: TStaticText;
    PanelCalib: TPanel;
    BtnAutoBal: TBitBtn;
    BtnGlobal: TCWButton;
    GroupCalSt9000: TGroupBox;
    BtnFSAuto: TBitBtn;
    BtnCalNeg: TCWButton;
    BtnLeds: TCWButton;
    BtnCalibra: TCWButton;
    BtnConecta1: TBitBtn;
    BtnConecta2: TBitBtn;
    BtnConecta3: TBitBtn;
    BtnConecta4: TBitBtn;
    Comentario: TLabel;
    Label31: TLabel;
    CSZero: TSEdit;
    Label35: TLabel;
    LstCDec: TComboBox;
    CWVal3: TSEdit;
    procedure FormCreate(Sender: TObject);
    procedure TabelaAD1Moved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure TabelaAD1DblClick(Sender: TObject);
    procedure TabelaAD1KeyPress(Sender: TObject; var Key: Char);
    procedure TabelaAD1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure LerSalvarConfiguracao(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BtnAutoBalClick(Sender: TObject);
    procedure BtnST9000Click(Sender: TObject);
    procedure BtnCalibraClick(Sender: TObject);
    procedure BtnGlobalClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TabelaAD1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure SelecionarTipoTransdutor(Sender: TObject);
    procedure SelecionarTipoTermopar(Sender: TObject);
    procedure LstTipoChange(Sender: TObject);
    procedure LstFiltroChange(Sender: TObject);
    procedure LstVExcitacaoChange(Sender: TObject);
    procedure LstChange(Sender: TObject);
    procedure BloqRemotoChange(Sender: TObject);
    procedure BtnAtualizaModuloClick(Sender: TObject);
    procedure BtnAtualizaCanaisClick(Sender: TObject);
    procedure CWVal1Exit(Sender: TObject);
    procedure CWVal2Exit(Sender: TObject);
    procedure CWVal1KeyPress(Sender: TObject; var Key: Char);
    procedure CWVal2KeyPress(Sender: TObject; var Key: Char);
    procedure BtnLedsClick(Sender: TObject);
    procedure BtnCalNegClick(Sender: TObject);
    procedure BtnFSAutoClick(Sender: TObject);
    procedure BtnConecta1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormResize(Sender: TObject);
    procedure CWMaximoValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure CWVal3Exit(Sender: TObject);
    procedure CWGage1ValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure BitBtn7Click(Sender: TObject);
    procedure CWVal3ValueChanged(ASender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure CSZeroValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure CSZeroKeyPress(Sender: TObject; var Key: Char);

  private
    Mudando_Listas:boolean;
    sv_cnf:ptr_reg_configuracao;
    no_timer:boolean;
    glb_ativo:boolean;

    r_calib:array[1..4,1..4] of longint;
    g_gain :array[1..4,1..8] of longint;

    firstTimer:boolean;

//    conta_Aux,Total_aux:integer;
//    AtualizarAutoBal:boolean;

    procedure preparar_linha_tabela1(lin1:integer);
    procedure preparar_Campos_janela;
    procedure preparar_Param_Canal(cn1:integer);
    procedure Preparar_Janela;

    procedure alterar_canal_ativo;
    procedure alterar_Remove_offset;

    procedure alterar_tipo_termopar;
//    procedure alterar_bloq_remoto;
//    procedure alterar_filtro_canal(tp1:byte);
    procedure alterar_tp_termopar (tp1: byte);

    procedure AcertaValoresTabela1;

    procedure AcertarVal1;
    procedure AcertarVal2;

    procedure preparar_configurar_canal(cn1:integer; bool1:boolean);

    procedure igualar_parametros_Canal(n1,n2:integer);

    procedure Preparar_Grupo_ST9000;
    procedure Valor_RCalib(cn0,n0: byte; var val1: single; var str1: string);


  public
    Total_Mux:byte;     // total de possiveis racks ST9000 do sistema, ainda nao detectados

    procedure atualizar_autobalance(glb0:boolean;cn1:integer);

    procedure AplicarAutoBalance(Glb0:boolean; cn1:integer);
    procedure AplicarCalibracao(Cal0:byte; Glb0:boolean; cn1:integer);

    procedure Acertar_Racks_ST9000;


    function executar(var Glb1:Boolean):boolean;

  end;





var
  ConfigurarAD1: TConfigurarAD1;

implementation

uses Rotinas_Uteis, file_io, dialogos_uteis, Rack_basicas, USB_Control,
  Serial_ST9000, Tipo_Ativo_Global, Senha, Configurar_Escalas_Graficos,
  HBM_Interface, HBM_Constantes, Controle_Aquisicao;


const
//  arr_offset : array[false..true] of string [9] = ('<Manter>','<Remov.>');
  mod_color  : array[1..16] of TColor = ($C6F3A0,$FEE48B,$FEF48B,$FCD887,$C6F3A0,$FEE48B,$FEF48B,$FCD887,
                                         $C6F3A0,$FEE48B,$FEF48B,$FCD887,$C6F3A0,$FEE48B,$FEF48B,$FCD887);//$FDC606,$FEE48B,$FEC8A7,$FEB88D);
{$R *.DFM}


{type
  TAD_Thread = class(TThread)
  private
  public
    procedure Execute; override;
  end;          }

var
//  ADT1:TAD_Thread;
  adt_ok:boolean;
  ad_val:single_arr128;

{
//************ rotinas de Threads ****************************************************************
procedure TAD_Thread.Execute;
var cont1:boolean;
    dat1:single_arr128;
begin
  cont1:=false;
  adt_ok:=true;
  repeat
    sleep(100);
    if ler_dados(dat1) then ad_val:=dat1;
  until cont1 or terminated;
  adt_ok:=false;
end;

//*************************************************************************************************************
procedure Inicializar_Controle_Aquisicao;
begin
  if Aquisicao_Spectra then
  begin

    adt_ok:=false;
    ADT1:=TAD_Thread.Create(true);
    ADT1.Priority:=tpNormal;    //  tpHighest; //
    ADT1.FreeOnTerminate := True;
    ADT1.Resume;
  end;
end;
}
//*************************************************************************************************************
procedure Terminar_Controle_Aquisicao;
begin
  if not Aquisicao_Spectra then
  begin
    if ConfigurarAD1.BtnCalibra.Value then TerminarAquisicaoHBM;
  end
  else
  if Aquisicao_Spectra then
  begin
{    if adt_ok then
    begin
      ADT1.Terminate;
      sleep(50);
    end;}
  end;
end;

//********************************************************************
//********************************************************************
//ok
procedure TConfigurarAD1.FormCreate(Sender: TObject);
const arr_a1:array[0..12] of integer = (17,59,19,54,69,34,34,69,69,69,44,34,44);
var i1:integer;
begin
  top:=10;    left:=10;
  for i1:=0 to 12  do TabelaAD1.ColWidths[i1]:=arr_a1[i1];

  LstVExcitacao.Clear;
  LstFiltro.Clear;
  for i1:=0 to 7 do LstVExcitacao.Items.Add(str_Excitacao_DC1[i1+1]);
  for i1:=0 to 4 do LstFiltro.Items.add(freq_filtro_dc[i1]);

end;

//********************************************************************
//********************************************************************
//ok
procedure TConfigurarAD1.FormActivate(Sender: TObject);
begin
  BtnGlobal.Value:=glb_ativo;
end;

//********************************************************************
//********************************************************************
//ok
procedure TConfigurarAD1.preparar_linha_tabela1(lin1:integer);
var i1:integer;
    s1,s2:string;
begin
  i1:=lin1-1;
  with conf_system^.canais_AD[lin1] do
  begin
     if Canal_1=1 then
     begin
       str(Rack1:1,s1);            TabelaAD1.Cells[0,i1]:=' '+s1;
       str(Modulo1:1,s1);
       if Aquisicao_Spectra then s1:=s1+'.'+channel_type[canal.tipo_modulo]
       else
       begin
         case canal.tipo_modulo of
           IDS_AP409:s1:=s1+'.AP409';     // 4 canais tipo Termopar
           IDS_AP801:s1:=s1+'.AP801';     // 8 canais pré amplificados
           IDS_AP801S6:s1:=s1+'.AP801S6'; // 8 canais pré amplificados com geração de voltagem 8V/16V
           IDS_AP809:s1:=s1+'.AP809';     // 8 canais tipo Termopar
           IDS_AP810:s1:=s1+'.AP810';     // 8 canais 1/2 ponte e ponte completa
           IDS_AP814:s1:=s1+'.AP814';     // exclusivamente 8 SG 1/4 de ponte - 3 fios
           IDS_AP815:s1:=s1+'.AP815';     // 8 S.G. - 1/4, 1/2 ou ponte completa
           IDS_AP835:s1:=s1+'.AP835';     // 8 canais RTD Pt100
         end;
       end;
       TabelaAD1.cells[1,i1]:=s1;
     end;

     str(Canal_1:2,s2);            TabelaAD1.Cells[2,i1]:=s2;

    if (canal.tipo_modulo>0) and ativo then
    begin
      if (canal.tipo_modulo in [IDS_AP814]) then s1:=' ---------------' else s1 :='';
      s2 :='';
    end
    else
    begin
      s1:=' ---------------';
      s2:='---------------------';
    end;

    TabelaAD1.Cells[3,i1]:=s1;
    TabelaAD1.Cells[4,i1]:=s2;
    TabelaAD1.Cells[6,i1]:=simounao[ativo];

    if ativo then
    begin
      str(seq_ad:3,s1);                        TabelaAD1.Cells[5,i1]:=s1;
      TabelaAD1.Cells[7,i1]:=canal.mnemo;

      case canal.tipo_modulo of
        3 :begin
             canal.Unid:='C';
             canal.escala_v10:= fscal_termop0[canal.tp_termopar];
             canal.f_escala_Total:=canal.escala_v10;
           end;
        10:if (not canal.Gage_ok) then
           begin
             canal.VMaximo:=4*9.9/(c_bridge[canal.bridge]*ST9000_excit[canal.nexcita]*
                            g_gain[canal.nRack_ass,canal.nGanho]*canal.gage_factor0*1e-6);
             canal.VMaximo:=canal.VMaximo*canal.conv_factor;
             canal.escala_v10:=canal.VMaximo;
           end;
        IDS_AP814,IDS_AP815:
          begin
             canal.escala_v10:= 100000;
             canal.Unid:='ue';
          end;
        IDS_AP809:
          begin
            canal.Unid:='C';
            canal.escala_v10:= fscal_termop0[canal.tp_termopar];
            canal.f_escala_Total:=canal.escala_v10;
          end;
      end;

      TabelaAD1.Cells[8,i1]:=canal.unid;

      if (canal.tipo_modulo in [IDS_AP814,IDS_AP815]) then s1:='----------------------' else str(canal.escala_v10:10:3,s1);
      TabelaAD1.Cells[9,i1]:=s1;

      if (canal.tipo_modulo in [1,2,10,IDS_AP814,IDS_AP815]) then s1:=str_bridge0[canal.bridge] else s1:='------------';
      TAbelaAD1.cells [10,i1]:= s1;

      if (canal.tipo_modulo in [3,IDS_AP809]) then s1 := str_termop0[canal.tp_termopar] else s1 := '------------';
      TAbelaAD1.cells [11,i1]:= s1;

      TabelaAD1.Cells[12,i1]:= simounao[canal.remove_ofse_inicial];
    end
    else
    begin
      TabelaAD1.Cells[5,i1]:= '-----------';
      TabelaAD1.Cells[7,i1]:= '----------------------';
      TabelaAD1.Cells[8,i1]:= '----------------------';
      TabelaAD1.Cells[9,i1]:= '----------------------';
      TabelaAD1.Cells[10,i1]:= '-------------------';
      TabelaAD1.Cells[11,i1]:= '-----------------';
      TabelaAD1.Cells[12,i1]:= '-----------------';
    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.Valor_RCalib(cn0,n0: byte; var val1: single; var str1: string);
var r1:single;
    s1,s2:string;

begin
  with conf_system^.canais_ad[cn0].canal do
  begin
    r1:=rgage*conv_factor/(c_bridge[bridge]*gage_factor0*(rgage+r_calib[nRack_Ass,n0]))*1e6;

    if r1>9999 then s1:='****'
    else
      if r1>=1 then str(r1:4:0,s1)
      else
        if r1>=0.1 then str(r1:4:1,s1)
        else
          if r1>=0.01 then str(r1:4:2,s1)
          else str(r1:4:3,s1);

    str(n0:1,S2);
    s1:=s2+' <'+s1+'>';

    val1:=r1;
    str1:=s1;
  end;
end;

//********************************************************************
procedure TConfigurarAD1.Preparar_Param_Canal(cn1:integer);
var i1,i2,j2,tot1:integer;
    desc1,s1,s2:string;
    r1,m1:single;
    bool1:boolean;
begin

  if not conf_system^.canais_ad[cn1].ativo then
  begin
    CnfCanal.Visible:=false;
    CnfST9000.Visible:=false;
    exit;
  end;

  Mudando_listas:=true;

  with conf_system^.canais_ad[cn1].canal do
  begin

    str(conf_system^.canais_ad[cn1].Rack1:1,s1);   desc1:='Rack '+s1;
    str(conf_system^.canais_ad[cn1].Modulo1:1,s1); desc1:=desc1+' - Módulo '+s1;
    str(conf_system^.canais_ad[cn1].Canal_1:2,s1); desc1:=desc1+' - Canal '+s1;

//    cnfCanal.Visible:= (tipo_modulo in [1,2,3,4,5,7,9,IDS_AP801,IDS_AP801S6,IDS_AP809,IDS_AP810,IDS_AP814,IDS_AP815]) and conf_system^.canais_ad[cn1].ativo;  // o tipo ST9000 é 10;
    cnfCanal.Visible := (Tipo_Modulo<>10) and conf_system^.canais_ad[cn1].ativo;
    cnfST9000.Visible:= (tipo_modulo in [10]) and conf_system^.canais_ad[cn1].ativo;

    BtnAtualizaModulo.Visible:= tipo_modulo in [1,2,3,4,5,7,9];
    BtnAtualizaCanais.Visible:= tipo_modulo in [1,2,3,4,5,7,9];


    DescricaoCanal.Text:=nome;

    bool1:= Tipo_modulo in [1,2,IDS_AP810,IDS_AP814,IDS_AP815];
    Label1.Visible:= bool1;                               LstTipo.Visible       := bool1;
    Label6.Visible:= bool1;                               LstVExcitacao.Visible := bool1;
    LbVal2.Visible:= bool1;                               CWVal2.Visible        := bool1;

    Label31.Visible:=bool1;                               CSZero.Visible:=bool1;
    Label35.Visible:=bool1;                               LstCDec.Visible:=bool1;                                                                                                                    

    bool1:= (Tipo_modulo=5) or bool1;
    LbVal1.Visible:= bool1;                               CWVal1.Visible        := bool1;
    LbVal3.Visible:= bool1;                               CWVal3.Visible        := bool1;

    Label8.Visible:= Tipo_modulo in [1,2,5];              BloqRemoto.Visible    := Tipo_modulo in [1,2,5];
    Label30.Visible:=Tipo_modulo in [1,2,5];              LbGanho.Visible:=Tipo_modulo in [1,2,5];

    bool1:= Tipo_modulo in [1,2,5,IDS_AP801,IDS_AP801S6,IDS_AP809,IDS_AP810,IDS_AP814,IDS_AP810];
    Label7.Visible    := bool1;                           LstFiltro.Visible := bool1;

    LstTipo.clear;

    case tipo_modulo of
      1,2,
      IDS_AP810,
      IDS_AP814,
      IDS_AP815:
          begin        // AC - DC
            case  tipo_modulo of
              1:CnfCanal.Caption:=desc1+' (DC de 4 Canais) ';
              2:CnfCanal.Caption:=desc1 +' (AC de 4 Canais) ';
              IDS_AP810:CnfCanal.Caption:=desc1 +' (AP 810 - 8 Transd, 1/2 Ponte e 1/1 (completa))';
              IDS_AP814:CnfCanal.Caption:=desc1 +' (AP 814 - 8 SG 1/4 de ponte - 3W) ';
              IDS_AP815:CnfCanal.Caption:=desc1 +' (AP 815 - 8 Transd, 1/4 3W, 1/2 5W-6W, 1/1 6W)';
            end;

            Label1.Caption:='Tipo de Ponte';

            LstVExcitacao.Clear;
            if Aquisicao_Spectra then
            begin
              tot1:=7;
              for i1:=0 to tot1 do LstVExcitacao.Items.Add(str_Excitacao_DC1[i1+1]);
              for i1:=0 to 4 do  LstTipo.Items.Add(str_bridge1[i1]);
            end
            else
            begin
              LstFiltro.Clear;
              for i1:=0 to FILTER_AP8xx_TOTAL do LstFiltro.Items.Add(FILTER_AP8xx_VAL[i1]);
              if f_corte>FILTER_AP8xx_TOTAL then f_corte:=FILTER_AP8xx_TOTAL;

              for i1:=0 to 4 do LstTipo.Items.Add(AP8xx_TIPO[i1]);

              case Tipo_Modulo of
                IDS_AP810:
                  begin
                    for i1:=1 to 4 do LstVExcitacao.Items.Add(AP810_EXCITA[i1]);
                    LstTipo.Items[1]:='-------------------------';
                  end;

                IDS_AP814,
                IDS_AP815:
                  begin
                    for i1:=1 to 4 do LstVExcitacao.Items.Add(AP814B_EXCITA[i1]);
                    if (Tipo_Modulo=IDS_AP814) then
                    begin
                      LstTipo.Items[1]:='Gage 1/4 Ponte 3W';
                      if (bridge<>1) then bridge:=1;
                    end;
                  end;
              end;
              if excitacao>4 then excitacao:=4;
              if (bridge<0) or (bridge>4) then bridge:=0;
            end;

            LstFiltro.ItemIndex:=f_corte;
            LstTipo.ItemIndex:= bridge;
            LstVExcitacao.ItemIndex:=excitacao-1;

            bool1:=not (Tipo_Modulo in [IDS_AP814]);
            LbVal1.Enabled:=bool1;
            CWVal1.Enabled:=bool1;
            Label1.Enabled:=bool1;
            LstTipo.Enabled:=bool1;
            BloqRemoto.Enabled:=bool1;
            
            if conf_system^.canais_ad[cn1].bloq_remoto then BloqRemoto.ItemIndex:=1 else BloqRemoto.ItemIndex:=0;

            case bridge of
              0:begin
                  LbVal1.Caption:='F.Escala Transdutor';      CWVal1.Value:=f_escala_total;
                  LbVal2.Caption:='Sensibil. (mV/V)';         CWVal2.Value:=sensib;
                  CWVal1.Minimum:=0;                          CWVal1.Maximum:=999999;
                  CWVal2.Minimum:=0;                          CWVal2.Maximum:=99999;
                end;
              1..3:begin
                     LbVal1.Caption:='Resistência Gage';      cwVal1.value:=rgage;
                     LbVal2.Caption:='Gage Factor';           cwVal2.Value:=gage_factor0;
                     CWVal1.Minimum:=100;                     CWVal1.Maximum:=400;
                     CWVal2.Minimum:=1;                       CWVal2.Maximum:=4;
                   end;
              4:begin
                  LbVal1.Caption:='F.Escala Transdutor';      CWVal1.Value:=f_escala_total;
                  LbVal2.Caption:='Sensibil. (UE/V)';         CWVal2.Value:=sensib;
                  CWVal1.Minimum:=0;                          CWVal1.Maximum:=999999;
                  CWVal2.Minimum:=0;                          CWVal2.Maximum:=99999;
                end;
            end;
//            LbVal3.Caption:='Fator Multiplicativo';
            cwVal3.Value:= conv_factor;

            if (gage_gain<1) or (gage_gain>4) then gage_gain:=1;
            r1:=(ganho1/400)*ganho_dc1[gage_gain];   str(r1:10:1,s1);  LbGanho.Caption:=s1+' ';

            r1:= 100*zero1/32768;
            CSZero.Value:= r1;

            if Aquisicao_Spectra then  BtnCalibra.Value:=(conf_system^.canais_ad[cn1].Calib_ativa>0);
          end;
      3:begin          // temperatura
          CnfCanal.Caption:=desc1+' (Termopar de 12 Canais)';
          Label1.Caption:='Tp.Termopar';
          for i1:=0 to 4 do  LstTipo.Items.Add('Tipo '+str_termop1[i1]);
        end;
      4:CnfCanal.Caption:=desc1+' (Potenciométrico de 8 Canais)';
      5:begin
          CnfCanal.Caption:=desc1+' (F/V de 4 Canais)';
          LbVal1.Caption:='Val.Máximo Rotação';      CWVal1.Value:=f_escala_total;
          cwVal3.Value:= conv_factor;

          LstFiltro.ItemIndex:=f_corte;

          if (gage_gain<1) or (gage_gain>4) then gage_gain:=1;
          r1:=(ganho1/400)*ganho_dc1[gage_gain];   str(r1:10:1,s1);  LbGanho.Caption:=s1+' ';

          if conf_system^.canais_ad[cn1].bloq_remoto then BloqRemoto.ItemIndex:=1 else BloqRemoto.ItemIndex:=0;
        end;
      6:;       //PID
      7:CnfCanal.Caption:=desc1+' (Multiplexer de 10 Canais)';
      8:; // PID bancos
      9:CnfCanal.Caption:=desc1+' (Multiplexer de 16 Canais)';
      10:begin   //ST9000
           DescricaoST9000.Text:=nome;


           CnfST9000.Caption:=desc1+' (Módulo ST9000 de 16 Canais)';
           CWGage1.Value:=rgage;
           if bridge<1 then bridge:=1;
           LstPonte.ItemIndex:=bridge-1;

           case bridge of
             2:Comentario.Caption:='Atenção: para 1/2 ponte, o valor medido é a média da deformação dos 2 gages ativos.';
             3:Comentario.Caption:='Atenção: p/Pte Completa, o valor medido é a média da deformação dos 4 gages ativos.';
             else comentario.Caption:='';
           end;

           LstCriterio.ItemIndex:=nCriterio;

           CWGageFactor.Value:=Gage_Factor0;
           CWFatorMult.Value:=conv_factor;
           if conf_system^.canais_ad[cn1].bloq_remoto then LstBloq.ItemIndex:=1 else LstBloq.ItemIndex:=0;

           if nRack_ass=0 then nRack_ass:=1;

           r1:=rgage*conv_factor/(c_bridge[bridge]*gage_factor0*(rgage+r_calib[nRack_ass,nResCalib]))*1e6;

//           VMaximo:=4*c_bridge[bridge]*9.9/(ST9000_excit[nexcita]*g_gain[nRack_ass,nGanho]*gage_factor0*1e-6);
           VMaximo:=4*9.9/(c_bridge[bridge]*ST9000_excit[nexcita]*g_gain[nRack_ass,nGanho]*gage_factor0*1e-6);
           VMaximo:=VMaximo*conv_factor;

           m1:=0.95*VMaximo;
           if r1>m1 then
           begin
             i2:=1;
             for j2:=1 to 4 do
             begin
               r1:=rGage*conv_factor/(c_bridge[bridge]*gage_factor0*(rGage+r_calib[nRack_ass,j2]))*1e6;
               if r1>m1 then break else i2:=j2;
             end;

             if nREsCalib<>i2 then
             begin
               nResCalib:=i2;
               gage_ok:=false;
               SerialST9000.SerialRack[nRack_ass].ST9000_Configurar_Canal(cn1);
             end;
           end;

           Valor_RCalib(cn1,nResCalib,r1,s1);

           if (aux_int0<40) then aux_int0:=40;
           if (aux_int0>800) then aux_int0:=800;

           VMaximo:=4*9.9/(c_bridge[bridge]*ST9000_excit[nExcita]*g_gain[nRAck_ass,nGanho]*gage_factor0*1e-6);
           VMaximo:=VMaximo*conv_factor;

           CWMaximo.Value:= VMaximo;
           CWFiltro.Value:= aux_int0;

           // acertando as listas

           for i1:=1 to 8 do
           begin
             str(i1:1,s1);  str(g_gain[nRack_ass,i1]:5,s2); LstGanho.Items[i1-1]:=s1+' ('+s2+')';
           end;

           for i1:=1 to 4 do
           begin
             Valor_RCalib(cn1,i1,r1,s1);
             LstResCalib.Items[i1-1]:=s1;
           end;

           BtnCalibra.Value:=false;
           BtnCalNeg.Value:=false;
           case conf_system^.canais_ad[cn1].Calib_ativa of
             1:BtnCalibra.Value:=true;
             2:BtnCalNeg.Value:=true;
           end;

           LstGanho.ItemIndex:= nGanho-1;
           LstExcitacao.ItemIndex:= nexcita-1;
           LstResCalib.ItemIndex:= nResCalib-1;

         end;
      IDS_AP801,IDS_AP801S6,IDS_AP809:
        begin
          CnfCanal.Caption:=desc1+' (AP801 - Multiplexer de 8 canais pré amplificados)';
          LstFiltro.Clear;
          for i1:=0 to FILTER_AP8xx_TOTAL do LstFiltro.Items.Add(FILTER_AP8xx_VAL[i1]);
          if f_corte>FILTER_AP8xx_TOTAL then f_corte:=FILTER_AP8xx_TOTAL;
          LstFiltro.ItemIndex:=f_corte;
        end;
    end;
  end;

  Mudando_Listas:=false;
end;



//********************************************************************
//********************************************************************
procedure TConfigurarAD1.Preparar_Grupo_ST9000;
const aux_s1:array[false..true] of string[6] = ('Conect','Descon');
      aux_cl:array[false..true] of TColor    = (clBtnFace,ClLime);

begin
  GroupCalSt9000.Visible:= (Total_Mux>0);
  GroupST9000.Visible:=(Total_Mux>0);

  Stat1.Enabled:=(Total_Mux>0);    BtnConecta1.Enabled:=(Total_Mux>0);
  Stat2.Enabled:=(Total_Mux>1);    BtnConecta2.Enabled:=(Total_Mux>1);
  Stat3.Enabled:=(Total_Mux>2);    BtnConecta3.Enabled:=(Total_Mux>2);
  Stat4.Enabled:=(Total_Mux>3);    BtnConecta4.Enabled:=(Total_Mux>3);


  Stat1.Color:= aux_cl[conf_ST9000^[1].RackOk];  BtnConecta1.Caption:=aux_s1[conf_ST9000^[1].RackOk];;
  Stat2.Color:= aux_cl[conf_ST9000^[2].RackOk];  BtnConecta2.Caption:=aux_s1[conf_ST9000^[2].RackOk];;
  Stat3.Color:= aux_cl[conf_ST9000^[3].RackOk];  BtnConecta3.Caption:=aux_s1[conf_ST9000^[3].RackOk];;
  Stat4.Color:= aux_cl[conf_ST9000^[4].RackOk];  BtnConecta4.Caption:=aux_s1[conf_ST9000^[4].RackOk];;

end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.preparar_Campos_janela;
var i1:integer;

begin

  if Total_Mux=0 then PanelCalib.Height:= 106 // sem possiveis ST9000
  else PanelCalib.Height:= 191;

  Acertar_Racks_ST9000;

  Preparar_Grupo_ST9000;


  for i1:=1 to Total_Canais_Detectados do preparar_linha_tabela1(i1);
  
  TabelaAD1.RowCount:=Total_Canais_Detectados;

  Preparar_Param_Canal(TabelaAD1.row+1);

end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.Preparar_Janela;
var i1,n1:integer;
begin
  n1:=SerialST9000.Total_Racks;
  GroupST9000.Visible:= (n1>0);
  BtnConecta1.Enabled:=false;    Stat1.Enabled:=false;   Stat1.Color:=clBtnFace;
  BtnConecta2.Enabled:=false;    Stat2.Enabled:=false;   Stat2.Color:=clBtnFace;
  BtnConecta3.Enabled:=false;    Stat3.Enabled:=false;   Stat3.Color:=clBtnFace;
  BtnConecta4.Enabled:=false;    Stat4.Enabled:=false;   Stat4.Color:=clBtnFace;

  for i1:=1 to n1 do
  begin
    case i1 of
      1:begin
          BtnConecta1.Enabled:=true;
          Stat1.Enabled:=true;
          if Conf_ST9000^[1].RackOk then Stat1.Color:=clgreen;
        end;
      2:begin
          BtnConecta2.Enabled:=true;
          Stat2.Enabled:=true;
          if Conf_ST9000^[2].RackOk then Stat2.Color:=clgreen;
        end;
      3:begin
          BtnConecta3.Enabled:=true;
          Stat3.Enabled:=true;
          if Conf_ST9000^[3].RackOk then Stat3.Color:=clgreen;
        end;
      4:begin
          BtnConecta4.Enabled:=true;
          Stat4.Enabled:=true;
          if Conf_ST9000^[4].RackOk then Stat4.Color:=clgreen;
        end;
    end;
  end;

  preparar_campos_janela;
  if not Aquisicao_Spectra then
  begin
    BtnCalibra.OnText:= 'Parar Amost';
    BtnCalibra.OffText:='Amostra Val';
    BtnCalibra.Hint:='Inicar e suspender a amostragem dos valores dos canais';
    BtnCalibra.ShowHint:=true;
    BtnCalibra.Value:=false;
  end;

  TabelaAD1.row:=0;  TabelaAD1.col:=6;  TabelaAD1.Options:=TabelaAD1.Options-[goediting];

end;


//********************************************************************
//********************************************************************

function TConfigurarAD1.executar(var glb1:boolean):boolean;
var i1,i2:integer;
begin
//  if SemRack then exit;

  Mudando_Listas:=false;
  
  executar:=false;
  CnfCanal.visible:=false;
  CnfST9000.Visible:=false;


  new(sv_cnf);
  sv_cnf^:=conf_system^;

  for i1:=1 to 4 do
  begin
    if conf_ST9000^[i1].tp_resist>1 then conf_ST9000^[i1].tp_resist:=0;
    if conf_ST9000^[i1].tp_ganho>1 then conf_ST9000^[i1].tp_ganho:=0;

    for i2:=1 to 4 do r_calib[i1,i2]:=ST9000_calib[conf_ST9000^[i1].tp_resist,i2];       { 0.1% }
    for i2:=1 to 8 do g_gain [i1,i2]:=ST9000_gain[conf_ST9000^[i1].tp_ganho,i2];
  end;


  Preparar_Janela;

  no_timer:=false;
  glb_ativo:=glb1;
  FirstTimer:=true;

//  Inicializar_Controle_Aquisicao;

  Timer1.Enabled:=true;

  showModal;

  Timer1.Enabled:=false;

  Terminar_Controle_Aquisicao;

  if ModalResult=MrOk then
  begin
    Executar:=true;
    AcertaValoresTabela1;
  end
  else conf_system^:=sv_cnf^;

  if Aquisicao_Spectra then configurar_canais_rack
  else
  begin
    DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
    crono(0);
    Configurar_Canais_Rack_HBM;
    crono(-1);
  end;
  dispose(sv_cnf);

  Glb1:=BtnGlobal.Value;
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.AcertaValoresTabela1;
var s1:string;
    AtuCol1,AtuRow1,i1,i2,i3,n1:integer;
    r1:single;
    config1:boolean;
begin
  AtuCol1:=TabelaAD1.col;
  AtuRow1:=TabelaAD1.Row+1;

  if not conf_system^.canais_AD[AtuRow1].ativo then exit;

  s1:=TabelaAD1.Cells[AtuCol1,AtuRow1-1];

  config1:=false;
  with conf_system^.canais_AD[AtuRow1] do
  begin
    case AtuCol1 of
      5:if Converte_string_inteiro(s1,i1) then
        begin
          if i1>128 then i1:=128;

          if i1<>seq_ad then
          begin
          { verificar a sequencia }
            n1:=0;
            for i3:=1 to MAX_CANAIS_AD do
              if Conf_system^.canais_AD[i3].ativo then inc(n1);

            if n1>0 then
            begin
              if i1>n1 then i1:=n1;

              i2:=0;
              for i3:=1 to MAX_CANAIS_AD do
                if (Conf_system^.canais_AD[i3].seq_ad=i1) and (Conf_system^.canais_AD[i3].ativo) and (i3<>AtuRow1) then
                begin
                  i2:=i3;
                  break;
                end;
              if (i2>0) then
              begin
                Conf_system^.canais_AD[i2].seq_ad:=seq_ad;
                str(seq_ad:3,s1);                        TabelaAD1.Cells[10,i2-1]:=s1;
              end;
              seq_ad:=i1;
              str(seq_ad:3,s1);
            end;
          end;
        end;
      7:if (canal.mnemo<>s1) then
        begin
          config1:= (canal.mnemo<>s1);
          canal.mnemo:=s1;
        end;
      8:if  canal.unid<>s1 then
        begin
          config1:= (canal.unid<>s1);
          canal.unid :=s1;
        end;
      9:if (not (canal.tipo_modulo in [IDS_AP814])) then
        begin
        if Converte_string_real(s1,r1) then
          begin
            if r1>999999 then r1:=999999;
            if r1<0.01 then r1:=0.01;
            if abs(canal.escala_v10-r1)>1e-2 then
            begin
              config1:= abs(canal.escala_v10-r1)>1e-3;
              canal.escala_v10:=r1;
              if ((canal.tipo_modulo in [1,2]) and (Canal.bridge in [1..3])) or
                 ((canal.tipo_modulo = IDS_AP810) and (Canal.bridge in [0..4])) then canal.f_escala_total:=r1;
              checa_escala_util(AtuRow1);

              str(canal.escala_v10:10:3,s1);

              disp_lim[1]:=canal.escala_v10*canal.conv_factor;
              disp_lim[2]:=-canal.escala_v10*canal.conv_factor;
            end;
          end;
        end;
    end;
    TabelaAD1.Cells[AtuCol1,AtuRow1-1]:=s1;

    if canal.tipo_modulo=10 then
    begin
      canal.nome:=DescricaoST9000.Text;
      Canal.Gage_Factor0:=CWGageFactor.Value;
      Canal.conv_factor:=CWFatorMult.Value;
      canal.rgage:=CWGage1.Value;
    end
    else
    begin
      canal.nome:=DescricaoCanal.Text;
    end;



    if config1 then preparar_configurar_canal(TabelaAD1.Row+1,true);


  end;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.alterar_canal_ativo;
var i1,i2,n1:integer;
    s1:string;

    ADTot:integer;
    ADSeq:integer_arr128;

begin
   with conf_system^.canais_AD[TabelaAD1.Row+1] do
   begin
     if canal.tipo_modulo>0 then
     begin
       ativo:= not ativo;

       if BtnGlobal.Value then  // global Ativo
       begin
         n1:=TipoAtivoGlobal.executar(ativo);
         if n1>0 then
         begin
           if n1=1 then  // Ativar/destivar os canais do modulo
           begin
             for i1:=1 to Total_Canais_Detectados do
             begin
               if (conf_system^.canais_ad[i1].Rack1=rack1) and (conf_system^.canais_ad[i1].Modulo1=Modulo1) then
               begin
                 conf_system^.canais_ad[i1].ativo:=ativo;
//                 preparar_linha_tabela1(i1);
                 preparar_configurar_canal(i1,true);
               end;
             end;
           end
           else
           begin
             for i1:=1 to Total_Canais_Detectados do
             begin
               conf_system^.canais_ad[i1].ativo:=ativo;
//               preparar_linha_tabela1(i1);
               preparar_configurar_canal(i1,true);

             end;
           end;
         end;
       end;

       TabelaAD1.Cells[6,TabelaAD1.Row]:=simounao[ativo];

       // acertar a sequencia de aquisicao

       ADTot:=0;
       fillchar(ADSeq,sizeof(ADSeq),0);
       for i1:=1 to MAX_CANAIS_AD do
         if (conf_system^.canais_AD[i1].ativo) then
         begin
           inc(ADTot);
           ADSeq[ADTot]:=i1;
           conf_system^.canais_AD[i1].seq_ad:=ADTot;
         end;

       preparar_configurar_canal(TabelaAD1.Row+1,true);

       for i1:=1 to MAX_CANAIS_AD do
         if (conf_system^.canais_AD[i1].ativo) then
         begin
           str(conf_system^.canais_AD[i1].seq_ad:3,s1);
           TabelaAD1.Cells[5,i1-1]:=s1;
         end;
       Preparar_Param_Canal(TabelaAD1.Row+1);

       ControleAquisicao.Preparar_Seq_AD(ADTot,ADSeq);

     end;
   end;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.alterar_Remove_offset;
begin
   with conf_system^.canais_AD[TabelaAD1.Row+1].canal do
   begin
     remove_ofse_inicial:= not remove_ofse_inicial;
     TabelaAD1.Cells[12,TabelaAD1.Row]:=simounao[remove_ofse_inicial];
   end;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.alterar_tp_termopar(tp1: byte);
begin
(*  28/01/2002 @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@


    if BtnGlobal.Value then
  begin
    for i1:=0 to MAX_CANAIS_AD-1 do
      with conf_system^.canais_AD[i1+1] do
      begin
        if ativo and (canal.tipo_modulo =3) then canal.tp_termopar:=tp1;
      end;
    configurar_canais_rack;
    preparar_campos_janela;
  end
  else *)

  begin
    conf_system^.canais_AD[TabelaAD1.Row+1].canal.tp_termopar:=tp1;
    preparar_configurar_canal(TabelaAD1.Row+1,true);
  end;
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.alterar_tipo_termopar;
begin
   with conf_system^.canais_AD[TabelaAD1.Row+1].canal do
   begin
     if tp_termopar=4 then tp_termopar:=0 else inc(tp_termopar);
     TabelaAD1.Cells [11,TabelaAD1.Row] := str_termop0[tp_termopar];
   end;
end;

//********************************************************************
//********************************************************************


procedure TConfigurarAD1.TabelaAD1Moved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  AcertaValoresTabela1;
  Preparar_Param_Canal(TabelaAD1.row+1);
 //
end;

//********************************************************************
//********************************************************************
// ok
procedure TConfigurarAD1.TabelaAD1DblClick(Sender: TObject);
var bool1:boolean;
begin
  if (not conf_system^.canais_AD[TabelaAD1.Row+1].ativo) and (TabelaAD1.col<>6) then exit;
  bool1:= conf_system^.canais_AD[TabelaAD1.Row+1].canal.Tipo_modulo in [1,2,10];

  case TabelaAD1.col of
    6:Alterar_canal_ativo;
    10:if bool1 then
       begin
         TransdutorTipo11.Visible:= conf_system^.canais_AD[TabelaAD1.Row+1].canal.Tipo_modulo in [1,2];
         TransdutorTipo21.Visible:= conf_system^.canais_AD[TabelaAD1.Row+1].canal.Tipo_modulo in [1,2];
         PopupTipo.Popup(mouse.CursorPos.x,mouse.CursorPos.y);  // alterar tipo de transdutor
       end;
    11:if (conf_system^.canais_AD[TabelaAD1.Row+1].canal.Tipo_modulo in [3,IDS_AP809]) then
       begin
         TipoR1.Enabled := (conf_system^.canais_AD[TabelaAD1.Row+1].canal.Tipo_modulo<>IDS_AP809);
         PopupTermopar.Popup(mouse.CursorPos.x,mouse.CursorPos.y)
       end;
    12:Alterar_Remove_offset;
  end;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.TabelaAD1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=false;
  Case TabelaAD1.col of
    5:begin
        if (key in ['0'..'9']) then
        begin
          if length(tabelaAD1.cells[10,TabelaAD1.Row])>4 then bool1:=true
        end
        else
        begin
          if (ord(key)>31) then bool1:=true
          else if key=#13 then AcertaValoresTabela1;
        end;
      end;
    6:if (key in [' ',#13]) then Alterar_canal_ativo;
    7,8:if ord(key)>31 then
         begin
           if length(tabelaAD1.cells[TabelaAD1.Col,TabelaAD1.Row])>15 then bool1:=true
         end;
    9:begin
        if (key in ['0'..'9',',','.','e','E','+','-']) then
        begin
          if length(tabelaAD1.cells[9,TabelaAD1.Row])>11 then bool1:=true
        end
        else
        begin
          if (ord(key)>31) then bool1:=true
          else if key=#13 then AcertaValoresTabela1;
        end;
      end;
    10:if (key in [' ',#13]) then ;               // tipo de ponte
    11:if (key in [' ',#13]) then ;               // tipo termopar
    12:if (key in [' ',#13]) then Alterar_Remove_offset;
  end;
  if bool1 then
  begin
    key:=#0;
    beep;
  end;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.TabelaAD1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var bool1:boolean;
begin
  bool1:= (Acol in [5,7..9]) and conf_system^.canais_AD[ARow+1].ativo;

  if (conf_system^.canais_ad[TabelaAD1.Row+1].canal.tipo_modulo in [10,IDS_AP814]) and (ACol = 9)  then bool1:=false;
  if (conf_system^.canais_ad[TabelaAD1.Row+1].canal.tipo_modulo in [ 3,IDS_AP809]) and (ACol = 8)  then bool1:=false;

  if bool1 then TabelaAD1.Options:=TabelaAD1.Options+[goediting]
  else TabelaAD1.Options:=TabelaAD1.Options-[goediting];

  AcertaValoresTabela1;

  Preparar_Param_Canal(ARow+1);
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.LerSalvarConfiguracao(Sender: TObject);
var opt1,i1,i2:integer;
    fl1:file;
    fn1,name1:shortstring;
    cont1:boolean;
    cn1:ptr_reg_configuracao;
begin
  opt1:= (Sender as TBitBtn).tag;

  if opt1=0 then
  begin
    OpenDialog1.FileName:='*.CNF';
    OpenDialog1.Title:='Selecionar Arquivo de Configuração';
    cont1:=OpenDialog1.Execute;
    fn1:=OpenDialog1.FileName;
  end
  else
  begin
    SaveDialog1.FileName:='*.CNF';
    SaveDialog1.Title:='Nome do Arquivo para gravar a Configuração';
    cont1:=SaveDialog1.Execute;
    fn1:=SaveDialog1.FileName;
  end;

  if cont1 then
  begin
    name1:=ChangeFileExt(fn1,'.CNF');
    if (opt1=0) then
    begin
      if not reset_file(fl1,name1,true) then exit;
    end
    else
      if not rewrite_file(fl1,name1,true) then exit;

    new(cn1);
    if (opt1=0) then blockread(fl1,cn1^,sizeof(cn1^))
    else
    begin
      cn1^:=conf_system^;
      blockwrite(fl1,cn1^,sizeof(cn1^));
    end;

    i1:=ioresult;
    if i1>0 then mensagem_erro(i1,name1,'')
    else
    begin
      if opt1=0 then
      begin
        conf_system^:=cn1^;

        Ler_Configuracao_Rack;   // acerto o tipo de modulos atuais
        configurar_canais_rack;  // configura os modulos

        Total_Mux:=0;
        for i1:=1 to TotalRacks_ST7000 do
          for i2:=0 to 7 do
            if (cpu_e2p[Rack_Ass[i1]-1].tipo[i2] in [9]) and (Total_Mux<4) then inc(Total_Mux);

        Preparar_campos_janela;

      end;
    end;
    dispose(cn1);
  end;
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.SelecionarTipoTransdutor(Sender: TObject);
var tp1:integer;
begin
  tp1:= (Sender as TMenuItem).tag;

(* 28/01/2002  @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

  if BtnGlobal.Value then
  begin
    for i1:=0 to MAX_CANAIS_AD-1 do
      with conf_system^.canais_AD[i1+1] do
      begin
        if ativo and (canal.tipo_modulo in [1,2,10]) then canal.bridge:=tp1
      end;

    configurar_canais_rack;
    preparar_Campos_janela;
  end
  else*)
  
  begin
    conf_system^.canais_AD[TabelaAD1.Row+1].canal.bridge:=tp1;
    preparar_configurar_canal(TabelaAD1.Row+1,true);
  end;
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.SelecionarTipoTermopar(Sender: TObject);
var tp1:integer;
begin
  tp1:= (Sender as TMenuItem).tag;
  alterar_tp_termopar(tp1);
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.Timer1Timer(Sender: TObject);
var dat1:single_arr128;
    s1:string;
    i1,cd1:integer;
    r1,r2:single;
begin
  if no_timer then exit;
  if not Aquisicao_Spectra then
    if not BtnCalibra.Value then exit;

  no_timer:=true;
  if Aquisicao_Spectra then ControleAquisicao.Ler_dados_AD(dat1)  // ;dat1:= ad_val
  else
  begin
//    IniciarAquisicaoHBM(300,0); end
    Ler_Dados_HBM;
    LerDadosHBM(dat1);
//    TerminarAquisicaoHBM;
  end;

  for i1:=1 to 128 do
  begin
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        if Aquisicao_Spectra then
        begin
          r1:=dat1[i1];
          if (canal.tipo_modulo =3) then
          begin
            r2:=conv_volt_temper_real(canal.tp_termopar,r1);
            cd1:=1;
          end
          else
          begin
            r2:=r1*canal.escala_v10*canal.conv_factor;
            cd1:=3;
          end;
          str(r1*10:10:2,s1);    TabelaAD1.Cells[3,i1-1]:=s1;
          str(r2:10:cd1,s1);
        end
        else
        begin
          r2:=dat1[i1];
          str(r2:10:3,s1);
        end;

        TabelaAD1.Cells[4,i1-1]:=s1;
      end;
    end;
  end;
  no_timer:=false;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.AplicarAutoBalance(Glb0: boolean; cn1: integer);
var i1,n1:integer;
begin
  if Aquisicao_Spectra then
  begin
    if Glb0 then
    begin

      for i1:=1 to TotalRacks_ST7000 do
         Aplicar_AutoBalance(Rack_Ass[i1],1,1,Glb0);

      SerialST9000.Autobalance(1,true);

      n1:=0;
      for i1:=1 to MAX_CANAIS_AD_ATIVOS do
        if conf_system^.canais_ad[i1].canal.tipo_modulo in [1,2,5] then inc (n1);

      sleep(n1*800);

      for i1:=1 to MAX_CANAIS_AD_ATIVOS do ler_zero_Canal(i1);

//      Atualizar_Autobalance(true,0);
    end
    else
    begin
      with conf_system^.canais_ad[cn1] do
      begin
        if not ativo then exit;


        if bloq_remoto then mensagem_erro(765,'Canal Bloqueado na Configuracao.','')
        else
        begin
          if canal.tipo_modulo=10 then
          begin
            if canal.nRack_ass>0 then SerialST9000.Autobalance(cn1,false);
          end
          else
          begin
            Aplicar_AutoBalance(rack1,modulo1,canal_1,BtnGlobal.Value);

            sleep(800);
            ler_zero_Canal(cn1);
//            Atualizar_Autobalance(false,cn1);
          end;
        end;
      end;
    end;
  end
  else
  begin
    if Glb0 then i1:=0 else i1:=cn1;
    AplicarAutobalanceHBM(i1);
  end;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnAutoBalClick(Sender: TObject);
begin
  if Aquisicao_Spectra then
  begin
    if BtnCalibra.Value then
      if not confirmar_acao('Calibracao Aplicada.','','Continua Balanceamento?') then exit;

//    adt1.suspend;
    no_timer:=true;

{  if BtnGlobal.Value then
  begin
    for i1:=1 to Total_lin do AplicarAutoBalance(false,ad_ass[i1]);
  end
  else AplicarAutoBalance(BtnGlobal.Value,ad_ass[TabelaAD1.Row+1]);
}
    AplicarAutoBalance(BtnGlobal.Value,TabelaAD1.Row+1);
    csZero.Value:= 100*conf_system^.canais_ad[TabelaAD1.Row+1].canal.zero1/32768;

    no_timer:=false;
//    adt1.Resume;
  end
  else
  begin
    Timer1.Enabled:=false;
    AplicarAutoBalance(BtnGlobal.Value,TabelaAD1.Row+1);

    Timer1.Enabled:=true;
  end;
end;


//********************************************************************
//********************************************************************

procedure TConfigurarAD1.preparar_configurar_canal(cn1:integer; bool1:boolean);
begin
  No_Timer:=true;  //  delay_joao(50);    // para garantir que nao estou no timer

  if (Aquisicao_Spectra) then configurar_canal(cn1,bool1)
  else
  begin
    if BtnCalibra.Value then
    begin
      Timer1.Enabled:=false;
      TerminarAquisicaoHBM;
    end;

    ConfigurarCanalHBM (cn1);

    if BtnCalibra.Value then
    begin
      PrepararAquisicaoHBM;
      IniciarAquisicaoHBM(30,0);
      sleep(500);
      Timer1.Enabled:=true;
    end;
  end;

  preparar_linha_tabela1(cn1);
  Preparar_Param_Canal(cn1);

  No_Timer:=false;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.Atualizar_Autobalance(glb0:boolean; cn1:integer);
begin
  if Glb0 then Ler_Registro_Racks(false)
  else
  begin
    with conf_system^.canais_ad[cn1] do rd_e2p_cfg(rack1-1,modulo1-1);
  end;
end;

//********************************************************************
//********************************************************************

procedure TConfigurarAD1.AplicarCalibracao(Cal0:byte; Glb0:boolean; cn1:integer);
var i1:integer;
begin
  if Glb0 then
  begin
    for i1:=1 to MAX_CANAIS_AD_ATIVOS do
      if conf_system^.canais_ad[i1].canal.tipo_modulo in [1,2,10] then
        conf_system^.canais_ad[i1].Calib_ativa:=Cal0;

    for i1:=1 to TotalRacks_ST7000 do Aplicar_Calibracao_ST7000(Rack_Ass[i1],1,1,(Cal0>0),true);

    SerialST9000.Aplicar_Calibracao(1,cal0,true);

  end
  else
  begin
    if cn1=0 then exit;

    with conf_system^.canais_ad[cn1] do
    begin
      if ativo then
      begin
        if bloq_remoto then mensagem_erro(765,'Canal Bloqueado na Configuracao.','')
        else
        begin
          if canal.tipo_modulo in [1,2,10] then Calib_ativa:=Cal0;

          if canal.tipo_modulo=10 then SerialST9000.Aplicar_Calibracao(cn1,cal0,false)
          else
          begin
            if ((canal.tipo_modulo in [1,2]) and (canal.bridge<>4)) then
              Aplicar_Calibracao_ST7000(rack1,modulo1,canal_1,(Cal0>0),true);
          end;
        end;
      end;
    end;
  end;
end;




//********************************************************************
//********************************************************************

procedure TConfigurarAD1.BtnST9000Click(Sender: TObject);
var i1,i2:integer;
begin
  Timer1.Enabled:=false;

  // pedir senha
  if Senha1.executar then
  begin

    SerialST9000.executar;

    for i1:=1 to 4 do
    begin
      for i2:=1 to 4 do r_calib[i1,i2]:=ST9000_calib[conf_ST9000^[i1].tp_resist,i2];       { 0.1% }
      for i2:=1 to 8 do g_gain [i1,i2]:=ST9000_gain[conf_ST9000^[i1].tp_ganho,i2];
    end;

    Preparar_Param_Canal(TabelaAD1.row+1);
  end;

  Timer1.Enabled:=true;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnCalibraClick(Sender: TObject);
var cn1,opt1:integer;
begin
  if Aquisicao_Spectra then // botao é calibracao mesmo
  begin

    cn1:=TabelaAD1.Row+1;

    if BtnCalibra.Value then opt1:=1 else opt1:=0;

    if Aquisicao_Spectra then AplicarCalibracao(opt1,BtnGlobal.Value,cn1)
    else AplicarCalibracaoHBM(cn1,BtnGlobal.value,opt1);

    BtnCalibra.Value:=(conf_system^.canais_ad[cn1].Calib_ativa=1);
    BtnCalNeg.Value :=(conf_system^.canais_ad[cn1].Calib_ativa=2);
  end
  else
  begin
    if BtnCalibra.Value then
    begin
      DialogoUtil.msg1.Caption:='Por Favor, Aguarde. Configurando Canais HBM';
      crono(0);
      PrepararAquisicaoHBM;
      IniciarAquisicaoHBM(30,0); // ativar aquisicao
      crono(-1);
    end
    else TerminarAquisicaoHBM; //suspender Aquisicao
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnGlobalClick(Sender: TObject);
var i1:integer;
begin
  if Aquisicao_Spectra then
  begin
    if BtnCalibra.Value then // vou cancelar a calibracao
    begin
      BtnCalibra.Value:=false;
      AplicarCalibracao(0,not BtnGlobal.Value,TabelaAD1.Row+1);
    end;

    for i1:=1 to TotalRacks_ST7000 do
      Acionar_Global(Rack_ASS[i1],BtnGlobal.Value);
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.TabelaAD1DrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
//  if (ACol>4) and (not ((State = [gdSelected]) or (State = [gdSelected,gdFocused])))then

  if ACol<5 then TabelaAD1.Canvas.font.style:= [fsBold] else TabelaAD1.Canvas.font.style :=[];

  if (not ((State = [gdSelected]) or (State = [gdSelected,gdFocused])))then
  begin
    with conf_system^.canais_ad[ARow+1] do
    begin
      if (canal.tipo_modulo>0) and (ARow<MAX_CANAIS_AD) then
      begin
  //      TabelaAD1.Canvas.Font.Color:=clRed;
        TabelaAD1.Canvas.brush.Color:=mod_color[modulo1];
        TabelaAD1.Canvas.TextRect(Rect,Rect.Left,Rect.Top,TabelaAD1.Cells[aCol,aRow]);

      end;
    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.Acertar_Racks_ST9000;
var n1,i1,i2,i3:integer;
begin
  for i1:=1 to MAX_CANAIS_AD do
    conf_system^.canais_ad[i1].canal.nRack_Ass:=0;

  n1:=0;
  for i1:=1 to TotalRacks_ST7000 do
    for i2:=0 to 7 do
      if (cpu_e2p[Rack_Ass[i1]-1].tipo[i2] in [7,9,10]) and (n1<4) then
      begin
        inc(n1);
        for i3:=1 to MAX_CANAIS_AD do
          with conf_system^.canais_ad[i3] do
          begin
            if (((Rack1)=i1) and ((Modulo1-1)=i2)) then
            begin
              if conf_ST9000^[n1].RackOk  then
              begin
                canal.nRack_ass:=n1;
                canal.tipo_modulo:=10;
                canal.type_ST9000:=1;
                canal.gage_ok:=false;
              end
              else
              begin
                canal.nRack_ass:=0;
                canal.tipo_modulo:=9;
              end;
            end;
          end;
      end;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnConecta1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var n0:integer;
begin
  n0:=(Sender as TBitBtn).tag;

  if conf_ST9000^[n0].RackOk then SerialST9000.Fechar_Rack(n0) else SerialST9000.Detectar_Rack(n0);

  Acertar_Racks_ST9000;

  preparar_Campos_janela;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.LstTipoChange(Sender: TObject);
var cn1:integer;
begin
  if mudando_listas then exit;
  cn1:=TabelaAD1.row+1;
  with conf_system^.canais_ad[cn1].canal do
  begin
    case tipo_modulo of
      1,2,IDS_AP810,IDS_AP815:
        begin
          if not ((tipo_modulo = IDS_AP810) and (LstTipo.ItemIndex=1)) then bridge:=LstTipo.ItemIndex;
        end;
      3:tp_termopar:=LstTipo.ItemIndex;
      10:bridge:=LstPonte.ItemIndex+1;
    end;
    if tipo_modulo in [1,2,3,10,IDS_AP810,IDS_AP815] then preparar_configurar_canal(cn1,true);
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.LstFiltroChange(Sender: TObject);
var i1:integer;
    is_HBM:boolean;
begin
  if mudando_listas then exit;
  with conf_system^.canais_ad[TabelaAD1.row+1] do
  begin
    is_HBM:= canal.tipo_modulo in [IDS_AP801,IDS_AP801S6,IDS_AP809,IDS_AP810,IDS_AP814,IDS_AP815];
    if (canal.tipo_modulo in [1,2,5]) or is_HBM then
    begin
      canal.f_corte:=LstFiltro.ItemIndex;
      preparar_configurar_canal(TabelaAD1.row+1,true);
      if is_HBM then // todos os canais do módulo tem a mesma freq de corte - HBM
      begin
        for i1:=1 to MAX_CANAIS_AD do
        begin
          if ((Rack1=conf_system^.canais_ad[i1].Rack1) and (Modulo1=conf_system^.canais_ad[i1].Modulo1)) then
            conf_system^.canais_ad[i1].canal.f_corte:=LstFiltro.ItemIndex;
        end;
      end;
    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.LstVExcitacaoChange(Sender: TObject);
var i1:integer;
    is_HBM:boolean;
begin
  if mudando_listas then exit;
  with conf_system^.canais_ad[TabelaAD1.row+1] do
  begin
    is_HBM:= canal.tipo_modulo in [IDS_AP809,IDS_AP810,IDS_AP814,IDS_AP815];
    if (canal.tipo_modulo in [1,2]) or is_HBM then
    begin
      canal.excitacao:=LstVExcitacao.ItemIndex+1;
      preparar_configurar_canal(TabelaAD1.row+1,true);
      if is_HBM then // todos os canais do módulo tem a mesma excitação - HBM
      begin
        for i1:=1 to MAX_CANAIS_AD do
        begin
          if ((Rack1=conf_system^.canais_ad[i1].Rack1) and (Modulo1=conf_system^.canais_ad[i1].Modulo1)) then
            conf_system^.canais_ad[i1].canal.excitacao:=LstVExcitacao.ItemIndex+1;
        end;
      end;

    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BloqRemotoChange(Sender: TObject);
begin
  if mudando_listas then exit;
  with conf_system^.canais_ad[TabelaAD1.row+1] do
  begin
    if canal.tipo_modulo in [1,2,5] then Bloq_remoto:=(BloqRemoto.ItemIndex=1);
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.LstChange(Sender: TObject);
begin
  if mudando_listas then exit;
  with conf_system^.canais_ad[TabelaAD1.row+1].canal do
  begin
    Case (Sender as TComboBox).tag of
      1:nCriterio:=LstCriterio.ItemIndex;
      2:conf_system^.canais_ad[TabelaAD1.row+1].bloq_remoto := LstBloq.ItemIndex=1;
      3:nGanho := LstGanho.ItemIndex+1;
      4:nexcita := LstExcitacao.ItemIndex+1;
      5:nResCalib := LstResCalib.ItemIndex+1;
    end;
  end;
  with conf_system^.canais_ad[TabelaAD1.row+1] do
  begin
    if (canal.nRack_ass>0) and (canal.tipo_modulo=10) then
    begin
      canal.gage_ok:=false;
      SerialST9000.SerialRack[canal.nRack_ass].ST9000_Configurar_Canal(TabelaAD1.row+1);
    end;
  end;
  preparar_configurar_canal(TabelaAD1.row+1,true);
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.igualar_parametros_Canal(n1, n2: integer);
begin
  if not conf_system^.canais_ad[n1].ativo then exit;
  if conf_system^.canais_ad[n1].canal.tipo_modulo <> conf_system^.canais_ad[n2].canal.tipo_modulo then exit;

  with conf_system^.canais_ad[n1] do
  begin
    bloq_remoto:=conf_system^.canais_ad[n2].bloq_remoto;
    Fator_mult0:=conf_system^.canais_ad[n2].Fator_mult0;

    disp_lim:=conf_system^.canais_ad[n2].disp_lim;

    with canal do
    begin
      Unid:=conf_system^.canais_ad[n2].canal.unid;

      escala_v00:=conf_system^.canais_ad[n2].canal.escala_v00;
      escala_v10:=conf_system^.canais_ad[n2].canal.escala_v10;
      c_dec:=conf_system^.canais_ad[n2].canal.c_dec;

      rcalib:=conf_system^.canais_ad[n2].canal.rcalib;
      bridge:=conf_system^.canais_ad[n2].canal.bridge;
      sensib:=conf_system^.canais_ad[n2].canal.sensib;
      rgage:=conf_system^.canais_ad[n2].canal.rgage;

      conv_factor:=conf_system^.canais_ad[n2].canal.conv_factor;
      f_escala_Total:=conf_system^.canais_ad[n2].canal.f_escala_Total;
      ganho1:=conf_system^.canais_ad[n2].canal.ganho1;
      excitacao:=conf_system^.canais_ad[n2].canal.excitacao;

      tp_termopar:=conf_system^.canais_ad[n2].canal.tp_termopar;

      Remove_ofse_inicial:=conf_system^.canais_ad[n2].canal.Remove_ofse_inicial;
      offset_inicial:=conf_system^.canais_ad[n2].canal.offset_inicial;

      // parametros para RAck ST9000

      nCriterio:=conf_system^.canais_ad[n2].canal.nCriterio;
      nganho:=conf_system^.canais_ad[n2].canal.nganho;
      nResCalib:=conf_system^.canais_ad[n2].canal.nResCalib;
      nexcita:=conf_system^.canais_ad[n2].canal.nexcita;
      VMaximo:=conf_system^.canais_ad[n2].canal.VMaximo;
      aux_byte0:=conf_system^.canais_ad[n2].canal.aux_byte0;
      aux_int0:=conf_system^.canais_ad[n2].canal.aux_byte1;

      // parametros para configuracao do rack

      tp_gage:=conf_system^.canais_ad[n2].canal.tp_gage;
      gage_factor0:=conf_system^.canais_ad[n2].canal.gage_factor0;
      un_sens0:=conf_system^.canais_ad[n2].canal.un_sens0;
      f_corte:=conf_system^.canais_ad[n2].canal.f_corte;
      gage_gain:=conf_system^.canais_ad[n2].canal.gage_gain;

      aux_real0:=conf_system^.canais_ad[n2].canal.aux_real0;
      aux_real1:=conf_system^.canais_ad[n2].canal.aux_real1;

      Gage_ok:=false;

    end;
  end;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnAtualizaModuloClick(Sender: TObject);
var i1:integer;
    s1,s2:string;
begin
  with conf_system^.canais_ad[TabelaAD1.Row+1] do
  begin
    str(Modulo1:2,s1);
    case canal.tipo_modulo of
      IDS_AP814:s2:= '8 SG 1/4 de ponte - 3W';
      else s2:=Channel_type[canal.tipo_modulo]
    end;
    s1:= s1+'('+s2+')';    str(Canal_1:3,s2);// str(TabelaAD1.Row+1:3,s2);

    if canal.tipo_modulo=10 then s1:= 'Rack '+s1 else s1:='Módulo '+s1;
    if not confirmar_acao('Atualizar Todos os Canais do '+s1,'com os Parametros do Canal '+s2+'.','Continuar Atualização?') then exit;

    AcertaValoresTabela1;
    for i1:=1 to Total_Canais_Detectados do
    begin
      if (conf_system^.canais_ad[i1].Rack1=rack1) and (conf_system^.canais_ad[i1].Modulo1=Modulo1) then
      begin
        igualar_parametros_Canal(i1,TabelaAD1.Row+1);

        if (canal.nRack_ass>0) and (canal.tipo_modulo=10) then
          SerialST9000.SerialRack[canal.nRack_ass].ST9000_Configurar_Canal(i1)
        else
        begin
          if (Aquisicao_Spectra) then configurar_canal(i1,true)
          else ConfigurarCanalHBM (i1);
        end;

        preparar_linha_tabela1(i1);

      end;
    end;

  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnAtualizaCanaisClick(Sender: TObject);
var i1:integer;
    s1,s2:string;
begin
  with conf_system^.canais_ad[TabelaAD1.Row+1].canal do
  begin
    s1:= Channel_type[tipo_modulo];    str(TabelaAD1.Row+1:3,s2);
    if not confirmar_acao('Atualizar Todos os Canais do Tipo '+s1,'com os Parametros do Canal '+s2+'.','Continuar Atualização?') then exit;

    for i1:=1 to Total_Canais_Detectados do
    begin
      if conf_system^.canais_ad[i1].canal.tipo_modulo=tipo_modulo then
      begin
        igualar_parametros_Canal(i1,TabelaAD1.Row+1);

        if (nRack_ass>0) and (tipo_modulo=10) then
          SerialST9000.SerialRack[nRack_ass].ST9000_Configurar_Canal(i1)
        else
        begin
          if (Aquisicao_Spectra) then configurar_canal(i1,true)
          else ConfigurarCanalHBM (i1);
        end;

        preparar_linha_tabela1(i1);

      end;
    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.AcertarVal1;
begin
  with conf_system^.canais_ad[TabelaAD1.row+1].canal do
  begin
    case bridge of
      0:begin
          f_escala_total:=CWVal1.Value;
          if (tipo_modulo = IDS_AP810) then
          begin
            escala_v10:=CWVal1.Value;
            preparar_linha_tabela1(TabelaAD1.row+1);
          end;
        end;
      1..3:rgage:=cwVal1.value;
      4:f_escala_total:=CWVal1.Value;
    end;
    preparar_configurar_canal(TabelaAD1.row+1,true);
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.AcertarVal2;
begin
  with conf_system^.canais_ad[TabelaAD1.row+1].canal do
  begin
    case bridge of
      0:sensib:=CWVal2.Value;
      1..3:gage_factor0:=cwVal2.Value;
      4:sensib:=CWVal2.Value;
    end;
    preparar_configurar_canal(TabelaAD1.row+1,true);
  end;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal1Exit(Sender: TObject);
begin
  AcertarVal1;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal2Exit(Sender: TObject);
begin
  AcertarVal2;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal1KeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then AcertarVal1;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal2KeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then AcertarVal2;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnLedsClick(Sender: TObject);
var i1,cn1:integer;
begin

  if not BtnGlobal.Value then
  begin
    cn1:=TabelaAD1.row+1;
    if (cn1<1) or (cn1>128) then exit;

    with conf_system^.canais_ad[cn1] do
    begin
      if (canal.nRack_ass=0) then exit;

      SerialST9000.SerialRack[canal.nRack_ass].ST9000_Liga_Desliga_Leds(BtnLeds.Value);
      conf_ST9000^[canal.nRack_ass].leds_lig:=BtnLeds.Value;
    end;
  end
  else
  begin
    for i1:=1 to 4 do
    begin
      SerialST9000.SerialRack[i1].ST9000_Liga_Desliga_Leds(BtnLeds.Value);
      conf_ST9000^[i1].leds_lig:=BtnLeds.Value;
    end;
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnCalNegClick(Sender: TObject);
var cn1,opt1:integer;
begin
  cn1:=TabelaAD1.Row+1;

  if BtnCalNeg.Value then opt1:=2 else opt1:=0;
  AplicarCalibracao(opt1,BtnGlobal.Value,cn1);

  BtnCalibra.Value:=(conf_system^.canais_ad[cn1].Calib_ativa=1);
  BtnCalNeg.Value :=(conf_system^.canais_ad[cn1].Calib_ativa=2);
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BtnFSAutoClick(Sender: TObject);
begin
  SerialST9000.calibrar_canais_auto(TabelaAD1.Row+1,BtnGlobal.Value);

  preparar_linha_tabela1(TabelaAD1.row+1);
  Preparar_Param_Canal(TabelaAD1.row+1);
end;



//********************************************************************
//********************************************************************
procedure TConfigurarAD1.FormResize(Sender: TObject);
begin
  width:=770;
  if height<530 then height:=530;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWMaximoValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);

var r1,m1,m2:single;
    i1,i2:integer;
begin
  if Mudando_Listas then exit;
  // acertar os ganhos
  with conf_system^.canais_ad[TabelaAD1.Row+1].canal do
  begin
    if abs(Value-VMaximo)<1e-2 then exit;
    r1:=Value;
    if r1>99999 then r1:=99999;

    VMaximo:=r1;
    r1:=r1/conv_factor;
    if nCriterio=0 then    { fixa excitacao }
    begin
      for i1:=8 downto 1 do
      begin
        m1:=ST9000_excit[nexcita]*g_gain[nRack_ass,i1];
        m1:=m1*gage_factor0*VMaximo*conv_factor*1e-6*c_bridge[bridge]/4;
        if (m1<9.8) then break;
      end;
      nGanho:=i1;
    end
    else
    begin                 { otimiza fundo de escala }
      m2:=9.95;
      for i1:=1 to 8 do   { ganho }
        for i2:=1 to 8 do { excitacao }
        begin
          m1:=ST9000_excit[i2]*g_gain[nRack_ass,i1];
          m1:=m1*gage_factor0*VMaximo*conv_factor*1e-6*c_bridge[bridge]/4;
          if m1<9.95 then
          begin
            if (9.95-m1)<m2 then
            begin
              m2:=9.95-m1;
              nGanho:=i1;
              nExcita:=i2;
            end;
          end;
        end;

      m1:=4*9.9/(c_bridge[bridge]*ST9000_excit[nExcita]*
            g_gain[nRack_ass,nGanho]*gage_factor0*1e-6);
      m1:=m1*conv_factor;
      Escala_V10:=m1;
      conf_system^.canais_ad[TabelaAD1.Row+1].disp_lim[1] :=m1;
      conf_system^.canais_ad[TabelaAD1.Row+1].disp_lim[2] :=-m1;

      f_escala_Total:=m1;
      VMaximo:=m1;

      i2:=1;
      for i1:=1 to 4 do
      begin
        r1:=rGage*conv_factor/(c_bridge[bridge]*gage_factor0*(rGage+r_calib[nRack_ass,i1]))*1e6;
        if r1>(0.9*m1) then break else i2:=i1;
      end;
      nResCalib:=i2;

      gage_ok:=false;
    end;

    SerialST9000.SerialRack[nRack_ass].ST9000_Configurar_Canal(TabelaAD1.row+1);
    
  end;
  preparar_linha_tabela1(TabelaAD1.row+1);
  Preparar_Param_Canal(TabelaAD1.row+1);
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal3Exit(Sender: TObject);
begin
  conf_system^.canais_ad[TabelaAD1.Row+1].canal.conv_factor:=cwVal3.Value;
end;


//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CSZeroKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key in ['0','1']) then
  begin

  end;
end;

//********************************************************************
procedure TConfigurarAD1.CSZeroValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var r1:single;
begin
  r1:= value;
  with conf_system^.Canais_AD[TabelaAD1.Row+1].canal do
  begin
    if (abs(r1 - zero1)<1e-3) or (mudando_Listas) then exit;
    r1:=r1/100*32767;
    conf_system^.Canais_AD[TabelaAD1.Row+1].canal.zero1:=round(r1);
    configurar_canal(TabelaAD1.Row+1,true);
  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWGage1ValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  if mudando_listas then exit;
  with conf_system^.canais_ad[TabelaAD1.row+1].canal do
  begin
    Case (Sender as TCWNumEdit).tag of
      1:rgage:=CWGage1.Value;
      2:aux_int0:=CWFiltro.Value;
      3:Gage_Factor0:=CWGageFactor.Value;
      4:conv_factor:=CWFatorMult.Value;
      5:VMaximo:=CWMaximo.Value;
    end;
    preparar_configurar_canal(TabelaAD1.row+1,true);

  end;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.BitBtn7Click(Sender: TObject);
begin
  ConfigurarEscalasGraficos.executar;
end;

//********************************************************************
//********************************************************************
procedure TConfigurarAD1.CWVal3ValueChanged(ASender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  if mudando_listas then exit;
  conf_system^.canais_ad[TabelaAD1.Row+1].canal.conv_factor:=cwVal3.Value;
end;

end.

