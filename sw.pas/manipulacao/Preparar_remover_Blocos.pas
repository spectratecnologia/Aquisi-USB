unit Preparar_remover_Blocos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  Grids, StdCtrls, Buttons, ExtCtrls, OleCtrls, RealEdit;

type
  TPrepararRemoverBlocos = class(TForm)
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
    BitBtn6: TBitBtn;
    OpenDialog1: TOpenDialog;
    NCanais: TLabel;
    Memo1: TMemo;
    Label3: TLabel;
    BitBtn7: TBitBtn;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    FAmost: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DTotal: TLabel;
    Label9: TLabel;
    LbTBlocos: TLabel;
    PtTapper: TSEdit;
    LbdtBloco: TLabel;
    LbptBloco: TLabel;
    ModoTapper: TRadioGroup;
    BtnTapper: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure MarcaDesmarcaTodos(Sender: TObject);
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure PtTapperValueChanged(Sender: TObject; var Value,PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ModoTapperClick(Sender: TObject);
    procedure BtnTapperClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    ptBloco:integer;
    dtBloco:single;
    AtuRow1,AtuCol1:integer;
    arq_np,
    arq_nc:integer;
    arq_dt:single;
    ParametrosCalculo:ptr_param_calculo;

    Procedure MontarTabela;
    function MontarJanela:boolean;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararRemoverBlocos: TPrepararRemoverBlocos;

implementation

uses file_io, dialogos_uteis,math, Rotinas_Uteis, Sel_Range_blocos,
  Sel_Range_criterio, Modo_Tapper_Individual;

{$R *.DFM}

//**************************************************************************************************
//
Procedure TPrepararRemoverBlocos.MontarTabela;
var s1:string;
  i1:integer;
begin
  with ParametrosCalculo^ do
  begin
    TotalBlocos:=((arq_np-1) div ptBloco) +1;
    str(TotalBlocos:5,s1);      TiraEspacos(s1);    LbTBlocos.Caption:=s1;
    StringGrid1.RowCount:=TotalBlocos+1;
    if TotalBlocos>18 then
    begin
      i1:=18;
      stringgrid1.Width:=300;
      Stringgrid1.ScrollBars:=ssVertical;
    end
    else
    begin
      i1:=TotalBlocos;
      stringgrid1.Width:=283;
      Stringgrid1.ScrollBars:=ssnone;
    end;

    StringGrid1.Height:=round((i1+1)*16)+1;

    for i1:=1 to TotalBlocos do
    begin
      str(i1:3,s1);                TiraEspacos(s1);     StringGrid1.Cells[0,i1]:=s1;
      str((i1-1)*arq_dt*ptBloco:10:3,s1);  TiraEspacos(s1);     StringGrid1.Cells[1,i1]:=s1;
      str(( i1 )*arq_dt*ptBloco:10:3,s1);  TiraEspacos(s1);     StringGrid1.Cells[2,i1]:=s1;

      StringGrid1.Cells[3,i1]:=SimouNao[SelFrame[i1]];

    end;
  end;
end;

//**************************************************************************************************
//
function TPrepararRemoverBlocos.MontarJanela:boolean;
const l_arr1:array[0..3] of integer = (40,80,80,80);
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1,i2:integer;
  cont1:boolean;
  s1:string;

begin
  with ParametrosCalculo^ do
  begin

    for i1:=1 to 128 do bool_arr1[i1]:=false;
    ModoTapper.ItemIndex:=0;
    BtnTapper.Enabled:= false;

    StringGrid1.cells[0,0]:='Bloco';
    StringGrid1.Cells[1,0]:='Inicio (seg)';
    StringGrid1.cells[2,0]:='Final (seg)';
    StringGrid1.Cells[3,0]:='Remove Bloco';
    StringGrid1.FixedCols:=3;
    for i1:=0 to 3 do StringGrid1.ColWidths[i1]:=l_arr1[i1];

    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        arq_dt:=h1^.dt;
        arq_np:=h1^.np;
        arq_nc:=h1^.nc;

        fillchar(SelFrame,sizeof(SelFrame),0);

        tot_sel1:=h1^.nc;
        for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

        if h1^.stat_w_size=0 then h1^.stat_w_size:=1024;
        PtBloco:=h1^.stat_w_size;
        DtBloco:=PtBloco*arq_dt;

        str(PtBloco:5,s1);    LbPtBloco.Caption:=s1;
        str(DtBloco:8:3,s1);  LbDtBloco.Caption:=s1;


        str(h1^.nc:3,s1);           TiraEspacos(s1);    Ncanais.Caption:=s1;
        str(h1^.freq_amo :10:3,s1); TiraEspacos(s1);    FAmost.Caption:=s1;
        str(h1^.np*arq_dt:10:3,s1); TiraEspacos(s1);    DTotal.Caption:=s1;


        MontarTabela;

      end;
      dispose(h1);
    end;
  end;
  Montarjanela:=cont1;

  AtuCol1:=3;
  AtuRow1:=1;
  StringGrid1.row:=1;
  StringGrid1.col:=3;
  
end;

//**************************************************************************************************
//
function TPrepararRemoverBlocos.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
begin
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  MontarJanela;

  { devo criar o formulario depois }

  showmodal;

  m1 := ModalResult;
  if m1=MrOk then
  begin
    for i1:=1 to 5 do ParametrosCalculo^.aux_descricao[i1] := memo1.Lines[i1-1];
    ParametrosCalculo^.PontosTapper:=PtTapper.value;
    reg1^:=ParametrosCalculo^;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.FormActivate(Sender: TObject);
var  ext1:string;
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

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.NomeArquivoTempoDblClick(Sender: TObject);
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
    MontarJanela;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.MarcaDesmarcaTodos(Sender: TObject);
var i2:byte;
    i1:integer;
begin
  i2:=(Sender as TbitBtn).Tag;
  with ParametrosCalculo^ do
  begin
    for i1:=1 to TotalBlocos do
    begin
      SelFrame[i1]:=(i2=0);
      StringGrid1.Cells[3,i1]:=SimouNao[SelFrame[i1]];
    end;
  end;

end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.NomeArquivoSaidaDblClick(Sender: TObject);
begin

  OpenDialog1.FileName:='*.RSP';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];    

end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.StringGrid1KeyPress(Sender: TObject;
  var Key: Char);
var bool1:boolean;
begin
  with ParametrosCalculo^ do
  begin
    bool1:=true;
    if key=' 'then
    begin
      SelFrame[AtuRow1]:= not SelFrame[AtuRow1];
      StringGrid1.Cells[3,ATuRow1]:=SimouNao[SelFrame[AtuRow1]];
    end;
    key:=#0;
    if bool1 then beep;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.StringGrid1DblClick(Sender: TObject);
begin
  with ParametrosCalculo^ do
  begin
    SelFrame[AtuRow1]:= not SelFrame[AtuRow1];
    StringGrid1.Cells[3,ATuRow1]:=SimouNao[SelFrame[AtuRow1]];
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.BitBtn1Click(Sender: TObject);
var i0,i1:integer;
    ext1:string;
begin
  i0:=0;
  with ParametrosCalculo^ do
  begin
    ext1:=ExtractFileExt(NomeArquivoSaida.Text);
    if length(ext1)=0 then ext1:='.RSP';
    outfile:=ChangeFileExt(NomeArquivoSaida.Text,'')+ext1;

    for i1:=1 to TotalBlocos do
      if SelFrame[i1] then inc(i0);

    PontosBloco:=ptBloco;

    if i0=TotalBlocos then Mensagem_erro(778,'Nao é possivel excluir todos os blocos.','') else
    begin
      if i0=0 then Mensagem_erro(778,'Nenhum Bloco Selecionado.','') else ModalResult:=mrOk;
    end;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.StringGrid1SelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  AtuRow1:=Arow;
  Atucol1:=Acol;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.BitBtn7Click(Sender: TObject);
var
  blc_ini,blc_fin,i1:integer;
  exclui:boolean;
begin
  if SelRangeBlocos.PrepararParametros(ParametrosCalculo^.TotalBlocos, blc_ini,blc_fin,exclui)=MrOk then
  begin
    for i1:=blc_ini to blc_fin do
    begin
      ParametrosCalculo.SelFrame[i1]:=exclui;
      StringGrid1.Cells[3,i1]:=SimouNao[ParametrosCalculo.SelFrame[i1]];
    end;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.BitBtn6Click(Sender: TObject);
var
  abaixo_ok,acima_ok:bool_arr6;
  acima_var,abaixo_var:single_arr6;
  i1,i2:integer;
  s0,NomeArquivo:string;
  fl1:file;
  h1:ptr_file_head;
  d1:ptr_stat_type;
  tp1,cn1,total,n1,pos1:integer;
  bool1,bool2:boolean;

begin
  for i1:=1 to 6 do
  begin
    abaixo_ok[i1]:=false;
    acima_ok[i1]:=false;
    acima_var[i1]:=0;
    abaixo_var[i1]:=0;
  end;
  if SelCriterio.PrepararParametros(ParametrosCalculo^.Infile1,abaixo_ok,acima_ok,abaixo_var,acima_var,arq_nc,arq_np,cn1)=MrOk then
  begin

    NomeArquivo:=ParametrosCalculo^.Infile1;
    s0:=ParametrosCalculo^.Infile1;

    NomeArquivo:=ChangeFileExt(NomeArquivo,'')+'.STA';
    if reset_file(fl1,NomeArquivo,true) then
    begin
      new(h1);
      new(d1);
      if ler_header(true,1,fl1,h1,NomeArquivo,tp1) then
      begin
        if (cn1<1) then cn1:=1;
        if (cn1>h1^.nc) then cn1:=h1^.nc;
        total:=h1^.np div h1^.stat_w_size;

        n1:=1;
        pos1:=1024+cn1;
        for i1:=1 to total do
        begin
          if pos1>1024 then
          begin
            if not ler_dados_Estatisticas(d1,n1,NomeArquivo,fl1,true) then break;
            inc(n1);
            pos1:=pos1-1024;
          end;

          for i2:=1 to 6 do
          begin
            bool1:=(abaixo_ok[i2] and (d1^[pos1,i2]<abaixo_var[i2]));
            bool2:=(acima_ok [i2] and (d1^[pos1,i2]>acima_var[i2]));
            if (bool1 and abaixo_ok[i2]) or (bool2 and acima_ok[i2]) then
            begin
              ParametrosCalculo^.SelFrame[i1]:= true;
              StringGrid1.Cells[3,i1]:=SimouNao[ParametrosCalculo.SelFrame[i1]];
            end;
          end;

          pos1:=pos1+h1^.nc;
        end;

      end;
      dispose(h1);
      dispose(d1);
    end;
    close_file(fl1);
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.PtTapperValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  ParametrosCalculo^.PontosTapper:=value;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.FormCreate(Sender: TObject);
begin
  Left:= 80;
  top:=70;

end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.FormResize(Sender: TObject);
begin
  if width>525 then width:=525;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverBlocos.ModoTapperClick(Sender: TObject);
var i1:integer;
begin
  case ModoTapper.ItemIndex of
    0:for i1:=1 to 128 do ParametrosCalculo^.Bool_arr1[i1]:=false;
    1:for i1:=1 to 128 do ParametrosCalculo^.Bool_arr1[i1]:=true;
  end;
  BtnTapper.Enabled:=  (ModoTapper.ItemIndex=2);
end;

procedure TPrepararRemoverBlocos.BtnTapperClick(Sender: TObject);
begin
  ModoTapperIndividual.executar(ParametrosCalculo);
end;

end.
