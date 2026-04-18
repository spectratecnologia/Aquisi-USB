unit UTipos;

interface

type
  ArrayOfByte = array of Byte;
  PArrayOfByte = ^ArrayOfByte;

  ArrayOfWord = array of Word;

  TCanal  = class(TObject)
    Num: Integer;
    Ativo: Boolean;
    Mnemonico: String;
    UE: String;
    FE10V: Double;
    constructor Create(n: Integer); overload;
    constructor Create(canal: TCanal); overload;
  end;



implementation

uses
  SysUtils;

{ Canal }

constructor TCanal.Create(n: Integer);
begin
     self.num := n;
     self.ativo := False;
     self.mnemonico := IntToStr(self.num);
     self.ue := 'V';
     self.FE10V := 10;
end;

constructor TCanal.Create(canal: TCanal);
begin
     self.Num := canal.Num;
     self.ativo := canal.Ativo;
     self.mnemonico := canal.Mnemonico;
     self.UE := canal.UE;
     self.FE10V := canal.FE10V;
end;

end.
