unit RPC_Preparar_Sistema;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, RealEdit, ExtCtrls, Grids, ComCtrls,structure;

type
  TRPCPrepararSistema = class(TForm)
    TabPreparar: TPageControl;
    Tab1: TTabSheet;
    Tab2: TTabSheet;
    Tab3: TTabSheet;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    PanelFreq: TPanel;
    Label1: TLabel;
    FAmost: TSEdit;
    ComboBox1: TComboBox;
    Label2: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    frame_size: TLabel;
    time_inc: TLabel;
    nLinhas: TLabel;
    Freq_Nyq: TLabel;
    freq_inc: TLabel;
    PanelAD: TPanel;
    TabelaAD: TStringGrid;
    PanelDA: TPanel;
    Panel1: TPanel;
    ListBox1: TListBox;
    TabelaDA: TStringGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TabelaDASelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure TabelaDAKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaDADblClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure ListBox1Exit(Sender: TObject);
    procedure ListBox1DblClick(Sender: TObject);
    procedure TabelaADDblClick(Sender: TObject);
    procedure TabelaADKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaADSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure FAmostValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure ComboBox1Change(Sender: TObject);
  private
    total_ad_actv:byte;
    canal_ad_lista:byte_arr128;

    procedure Atualizar_linhaDA(lin1: integer);
    procedure AcertaValoresTabelaDA;
    procedure ConfigurarCelulaGraficoDA(Col,Row:integer);
    procedure Acerta_canais_AtivosDA;

    procedure Atualizar_linhaAD(lin1: integer);
    procedure ConfigurarCelulaGraficoAD(Col,Row:integer);
    procedure AcertaValoresTabelaAD;
    procedure Acerta_canais_AtivosAD;

    procedure ATualiza_Valores_Freq;

  public
    procedure executar;
  end;

var
  RPCPrepararSistema: TRPCPrepararSistema;

implementation

uses Rotinas_Uteis;


{$R *.dfm}

{ TRPCPrepararSistema }

//******************************************************************************
procedure TRPCPrepararSistema.executar;
var sv_DA:^arr_chn_DA;
    sv_ad:^arr_cnf_chn_ad;
    i1:integer;
begin
  new(sv_DA);
  new(sv_ad);

  sv_da^:=conf_system^.canais_da;
  sv_ad^:=conf_system^.canais_ad;

  ShowModal;

  if ModalResult<>MrOk then
  begin
    conf_system^.canais_da := sv_da^;
    conf_system^.canais_ad := sv_ad^;
  end
  else
  begin
  end;
  dispose(sv_da);
  dispose(sv_ad);
end;

//******************************************************************************
procedure get_mnemo_AD(c1:byte; var s1:string);
begin
  if c1=0 then s1:='Nenhum    ' else s1:=conf_system^.canais_ad[c1].canal.mnemo;
end;

//******************************************************************************
procedure TRPCPrepararSistema.FormCreate(Sender: TObject);
const
  arr1:array[1..8] of string[20] = ('',' Ativo','Mnemonico','Descrição do Canal','Unidade ','F. Escala','DA Físico','FRF A/D ');
  arr2:array[1..7] of string[20] = ('',' Ativo','Mnemonico','Descrição do Canal','Unidade ','F. Escala','AD Físico');

var i1:integer;
    s1:string;
begin
  top:=50;
  left:=50;
  for i1:=1 to 8 do TabelaDA.Cells[i1-1,0]:=arr1[i1];
  for i1:=1 to 7 do TabelaAD.Cells[i1-1,0]:=arr2[i1];

  for i1:=1 to MAX_CANAIS_DA_RPC do begin str(i1:2,s1); TabelaDA.Cells[0,i1]:=s1; end;
  for i1:=1 to Max_Canais_AD_RPC do begin str(i1:2,s1); TabelaAD.Cells[0,i1]:=s1; end;

end;

//******************************************************************************
procedure TRPCPrepararSistema.FormActivate(Sender: TObject);
var
  i1:integer;
  s1:string;
begin

  TabelaDA.RowCount:=MAX_CANAIS_DA_RPC+1;
  TabelaDA.Height:=(MAX_CANAIS_DA_RPC+1)*19+2;

  for i1:=1 to MAX_CANAIS_DA_RPC do Atualizar_linhaDA(i1);

  ConfigurarCelulaGraficoDA(2,1);
  TabelaDA.Row:=1;
  TabelaDA.Col:=2;

  // utilizo a listbox para escolher qual o AD assiciado ao DA
  ListBox1.Visible:=false;
  ListBox1.Clear;
  Panel1.visible:=false;
  Panel1.Height:=110;
  Total_ad_actv:=0;
  for i1:=1 to MAX_CANAIS_AD_RPC do
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        inc(Total_ad_actv);
        canal_ad_lista[total_ad_actv]:=i1;
        ListBox1.Items.Add(Canal.mnemo+'-'+canal.nome);
      end;
    end;

  // tabela AD


  TabelaAD.RowCount:=MAX_CANAIS_AD_RPC+1;
  if Max_Canais_AD_RPC<17 then TabelaAD.width:=578 else TabelaAD.width:=599;
  TabelaAD.Col:=2;

  for i1:=1 to Max_Canais_AD_RPC do Atualizar_LinhaAD(i1);

  ConfigurarCelulaGraficoAD(2,1);
  TabelaAD.Row:=1;
  TabelaAD.Col:=2;



  if conf_system^.npt_frame>4 then conf_system^.npt_frame:=4;
  comboBox1.ItemIndex:=conf_system^.npt_frame-1;
  fAmost.Value:=conf_system^.freq_amost;

  atualiza_valores_freq;
end;



//******************************************************************************
procedure TRPCPrepararSistema.BtnOKClick(Sender: TObject);
var i1:integer;
begin
  acertavaloresTabelaDA;
  acertavaloresTabelaAD;

  conf_system^.npt_frame:=comboBox1.ItemIndex+1;
  conf_system^.freq_amost:=FAmost.Value;

  conf_system^.nc_da:=0;
  for i1:=1 to MAX_CANAIS_DA_RPC do
    if conf_system^.canais_DA [i1].ativo then inc(conf_system^.nc_da);

  conf_system^.nc_ad:=0;
  for i1:=1 to Max_Canais_AD_RPC do
    if conf_system^.canais_AD [i1].ativo then inc(conf_system^.nc_ad);

end;



//******************************************************************************
procedure TRPCPrepararSistema.Atualizar_linhaDA(lin1: integer);
var s1:string;
begin
  with conf_system^.canais_DA[lin1] do
  begin
    TabelaDA.Cells[1,lin1]:=simounao[ativo];
    if ativo then
    begin
      TabelaDA.Cells[2,lin1]:=mnemo;
      TabelaDA.Cells[3,lin1]:=nome;
      TabelaDA.Cells[4,lin1]:=unid;
      str(escala_v10:10:3,s1);        TabelaDA.Cells[5,lin1]:=s1;
      str(physic_da:2,s1);            TabelaDA.Cells[6,lin1]:=s1;

      if Canal_Controle>0 then
      begin
        if not conf_system^.canais_ad[Canal_Controle].ativo then Canal_Controle:=0;
      end;
      get_mnemo_ad(Canal_controle,s1);   TabelaDA.Cells[7,lin1]:=s1;
    end
    else
    begin
      TabelaDA.Cells[2,lin1]:='----------------------';
      TabelaDA.Cells[3,lin1]:='------------------------------------------------------------';
      TabelaDA.Cells[4,lin1]:='-------------------------';
      TabelaDA.Cells[5,lin1]:='----------------------------';
      TabelaDA.Cells[6,lin1]:='----------------------';
      TabelaDA.Cells[7,lin1]:='----------------------';
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.AcertaValoresTabelaDA;
var s1:string;
    r1:single;
    i1:integer;

begin
  s1:=TabelaDA.Cells[TabelaDA.Col, TabelaDA.Row];
  with conf_system^.canais_DA[TabelaDA.Row] do
  begin
    if Ativo then
    begin
      case TabelaDA.Col of
        1:;
        2:mnemo:=s1;
        3:nome :=s1;
        4:unid :=s1;
        5:if Converte_string_real(s1,r1) then
          begin
            if r1>999999 then r1:=999999;
            escala_v10:=r1;
            str(r1:10:3,s1);
            TabelaDA.Cells[TabelaDA.Col, TabelaDA.Row]:=s1;
          end;
        6:if Converte_string_inteiro(s1,i1) then
          begin
            if i1>16 then i1:=16;
            physic_da:=i1;
          end;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.ConfigurarCelulaGraficoDA(Col,Row:integer);
begin
  if row=0 then exit;
  if (col in [1,6,7]) or (not conf_system^.canais_DA[row].ativo) then TabelaDA.Options:=TabelaDA.Options-[goediting]
  else TabelaDA.Options:=TabelaDA.Options+[goediting];

  if (TabelaDA.Col<>col) or (TabelaDA.Row<>row) then acertavaloresTabelaDA;
end;

//******************************************************************************
procedure TRPCPrepararSistema.Acerta_canais_AtivosDA;
var i1:integer;
    bool1:boolean;
begin
  with TabelaDA do
  begin
    if (Row=1) then bool1:=true
    else bool1:= ((not conf_system^.canais_DA [Row].ativo) and (conf_system^.canais_DA [Row-1].ativo)) or conf_system^.canais_DA [Row].ativo;

    if bool1 then
    begin
      conf_system^.canais_DA [Row].ativo:=not conf_system^.canais_DA [Row].ativo;
      Atualizar_LinhaDA(Row);

      if not conf_system^.canais_DA [Row].ativo then // desabilito os proximos
      begin
        for i1:=Row+1 to MAX_CANAIS_DA_RPC do
        begin
          conf_system^.canais_DA [i1].ativo:=false;
          Atualizar_linhaDA(i1);
        end;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaDADblClick(Sender: TObject);
var i1,i2:integer;
begin
  with TabelaDA do
  begin
    case Col of
      1:Acerta_canais_AtivosDA;
      7:begin

{         Já está implementado. Por enquanto deixo desabilitado.

          if not Conf_system^.canais_da[Row].ativo then exit;
          if total_ad_actv=0 then Mensagem_Erro(550,'Nenhum Canal de Entrada (A/D) ativo.','')
          else
          begin
            if Row>(MAX_CANAIS_DA_RPC div 2) then panel1.top:=(Row+1)*19-panel1.height-10
            else panel1.top:=(Row+1)*19+10;
            Panel1.Left:= 410;

            ListBox1.Visible:=true;
            panel1.visible:=true;
            i2:=0;
            for i1:=1 to MAX_CANAIS_AD_RPC do
              if Conf_system^.canais_da[Row].canal_controle= canal_ad_lista[i1] then
              begin
                i2:=i1-1;
                break;
              end;
            ListBox1.ItemIndex:=i2;
            listbox1.SetFocus;
          end;   }
        end;
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaDAKeyPress(Sender: TObject; var Key: Char);
const max_l:array[2..4] of byte = (10,30,15);
var bool1:boolean;
begin
  bool1:=false;
  with TabelaDA do
  begin
    case Col of
      1:begin
          if key=' ' then Acerta_canais_AtivosDA;
          key:=#0;
        end;
      2..4: if ord(key)>31 then bool1:=length(tabelaDA.cells[Col,Row])>=max_l[Col];
      5:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            bool1:= (length(tabelaDA.cells[Col,Row])>10);
          end
          else
          begin
            bool1:=(ord(key)>31);
            if key=#13 then AcertaValoresTabelaDA;
          end;
        end;
      6:begin
          if (key in ['0'..'9']) then
          begin
            bool1:= length(tabelaDA.cells[Col,Row])>2;
          end
          else bool1:=(ord(key)>31);
        end;
      7:begin
          if (key in [' ',#13]) then
          begin
            key:=#0;
            bool1:=false;
          end
          else
            bool1:=(ord(key)>31);
        end;
    end;
  end;

  if bool1 then begin beep; key:=#0; end
  else
  begin
    if ord(key)=13 then AcertaValoresTabelaDA
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaDASelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  ConfigurarCelulaGraficoDA(ACol,ARow);
end;

//******************************************************************************
procedure TRPCPrepararSistema.ListBox1DblClick(Sender: TObject);
var sel1,i1,i2:integer;
    s1:string;
begin
  if listbox1.ItemIndex<0 then exit;

  sel1:=canal_ad_lista[listbox1.itemindex+1];

  i2:=0;
  for i1:=1 to MAX_CANAIS_DA_RPC do
    if Conf_system^.canais_da[i1].Canal_controle=sel1 then
    begin
      i2:=i1;
      break;
    end;
  with TabelaDA do
  begin
    if (i2<>Row) and (i2>0) then
    begin
      i1:=Conf_system^.canais_da[Row].Canal_controle;
      Conf_system^.canais_da[i2].Canal_controle:=i1;
      get_mnemo_ad(i1,s1);   TabelaDA.Cells[7,i2]:=s1;
    end;

    Conf_system^.canais_da[Row].Canal_controle:=sel1;
    get_mnemo_ad(sel1,s1);   TabelaDA.Cells[7,Row]:=s1;
  end;
  ListBox1.Visible:=false;
  panel1.Visible:=false;
end;

//******************************************************************************
procedure TRPCPrepararSistema.ListBox1Exit(Sender: TObject);
begin
  ListBox1.Visible:=false;
  panel1.Visible:=false;
end;



//******************************************************************************
procedure TRPCPrepararSistema.Atualizar_linhaAD(lin1: integer);
var s1:string;
begin
  with conf_system^.canais_AD[lin1] do
  begin
    TabelaAD.Cells[1,lin1]:=simounao[ativo];
    if ativo then
    begin
      TabelaAD.Cells[2,lin1]:=canal.mnemo;
      TabelaAD.Cells[3,lin1]:=canal.nome;
      TabelaAD.Cells[4,lin1]:=canal.unid;
      str(canal.escala_v10:10:3,s1);        TabelaAD.Cells[5,lin1]:=s1;
      str(physic_ad:2,s1);                  TabelaAD.Cells[6,lin1]:=s1;
    end
    else
    begin
      TabelaAD.Cells[2,lin1]:='----------------------';
      TabelaAD.Cells[3,lin1]:='------------------------------------------------------------';
      TabelaAD.Cells[4,lin1]:='-------------------------';
      TabelaAD.Cells[5,lin1]:='----------------------------';
      TabelaAD.Cells[6,lin1]:='----------------------';
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.AcertaValoresTabelaAD;
var s1:string;
    r1:single;
    i1:integer;

begin
  s1:=TabelaAD.Cells[TabelaAD.col,TabelaAD.Row];
  with conf_system^.canais_AD[TabelaAD.Row] do
  begin
    if Ativo then
    begin
      case TabelaAD.col of
        1:;
        2:canal.mnemo:=s1;
        3:canal.nome :=s1;
        4:canal.unid :=s1;
        5:if Converte_string_real(s1,r1) then
          begin
            if r1>999999 then r1:=999999;
            canal.escala_v10:=r1;
            str(r1:10:3,s1);
            TabelaAD.Cells[TabelaAD.col,TabelaAD.Row]:=s1;
          end;
        6:if Converte_string_inteiro(s1,i1) then
          begin
            if i1>16 then i1:=16;
            physic_ad:=i1;
          end;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.ConfigurarCelulaGraficoAD(Col,Row:integer);
begin
  if row=0 then exit;
  if (col in [1,6]) or (not conf_system^.canais_AD[row].ativo) then TabelaAD.Options:=TabelaAD.Options-[goediting]
  else TabelaAD.Options:=TabelaAD.Options+[goediting];

  if (TabelaAD.col<>col) or (TabelaAD.row<>row) then acertavaloresTabelaAD;
end;

//******************************************************************************
procedure TRPCPrepararSistema.Acerta_canais_AtivosAD;
var i1:integer;
    bool1:boolean;
begin
  with TabelaAD do
  begin
    if (Row=1) then bool1:=true
    else bool1:= ((not conf_system^.canais_AD [Row].ativo) and (conf_system^.canais_AD [Row-1].ativo)) or conf_system^.canais_AD [Row].ativo;

    if bool1 then
    begin
      conf_system^.canais_AD [Row].ativo:=not conf_system^.canais_AD [Row].ativo;
      Atualizar_LinhaAD(Row);

      if not conf_system^.canais_AD [Row].ativo then // desabilito os proximos
      begin
        for i1:=Row+1 to MAX_CANAIS_AD_RPC do
        begin
          conf_system^.canais_AD [i1].ativo:=false;
          Atualizar_LinhaAD(i1);
        end;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaADDblClick(Sender: TObject);
begin
  if TabelaAD.col=1 then Acerta_canais_AtivosAD;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaADKeyPress(Sender: TObject; var Key: Char);
const max_l:array[2..4] of byte = (10,30,15);
var bool1:boolean;
begin
  bool1:=true;
  with TabelaAD do
  begin
    case Col of
      1:begin
          if key=' ' then Acerta_canais_AtivosAD;
          key:=#0;
          bool1:=false;
        end;
      2..4:
        begin
          if ord(key)>31 then
          begin
            if length(TabelaAD.cells[Col,Row])>=max_l[Col] then key:=#0
            else bool1:=false;
          end
          else bool1:=false;
        end;
      5:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(TabelaAD.cells[Col,Row])>10 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0
            else
            begin
              bool1:=false;
              if key=#13 then AcertaValoresTabelaAD;
            end;
        end;
      6:begin
          if (key in ['0'..'9']) then
          begin
            if length(TabelaAD.cells[Col,Row])>2 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0 else bool1:=false;
        end;
    end;
    if bool1 then beep;
  end;
end;

//******************************************************************************
procedure TRPCPrepararSistema.TabelaADSelectCell(Sender: TObject; ACol, ARow: Integer;  var CanSelect: Boolean);
begin
  ConfigurarCelulaGraficoAD(ACol,ARow);
end;



//******************************************************************************
procedure TRPCPrepararSistema.ATualiza_Valores_Freq;
var s1:string;
    r1,max_freq,freq_amo:single;
    i1,tot1:integer;
begin

  tot1:=0;
  for i1:=1 to Total_Canais_Detectados do
    if conf_system^.canais_ad[i1].ativo then inc(tot1);

  freq_amo:=fAmost.Value;
  if tot1>0 then
  begin
    max_freq:=MAX_FREQ_AMOSTRAGEM/tot1;
    if freq_Amo>max_freq then Freq_amo:=trunc(max_freq);
  end
  else max_freq:=MAX_FREQ_AMOSTRAGEM;


  r1:= pt_calc_freq[comboBox1.itemindex+1]/freq_amo;     str(r1:10:3,s1);   frame_size.Caption:=s1;
  r1:= 1/freq_amo;                                       str(r1:10:3,s1);   time_inc.Caption:=s1;
  r1:= round(pt_calc_freq[comboBox1.itemindex+1]/2);     str(r1:10:0,s1);   nLinhas.Caption:=s1;
  r1:= freq_amo/2;                                       str(r1:10:2,s1);   Freq_Nyq.Caption:=s1;
  r1:= freq_amo/pt_calc_freq[comboBox1.itemindex+1];     str(r1:10:3,s1);   freq_inc.Caption:=s1;

  FAmost.Value:=freq_amo;
  FAmost.Minimum:= MIN_FREQ_AMOSTRAGEM;
  FAmost.Maximum:= max_freq;
end;

//******************************************************************************
procedure TRPCPrepararSistema.FAmostValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  Atualiza_valores_freq;
end;

//******************************************************************************
procedure TRPCPrepararSistema.ComboBox1Change(Sender: TObject);
begin
  Atualiza_valores_freq;
end;


end.
