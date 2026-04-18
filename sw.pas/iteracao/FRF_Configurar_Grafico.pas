unit FRF_Configurar_Grafico;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, OleCtrls, CWUIControlsLib_TLB, Buttons, Grids, ComCtrls,Structure;

type
  TFRFConfigurarGraficos = class(TForm)
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    TriggerAtivo: TCheckBox;
    CondTrigger: TComboBox;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Sobrepor: TCheckBox;
    ValTrigger: TEdit;
    DtLimpar: TEdit;
    TabControl: TTabControl;
    Tabela1: TStringGrid;
    Memo1: TMemo;
    Memo2: TMemo;
    Memo3: TMemo;
    Memo4: TMemo;
    Memo5: TMemo;
    Memo6: TMemo;
    Memo7: TMemo;
    Memo8: TMemo;
    Memo9: TMemo;
    Memo10: TMemo;
    Memo11: TMemo;
    BtnCores: TBitBtn;
    ColorDialog1: TColorDialog;
    BtnModo: TBitBtn;
    Label1: TLabel;
    PtAlisa: TEdit;
    Label4: TLabel;
    tLin: TEdit;
    tCol: TEdit;
    Label6: TLabel;
    procedure Real_KeyPress(Sender: TObject; var Key: Char);
    procedure Integer_KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure Tabela1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure SobreporClick(Sender: TObject);
    procedure TriggerAtivoClick(Sender: TObject);
    procedure DtLimparExit(Sender: TObject);
    procedure PtAlisaExit(Sender: TObject);
    procedure ValTriggerExit(Sender: TObject);
    procedure CondTriggerChange(Sender: TObject);
    procedure Tabela1DblClick(Sender: TObject);
    procedure BtnModoClick(Sender: TObject);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure TabControlChange(Sender: TObject);
    procedure Tabela1Exit(Sender: TObject);
    procedure tLinKeyPress(Sender: TObject; var Key: Char);
    procedure tColKeyPress(Sender: TObject; var Key: Char);
  private
    TotAD_Dig:byte;

    nRow,nCol:integer;
    prv_grafico:^reg_grafico;

    function AD_Selecionado(arow1:integer):boolean;
    procedure AcertarValoresTabela;
    procedure AtualizarLinha(n1:integer);
    procedure AtualizarTabela;
    procedure PrepararJanela(opt1:byte);
    procedure ALterarValoresBoolean;


  public
    { Public declarations }

    procedure Acertar_Sequencia_Grafico(bool1:boolean);
    function  get_next_grafico(bool1:boolean):integer;

    function executar(opt1:byte):boolean;
  end;

var
  FRFConfigurarGraficos: TFRFConfigurarGraficos;

implementation

{$R *.DFM}

{ TConfigurarGraficos18 }

uses Rotinas_Uteis, Mensagem_erro, Selecionar_CanalAD; //, Mensagem_erro, Selecionar_CanalAD;

const  arr_ax: array [false..true] of string[10] = ('<Lim. Def>','<Automat.>');
       arr_tp: array [false..true] of string[10] = ('<Variavel>','<Fx.Passo>');


//******************************************************************************
//
procedure TFRFConfigurarGraficos.FormCreate(Sender: TObject);
const arrw1:array[1..12] of integer = (69,94,64,64,39,39,64,49,39,39,59,59);
var i1:integer;
    s1:string;
begin
  TotAD_Dig:=16;

  for i1:=1 to 12 do Tabela1.ColWidths[i1]:=arrw1[i1];
  Tabela1.Cells[1,0] :='X (Abscissas)';
  Tabela1.Cells[1,1] :='Y (Sobrepost)';

  for i1:=1 to 9 do
  begin
    str(i1:1,s1);   Tabela1.Cells[1,i1+1] :='Eixo Y'+s1;//+' (Ordenad.)';
  end;
  top:=50;
  left:=50;

end;


//******************************************************************************
//

procedure TFRFConfigurarGraficos.AtualizarLinha(n1:integer);
var s1:string;
    i1,p1,cn1:integer;
begin
  with prv_grafico^ do
  begin
    with axes_xty[tp_disp,n1-1] do
    begin
      s1:='';
      if (tp_disp=0) and (n1=0) then s1:='  Tempo (seg)'
      else
      begin
        if (n1>=0) and (ad_ass>0) then // nao sobreposto
        begin
          if (ad_ass<=TotAD_dig) then
          begin
            str(ad_ass:3,s1);
            s1:='AD'+s1+': '+conf_system^.Canais_AD[ad_ass].canal.mnemo;
          end
          else ad_ass:=0;
        end;
      end;
      Tabela1.Cells[2,n1]:=s1;


      if (ad_ass>0) or (n1<2) then
      begin
        if limites[1]>=limites[2] then
        begin
          limites[1]:=0;
          limites[2]:=10;
        end;

        if n_div=0 then
        begin
          n_div:=4;
          if fixa_passo then limites[2]:=limites[1]+passo*n_div
          else passo:=(limites[2]-limites[1])/n_div;
        end;

        str(limites[1]:10:3,s1);      Tabela1.Cells[ 3,n1]:=s1;
        str(limites[2]:10:3,s1);      Tabela1.Cells[ 4,n1]:=s1;
        str(c_dec:1,s1);              Tabela1.Cells[ 5,n1]:=s1;
        str(n_div:2,s1);              Tabela1.Cells[ 6,n1]:=s1;
        str(passo:10:3,s1);           Tabela1.Cells[ 7,n1]:=s1;
        str(fat_div:8:3,s1);          Tabela1.Cells[ 8,n1]:=s1;
                                      Tabela1.Cells[ 9,n1]:=simounao[PoeEscala];
                                      Tabela1.Cells[10,n1]:=simounao[plt_faixas];
                                      Tabela1.Cells[11,n1]:=arr_ax[EscalaAuto];
                                      Tabela1.Cells[12,n1]:=arr_tp[Fixa_Passo];

      end
      else
      begin
        for i1:=2 to 12 do Tabela1.Cells[i1,n1]:='';
      end;
    end;
  end;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.AtualizarTabela;
var i1:integer;
    s1:string;
begin
  with prv_grafico^ do
  begin
    if linhas[tp_disp]=0 then linhas[tp_disp]:=1
    else if linhas[tp_disp]>6 then linhas[tp_disp]:=6;
    if colunas[tp_disp]=0 then colunas[tp_disp]:=1
    else if colunas[tp_disp]>2 then colunas[tp_disp]:=2;
    str(linhas[tp_disp]:1,s1); tLin.Text:=s1;
    str(colunas[tp_disp]:1,s1); tCol.Text:=s1;
  end;
  for i1:=-1 to 9 do AtualizarLinha(i1+1); // passo a linha da tabela a desenhar
end;


//******************************************************************************
//
procedure TFRFConfigurarGraficos.PrepararJanela(opt1:byte);
const arr1:array[1..6] of string[20] = ('Gráfico modo X.t','Gráfico modo X.Y - 1','Gráfico modo X.Y - 2',
                                      'Gráfico modo X.Y - 3','Gráfico modo X.Y - 4','Gráfico modo X.Y - 5');

var s1:string;
    i1,tot1,n1:integer;
begin
  TabControl.Tabs.Clear;

  if opt1=0 then tot1:=1 else tot1:=6;
  for i1:=1 to tot1 do TabControl.Tabs.add(arr1[i1]);

  BtnModo.Visible:=(opt1>0);

  with prv_grafico^ do
  begin
    Sobrepor.Checked:=sobrep;
    str(dt_clear:6,s1);  DtLimpar.Text:=s1;
    str(pt_alisa:3,s1);   PtAlisa.Text:=s1;

    TriggerAtivo.Checked:=trg_actv;
    str(trg_level:12:3,s1);   ValTrigger.text:=s1;
    CondTrigger.ItemIndex:=trg_Tipo;

    n1:=get_next_grafico(true);
    if n1=0 then BtnModo.Caption:='Modo X.t'
    else
    begin
      str(n1:1,s1);
      BtnModo.Caption:='Modo X.Y '+s1;
    end;

    TabControl.TabIndex:=tp_disp;
    
    AtualizarTabela;

    Tabela1.Row:=0;
    tabela1.Col:=2;
    nRow:=0;
    nCol:=2;
    Tabela1.Options:=Tabela1.Options-[goediting];
  end;
end;




//******************************************************************************
//
function TFRFConfigurarGraficos.executar(opt1:byte): boolean;
begin
  new(prv_grafico);
  prv_grafico^:=conf_system^.FRF_grafico;

  PrepararJanela(opt1);

  ShowModal;

  if ModalResult=MrOk then conf_system^.FRF_grafico:=prv_grafico^;

  dispose(prv_grafico);
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.Real_KeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','e','E','+','-'])) and (ord(key)>31) then
  begin
    key:=#0;
    beep;;
  end;
end;


//******************************************************************************
//
procedure TFRFConfigurarGraficos.Integer_KeyPress(Sender: TObject;var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then
  begin
    key:=#0;
    beep;
  end;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.SobreporClick(Sender: TObject);
begin
  prv_grafico^.sobrep:=Sobrepor.Checked;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.TriggerAtivoClick(Sender: TObject);
begin
  prv_grafico^.trg_actv:=TriggerAtivo.Checked;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.DtLimparExit(Sender: TObject);
var i1:integer;   s1:string;
begin
  if Converte_string_inteiro(dtLimpar.Text,i1) then prv_grafico^.dt_clear:=i1;
  str(prv_grafico^.dt_clear:6,s1);  DtLimpar.Text:=s1;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.PtAlisaExit(Sender: TObject);
var i1:integer;   s1:string;
begin
  if Converte_string_inteiro(PtAlisa.Text,i1) then prv_grafico^.pt_alisa:=i1;
  str(prv_grafico^.Pt_Alisa:6,s1);  PtAlisa.Text:=s1;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.ValTriggerExit(Sender: TObject);
var r1:single;   s1:string;
begin
  if Converte_string_real(ValTrigger.Text,r1) then prv_grafico^.trg_level:=r1;
  str(prv_grafico^.trg_level:12:3,s1);  ValTrigger.Text:=s1;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.CondTriggerChange(Sender: TObject);
begin
  prv_grafico^.trg_Tipo:=CondTrigger.ItemIndex;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.BtnModoClick(Sender: TObject);
var n1:integer;
    s1:string;
begin
  with prv_grafico^ do
  begin
    tp_disp:=get_next_grafico(true);
    n1:=get_next_grafico(true);
    if n1=0 then BtnModo.Caption:='Modo X.t'
    else
    begin
      str(n1:1,s1);
      BtnModo.Caption:='Modo X.Y '+s1;
    end;

//    if tp_disp=0 then tp_disp:=1 else tp_disp:=0;
//    if tp_disp=0 then BtnModo.Caption:='Modo X.t' else BtnModo.Caption:='Modo X.Y';
    TabControl.TabIndex:=tp_disp;
    AtualizarTabela;
  end;
end;


//******************************************************************************
//******************************************************************************
//******************************************************************************
//
function TFRFConfigurarGraficos.AD_Selecionado(arow1: integer): boolean;
var bool1:boolean;
begin
  bool1:=false;
  with prv_grafico^ do
  begin
    if (aRow1=1) or ((aRow1=0)and(tp_disp=0))then bool1:=true
    else bool1:= axes_xty[tp_disp,ARow1-1].ad_ass>0;
  end;
  AD_Selecionado:=bool1;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.AcertarValoresTabela;
var r1:single;
    i1,n1,cn1:integer;
    bool1:boolean;
    s1:string;
    min1,max1:single;
begin
//  if (Tabela1.Row<>1) and (not AD_Selecionado(Tabela1.Row)) then exit;
  s1:=Tabela1.Cells[nCol,nRow]; // Tabela1.Col,Tabela1.Row];

  with prv_grafico^ do
  begin
    with axes_xty[tp_disp,nRow-1] do
    begin
      if (nRow=0) and (tp_disp=0) then min1:=0 else min1:=-999999;
      max1:=999999;
      if ad_ass>0 then
      begin
        max1:=conf_system^.Canais_AD[ad_ass].canal.escala_v10;
        min1:=-max1;
      end;

      case nCol of
        2 :; //selecionar canal AD
        3:if Converte_string_real(s1,r1) then
          begin
            if r1>max1 then r1:=max1
            else if r1<min1 then r1:=min1;
            if r1>=limites[2] then MensagemErro.executar(2300,'Limite Inferior Definido Maior que o Superior.','')
            else
            begin
              limites[1]:=r1;
              if fixa_passo then
              begin
                if (tp_disp=0) and (Tabela1.Row=0) then
                begin
                  limites[1]:=0;
                  limites[2]:=limites[1]+passo*n_div;
                end
                else limites[2]:=limites[1]+passo*n_div;
              end
              else passo:=(limites[2]-limites[1])/n_div;
            end;
          end;
        4:if Converte_string_real(s1,r1) then
          begin
            if r1>max1 then r1:=max1
            else if r1<min1 then r1:=min1;
            if r1<=limites[1] then MensagemErro.executar(2300,'Limite Superior Definido Menor que o Inferior.','')
            else
            begin
              limites[2]:=r1;
              if fixa_passo then
              begin
                if (tp_disp=0) and (Tabela1.Row=0) then
                begin
                  limites[1]:=0;
                  limites[2]:=limites[1]+passo*n_div;
                end
                else limites[1]:=limites[2]-passo*n_div;
              end
              else passo:=(limites[2]-limites[1])/n_div;
            end;
          end;
        5:if Converte_string_inteiro(s1,i1) then
          begin
            if i1>3 then i1:=3;   if i1<0 then i1:=0;
            c_dec:=i1;
          end;
        6:if Converte_string_inteiro(s1,i1) then
          begin
            if i1>25 then i1:=25;   if i1<1 then i1:=1;

            n_div:=i1;
            if fixa_passo then limites[2]:=limites[1]+passo*n_div
            else passo:=(limites[2]-limites[1])/n_div;

          end;
        7:if Converte_string_real(s1,r1) then
          begin
            r1:=abs(r1);     if r1>999999 then r1:=999999;    if r1<0.001  then r1:=0.001;
            passo:=r1;

            limites[2]:=limites[1] + passo*n_div;
          end;
        8:if Converte_string_real(s1,r1) then
          begin
            r1:=abs(r1);
            if r1>9999 then r1:=9999;
            if r1<0.001 then r1:=0.001;

            fat_div:=r1;
          end;
      end;
      AtualizarLinha(nRow);
    end;
  end;
end;

procedure TFRFConfigurarGraficos.ALterarValoresBoolean;
begin
  with prv_grafico^ do
    with axes_xty[tp_disp,nRow-1] do
    begin
      case nCol of
        9:PoeEscala:=not PoeEscala;// mostrar grade
        10:plt_faixas:=not plt_faixas;// mostrar faixas
        11:EscalaAuto:=not EscalaAuto;// tipo de escala
        12:Fixa_Passo:=not fixa_passo;//forma de geracao da escala
      end;
    end;
  AtualizarLinha(nRow);
end;



//******************************************************************************
//
procedure TFRFConfigurarGraficos.Tabela1DrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  if (ACol=0) and (ARow>1) then
  begin
    begin
      Tabela1.Canvas.brush.Color:=prv_grafico^.CorGrafico[ARow-1];
      Tabela1.Canvas.TextRect(Rect,Rect.Left,Rect.Top,Tabela1.Cells[aCol,aRow]);
    end;
  end;
end;


//******************************************************************************
//
procedure TFRFConfigurarGraficos.Tabela1DblClick(Sender: TObject);
var
  C1,R1: Longint;
  pt1:TPoint;
  n1:integer;
begin
  pt1:=Tabela1.ScreenToClient(Mouse.CursorPos);
  Tabela1.MouseToCell(pt1.X, pt1.Y, C1, R1);

  with prv_grafico^ do
  begin
    case c1 of
      0:if (r1>1) then
        begin
          ColorDialog1.Color:=CorGrafico[r1-1];
          if ColorDialog1.execute then
          begin
            CorGrafico[r1-1]:=ColorDialog1.Color;
            Tabela1.Cells[0,r1]:='';
          end;
        end;
      2:if r1<>1 then
        begin
          n1:=0;
          if (tp_disp=0) and (r1=0) then exit;
          with axes_xty[tp_disp,r1-1] do
          begin
            if (r1>0) and (ad_ass>0) then // nao sobreposto
            begin
              if (ad_ass<=TotAD_dig) then n1:=ad_ass;
             end;
            if SelecionarCanalAD.executar(n1) then
            begin
              ad_ass:=n1;
              AtualizarLinha(r1);
            end;
          end;
          Acertar_Sequencia_Grafico(true);
        end;
      else AlterarValoresBoolean;
    end;
  end;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  with prv_grafico^ do
  begin
    if  (Acol in [3..8]) and AD_Selecionado(ARow)
    then Tabela1.Options:=Tabela1.Options+[goediting]
    else Tabela1.Options:=Tabela1.Options-[goediting];
  end;
  AcertarValoresTabela;

  nRow:=aRow;
  nCol:=aCol;

end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.Tabela1KeyPress(Sender: TObject;
  var Key: Char);
var bool1:boolean;
    mx1:byte;
begin
  bool1:=false;
  Case ncol of
    3,4,7,8:begin
        if ncol=8 then mx1:=8 else mx1:=10;
        if (key in ['0'..'9',',','.','+','-']) then
        begin
          if length(tabela1.cells[ncol,nRow])>mx1 then bool1:=true
        end
        else
        begin
          if (ord(key)>31) then bool1:=false
          else if key=#13 then AcertarValoresTabela;
        end;
      end;
    5,6:begin
        if ncol=5 then mx1:=1 else mx1:=2;
        if (key in ['0'..'9']) then
        begin
          if length(tabela1.cells[nCol,nRow])>mx1 then bool1:=true
        end
        else
        begin
          if (ord(key)>31) then bool1:=true
          else if key=#13 then AcertarValoresTabela;
        end;
      end;
    2:AcertarValoresTabela;
    9..12:if key=#13 then AlterarValoresBoolean;
  end;

  if bool1 then
  begin
    key:=#0;
    beep;
  end;

end;



procedure TFRFConfigurarGraficos.TabControlChange(Sender: TObject);
begin
  if (TabControl.TabIndex<0) or (TabControl.TabIndex>5) then TabControl.TabIndex:=0;
  if TabControl.TabIndex<>prv_grafico^.tp_disp then
  begin
    prv_grafico^.tp_disp:=TabControl.TabIndex;
    AtualizarTabela;
  end;

end;

procedure TFRFConfigurarGraficos.Tabela1Exit(Sender: TObject);
begin
  AcertarValoresTabela;
end;

//******************************************************************************
//
procedure TFRFConfigurarGraficos.Acertar_Sequencia_Grafico(bool1:boolean);
var i1:integer;
    tot1,ad1,tp1:integer;

begin

  with conf_system^ do
  begin
    if bool1 then
    begin
      prv_grafico^.TotSel[prv_grafico^.tp_disp]:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
        with prv_grafico^.axes_xty[prv_grafico^.tp_disp,i1] do  // acho se esta associado a algum grafico
        begin
          if (ad_ass<=TotAD_dig) and (ad_Ass>0) then
          begin
            inc(prv_grafico^.TotSel[prv_grafico^.tp_disp]);
            prv_grafico^.SeqSel[prv_grafico^.tp_disp,i1]:=prv_grafico^.TotSel[prv_grafico^.tp_disp];
          end
          else ad_ass:=0;
        end;
    end
    else
    begin
      FRF_grafico.TotSel[FRF_grafico.tp_disp]:=0;
      for i1:=1 to MAX_CANAIS_DISPLAY do
        with FRF_grafico.axes_xty[FRF_grafico.tp_disp,i1] do  // acho se esta associado a algum grafico
        begin
          if (ad_ass<=TotAD_dig) and (ad_Ass>0) then
          begin
            inc(FRF_grafico.TotSel[FRF_grafico.tp_disp]);
            FRF_grafico.SeqSel[FRF_grafico.tp_disp,i1]:=FRF_grafico.TotSel[FRF_grafico.tp_disp];
          end
          else ad_ass:=0;
        end;
    end;
  end;
end;

function TFRFConfigurarGraficos.get_next_grafico(bool1: boolean): integer;
var n1:integer;
begin
  if bool1 then
  begin
    with prv_grafico^ do
    begin
      n1:=tp_disp;
      repeat
        inc(n1);  if n1>5 then n1:=0;
      until (n1=0) or (axes_xty[n1,-1].ad_ass>0);
      if (tp_disp=n1) then
        if n1>0 then n1:=0 else n1:=1;
    end;
  end
  else
  begin
    with conf_system^.FRF_grafico do
    begin
      n1:=tp_disp;
      repeat
        inc(n1);  if n1>5 then n1:=0;
      until (n1=0) or (axes_xty[n1,-1].ad_ass>0);
      if (tp_disp=n1) then
        if n1>0 then n1:=0 else n1:=1;
    end;
  end;
  get_next_grafico:=n1;
end;

procedure TFRFConfigurarGraficos.tLinKeyPress(Sender: TObject; var Key: Char);
var s1:string; i1:integer;
begin
  if key in ['1'..'6'] then
  begin
    s1:=key;
    if Converte_string_inteiro(s1,i1) then
      with prv_grafico^ do Linhas[tp_disp]:=i1;
    tLin.Text:=s1;
  end;
  key:=#0;
end;

procedure TFRFConfigurarGraficos.tColKeyPress(Sender: TObject; var Key: Char);
var s1:string; i1:integer;
begin
  if key in ['1','2'] then
  begin
    s1:=key;
    if Converte_string_inteiro(s1,i1) then
      with prv_grafico^ do colunas[tp_disp]:=i1;
    tCol.Text:=s1;
  end;
  key:=#0;
end;

end.

