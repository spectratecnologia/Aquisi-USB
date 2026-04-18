unit UThreadACK;

interface
uses ThUSBRecebimento, Classes, UTipos, Windows;

type
  TThreadACK = class(ThreadUSBRecebimento)
  public
    procedure Repassa(buf: PByte; len: Longint); override;
    function EsperaACK(buf: PByte; len: Integer; timeout: Integer; var pacote_ack: ArrayOfByte; var ack_len: Integer): Boolean; overload;
    function EsperaACK(buf: PByte; len: Integer; timeout: Integer): Boolean; overload;
    constructor Create(CreateSuspended: Boolean);
    destructor Destroy(); override;
  private
    lista_acks: TThreadList;
    lista_tamanhos: TThreadList;
    CSListas: TRTLCriticalSection;
    function TemACK(buf: PByte; var indice_ack: Integer): Boolean;

  protected
    procedure ChegouACK(buf: PByte; len: Longint);
  end;

implementation
  uses SysUtils, UConstantes, UGlobais;
{ TThreadACK }

procedure TThreadACK.ChegouACK(buf: PByte; len: Integer);
var
   //acks_na_fila: Integer;
   l: TList;
begin
     EnterCriticalSection(CSListas);

     lista_acks.Add(buf);

     l := lista_tamanhos.LockList();
     l.Add(Pointer(len));
     //acks_na_fila :=  l.Count;
     lista_tamanhos.UnlockList();

     //WriteLog(Format('[UThreadACK] - Chegou algum ACK. ACKs na fila = %d', [acks_na_fila]));

     LeaveCriticalSection(CSListas);
end;

constructor TThreadACK.Create(CreateSuspended: Boolean);
begin
  inherited;
  InitializeCriticalSection(CSListas);
  lista_acks := TThreadList.Create();
  lista_tamanhos := TThreadList.Create();
end;

destructor TThreadACK.Destroy;
begin
  FreeAndNil(lista_acks);
  FreeAndNil(lista_tamanhos);
  DeleteCriticalSection(CSListas);
  inherited;
end;

function TThreadACK.EsperaACK(buf: PByte; len, timeout: Integer;
  var pacote_ack: ArrayOfByte; var ack_len: Integer): Boolean;
var
   lista: TList;
   tempo_passado: Integer; //gambi!!
   indice: Integer;
   lista_tamanhos_sem_lock: TList;
begin
//     WriteLog('[ThreadACK] Esperando ACK para ' + IntToStr(buf^));
     tempo_passado := 0;
     lista := lista_acks.LockList();
     while (not TemACK(buf, indice)) and (tempo_passado < timeout) do
     begin
       lista_acks.UnlockList();
       Sleep(SLEEP_ESPERA_ACK);
       tempo_passado := tempo_passado + SLEEP_ESPERA_ACK;
       lista := lista_acks.LockList();
     end;

     if TemAck(buf, indice) = True then
     begin
        EnterCriticalSection(CSListas);

        pacote_ack := lista[indice];
        lista.Delete(indice);

        lista_tamanhos_sem_lock := lista_tamanhos.LockList();
        ack_len := Integer(lista_tamanhos_sem_lock[indice]);
        lista_tamanhos_sem_lock.Delete(indice);
        lista_tamanhos.UnlockList();

        //WriteLog(Format('[UThreadACK] - Removeu ACK de tamanho = %d, primeiro byte = %d', [ack_len, pacote_ack[0]]));

        result := True;
        LeaveCriticalSection(CSListas);
     end else
     begin
        result := False;
     end;
     lista_acks.UnlockList();
     //WriteLog('[ThreadACK] Saindo da EsperaACK (timeout = ' + BoolToStr(Result) + ')' + #13#10);
end;

function TThreadACK.EsperaACK(buf: PByte; len: Integer; timeout: Integer): Boolean;
var
   pa: PArrayOfByte;
   a2: Array [0..TAMANHO_MAXIMO_PACOTE_USB] of Byte;
   i: Integer;

begin
     pa := @a2;
     result := EsperaACK(buf, len, timeout, pa^, i);
end;

procedure TThreadACK.Repassa(buf: PByte; len: Integer);
begin
     ChegouACK(buf, len);
end;

function TThreadACK.TemACK(buf: PByte; var indice_ack: Integer): Boolean;
var
   lista: TList;
   tamanho: Integer;
  I: Integer;
  elem: PByte;
begin
     indice_ack := -1;
     result := False;
     lista := lista_acks.LockList();
     try
        tamanho := lista.Count;
        for I := 0 to tamanho - 1 do
        begin
             elem := lista.Items[I];
             if buf^ = elem^ then
             begin
                  result := True;
                  indice_ack := I;
                  Break;
             end;
        end;
     finally
         lista_acks.UnlockList();
     end;
end;

end.
