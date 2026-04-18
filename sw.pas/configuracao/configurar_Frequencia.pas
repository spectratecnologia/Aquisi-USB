unit configurar_Frequencia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, OleCtrls, RealEdit;

type
  TFrequencia_Teste = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    ComboBox1: TComboBox;
    BtnOk: TBitBtn;
    BtnCancela: TBitBtn;
    Panel1: TPanel;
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
    FAmost: TSEdit;
    procedure BtnOkClick(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure FAmostValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
    procedure atualiza_valores;
  public

    procedure Executar;

  end;

var
  Frequencia_Teste: TFrequencia_Teste;

implementation

uses structure, Rotinas_Uteis, Rack_basicas;

{$R *.DFM}

//******************************************************************************
procedure TFrequencia_Teste.BtnOkClick(Sender: TObject);
begin
  conf_system^.npt_frame:=comboBox1.ItemIndex+1;
  conf_system^.freq_amost:=FAmost.Value;
end;

//******************************************************************************
procedure TFrequencia_Teste.atualiza_valores;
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
procedure TFrequencia_Teste.executar;

begin
  if conf_system^.npt_frame>4 then conf_system^.npt_frame:=4;
  comboBox1.ItemIndex:=conf_system^.npt_frame-1;
  fAmost.Value:=conf_system^.freq_amost;

  atualiza_valores;

  ShowModal;

  if ModalResult=MrOk then conf_system^.freq_amost:=fAmost.Value;

end;

procedure TFrequencia_Teste.FAmostValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  atualiza_valores;
end;

//******************************************************************************
procedure TFrequencia_Teste.ComboBox1Change(Sender: TObject);
begin
  atualiza_valores;
end;


end.
