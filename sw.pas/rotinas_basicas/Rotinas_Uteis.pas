//****************************************************************************
// Módulo             Rotinas Úteis
// Projeto            ST5200
//----------------------------------------------------------------------------
//
// Descrição          Compilação de diversas rotinas úteis.
//
//----------------------------------------------------------------------------
// Data               25/4/2008
//
//****************************************************************************


unit Rotinas_Uteis;

interface

uses Windows,StdCtrls;

procedure delay_joao(tot1:dword);
procedure hex_asc(b1:byte; var c1,c2:char);
function  asc_hex(c1,c2:char):byte;
procedure dec_asc(b1:byte;var ch1,ch2:char);


procedure VerificaEstouro(W: integer; Tipo: byte; var StrDst : String);   { Check if field is large enough for value }
procedure ConvIS(W,N: integer; Tipo: byte; var StrDst : String);
procedure ConvRS(W,D: integer; Y: single; var StrDst : String);
procedure ConvBS(X: single; var StrDst : String);      { converts Eng. notation real to string }
procedure ConvBS1(X: single; var StrDst : String);      { converts Eng. notation real to string }

procedure TiraEspacos(var s1:string);
procedure up_str(var s1:string);

function Converte_string_inteiro(s1:string; var int1:integer):boolean;
function Converte_string_double (s1:string; var r1:double):boolean;
function Converte_string_real   (s1:string; var r1:single):boolean;


function get_pow(x1:single):integer;
function get_phase(x,y:single):single;         { find phase }

//procedure limpar_extensao(var filename:string);
procedure Up_Case(var s1:string);
procedure Limitar_Descricao(n1:integer; var s1:string);
procedure get_final_string(l1:byte; var s1:string);


function get_next_value(is_max:boolean; val1:single):Single;  // calcual o próximo valor cheio
function get_close_value(val1,delt:single):single;

function SwapCardinal(X: Cardinal): Cardinal;

implementation

uses Structure, SysUtils,Math;

//******************************************************************************
//
procedure delay_joao(tot1:dword);
begin
  if tot1=0 then exit;
  if tot1>10000 then tot1:=10000;
  sleep(tot1);
end;

//******************************************************************************
//
function asc_hex(c1,c2:char):byte;
var
  i1,i2:byte;
begin
  asc_hex:=$ff;
  if (ord(c1) in [$30..$39]) then i1:=ord(c1)-$30
  else
  begin
    if (ord(c1) in [$41..$46]) then i1:=ord(c1)-$37
    else
      exit;
  end;
  if (ord(c2) in [$30..$39]) then i2:=ord(c2)-$30
  else
  begin
    if (ord(c2) in [$41..$46]) then i2:=ord(c2)-$37
    else
      exit;
  end;
  asc_hex:=16*i1+i2;
end;

//******************************************************************************
//
procedure hex_asc(b1:byte; var c1,c2:char);
const hex_to_asc : array [1..16] of char = ('0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F');
begin
  c1:=hex_to_asc[((b1 and $f0) shr 4)+1];
  c2:=hex_to_asc[(b1 and $0f) +1];
end;

//******************************************************************************
//
procedure dec_asc(b1:byte;var ch1,ch2:char);
var
  s1:string;
begin
  str(b1:2,s1);
  if b1<10 then ch1:='0'
  else ch1:='1';
  ch2:=s1[2];
end;

//******************************************************************************
// Check if field is large enough for value
procedure VerificaEstouro(W: integer; Tipo: byte; var StrDst : String);
var
 I,J: integer;
 C  : char;

begin
  J:= W-length(StrDst);
  if J<0
  then begin
    setlength(strDst,w); {StrDst[0]:= chr(W);}
    if Tipo=0 {BTipo}
    then C:= ' '
    else C:= '*';
    FillChar(StrDst[1],W,C);
  end
  else begin
    case Tipo of
      0, {BTipo,}
      1:C:='0'; {{CTipo: C:= '0'}
      else   C:= ' '
    end;
    for I:= 1 to J do StrDst:= C+StrDst
  end
end; { of VerificaEstouro. }


//******************************************************************************
// convert integer to string
procedure ConvIS(W,N: integer; Tipo: byte; var StrDst : String);

var
  Sign: char;

begin
  if N<0
  then Sign:= '-'
  else Sign:= ' ';
  N:= abs(N);
  Str(N,StrDst);
  case Tipo of
    0:{I10Tipo:} if N<10 then insert('0,',StrDst,length(StrDst))
                     else insert(',',StrDst,length(StrDst));
    1, {NTipo,}
    2, {CTipo,}
    3: {BTipo:}
    {4 :RTipo }
    else
      if Sign='-' then StrDst:= Sign+StrDst
  end;
  VerificaEstouro(W,Tipo,StrDst)
end; { of ConvIS. }

//******************************************************************************
//  convert single to string
procedure ConvRS(W,D: integer; Y: single; var StrDst : String);

var
  I    : integer;
  X    : single;
  StrL : string;

begin
  str(Y:0:D,StrL);
  X:= abs(Y);
  if (X>1e-15) then
  begin
    if (w>7) then
    begin
      if (length(StrL)>W) or ((ln(x)/2.3028) < -D ) then
      begin
        Str(Y:W-1,StrL);
        I:= Pos('e+0',StrL);
        if I=0 then I:= Pos('e-0',StrL);
        if I>0 then Delete(StrL,I+2,1)
      end;
    end;
  end;
  VerificaEstouro(W,4,StrL);
  StrDst:= StrL;
end; { of ConvRS. }

//******************************************************************************
// converts Eng. notation real to string
procedure ConvBS(X: single; var StrDst : String);
var
  S: string[11];
  N: boolean;
  E: integer;

begin
  N:= X<0;
  X:= abs(X);
  E:= 0;
  if X>0
  then
    if X>=999.99
    then while X>=999.99 do
    begin
      X:= X/1000;
      E:= E+3
    end
    else
      if X<0.99999
      then while X<0.99999 do
      begin
        X:= X*1000;
        E:= E-3
      end;
  if E=0 then ConvRS(10,5,X,StrDst)
  else
  begin
    if X>=99.999 then ConvRS(6,2,X,StrDst)
    else if X>=9.9995 then ConvRS(6,3,X,StrDst)
      else ConvRS(6,4,X,StrDst);

    if E>0
    then S:= StrDst + 'e+'
    else S:= StrDst + 'e-';
    E:= abs(E);
    ConvIS(2,E,2,StrDst); if StrDst[1]=' ' then StrDst[1]:='0';
    StrDst:= S+StrDst
  end;
  if N then StrDst:='-'+StrDst else StrDst:='+'+StrDst;
end; { of ConvBS. }

//******************************************************************************
//  converts Eng. notation real to string
procedure ConvBS1(X: single; var StrDst : String);
var
  S: string[11];
  N: boolean;
  E: integer;

begin
  N:= X<0;
  X:= abs(X);
  E:= 0;
  if X>0
  then
    if X>=9.95 then
      while X>=9.95 do
      begin
        X:= X/10;
        inc(E);
      end
    else
      if X<0.99995
      then while X<0.99995 do
      begin
        X:= X*10;
        dec(E);
      end;
  if E=0 then ConvRS(9,4,X,StrDst)
  else
  begin
    convRS(6,4,X,StrDst);

    if E>0 then S:= StrDst + 'e+' else S:= StrDst + 'e-';
    E:= abs(E);
    ConvIS(2,E,2,StrDst);  if StrDst[1]=' ' then StrDst[1]:='0';
    StrDst:= S+StrDst
  end;
  if N then StrDst:= '-'+StrDst else StrDst:= '+'+StrDst;
  if E=0 then StrDst:= '  '+StrDst;
end; { of ConvBS. }

//******************************************************************************
//
procedure TiraEspacos(var s1:string);
var i1,i2:integer;

begin
  i2:=0;
  for i1:=1 to length(s1) do
  begin
    if (s1[i1]<>' ') and (s1[i1]<>chr(9)) then
    begin
      inc(i2);
      s1[i2]:=s1[i1];
    end;
  end;
  SetLength(s1,i2);
end;

//******************************************************************************
//
procedure up_str(var s1:string);
var i1:byte;
begin
  for i1:=1 to length(s1) do s1[i1]:=upcase(s1[i1]);
end;

//******************************************************************************
//
function Converte_string_inteiro(s1:string; var int1:integer):boolean;
begin
  Converte_string_inteiro:=false;
  tiraespacos(s1);
  if s1='' then exit;

  try
    int1:=strtoint(s1);
  except
      on EConvertError do exit;
  end;
  Converte_string_inteiro:=true;
end;


//******************************************************************************
//
function Converte_string_double(s1:string;var r1:double):boolean;
var i1,i2:integer;
begin
  r1:=0;
  Converte_string_double:=false;
  tiraespacos(s1);
  if s1='' then exit;

  i2:=0;
  for i1:=1 to length(s1) do
    if s1[i1] in [',','.'] then
    begin
      s1[i1]:=FormatSettings.DecimalSeparator;
      inc(i2);
    end;

  if i2>1 then exit;

  try
    r1:=strtofloat(s1);
  except
    on EConvertError do exit;
  end;
  Converte_string_double:=true;
end;
//******************************************************************************
//
function Converte_string_real(s1:string; var r1:single):boolean;
var r2:double;
begin
  converte_string_real:=Converte_string_double(s1,r2);
  r1:=r2;
end;

//******************************************************************************
//
function get_pow(x1:single):integer;
var auxi:integer;
begin
  x1:=abs(x1);
  if x1<ABS_ZERO then auxi:=-15
  else
  begin
    auxi:=trunc(ln(x1)/ln(10));
    if x1<1 then dec(auxi);
  end;
  get_pow:=auxi;
end;

//******************************************************************************
//  find phase
function get_phase(x,y:single):single;
var fase:single;
begin
  if x<> 0 then
  begin
    fase := arctan(abs(y)/abs(x));
    if x > 0 then
    begin
      if y> 0 then fase:=fase else fase:=-fase;
    end
    else
    begin
      if y<0 then fase:=fase-pi else fase:=pi-fase;
    end;
  end
  else
    if y>0 then fase := pi/2
    else
    begin
      if x=0 then fase:=0 else fase := -pi/2;
    end;

  get_phase:=fase*57.29578;
end;

//******************************************************************************
//
{procedure limpar_extensao(var filename:string);
var s0,s1:string;
begin
  s0:=ExtractFilePath(filename);
  s1:=ExtractFileName(Filename);
  FileName:=s0+s1;
end;
}
//******************************************************************************
//
procedure Up_Case(var s1:string);
var i1:integer;
begin
  for i1:=1 to length(s1) do s1[i1]:=upcase(s1[i1]);
end;

//****************************************************************************
//
procedure Limitar_Descricao(n1:integer; var s1:string);
var i1,le1:integer;
begin
  le1:=length(s1);
  if le1>n1 then
  begin
    for i1:=1 to n1 do s1[i1]:=s1[le1-n1+i1];
    setlength(s1,n1);
    s1:='...'+s1;
  end;
end;

//****************************************************************************
// calcula o próximo valor cheio
function get_next_value(is_max:boolean; val1:single):single;  // calcual o próximo valor cheio
var r1,r2:single;
    sig1:integer;

begin
  if abs(val1)<1e-8 then r1:=0
  else
  begin
    sig1:= round(val1/abs(val1));
    r1:= log10(abs(val1));
    if r1<0 then
    begin
      r2:=trunc(r1)-1;
      r1:= power(10,r2);

      if ((is_max) and (sig1<0)) or ((not is_max) and (sig1>0)) then r2:= val1
      else r2:= val1+sig1*r1;
      r1:= trunc(r2/r1)*r1;
    end
    else
    begin
      r2:=trunc(r1);
      r1:= power(10,r2);
//      r2:= val1+sig1*r1;

      if ((is_max) and (sig1<0)) or ((not is_max) and (sig1>0)) then
      begin
        r2:= val1-sig1*r1;
        r1:= trunc((r2/r1)+sig1)*r1;
      end
      else
      begin
        r2:= val1+sig1*r1;
        r1:=trunc(r2/r1)*r1;
      end;

    end;
  end;
  get_next_value:=r1;
end;

//****************************************************************************
// calcula o próximo valor cheio
function get_close_value(val1,delt:single):single;
begin
  if delt>4 then val1:=round(val1)
  else if delt>0.4 then val1:=round(val1*10)/10
  else val1:=round(val1*100)/100;
  get_close_value:=val1;
end;

//******************************************************************************
//
procedure get_final_string(l1:byte; var s1:string);
var i1,n1:integer;
    s2:string;
begin
  if length(s1)>l1 then
  begin
    n1:=length(s1);
    s2:='';
    for i1:=1 to l1 do  s2:=s2+s1[n1-l1+i1];
    s1:='...'+s2;
  end;
end;


function SwapCardinal(X: Cardinal): Cardinal;
begin

     result := (
               ((X and $000000FF) shl 24) or
               ((X and $0000FF00) shl 8)  or
               ((X and $00FF0000) shr 8)  or
               ((X and $FF000000) shr 24)
               );
end;


(*******************************************************************************
        ROTINAS ESPECIAIS

--- PRENDER MOUSE NUMA ÁREA ---
procedure TForm1.Button1Click(Sender: TObject); 
var
  Rect: TRect;
begin
  Rect.Left   := Left;
  Rect.Top    := Top;
  Rect.Right  := Left + Width;
  Rect.Bottom := Top + Height;
  ClipCursor(@Rect);        // prende
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ClipCursor(nil);          // libera
end;


--- ACHAR COMPONENTE PELO NOME ---
for i := 1 to 9 do
  TEdit(FindComponent('Edit'+IntToStr(i))).Text := 'Text' + IntToStr(i);



--- MUDAR AS CORES DE UM PROGRESSBAR ---
uses
  CommCtrl;

procedure TForm1.Button1Click(Sender: TObject);
begin
  Progressbar1.Brush.Color := clTeal;                               // Set the Background color to teal
  SendMessage(ProgressBar1.Handle, PBM_SETBARCOLOR, 0, clYellow);   // Set bar color to yellow
end;


--- SINCRONIZAR 2 SCROLLBARS ---

private
   OldGridProc1, OldGridProc2: TWndMethod; 
   procedure Grid1WindowProc(var Message: TMessage); 
   procedure Grid2WindowProc(var Message: TMessage); 
 public 

{...} 

procedure TForm1.Grid1WindowProc(var Message: TMessage); 
begin 
  OldGridProc1(Message); 
  if ((Message.Msg = WM_VSCROLL) or (Message.Msg = WM_HSCROLL) or 
      Message.msg = WM_Mousewheel)) then 
  begin 
    OldGridProc2(Message); 
  end; 
end; 

procedure TForm1.Grid2WindowProc(var Message: TMessage); 
begin 
  OldGridProc2(Message); 
  if ((Message.Msg = WM_VSCROLL) or (Message.Msg = WM_HSCROLL) or 
     (Message.msg = WM_Mousewheel)) then 
  begin 
    OldGridProc1(Message); 
  end; 
end; 

procedure TForm1.FormCreate(Sender: TObject);
begin 
  OldGridProc1 := StringGrid1.WindowProc; 
  OldGridProc2 := StringGrid2.WindowProc; 
  StringGrid1.WindowProc := Grid1WindowProc; 
  StringGrid2.WindowProc := Grid2WindowProc; 
end;


---  Procedimento para não deixar abrir 2 janelas do programa ---
var
  mHandle: THandle;    // Mutexhandle


initialization
  mHandle := CreateMutex(nil, True, 'INSP');
  if GetLastError = ERROR_ALREADY_EXISTS then
  begin
    Application.MessageBox('Uma Sessão do Programa já esté sendo executada!','ATENÇÃO!!!', MB_OK);
    Halt;
  end;

finalization
  if mHandle <> 0 then CloseHandle(mHandle);


--- Mover Linha do StringGrid ---
type 
  TMov = class(TCustomGrid);


procedure Move_Linha(Grid1: TCustomGrid; FromColumn, ToColumn: Integer);
begin
  TMov(Grid1).MoveColumn(FromColumn, ToColumn);
end;


*******************************************************************************)

end.

