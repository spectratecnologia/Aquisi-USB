unit UEP2;

interface
uses UUSBEnvio, Classes, UThreadEP1, UTipos;

type
  TEP2 = class(TObject)
  public
    constructor Create(thread_ack: TThreadEP1); overload;
    destructor  Destroy(); override;
    procedure IniciaTeste();
    procedure ParaTeste();

    function  ConfiguraExcitacaoCanal(can: byte; Exc:byte):boolean;
    function  ConfiguraGanhoCanal(can, IGain, OGain:byte; FGain:word):boolean;
    function  COnfiguraOffsetCanal (can:byte; Coffs: Smallint; Foffs:word):boolean;
    function  ConfiguraMux(mascara: Integer):boolean;
    function  AutoBalanceCanal(can:byte):boolean;
    procedure ConfiguraAD(freq_amostragem: Double; cans: Array of TCanal; numero_amostras: Integer);
    procedure ConfiguraFIFO(enable: Boolean; burst_mode: Boolean);
    procedure RequisitaConfiguracaoAD(var freq_amostragem: Double; var lista_canais_ativos: Array of TCanal; var numero_amostras: Integer);

    function  PedeSnapshot(): ArrayOfWord;
    procedure ResetaST();

    // Rainflow
    procedure AtivaRainflow();
    procedure DesativaRainflow();
    procedure FechaRainflow();
    procedure BaixaRainflow(canal: Integer);
    procedure ZeraRainflow(msk: Integer);
    procedure SetaPattern();
    function  DTsCorridos(): Int64;
    function  StatusRainflow:boolean;
//    procedure PedeConfiguracao();

  private
   ep2: USBEnvio;
   procedure EnviaByteComACK(b: Byte);
   procedure EnviaByte(b: Byte);
   procedure LevantaExcecaoACK();
  end;

var
   Lixo: Integer;
   function Hi2(x: Integer): Integer;
   function Lo2(x: Integer): Integer;

implementation
  uses SysUtils, UConstantes, Math, UGlobais, Rotinas_Uteis;


function Hi2(x: Integer): Integer;
begin
     result := (x and $FFFF0000) shr 16;
end;

function Lo2(x: Integer): Integer;
begin
     result := (x and $0000FFFF);
end;

{ TEP2 }

constructor TEP2.Create(thread_ack: TThreadEP1);
begin
     ep2 := USBEnvio.Create(2);
     ep2.SetThreadACK(thread_ack);
end;

destructor TEP2.Destroy;
begin
  FreeAndNil(ep2);
  inherited;
end;


procedure TEP2.ConfiguraAD(freq_amostragem: Double; cans: Array of TCanal; numero_amostras: Integer);
var
   pacote: array[0..10] of Byte;
   freq: Integer;
   mascara: Integer;
   I: Integer;

begin
     freq := Trunc(freq_amostragem * 10);
     mascara := 0;

     pacote[0] := ADC_CONFIG_WR;
     pacote[1] := Hi(Hi2(freq));
     pacote[2] := Lo(Hi2(freq));
     pacote[3] := Hi(Lo2(freq));
     pacote[4] := Lo(Lo2(freq));

     for I := Low(cans) to High(cans) do
     begin
       if cans[I].Ativo then
       begin
         mascara := mascara + Trunc(Power(2,I));
       end;
     end;

     pacote[5] := Hi(mascara);
     pacote[6] := Lo(mascara);

     pacote[7] := Hi(Hi2(numero_amostras));
     pacote[8] := Lo(Hi2(numero_amostras));
     pacote[9] := Hi(Lo2(numero_amostras));
     pacote[10] := Lo(Lo2(numero_amostras));

     WriteLog('[EP2] Enviando ADC_CONFIG_WR');
     ep2.EnviaEEsperaACK(@pacote, Length(pacote));
     WriteLog('[EP2] Recebeu ACK do ADC_CONFIG_WR');

end;

function  TEP2.ConfiguraExcitacaoCanal(can: byte; Exc:byte):boolean; // stat=0: desligada;    stat=1: ligada
var
   pacote: array[0..2] of Byte;
begin
     pacote[0] := PGA_VEXC_WR; // programando a excitacao
     pacote[1] := can-1;       // can de 1 a 16
     pacote[2] := Exc;
     WriteLog('[EP2] Enviando PGA_VEXC_WR');
     result:=ep2.EnviaEEsperaACK(@pacote, Length(pacote));
     WriteLog('[EP2] Recebeu ACK do PGA_VEXC_WR');

end;

function  TEP2.ConfiguraGanhoCanal(can, IGain, OGain:byte; FGain:word):boolean;
var
   pacote: array[0..3] of Byte;
   err1:integer;
begin
     ConfiguraGanhoCanal:=false;
     if (igain=0) or (OGain=0) then exit;

     err1:=100;
     pacote[0] := PGA_IGAIN_WR;
     pacote[1] := can-1;        // can de 1 a 16
     pacote[2] := IGain-1;
     WriteLog('[EP2] Enviando PGA_IGAIN_WR');
     if ep2.EnviaEEsperaACK(@pacote, 3) then
     begin
       err1:=101;
       pacote[0] := PGA_OGAIN_WR;
       pacote[1] := can-1;      // can de 1 a 16
       pacote[2] := OGain-1;
       WriteLog('[EP2] Enviando PGA_OGAIN_WR');
       if ep2.EnviaEEsperaACK(@pacote, 3) then
       begin
         err1:=102;
         pacote[0] := PGA_FGAIN_WR;
         pacote[1] := can-1;        // can de 1 a 16
         pacote[2] := Hi(FGain);
         pacote[3] := Lo(FGain);
         WriteLog('[EP2] Enviando PGA_FGAIN_WR');
         if ep2.EnviaEEsperaACK(@pacote, 4) then
         begin
           err1:=0;
         end;
       end;
     end;

     WriteLog('[EP2] Recebeu ACK do PGA_VEXC_WR');
     result := (err1=0);
end;

function  TEP2.COnfiguraOffsetCanal(can: byte; Coffs: Smallint; Foffs: word): boolean;
var
   pacote: array[0..3] of Byte;
   err1:integer;
begin
     err1:=100;

     pacote[0] := PGA_COFFS_WR;
     pacote[1] := can-1;        // can de 1 a 16
     if (Coffs>=0) then pacote[2] := Coffs else pacote[2]:=16-Coffs;
     WriteLog('[EP2] Enviando PGA_COFFS_WR');
     if ep2.EnviaEEsperaACK(@pacote, 3) then
     begin
       err1:=101;
       pacote[0] := PGA_FOFFS_WR;
       pacote[1] := can-1;          // can de 1 a 16
       pacote[2] := Hi(Foffs);
       pacote[3] := Lo(Foffs);
       WriteLog('[EP2] Enviando PGA_FOFFS_WR');
       if ep2.EnviaEEsperaACK(@pacote, 4) then err1:=0;
     end;

     WriteLog('[EP2] Recebeu ACK do PGA_FOFFS_WR');
     result := (err1=0);


end;

procedure TEP2.ConfiguraFIFO(enable, burst_mode: Boolean);
var
   pacote: array [0..2] of Byte;
begin
     pacote[0] := FF_CONFIG_WR;

     if enable then
     begin
          pacote[1] := 1;
     end
     else begin
          pacote[1] := 0;
     end;

     if burst_mode then
     begin
          pacote[2] := 0;
     end
     else begin
          pacote[2] := 1;
     end;


     WriteLog('[EP2] Enviando FF_CONFIG_WR');
     ep2.EnviaEEsperaACK(@pacote, Length(pacote));
     WriteLog('[EP2] Recebeu ACK do FF_CONFIG_WR');
end;

function  TEP2.ConfiguraMux(mascara: Integer):boolean;
var
     pacote: array [0..2] of Byte;
begin
     pacote[0] := ADC_MUX_WR;
     pacote[1] := Hi(mascara);
     pacote[2] := Lo(mascara);

     WriteLog('[EP2] Enviando ADC_MUX_WR');
     result:=ep2.EnviaEEsperaACK(@pacote, Length(pacote));
     WriteLog('[EP2] Recebeu ACK do ADC_MUX_WR');

end;

function  TEP2.AutoBalanceCanal(can: byte): boolean;
var
   pacote: array[0..3] of Byte;
   msk:word;
begin
     msk:= (1 shl (can-1));     // can de 1 a 16
     pacote[0] := PGA_OS_BAL;
     pacote[1] := hi(msk);
     pacote[2] := lo(msk);
     WriteLog('[EP2] Enviando PGA_OS_BAL');
     result:=ep2.EnviaEEsperaACK(@pacote, 3);
     WriteLog('[EP2] Recebeu ACK do PGA_OS_BAL');
     sleep(1000);

end;



function  TEP2.DTsCorridos: Int64;
var
   pacote: array [0..0] of Byte;
   resposta: array [0..8] of Byte;
   ack_len: Integer;
   pb: PByte;
   pc: PCardinal;
  msb: Cardinal;
  lsb: Cardinal;
begin
     resposta[0] := 1;
     resposta[2] := 2;
     resposta[3] := 3;
     resposta[4] := 4;
     resposta[5] := 5;

     pacote[0] := RF_COUNTER_RD;
     ep2.EnviaEEsperaACK(@pacote, Length(pacote), @resposta, ack_len);
     WriteLog('[EP2] Tamanho do ACK recebido (DTsCorridos) devia ser 9', ack_len = 9);

     pb := @resposta;
     Inc(pb);
     pc := PCardinal(pb);
     msb := SwapCardinal(pc^);
     Inc(pc);
     lsb := SwapCardinal(pc^);

     result := msb*High(Cardinal) + lsb;
end;

procedure TEP2.EnviaByteComACK(b: Byte);
var
   buf: PByte;
   b2: Byte;
begin
     b2 := b;
     buf := @b2;
     if not ep2.EnviaEEsperaACK(buf, 1) then
     begin
       LevantaExcecaoACK();
     end;
end;

procedure TEP2.AtivaRainflow();
var
   pacote: array[0..1] of Byte;
begin
     WriteLog('[EP2] Enviando ativação de rainflow');
     pacote[0] := RF_CONFIG_WR;
     pacote[1] := 1;
     ep2.EnviaEEsperaACK(@pacote, Length(pacote));
end;

procedure TEP2.DesativaRainflow;
var
   pacote: array[0..1] of Byte;
begin
     WriteLog('[EP2] Enviando desativação de rainflow');
     pacote[0] := RF_CONFIG_WR;
     pacote[1] := 0;

     ep2.EnviaEEsperaACK(@pacote, Length(pacote));
end;

procedure TEP2.FechaRainflow;
begin
     EnviaByteComACK(RF_CLOSE);
     WriteLog('[EP2] Enviou RF_CLOSE');
end;

procedure TEP2.BaixaRainflow(canal: Integer);
var
   pacote: array[0..1] of Byte;
begin
     WriteLog('[EP2] Enviando requisição de baixar rainflow');
     pacote[0] := RF_READ;
     pacote[1] := canal-1;

     ep2.EnviaCru(@pacote, Length(pacote));

end;

procedure TEP2.ZeraRainflow(msk: Integer);
var
   pacote: array [0..2] of Byte;
begin
     pacote[0] := RF_RESET;

//
     pacote[1] := Hi(msk);
     pacote[2] := Lo(msk);

     WriteLog('[EP2] Enviou rainflow reset');
     ep2.EnviaEEsperaACK(@pacote, Length(pacote));
end;

procedure TEP2.SetaPattern();
begin
     EnviaByteComACK(RF_PATTERN);
end;


function TEP2.StatusRainflow: boolean;
var
   pacote: array [0..0] of Byte;
   resposta: array [0..8] of Byte;
   ack_len: Integer;
   pb: PByte;
   pc: PCardinal;
  msb: Cardinal;
  lsb: Cardinal;
begin
     resposta[0] := 1;
     resposta[2] := 2;
     resposta[3] := 3;
     resposta[4] := 4;
     resposta[5] := 5;

     pacote[0] := RF_CONFIG_RD;
     ep2.EnviaEEsperaACK(@pacote, Length(pacote), @resposta[0], ack_len);
     WriteLog('[EP2] Tamanho do ACK recebido (DTsCorridos) devia ser 9', ack_len = 9);

     pb := @resposta;
     Inc(pb);
     pc := PCardinal(pb);
     msb := SwapCardinal(pc^);
     Inc(pc);
     lsb := SwapCardinal(pc^);

     result := true;
end;

procedure TEP2.EnviaByte(b: Byte);
var
   b2: Byte;
begin
     b2 := b;
     ep2.EnviaCru(@b2, 1);
end;


procedure TEP2.IniciaTeste;
begin
     EnviaByteComACK(ADC_RUN);
     WriteLog('[EP2] Iniciando Teste');
end;

procedure TEP2.ParaTeste;
begin
     EnviaByteComACK(ADC_STOP);
     WriteLog('[EP2] Parando teste');
end;

//procedure TEP2.PedeConfiguracao();
{var
   pacote: array [0..
begin
     WriteLog('[EP2] Baixando configuração');
     ep2.EnviaEEsperaACK()}

// Abortado...
{ TODO 2: Fazer quando der }
//end;

function TEP2.PedeSnapshot: ArrayOfWord;
var
   pacote: Array [0..2] of Byte;
//   resposta: 
begin
     pacote[0] := ADC_SNAPSHOT;
     pacote[1] := $FF;
     pacote[2] := $FF;

     ep2.EnviaCru(@pacote, Length(pacote))
end;

procedure TEP2.RequisitaConfiguracaoAD(var freq_amostragem: Double;
  var lista_canais_ativos: Array of TCanal; var numero_amostras: Integer);
begin
     self.EnviaByteComACK(ADC_CONFIG_RD);
end;

procedure TEP2.ResetaST;
begin
     EnviaByte(ST_RESET);
     WriteLog('[EP2] Enviou reset');
end;

procedure TEP2.LevantaExcecaoACK;
begin
     raise Exception.Create('Não veio o ACK esperado!!!');
end;




end.
