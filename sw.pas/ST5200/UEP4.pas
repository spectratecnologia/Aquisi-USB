unit UEP4;

interface

uses
  UUSBEnvio;
type
  TEP4 = class(TObject)
    constructor Create();
    destructor  Destroy(); override;
  public
    procedure EnviaACKAD(frame_counter: Byte);
    procedure EnviaNACKAD(frame_counter: Byte);
  private
    ep4: USBEnvio;
  end;

implementation

uses
  UConstantes, UGlobais, SysUtils;


constructor TEP4.Create();
begin
     ep4 := USBEnvio.Create(4);
end;


destructor TEP4.Destroy;
begin
     FreeAndNil(ep4);
     inherited;
end;

procedure TEP4.EnviaACKAD(frame_counter: Byte);
var
  a: array [0..1] of Byte;
  deu_certo: Boolean;
begin
     a[0] := ACK;
     a[1] := frame_counter;
     deu_certo := ep4.EnviaCru(@a, 2);

     if not deu_certo then
     begin
       WriteLog('[EP4] Deu pau no envio do ACK!!!!!!');
     end;

     //WriteLog('[EP4] Enviou ACK para FC = ' + IntToStr(a[1]));
end;

procedure TEP4.EnviaNACKAD(frame_counter: Byte);
var
   a: array [0..1] of Byte;
begin
     a[0] := NACK;
     a[1] := frame_counter;
     ep4.EnviaCru(@a, 2);
     //WriteLog('[EP4] Enviou NACK para FC = ' + IntToStr(a[1]) + #13#10);
end;

end.
