unit FConfiguracaoCanais;

interface

uses Windows, Forms, Menus, ExtCtrls, Dialogs, RealEdit, StdCtrls, Buttons, Controls, Grids, Classes,
      SysUtils, Graphics, Structure_reduzido;

type
  TConfiguracaoCanais = class(TForm)
    TabelaAD1: TStringGrid;
    OKBitBtn: TBitBtn;
    CancelarBitBtn: TBitBtn;
    SalvarConfigSaveDialog: TSaveDialog;
    LerBitBtn: TBitBtn;
    SalvarBitBtn: TBitBtn;
    LerConfigOpenDialog: TOpenDialog;
    SnapshotTimer: TTimer;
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
    Panel19: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Bevel2: TBevel;
    Panel26: TPanel;
    Label43: TLabel;
    Label2: TLabel;
    GroupAuxiliar: TGroupBox;
    PopupTipo: TPopupMenu;
    Gage14dePonte1: TMenuItem;
    Gage12ponte1: TMenuItem;
    gagePteCompleta1: TMenuItem;
    TransdutorTipo11: TMenuItem;
    TransdutorTipo21: TMenuItem;
    Cancelar1: TMenuItem;
    SinalAmplif10V1: TMenuItem;
    ermopar1: TMenuItem;
    ermoparTipoJ1: TMenuItem;
    FreqEdit: TSEdit;
    LabelDesc: TLabel;
    DescricaoCanal: TEdit;
    LbSensibilidade: TLabel;
    LabelGanho: TLabel;
    LbGanho: TStaticText;
    lbFTransdutor: TLabel;
    LbExcitacao: TLabel;
    LbFatorK: TLabel;
    ValFTransdutor: TSEdit;
    ValSensibilidade: TSEdit;
    ValExcitacao: TSEdit;
    ValFatorK: TSEdit;
    ValrGage: TSEdit;
    ValGageFactor: TSEdit;
    BtnABalance: TBitBtn;
    LbIGain: TLabel;
    LboGain: TLabel;
    LbfGain: TLabel;
    ValIGain: TSEdit;
    ValOGain: TSEdit;
    ValFgain: TSEdit;
    lb_VIgain: TLabel;
    lb_VOgain: TLabel;
    Lb_vfGain: TLabel;
    LbCOffs: TLabel;
    lbFOffs: TLabel;
    val_COffs: TSEdit;
    val_FOffs: TSEdit;
    procedure SalvarBitBtnClick(Sender: TObject);
    procedure LerBitBtnClick(Sender: TObject);
    procedure TabelaAD1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure SnapshotTimerTimer(Sender: TObject);
    procedure TabelaAD1KeyPress(Sender: TObject; var Key: Char);
    procedure TabelaAD1DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure TabelaAD1DblClick(Sender: TObject);
    procedure TipoTransdutorClick(Sender: TObject);
    procedure FreqEditValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure ValValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure FormCreate(Sender: TObject);
    procedure BtnABalanceClick(Sender: TObject);
    procedure ValIGainValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure val_FOffsValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure DescricaoCanalKeyPress(Sender: TObject; var Key: Char);
    procedure DescricaoCanalExit(Sender: TObject);
  private

    procedure Atualizar_Ganho(can:byte);
    procedure Atualizar_offset(can:byte);
    procedure Atualizar_Tabela2(can:integer);
    procedure Atualizar_Canal(lin:integer);
    procedure Acertar_Valores_Tabela(bool1:boolean);
    procedure PrepararJanela;
    procedure Alterar_Canal_Ativo(lin:integer);
  public
    function executar:boolean;
  end;

var
  ConfiguracaoCanais: TConfiguracaoCanais;

implementation
  uses UGlobais, UConstantes, Rotinas_Uteis, FileIO;

{$R *.dfm}

const
     TIPO_CANAL_ST5200: array[0..7] of string[12] = ('< 10 Volts >','< Gage 1/4 >', '< Gage 1/2 >','< Gage 1/1 >',
                                                     '<Transd.Tp1>','<Transd.Tp2>', '< Termop.J >','< Termop.K >');


     DESC_CANAL_ST5200: array[0..7] of string[41] = ( 'Pré-Amplificado de +/- 10 Volts',
                                                      'Extensômetro em 1/4 de ponte',
                                                      'Extensômetro em 1/2 ponte',
                                                      'Extensômetro em Ponte COmpleta',
                                                      'Transdutor c/Sensibilidade em (mV/V)',
                                                      'Transdutor c/Sensibilidade em (Un.Eng./V)',
                                                      'Termopar Tipo J','Termopar Tipo K');

     FEscala_Termopar: array[6..7] of single = (500,700);


procedure TConfiguracaoCanais.FormCreate(Sender: TObject);
begin
  ValRGage.Top := ValFTransdutor.Top;
  ValRGage.Left:= ValFTransdutor.Left;

  ValGageFactor.Top := ValSensibilidade.Top;
  ValGageFactor.Left:= ValSensibilidade.Left;

end;

procedure TConfiguracaoCanais.Atualizar_Ganho(can:byte);
var s1:string;
    r1:double;
begin
  with conf_system^.canais_ad[can] do
  begin
    lbIgain.Visible := (Bridge in [1..5]);
    lbOGain.Visible := (Bridge in [1..5]);
    lbFGain.Visible := (Bridge in [1..5]);

    ValIGain.Visible := (Bridge in [1..5]);
    ValOGain.Visible := (Bridge in [1..5]);
    ValFGain.Visible := (Bridge in [1..5]);

    lb_vigain.Visible := (Bridge in [1..5]);
    lb_vogain.Visible := (Bridge in [1..5]);
    lb_vfgain.Visible := (Bridge in [1..5]);

    if (Bridge in [1..5]) then
    begin
      ValIGain.Value:=gage_gain;
      ValOGain.Value:=nganho;

      r1:=ganho1/65535;
      ValFGain.Value:=r1;

      r1:= r1*2/3+1/3;
      r1:= PGA_IGAIN[gage_gain]*PGA_OGAIN[nganho]*r1;
      str(r1:10:3,s1);  LbGanho.Caption:=s1;


      str(PGA_IGAIN[gage_gain]:3:0,s1);  lb_vigain.Caption:= s1;
      str(PGA_OGAIN[nganho]:3:0,s1);     lb_vogain.Caption:=s1;
      str(ganho1:5,s1);                  lb_vfgain.Caption:=s1;
    end;
  end;
end;



procedure TConfiguracaoCanais.Atualizar_offset(can: byte);
begin
  with conf_system^.canais_ad[can] do
  begin
    lbCoffs.Visible   := (Bridge in [1..5]);
    lbFoffs.Visible   := (Bridge in [1..5]);
    val_COffs.visible := (Bridge in [1..5]);
    val_FOffs.visible := (Bridge in [1..5]);

    val_COffs.Value := aux_byte1;
    val_FOffs.Value := zero1;
  end;
end;

procedure TConfiguracaoCanais.Atualizar_Tabela2(can: integer);
begin
  GroupAuxiliar.Visible:= conf_system^.canais_ativos[can];
  with conf_system^.canais_ad[can] do
  begin
    GroupAuxiliar.Caption:=' Configurações adicionais do Canal '+IntToStr(can)+' - '+DESC_CANAL_ST5200[bridge]+' ';

    LabelGanho.Visible := (Bridge in [1..5]);
    LbGanho.Visible    := (Bridge in [1..5]);

    LbFTransdutor.Visible   := (Bridge in [1..5]);
    LbSensibilidade.Visible := (Bridge in [1..5]);
    LbExcitacao.Visible     := (Bridge in [1..5]);
    LbFatorK.Visible        := (Bridge in [1..5]);

    ValFTransdutor.Visible   := (Bridge in [1..5]);
    ValrGage.Visible         := (Bridge in [1..5]);
    ValSensibilidade.Visible := (Bridge in [1..5]);
    ValGageFactor.Visible    := (Bridge in [1..5]);
    ValExcitacao.Visible     := (Bridge in [1..5]);
    ValFatorK.Visible        := (Bridge in [1..5]);

    DescricaoCanal.Text:= Nome;

    case bridge of
      1..3:begin
          LbFTransdutor.Caption   := 'Resist. Gage';
          LbSensibilidade.Caption := 'Gage Factor';

          ValrGage.Value := rgage;
          ValGageFactor.Value := gage_factor0;
          ValrGage.BringToFront;
          ValGageFactor.BringToFront;

        end;
      4,5:begin
          LbFTransdutor.Caption   := 'F.Escala Transdutor';
          if Bridge = 4 then LbSensibilidade.Caption := 'Sensibilidade (mV/V)'
          else LbSensibilidade.Caption := 'Sensibilidade (U.Eng/V)';

          ValFTransdutor.Value   := f_escala_Total;
          ValSensibilidade.Value := sensib;
          ValFTransdutor.BringToFront;
          ValSensibilidade.BringToFront;

        end;
    end;
    LbExcitacao.Caption:= 'Excitação da Ponte(V)';
    LbFatorK.Caption   := 'Fator de Multiplicação';

    ValExcitacao.Value := excitacao/1000;
    ValFatorK.Value    := conv_factor;

    Atualizar_ganho(can);
    Atualizar_offset(can);

  end;
end;


procedure TConfiguracaoCanais.BtnABalanceClick(Sender: TObject);
begin
  EP2.AutoBalanceCanal(TabelaAD1.Row+1);
end;

procedure TConfiguracaoCanais.Atualizar_Canal(lin: integer);
var s1:string;
begin
  TabelaAD1.Cells[1,lin]:= '--------';
  TabelaAD1.Cells[2,lin]:= '----------';
  TabelaAD1.Cells[3,lin]:= SimOuNao[conf_system^.canais_ativos[lin+1]];
  if conf_system^.canais_ativos[lin+1] then
  begin
    with conf_system^.canais_ad[lin+1] do
    begin
      if (Bridge>7) then Bridge:=0;
      if bridge in [6,7] then escala_v10:=FEscala_Termopar[bridge];   // termopares

      TabelaAD1.Cells[4,lin] := TIPO_CANAL_ST5200[bridge];
      TabelaAD1.Cells[5,lin] := mnemo;
      TabelaAD1.Cells[6,lin] := unid;
      str(escala_v10:10:3,s1);
      TabelaAD1.Cells[7,lin] := ' '+s1;
    end;
  end
  else
  begin
    TabelaAD1.Cells[4,lin] := '---------------';
    TabelaAD1.Cells[5,lin] := '--------------------';
    TabelaAD1.Cells[6,lin] := '---------------';
    TabelaAD1.Cells[7,lin] := '----------';
  end;
end;


procedure TConfiguracaoCanais.PrepararJanela;
var i1:integer;
    s1:string;
begin
  for i1:=1 to MAX_CANAIS_ST5000 do
  begin
    str(i1:2,s1);
    TabelaAD1.Cells[0,i1-1]:=' '+s1;
    Atualizar_Canal(i1-1);
  end;
  Atualizar_Tabela2(1);

  TabelaAD1.Row:=0;
  TabelaAD1.Col:=3;
  FreqEdit.Maximum:=MAX_FREQ_AMOSTRAGEM;
  FreqEdit.Value:=conf_system^.freq_amost;
end;


function TConfiguracaoCanais.executar: boolean;
var
    conf_prv: ptr_reg_configuracao;

begin
  new(conf_prv);
  conf_prv^:=conf_system^;
  ProgramarTipoCanaisST5200; //provisório


  PrepararJanela;


  SnapshotTimer.Enabled := True;
  ShowModal;
  SnapshotTimer.Enabled := False;

  if (ModalResult=MrOK) then
  begin
    Acertar_Valores_Tabela(false);


  end
  else
  begin
    conf_system^:=conf_prv^;
    ProgramarTipoCanaisST5200;

  end;
  dispose(conf_prv);
  executar:= (ModalResult=MrOk);
end;


procedure TConfiguracaoCanais.SnapshotTimerTimer(Sender: TObject);
var i1:integer;
    s1:string;
begin
   SnapshotTimer.Enabled := False;
   for i1:=1 to MAX_CANAIS_ST5000 do
   begin
     if conf_system^.Canais_ativos[i1] then
     begin
       str(Last_SNAPSHOT[i1]:6:2,s1);
       TabelaAD1.Cells[1,i1-1]:= s1;
       str(Last_SNAPSHOT[i1]/10*conf_system^.canais_ad[i1].escala_v10:9:2,s1);
       TabelaAD1.Cells[2,i1-1]:= s1;
     end;
   end;

   try
     ep2.PedeSnapshot();          // peço assincrono
     SnapshotTimer.Enabled := True;
   except

   end;
end;


procedure TConfiguracaoCanais.TabelaAD1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
var bool1:boolean;
begin
  Acertar_Valores_Tabela(false);

  bool1:= (ACol in [3,4]) or
          (not conf_system^.Canais_ativos[ARow+1]) or
          ((ACol=7) and (conf_system^.canais_ad[ARow+1].bridge in [6,7]));
          
  if bool1 then TabelaAD1.Options:=TabelaAD1.Options-[goediting]
  else TabelaAD1.Options:=TabelaAD1.Options+[goediting];

  Atualizar_Tabela2(ARow+1);

end;


procedure TConfiguracaoCanais.Alterar_Canal_Ativo(lin: integer);
begin
  conf_system^.canais_ativos[lin+1] := not conf_system^.canais_ativos[lin+1];
  Atualizar_Canal(lin);
end;


procedure TConfiguracaoCanais.TipoTransdutorClick(Sender: TObject);
begin
  if ((Sender as TMenuItem).tag>=0) then
  begin
    conf_system^.canais_AD[TabelaAD1.Row+1].bridge:=(Sender as TMenuItem).tag;
    ConfigurarCanalST5200(TabelaAD1.Row+1,true);               // can:byte; checar:boolean);
    Atualizar_Canal(TabelaAD1.Row);
    Atualizar_Tabela2(TabelaAD1.Row+1);
  end;
end;


procedure TConfiguracaoCanais.TabelaAD1DblClick(Sender: TObject);
begin
  if TabelaAD1.Col in [3,4] then
  begin
    case TabelaAD1.Col of
      3:Alterar_Canal_Ativo(TabelaAD1.Row);
      4:if conf_system^.canais_ativos[TabelaAD1.Row+1] then PopupTipo.Popup(left+Panel8.Left,mouse.CursorPos.y);  // alterar tipo de transdutor
    end;
  end;
end;


procedure TConfiguracaoCanais.Acertar_Valores_Tabela(bool1:boolean);
var s1:string;
    r1:single;
begin
  with TabelaAD1 do
  begin
    Case Col of
      5:conf_system^.canais_ad[Row+1].mnemo:=Cells[Col,Row];
      6:conf_system^.canais_ad[Row+1].unid :=Cells[Col,Row];
      7:begin
          if Converte_string_real(Cells[Col,Row],r1) then
          begin
            if r1>999999 then r1:=999999;
            if r1<0.01 then r1:=0.01;
            conf_system^.canais_ad[Row+1].escala_v10:=r1;
            ConfigurarCanalST5200(Row+1,bool1); // can:byte; checar:boolean);
//            Checar_Escala_Canal(Row+1);
            Atualizar_Ganho(Row+1);


            r1:=conf_system^.canais_ad[Row+1].escala_v10;

            str(r1:10:3,s1);
            TabelaAD1.Cells[Col,Row] := ' '+s1;
          end;
        end;
    end;
  end;
end;


procedure TConfiguracaoCanais.TabelaAD1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=false;
  with TabelaAD1 do
  begin
    Case Col of
      3: if (key in [' ',#13]) then Alterar_canal_ativo(Row);
      4:;
      5,6:if ord(key)>31 then
           begin
             if length(cells[Col,Row])>15 then bool1:=true
           end;
      7:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(cells[Col,Row])>11 then bool1:=true
          end
          else
          begin
            if (ord(key)>31) then bool1:=true
            else if key=#13 then Acertar_Valores_Tabela(true);
          end;
        end;
    end;
  end;
  if bool1 then
  begin
    key:=#0;
    beep;
  end;
end;


procedure TConfiguracaoCanais.TabelaAD1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if ACol<3 then TabelaAD1.Canvas.font.style:= [fsBold] else TabelaAD1.Canvas.font.style :=[];
  if (ACol in [1..2]) then
  begin
    if conf_system^.Canais_ativos[ARow+1] then
    begin
      TabelaAD1.Canvas.Brush.Color := clBlack;
      TabelaAD1.Canvas.Font.Color  :=clYellow;
      TabelaAD1.Canvas.font.Name   :='Tahoma';
//      TabelaAD1.Canvas.font.Name   :='Lucida Console';
    end
    else
    begin
      TabelaAD1.Canvas.Brush.Color := clBtnFace;
      TabelaAD1.Canvas.Font.Color  :=clWindowText;
      TabelaAD1.Canvas.font.Name   :='Tahoma';
    end;
  end;
  TabelaAD1.Canvas.TextRect(Rect, Rect.Left + (Rect.Right - Rect.Left - TabelaAD1.Canvas.TextWidth(TabelaAD1.Cells[aCol,aRow])) div 2,Rect.Top + 2 ,TabelaAD1.Cells[aCol,aRow]);
end;


procedure TConfiguracaoCanais.LerBitBtnClick(Sender: TObject);
var regc:ptr_reg_configuracao;
begin
  new(regc);
  if ler_registro_configuracao(regc,true) then
  begin
    conf_system^:=regc^;
    PrepararJanela;
  end;
  dispose(regc);
end;


procedure TConfiguracaoCanais.SalvarBitBtnClick(Sender: TObject);
begin
  gravar_registro_configuracao(conf_system, true);
end;


procedure TConfiguracaoCanais.DescricaoCanalExit(Sender: TObject);
begin
  conf_system^.canais_ad[TabelaAD1.Row+1].Nome:=DescricaoCanal.Text;
end;

procedure TConfiguracaoCanais.DescricaoCanalKeyPress(Sender: TObject; var Key: Char);
begin
  conf_system^.canais_ad[TabelaAD1.Row+1].Nome:=DescricaoCanal.Text;
end;

procedure TConfiguracaoCanais.ValIGainValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  case (Sender as TSEdit).Tag of
    0: conf_system^.canais_ad[ TabelaAD1.Row + 1].gage_gain := value;
    1: conf_system^.canais_ad[ TabelaAD1.Row + 1].nganho    := value;
    2: conf_system^.canais_ad[ TabelaAD1.Row + 1].ganho1    := round(value *65535);
  end;

//  Atualizar_Ganho       (TabelaAD1.Row+1);
  ConfigurarCanalST5200 (TabelaAD1.Row+1,false);

end;

procedure TConfiguracaoCanais.ValValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  with conf_system^.canais_ad[TabelaAD1.Row+1] do
  begin
    case (sender as TSEdit).tag of
      1:f_escala_Total := Value;
      2:sensib := Value;
      3:excitacao := trunc(Value * 1000);
      4:conv_factor := Value;
      5:rgage := Value;
      6:gage_factor0 := Value;
    end;
  end;
end;



procedure TConfiguracaoCanais.val_FOffsValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  if (Sender as TSEdit).Tag=0 then conf_system^.canais_ad[TabelaAD1.Row+1].zero_grosso:=value
  else conf_system^.canais_ad[TabelaAD1.Row+1].zero1:=value;
  ConfigurarOFFS_ST5200 (TabelaAD1.Row+1);
end;

procedure TConfiguracaoCanais.FreqEditValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  conf_system^.freq_amost:=FreqEdit.Value;
end;


end.
