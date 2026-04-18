unit Preparar_filtro_Digital;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids,structure, OleCtrls, CheckLst, ExtCtrls, RealEdit;

type
  TPrepararFiltroDigital = class(TForm)
    Label1: TLabel;
    NomeArquivoTempo: TEdit;
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label2: TLabel;
    NomeFiltro: TEdit;
    FiltrarTodos: TBitBtn;
    ManterTodos: TBitBtn;
    RangeCanais: TBitBtn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    BtnCriar: TBitBtn;
    GroupBox1: TGroupBox;
    NovoArquivo: TLabel;
    NomeArquivoSaida: TEdit;
    Label3: TLabel;
    Memo1: TMemo;
    Label5: TLabel;
    TotalCanais: TLabel;
    Label6: TLabel;
    CanaisSelecionados: TCheckListBox;
    Label4: TLabel;
    Tapper: TCheckBox;
    Ganho: TSEdit;
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure NomeFiltroDblClick(Sender: TObject);
    procedure CanaisSelecionadosClickCheck(Sender: TObject);
    procedure SelecionarTodosCanaisClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BtnCriarClick(Sender: TObject);
    procedure NomeArquivoSaidaKeyPress(Sender: TObject; var Key: Char);

  private
    opt0:integer;
    regh:ptr_file_head;

    procedure Preparar_Janela;
    procedure MontarListaCanais;
    function  ChecaArquivo(nm1:string):boolean;
    function  AbrirTemporal:boolean;
    procedure AbrirFiltro(getf:boolean; nm1:string);


  public
    ParametrosCalculo:ptr_param_calculo;

    function executar(opt1:integer; reg1:ptr_param_calculo):TModalResult;
  end;

var
  PrepararFiltroDigital: TPrepararFiltroDigital;

implementation

uses file_io, dialogos_uteis, Montar_filtro_Digital,rotinas_uteis;

{$R *.DFM}

const arr_in :array[1..3] of string[4] = ('.RSP','.RSP','.DES');
      arr_out:array[1..3] of string[4] = ('.RSP','.DES','.DRI');
      arr_fil:array[1..3] of string[4] = ('.FIL','.FIL','.EXP');

//******************************************************************************
//
procedure TPrepararFiltroDigital.MontarListaCanais;
var
  i1:integer;
  s1,s2,s3:string;

begin
  if opt0>1 then exit;

  CanaisSelecionados.Clear;

  str(regh^.nc:3,s1); TiraEspacos(s1);
  for i1:= 1 to regh^.nc do
  begin
    str(i1:3,s2); TiraEspacos(s2);
    s3:=regh^.desc_can[i1].mnemo+'          '; setlength(s3,10);
    s2:='('+s2+'.'+s1+') '+s3+'['+regh^.desc_can[i1].unid+'] - '+regh^.desc_can[i1].nome ;
    CanaisSelecionados.items.Add(s2);
    CanaisSelecionados.Checked[i1-1]:=true;
  end;
  CanaisSelecionados.Enabled:=true;

  str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;

//******************************************************************************
//
function TPrepararFiltroDigital.ChecaArquivo(nm1:string):boolean;
var  s1,nm2:string;
     h1:ptr_file_head;
     fl1:file;
     i1,tp1:integer;

begin
  ChecaArquivo:=false;
  ParametrosCalculo^.infile1:='';
  ParametrosCalculo^.outfile:='';

  new(h1);

  s1:=ExtractFileExt(nm1);
  if length(s1)=0 then nm1:=nm1+arr_in[opt0];

  nm2:= ChangeFileExt( ExtractFileName(nm1),'');
  if opt0=1 then nm2:=nm2+'F';

  if reset_file(fl1,nm1,true) then
  begin
    if ler_header(true,1,fl1,h1,nm1,tp1) then
    begin
      regh^:=h1^;
      for i1:=1 to 5 do Memo1.Lines[i1-1]:=regh^.descricao[i1];
      ParametrosCalculo^.infile1:=nm1;
      ParametrosCalculo^.outfile:=nm2;
      ChecaArquivo:=true;
    end;
    close_file(fl1);
  end;
  dispose(h1);
end;

//******************************************************************************
//
function TPrepararFiltroDigital.AbrirTemporal:boolean;
var s1:string;
begin
  AbrirTemporal:=false;
  if opt0=3 then
  begin
    OpenDialog1.Title:='Selecionar Arquivo Desejado';
    OpenDialog1.Filter:='Arquivo Desejado|*.DES';
  end
  else
  begin
    OpenDialog1.Title:='Selecionar Sinal Temporal a Filtrar';
    OpenDialog1.Filter:='Sinal Temporal|*.RSP';
  end;
  OpenDialog1.FileName:='';  // '*'+arr_fil[opt0];

  if OpenDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;

    if checaArquivo(s1) then MontarListaCanais;
    s1:=ParametrosCalculo^.infile1;  Limitar_Descricao(60,s1);   NomeArquivoTempo.Text:=s1;
    s1:=ParametrosCalculo^.OutFile;  Limitar_Descricao(60,s1);   NomeArquivoSaida.Text:=s1;
    AbrirTemporal:=true;
  end;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.NomeArquivoTempoDblClick(Sender: TObject);
begin
  AbrirTemporal;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.SpeedButton1Click(Sender: TObject);
begin
  AbrirTemporal;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.AbrirFiltro(getf:boolean; nm1:string);
var
  regf:ptr_file_head;
  ffil:file;
  nm0,s2:string;
  tp1,err1:integer;
  cont1,bool1:boolean;

begin
  if getf then
  begin
    if opt0=3 then
    begin
      OpenDialog1.Title:='Selecionar Função de Transferência Editada';
      OpenDialog1.Filter:='Funçaõ de Transferência Editada|*.EXP';
    end
    else
    begin
      OpenDialog1.Title:='Selecionar Filtro Digital';
      OpenDialog1.Filter:='Filtro Digital|*.FIL';
    end;
    OpenDialog1.FileName:='';  // '*'+arr_fil[opt0];
    bool1:= OpenDialog1.Execute;
    nm0:= OpenDialog1.FileName;
  end
  else
  begin
    nm0:=nm1;
    bool1:=true;
  end;

  if bool1 then
  begin
    new(regf);
    repeat
      cont1:=true;
      if reset_file(ffil,nm0,true) then
      begin
        bool1:= ler_header(true,1,ffil,regf,nm0,tp1);
        close_file(ffil);

        if bool1 then
        begin
          err1:=0;

          if (regf^.nc<>regh^.nc) then err1:=1
          else if (regf^.freq_Amo<>regh^.freq_amo) then err1:=2
          else if (regf^.dt<>regh^.dt) then err1:=3;

          if err1=0 then
          begin
            NomeFiltro.Text:=nm0;
            ParametrosCalculo^.infile2:=nm0;
          end
          else
          begin
            if opt0=3 then s2:='da Função de Transferência' else s2:='do Filtro';
            case err1 of
              1:s2:='Numero de Canais '+s2+' Incompativel com o do Arquivo.';
              2:s2:='Frequencia de amostragem '+s2+' incompativel com o arquivo.';
              3:s2:='Intervalo de amostragem '+s2+' incompativel com o do arquivo.';
            end;

            if opt0=3 then mensagem_erro(7000,s2,'Favor Verificar Parâmetros.')
            else
            begin
              if confirmar_acao(s2,'','Deseja criar novo filtro?') then
              begin
                PrepararFiltro.Executar(true,regh^.nc,regh^.freq_amo,nm0);
                nm0:=nm0+'.FIL';
                cont1:=false;
              end;
            end;
          end;
        end;
      end;
    until cont1;
    dispose(regf);
  end;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.NomeFiltroDblClick(Sender: TObject);
begin
  AbrirFiltro(true,'');
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.SpeedButton2Click(Sender: TObject);
begin
  AbrirFiltro(true,'');
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.Preparar_Janela;
var  s1:string;
     bool1:boolean;
begin
  BtnCriar.visible:=(opt0 in [1,2]);

  Label4.Visible:=(opt0=3);     Ganho.Visible:=(opt0=3);

  Label5.Visible:=(opt0=1);
  Label6.Visible:=(opt0=1);
  TotalCanais.Visible:=(opt0=1);

  CanaisSelecionados.Visible:=(opt0=1);
  FiltrarTodos.Visible:=(opt0=1);
  ManterTodos.Visible:=(opt0=1);
  RangeCanais.Visible:=(opt0=1);



  case opt0 of
    1:begin
        caption:='Filtrar Sinal Temporal';
        Label1.Caption:='Sinal Temporal a ser filtrado (*.rsp, *.dri,*.err , *.cor)';
        NovoArquivo.Caption:='Nome do novo arquivo a gerar :';
        Label2.Caption:='Nome do Arquivo do Filtro Digital (*.FIL):';

        GroupBox1.Height:=365;
        height:=505;
      end;
    2:begin
        caption:='Preparar Sinal Desejado';
        Label1.Caption:='Sinal Temporal a ser filtrado (*.RSP)';
        NovoArquivo.Caption:='Nome do arquivo desejado a gerar (*.DES)';
        Label2.Caption:='Nome do Arquivo do Filtro Digital (*.FIL):';

        GroupBox1.Height:=190;
        height:=330;
      end;
    3:begin
        caption:='Criar Sinal de Controle Inicial (Drive)';
        Label1.Caption:='Sinal Temporal Desejado (*.DES)';
        NovoArquivo.Caption:='Novo Drive Inicial a gerar (*.DRI)';
        Label2.Caption:='Nome da Função de Transferência Editada (*.EXP):';
        Ganho.Value:=ParametrosCalculo^.GanhoInicial;

        GroupBox1.Height:=190;
        height:=330;
      end;
  end;

  tapper.Checked:=true;
  NomeFiltro.Text:=ParametrosCalculo^.infile2;
  with ParametrosCalculo^ do
  begin
    tipo_calculo:=401;   { 1:PSD; 2; cross; 3: coerencia }
    Opendialog1.FilterIndex:=tipo_entrada;

    if opt0=3 then bool1:=AbrirTemporal else bool1:=true;

    if bool1 then
      if ChecaArquivo(infile1) then MontarListaCanais;

    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;
  end;
end;

//******************************************************************************
//
function TPrepararFiltroDigital.executar(opt1:integer; reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
    bool1:boolean;
begin
  new(regh);
  new(ParametrosCalculo);

  opt0:=opt1;

  ParametrosCalculo^:=reg1^;
  Label5.visible:=true;

  CanaisSelecionados.Enabled:=false;

  Preparar_Janela;

  ShowModal;

  m1 := ModalResult;
  if m1=MrOk then
  begin
    reg1^:=ParametrosCalculo^;
    for i1:=1 to 5 do reg1^.aux_descricao[i1]:=Memo1.Lines[i1-1];
    reg1^.tot_sel1:=0;

    for i1:=1 to regh^.nc do
    begin
      if opt0=1 then bool1:=CanaisSelecionados.Checked[i1-1] else bool1:=true;
      reg1^.RemoveValor[i1]:=bool1;
      if bool1 then inc(reg1^.tot_sel1);
    end;

    reg1^.TapperInicial:=tapper.Checked;
    reg1^.GanhoInicial:=ganho.value;

    reg1^.tipo_Calculo:=550;  //o processo é o mesmo
  end;
  Executar:=m1;
  dispose(ParametrosCalculo);

  dispose(regh);
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.SelecionarTodosCanaisClick(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).tag=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
     CanaisSelecionados.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.CanaisSelecionadosClickCheck(Sender: TObject);
var s1:string;
    i0,i1:integer;
begin
  i0:=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
    if CanaisSelecionados.Checked[i1-1] then inc(i0);
  str(i0:4,s1); TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.BtnOkClick(Sender: TObject);
var err1,i1,i2:integer;
    s1:string;

begin
  with ParametrosCalculo^ do
  begin
    err1:=0;
    if (Infile1='') then err1:=1
    else if (Infile2='') then err1:=2
    else if (Outfile='') then err1:=3;

    if err1>0 then
    begin
      case opt0 of
        1:begin
            case err1 of
              1:s1:='Definir o Nome do Sinal Temporal a Filtrar.';
              2:s1:='Definir o nome do Filtro a utilizar.';
              3:s1:='Definir o nome do arquivo Temporal a gerar.';
            end;
          end;
        2:begin
            case err1 of
              1:s1:='Definir o Nome do Sinal Temporal a Filtrar.';
              2:s1:='Definir o nome do Filtro a utilizar.';
              3:s1:='Definir o nome do arquivo Desejado a gerar.';
            end;
          end;
        3:begin
            case err1 of
              1:s1:='Definir o Nome do Arquivo Desejado a Utilizar.';
              2:s1:='Definir o nome da Função de transferência editada.';
              3:s1:='Definir o nome do arquivo Drive a gerar.';
            end;
          end;
      end;
      mensagem_erro(1600,s1,'');
      exit;
    end;

    s1:=ExtractFilePath(Infile1);
    OutFile:= s1 + ChangeFileExt( ExtractFileName(NomeArquivoSaida.Text),'');

//    OutFile:=NomeArquivoSaida.Text;
    case opt0 of
      1:OutFile:=OutFile+'.RSP';
      2:OutFile:=OutFile+'.DES';
      3:OutFile:=OutFile+'_00.DRI';
    end;

    s1:=ExtractFileExt(infile1);
    if length(s1)=0 then
    begin
      if opt0 in [1,2] then Infile1:=Infile1+'.RSP' else InFile1:=InFile1+'.DES';
    end;
    ModalResult:=MrOk;
  end;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.FormCreate(Sender: TObject);
begin
  top:=200;
  left:=300;
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.BtnCriarClick(Sender: TObject);
var s1:string;
begin
  s1:=ChangeFileExt(NomeArquivoTempo.Text,'');

  if PrepararFiltro.Executar((opt0<>2),regh^.nc,regh^.freq_amo,s1) then
    abrirFiltro(false,s1+'.FIL');
end;

//******************************************************************************
//
procedure TPrepararFiltroDigital.NomeArquivoSaidaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key='.' then key:=#0;
end;

end.
