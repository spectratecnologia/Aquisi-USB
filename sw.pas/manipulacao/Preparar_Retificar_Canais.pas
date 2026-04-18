unit Preparar_Retificar_Canais;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  Grids, StdCtrls, Buttons, ExtCtrls;

type
  TPrepararRetificarCanais = class(TForm)
    Label1: TLabel;
    LabelArqEstat: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    StringGrid1: TStringGrid;
    Label2: TLabel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    OpenDialog1: TOpenDialog;
    NCanais: TLabel;
    Memo1: TMemo;
    Label3: TLabel;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure MarcaDesmarcaTodos(Sender: TObject);
    procedure RemOffsetTodosNenhum(Sender: TObject);
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure AcertaValoresTabela;
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure TodosAcimaAbaixo(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    AtuRow1,AtuCol1:integer;
    ParametrosCalculo:ptr_param_calculo;

    function MontarTabela:boolean;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararRetificarCanais: TPrepararRetificarCanais;

implementation

uses file_io, dialogos_uteis,math, Rotinas_Uteis;

{$R *.DFM}


function TPrepararRetificarCanais.MontarTabela:boolean;
const l_arr1:array[0..5] of integer = (20,280,90,60,80,60);
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1,i2:integer;
  cont1:boolean;
  s0,s1,s2,s3:string;
  n1,cd1:integer;
  r1:single;
begin
  with ParametrosCalculo^ do
  begin
    StringGrid1.cells[0,0]:='';
    StringGrid1.Cells[1,0]:='Descrição do Canal';
    StringGrid1.cells[2,0]:='Offset p/Calculo';
    StringGrid1.Cells[3,0]:='Retificar';
    StringGrid1.Cells[4,0]:='Remove Offset';
    StringGrid1.Cells[5,0]:='Inclui Canal';
    StringGrid1.FixedCols:=2;
    for i1:=0 to 5 do StringGrid1.ColWidths[i1]:=l_arr1[i1];

    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

        tot_sel1:=h1^.nc;
        str(h1^.nc:3,s1); TiraEspacos(s1);
        Ncanais.Caption:=s1;
        StringGrid1.RowCount:=h1^.nc+1;
        if h1^.nc>10 then
        begin
          i1:=10;
          stringgrid1.Width:=614;
          Stringgrid1.ScrollBars:=ssVertical;
        end
        else
        begin
          i1:=h1^.nc;
          stringgrid1.Width:=597;
          Stringgrid1.ScrollBars:=ssnone;
        end;

        StringGrid1.Height:=round((i1+1)*16)+1;


        str(h1^.nc:3,s0); TiraEspacos(s0);
        for i1:=1 to h1^.nc do
        begin
          str(i1:3,s1); TiraEspacos(s1);
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
{          s2:='('+s1+'.'+s0+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;}
          s2:=s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;

          StringGrid1.Cells[0,i1]:=s1;
          StringGrid1.Cells[1,i1]:=s2;

          FEscalaMax[i1]:=h1^.desc_can[i1].stat[3];  { coloco aqui a media a remover }
          bool_arr1[i1]:=true;
          RemoveValor[i1]:=true;
          IncluiCanal[i1]:=true;

          r1:= abs(FEscalaMax[i1]);
          if r1>1e-8 then n1:= trunc( log10(r1)) else n1:=0;

          if n1<1 then cd1:=4
          else if n1>5 then cd1:=0
          else cd1:=4-n1;

          str(FEscalaMax[i1]:12:cd1,s1);     StringGrid1.Cells[2,i1]:=s1;
          StringGrid1.Cells[3,i1]:=Retificar_Arr[true];
          StringGrid1.Cells[4,i1]:=SimouNao[true];
          StringGrid1.Cells[5,i1]:=SimouNao[true];

        end;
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



function TPrepararRetificarCanais.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  MontarTabela;

  { devo criar o formulario depois }

  showmodal;

  m1 := ModalResult;
  if m1=MrOk then
  begin
    AcertaValoresTabela;
{    m1:=ConfigurarFEscalaBandas.DefinirParametros(ParametrosCalculo);}
    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }
end;


procedure TPrepararRetificarCanais.FormActivate(Sender: TObject);
var  ext1:string;
     i1,i2:integer;

begin
  with ParametrosCalculo^ do
  begin
    ext1:=ExtractFileExt(infile1);
    if length(ext1)=0 then ext1:='.RSP';
    outfile:=ChangeFileExt(infile1,'')+'a'+ext1;

    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;
  end;
end;

procedure TPrepararRetificarCanais.NomeArquivoTempoDblClick(Sender: TObject);
var  ext1:string;
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    with ParametrosCalculo^ do
    begin
      infile1:=OpenDialog1.FileName;
      ext1:=ExtractFileExt(infile1);
      if length(ext1)=0 then infile1:=infile1+'.RSP';
      NomeArquivoTempo.Text:=infile1;
    end;
    MontarTabela;
  end;
end;

procedure TPrepararRetificarCanais.TodosAcimaAbaixo(Sender: TObject);
var i1,i2:byte;
begin
  i2:=(Sender as TbitBtn).Tag;
  with ParametrosCalculo^ do
  begin
    for i1:=1 to tot_sel1 do
    begin
      bool_arr1[i1]:=(i2=0);
      StringGrid1.Cells[3,i1]:=Retificar_Arr[bool_arr1[i1]];
    end;
  end;
end;

procedure TPrepararRetificarCanais.RemOffsetTodosNenhum(Sender: TObject);
var i1,i2:byte;
begin
  i2:=(Sender as TbitBtn).Tag;
  with ParametrosCalculo^ do
  begin
    for i1:=1 to tot_sel1 do
    begin
      RemoveValor[i1]:=(i2=0);
      StringGrid1.Cells[4,i1]:=SimouNao[RemoveValor[i1]];
    end;
  end;
end;


procedure TPrepararRetificarCanais.MarcaDesmarcaTodos(Sender: TObject);
var i1,i2:byte;
begin
  i2:=(Sender as TbitBtn).Tag;
  with ParametrosCalculo^ do
  begin
    for i1:=1 to tot_sel1 do
    begin
      IncluiCanal[i1]:=(i2=0);
      StringGrid1.Cells[5,i1]:=SimouNao[IncluiCanal[i1]];
    end;
  end;
end;


procedure TPrepararRetificarCanais.NomeArquivoSaidaDblClick(Sender: TObject);
begin
  { devo pegar a mesma extensao da entrada }

  OpenDialog1.FileName:='*.RSP';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];

end;


procedure TPrepararRetificarCanais.AcertaValoresTabela;
var s1:string;
    n1,cd1:integer;
    r1:single;

begin
  s1:=StringGrid1.Cells[AtuCol1,AtuRow1];
  with ParametrosCalculo^ do
  begin
    if AtuCol1=2 then
    begin
      if Converte_string_real(s1,r1) then     { minimo }
      begin
        FEscalaMax[AtuRow1]:=r1;
        if abs(r1)<1e-3 then n1:=0 else n1:= trunc( log10(abs(FEscalaMax[AtuRow1])));
        if n1<1 then cd1:=4
        else if n1>5 then cd1:=0
        else cd1:=4-n1;
        str(FEscalaMax[AtuRow1]:12:cd1,s1);     StringGrid1.Cells[2,AtuRow1]:=s1;
      end;
    end;
  end;
end;


procedure TPrepararRetificarCanais.StringGrid1SelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if (AtuCol1<>Acol) or (AtuRow1<>Arow) then acertavaloresTabela;

  AtuCol1:=Acol;
  AtuRow1:=ARow;

end;

procedure TPrepararRetificarCanais.StringGrid1KeyPress(Sender: TObject;
  var Key: Char);
var bool1:boolean;
begin
  with ParametrosCalculo^ do
  begin
    bool1:=true;
    case AtuCol1 of
      1:key:=#0;
      2:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(StringGrid1.cells[2,atuRow1])>10 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0
            else bool1:=false;
        end;
      3:begin
          if key=' 'then
          begin
            Bool_arr1[AtuRow1]:= not bool_arr1[AtuRow1];
            StringGrid1.Cells[3,ATuRow1]:=Retificar_Arr[Bool_arr1[AtuRow1]];
          end;
          key:=#0;
        end;
      4:begin
          if key=' ' then
          begin
            RemoveValor[AtuRow1]:= not RemoveValor[AtuRow1];
            StringGrid1.Cells[4,AtuRow1]:=SimouNao[RemoveValor[AtuRow1]];
          end;
          key:=#0;
        end;
      5:begin
          if key=' 'then
          begin
            IncluiCanal[AtuRow1]:= not IncluiCanal[AtuRow1];
            StringGrid1.Cells[5,ATuRow1]:=SimouNao[IncluiCanal[AtuRow1]];
          end;
          key:=#0;
        end;
    end;
    if bool1 then beep;
  end;
end;

procedure TPrepararRetificarCanais.StringGrid1DblClick(Sender: TObject);
begin
  with ParametrosCalculo^ do
  begin
    case AtuCol1 of
      3:begin
          Bool_arr1[AtuRow1]:= not bool_arr1[AtuRow1];
          StringGrid1.Cells[3,ATuRow1]:=Retificar_Arr[Bool_arr1[AtuRow1]];
        end;
      4:begin
          RemoveValor[AtuRow1]:= not RemoveValor[AtuRow1];
          StringGrid1.Cells[4,AtuRow1]:=SimouNao[RemoveValor[AtuRow1]];
        end;
      5:begin
          IncluiCanal[AtuRow1]:= not IncluiCanal[AtuRow1];
          StringGrid1.Cells[5,ATuRow1]:=SimouNao[IncluiCanal[AtuRow1]];
        end;
    end;
  end;
end;

procedure TPrepararRetificarCanais.BitBtn1Click(Sender: TObject);
begin
  ModalResult:=mrOk;
end;


end.
