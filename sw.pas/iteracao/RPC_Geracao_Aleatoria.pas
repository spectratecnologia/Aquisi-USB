unit RPC_Geracao_Aleatoria;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, OleCtrls, CWUIControlsLib_TLB,Structure, RealEdit, FileCtrl;

type
  TRPCGeracaoAleatoria = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    NCanais: TLabel;
    NomeArquivo: TEdit;
    BtnOk: TBitBtn;
    BtnCancel: TBitBtn;
    OpenDialog1: TOpenDialog;
    Memo1: TMemo;
    SalvarParametros: TBitBtn;
    LerParametros: TBitBtn;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    TipoEspectro: TRadioGroup;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    LbPtFrame: TLabel;
    LbFreq: TLabel;
    LbDuracao: TLabel;
    SaveDialog1: TSaveDialog;
    NumFrames: TSEdit;
    NumRepete: TSEdit;
    DriveComboBox1: TDriveComboBox;
    DirListBox: TDirectoryListBox;
    procedure LerParametrosClick(Sender: TObject);
    procedure SalvarParametrosClick(Sender: TObject);
    procedure NomeArquivoKeyPress(Sender: TObject; var Key: Char);
    procedure BtnOkClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure NumFramesValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure NumRepeteValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure DriveComboBox1Change(Sender: TObject);
  private
    reg_cnf:Ptr_parametrosGeracao;

    procedure atualiza_param;
    procedure preparar_janela;
    function Ler_arquivo_reg(fname:string; var reg1:ParametrosGeracao; echo:boolean):boolean;
    function Gravar_arquivo_reg(fname:string; var reg1:ParametrosGeracao; echo:boolean):boolean;

  public

    procedure Executar;
  end;

var
  RPCGeracaoAleatoria: TRPCGeracaoAleatoria;

implementation

uses RPC_Calculo, Definir_espectro, file_io,
  dialogos_uteis;

{$R *.DFM}


//******************************************************************************
//
procedure TRPCGeracaoAleatoria.atualiza_param;
var s1:string;
    r1:single;
begin
  with reg_cnf^ do
  begin
    pt_Frame:=conf_system^.npt_frame;     str(pt_calc_freq[pt_frame]:5,s1);      LbPtFrame.Caption:=s1;
    r1:=nframes*(nrepet+1)*pt_calc_freq[pt_frame]/freq_amost;  str(r1:10:3,s1);  LbDuracao.Caption:=s1;
  end;
end;

//******************************************************************************
//
procedure TRPCGeracaoAleatoria.preparar_janela;
var s1:string;
    i1,ior:integer;
begin
  with reg_cnf^ do
  begin
    NomeArquivo.text:=fname;
    nchn:=conf_system^.nc_da;             str(nchn:2,s1);                     NCanais.Caption:=s1;
    freq_amost:=conf_system^.freq_amost;  str(freq_amost:10:3,s1);           LbFreq.Caption:=s1;

    Atualiza_Param;

    NumFrames.Value:=nFrames;
    NumRepete.Value:=nrepet;
    Memo1.Clear;                          for i1:=1 to 5 do Memo1.Lines.Add(descricao[i1]);
    TipoEspectro.ItemIndex:=TpGeracao;
  end;

    // acerto os parametros atuais

  for i1:=1 to reg_cnf^.nchn do
  begin
    with reg_cnf^.pgeracao[i1] do
    begin
      Nome:=conf_system^.canais_da[i1].Nome;
      unid:=conf_system^.canais_da[i1].unid;       { Unidade de engenharia do canal }
      mnemo:=conf_system^.canais_da[i1].mnemo;     { Mnemonico do Canal }
      escala_v00:=0;     { Valor de Engenharia para 0 Volts }
      escala_v10:=conf_system^.canais_da[i1].escala_v10;     { Fundo de escala do canal para 10 Volts desejado }
    end;
  end;
end;

//******************************************************************************
//
function TRPCGeracaoAleatoria.Ler_arquivo_reg(fname: string; var reg1:ParametrosGeracao; echo: boolean): boolean;
var ior:integer;
    fl1:file;
begin
  ior:=100;
  if reset_file(fl1,fname,echo) then
  begin
    blockread(fl1,reg1,sizeof(reg1));
    ior:=ioresult;
    close_file(fl1);
  end;
  Ler_arquivo_reg:= ior=0;
end;

//******************************************************************************
//
function TRPCGeracaoAleatoria.Gravar_arquivo_reg(fname: string; var reg1:ParametrosGeracao; echo: boolean): boolean;
var ior:integer;
    fl1:file;
begin
  if rewrite_file(fl1,fname,echo) then
  begin
    blockwrite(fl1,reg1,sizeof(reg1));
    ior:=ioresult;
    close_file(fl1);
  end;
  Gravar_arquivo_reg:= ior=0;
end;

//******************************************************************************
//
procedure TRPCGeracaoAleatoria.Executar;
var
  s1:string;
  i1:integer;
  bool1:boolean;

begin
  if conf_system^.nc_da=0 then
  begin
    mensagem_erro(5000,'Nenhum Canal de Geração (D/A) está habilitado.','Reconfigure os Canais D/A.');
    exit;
  end;

  new(reg_cnf);
  s1:=dir_instalacao+'Aleatorio.ALE';
  if not Ler_Arquivo_Reg(s1,reg_cnf^,false) then InicializaParametrosGeracao(reg_cnf);

  Preparar_Janela;

  ShowModal;

  if ModalResult=MrOk then
  begin
    RPCCalculo.Calcular_geracao_aleatoria(reg_cnf);
    LastFileName[2]:=reg_cnf^.fname;
  end;
  Gravar_arquivo_reg(s1,reg_cnf^,false);

  dispose(reg_cnf)
end;

//******************************************************************************
//
procedure TRPCGeracaoAleatoria.LerParametrosClick(Sender: TObject);
var reg1:ParametrosGeracao;
    s1:string;
begin
  OpenDialog1.FileName:='*.ALE';
  if OpenDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;
    if Ler_Arquivo_Reg(s1,reg1,true) then
    begin
      reg_cnf^:=reg1;
      Preparar_Janela;
    end;
  end;
end;

//******************************************************************************
//
procedure TRPCGeracaoAleatoria.SalvarParametrosClick(Sender: TObject);
var reg1:ParametrosGeracao;
    s1:string;
begin
  SaveDialog1.FileName:='*.ALE';
  if SaveDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;
    if Gravar_Arquivo_Reg(s1,reg1,true) then reg_cnf^:=reg1;
  end;
end;

//******************************************************************************
procedure TRPCGeracaoAleatoria.NomeArquivoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key='.' then key:=#0;
end;

//******************************************************************************
procedure TRPCGeracaoAleatoria.NumFramesValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  reg_cnf^.nframes:=Value;
  Atualiza_Param;
end;

//******************************************************************************
procedure TRPCGeracaoAleatoria.NumRepeteValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  reg_cnf^.nrepet:=value;
  Atualiza_Param;
end;

//******************************************************************************
procedure TRPCGeracaoAleatoria.BtnOkClick(Sender: TObject);
var i1:integer;
begin

  with reg_cnf^ do
  begin
    nchn:=conf_system^.nc_da;
    fname:=NomeArquivo.text;
    fname:=ExtractFileName(NomeArquivo.text);
    fname:= ChangeFileExt(fname,'');
    conf_system^.dirTeste:=DirListBox.Directory;

    nFrames:= NumFrames.Value;
    nrepet := NumRepete.Value;
    for i1:=1 to 5 do descricao[i1]:=Memo1.Lines[i1];
    TpGeracao:=TipoEspectro.ItemIndex;
    for i1:=1 to nchn do pgeracao[i1].Usa_Exp:= (TpGeracao=0);
  end;

  if DefinirEspectro.executar(reg_cnf) then ModalResult:=MrOk;

end;

procedure TRPCGeracaoAleatoria.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

//******************************************************************************
procedure TRPCGeracaoAleatoria.FormCreate(Sender: TObject);
begin
  top:=50;
  left:=200;
end;

end.
