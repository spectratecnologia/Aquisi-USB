unit Preparar_geracao_regular;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  Grids, StdCtrls, Buttons, ExtCtrls, OleCtrls, CWUIControlsLib_TLB, Mask,
  CheckLst;

type
  TPrepararGeracaoRegular = class(TForm)
    LabelArqEstat: TLabel;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Memo1: TMemo;
    Label3: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    TotalFrames: TCWNumEdit;
    DuracaoTotal: TCWNumEdit;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    PtTapper: TCWNumEdit;
    FreqAmostragem: TCWNumEdit;
    Label8: TLabel;
    ComTapper: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure ComTapperClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FreqAmostragemValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure TotalFramesValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure DuracaoTotalValueChanged(Sender: TObject; var Value,
      PreviousValue: OleVariant; OutOfRange: WordBool);

  private

  public
    { Public declarations }

    function executar(p1:ptr_Param_calculo):TModalResult;

  end;

var
  PrepararGeracaoRegular: TPrepararGeracaoRegular;

implementation

uses Rotinas_Uteis, dialogos_uteis, Parametros_geracao_regular;

{$R *.DFM}

function TPrepararGeracaoRegular.executar(p1:ptr_Param_calculo):TModalResult;
var i1:integer;
    com_extensao:boolean;

begin
  executar:=0;
  case p1.tipo_calculo of
    7000:caption:='Geração de Sinal Senoidal';
    7001:caption:='Geração de Onda Quadrada';
    7002:caption:='Geração de Sinal em Rampa';
    7003:caption:='Geração de Patamar';
    7004:caption:='Geração de Sweep de Seno';
    7005:caption:='Geração de Sweep de Onda Quadrada';
    7006:caption:='Geração de Sweep de Rampa';
  end;
  caption:=caption+' - Parâmetros Gerais';


  freqAmostragem.Value:=conf_system^.freq_amost;


  showmodal;

  if ModalResult=MrOk then
  begin

    p1^.Outfile:=NomeArquivoSaida.Text;
    com_extensao:=false;
    for i1:=1 to length (p1^.OutFile) do
      if p1^.outfile='.'then com_extensao:=true;

    if not com_extensao then p1^.OutFile:=p1^.outfile+'.DRI';
      
    p1^.TotalBlocos:=TotalFrames.Value;
    p1^.Duracao_tot:=DuracaoTotal.Value;
    p1^.FreqAmost:=FreqAmostragem.Value;
    p1^.TapperInicial:=ComTapper.Checked;
    p1^.PtTapper:=PtTapper.Value;
    p1^.npt_calculo:=1024;         // por enquanto fixo pontos por frame

    if ParametrosGeracaoRegular.executar(p1) then executar:=MrOk;

  end;

end;


procedure TPrepararGeracaoRegular.FormCreate(Sender: TObject);
begin
  left:=50;
  top:=50;
end;

procedure TPrepararGeracaoRegular.ComTapperClick(Sender: TObject);
begin
  Label7.Enabled   := ComTapper.Checked;
  PtTapper.Enabled := ComTapper.Checked;
end;

procedure TPrepararGeracaoRegular.BitBtn1Click(Sender: TObject);
var err1:integer;
    s1:string;
begin
  err1:=0;
  s1:=NomeArquivoSaida.text;
  TiraEspacos(s1);

  if s1='' then err1:=1
  else if DuracaoTotal.Value=0 then err1:=2
  else if TotalFrames.Value=0 then err1:=3
  else if FreqAmostragem.Value<0.01 then err1:=4;

  case err1 of
    1:mensagem_erro(2000,'Nome de Arquivo Inválido.','Definir o Nome do Arquivo a ser Gerado');
    2:mensagem_erro(2001,'Duração total do Arquivo Nula.','');
    3:mensagem_erro(2002,'Total de Frames do Arquivo Nula','');
    4:mensagem_erro(2003,'Frequência de Amostragem Inválida','');
  end;

  if err1=0 then ModalResult:=MrOk;
end;

procedure TPrepararGeracaoRegular.FreqAmostragemValueChanged(
  Sender: TObject; var Value, PreviousValue: OleVariant;
  OutOfRange: WordBool);
begin
  if FreqAmostragem.Value>0.001 then DuracaoTotal.Value:=TotalFrames.Value*1024/FreqAmostragem.Value
  else DuracaoTotal.Value:=0;
end;

procedure TPrepararGeracaoRegular.TotalFramesValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  if FreqAmostragem.Value>0.001 then DuracaoTotal.Value:=TotalFrames.Value*1024/FreqAmostragem.Value
  else DuracaoTotal.Value:=0;
end;

procedure TPrepararGeracaoRegular.DuracaoTotalValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);

var n1:integer;

begin
  if (freqAmostragem.value>0.001) then
  begin
    n1:= round(Value*FreqAmostragem.Value/1024);
    if n1=0 then n1:=1;
    value:=n1*1024/FreqAmostragem.Value;
    TotalFrames.Value:=n1;

  end;
end;

end.



