unit Modo_Tapper_Individual;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids,Structure;

type
  TModoTapperIndividual = class(TForm)
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    FileName: TLabel;
    Label1: TLabel;
    Tabela1: TStringGrid;
    procedure Tabela1DblClick(Sender: TObject);
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
  private
    Param:ptr_param_calculo;
    function MontarTabela:boolean;
    procedure AcertaValoresTabela;
  public
    function executar(reg1:ptr_param_calculo):boolean;
  end;

var
  ModoTapperIndividual: TModoTapperIndividual;

implementation

uses file_io, Rotinas_Uteis;

{$R *.dfm}

{ TForm1 }

const
  arr_cte:array[false..true] of string[14] = ('< Para Média >','< Para Zero  >');

//**************************************************************************************************
//
function  TModoTapperIndividual.MontarTabela:boolean;
const l_arr1:array[0..2] of integer = (20,300,80);
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1,i2:integer;
  cont1:boolean;
  s0,s1,s2,s3:string;
  stat_ok:boolean;
begin
  with Param^ do
  begin
    for i1:=0 to 2 do Tabela1.ColWidths[i1]:=l_arr1[i1];
    Tabela1.cells[0,0]:='';
    Tabela1.Cells[1,0]:='Descrição do Canal';
    Tabela1.cells[2,0]:='Modo Tapper';

    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        Filename.Caption:=infile1;

        Tabela1.RowCount:=h1^.nc+1;
        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i1:=1 to h1^.nc do
        begin
          str(i1:3,s2); TiraEspacos(s2);
          Tabela1.Cells[0,i1]:=s2;
          
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;

          Tabela1.Cells[1,i1]:=s2;
          Tabela1.Cells[2,i1]:=arr_cte[bool_arr1[i1]];


        end;
      end;
      dispose(h1);
    end;
  end;
  MontarTabela:=cont1;
  Tabela1.row:=1;
  Tabela1.col:=2;
end;

//**************************************************************************************************
//
function TModoTapperIndividual.executar(reg1: ptr_param_calculo):boolean;
begin
  executar:=false;
  new(param);
  Param^:=reg1^;

  if MontarTabela then
  begin
    ShowModal;

    if (ModalResult=MrOk) then reg1^:=Param^;
  end;
  dispose(param);
end;

//**************************************************************************************************
//
procedure TModoTapperIndividual.AcertaValoresTabela;
begin
  Param^.Bool_arr1[Tabela1.Row] := not Param^.Bool_arr1[tabela1.Row];
  Tabela1.Cells[2,Tabela1.Row]:=arr_cte[Param^.bool_arr1[Tabela1.Row]];
end;

//**************************************************************************************************
//
procedure TModoTapperIndividual.Tabela1DblClick(Sender: TObject);
begin
  if (tabela1.Col=2) then AcertaValoresTabela;
end;

//**************************************************************************************************
//
procedure TModoTapperIndividual.Tabela1KeyPress(Sender: TObject;   var Key: Char);
begin
  if (ord(key)=13) then AcertaValoresTabela;
end;


end.
