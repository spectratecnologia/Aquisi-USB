unit Preparar_Multi_Filtro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls,structure, OleCtrls;

type
  TPrepararMultiFiltro = class(TForm)
    BtOk: TBitBtn;
    BitBtn2: TBitBtn;
    SelArquivo1: TOpenDialog;
    GroupBox1: TGroupBox;
    AbrirArquivo: TBitBtn;
    FecharArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    ParamtrosArquivo: TBitBtn;
    ListaArquivos: TTreeView;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    Label1: TLabel;
    NomeFiltro: TEdit;
    BtnAbrir: TSpeedButton;
    BtnCriar: TBitBtn;
    SobreEscrever: TCheckBox;
    Tapper: TCheckBox;

    procedure AbrirArquivoClick(Sender: TObject);
    procedure FecharArquivoClick(Sender: TObject);
    procedure RemoveTodosClick(Sender: TObject);
    procedure ParamtrosArquivoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer; var Resize: Boolean);
    procedure BtOkClick(Sender: TObject);
    procedure BtnCriarClick(Sender: TObject);
    procedure BtnAbrirClick(Sender: TObject);

  private
    head_ref:ptr_file_head;
    ParametrosCalculo:ptr_param_calculo;

    procedure AbrirFiltro(getf:boolean; nm1:string);
    function  LerArquivos:boolean;
  public

    function  Executar(reg1:ptr_param_calculo):TModalResult;
  end;

var
  PrepararMultiFiltro: TPrepararMultiFiltro;

implementation

uses file_io, dialogos_uteis, ParametrosTempo, Rotinas_Uteis, Montar_filtro_Digital, Mensagem_erro;

{$R *.DFM}

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.FormCreate(Sender: TObject);
begin
  left:=100;
  top:=100;
end;

{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TPrepararMultiFiltro.LerArquivos:boolean;
var
  i1,i2,i3:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;
  err1:integer;
begin
  LerArquivos:=false;
  with ParametrosCalculo^ do
  begin
    SelArquivo1.Title:='Selecionar Arquivos para Cálculo';
    SelArquivo1.FileName:='*.RSP';
    if SelArquivo1.execute then
    begin
      new(h1);
      for i1:=0 to SelArquivo1.files.count-1 do // em cima de variaveis do windows
      begin
        if total_arquivos<128 then
        begin
          s0:=SelArquivo1.files.strings[i1];
          if reset_file(fl1,s0,true) then
          begin
            if ler_header(true,0,fl1,h1,s0,tp1) then
            begin
              err1:=0;
              if (Total_arquivos>0) then // vou checar os parâmetros contra o referência
              begin
                if abs(h1^.freq_amo-head_ref^.freq_amo)>0.0001 then err1:=1
                else if (h1^.nc <> head_ref^.nc) then err1:=2
                else if (h1^.dt - head_ref^.dt)>0.0001 then err1:=3
                else
                begin
                  for i2 := 1 to h1^.nc do
                  begin
                    if h1^.desc_can[i2].Nome<>head_ref.desc_can[i2].nome then err1:=1
                    else if h1^.desc_can[i2].unid<>head_ref.desc_can[i2].unid then err1:=2;

                    if err1<>0 then
                    begin
                      if err1=1 then mensagemErro.executar(4000,'ATENçÃO. Arquivo Incluído apesar da descrição dos canais ser diferente','Arquivo:'+s0)
                      else mensagemErro.executar(4000,'ATENçÃO. Arquivo Incluído apesar da unidade dos canais ser diferente','Arquivo:'+s0);
                      err1:=0;
                      break;
                    end;
                  end;
                end;
              end
              else head_ref^:=h1^;

              if err1<>0 then
              begin
                case err1 of
                  1:s2:='ATENçÃO. Freq. Amostragem do Arquivo diferente da Referência';
                  2:s2:='ATENçÃO. Número de Canais do Arquivo diferente da Referência';
                  3:s2:='ATENçÃO. Intervalo de Amostragem do Arquivo diferente da Referência';
                end;
                mensagemErro.executar(4001,s2,'Arquivo:'+s0);
              end
              else
              begin
                inc(total_arquivos);
                arquivos_sel[total_arquivos]:=s0;
                if Total_arquivos=1 then
                begin
                  head_ref^:=h1^;
                  for i3 := 1 to 128 do RemoveValor[i3]:= (i1<=h1^.nc);
                end;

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


//******************************************************************************
//******************************************************************************
function TPrepararMultiFiltro.Executar(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
begin
  m1:=0;
  new(ParametrosCalculo);
  new(head_ref);
  ParametrosCalculo^:=reg1^;

  ListaArquivos.items.Clear;


  if LerArquivos then
  begin
    tapper.Checked:=true;

    showmodal;

    m1 := ModalResult;

    reg1^.Mult_Rainflow:=false;
    reg1^.TapperInicial:=tapper.Checked;

    ParametrosCalculo^.infile2:=NomeFiltro.Text;

    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  Executar:=m1;
  dispose(ParametrosCalculo);
  dispose(head_ref);

end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.FecharArquivoClick(Sender: TObject);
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

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.RemoveTodosClick(Sender: TObject);
var
  i1:integer;
  s1:string;
begin
  if not confirmar_acao('Deseja remover todos os arquivos da lista?','','') then exit;

  ListaArquivos.Items.Clear;

  ParametrosCalculo^.total_arquivos:=0;
  for i1:=1 to 100 do ParametrosCalculo^.arquivos_sel[i1]:='';
  str(ParametrosCalculo^.Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.ParamtrosArquivoClick(Sender: TObject);
var node1:TTreeNode;
  s1:string;
begin
  if ParametrosCalculo.Total_Arquivos=0 then exit;
  Node1:=ListaArquivos.Selected;
  if node1.Level=1 then node1:=node1.Parent;
  s1:=node1.Text;
  ParametrosArquivoTempo.executar(false,0,s1);
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.FormCanResize(Sender: TObject;
  var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if NewWidth<690  then NewWidth:=690;
  if NewHeight<290 then NewHeight:=290;
  Resize:=true;

end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.AbrirFiltro(getf:boolean; nm1:string);
var
  regf:ptr_file_head;
  ffil:file;
  s1:string;
  tp1,err1:integer;
  cont1,bool1:boolean;

begin
  if getf then
  begin
    SelArquivo1.Title:='Selecionar Filtro Digital';
    SelArquivo1.FileName:='*.FIL';
    bool1:= SelArquivo1.Execute;
    s1:= SelArquivo1.FileName;
  end
  else
  begin
    s1:=nm1;
    bool1:=true;
  end;

  if bool1 then
  begin
    new(regf);
    repeat
      cont1:=true;
      if reset_file(ffil,s1,true) then
      begin
        bool1:= ler_header(true,1,ffil,regf,s1,tp1);
        close_file(ffil);

        if bool1 then
        begin
          err1:=0;

          if (regf^.nc<>head_ref^.nc) then err1:=1
          else if (regf^.freq_Amo<>head_ref^.freq_amo) then err1:=2
          else if (regf^.dt<>head_ref^.dt) then err1:=3;

          if err1=0 then
          begin
            NomeFiltro.Text:=s1;
            ParametrosCalculo^.infile2:=s1;
          end
          else
          begin
            s1:='do Filtro';
            case err1 of
              1:s1:='Numero de Canais '+s1+' Incompativel com o do Arquivo.';
              2:s1:='Frequencia de amostragem '+s1+' incompativel com o arquivo.';
              3:s1:='Intervalo de amostragem '+s1+' incompativel com o do arquivo.';
            end;

            if confirmar_acao(s1,'','Deseja criar novo filtro?') then
            begin
              s1:='Novo';
              PrepararFiltro.Executar(true,head_ref^.nc,head_ref^.freq_amo,s1);
              s1:=s1+'.FIL';
              cont1:=false;
              NomeFiltro.text:=s1;
            end;
          end;
        end;
      end;
    until cont1;
    dispose(regf);
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.BtnCriarClick(Sender: TObject);
var s1:string;
begin
  s1:=ChangeFileExt(NomeFiltro.Text,'');
  if PrepararFiltro.Executar(true,head_ref^.nc,head_ref^.freq_amo,s1) then abrirFiltro(false,s1+'.FIL');
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.BtOkClick(Sender: TObject);
begin
  if ParametrosCalculo.Total_Arquivos=0 then mensagemErro.executar(7001,'','')
  else
  begin
    ModalResult:=MrOk;
    ParametrosCalculo^.SobrepoeArq   := SobreEscrever.Checked;
  end;
end;

//******************************************************************************
//******************************************************************************
procedure TPrepararMultiFiltro.BtnAbrirClick(Sender: TObject);
var s1:string;
begin
  s1:='';
  abrirFiltro(true,s1+'.FIL');
end;


end.
