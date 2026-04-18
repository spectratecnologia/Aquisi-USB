unit Concatenar_Arquivos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls,structure, OleCtrls;

type
  TConcatenarArquivos = class(TForm)
    BtOk: TBitBtn;
    BitBtn2: TBitBtn;
    LabelArqEstat: TLabel;
    NomeArquivoSaida: TEdit;
    Label3: TLabel;
    Memo1: TMemo;
    Bevel1: TBevel;
    AbrirArquivo: TBitBtn;
    FecharArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    ParamtrosArquivo: TBitBtn;
    ListaArquivos: TTreeView;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    SelArquivo1: TOpenDialog;
    Label7: TLabel;
    PtTapper: TEdit;

    procedure AbrirArquivoClick(Sender: TObject);
    procedure FecharArquivoClick(Sender: TObject);
    procedure RemoveTodosClick(Sender: TObject);
    procedure ParamtrosArquivoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BtOkClick(Sender: TObject);
    procedure PtTapperExit(Sender: TObject);
    procedure PtTapperKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);

  private
    Pt_Tapper: integer;
    procedure Checa_Valor;
  public
    ParametrosCalculo:ptr_param_calculo;
    deltat:single;
    ncanais:integer;

    procedure Zera_registros;
    function  LerArquivos:boolean;
    function  DefinirParametros(reg1:ptr_param_calculo):TModalResult;


    { Public declarations }
  end;

var
  ConcatenarArquivos: TConcatenarArquivos;

implementation

uses file_io, dialogos_uteis, ParametrosTempo, Rotinas_Uteis;

{$R *.DFM}


procedure TConcatenarArquivos.Zera_registros;
var i1:byte;
begin
  with ParametrosCalculo^ do
  begin
    total_arquivos:=0;
    for i1:=1 to 100 do arquivos_sel[i1]:='';
  end;
end;

{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TConcatenarArquivos.LerArquivos:boolean;
var
  i1,i2:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;
  arq_invalido:boolean;

begin
  LerArquivos:=false;
  with ParametrosCalculo^ do
  begin
    SelArquivo1.FileName:=''; //*.RSP';
    if SelArquivo1.execute then
    begin
      new(h1);
      for i1:=0 to SelArquivo1.files.count-1 do { em cima de variaveis do windows }
      begin
        if total_arquivos<99 then
        begin
          s0:=SelArquivo1.files.strings[i1];
          arq_invalido:=false;
          if reset_file(fl1,s0,true) then
          begin
            if ler_header(true,0,fl1,h1,s0,tp1) then
            begin
              if total_arquivos=0 then
              begin
                deltat:=h1^.dt;
                ncanais:=h1^.nc;
                for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];
              end
              else
              begin
                if h1^.dt<>deltat then
                begin
                  Mensagem_erro(993,'Taxa de Amostragem diferente do Arquivo Anterior.','');
                  arq_invalido:=true;
                end
                else
                begin
                  if h1^.nc<>ncanais then
                  begin
                    Mensagem_erro(993,'Número de Canais diferente do Arquivo Anterior.','');
                    arq_invalido:=true;
                  end;
                end;
              end;

              if not arq_invalido then
              begin
                tt1:=nil;
                tt1:=ListaArquivos.Items.Add(nil,s0);
                str(h1^.nc:3,s1); TiraEspacos(s1);
                for i2:=1 to h1^.nc do
                begin
                  str(i2:3,s2); TiraEspacos(s2);
                  s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
                  tt2:=ListaArquivos.Items.Addchild(tt1,s2);
                end;
              end;
            end;
            close_file(fl1);
            if not arq_invalido then
            begin
              inc(total_arquivos);
              arquivos_sel[total_arquivos]:=s0;
            end;
          end;
        end;
      end;
      dispose(h1);
      str(Total_Arquivos:2,s1);
      InformaTotalArquivos.Caption:=s1;
      LerArquivos:=true;
    end;
  end;
end;



function TConcatenarArquivos.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
begin
  m1:=0;
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;

  while ListaArquivos.Items.Count>0 do
  begin
    i1:=ListaArquivos.Items.Count-1;
    ListaArquivos.Items.Delete(ListaArquivos.items[i1]);
  end;


  if LerArquivos then
  begin
    { devo criar o formulario depois }

    showmodal;

    m1 := ModalResult;
    if m1=MrOk then
    begin
      ParametrosCalculo^.PontosTapper:=Pt_Tapper;
      ParametrosCalculo^.outfile:=NomeArquivoSaida.Text;
      reg1^:=ParametrosCalculo^;
    end;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }

end;



procedure TConcatenarArquivos.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos;
end;

procedure TConcatenarArquivos.FecharArquivoClick(Sender: TObject);
var node1:TTreeNode;
    i1:integer;
    s1:string;

begin
  if (ListaArquivos.Selected=nil) or (ParametrosCalculo^.Total_Arquivos=0) then exit;

  Node1:=ListaArquivos.Selected;
  if node1.Level<>0 then node1:=node1.Parent;
  with ParametrosCalculo^ do
  begin
    if total_arquivos>1 then
    begin
      for i1:=node1.Index+1 to total_arquivos-1 do
        arquivos_sel[i1]:=arquivos_sel[i1+1];
    end;
    dec(total_arquivos);
    ListaArquivos.Items.Delete(node1);
    str(Total_Arquivos:2,s1);    InformaTotalArquivos.Caption:=s1;
  end;
end;

procedure TConcatenarArquivos.RemoveTodosClick(Sender: TObject);
var
  i1:integer;
  node1:TTreeNode;
  s1:string;
begin
  if not confirmar_acao('Deseja remover todos os arquivos da lista?','','') then exit;

  while ListaArquivos.Items.Count>0 do
  begin
    i1:=ListaArquivos.Items.Count-1;
    node1:=ListaArquivos.items[i1];
    if node1.Level<>0 then node1:=node1.Parent;
    ListaArquivos.Items.Delete(node1);
  end;

  Zera_registros;
  str(ParametrosCalculo^.Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;

end;

procedure TConcatenarArquivos.ParamtrosArquivoClick(Sender: TObject);
var node1:TTreeNode;
  s1:string;
begin
  if ParametrosCalculo.Total_Arquivos=0 then exit;
  Node1:=ListaArquivos.Selected;
  if node1.Level=1 then node1:=node1.Parent;
  s1:=node1.Text;
  ParametrosArquivoTempo.executar(false,0,s1);
end;

procedure TConcatenarArquivos.FormActivate(Sender: TObject);
var  s1,ext1:string;
     i1,i2:integer;
begin
  str(Pt_Tapper:10,s1);
  PtTapper.Text:=s1;
  PtTapper.SelStart:=0;
  PtTapper.SelLength:=10;

  with ParametrosCalculo^ do
  begin
    if Total_Arquivos>0 then
    begin
      infile1:=SelArquivo1.files.strings[0];
      outfile:=ChangeFileExt(infile1,'');

      ext1:=ExtractFileExt(infile1);
      if length(ext1)=0 then ext1:='.RSP';

      outfile:=outfile+'c'+ext1;
      NomeArquivoSaida.Text:=outfile;
    end;
    str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;

  end;
end;

procedure TConcatenarArquivos.BtOkClick(Sender: TObject);
var i1,i2:integer;
begin
  i2:=0;
  for i1:=1 to ParametrosCalculo^.Total_arquivos do
    if NomeArquivoSaida.Text=ParametrosCalculo^.Arquivos_sel[i1] then
    begin
      i2:=i1;
      break
    end;
  if i2=0 then ModalResult:=mrOk else Mensagem_Erro(667,'Nome do Arquivo de Saida coincide com ','Arquivo selecionado.');

end;

procedure TConcatenarArquivos.Checa_Valor;
var s1:string;
    n1:integer;
begin
  s1:= PtTapper.Text;
  if Converte_string_inteiro(s1,n1) then
  begin
    if n1>2048 then n1:=2048 else if n1<0 then n1:=0;
    Pt_Tapper:=n1;
    str(Pt_Tapper:10,s1);
    PtTapper.Text:=s1;
    PtTapper.SelStart:=0;
    PtTapper.SelLength:=10;
  end;
end;

procedure TConcatenarArquivos.PtTapperExit(Sender: TObject);
begin
  Checa_Valor;
end;

procedure TConcatenarArquivos.PtTapperKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then key:=#0
  else
    if ord(key)=13 then Checa_Valor;{ cr }
end;

procedure TConcatenarArquivos.FormCreate(Sender: TObject);
begin
  Pt_Tapper:=128;
  left:=100;
  top:=100;

end;

end.
