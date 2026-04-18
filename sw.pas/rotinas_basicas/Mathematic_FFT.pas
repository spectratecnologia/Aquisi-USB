unit Mathematic_FFT;

interface
uses structure;

procedure IFRF_HANN( xarr, yarr: p_arr8196; lines: integer);
procedure FFT_prep ( SinTable: p_arr8196; var Log2_Lines: integer; N: integer);
procedure FFT_new  ( X, Y, SinTable: p_arr8196; Log2_Lines, N, Transform: integer);
procedure FFT_real_to_complex( Z, Table: p_spectrum; Log2_Lines, Lines: integer);
procedure FFT_complex_to_real( Z, Table: p_spectrum; Log2_Lines, Lines: integer);
function  FFT_log2           ( N: integer):integer;
procedure FFT_generate_table ( Table: p_spectrum; Lines: integer);
procedure FFT_bit_reverse    ( Z: p_spectrum; Lines: integer);
procedure FFT_complex_forward( Z, Table: p_spectrum; Log2_Lines, Lines: integer);
procedure FFT_complex_inverse( Z, Table: p_spectrum; Log2_Lines, Lines: integer);

procedure ad_mat   ( mat1, mat2:arr16; lin,col:integer; var mats:arr16);
procedure nprod_mat( mat1: arr16; n:real; lin,col:integer; var mats:arr16);
procedure mult_mat ( mat1, mat2:arr16; lin,col:integer; var mats:arr16);
function  inv_mat  ( mat1: arr16; dim:integer; var mats:arr16):boolean;


implementation

const
  ForwardTransform = -1;
  InverseTransform = +1;

{***********************************}
procedure IFRF_HANN( xarr, yarr : p_arr8196; lines : integer);
{ Hann in frequency domain.  The basic formula is:  }
{ Zh[i3] := 0.25*Z[i3-1] + 0.5*Z[i3] + 0.25*Z[i3+1] }
{ This basic formula has been adjusted somewhat for efficiency, and }
{ so that the array is Hanned in place, (no auxiliary array needed). }
{     DC and Nyquist frequencies get Hanned just like other lines, except }
{ that one needs the spectrum at frequencies below DC and above Nyquist. }
{ These do exist, and are computed from symmetry properties:  }
{ (xarr^[0],yarr^[0])=(xarr^[2],-yarr^[2]), and }
{ (xarr^[lines+2],yarr^[lines+2])=(xarr^[lines],-yarr^[lines]). }
{ These identities could be worked into the loop over spectral lines, but }
{ for clarity and simplicity I handle the DC and Nyquist lines explicitly. }
var
  i3 : integer;
  oldx, oldy : single;
  newx, newy : single;
begin {ifrf_hann}
  oldx := xarr^[0];  { save DC line to use on next spectral line }
  oldy := yarr^[0];
  xarr^[0] := 0.5 * (xarr^[0] + xarr^[1]);
  yarr^[0] := 0.5 * yarr^[0];
  for i3 := 1 to lines-1 do
  begin { i3 loop over spectral lines }
    newx := 0.25 * (oldx + 2.0 * xarr^[i3] + xarr^[i3+1]);
    oldx := xarr^[i3];
    xarr^[i3] := newx;
    newy := 0.25 * (oldy + 2.0 * yarr^[i3] + yarr^[i3+1]);
    oldy := yarr^[i3];
    yarr^[i3] := newy;
  end;  { i3 loop over spectral lines }
  xarr^[lines] := 0.5 * (oldx + xarr^[lines]);
  yarr^[lines] := 0.5 * yarr^[lines];
end;  {ifrf_hann}

{***********************************}
procedure FFT_prep ( SinTable: p_arr8196; var Log2_Lines: integer; N: integer);
var
  Lines : integer;
  Table : p_spectrum;
begin  {FFT_prep}
  Lines := N div 2;
  if SinTable=nil then new( SinTable);
  Table := @SinTable^[0];  { p_spectrum( SinTable);}
  Log2_Lines := FFT_log2( Lines);
  FFT_generate_table( Table, Lines);
end;    {FFT_prep}

{***********************************}
procedure FFT_new  ( X, Y, SinTable: p_arr8196; Log2_Lines, N, Transform: integer);
var
  Temp  : complex;
  Z     : p_spectrum;
  Table : p_spectrum;
  Lines : integer;
  K     : integer;
begin     {FFT_new}
  Z := @X^[0];{p_spectrum( X);}
  Table := @SinTable^[0];  { p_spectrum( SinTable);}
  Lines := N div 2;
  if Transform<>InverseTransform then
  begin      {Forward FFT}
    FFT_real_to_complex( Z, Table, Log2_Lines, Lines);
    Temp := Z^[0];
    for K := 1 to Lines-1 do
    begin {K loop}
      X^[K] := Z^[K].a;
      Y^[K] := Z^[K].b;
    end;   {K loop}
    X^[0] := Temp.a;
    Y^[0] := 0.;
    X^[Lines] := Temp.b;
    Y^[Lines] := 0;
  end          {Forward FFT}
  else
  begin  {Inverse FFT}
    Temp.a := X^[0];
    Temp.b := X^[Lines];     { Save X^[Lines+1], else gets clobbered in K loop.}
    for K := Lines-1 downto 1 do
    begin    {K loop}
      Z^[K].a := X^[K];
      Z^[K].b := Y^[K];
    end;      {K loop}
    Z^[0] := Temp;
    FFT_complex_to_real( Z, Table, Log2_Lines, Lines);
  end;   {Inverse FFT}
end;     {FFT_new}

{***********************************}
function FFT_log2( N : integer) : integer;
var
  X    : real;
  Base : real;
  LogX : real;
begin  {FFT_log2}
  X := N;
  Base := 2.;
  LogX := Ln( X)/Ln( Base);
  FFT_log2 := Round( LogX);
end;         {FFT_log2}

{***********************************}
procedure FFT_generate_table( Table:p_spectrum; Lines:integer);
(***** Algorithm
       Generate e^[-2*pi*k/N] = cos(2*pi*K/N) - i sin(2*pi*K/N)
                              = cos(pi*K/Lines) - i sin(pi*K/Lines)
*****)
var
  K     : integer;
  X     : real;
  W     : real;
begin   {FFT_generate_table}
  W := Lines;
  W := pi / W;
  for K := 0 to Lines-1 do
  begin {K loop}
    X := K;
    Table^[K].a := cos( X * W);
    Table^[K].b := -sin( X * W);
  end;          {K loop}
end;            {FFT_generate_table}

{*********************************}
procedure FFT_real_to_complex( Z, Table:p_spectrum; Log2_Lines,Lines:integer);
var
  W     : complex;
  Zk    : complex;
  Zn_k  : complex;
  C1, C2  : real;
  K       : integer;
(***** Algorithm:
  For clarity, call the output spectrum X.
  Then we compute X from Z as follows:
  2*X[K] := Z[k]*(1 - i W[K]) + conjg(Z[Lines-K])*(1 + i W[K])
  2*X[Lines-K] := conjg(Z[k])*(1 - i W[-K]) + Z[Lines-K]*(1 + i W[-K])
  where W[K] := cos(2*pi*K/N) - i sin(2*pi*K/N)
**********)
begin     {FFT_real_to_complex}
  FFT_bit_reverse( Z, Lines);
  FFT_complex_forward( Z, Table, Log2_Lines, Lines);
  for K := 1 to Lines div 2 do
  begin {K loop}
    W := Table^[K];
    Zk := Z^[K];
    Zn_k := Z^[Lines-K];
    C1 := 1 + W.b;
    C2 := 1 - W.b;
    Z^[K].a  := 0.5*( Zk.a *C1 + Zn_k.a *C2 + W.a *( Zk.b  + Zn_k.b  ) );
    Z^[K].b  := 0.5*( Zk.b *C1 - Zn_k.b *C2 + W.a *(Zn_k.a  -Zk.a  ) );
    Z^[Lines-K].a := 0.5*( Zk.a*C2 + Zn_k.a*C1 - W.a*( Zk.b + Zn_k.b ) );
    Z^[Lines-K].b := 0.5*( Zn_k.b*C1 - Zk.b*C2 + W.a*( Zn_k.a - Zk.a ) );
  end;     {K loop}
  Zk := Z^[0];
  Z^[0].a := Zk.a + Zk.b;
  Z^[0].b := Zk.a - Zk.b;
end;   {FFT_real_to_complex}

{***********************************}
procedure FFT_complex_to_real( Z, Table : p_spectrum; Log2_Lines: integer; Lines: integer);
(*****
  Algorithm:
    Let X represent the input, which we know to be the
  discrete Fourier transform of a real sequence.  Define
  Z[K] := (1/2)*[X[K]*(1+i W[-K]) + conjg(X[N/2-K])(1-i W[-K])]
  Z[N/2-K] := (1/2)*[conjg(X[K])*(1+i W[K]) + X[N/2-K]*(1-i W[K])]
  When Z is inverse Fourier transformed, the result is
  [x(2r)+ i x(2r+1)], for r=0,1,...,(N/2-1); (where x[n] is
  the inverse Fourier transform of X[K]).
*****)
var
  K  : integer;
  W    : complex;
  Zk   : complex;
  Zn_k : complex;
  C1   : real;
  C2   : real;
begin     {FFT_complex_to_real}
  for K := 1 to Lines div 2 do
  begin {K loop}
    W := Table^[K];
    Zk := Z^[K];
    Zn_k := Z^[Lines-K];
    C1 := Zk.a - Zn_k.a;
    C2 := Zk.b + Zn_k.b;
    Z^[K].a := Zk.a + Zn_k.a + W.b * C1 - W.a * C2;
    Z^[K].b := Zk.b - Zn_k.b + W.a * C1 + W.b * C2;
    Z^[Lines-K].a := Zn_k.a + Zk.a - W.b * C1 + W.a * C2;
    Z^[Lines-K].b := Zn_k.b - Zk.b + W.a * C1 + W.b * C2;
  end;            {K loop}
  Zk := Z^[0];
  Z^[0].a := Zk.a + Zk.b;
  Z^[0].b := Zk.a - Zk.b;
  FFT_complex_inverse( Z, Table, Log2_Lines, Lines);
  FFT_bit_reverse( Z, Lines);
end;      {FFT_complex_to_real}

{***********************************}
Procedure FFT_bit_reverse( Z : p_spectrum; Lines : integer);
var
	Half	: integer;
	i, j, k	: integer;
	temp	: complex;
begin     {FFT_bit_reverse}
  Half := Lines div 2;
  j := 0;
  for i:= 0 to Lines-2 do
  begin     {i loop}
    if i<j then
    begin     {i<j}
      temp := Z^[j];
      Z^[j] := Z^[i];
      Z^[i] := temp;
    end;      {i<j}
    k := Half;
    while (k<=j) do
    begin     {k<=j}
      j := j-k;
      k := k div 2;
    end;      {k<=j}
    j := j + k;
  end;      {i loop}
end;     {FFT_bit_reverse}

{***********************************}
procedure FFT_complex_forward( Z, Table:p_spectrum; Log2_Lines, Lines:integer);
var
  W_increment             : integer;
  Butterfly_offset        : integer;
  Set_offset              : integer;
  Number_of_sets          : integer;
  Number_of_butterflies   : integer;
  Stage                   : integer;
  Butterfly_set           : integer;
  Butterfly               : integer;
  W_index                 : integer;
  Set_start               : integer;
  P_index                 : integer;
  Q_index                 : integer;
  P_temp                  : complex;
  Q_temp                  : complex;
  W                       : complex;
begin          {FFT_complex_forward}
  W_increment := Lines;
  Butterfly_offset := 1;
  Set_offset := 2;
  Number_of_sets := Lines div 2;
  Number_of_butterflies := 1;
  for Stage := 1 to Log2_Lines do
  begin     {Stage}
    Set_start := 0;
    for Butterfly_set := 1 to Number_of_sets do
    begin   {Butterfly_set}
      P_index := Set_start;
      Q_index := Set_start + Butterfly_offset;
      W_index := 0;
      for Butterfly := 1 to Number_of_butterflies do
      begin         {Butterfly}
        W := Table^[W_index];
        P_temp := Z^[P_index];
        Q_temp.a := Z^[Q_index].a * W.a - Z^[Q_index].b * W.b;
        Q_temp.b := Z^[Q_index].a * W.b + Z^[Q_index].b * W.a;
        Z^[P_index].a := P_temp.a + Q_temp.a;
        Z^[P_index].b := P_temp.b + Q_temp.b;
        Z^[Q_index].a := P_temp.a - Q_temp.a;
        Z^[Q_index].b := P_temp.b - Q_temp.b;
        P_index := P_index + 1;
        Q_index := Q_index + 1;
        W_index := W_index + W_increment;
      end;        {Butterfly}
      Set_start := Set_start + Set_offset;
    end;        {Butterfly_set}
    W_increment := W_increment div 2;
    Butterfly_offset := Butterfly_offset * 2;
    Set_offset := Set_offset * 2;
    Number_of_sets := Number_of_sets div 2;
    Number_of_butterflies := Number_of_butterflies * 2;
  end;                    {Stage}
end;                    {FFT_complex_forward}

{****************************}
procedure FFT_complex_inverse( Z, Table:p_spectrum; Log2_Lines, Lines:integer);
var
  W_increment             : integer;
  Butterfly_offset        : integer;
  Set_offset              : integer;
  Number_of_sets          : integer;
  Number_of_butterflies   : integer;
  Stage                   : integer;
  Butterfly_set           : integer;
  Butterfly               : integer;
  W_index                 : integer;
  Set_start               : integer;
  P_index                 : integer;
  Q_index                 : integer;
  P_temp                  : complex;
  Q_temp                  : complex;
  W                       : complex;

begin          {FFT_complex_inverse}
  W_increment := 2;
  Butterfly_offset := Lines div 2;
  Set_offset := Lines;
  Number_of_sets := 1;
  Number_of_butterflies := Lines div 2;
  for Stage := 1 to Log2_Lines do
  begin     {Stage}
    Set_start := 0;
    for Butterfly_set := 1 to Number_of_sets do
    begin   {Butterfly_set}
      P_index := Set_start;
      Q_index := Set_start + Butterfly_offset;
      W_index := 0;
      for Butterfly := 1 to Number_of_butterflies do
      begin         {Butterfly}
        W.a := Table^[W_index].a;
        W.b := -Table^[W_index].b;
        P_temp := Z^[P_index];
        Q_temp := Z^[Q_index];
        Z^[P_index].a := P_temp.a + Q_temp.a;
        Z^[P_index].b := P_temp.b + Q_temp.b;
        Z^[Q_index].a := W.a * ( P_temp.a - Q_temp.a) -
                         W.b * ( P_temp.b - Q_temp.b);
        Z^[Q_index].b := W.a * ( P_temp.b - Q_temp.b) +
                         W.b * ( P_temp.a - Q_temp.a);
        P_index := P_index + 1;
        Q_index := Q_index + 1;
        W_index := W_index + W_increment;
      end;        {Butterfly}
      Set_start := Set_start + Set_offset;
    end;        {Butterfly_set}
    Butterfly_offset := Butterfly_offset div 2;
    Set_offset := Set_offset div 2;
    W_increment := W_increment * 2;
    Number_of_sets := Number_of_sets * 2;
    Number_of_butterflies := Number_of_butterflies div 2;
  end;                    {Stage}
end;         {FFT_complex_inverse}


{----------  add two matrix ---------------------------}

procedure ad_mat(mat1:arr16;mat2:arr16;lin,col:integer;var mats:arr16);

var
i,j:integer;

begin
  for i:=1 to lin do
    for j:=1 to col do
      mats[i,j]:= mat1[i,j] + mat2[i,j];
end;
{------------ mult a matrix by a value n -------------------------}

procedure nprod_mat(mat1:arr16;n:real;lin,col:integer;var mats:arr16);

var
i,j:integer;

begin
  for i:=1 to lin do
    for j:=1 to col do
      mats[i,j]:= mat1[i,j]*n;
end;

{--------------- mult two matrix ----------------------}

procedure mult_mat(mat1:arr16;mat2:arr16;lin,col:integer;var mats:arr16);

var i,j,k:integer;
    aux :real;
begin
  for i:=1 to lin do
  begin
    for j:=1 to lin do
    begin
      aux := 0.0;
      for k:= 1 to col do
          aux := aux + mat1[i,k]*mat2[k,j];
      mats[i,j] := aux;
    end;
  end;
end;
{---------------- invert matrix ---------------------}

function inv_mat(mat1:arr16;dim:integer;var mats:arr16):boolean;
var i,j,k,cont :integer;
    aux1,max:real;

begin
  inv_mat := true;
  for i:= 1 to dim do
  begin
    for j:=1 to dim do
      mats[i,j] := 0.0;
    mats[i,i] := 1;
  end;

  for k:=1 to dim do
  begin
    max := mat1[k,k];
    cont := k;
    for i:=k to dim do
      if abs(mat1[i,k])>abs(max) then
      begin
        max := mat1[i,k];
        cont := i;
      end;
    if abs(max) < 1e-14 then
    begin
      inv_mat := false;
{      if warn then
      begin
        beep(2);
        wrstr(14,9,' Warning: PSD Input File Has Very Low Values');
        warn := false;
      end;}
    end
    else
    begin
      if cont <> k then
      begin
        for j:= 1 to dim do
        begin
          aux1 := mat1[cont,j];
          mat1[cont,j] := mat1[k,j];
          mat1[k,j] := aux1;

          aux1 := mats[cont,j];
          mats[cont,j] := mats[k,j];
          mats[k,j] := aux1;
        end;
      end;

      for j:=1 to dim do
      begin
        mat1[k,j] := mat1[k,j]/max;
        mats[k,j] := mats[k,j]/max;
      end;

      for i:= 1 to dim do
      begin
        if i<>k then
        begin
          max := mat1[i,k];
          for j:=1 to dim do
          begin
            mat1[i,j] := mat1[i,j]-mat1[k,j]*max;
            mats[i,j] := mats[i,j]-mats[k,j]*max;
          end;
        end;
      end;
    end;
  end;
end;


end.
