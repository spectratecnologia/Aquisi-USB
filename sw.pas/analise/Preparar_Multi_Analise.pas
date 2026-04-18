unit Preparar_Multi_Analise;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls,structure, OleCtrls,RealEdit;

type
  TPrepararMultiAnalise = class(TForm)
    BtOk: TBitBtn;
    BitBtn2: TBitBtn;
    SelArquivo1: TOpenDialog;
    GroupBox1: TGroupBox;
    AbrirArquivo: TBitBtn;
    FecharArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    ParamtrosArquivo: TBitBtn;
    ListaArquivos: TTreeView;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    ParamASD: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    NumPontosFrame: TComboBox;
    TipoJanela: TComboBox;
    TipoEspectro: TComboBox;
    Label1: TLabel;
    ParamEstatisticas: TGroupBox;
    text_pt_calculo: TLabel;
    text_int_calculo: TStaticText;
    ParamRainflow: TGroupBox;
    Label3: TLabel;
    LimitesRainflow: TCheckBox;
    BtnLimites: TBitBtn;
    LbObs: TLabel;
    BtnParamGerais: TBitBtn;
    SobreEscrever: TCheckBox;
    BdRainflow: TSEdit;
    Interv_dt_Calculo: TSEdit;
    Num_Pt_Calculo: TSEdit;
    EditOverlap: TSEdit;
    EditNoiseFloor: TSEdit;

    procedure AbrirArquivoClick(Sender: TObject);
    procedure FecharArquivoClick(Sender: TObject);
    procedure RemoveTodosClick(Sender: TObject);
    procedure ParamtrosArquivoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,NewHeight: Integer; var Resize: Boolean);
    procedure BtOkClick(Sender: TObject);
    procedure Interv_dt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure Num_Pt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);

  private
    arq_dt:single;
    ParametrosCalculo:ptr_param_calculo;

    function  LerArquivos:boolean;
    procedure PrepararJanela;
  public

    function  Executar(reg1:ptr_param_calculo):TModalResult;
  end;

var
  PrepararMultiAnalise: TPrepararMultiAnalise;

implementation

uses file_io, dialogos_uteis, ParametrosTempo, Rotinas_Uteis;

{$R *.DFM}

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.FormCreate(Sender: TObject);
begin
  left:=100;
  top:=100;
end;

{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TPrepararMultiAnalise.LerArquivos:boolean;
var
  i1,i2:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;
  arq_invalido:boolean;

begin
  arq_dt:=0;
  LerArquivos:=false;
  with ParametrosCalculo^ do
  begin
    SelArquivo1.FileName:='*.RSP';
    if SelArquivo1.execute then
    begin
      new(h1);
      for i1:=0 to SelArquivo1.files.count-1 do // em cima de variaveis do windows
      begin
        if total_arquivos<99 then
        begin
          s0:=SelArquivo1.files.strings[i1];
          arq_invalido:=true;
          if reset_file(fl1,s0,true) then
          begin
            if ler_header(true,0,fl1,h1,s0,tp1) then
            begin
              tt1:=nil;
              tt1:=ListaArquivos.Items.Add(nil,s0);
              str(h1^.nc:3,s1); TiraEspacos(s1);
              for i2:=1 to h1^.nc do
              begin
                str(i2:3,s2); TiraEspacos(s2);
                s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
                tt2:=ListaArquivos.Items.Addchild(tt1,s2);
              end;
              Arq_invalido:=false;
            end;
            close_file(fl1);
            if not arq_invalido then
            begin
              inc(total_arquivos);
              arquivos_sel[total_arquivos]:=s0;
              if Total_arquivos=1 then arq_dt:=h1^.dt;
            end;
          end;
        end;
      end;
      dispose(h1);
      str(Total_Arquivos:2,s1);
      InformaTotalArquivos.Caption:=s1;
      LerArquivos:=true;
    end;
  end;
end;

//******************************************************************************
//******************************************************************************
// AutoEspecto; Analise de Ordem; Estatisticas;
// tempo em nivel; cruzamento por nivel; densidade de probabilidaade; Rainflow   ; ASC de picos
// integrar; derivar; Remover Media; sem menu de opçoes
// Filtrar Arquivos;
// calcular roseta
//
procedure TPrepararMultiAnalise.PrepararJanela;
begin

  with ParametrosCalculo^ do
  begin
    case tipo_calculo of
      401:begin
          Caption:='Cálculo do AutoEspectro de Multiplos Arquivos';

          EditNoiseFloor.Value:=Noise_Floor;
          EditOverlap.Value:=Porc_Overlap;

          NumPontosFrame.ItemIndex:=npt_calculo-1;
          TipoJanela.ItemIndex:=Tipo_Janela-1;
          TipoEspectro.ItemIndex:=Tipo_Espectro-1;

        end;
      406:begin
          Caption:='Análise de Ordem de Multiplos Arquivos';
        end;
      410:begin
          Caption:='Cálculo das Estatísticas de Multiplos Arquivos';

          npt_calculo:=1024;
          Num_Pt_Calculo.Value:=npt_calculo;
          Interv_dt_Calculo.Value:=Num_pt_Calculo.Value*arq_dt;

        end;
      420:begin
          Caption:='Cálculo do Tempo em Nível de Multiplos Arquivos';
        end;
      421:begin
           Caption:='Cálculo do Cruzamento por Nível de Multiplos Arquivos';
        end;
      422:begin
           Caption:='Cálculo da Densidade de Probabilidade de Multiplos Arquivos';
        end;
      423:begin
          Caption:='Cálculo dos Picos com Geração de Arquivo ASCII de Multiplos Arquivos';
        end;
      430:begin
           Caption:='Cálculo do Rainflow de Multiplos Arquivos';
        end;
      501:begin
           Caption:='Remoção de média de Multiplos Arquivos';
        end;
      508:begin
           Caption:='Cálculo de Roseta de Multiplos Arquivos';
        end;
      511:begin
           Caption:='Integração de Multiplos Arquivos';
        end;
      512:begin
           Caption:='Derivação de Multiplos Arquivos';
        end;
      550:begin
           Caption:='Filtrar Multiplos Arquivos';
        end;
    end;
    ParamASD.Top:=15;          ParamASD.Left:=465;          ParamASD.Visible:= (tipo_calculo=401);
    ParamEstatisticas.Top:=15; ParamEstatisticas.Left:=465; ParamEstatisticas.Visible:= (tipo_calculo=410);

    ParamRainflow.Top:=15;     ParamRainflow.Left:=465;
    ParamRainflow.Visible:=   ((tipo_calculo>=420) and (tipo_calculo<423)) or (tipo_calculo=430);

    BtnParamGerais.Top:=15;    BtnParamGerais.Left:=465;
    BtnParamGerais.Visible:= (tipo_calculo=406) or (tipo_calculo=508);

    BtnLimites.Enabled:=LimitesRainflow.Checked;
  end;

end;

//******************************************************************************
//******************************************************************************
function TPrepararMultiAnalise.Executar(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  m1:=0;
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;

  LimitesRainflow.Checked:=false;
  LbObs.Caption:='';
  ListaArquivos.items.Clear;


  if LerArquivos then
  begin

    PrepararJanela;
    showmodal;

    m1 := ModalResult;

    reg1^.Mult_Rainflow:=false;
    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  Executar:=m1;
  dispose(ParametrosCalculo);

end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.FecharArquivoClick(Sender: TObject);
var node1:TTreeNode;
    i1:integer;
    s1:string;
begin
  if (ListaArquivos.Selected=nil) or (ParametrosCalculo^.Total_Arquivos=0) then exit;

  Node1:=ListaArquivos.Selected;
  if node1.Level<>0 then node1:=node1.Parent;
  with ParametrosCalculo^ do
  begin
    if total_arquivos>1 then
    begin
      for i1:=node1.Index+1 to total_arquivos-1 do
        arquivos_sel[i1]:=arquivos_sel[i1+1];
    end;
    dec(total_arquivos);
    ListaArquivos.Items.Delete(node1);
    str(Total_Arquivos:2,s1);    InformaTotalArquivos.Caption:=s1;
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.RemoveTodosClick(Sender: TObject);
var
  i1:integer;
  s1:string;
begin
  if not confirmar_acao('Deseja remover todos os arquivos da lista?','','') then exit;

  ListaArquivos.Items.Clear;

  ParametrosCalculo^.total_arquivos:=0;
  for i1:=1 to 100 do ParametrosCalculo^.arquivos_sel[i1]:='';
  str(ParametrosCalculo^.Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.ParamtrosArquivoClick(Sender: TObject);
var node1:TTreeNode;
  s1:string;
begin
  if ParametrosCalculo.Total_Arquivos=0 then exit;
  Node1:=ListaArquivos.Selected;
  if node1.Level=1 then node1:=node1.Parent;
  s1:=node1.Text;
  ParametrosArquivoTempo.executar(false,0,s1);
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiAnalise.FormCanResize(Sender: TObject;
  var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if NewWidth<690  then NewWidth:=690;
  if NewHeight<290 then NewHeight:=290;
  Resize:=true;

end;

procedure TPrepararMultiAnalise.BtOkClick(Sender: TObject);
begin
  if ParametrosCalculo.Total_Arquivos=0 then mensagem_Erro(7001,'','')
  else
  begin
    ModalResult:=MrOk;

    with ParametrosCalculo^ do
    begin
      SobrepoeArq   := SobreEscrever.Checked;
      case tipo_calculo of
        401:begin           // opt1=1 - autoespectro
           Tipo_Espectro := EditOverlap.Value;
           noise_floor   := EditNoiseFloor.Value;
           Tipo_Janela    := TipoJanela.ItemIndex + 1;
           Tipo_Espectro := TipoEspectro.ItemIndex + 1;
           npt_calculo   := NumPontosFrame.ItemIndex + 1;
         end;
       406:begin  //opt1=2 - Analise de Ordem
           end;
       410:npt_calculo:=Num_Pt_Calculo.Value;   //opt1=3 - Estatisticas
       420..422,430:   // 20:time at level, 21:Level crossing, 22:dens.Probabilidade   30:Rainflow,
         begin
           nBandas[1]:=BdRainflow.Value
         end;
       501:begin // remover Media
           end;
       508:; //calculo da Roseta
       511:; // Integração
       512:; // derivação
       550:; //filtrar arquivos
      end;
    end;
  end;
end;


procedure TPrepararMultiAnalise.Num_Pt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean;
  Value: Variant);
begin
  Interv_dt_Calculo.Value:=Num_pt_Calculo.Value*arq_dt;
end;

procedure TPrepararMultiAnalise.Interv_dt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean;   Value: Variant);
begin
  if arq_dt>1e-6 then Num_Pt_Calculo.Value:=Interv_dt_Calculo.Value/arq_dt;

end;

end.
