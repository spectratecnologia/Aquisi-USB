unit filtro_digital;

interface

uses structure;

procedure inicializar_reg_filtro(regf:ptr_filter_reg);

implementation

procedure inicializar_reg_filtro(regf:ptr_filter_reg);
var i1,i2:integer;
begin
  with regf^ do
  begin
    descri:='FILTRO';
    nchn:=0;
    Freq_amost:=conf_system^.freq_amost;
    for i1:=1 to 10 do desc1[i1]:='';
    for i1:=1 to 128 do
    begin
      fband[i1]:=1;
      reserv[i1]:=0;
      for i2:=1 to 16 do
      begin
        filterband[i1,i2,1]:=0;
        filterband[i1,i2,2]:=freq_amost/2;
        filterband[i1,i2,3]:=0;
      end;
    end;
    for i1:=1 to 500 do reserv01[i1]:=0;
  end;
end;






end.
