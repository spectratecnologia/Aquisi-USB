unit Montar_filtro_Digital;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, CWUIControlsLib_TLB, StdCtrls, Grids, Buttons,structure;

type
  TPrepararFiltro = class(TForm)
    Label1: TLabel;
    Label3: TLabel;
    NomeFiltro: TEdit;
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
    StringGrid1: TStringGrid;
    Memo1: TMemo;
    OpenDialog1: TOpenDialog;
    Label2: TLabel;
    Label4: TLabel;
    TotalCanais: TCWNumEdit;
    FreqMax: TCWNumEdit;
    GroupBox1: TGroupBox;
    StringGrid2: TStringGrid;
    Label5: TLabel;
    NCanal: TLabel;
    BitBtn1: TBitBtn;
    SpeedButton1: TSpeedButton;
    procedure NomeFiltroChange(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure TotalCanaisValueChanged(Sender: TObject; var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1RowMoved(Sender: TObject; FromIndex, ToIndex: Integer);
    procedure BitBtn1Click(Sender: TObject);
    procedure StringGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid2SelectCell(Sender: TObject; ACol, ARow: Integer;var CanSelect: Boolean);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;var CanSelect: Boolean);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FreqMaxValueChanged(Sender: TObject; var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure StringGrid2Moved(Sender: TObject; FromIndex,ToIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure StringGrid2Exit(Sender: TObject);
  private
    { Private declarations }

    AtuRow1,AtuRow2,AtuCol2:integer;
    regf:ptr_filter_reg;
//    FileName:string;

    procedure AlterarTabelaBandas;
    procedure AtualizarJanela;
    procedure AcertaValoresTabela2;
    procedure AbrirArquivo;

  public
    { Public declarations }

    function Executar(bool1:boolean; nchn:integer; freq_am1:single; var fnm1:string):boolean;

  end;

var
  PrepararFiltro: TPrepararFiltro;

implementation

uses file_io, dialogos_uteis, filtro_digital, Rotinas_Uteis,mathematic_FFT;

{$R *.DFM}

procedure TPrepararFiltro.AlterarTabelaBandas;
var i1:integer;
   s1:string;
begin

  str(AtuRow1:3,s1);  NCanal.Caption:=s1;

  for i1:=1 to 8 do
  begin
    if i1<=regf^.fband[AtuRow1] then
    begin
      str(i1:1,s1);                                    StringGrid2.Cells[0,i1]:=s1;
      str(regf^.filterband[AtuRow1,i1,1]:10:3,s1);     StringGrid2.Cells[1,i1]:=s1;
      str(regf^.filterband[AtuRow1,i1,2]:10:3,s1);     StringGrid2.Cells[2,i1]:=s1;
      str(regf^.filterband[AtuRow1,i1,3]:10:3,s1);     StringGrid2.Cells[3,i1]:=s1;
    end
    else
    begin
      StringGrid2.Cells[0,i1]:='';
      StringGrid2.Cells[1,i1]:='';
      StringGrid2.Cells[2,i1]:='';
      StringGrid2.Cells[3,i1]:='';
    end;
  end;
end;


procedure TPrepararFiltro.AtualizarJanela;
var i1:integer;
    s1:string;
begin
  if regf^.nchn=0 then regf^.nchn:=1;
  TotalCanais.Value:=regf^.nchn;
  FreqMax.Value:=regf^.Freq_amost;
  for i1:=1 to 5 do Memo1.Lines[i1-1]:=regf^.desc1[i1];

  for i1:=1 to 128 do
  begin
    if i1<=regf^.nchn then
    begin
      str(i1:3,s1);                  StringGrid1.Cells[0,i1]:=s1;
      str(regf^.fband[i1]:1,s1);     StringGrid1.Cells[1,i1]:=s1;
    end
    else
    begin
      StringGrid1.Cells[0,i1]:='';
      StringGrid1.Cells[1,i1]:='';
    end;
  end;


  AtuRow1:=1;
  AtuRow2:=1; AtuCol2:=1;

  AlterarTabelaBandas;

end;


function TPrepararFiltro.Executar(bool1:boolean; nchn:integer; freq_am1:single; var fnm1:string):boolean;
var ffil:file;
    i1:integer;
    sv1:single;
begin
  executar:=false;
  new(regf);

  if not bool1 then
  begin
//    fnm1:='';
    i1:=100;
    if reset_file(ffil,'DEFAULT.FLT',false) then
    begin
      blockread(ffil,regf^,sizeof(regf^));
      i1:=ioresult;
      close_File(ffil);
    end;
    if i1<>0 then inicializar_reg_filtro(regf);
  end
  else
  begin
    sv1:=conf_system^.freq_amost;
    conf_system^.freq_amost:=freq_am1;
    inicializar_reg_filtro(regf);
    regf^.nchn:=nchn;
    conf_system^.freq_amost:=sv1;
  end;
  NomeFiltro.Text:=fnm1;

  AtualizarJanela;

  showmodal;

  if ModalResult=MrOk then
  begin
    if rewrite_file(ffil,'DEFAULT.FLT',false) then
    begin
      blockwrite(ffil,regf^,sizeof(regf^));
      i1:=ioresult;
      close_File(ffil);
      if i1<>0 then erase_file('DEFAULT.FLT');
    end;

    fnm1:= NomeFiltro.text;
    executar:=true;
  end;

  dispose(regf);
end;

procedure TPrepararFiltro.AbrirArquivo;
var
  fname:string;
  fl1:file;
  ior,i1,i2:integer;
  regf1:ptr_filter_reg;

begin
  OpenDialog1.FileName:='*.FIL';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then
  begin
    fname:=ChangeFileExt(OpenDialog1.FileName,'');
    if reset_file(fl1,fname+'.FLT',true) then
    begin
      new(regf1);
      blockread(fl1,regf1^,sizeof(regf1^));
      ior:=ioresult;
      if (ior<>0)then mensagem_erro(610,'Erro lendo Arquivo do Filtro.','')
      else
      begin
        if (regf1^.descri<>'FILTRO')then mensagem_erro(610,'Tipo de Arquivo Invalido.','')
        else
        begin
          NomeFiltro.Text :=FName;
          regf^:=regf1^;
          AtualizarJanela;
        end;
      end;
      dispose(regf1);
      close_file(fl1);
    end;
  end;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];

end;


procedure TPrepararFiltro.NomeFiltroChange(Sender: TObject);
begin
  AbrirArquivo;
end;


procedure TPrepararFiltro.SpeedButton1Click(Sender: TObject);
begin
  AbrirArquivo;
end;


procedure TPrepararFiltro.TotalCanaisValueChanged(Sender: TObject;
  var Value, PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  regf^.nchn:=TotalCanais.Value;
  AtualizarJanela;
end;

procedure TPrepararFiltro.StringGrid1KeyPress(Sender: TObject;var Key: Char);
var  bool1:boolean;
     s1:string;
     i1:integer;
begin
  if ord(key)>31 then
  begin
    bool1:=false;
    if (key in ['1'..'8']) then {and (length(StringGrid1.cells[1,atuRow1])<1) then}
    begin
      StringGrid1.cells[1,atuRow1]:='';
      if AtuRow1>regf^.nchn then bool1:=true
      else
      begin
        s1:=key;
        setlength(s1,1);
        if Converte_string_inteiro(s1,i1) then
        begin
          regf^.fband[AtuRow1]:=i1;
          AlterarTabelaBandas;
        end
        else bool1:=true;
      end;
    end
    else bool1:=true;

    if bool1 then
    begin
      key:=#0;
      beep;
    end;
  end;
end;

procedure TPrepararFiltro.StringGrid1RowMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  AtuRow1:=ToIndex;
  AlterarTabelaBandas;
end;

procedure TPrepararFiltro.StringGrid1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  AtuRow1:=ARow;
  AlterarTabelaBandas;
end;

procedure TPrepararFiltro.BitBtn1Click(Sender: TObject);
var i0:integer;
    s1:string;

begin
  AcertaValoresTabela2;

  for i0:=1 to 128 do
  begin
    regf^.fband[i0]:=regf^.fband[AtuRow1];
    regf^.filterband[i0]:=regf^.filterband[AtuRow1];


    if i0<=regf^.nchn then
    begin
      str(i0:3,s1);                  StringGrid1.Cells[0,i0]:=s1;
      str(regf^.fband[i0]:1,s1);     StringGrid1.Cells[1,i0]:=s1;
    end
    else
    begin
      StringGrid1.Cells[0,i0]:='';
      StringGrid1.Cells[1,i0]:='';
    end;
  end;
  AlterarTabelaBandas;
end;


procedure TPrepararFiltro.StringGrid2KeyPress(Sender: TObject;var Key: Char);
var bool1:boolean;
begin
  if key=CR_KEY then AcertaValoresTabela2
  else
  begin
    bool1:=true;
    case AtuCol2 of
      1:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(StringGrid2.cells[1,atuRow1])>12 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0
            else bool1:=false;
        end;
      2:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(StringGrid2.cells[2,atuRow1])>12 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0
            else bool1:=false;
        end;
      3:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(StringGrid2.cells[2,atuRow1])>12 then key:=#0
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



procedure TPrepararFiltro.AcertaValoresTabela2;
var r1:single;
    s1:string;
begin
  s1:=StringGrid2.Cells[AtuCol2,AtuRow2];
  if Converte_string_real(s1,r1) then     { minimo }
  begin
    if r1<0 then r1:=0
    else if r1> (FreqMax.Value/2) then
    begin
      beep;
      r1:=FreqMax.Value/2;
    end;

    regf^.filterband[AtuRow1,AtuRow2,AtuCol2]:=r1;

    str(r1:10:3,s1);
    StringGrid2.Cells[AtuCol2,AtuRow2]:=s1;
  end;
end;





procedure TPrepararFiltro.StringGrid2SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin

  if (AtuCol2<>Acol) or (AtuRow2<>Arow) then acertavaloresTabela2;

  AtuCol2:=Acol;
  AtuRow2:=ARow;

end;

procedure TPrepararFiltro.BtnOkClick(Sender: TObject);
label 10;
var ffil:file;
    rfil:ptr_file_head;
    nbands,npoints,log2_lines,log2_lines2:integer;
    deltf:single;
    f_ok:boolean;
    xarr,yarr,sintable,sintable2 : p_arr8196;
    regx:p_Spectrum;

    i1,i2,i3,bini,bfin:integer;
    auxr:single;
    s1,outf,fname:string;

begin
  AcertaValoresTabela2;
  s1:=NomeFiltro.text;
  if (length(s1)=0) then
  begin
    mensagem_erro(1200,'Nome de Arquivo Invalido!','');
    exit;
  end;

  { }

  outf:=ChangeFileExt(NomeFiltro.text,'');

  NomeFiltro.text:=outf;
  fname:=outf+'.FLT';
  outf:=outf+'.FIL';

  if not rewrite_file(ffil,outf,true) then exit;


  new(xarr);
  new(yarr);
  new(rfil);
  new(regx);
  new(sintable);
  new(sintable2);
  inicializar_header_file(2,rfil);

  nbands:=512;           // por enquanto
  npoints := 2*nbands;
  deltf:= freqMax.value/npoints;

  rfil^.freq_amo := FreqMax.Value;
  rfil^.nc:=TotalCanais.Value;
  rfil^.np:=2*nbands;
  rfil^.df:=deltf/2;
  rfil^.dt:=1/rfil^.freq_amo;
  rfil^.tipo_arqu:=10;

  f_ok:=false;
  if not escrever_header  (ffil,rfil,outf,true) then goto 10;

  fft_prep(sintable,log2_lines,npoints);
  fft_prep(sintable2,log2_lines2,2*npoints);

  f_ok:=true;

  for i1:=1 to rfil.nc do
  begin
    fillchar(xarr^,sizeof(xarr^),0);
    fillchar(yarr^,sizeof(yarr^),0);

    for i2 := 0 to nbands do xarr^[i2] := 1;       { initialize to all-pass digital filter }

    for i2 := 1 to regf^.fband[i1] do                { i2 loop over regions to zero }
    begin
      bini:=trunc(regf^.filterband[i1,i2,1]/deltf);
      if (bini=0) then dec(bini);
      bfin:=trunc(regf^.filterband[i1,i2,2]/deltf);
      if bini>nbands then bini:=nbands;
      if bfin>nbands then bfin:=nbands;

      for i3 := bini+1 to bfin do xarr^[i3]:=regf^.filterband[i1,i2,3];
    end;   // i2 loop over regions to zero

    i3:=0;
    for i2 := 0 to nbands do
    begin
      if (abs(xarr^[i2]) < ABS_ZERO) then xarr^[i2] := ABS_ZERO;
      if (abs(yarr^[i2]) < ABS_ZERO) then yarr^[i2] := 0;

      if (abs(xarr^[i2]-ABS_ZERO)>1e-3) then i3:=1;
    end;

    if (i3=0) then
    begin
      str(i1:3,s1);     TiraEspacos(s1);
      mensagem_erro(1210,'Todas as bandas do Canal '+s1+' estão zeradas!','Impossível preparar o filtro. Favor Verificar!');
      f_ok:=false;
      goto 10;
    end;

    ifrf_hann( xarr, yarr, nbands);                              //* Hann in frequency domain, in place.
    FFT_new(xarr,yarr,sintable,log2_lines,npoints,1);            // IFRF Expand

    for i3:=0 to nbands-1 do xarr^[i3] := xarr^[i3]/npoints;     //  expand impulse response; nbands := npoints/2
    for i3 := nbands to 2*nbands-1 do xarr^[npoints+i3] := xarr^[i3]/npoints;
    for i3:=nbands to 3*nbands-1 do xarr^[i3] := 0;

    FFT_new(xarr,yarr,sintable2,log2_lines2,2*npoints,0);        // FRF

    for i2:=0 to npoints do     // colocar xarr e yarr em regx
    begin
      regx^[i2].a := xarr^[i2];
      regx^[i2].b := yarr^[i2];
    end;

    if not escrever_dados_frequencia (i1,rfil,regx,outf,true,ffil) then
    begin
      f_ok:=false;
      break;
    end;
  end;

10:

  close_file(ffil);
  if not f_ok then erase_file(Outf)
  else
  begin
    if rewrite_file(ffil,fname,false) then
    begin
      blockwrite(ffil,regf^,sizeof(regf^));
      i1:=ioresult;
      close_File(ffil);
      if i1<>0 then erase_file(fname);
    end;
    ModalResult:=mrOk;
  end;

  dispose(rfil);
  dispose(xarr);
  dispose(yarr);
  dispose(regx);
  dispose(sintable);
  dispose(sintable2);
end;





procedure TPrepararFiltro.FreqMaxValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);

var i1,i2:integer;
begin
  for i1:=1 to regf^.nchn do
  begin
    for i2:=1 to regf^.fband[i1] do
    begin
      if regf^.filterband[i1,i2,1]>Value then regf^.filterband[i1,i2,1]:=Value;
      if regf^.filterband[i1,i2,2]>Value then regf^.filterband[i1,i2,2]:=Value;
    end;
  end;
end;

procedure TPrepararFiltro.StringGrid2Moved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  acertavaloresTabela2;
end;

procedure TPrepararFiltro.FormCreate(Sender: TObject);
begin
  left:=100;
  top:=100;

  StringGrid1.Cells[0,0]:='Canal';
  StringGrid1.Cells[1,0]:='Total de Bandas';

  StringGrid2.Cells[0,0]:='Banda';
  StringGrid2.Cells[1,0]:='Freq.Inicial';
  StringGrid2.Cells[2,0]:='Freq.Final';
  StringGrid2.Cells[3,0]:='Peso';

end;

procedure TPrepararFiltro.StringGrid2Exit(Sender: TObject);
begin
  acertavaloresTabela2;
end;

end.
