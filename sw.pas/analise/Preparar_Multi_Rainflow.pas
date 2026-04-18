unit Preparar_Multi_Rainflow;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls,structure, OleCtrls, Grids, RealEdit;

type
  TPrepararMultiRainflow = class(TForm)
    BtnCalcular: TBitBtn;
    BtnCancelar: TBitBtn;
    SelArquivo1: TOpenDialog;
    GroupBox1: TGroupBox;
    BtnIncluir: TBitBtn;
    BtnExcluir: TBitBtn;
    BtnLimpar: TBitBtn;
    BtnParam: TBitBtn;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    ParamEstatisticas: TGroupBox;
    text_pt_calculo: TLabel;
    text_int_calculo: TStaticText;
    ParamRainflow: TGroupBox;
    Label3: TLabel;
    SobreEscrever: TCheckBox;
    ArqRainflow: TLabeledEdit;
    TabSelec: TStringGrid;
    Label4: TLabel;
    Label5: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    BdRainflow: TSEdit;
    Interv_dt_Calculo: TSEdit;
    Num_Pt_Calculo: TSEdit;
    procedure TabSelecExit(Sender: TObject);
    procedure TabSelecKeyPress(Sender: TObject; var Key: Char);
    procedure TabSelecSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure BtnIncluirClick(Sender: TObject);
    procedure BtnExcluirClick(Sender: TObject);
    procedure BtnLimparClick(Sender: TObject);
    procedure BtnParamClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,NewHeight: Integer; var Resize: Boolean);
    procedure BtnCalcularClick(Sender: TObject);
    procedure Interv_dt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure Num_Pt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);

  private
    head_ref:ptr_file_head;
    w_i_cols:integer;

    arq_dt:single;
    ParametrosCalculo:ptr_param_calculo;

    function  LerArquivos:boolean;
    procedure AcertaValorK;
  public

    function  Executar(reg1:ptr_param_calculo):TModalResult;
  end;

var
  PrepararMultiRainflow: TPrepararMultiRainflow;

implementation

uses file_io, dialogos_uteis, ParametrosTempo, Rotinas_Uteis, Mensagem_erro;

{$R *.DFM}

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.FormCreate(Sender: TObject);
begin
  left:=100;
  top:=100;
end;

{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TPrepararMultiRainflow.LerArquivos:boolean;
var
  i1,i2:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;
  arq_invalido:boolean;
  err1:integer;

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
        if total_arquivos<128 then
        begin
          s0:=SelArquivo1.files.strings[i1];
          arq_invalido:=true;
          if reset_file(fl1,s0,true) then
          begin
            if ler_header(true,0,fl1,h1,s0,tp1) then
            begin
              err1:=0;
              if (Total_arquivos>0) then // vou checar os parâmetros contra o referência
              begin
                if abs(h1^.freq_amo-head_ref^.freq_amo)>0.0001 then err1:=1
                else if (h1^.nc <> head_ref^.nc) then err1:=2
                else if (h1^.dt - head_ref^.dt)>0.0001 then err1:=3
                else
                begin
                  for i2 := 1 to h1^.nc do
                  begin
                    if h1^.desc_can[i2].Nome<>head_ref.desc_can[i2].nome then err1:=1
                    else if h1^.desc_can[i2].unid<>head_ref.desc_can[i2].unid then err1:=2;

                    if err1<>0 then
                    begin
                      if err1=1 then mensagemErro.executar(4000,'ATENçÃO. Arquivo Incluído apesar da descrição dos canais ser diferente','Arquivo:'+s0)
                      else mensagemErro.executar(4000,'ATENçÃO. Arquivo Incluído apesar da unidade dos canais ser diferente','Arquivo:'+s0);
                      err1:=0;
                      break;
                    end;
                  end;
                end;
              end
              else head_ref^:=h1^;

              if err1<>0 then
              begin
                case err1 of
                  1:s2:='ATENçÃO. Freq. Amostragem do Arquivo diferente da Referência';
                  2:s2:='ATENçÃO. Número de Canais do Arquivo diferente da Referência';
                  3:s2:='ATENçÃO. Intervalo de Amostragem do Arquivo diferente da Referência';
                end;
                mensagemErro.executar(4001,s2,'Arquivo:'+s0);
              end;
            end;
            close_file(fl1);
            if (err1=0) then
            begin
              inc(total_arquivos);
              arquivos_sel[total_arquivos]:=s0;
              if Total_arquivos=1 then arq_dt:=h1^.dt;

              TabSelec.Cells[1,total_Arquivos]:=s0;
              valK[total_arquivos]:=1;
              str(valk[total_arquivos]:10:3,s1);
              TabSelec.Cells[2,total_Arquivos]:=s1;
            end;
          end;
        end;
      end;
      dispose(h1);
      str(Total_Arquivos:2,s1);
      InformaTotalArquivos.Caption:=s1;
      LerArquivos:=true;

      // limpo as colunas adicionais
      for i1:= total_arquivos+1 to 128 do
      begin
        TabSelec.Cells[1,i1]:='';
        TabSelec.Cells[2,i1]:='';
      end;
    end;
  end;
end;

//******************************************************************************
//******************************************************************************
function TPrepararMultiRainflow.Executar(reg1:ptr_param_calculo):TModalResult;
const arr1:array[0..2] of integer = (25,410,72);
var m1:TModalResult;
    i1:integer;
begin
  new(head_ref);
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  w_i_cols:= TabSelec.Width-410; // TabSelec.ColWidths[1];
  for i1:=10 to 2 do TabSelec.ColWidths[i1]:=arr1[i1];

  TabSelec.Cells[0,0]:='';
  TabSelec.Cells[1,0]:='Arquivo Selecionado';
  TabSelec.Cells[2,0]:='Multiplicador';
  for i1:=1 to 128 do TabSelec.Cells[0,i1]:= InttoStr(i1);

  ArqRAinflow.Text:='';
  m1:=0;
  if LerArquivos then
  begin

    Num_Pt_Calculo.Value:=1024;
    Interv_dt_Calculo.Value:=Num_pt_Calculo.Value*arq_dt;

    showmodal;

    m1 := ModalResult;
    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  Executar:=m1;
  dispose(ParametrosCalculo);
  dispose(head_ref);
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.BtnIncluirClick(Sender: TObject);
begin
  LerArquivos;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.BtnExcluirClick(Sender: TObject);
var i1:integer;
    s1:string;
begin
  if (ParametrosCalculo^.Total_Arquivos=0) then exit;

  with ParametrosCalculo^ do
  begin
    if total_arquivos>1 then
    begin
      for i1:=TabSelec.Row to total_arquivos-1 do
      begin
        TabSelec.Rows[i1]:=TabSelec.Rows[i1+1];
        arquivos_sel[i1]:=arquivos_sel[i1+1];
        ValK[i1]:=ValK[i1+1];
      end;
    end;
    TabSelec.Cells[1,total_arquivos]:='';
    TabSelec.Cells[2,total_arquivos]:='';
    arquivos_sel[total_arquivos]:='';
    ValK[total_arquivos]:=1;
    dec(total_arquivos);
    str(Total_Arquivos:2,s1);    InformaTotalArquivos.Caption:=s1;
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.BtnLimparClick(Sender: TObject);
var
  i1:integer;
  s1:string;
begin
  if not confirmar_acao('Deseja remover todos os arquivos da lista?','','') then exit;

  with ParametrosCalculo^ do
  begin
    total_arquivos:=0;
    for i1:=1 to 128 do
    begin
      TabSelec.Cells[1,i1]:='';
      TabSelec.Cells[2,i1]:='';
      arquivos_sel[i1]:='';
      ValK[i1]:=1;
    end;
    str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.BtnParamClick(Sender: TObject);
var s1:string;
begin
  if ParametrosCalculo^.Total_Arquivos=0 then exit;
  s1:=ParametrosCalculo^.arquivos_sel[TabSelec.row];
  ParametrosArquivoTempo.executar(false,0,s1);
end;

//******************************************************************************
//
procedure TPrepararMultiRainflow.FormCanResize(Sender: TObject;
  var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if NewWidth<800  then NewWidth:=800;
  if NewHeight<290 then NewHeight:=290;
  TabSelec.ColWidths[1]:=TabSelec.Width-w_i_cols;
  Resize:=true;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.BtnCalcularClick(Sender: TObject);
var i1,i2,err1,tp1:integer;
    s0:string;
    fl1:file;
    h1:ptr_file_head;

begin
  err1:=0;
  if ParametrosCalculo^.Total_Arquivos=0 then err1:=1
  else
  begin
    s0:=ArqRainflow.Text; TiraEspacos(s0);
    if Length(s0)=0 then err1:=2;
  end;

  if (err1>0) then
  begin
    case err1 of
      1:mensagemErro.executar(4002,'Nenhum arquivo foi selecionado.','Favor verificar!!!');
      2:mensagemErro.executar(4002,'Nao foi definido o Nome do Arquivo destino.','Favor verificar!!!');
    end;
    exit;
  end;

  s0:= ChangeFileExt(ArqRainflow.Text,'.RNF');
  if not Rewrite_file(fl1,s0,true) then exit;
  close_file(fl1);
  erase_file(s0);

  with ParametrosCalculo^ do
  begin

    fillchar (FEscalaMax,sizeof(fEscalaMax),0);
    fillchar (FEscalaMin,sizeof(fEscalaMin),0);

    npt_calculo:=Num_Pt_Calculo.Value;
    nBandas[1]:=BdRainflow.Value;
    SobrepoeArq   := SobreEscrever.Checked;

    Outfile:=ChangeFileExt(ArqRainflow.Text,'.RNF');
    Mult_Rainflow:=true;

    ModalResult:=MrOk;
  end;
end;


//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.AcertaValorK;
var s1:string;
    r1:single;
begin
  if (TabSelec.Col<>2) or (TabSelec.Row>ParametrosCalculo^.Total_Arquivos) then exit;

  s1:=TabSelec.Cells[TabSelec.Col,TabSelec.Row];
  if Converte_string_real(s1,r1) then ParametrosCalculo^.ValK[TabSelec.Row]:=r1
  else r1:=ParametrosCalculo^.ValK[TabSelec.Row];
  str(r1:10:3,s1);
  TabSelec.Cells[TabSelec.Col,TabSelec.Row]:=s1;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.TabSelecExit(Sender: TObject);
begin
  AcertaValorK;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.TabSelecKeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin

  if (TabSelec.Col=2) and (TabSelec.Row<=ParametrosCalculo^.Total_Arquivos) then
  begin
    bool1:=true;
    if (key in ['0'..'9',',','.']) then
    begin
      if length(TabSelec.Cells[2,TabSelec.Row])>10 then key:=#0 else bool1:=false;
    end
    else
    begin
      if (ord(key)>31) then key:=#0
      else
      begin
        if (key=#13) then AcertaValorK;
        bool1:=false;
      end;
    end;
    if bool1 then beep;
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.TabSelecSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  AcertaValorK;
  if (ACol=2) and (ARow<=ParametrosCalculo^.Total_Arquivos) then TabSelec.Options:=TabSelec.Options +[goEditing]
  else TabSelec.Options:=TabSelec.Options - [goEditing];
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.Num_Pt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  Interv_dt_Calculo.Value:=Num_pt_Calculo.Value*arq_dt;

end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiRainflow.Interv_dt_CalculoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  if arq_dt>1e-6 then Num_Pt_Calculo.Value:=Interv_dt_Calculo.Value/arq_dt;

end;

end.
