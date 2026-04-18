unit RPC_Eliminar_Bandas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, OleCtrls, Grids, Buttons,Structure;

type
  TRPCEliminarBandas = class(TForm)
    Label1: TLabel;
    Label3: TLabel;
    NomeEXP: TEdit;
    StringGrid1: TStringGrid;
    Memo1: TMemo;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    NCanal: TLabel;
    StringGrid2: TStringGrid;
    OpenDialog1: TOpenDialog;
    Label6: TLabel;
    NomeFRF: TEdit;
    Label2: TLabel;
    TotalCanais: TLabel;
    Label4: TLabel;
    FreqMax: TLabel;
    SpeedButton1: TSpeedButton;
    Label7: TLabel;
    Label8: TLabel;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1RowMoved(Sender: TObject; FromIndex, ToIndex: Integer);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure StringGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid2SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure StringGrid2Exit(Sender: TObject);
    procedure NomeFRFDblClick(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure NomeEXPKeyPress(Sender: TObject; var Key: Char);
  private
    AtuRow1,AtuRow2,AtuCol2:integer;
    regf:ptr_filter_reg;
    FRFName:string;


    function  AbrirFRF:boolean;
    procedure Atualizar_Janela;
    Procedure Alterar_Tabela_Bandas;
    procedure AcertaValoresTabela2;


  public
    { Public declarations }
    function Executar:boolean;
  end;

var
  RPCEliminarBandas: TRPCEliminarBandas;

implementation

uses file_io, filtro_digital, Rotinas_Uteis, dialogos_uteis, RPC_Calculo;

{$R *.DFM}

//******************************************************************************
procedure TRPCEliminarBandas.FormCreate(Sender: TObject);
begin
  left:=300;
  top:=100;

  StringGrid1.Cells[0,0]:='Canal';
  StringGrid1.Cells[1,0]:='Total de Bandas';

  StringGrid2.Cells[0,0]:='Banda';
  StringGrid2.Cells[1,0]:='Freq.Inicial';
  StringGrid2.Cells[2,0]:='Freq.Final';

end;

//******************************************************************************
procedure TRPCEliminarBandas.Alterar_Tabela_Bandas;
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

//******************************************************************************
procedure TRPCEliminarBandas.Atualizar_Janela;
var i1:integer;
    s1:string;
begin
//  regf^.nchn:=conf_system^.nc_ad;
  if regf^.nchn=0 then regf^.nchn:=1;
  str(regf^.nchn:2,s1);  TotalCanais.Caption:=s1;

  str(regf^.Freq_amost:10:3,s1);   FreqMax.caption:=s1;
  Memo1.clear;
  for i1:=1 to 5 do Memo1.Lines[i1-1]:=regf^.desc1[i1];

  for i1:=1 to 16 do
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

  Alterar_Tabela_Bandas;
end;

//******************************************************************************
function TRPCEliminarBandas.AbrirFRF:boolean;
var s1,s2:string;
    i1,i2,tp1:integer;
    fl1:file;
    regh:ptr_file_head;
    cont1:boolean;
begin
  AbrirFRF:=false;
  OpenDialog1.filename:='*.FRF';
  if OpenDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;

    new(regh);
    cont1:=reset_file(fl1,s1,true);
    if cont1 then
    begin
      cont1:=ler_header(true,1,fl1,regh,s1,tp1);
      close_file(fl1);
    end;
    if cont1 then
    begin
      with regf^ do
      begin
        nchn:=regh^.nc;
        Freq_amost:=regh^.freq_amo;

        for i1:=1 to nchn do
        begin
          for i2:=1 to 8 do
          begin
            if i2<=fband[i1] then
            begin
              if (filterband[i1,i2,2]>Freq_amost/2)        then filterband[i1,i2,2]:=Freq_amost/2;
              if (filterband[i1,i2,1]>filterband[i1,i2,2]) then filterband[i1,i2,1]:=0;
            end
            else
            begin
              filterband[i1,i2,1]:=0;
              filterband[i1,i2,2]:=Freq_amost/2;
              filterband[i1,i2,3]:=0;
            end;
          end;
        end;
      end;

      FRFName:=s1;
      s2:=extractFileName(s1);
      s2:=ChangeFileExt(s2,'');
      NomeEXP.text:=s2;

      Limitar_Descricao(50,s1);
      NomeFRF.text:=s1;
      AbrirFRF:=true;
    end;
    dispose(regh);
  end;
end;

//******************************************************************************
function TRPCEliminarBandas.Executar:boolean;
var ffil:file;
    i1:integer;
    sv1:single;
begin
  executar:=false;
  new(regf);

  i1:=100;
  if reset_file(ffil,'DEFAULT.FLT',false) then
  begin
    blockread(ffil,regf^,sizeof(regf^));
    i1:=ioresult;
    close_File(ffil);
  end;
  if i1<>0 then inicializar_reg_filtro(regf);

  if AbrirFRF then
  begin

    Atualizar_Janela;

    ShowModal;

    if ModalResult=MrOk then
    begin
      if rewrite_file(ffil,'DEFAULT.FLT',false) then
      begin
        blockwrite(ffil,regf^,sizeof(regf^));
        i1:=ioresult;
        close_File(ffil);
        if i1<>0 then erase_file('DEFAULT.FLT');
      end;
      executar:=true;
    end;
  end;
  dispose(regf);
end;

//******************************************************************************
procedure TRPCEliminarBandas.StringGrid1KeyPress(Sender: TObject;
  var Key: Char);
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
          Alterar_Tabela_Bandas;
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

//******************************************************************************
procedure TRPCEliminarBandas.StringGrid1RowMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  AtuRow1:=ToIndex;
  Alterar_Tabela_Bandas;
end;

//******************************************************************************
procedure TRPCEliminarBandas.StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin

  if ARow>regf^.nchn then StringGrid1.Options:=StringGrid1.Options-[goediting]
  else StringGrid1.Options:=StringGrid1.Options+[goediting];

  AtuRow1:=ARow;
  Alterar_Tabela_Bandas;
end;

//******************************************************************************
procedure TRPCEliminarBandas.BitBtn1Click(Sender: TObject);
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
  Alterar_Tabela_Bandas;

end;


//******************************************************************************
procedure TRPCEliminarBandas.StringGrid2KeyPress(Sender: TObject;
  var Key: Char);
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

//******************************************************************************
procedure TRPCEliminarBandas.AcertaValoresTabela2;
var r1:single;
    s1:string;
begin
  s1:=StringGrid2.Cells[AtuCol2,AtuRow2];
  if Converte_string_real(s1,r1) then     { minimo }
  begin
    if r1<0 then r1:=0
    else if r1> ( regf^.Freq_amost/2) then
    begin
      beep;
      r1:= regf^.Freq_amost/2;
    end;

    regf^.filterband[AtuRow1,AtuRow2,AtuCol2]:=r1;

    str(r1:10:3,s1);
    StringGrid2.Cells[AtuCol2,AtuRow2]:=s1;
  end;
end;

//******************************************************************************
procedure TRPCEliminarBandas.StringGrid2SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin

  if (AtuCol2<>Acol) or (AtuRow2<>Arow) then acertavaloresTabela2;

  if ARow>regf^.fband[AtuRow1] then StringGrid2.Options:=StringGrid2.Options-[goediting]
  else StringGrid2.Options:=StringGrid2.Options+[goediting];


  AtuCol2:=Acol;
  AtuRow2:=ARow;

end;

//******************************************************************************
procedure TRPCEliminarBandas.StringGrid2Exit(Sender: TObject);
begin
  acertavaloresTabela2;
end;

//******************************************************************************
procedure TRPCEliminarBandas.NomeFRFDblClick(Sender: TObject);
begin
  AbrirFRF;
end;

//******************************************************************************
procedure TRPCEliminarBandas.BtnOkClick(Sender: TObject);
var nm1,nm2,s1:string;
    reg1:ptr_zero_arr;
    i1,i2,i3:integer;

begin

// preparar, inverter e expandir


  nm1:=FRFName;
  nm2:=ExtractFilePath(FrfName)+extractFileName(NomeExp.Text);

  if RpcCalculo.Calcular_ITransfer(nm1,nm2,false) then
  begin
    new(reg1);
    inicializa_zero_reg(reg1);
    for i1:=1 to regf^.nchn do
    begin
      reg1^[i1].zband:= regf^.fband[i1];
      for i2:= 1 to regf^.fband[i1] do
        for i3:=1 to 3 do
           reg1^[i1].zeroband[i2,i3]:=regf^.filterband[i1,i2,i3];
    end;

    if RpcCalculo.Calcular_zero_clip(nm2,nm2,reg1) then
    begin
      LastFileName[4]:=ChangeFileExt(nm2,'.EXP');  // EXP
      LastFileName[3]:=FRFName;  // FRF
      ModalResult:=MrOk;
    end;
    dispose(reg1);
  end;
end;

//******************************************************************************
procedure TRPCEliminarBandas.NomeEXPKeyPress(Sender: TObject; var Key: Char);
begin
  if key='.' then key:=#0;
end;

end.


