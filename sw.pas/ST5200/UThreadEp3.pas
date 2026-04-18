unit UThreadEp3;

interface
  uses UThreadACK, ThPlotagem, UTipos, UEP4;

type
  ThreadUSBConversao = class(TThreadACK)
    procedure SetThreadPlotagem(tp: ThreadPlotagem);
    constructor Create(ep4: TEP4; CreateSuspended: Boolean);
    function PacoteValido(buf: PByte; len: Integer): Boolean;
    procedure IncrementaFrameCounter();
    function EnviaACKouNACK(buf: PByte; len: Integer): Boolean;
    function CalculaChecksum(var a: ArrayOfByte; len: Integer): Byte;
    procedure Repassa(buf: PByte; len: Longint); override;
  private
    thread_plotagem: ThreadPlotagem;
    ep_ack: TEP4;
    frame_counter_atual: Byte;
    procedure SetEPACK(ep_envio: TEP4);
  protected
    procedure Execute; override;

  end;

implementation
uses
  SysUtils, UGlobais, UConstantes, Windows;


function USBDevice_LastLen(ep: Integer): Integer; cdecl; far; external 'usb.dll';

function ThreadUSBConversao.CalculaChecksum(var a: ArrayOfByte; len: Integer): Byte;
var
   checksum: Byte;
   I: Integer;
begin
     checksum := 0;
     for I := 1 to len - 3 do
     begin
       checksum := checksum xor a[I];
     end;
     result := checksum;
end;

constructor ThreadUSBConversao.Create(ep4: TEP4; CreateSuspended: Boolean);
begin
     inherited Create(False);
     self.SetEPACK(ep4);
     frame_counter_atual := 0;
     SetEndpoint(3);
end;

procedure ThreadUSBConversao.Repassa(buf: PByte; len: Integer);
var
  enviou_ack: Boolean;
begin
     enviou_ack := EnviaACKouNACK(buf, len);
     if enviou_ack then
     begin
          //WriteLog('[ThreadUSBConversao] Escrevendo amostras em disco... ');
          if FEscreveEmDisco then
          begin
              AdicionaRegistroAD(buf, len);
          end;
//          WriteLog('[ThreadUSBConversao] Agendando plotagem de FC = ' + IntToStr(buf^));
          thread_plotagem.AgendaPlotagem(buf, len);
          //WriteLog('Agendou!');

     end;
end;

procedure ThreadUSBConversao.SetEPACK(ep_envio: TEP4);
begin
     ep_ack := ep_envio;
end;

procedure ThreadUSBConversao.SetThreadPlotagem(tp: ThreadPlotagem);
begin
     thread_plotagem := tp;
end;

function ThreadUSBConversao.PacoteValido(buf: PByte; len: Integer): Boolean;
var
  pa: PArrayOfByte;
  frame_counter_pacote: Byte;
  frame_counter_final_pacote: Byte;
  cksum_pacote: Byte;
  cksum_calculado: Byte;
  I: Integer;
begin
     result := False;
     pa := @buf;

     frame_counter_pacote := pa^[0];
     frame_counter_final_pacote := pa^[len-1];

     if frame_counter_pacote <> frame_counter_final_pacote then
     begin
          WriteLog('[ThreadUSBConversao] PACOTE INVALIDO! FC do inicio (' + IntToStr(frame_counter_pacote) + ' nao bate com FC do fim (' + IntToStr(frame_counter_final_pacote)+') !');
          WriteLog('[ThreadUSBConversao] FC esperado era ' + IntToStr(frame_counter_atual) +'!');
          WriteLog('[ThreadUSBConversao] Dump do pacote: ');
          for I := 0 to len - 1 do
          begin
               WriteLog(IntToStr(pa^[I]));
          end;

          Exit;
     end;

     if frame_counter_pacote <> frame_counter_atual then
     begin
          WriteLog('[ThreadUSBConversao] PACOTE INVALIDO! FC do pacote (' + IntToStr(frame_counter_pacote) + ') nao bate com FC esperado ( ' + IntToStr(frame_counter_atual)+'!' + #13#10);
          Exit;
     end;

     cksum_pacote := pa^[len-2];
     cksum_calculado := CalculaChecksum(pa^, len);

     if cksum_pacote <> cksum_calculado then
     begin
          if debug_mode then
          begin
               WriteLog('[ThreadUSBConversao] PACOTE INVALIDO! Checksum não bate (esperado = ' + IntToStr(cksum_calculado) + ', recebido = ' + IntToStr(cksum_pacote) +')!' + #13#10);
               WriteLog('[ThreadUSBConversao] Dump do pacote: ');
               for I := 0 to len - 1 do
               begin
                    WriteLog(IntToStr(pa^[I]));
               end;
          end;
          Exit;
     end;

     result := True;

end;

function ThreadUSBConversao.EnviaACKouNACK(buf: PByte; len: Integer): Boolean;
begin
     if PacoteValido(buf, len) then
     begin
          ep_ack.EnviaACKAD(frame_counter_atual);
          IncrementaFrameCounter();
          result := True;
     end else
     begin
          ep_ack.EnviaNACKAD(frame_counter_atual);
          result := False;
     end;
end;

procedure ThreadUSBConversao.Execute;
var
   tamanho: Integer;
   buf: PByte;
   resultado: Boolean;
   novo_buf: PByte;
  empty_fifo: Boolean;
begin
     buf := GetMemory(TAMANHO_MAXIMO_PACOTE_USB);
     empty_fifo := False;
     while not (Terminated and empty_fifo) do
     begin
          //WriteLog('[UThreadEP3] Comecou loop da thread do EP3');
          resultado := Recebe(buf, TAMANHO_MAXIMO_PACOTE_USB);
          tamanho := USBDevice_LastLen(self.endpoint);
          if ( (tamanho > 0) and (resultado = True) ) then
          begin
               //WriteLog('[UThreadEP3] Chegou pacote (tamanho ' + IntToStr(tamanho) + ')');
               novo_buf := GetMemory(tamanho);
               CopyMemory(novo_buf, buf, tamanho);

               //WriteLog( Format('[ThreadUSBRecebimento] Chegou algo. Primeiro byte = %d, tamanho = %d', [buf^, tamanho]));

               Repassa(novo_buf, tamanho);
          end else
          begin
            empty_fifo := True;
          end;
          //WriteLog('[UThreadEP3] Terminou loop da thread do EP3');
     end;
     WriteLog('[UThreadEP3] Terminou thread do EP3');
     FreeAndNil(buf);

end;

procedure ThreadUSBConversao.IncrementaFrameCounter;
begin
     frame_counter_atual := (frame_counter_atual + 1) mod $100;
     if frame_counter_atual = 0 then
     begin
       frame_counter_atual := 1;
     end;

     //WriteLog('[ThreadUSBConversao] Incrementou FC para ' + IntToStr(frame_counter_atual));
end;

end.
