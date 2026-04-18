unit Preparar_remover_Tempo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  Grids, StdCtrls, Buttons, ExtCtrls, OleCtrls, RealEdit;

type
  TPrepararRemoverTempo = class(TForm)
    Label1: TLabel;
    LabelArqEstat: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    OpenDialog1: TOpenDialog;
    NCanais: TLabel;
    Memo1: TMemo;
    Label3: TLabel;
    Label6: TLabel;
    FAmost: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DTotal: TLabel;
    Tabela1: TStringGrid;
    ModoTapper: TRadioGroup;
    BtnTapper: TBitBtn;
    PTTapper: TSEdit;
    procedure FormActivate(Sender: TObject);
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure OnSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);

    procedure AcertaValoresTabela;
    procedure MudarCelula(ACol,Arow:integer);
    procedure Tabela1ColumnMoved(Sender: TObject; FromIndex, ToIndex: Integer);
    procedure Tabela1RowMoved(Sender: TObject; FromIndex, ToIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure ModoTapperClick(Sender: TObject);
    procedure BtnTapperClick(Sender: TObject);
    procedure PTTapperValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);

  private
    AtuRow1,AtuCol1:integer;

  public
    { Public declarations }
    dt_inicial,dt_final:array[1..20] of single; { seto na rotina que esta chamando }
                                                { a consistencia e'checada la'tambem }
    dur_total:single;
    ParametrosCalculo:ptr_param_calculo;

    function MontarJanela:boolean;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararRemoverTempo: TPrepararRemoverTempo;

implementation

uses file_io, dialogos_uteis,math, Rotinas_Uteis, Sel_Range_blocos,
  Sel_Range_criterio, Modo_Tapper_Individual;

{$R *.DFM}


function TPrepararRemoverTempo.MontarJanela:boolean;
const l_arr1:array[0..2] of integer = (40,80,80);
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1:integer;
  cont1:boolean;
  s1:string;
  DTot:single;
begin
  with ParametrosCalculo^ do
  begin
    for i1:=1 to 128 do bool_arr1[i1]:=false;
    ModoTapper.ItemIndex:=0;
    BtnTapper.Enabled:= false;

    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        dur_total:=h1^.dt*h1^.np;

        fillchar(SelFrame,sizeof(SelFrame),0);

        tot_sel1:=h1^.nc;
        for i1:=1 to 5 do memo1.Lines[i1-1]:=h1^.descricao[i1];

{        for i1:=1 to 20 do
        begin
          dt_inicial[i1]:=0;
          dt_final[i1]:=0;
        end;
}
        str(h1^.nc:3,s1); NCanais.Caption:=s1;
        str(h1^.freq_amo:10:3,s1);  FAmost.Caption:=s1;
        DTot:= h1^.np/h1^.freq_amo;
        str(DTot:10:3,s1); DTotal.Caption:=s1;


        Tabela1.Cells[1,0]:='Instante Inicial';
        Tabela1.Cells[2,0]:='Instante Final';
        for i1:=1 to 20 do
        begin
          str(i1:2,s1);                      Tabela1.Cells[0,i1]:='Região '+s1;
          str(dt_inicial[i1]:12:3,s1);       Tabela1.Cells[1,i1]:=s1;
          str(dt_final[i1]:12:3,s1);         Tabela1.Cells[2,i1]:=s1;
        end;
      end;
      dispose(h1);
    end;
  end;
  Montarjanela:=cont1;

  AtuCol1:=1;
  AtuRow1:=1;
  Tabela1.row:=1;
  Tabela1.col:=1;

end;



function TPrepararRemoverTempo.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
    aux_ini,aux_fin:array[1..20] of single;
    t1:integer;
    ext1:string;
begin
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  MontarJanela;

  { devo criar o formulario depois }

  showmodal;

  m1 := ModalResult;
  if m1=MrOk then
  begin
    { checagem das regioes }

    AcertaValoresTabela;

    ext1:=ExtractFileExt(NomeArquivoSaida.Text);
    if length(ext1)=0 then ext1:='.RSP';
    ParametrosCalculo^.outfile:=ChangeFileExt(NomeArquivoSaida.Text,'')+ext1;
//    outfile:=NomeArquivoSaida.Text;

    for i1:=1 to 19 do
      if dt_final[i1]=0 then break
      else
      begin
        if dt_final[i1]>dt_inicial[i1+1] then dt_inicial[i1+1]:=dt_final[i1];
      end;

    t1:=0;
    for i1:=1 to 20 do
      if (dt_inicial[i1]<dt_final[i1]) and (dt_final[i1]>0) then
      begin
         inc(t1);
         aux_ini[t1]:=dt_inicial[i1];
         aux_fin[t1]:=dt_final[i1];
      end;

    if t1=0 then
    begin
      mensagem_erro(771,'Nenhuma Regiao Selecionada Valida!','');
      m1:=mrCancel;
    end
    else
    begin
      for i1:=1 to t1 do
      begin
        ParametrosCalculo^.sel_inicial[i1]:=aux_ini[i1];
        ParametrosCalculo^.sel_final1[i1]:=aux_fin[i1];
      end;

      for i1:=t1+1 to 20 do
      begin
        ParametrosCalculo^.sel_inicial[i1]:=0;
        ParametrosCalculo^.sel_final1[i1]:=0;
      end;

      for i1:=1 to 5 do ParametrosCalculo^.aux_descricao[i1] := memo1.Lines[i1-1];
      ParametrosCalculo^.PontosTapper:=PtTapper.value;

      reg1^:=ParametrosCalculo^;
    end;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }
end;


procedure TPrepararRemoverTempo.FormActivate(Sender: TObject);
var  ext1:string;
     i1,i2:integer;

begin
  with ParametrosCalculo^ do
  begin
    ext1:=ExtractFileExt(infile1);
    if length(ext1)=0 then ext1:=ext1+'.RSP';
    outfile:=ChangeFileExt(infile1,'')+'a'+ext1;

    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;
    tabela1.SetFocus;
  end;
end;

procedure TPrepararRemoverTempo.NomeArquivoTempoDblClick(Sender: TObject);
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

procedure TPrepararRemoverTempo.NomeArquivoSaidaDblClick(Sender: TObject);
begin
  { devo pegar a mesma extensao da entrada }

  OpenDialog1.FileName:='*.RSP';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];

end;


procedure TPrepararRemoverTempo.BitBtn1Click(Sender: TObject);
begin
  ModalResult:=mrOk;
end;

procedure TPrepararRemoverTempo.PTTapperValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  ParametrosCalculo^.PontosTapper:=Value;
end;

procedure TPrepararRemoverTempo.Tabela1KeyPress(Sender: TObject;
  var Key: Char);
var bool1:boolean;
begin
  with ParametrosCalculo^ do
  begin
    bool1:=true;
    case AtuCol1 of
      1,2:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(Tabela1.cells[2,atuRow1])>13 then key:=#0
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


procedure TPrepararRemoverTempo.AcertaValoresTabela;
var s1:string;
    r1:single;
begin
  s1:=Tabela1.Cells[AtuCol1,AtuRow1];
  with ParametrosCalculo^ do
  begin
    if Converte_string_real(s1,r1) then
    begin
      if AtuCol1=1 then
      begin
        if AtuRow1>1 then
          if r1<dt_Final[AtuRow1-1] then
          begin
            r1:=dt_Final[AtuRow1-1];
            beep;
          end;

        dt_Inicial[AtuRow1]:=r1;
      end
      else
      begin
        if r1<dt_Inicial[AtuRow1] then
        begin
          r1:=dt_Inicial[AtuRow1];
          beep;
        end;
        dt_Final[AtuRow1]:=r1;
      end;

      str(r1:12:3,s1);     Tabela1.Cells[AtuCol1,AtuRow1]:=s1;
    end
    else
    begin
      if AtuCol1=1 then str(dt_Inicial[AtuRow1]:12:3,s1)
      else str(dt_Final[AtuRow1]:12:3,s1);
      Tabela1.Cells[AtuCol1,AtuRow1]:=s1;
      beep;
    end;
  end;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.MudarCelula(ACol,Arow:integer);
begin
  if (AtuCol1<>Acol) or (AtuRow1<>Arow) then AcertaValoresTabela;
  AtuCol1:=Acol;
  AtuRow1:=ARow;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.OnSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  MudarCelula(ACol,Arow);
end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.Tabela1ColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  MudarCelula(FromIndex,AtuRow1);

end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.Tabela1RowMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  MudarCelula(AtuCol1,FromIndex);

end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.FormCreate(Sender: TObject);
begin
  top:=50;
  left:=50;
end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.ModoTapperClick(Sender: TObject);
var i1:integer;
begin
  case ModoTapper.ItemIndex of
    0:for i1:=1 to 128 do ParametrosCalculo^.Bool_arr1[i1]:=false;
    1:for i1:=1 to 128 do ParametrosCalculo^.Bool_arr1[i1]:=true;
  end;
  BtnTapper.Enabled:=  (ModoTapper.ItemIndex=2);
end;

//**************************************************************************************************
//
procedure TPrepararRemoverTempo.BtnTapperClick(Sender: TObject);
begin
  ModoTapperIndividual.executar(ParametrosCalculo);
end;

end.
