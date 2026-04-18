unit Grafico_escalas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons,structure, ExtCtrls, OleCtrls,
  CWUIControlsLib_TLB, RealEdit;

type
  TConfigurarEscalas = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    GroupBoxX: TGroupBox;
    EscalaGlobalX: TRadioGroup;
    GroupBoxY: TGroupBox;
    GroupBox1: TGroupBox;
    ListaGrafico: TListBox;
    RadioGEscalaIY: TRadioGroup;
    CheckBUsaYIndividual: TCheckBox;
    ColorDialog1: TColorDialog;
    Usa_Tempo: TCheckBox;
    NomeCanalX: TComboBox;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    MostrarCorTracoEscala: TEdit;
    GroupBox4: TGroupBox;
    MostrarCorFundoEscala: TEdit;
    AlteraCorFundo: TButton;
    EscalaGlobalY: TRadioGroup;
    Eixo_Y_Porcent_Auto: TCheckBox;
    Button2: TButton;
    TabelaEscalas: TStringGrid;
    YSimetrica: TCheckBox;
    BtnGlobal: TCWButton;
    Label2: TLabel;
    TipoGrafico0: TComboBox;
    Label3: TLabel;
    Label4: TLabel;
    NDecGlobal: TSEdit;
    NDecIndiv: TSEdit;
    procedure FormActivate(Sender: TObject);
    procedure AlteraCorEscalaClick(Sender: TObject);
    procedure AlteraCorFundoEscala(Sender: TObject);
    procedure ListaGraficoClick(Sender: TObject);
    procedure CheckBUsaYIndividualClick(Sender: TObject);
    procedure RadioGEscalaIYExit(Sender: TObject);
    procedure Usa_TempoClick(Sender: TObject);
    procedure TabelaEscalasSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure TabelaEscalasGetEditMask(Sender: TObject; ACol,ARow: Integer; var Value: String);
    procedure TabelaEscalasKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaEscalasExit(Sender: TObject);
    procedure TabelaEscalasMoved(Sender: TObject; FromIndex,ToIndex: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure TabelaEscalasDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure NDecIndivValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);

  private
    AtuRow1,AtuCol1:integer;

    procedure ConfigurarCelulaGrafico(Col,Row:integer);
    procedure EscalaAutomatica;
    procedure ConfigurarFixaPorc;
{    procedure AcertaValoresTAbela; }
    procedure AcertarItensAtivos;
    procedure AcertaValoresTabela;

  public
    Pode_XY:boolean;
    DadosEscalas:array[0..16] of reg_escala;
    Total_Graficos:byte;

    function executar(Pd_XY:boolean; Tot_gr:integer; var grafico:reg_config_grafico): boolean;

  end;

var
  ConfigurarEscalas: TConfigurarEscalas;

implementation

uses dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}



const
  arr_tp_escala:array[false..true] of string[14] = ('<   Manual   >','< Automática >');

procedure TConfigurarEscalas.FormActivate(Sender: TObject);
const
  arr1:array[1..9] of string[20] = ('','       Escala','     Mínimo','     Máximo',' Divisões',
                                       'Interv.da Escala','% do Gráfico','   Fixa %','C.Dec');
  arr2:array[1..17] of string[12] = (' Eixo X'     ,' Gráfico Y1 ',' Gráfico Y2 ',' Gráfico Y3 ',' Gráfico Y4',' Gráfico Y5',
                                     ' Gráfico Y6 ',' Gráfico Y7 ',' Gráfico Y8 ',' Gráfico Y9 ',' Gráfico Y10',' Gráfico Y11',
                                     ' Gráfico Y12',' Gráfico Y13',' Gráfico Y14',' Gráfico Y15',' Gráfico Y16');

var i1,i2:integer;
s1:string;
    arr_s1:array[0..8] of string;

begin
  for i1:=1 to 9  do TabelaEscalas.Cells[i1-1,0]:=arr1[i1];
  for i1:=1 to 17 do TabelaEscalas.Cells[0,i1]:=arr2[i1];

  { atualizar com os valores de configuracao }

  for i1:=1 to 17 do
    with DadosEscalas[i1-1] do
    begin
      if (i1<=(Total_Graficos+1)) then
      begin
        arr_s1[1]:=arr_tp_escala[EscalaAuto];
        str(min:10:3,s1);           arr_s1[2]:=s1;
        str(max:10:3,s1);           arr_s1[3]:=s1;
        str(NDivisoes:2,s1);        arr_s1[4]:=s1;
        str(Delta:10:3,s1);         arr_s1[5]:=s1;
        if i1=1 then s1:='-------' else str(porcent:3:2,s1);      tiraEspacos(s1); arr_s1[6]:=s1;
        if i1=1 then s1:='-------'else s1:=SimOuNao[FixaPorc];  arr_s1[7]:=s1;
        str(cDecim:1,s1);           arr_s1[8]:=s1;
      end
      else
        for i2:=1 to 8 do arr_s1[i2]:='-------';

      for i2:=1 to 8 do
        ConfigurarEscalas.TabelaEscalas.Cells[i2,i1]:=arr_s1[i2];

    end;

  ListaGrafico.ItemIndex:=0;
  RadioGEscalaIY.ItemIndex:=DadosEscalas[1].TipoEscala;
  CheckBUsaYIndividual.Checked:= DadosEscalas[1].UsaEscalaIndiv;
  Eixo_Y_porcent_Auto.Checked:= DadosEscalas[0].FixaPorc;
{  MostrarCorTracoEscala.Color :=CorEscalas;
  MostrarCorFundoEscala.Color :=CorFundoEscalas;}

  AcertarItensAtivos;
  ConfigurarCelulaGrafico(2,1);
  TabelaEscalas.Row:=1;
  TabelaEscalas.Col:=2;

  top:=20;
  left:=20;
end;

procedure TConfigurarEscalas.AcertarItensAtivos;
begin
  RadioGEscalaiY.Enabled:=CheckBUsaYIndividual.Checked;
  Label3.Enabled:= CheckBUsaYIndividual.Checked;
  NDecIndiv.Enabled:= CheckBUsaYIndividual.Checked;

  EscalaGlobalY.Enabled := not CheckBUsaYIndividual.Checked;
  Label4.Enabled        := not CheckBUsaYIndividual.Checked;
  NDecGlobal.Enabled    := not CheckBUsaYIndividual.Checked;
end;


procedure TConfigurarEscalas.Usa_TempoClick(Sender: TObject);
begin
  Label1.Enabled:= not Usa_Tempo.Checked;
  NomeCAnalX.Enabled:= not Usa_Tempo.Checked;
end;


procedure TConfigurarEscalas.AlteraCorEscalaClick(Sender: TObject);
begin
  ColorDialog1.Color:=MostrarCorTracoEscala.Color;
  if colordialog1.execute then
    MostrarCorTracoEscala.color:=colordialog1.Color;
end;


procedure TConfigurarEscalas.AlteraCorFundoEscala(Sender: TObject);
begin
  ColorDialog1.Color:=MostrarCorFundoEscala.Color;
  if colordialog1.execute then
    MostrarCorFundoEscala.color:=colordialog1.Color;
end;


procedure TConfigurarEscalas.ListaGraficoClick(Sender: TObject);
var i:byte;
begin
  i:=ListaGrafico.itemindex+1;
  RadioGEscalaIY.ItemIndex:=DadosEscalas[i].TipoEscala;
  CheckBUsaYIndividual.Checked:= DadosEscalas[i].UsaEscalaIndiv;
  NDecIndiv.Value:=DadosEscalas[i].Ndecadas;

end;


procedure TConfigurarEscalas.CheckBUsaYIndividualClick(Sender: TObject);
begin
  DadosEscalas[ListaGrafico.itemindex+1].UsaEscalaIndiv:=CheckBUsaYIndividual.Checked;
  AcertarItensAtivos;
end;


procedure TConfigurarEscalas.RadioGEscalaIYExit(Sender: TObject);
begin
  DadosEscalas[ListaGrafico.itemindex+1].TipoEscala:=RadioGEscalaIY.ItemIndex;
end;


{ Procedimentos da tabela de Graficos }

procedure TConfigurarEscalas.ConfigurarCelulaGrafico(Col,Row:integer);
begin
  if (col in [1,7]) or ((col=6) and (row=1)) or (row>(Total_Graficos+1)) then
    TabelaEscalas.Options:=TabelaEscalas.Options-[goediting]
  else TabelaEscalas.Options:=TabelaEscalas.Options+[goediting];

  if (AtuCol1<>col) or (AtuRow1<>row) then
  begin
    acertavaloresTabela;
    AtuCol1:=col;
    AtuRow1:=Row;
  end;
end;


procedure TConfigurarEscalas.EscalaAutomatica;
var s1:string;
begin
  if (atuCol1<>1) or (AtuRow1>(Total_Graficos+1)) then exit;
  DadosEscalas[AtuRow1-1].EscalaAuto:=not DadosEscalas[AtuRow1-1].escalaAuto;
  s1:=arr_tp_escala[DadosEscalas[AtuRow1-1].escalaAuto];
  TabelaEscalas.Cells[1,AtuRow1]:=s1;
end;


function TConfigurarEscalas.executar(Pd_XY:boolean; Tot_gr:integer; var grafico:reg_config_grafico): boolean;
var  i1:integer;
begin
  executar:=false;
    grafico.TipoTracado:=0;  { por enquanto }

    Label2.visible:=false;
    TipoGrafico0.Visible:=false;
    if grafico.tipo_arquivo >9 then { frequencia }
    begin
      Label1.Visible:=false;
      NomeCanalX.Visible:=false;
      usa_Tempo.Visible:=false;
      GroupBoxX.Width:=136;
      EscalaGlobalX.Left:=10;
      EscalaGlobalX.Top:=20;
      EscalaGlobalX.Height:=81;

      if grafico.tipo_arquivo>=30 then
      begin
        GroupBox2.Left:=5;

        GroupBoxX.Visible:=false;
        EscalaGlobalX.Visible:=false;
        EscalaGlobaly.Visible:=false;
        EscalaGlobalX.ItemIndex:=0;
        EscalaGlobalY.ItemIndex:=0;

        RadioGEscalaIY.visible:=false;

        YSimetrica.Visible:=false;
        YSimetrica.Checked:=false;
      end
      else
      begin
        Label2.Left:=220;
        TipoGrafico0.Left:=220;
        TipoGrafico0.ItemIndex:= grafico.tipo_grafico-1;
        if TipoGrafico0.ItemIndex<0 then TipoGrafico0.ItemIndex:=0;

        Label2.visible:=true;
        TipoGrafico0.Visible:=true;
      end;
    end;


    ConfigurarEscalas.Width:=640;
    ConfigurarEscalas.left:=20;
    ConfigurarEscalas.Top:=20;
    Usa_Tempo.Checked:=grafico.UsaEixoXTempo;

    Pode_XY:=Pd_XY;
{    Pode_XY:=(Total_Canais>0);
    aux1:=arr_Canais[1,1];
    for i1:=1 to Total_Canais do
      if (aux1<>arr_Canais[i1,1]) then Pode_XY:=false;}

    Usa_Tempo.enabled:=Pode_XY;
{    if Pode_XY then
    begin
      for i1:=0 to Total_Canais-1 do
        NomeCanalX.Items.Add(ListaCanais.Items[i1]);
      if (Grafico.Canal_X>0) then NomeCanalX.itemIndex:=Grafico.Canal_X-1;
    end;  }

    Total_Graficos:=tot_gr;
{    Total_Graficos:=0;
    for i1:=1 to Total_Canais_Plotar do
      if Canais_Plotar[i1,1]>Total_Graficos then Total_Graficos:=Canais_Plotar[i1,1];
}
    DadosEscalas[0]:=grafico.EscalaX[1];

    NDecGlobal.Value:=grafico.EscalaY[1].Ndecadas;

    EscalaGlobalX.ItemIndex:=Grafico.EscalaX[1].TipoEscala;
    EscalaGlobalY.ItemIndex:=Grafico.EscalaLinearYGlb;

    MostrarCorTracoEscala.Color :=Grafico.CorTexto;
    MostrarCorFundoEscala.Color :=grafico.CorFundoExterno;

    for i1:=1 to 16 do DadosEscalas[i1]:=grafico.EscalaY[i1];

    showModal;

    if ConfigurarEscalas.ModalResult=MrOk then
    begin
      executar:=true;
//      grafico.tipo_grafico:=TipoGrafico0.ItemIndex+1;

      DadosEscalas[0].FixaPorc:=Eixo_Y_porcent_Auto.Checked;

      grafico.EscalaX[1]:=DadosEscalas[0];
      for i1:=1 to 16 do
      begin
        grafico.EscalaY[i1]:=DadosEscalas[i1];
        if not DadosEscalas[i1].UsaEscalaIndiv then
        begin
          grafico.EscalaY[i1].Ndecadas:=NDecGlobal.Value;
        end;
      end;

      Grafico.EscalaX[1].TipoEscala:=EscalaGlobalX.ItemIndex;

      Grafico.CorTexto := MostrarCorTracoEscala.Color;
      grafico.CorFundoExterno := MostrarCorFundoEscala.Color;

      for i1:=1 to 4 do
        grafico.EscalaX[i1].CorEscala:=grafico.CorTexto;
      for i1:=1 to 16 do
        grafico.EscalaY[i1].CorEscala:=grafico.CorTexto;

      if pode_XY then Grafico.Canal_X:=NomeCanalX.itemIndex+1
      else Grafico.Canal_X:=0;

      Grafico.EscalaLinearYGlb:=EscalaGlobalY.ItemIndex;

      grafico.UsaEixoXTempo:=Usa_Tempo.Checked;


    end;
    NomeCanalX.Clear;

    if grafico.tipo_arquivo >9 then { frequencia }
    begin
      Label1.Visible:=true;
      NomeCanalX.Visible:=true;
      usa_Tempo.Visible:=true;
      GroupBoxX.Width:=346;
      EscalaGlobalX.Left:=225;
      EscalaGlobalX.Top:=10;
      EscalaGlobalX.Height:=51;

    end;

end;

procedure TConfigurarEscalas.ConfigurarFixaPorc;
var s1:string;
begin
  if (AtuCol1<>7) or (AtuRow1=1) or (AtuRow1>(Total_Graficos+1)) then exit;

  DadosEscalas[AtuRow1].FixaPorc:=not DadosEscalas[AtuRow1].FixaPorc;
  s1:=SimOuNao[DadosEscalas[AtuRow1].FixaPorc];
  ConfigurarEscalas.TabelaEscalas.Cells[7,AtuRow1]:=s1;

end;

procedure TConfigurarEscalas.TabelaEscalasSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  AcertaValoresTabela;
  ConfigurarCelulaGrafico(ACol,ARow);
end;

procedure TConfigurarEscalas.TabelaEscalasGetEditMask(Sender: TObject;
  ACol, ARow: Integer; var Value: String);
begin
  if ACol=6 then value:='000;1; ';   { controlo so um inteiro }
end;

procedure TConfigurarEscalas.TabelaEscalasKeyPress(Sender: TObject;
  var Key: Char);
var s1:string;
    i1:integer;
    bool1:boolean;
begin
  bool1:=true;
  with TabelaEscalas do
  begin
    case AtuCol1 of
      1:begin
          if key=' ' then EscalaAutomatica;
          key:=#0;
          bool1:=false;
        end;
      2,3,5,6:begin
              if (key in ['0'..'9',',','.','e','E','+','-']) then
              begin
                if length(cells[AtuCol1,atuRow1])>12 then key:=#0
                else bool1:=false;
              end
              else
                if (ord(key)>31) then key:=#0
                else bool1:=false;
            end;
      4:begin
            if (key in ['0'..'9']) then
            begin
              if length(cells[4,atuRow1])>3 then key:=#0
              else
              begin
                s1:=cells[4,atuRow1];
                if Converte_string_inteiro(s1,i1) then
                begin
                  if (i1>20) then cells[4,atuRow1]:='20'
                end
                else bool1:=false;
              end;
            end
            else
              if (ord(key)>31) then key:=#0
              else bool1:=false;
          end;
      7:ConfigurarFixaPorc;
      8:begin
          if (key in ['0'..'3']) then
          begin
            cells[8,atuRow1]:=key;
            bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0;
        end;
    end;
  end;
  if bool1 then beep;
end;

procedure TConfigurarEscalas.AcertaValoresTabela;
var s1:string;
    i0,i1,ini,fin:integer;
    r1:single;

begin
  if (AtuRow1>(Total_Graficos+1)) {or (AtuRow1<2)} or (AtuCol1=0)  then exit;

  s1:=TabelaEscalas.Cells[AtuCol1,AtuRow1];
  with DadosEscalas[AtuRow1-1] do
  begin
    if NDivisoes<=0 then NDivisoes:=1;
    case AtuCol1 of
      1:;
      2:if Converte_string_real(s1,r1) then     { minimo }
        begin
          if r1>max then mensagem_erro(900,'Valor Mínimo definido é maior que Valor Máximo.','')
          else
          begin
            if BtnGlobal.Value and (AtuRow1>1) then
            begin
              for i1:=2 to Total_Graficos+1 do
              begin
                DadosEscalas[i1].min:=r1;
                DadosEscalas[i1].Delta:=(max-min)/NDivisoes;
              end;
            end
            else
            begin
              min:=r1;
              Delta:=(max-min)/NDivisoes;
            end;

          end;
        end;
      3:if Converte_string_real(s1,r1) then     { maximo }
        begin
          if r1<min then mensagem_erro(900,'Valor Máximo definido é menor que Valor Mínimo.','')
          else
          begin
            if BtnGlobal.Value and (AtuRow1>1) then
            begin
              for i1:=2 to Total_Graficos+1 do
              begin
                DadosEscalas[i1].max:=r1;
                DadosEscalas[i1].Delta:=(max-min)/NDivisoes;
              end;
            end
            else
            begin
              max:=r1;
              Delta:=(max-min)/NDivisoes;
            end;
          end;
        end;
      4:if Converte_string_inteiro(s1,i0) then  { divisoes }
        begin
          if (i0>0) and (i0<=20) then
          begin
            if BtnGlobal.Value  and (AtuRow1>1)then
            begin
              for i1:=2 to Total_Graficos+1 do
              begin
                DadosEscalas[i1].NDivisoes:=i0;
                DadosEscalas[i1].Delta:=(max-min)/i0;
              end;
            end
            else
            begin
              NDivisoes:=i0;
              Delta:=(max-min)/i0;
            end;
          end
          else mensagem_erro(900,'Numero de Divisoes Inválida.','');
        end;
      5:if Converte_string_real(s1,r1) then     { delta }
        begin
          if r1>1e-3 then
          begin
            if BtnGlobal.Value  and (AtuRow1>1)then
            begin
              for i1:=2 to Total_Graficos+1 do
              begin
                DadosEscalas[i1].max:=min+r1*NDivisoes;
                DadosEscalas[i1].Delta:=r1;
              end;
            end
            else
            begin
              max:=min+r1*NDivisoes;
              Delta:=r1;
            end;
          end
          else  mensagem_erro(900,'Intervalo das Divisões Invalido.','');
        end;
      6:if (AtuRow1>1) then
        begin
          if Converte_string_real(s1,r1) then  { largura do gráfico }
          begin
            if (r1>0) and (r1<=100) then porcent:=r1;
            str(porcent:3:2,s1);      tiraEspacos(s1); ConfigurarEscalas.TabelaEscalas.Cells[AtuCol1,AtuRow1]:=s1;
          end;
        end;
      7:if BtnGlobal.Value then
        begin
          for i1:=2 to Total_Graficos+1 do DadosEscalas[i1].FixaPorc:=FixaPorc;
        end;
      8:if Converte_string_inteiro(s1,i0) then  { divisoes }
        begin
          if (i0>=0) and (i0<=3) then
          begin
            if BtnGlobal.Value  and (AtuRow1>1)then
            begin
              for i1:=2 to Total_Graficos+1 do DadosEscalas[i1].cDecim:=i0;
            end
            else cDecim:=i0;
          end
          else mensagem_erro(900,'Numero de Casas Decimais Inválido.','');
        end;
    end;
    if BtnGlobal.Value then
    begin
      ini:=2;
      fin:=Total_Graficos+1;
    end
    else
    begin
      ini:=AtuRow1;
      fin:=AtuRow1;
    end;
    for i1:=ini to fin do
    begin
      s1:=arr_tp_escala[EscalaAuto]; ConfigurarEscalas.TabelaEscalas.Cells[1,i1]:=s1;
      str(min:10:3,s1);              ConfigurarEscalas.TabelaEscalas.Cells[2,i1]:=s1;
      str(max:10:3,s1);              ConfigurarEscalas.TabelaEscalas.Cells[3,i1]:=s1;
      str(NDivisoes:2,s1);           ConfigurarEscalas.TabelaEscalas.Cells[4,i1]:=s1;
      str(Delta:10:3,s1);            ConfigurarEscalas.TabelaEscalas.Cells[5,i1]:=s1;
      s1:=SimOuNao[FixaPorc];        ConfigurarEscalas.TabelaEscalas.Cells[7,i1]:=s1;
      str(cDecim:1,s1);              ConfigurarEscalas.TabelaEscalas.Cells[8,i1]:=s1;
    end;
  end;
end;




procedure TConfigurarEscalas.TabelaEscalasExit(Sender: TObject);
begin
   AcertaValoresTabela;
end;

procedure TConfigurarEscalas.TabelaEscalasMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  acertavaloresTabela;
end;

procedure TConfigurarEscalas.BitBtn1Click(Sender: TObject);
var i1:integer;
begin
  for i1:=1 to Total_Graficos do DadosEscalas[i1].EscalaSimetrica:=YSimetrica.Checked;

  ModalResult:=mrOk;

end;

procedure TConfigurarEscalas.TabelaEscalasDblClick(Sender: TObject);
begin
  ConfigurarFixaPorc;
  EscalaAutomatica;
end;

procedure TConfigurarEscalas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  acertavaloresTabela;
end;

procedure TConfigurarEscalas.NDecIndivValueChanged(Sender: TObject; IsUpDown: Boolean;Value: Variant);
var i:byte;
begin
  i:=ListaGrafico.itemindex+1;
  DadosEscalas[i].Ndecadas:=Value;

end;

end.


