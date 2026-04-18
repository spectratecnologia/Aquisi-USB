unit UThreadEP1;

interface

uses
  Classes, UThreadACK, Structure_reduzido;

type
  TThreadEP1 = class(TThreadACK)
  public
    procedure Repassa(buf: PByte; len: Integer); override;
    constructor Create(CreateSuspended: Boolean);
  private
    FRFPacketCounter: Byte;
    FContadorRF1: Integer;
    FContadorRF2: Integer;
    procedure ChegouResposta(buf: PByte; len: Integer);
    procedure ChegouRespostaADC_CONFIG_RD(buf: PByte; len: Integer);

    procedure ChegouRespostaRF_READ(buf: PByte; len: Integer);
    procedure TrataRF_READ(buf: PByte; len: Integer);

    procedure ChegouRespostaADC_SNAPSHOT(buf: PByte; len: Integer);
    procedure IncrementaRFPacketCounter();
    function  PacoteRFValido(buf: PByte; len: Integer): Boolean;
    function  CalculaChecksumRF(var a: ArrayOfByte; len: Integer): Byte;

  end;

implementation
  uses UConstantes, ThUSBRecebimento, UGlobais, SysUtils, Rotinas_Uteis;

function TThreadEP1.CalculaChecksumRF(var a: ArrayOfByte; len: Integer): Byte;
var
   checksum: Byte;
   I: Integer;
begin
     checksum := 0;
     for I := 2 to len - 2 do
     begin
       checksum := checksum xor a[I];
     end;
     result := checksum;
end;

procedure TThreadEP1.ChegouResposta(buf: PByte; len: Integer);
begin
     case buf^ of
          ADC_CONFIG_RD: ChegouRespostaADC_CONFIG_RD(buf, len);
          RF_READ : ChegouRespostaRF_READ(buf, len);
          ADC_SNAPSHOT : ChegouRespostaADC_SNAPSHOT(buf, len);
     end;
end;

procedure TThreadEP1.ChegouRespostaADC_CONFIG_RD(buf: PByte; len: Integer);
begin
     {TODO 2: Fazer }
end;

procedure TThreadEP1.ChegouRespostaADC_SNAPSHOT(buf: PByte; len: Integer);
var
  pb: PByte;
  pw: System.PWord;
  tamanho: Integer;
  I: Integer;
begin
     if len <> 1 then
     begin
        pb := buf;
        Inc(pb);
        pw := System.PWord(pb);
        tamanho := (len - 3) div 2;
        if tamanho <> 16 then
        begin
          WriteLog('[UGlobais] - Chegou um ADC_SNAPSHOT com tamanho diferente de 16 (tamanho = ' + IntToStr(len) + '!');
        end
        else
        begin
        // Assume que sempre será de todos os canais!!
          for I := 1 to tamanho do
          begin
            Last_SNAPSHOT[I]:= (Swap(pw^) - $8000)/FATOR_AD_ST5200*10;  // coloco o valor em Volts
            Inc(pw);
          end;
        end;
     end;
end;

procedure TThreadEP1.ChegouRespostaRF_READ(buf: PByte; len: Integer);
begin
     if PacoteRFValido(buf, len) then
     begin
          IncrementaRFPacketCounter();
          TrataRF_READ(buf, len);
     end else
     begin
          { TODO 3: Pedir de novo caso o checksum nao bata }
     end;
end;

constructor TThreadEP1.Create(CreateSuspended: Boolean);
begin
     inherited;
     SetEndpoint(1);
     FContadorRF1 := 0;
     FContadorRF2 := 0;
end;

procedure TThreadEP1.IncrementaRFPacketCounter;
begin
     FRFPacketCounter := (FRFPacketCounter + 1) mod $100;
end;

function TThreadEP1.PacoteRFValido(buf: PByte; len: Integer): Boolean;
var
  pa: PArrayOfByte;
  checksum_calculado: Byte;
  checksum_declarado: Byte;
begin
     result := False;
     pa := @buf;
     if FRFPacketCounter = pa^[1] then
     begin
          checksum_calculado := CalculaChecksumRF(pa^, len);
          checksum_declarado := pa^[len-1];
          if  checksum_calculado = checksum_declarado then
          begin
               result := True;
          end;
     end;
end;

procedure TThreadEP1.Repassa(buf: PByte; len: Integer);
begin
     if     (buf^ = ADC_CONFIG_WR) or (buf^ = ADC_RUN)
         or (buf^ = ADC_STOP)      or (buf^ = ADC_MUX_WR)
         or (buf^ = FF_CONFIG_WR)

         or (buf^ = RF_CONFIG_WR)  or (buf^ = RF_COUNTER_RD)
         or (buf^ = RF_RESET)      or (buf^ = RF_PATTERN)
         or (buf^ = RF_CLOSE)      or (buf^ = RF_CONFIG_RD)

         or (buf^ = PGA_VEXC_WR)   or (buf^ = PGA_COFFS_WR)
         or (buf^ = PGA_REGS_WR)   or (buf^ = PGA_FOFFS_WR)
         or (buf^ = PGA_FGAIN_WR)  or (buf^ = PGA_OGAIN_WR)
         or (buf^ = PGA_IGAIN_WR)
         or (buf^ = PGA_OS_BAL)
         
         then
     begin
          inherited;
          //WriteLog('[ThreadEP1] Chegou ADC_CONFIG_WR, ADC_RUN ou ADC_STOP' + #13#10);
     end else
     begin
       ChegouResposta(buf, len);
     end;
end;

procedure TThreadEP1.TrataRF_READ(buf: PByte; len: Integer);
var
  pb: PByte;
  pc: System.PCardinal;
  canal: Integer;
  quantidade_pontos: Integer;
  I: Integer;
  num_sequencia: Byte;

begin
  pb := buf;
  Inc(pb);
  num_sequencia := pb^;
  Inc(pb);

  canal := pb^ +1;
  Inc(pb);
  pc := System.PCardinal(pb);

  quantidade_pontos := (len - 4) div 4;
  for I := 1 to quantidade_pontos do
  begin
       FMatrizRF[canal].mat[FContadorRF1+1, FContadorRF2+1] := SwapCardinal(pc^);
       Inc(pc);
       if FMatrizRF[canal].mat[FContadorRF1+1][FContadorRF2+1] <> 0 then
       begin
           WriteLog(Format('[UThreadEP1] - FMatrizRF[%d][%d] para canal %d = %d', [FContadorRF1+1, FContadorRF2+1, canal, FMatrizRF[canal].mat[FContadorRF1+1][FContadorRF2+1]]));
       end;
       FContadorRF2 := (FContadorRF2 + 1) mod 64;
       if FContadorRF2 = 0 then
       begin
         FContadorRF1 := (FContadorRF1 + 1) mod 64;
       end;
  end;

  if (num_sequencia = $11) and (len = 8)  then
  begin
       FRainflowTerminado[canal] := True;
       FRFPacketCounter := 0;
  end;

end;

end.
