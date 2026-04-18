unit Parametros_geracao_regular;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, Menus, ExtCtrls,structure, OleCtrls, AxCtrls,
  DbOleCtl;

type
  TParametrosGeracaoRegular = class(TForm)
    TabelaGeracao: TStringGrid;
    BtnOk: TBitBtn;
    BtnCancela: TBitBtn;
    BtnGlobal: TSpeedButton;
    procedure TabelaGeracaoKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaGeracaoColumnMoved(Sender: TObject; FromIndex,ToIndex: Integer);
    procedure TabelaGeracaoRowMoved(Sender: TObject; FromIndex,ToIndex: Integer);
    procedure TabelaGeracaoSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure TabelaGeracaoDblClick(Sender: TObject);
  private
    AtuRow1,AtuCol1:integer;

    total_da_actv:byte;
    canal_da_ass :array[1..MAX_CANAIS_DA] of byte;


    reg_cnf:ptr_arr_geracao;
    reg1   :ptr_Param_calculo;

    Tipo_geracao:byte;

    procedure PrepararTabela;

    procedure ConfigurarCelulaGrafico(Col,Row:integer);
    procedure AcertaValoresTabela;
    procedure Acerta_Campo_boolean;
  public
    { Public declarations }

    function executar(p1:ptr_Param_calculo):boolean;

  end;

var
  ParametrosGeracaoRegular: TParametrosGeracaoRegular;

implementation

uses rotinas_uteis, dialogos_uteis;

{$R *.DFM}

procedure TParametrosGeracaoRegular.PrepararTabela;
const
  arr1:array[1..9] of string[24] = ('Amplitude do Sinal     ','Sinal Simétrico       ','Offset do Sinal       ',
                                     'Frequencia Inicial[Hz]','Frequencia Final  [Hz]','Taxa para Sweep [Hz/s]',
                                     'Sweep Bi-Direc em Freq','Atraso do Canal  [seg]','Fase Inicial   [graus]');

var i1:integer;
    s1:string;
begin
  TabelaGeracao.ColWidths[0]:=130;
  for i1:=1 to 9  do TabelaGeracao.Cells[0,i1]:=arr1[i1];

  TabelaGeracao.RowCount:=10;
  case tipo_geracao of
    1:begin
        TabelaGeracao.Cells[0,9]:='Duty Cycle (Posit) [%]';
      end;
    2:begin
        TabelaGeracao.RowCount:=11;
        TabelaGeracao.Cells[0,9]:='Duração da Subida  [%]';
        TabelaGeracao.Cells[0,10]:='Duração da Descida [%]';
        TabelaGeracao.RowCount:=11;
      end;
  end;

  TabelaGeracao.ColCount := Total_DA_Actv+1;
  TabelaGeracao.Height:= (TabelaGeracao.DefaultRowHeight+1)*TabelaGeracao.RowCount+1;
  if Total_DA_actv>4 then
  begin
    TabelaGeracao.Height:=TabelaGeracao.Height + 18;
    TabelaGeracao.ScrollBars:= ssHorizontal;
    TabelaGeracao.Width:=(TabelaGeracao.DefaultColWidth+1)*4;
  end
  else
  begin
    TabelaGeracao.ScrollBars:=ssNone;
    TabelaGeracao.Width:=(TabelaGeracao.DefaultColWidth+1)*Total_DA_Actv;
  end;

  height:=TabelaGeracao.Height+BtnOk.Height+70;

  TabelaGeracao.Width:=TabelaGeracao.Width + 132;

  BtnGlobal.Top:=  BtnOk.Top;
  BtnGlobal.Down:=false;
  BtnGlobal.Visible:= (Total_DA_Actv>1);

  width:=TabelaGeracao.Width+40;

  if Total_DA_Actv>1 then BtnCancela.Left:=115
  else BtnCancela.Left:= TabelaGeracao.Left + TabelaGeracao.Width - BtnCancela.Width;

  for i1:=1 to Total_DA_actv do
    with reg_cnf^[canal_da_ass[i1]] do
    begin

      TabelaGeracao.Cells[i1,0]:=conf_system^.canais_da[canal_da_ass[i1]].mnemo+' ['+
                            conf_system^.canais_da[canal_da_ass[i1]].unid+']';

      str(ampl_ini:12:3,s1);        TabelaGeracao.Cells[i1,1]:=s1;
                                    TabelaGeracao.Cells[i1,2]:='        '+simounao[simetrico];
      str(offset:12:3,s1);          TabelaGeracao.Cells[i1,3]:=s1;
      str(freq_ini:12:3,s1);        TabelaGeracao.Cells[i1,4]:=s1;
      str(freq_fin:12:3,s1);        TabelaGeracao.Cells[i1,5]:=s1;
      str(freq_rate:12:3,s1);       TabelaGeracao.Cells[i1,6]:=s1;
                                    TabelaGeracao.Cells[i1,7]:='        '+simounao[freq_bi];
      str(ini_delay:12:3,s1);       TabelaGeracao.Cells[i1,8]:=s1;

      case Tipo_Geracao of
        0:str(fase_inicial:12:3,s1);
        1:str(duty_cicle:12:3,s1);
        2:begin
            str(dur_down:12:3,s1);  TabelaGeracao.Cells[i1,10]:=s1;
            str(dur_up  :12:3,s1);
          end;
      end;
      TabelaGeracao.Cells[i1,9]:=s1;
    end;

  AtuRow1:=1;
  Atucol1:=1;
  ConfigurarCelulaGrafico(1,1);
  TabelaGeracao.Row:=1;
  TabelaGeracao.Col:=1;

end;



procedure TParametrosGeracaoRegular.AcertaValoresTabela;
var s1:string;
    r1:single;
    canalDA,i1:integer;


begin
  if AtuRow1 in [2,7] then exit;
  canalDA:=canal_da_ass[AtuCol1];
  with reg_cnf^[CanalDa] do
  begin
    s1:=TabelaGeracao.Cells[AtuCol1,AtuRow1];
    if Converte_string_real(s1,r1) then
    begin
      if not (AtuRow1 in [3,9]) then r1:=abs(r1);
      case AtuRow1 of
        1:begin
            if r1>conf_system^.canais_DA[CanalDA].escala_v10 then r1:=conf_system^.canais_DA[CanalDA].escala_v10;
            ampl_ini:=r1;
          end;
        3:begin
            if r1>conf_system^.canais_DA[CanalDA].escala_v10 then r1:=conf_system^.canais_DA[CanalDA].escala_v10;
            offset:=r1;
          end;
        4:begin
            if r1>(reg1^.FreqAmost/2) then r1:=reg1^.freqAmost/2
            else if r1>freq_fin then
            begin
              freq_fin:=r1;
              str(r1:12:3,s1);
              TabelaGeracao.Cells[AtuCol1,5]:=s1;
            end;
            freq_ini:=r1;
          end;
        5:begin
            if r1>(reg1^.FreqAmost/2) then r1:=reg1^.freqAmost/2
            else if r1<freq_ini then
            begin
              freq_ini:=r1;
              str(r1:12:3,s1);
              TabelaGeracao.Cells[AtuCol1,4]:=s1;
            end;
            freq_fin:=r1;
          end;
        6:begin
            freq_rate:=r1;
            freq_fin:=freq_ini + freq_rate*reg1^.Duracao_tot;
          end;
        8:ini_delay:=r1;
        9:begin
            case Tipo_Geracao of
              0:begin
                  if r1>360 then r1:=360;
                  fase_inicial:=r1;
                end;
              1:begin
                  r1:=abs(r1);
                  duty_cicle:=r1;
                  if r1>100 then r1:=100;
                end;
              2:begin
                  r1:=abs(r1);
                  if r1>100 then r1:=100;
                  dur_up:=r1;
                  dur_down:=100-dur_up;
                  str(dur_down:12:3,s1);
                  TabelaGeracao.Cells[AtuCol1,10]:=s1;
                end;
            end;
           end;
        10:begin
             r1:=abs(r1);
             if r1>100 then r1:=100;
             dur_down:=r1;
             dur_up:=100-dur_down;
             str(dur_up:12:3,s1);
             TabelaGeracao.Cells[AtuCol1,9]:=s1;
           end;
      end;

      if AtuRow1 in [4..6] then
      begin
        freq_rate:= (Freq_fin-freq_ini)/reg1^.Duracao_tot;
        str(freq_rate:12:3,s1);
        TabelaGeracao.Cells[AtuCol1,6]:=s1;
      end;

      str(r1:12:3,s1)
    end;

    TabelaGeracao.Cells[AtuCol1,AtuRow1]:=s1;

    if BtnGlobal.down and (AtuRow1 in [1,3..6,8,9,10]) then
    begin
      for i1:=1 to MAX_CANAIS_DA_RPC do
      begin
        if conf_system^.canais_DA [i1].ativo then
        begin
          case AtuRow1 of
            1 :reg_cnf^[canal_da_ass[i1]].ampl_ini:=r1;
            3 :reg_cnf^[canal_da_ass[i1]].offset:=r1;
            4 :begin
                 reg_cnf^[canal_da_ass[i1]].freq_ini:=r1;
                 if r1>reg_cnf^[canal_da_ass[i1]].freq_fin then
                 begin
                   reg_cnf^[canal_da_ass[i1]].freq_fin:=r1;
                   str(r1:12:3,s1);
                   TabelaGeracao.Cells[i1,5]:=s1;
                 end;
               end;
            5 :begin
                 reg_cnf^[canal_da_ass[i1]].freq_fin:=r1;
                 if r1<reg_cnf^[canal_da_ass[i1]].freq_ini then
                 begin
                   reg_cnf^[canal_da_ass[i1]].freq_ini:=r1;
                   str(r1:12:3,s1);
                   TabelaGeracao.Cells[i1,4]:=s1;
                 end;
               end;
            6 :reg_cnf^[canal_da_ass[i1]].freq_rate:=r1;
            8 :reg_cnf^[canal_da_ass[i1]].ini_delay:=r1;
            9 :begin
                 case Tipo_Geracao of
                   0:reg_cnf^[canal_da_ass[i1]].fase_inicial:=r1;
                   1:reg_cnf^[canal_da_ass[i1]].duty_cicle:=r1;
                   2:reg_cnf^[canal_da_ass[i1]].dur_up:=r1;
                 end;
               end;
            10:reg_cnf^[canal_da_ass[i1]].dur_down:=r1;
          end;
          TabelaGeracao.Cells[i1,AtuRow1]:=s1;
        end;
      end;
    end;

  end;

end;


procedure TParametrosGeracaoRegular.ConfigurarCelulaGrafico(Col,Row:integer);
begin
  if (row in [2,7]) then TabelaGeracao.Options:=TabelaGeracao.Options-[goediting]
  else TabelaGeracao.Options:=TabelaGeracao.Options+[goediting];

  if (AtuCol1<>col) or (AtuRow1<>row) then acertavaloresTabela;

  AtuCol1:=col;
  AtuRow1:=Row;
end;





procedure TParametrosGeracaoRegular.Acerta_Campo_boolean;
var i1:integer;
    bool1:boolean;
begin
  if not (aturow1 in [2,7]) then exit;

  with reg_cnf^[canal_da_ass[Atucol1]] do
  begin
    case AtuRow1 of
      2:begin
          simetrico:=not simetrico;
          bool1:=simetrico;
        end;
      7:begin
          freq_bi:= not freq_bi;
          bool1:=freq_bi;
        end;
    end;
    TabelaGeracao.Cells[atucol1,AtuRow1]:='        '+simounao[bool1];
    if BtnGlobal.Down then
    begin
      for i1:=1 to MAX_CANAIS_DA_RPC do
      begin
        case AtuRow1 of
          2:reg_cnf^[canal_da_ass[i1]].simetrico:=simetrico;
          7:reg_cnf^[canal_da_ass[i1]].freq_bi:=freq_bi;
        end;
        TabelaGeracao.Cells[i1,AtuRow1]:='        '+simounao[bool1];
      end;
    end;
  end;
end;



procedure TParametrosGeracaoRegular.TabelaGeracaoKeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  case AtuRow1 of
    2,7:begin
        if key=' ' then Acerta_Campo_boolean;
        key:=#0;
      end;
    1,3,4,5,6,8,9,10:
      begin
        bool1:=true;
        if (key in ['0'..'9',',','.','e','E','+','-']) then
        begin
          if length(TabelaGeracao.cells[AtuCol1,atuRow1])>13 then key:=#0 else bool1:=false;
        end
        else
          if (ord(key)>31) then key:=#0 else bool1:=false;
        if bool1 then beep;
      end;

  end;

end;

procedure TParametrosGeracaoRegular.TabelaGeracaoColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  AcertaValoresTabela;
end;

procedure TParametrosGeracaoRegular.TabelaGeracaoRowMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  AcertaValoresTabela;
end;

procedure TParametrosGeracaoRegular.TabelaGeracaoSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  ConfigurarCelulaGrafico(ACol,ARow);
end;

procedure TParametrosGeracaoRegular.TabelaGeracaoDblClick(Sender: TObject);
begin
  Acerta_campo_boolean;
end;

function  TParametrosGeracaoRegular.executar(p1:ptr_Param_calculo):boolean;
var i1:integer;
begin
  executar:=false;
  Tipo_Geracao:=p1^.tipo_calculo-7000;

  new(reg1);
  new(reg_cnf);
  reg_cnf^:=conf_system^.geracao;
  reg1^:=p1^;

  total_da_actv:=0;
  for i1:=1 to MAX_CANAIS_DA_RPC do
  begin
    canal_da_ass[i1]:=i1;
    if conf_system^.canais_DA[i1].ativo then
    begin
      inc(total_da_actv);
      canal_da_ass[total_da_actv]:=i1;
    end;
  end;

  if total_da_actv=0 then
  begin
    mensagem_erro(2100,'Nenhum canal de Controle Ativo.','');
    exit;
  end;

  PrepararTabela;

  showmodal;


  if ModalResult=MrOk then
  begin
    acertavaloresTabela;
    conf_system^.geracao:=reg_cnf^;
    executar:=true;
  end;

  dispose(reg1);
  dispose(reg_cnf);

end;


end.
