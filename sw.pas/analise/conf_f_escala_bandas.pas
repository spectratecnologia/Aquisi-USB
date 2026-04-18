unit conf_f_escala_bandas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, OleCtrls, Grids,structure,Math,
  AxCtrls, DbOleCtl;

type
  TConfigurarFEscalaBandas = class(TForm)
    StringGrid1: TStringGrid;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BtnGlobal: TSpeedButton;
    BtnSimetrico: TBitBtn;
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure StringGrid1RowMoved(Sender: TObject; FromIndex, ToIndex: Integer);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure BtnSimetricoClick(Sender: TObject);
    procedure BtnGlobalClick(Sender: TObject);
  private
    { Private declarations }
    AtuRow1,AtuCol1:integer;
    procedure AcertaValoresTabela;
    procedure AtualizarCamposTabela(todos:boolean);
    function MontarTabela:boolean;
  public
    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  ConfigurarFEscalaBandas: TConfigurarFEscalaBandas;

implementation

uses file_io, dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}


procedure TConfigurarFEscalaBandas.AtualizarCamposTabela(todos:boolean);
var i1,cd1:integer;
    s1:string;
begin
  with ParametrosCalculo^ do
  begin

{      n1:= trunc( log10(FEscalaMax[i1]));
      if n1<1 then cd1:=4
      else if n1>5 then cd1:=0
      else cd1:=4-n1;}

    cd1:=3;
    if todos then
    begin
      for i1:=1 to tot_sel1 do
      begin
        str(FEscalaMin[i1]:12:cd1,s1);     StringGrid1.Cells[2,i1]:=s1;
        str(FEscalaMax[i1]:12:cd1,s1);     StringGrid1.Cells[3,i1]:=s1;
        str(NBandas[i1]:3,s1);             StringGrid1.Cells[4,i1]:=s1;
      end;
    end
    else
    begin
      str(FEscalaMin[AtuRow1]:12:cd1,s1);     StringGrid1.Cells[2,AtuRow1]:=s1;
      str(FEscalaMax[AtuRow1]:12:cd1,s1);     StringGrid1.Cells[3,AtuRow1]:=s1;
      str(NBandas[AtuRow1]:3,s1);             StringGrid1.Cells[4,AtuRow1]:=s1;
    end;
  end;
end;


function TConfigurarFEscalaBandas.MontarTabela:boolean;
const l_arr1:array[0..4] of integer = (20,300,80,80,50);
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1,i2:integer;
  cont1:boolean;
  s0,s1,s2,s3:string;
  stat_ok:boolean;

begin
  with ParametrosCalculo^ do
  begin

    StringGrid1.RowCount:=tot_sel1+1;
    if tot_sel1>10 then
    begin
      i1:=10;
      stringgrid1.Width:=552;
    end
    else
    begin
      i1:=tot_sel1;
      stringgrid1.Width:=536;
    end;

    StringGrid1.Height:=round((i1+1)*16)+1;

    StringGrid1.cells[0,0]:='';
    StringGrid1.Cells[1,0]:='Descrição do Canal';
    StringGrid1.cells[2,0]:='F.Escala Min.';
    StringGrid1.cells[3,0]:='F.Escala Max.';
    StringGrid1.Cells[4,0]:='N.Bandas';
    for i1:=0 to 4 do StringGrid1.ColWidths[i1]:=l_arr1[i1];

    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        str(h1^.nc:3,s0); TiraEspacos(s0);
        for i1:=1 to tot_sel1 do
        begin
          str(i1:3,s1); TiraEspacos(s1);
          i2:=can_sel1[i1];
          str(i2:3,s2); TiraEspacos(s2);
          s3:=h1^.desc_can[i2].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i2].unid+'] - '+h1^.desc_can[i2].nome ;

          StringGrid1.Cells[0,i1]:=s1;
          StringGrid1.Cells[1,i1]:=s2;

          nbandas[i1]:=128;

          stat_ok:= (h1^.desc_can[i2].stat[2] - h1^.desc_can[i2].stat[1]) > 1e-4;

          if stat_ok then
          begin
            FEscalaMin[i1]:=get_next_value(false,h1^.desc_can[i2].stat[1]);
            FEscalaMax[i1]:=get_next_value(true, h1^.desc_can[i2].stat[2]);
          end
          else
          begin
            FEscalaMax[i1]:=h1^.desc_can[i2].escala_v10;
            FEscalaMin[i1]:=-h1^.desc_can[i2].escala_v10;
          end;
        end;

        AtualizarCamposTabela(true);

      end;
      dispose(h1);
    end;
  end;
  MontarTabela:=cont1;

  AtuCol1:=2;
  AtuRow1:=1;
  StringGrid1.row:=1;
  StringGrid1.col:=2;
  
end;


function TConfigurarFEscalaBandas.DefinirParametros(reg1:ptr_param_calculo):TModalResult;

begin
  ParametrosCalculo:=reg1;
  BtnGlobal.Down:=false;
  MontarTabela;

  showmodal;
  DefinirParametros:=modalResult;
end;


procedure TConfigurarFEscalaBandas.AcertaValoresTabela;
var s1:string;
    i0,i1:integer;
    r1:single;

begin
  s1:=StringGrid1.Cells[AtuCol1,AtuRow1];
  with ParametrosCalculo^ do
  begin
    if AtuCol1 in [2,3] then
    begin
      if Converte_string_real(s1,r1) then     { minimo }
      begin
        if BtnGlobal.Down then
        begin
          for i1:=1 to tot_sel1 do
          begin
            if AtuCol1=2 then FEscalaMin[i1]:=r1
            else FEscalaMax[i1]:=r1;
          end;
        end
        else
        begin
          if AtuCol1=2 then FEscalaMin[AtuRow1]:=r1
          else FEscalaMax[AtuRow1]:=r1;
        end;
      end;
    end
    else
    begin
      if Converte_string_inteiro(s1,i0) then  { divisoes }
      begin
        if i0<1 then i0:=1
        else if i0>128 then i0:=128;
        if BtnGlobal.Down then
        begin
          for i1:=1 to tot_sel1 do nbandas[i1]:=i0;
        end
        else nbandas[AtuRow1]:=i0;
      end;
    end;
  end;

  AtualizarCamposTabela(BtnGlobal.Down);
end;



procedure TConfigurarFEscalaBandas.StringGrid1SelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if (AtuCol1<>Acol) or (AtuRow1<>Arow) then acertavaloresTabela;

  AtuCol1:=Acol;
  AtuRow1:=ARow;

end;

procedure TConfigurarFEscalaBandas.StringGrid1RowMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  acertavaloresTabela;

end;

procedure TConfigurarFEscalaBandas.StringGrid1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  with ParametrosCalculo^ do
  begin
    bool1:=true;
    if (ord(key)=13) then AcertaValoresTabela
    else
    begin
      if AtuCol1 in [2,3] then
      begin
        if (key in ['0'..'9',',','.','e','E','+','-']) then
        begin
          if length(StringGrid1.cells[AtuCol1,atuRow1])>13 then key:=#0
          else bool1:=false;
        end
        else
          if (ord(key)>31) then key:=#0
          else bool1:=false;
      end
      else
      begin
        if (key in ['0'..'9']) then
        begin
          if length(StringGrid1.cells[4,atuRow1])>4 then key:=#0
          else bool1:=false;
        end
        else
          if (ord(key)>31) then key:=#0
          else bool1:=false;
      end;
    end;
    if bool1 then beep;
  end;
end;

procedure TConfigurarFEscalaBandas.BtnGlobalClick(Sender: TObject);
begin
  with BtnGlobal do
  if Down then
  begin
    Caption:='GLOBAL ATIVO';
    Font.style:=Font.Style+[fsBold];
  end
  else
  begin
    Caption:='Global';
    Font.style:=Font.Style-[fsBold];
  end;
end;

procedure TConfigurarFEscalaBandas.BtnSimetricoClick(Sender: TObject);
var i1:integer;
begin
  with ParametrosCalculo^ do
  begin
    if BtnGlobal.Down then
    begin
      for i1:=1 to tot_sel1 do
      begin
        if abs(FEscalaMin[i1])>abs(FEscalaMax[i1]) then FEscalaMax[i1]:=abs(FEscalaMin[i1])
        else FEscalaMin[i1]:=-abs(FEscalaMax[i1]);
      end;
    end
    else
    begin
      if abs(FEscalaMin[AtuRow1])>abs(FEscalaMax[AtuRow1]) then FEscalaMax[AtuRow1]:=abs(FEscalaMin[AtuRow1])
      else FEscalaMin[AtuRow1]:=-abs(FEscalaMax[AtuRow1]);
    end;
  end;
  AtualizarCamposTabela(BtnGlobal.Down);
end;


end.

