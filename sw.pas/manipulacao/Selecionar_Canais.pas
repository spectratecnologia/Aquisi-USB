unit Selecionar_Canais;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, structure;

type
  TSelecionarCanais = class(TForm)
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    InformaTotalCanais: TLabel;
    ListaArquivos: TTreeView;
    AbrirArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    RemoveSelecionados: TBitBtn;
    SeleTodosCanais: TBitBtn;
    AdicionaCanais: TBitBtn;
    FecharArquivo: TBitBtn;
    ParamtrosArquivo: TBitBtn;
    ListaCanais: TListBox;
    SelArquivo1: TOpenDialog;
    LabelArqEstat: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    NomeArquivoSaida: TEdit;
    Memo1: TMemo;
    procedure AbrirArquivoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Zera_registros;
    function  LerArquivos:boolean;
    procedure FecharArquivoClick(Sender: TObject);
    procedure RemoveTodosClick(Sender: TObject);
    function  LimparListas(Sender: TObject; pergunta,zerar:boolean):boolean;
    procedure ParamtrosArquivoClick(Sender: TObject);
    function  DefinirParametros(reg1:ptr_param_calculo):TModalResult;
    procedure SeleTodosCanaisClick(Sender: TObject);
    procedure RemoveSelecionadosClick(Sender: TObject);
    procedure AdicionaCanaisClick(Sender: TObject);
    procedure IncluirCanal(Sender: TObject; s1:string; Arquivo,Canal:byte);
    procedure ListaCanaisDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure ListaCanaisDragOver(Sender, Source: TObject; X, Y: Integer;
      State: TDragState; var Accept: Boolean);

    function  Limpar_Listas:boolean;
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    ParametrosCalculo:ptr_param_calculo;

    deltat:single;

  public
  end;

var
  SelecionarCanais: TSelecionarCanais;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis, ParametrosTempo;

{$R *.DFM}

procedure TSelecionarCanais.Zera_registros;
var i1,i2:byte;
begin
  with ParametrosCalculo^ do
  begin
    total_arquivos:=0;
    for i1:=1 to 100 do arquivos_sel[i1]:='';
    total_canais:=0;
    for i1:=1 to 200 do
      for i2:=1 to 3 do canais_sel[i1,i2]:=0;
  end;
end;

{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TSelecionarCanais.LerArquivos:boolean;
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
    SelArquivo1.FileName:='*.RSP';
    if SelArquivo1.execute then
    begin
      new(h1);
      for i1:=0 to SelArquivo1.files.count-1 do { em cima de variaveis do windows }
      begin
        if total_arquivos<20 then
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
                for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];
              end
              else
              begin
                if h1^.dt<>deltat then
                begin
                  Mensagem_erro(993,'Taxa de Amostragem diferente do Arquivo Anterior.','');
                  arq_invalido:=true;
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

procedure TSelecionarCanais.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos;
end;

{****************************************************************************}

procedure TSelecionarCanais.FecharArquivoClick(Sender: TObject);
var node1:TTreeNode;
    i1,i2,tot1:integer;
    s1:string;

begin
  if (ListaArquivos.Selected=nil) or (ParametrosCalculo^.Total_Arquivos=0) then exit;

  if not confirmar_acao('Ao remover este arquivo, serão também excluídas da','',
                        'outra lista as referências aos seus canais.') then exit;

  Node1:=ListaArquivos.Selected;
  if node1.Level<>0 then node1:=node1.Parent;
  with ParametrosCalculo^ do
  begin

    tot1:=total_canais;

    for i1:=tot1 downto 1 do          { removendo os canais da lista que estiverem associados }
      if canais_sel[i1,1]=node1.Index+1 then
      begin
        ListaCanais.Items.Delete(i1-1);
        for i2:=i1 to total_canais-1 do canais_sel[i2]:=canais_sel[i2+1];
        dec(total_canais);
      end;

    for i1:=1 to total_canais  do
      if canais_sel[i1,1]>node1.index+1 then dec(canais_sel[i1,1]);

    if total_arquivos>1 then
    begin
      for i1:=node1.Index+1 to total_arquivos-1 do
        arquivos_sel[i1]:=arquivos_sel[i1+1];
    end;

    dec(total_arquivos);

    ListaArquivos.Items.Delete(node1);

    str(Total_Arquivos:2,s1);    InformaTotalArquivos.Caption:=s1;
    str(Total_Canais:2,s1);      InformaTotalCanais.Caption:=s1;
  end;
end;

{****************************************************************************}

function  TSelecionarCanais.LimparListas(Sender: TObject; pergunta,zerar:boolean):boolean;
var
  i1:integer;
  node1:TTreeNode;

begin
  if pergunta then
    if not confirmar_acao('Deseja remover todos os arquivos da lista?','',
                  'A lista dos canais selecionados também será inicializada.') then exit;

  while ListaArquivos.Items.Count>0 do
  begin
    i1:=ListaArquivos.Items.Count-1;
    node1:=ListaArquivos.items[i1];
    if node1.Level<>0 then node1:=node1.Parent;
    ListaArquivos.Items.Delete(node1);
  end;

  ListaCanais.Items.Clear;

  if zerar then Zera_registros;

end;

procedure TSelecionarCanais.RemoveTodosClick(Sender: TObject);
var s1:string;
begin
  if not LimparListas(Sender,true,true) then exit;
  str(ParametrosCalculo^.Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
  str(ParametrosCalculo^.Total_Canais:2,s1);     InformaTotalCanais.Caption:=s1;
end;

procedure TSelecionarCanais.ParamtrosArquivoClick(Sender: TObject);
var node1:TTreeNode;
  s1:string;
begin
  if ParametrosCalculo.Total_Arquivos=0 then exit;
  Node1:=ListaArquivos.Selected;
  if node1.Level=1 then node1:=node1.Parent;
  s1:=node1.Text;
  ParametrosArquivoTempo.executar(false,0,s1); //   tipo  *.rsp
end;

{****************************************************************************}
function  TSelecionarCanais.Limpar_Listas:boolean;
var
  i1:integer;
  node1:TTreeNode;

begin
  while ListaArquivos.Items.Count>0 do
  begin
    i1:=ListaArquivos.Items.Count-1;
    node1:=ListaArquivos.items[i1];
    if node1.Level<>0 then node1:=node1.Parent;
    ListaArquivos.Items.Delete(node1);
  end;

  ListaCanais.Items.Clear;
end;
{****************************************************************************}

procedure TSelecionarCanais.FormActivate(Sender: TObject);
var  s1,ext1:string;
     i1,i2:integer;
begin
  with ParametrosCalculo^ do
  begin
    if Total_Arquivos>0 then
    begin
      infile1:=SelArquivo1.files.strings[0];
      ext1:=ExtractFileExt(infile1);
      if length(ext1)=0 then ext1:='.RSP';
      outfile:=ChangeFileExt(infile1,'')+'a'+ext1;
      NomeArquivoSaida.Text:=outfile;
    end;

    str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
    str(Total_Canais:2,s1);     InformaTotalCanais.Caption:=s1;
  end;
end;

{****************************************************************************}

function TSelecionarCanais.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  m1:=0;
  deltat:=0;
  Limpar_Listas;
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  if LerArquivos then
  begin




    { devo criar o formulario depois }

    showmodal;

    m1 := ModalResult;
    ParametrosCalculo^.outfile:=NomeArquivoSaida.Text;
    if m1=MrOk then reg1^:=ParametrosCalculo^;
  end;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
  { devo destruir o formulario quando criado }

end;

{****************************************************************************}

procedure TSelecionarCanais.SeleTodosCanaisClick(Sender: TObject);
var i1:integer;
    s1:string;
begin
  if ListaCanais.Items.Count=0 then exit;
  for i1:=0 to ListaCanais.Items.Count-1 do ListaCanais.Selected[i1]:=true;
  str(ParametrosCalculo^.Total_Canais:2,s1);  InformaTotalCanais.Caption:=s1;
end;

{****************************************************************************}

procedure TSelecionarCanais.RemoveSelecionadosClick(Sender: TObject);
var i1,i2:integer;
    s1:string;
begin
  if ListaCanais.Items.Count=0 then exit;

  with ParametrosCalculo^ do
  begin
    for i1:=ListaCanais.Items.Count downto 1 do
      if ListaCanais.Selected[i1-1] then
      begin
        ListaCanais.Items.Delete(i1-1);
        for i2:=i1 to total_canais-1 do canais_sel[i2]:=canais_sel[i2+1];
        dec(total_canais);
      end;

    str(Total_Canais:2,s1);   InformaTotalCanais.Caption:=s1;
  end;
end;


{****************************************************************************}

procedure TSelecionarCanais.IncluirCanal(Sender: TObject; s1:string; Arquivo,Canal:byte);
begin
  with ParametrosCalculo^ do
  begin
    if (Total_canais>=128) then exit;
    ListaCanais.Items.Add(s1);
    inc(Total_Canais);
    canais_sel[Total_Canais,1]:=Arquivo;
    canais_sel[Total_Canais,2]:=Canal;
  end;
end;


{****************************************************************************}

procedure PrepararDescricao(var s1:string);
var i1,le1:integer;
begin
  le1:=length(s1);
  if le1>20 then
  begin
    for i1:=1 to 20 do s1[i1]:=s1[le1-20+i1];
    setlength(s1,20);
    s1:='...'+s1;
  end;
  s1:=s1+' - ';
end;

{****************************************************************************}

procedure TSelecionarCanais.AdicionaCanaisClick(Sender: TObject);
var node0,node1:TTreeNode;
    s0,s1:string;
    i1,i2,aux1:integer;
    remove1:array[1..200,1..3] of byte;
    tot_remove:byte;
    bool1:boolean;

begin
  if (ListaArquivos.Selected=nil) then exit;

  with ParametrosCalculo^ do
  begin
    Node1:=ListaArquivos.Selected;
    if node1.Level=0 then
    begin
      if node1.HasChildren then
      begin
        s1:=node1.Text;
        PrepararDescricao(s1);
        for i1:= 1 to ListaArquivos.Selected.Count do
        begin
          s0:=s1+ListaArquivos.Selected.item[i1-1].text;
          IncluirCanal(Sender,s0,(node1.index+1),i1);
        end;

        for i1:=1 to 3 do
          for i2:=1 to 200 do remove1[i2,i1]:=0;
        tot_remove:=0;
        aux1:=node1.index+1;

        for i1:=1 to Total_Canais do
          if (canais_sel[i1,1]=aux1) then
          begin
            for i2:=i1+1 to Total_Canais do
              if (canais_sel[i2,1]=aux1) and (canais_sel[i1,2]=canais_sel[i2,2]) then
              begin
                inc(tot_remove);
                remove1[tot_remove,1]:=i1;
                remove1[tot_remove,2]:=i1;
                remove1[tot_remove,3]:=i2;
              end;
          end;

        if tot_remove>0 then
        begin
          for i1:=1 to tot_remove do
          begin
            ListaCanais.Items.Delete(remove1[i1,2]-1);
            for i2:= remove1[i1,2] to Total_Canais-1 do
              canais_sel[i2]:= canais_sel[i2+1];

            dec(Total_Canais);
            for i2:=1 to tot_remove do
            begin
              if i2>=i1 then dec(remove1[i2,2]);
              if (remove1[i2,3]>remove1[i1,2]) then dec(remove1[i2,3]);
            end;
          end;
        end;
      end;
    end
    else
    begin
      node0:=node1.Parent;

      aux1:=node1.index+1;
      bool1:=false;
      for i1:=1 to Total_Canais do
        if (canais_sel[i1,1]=(node0.index+1)) and (canais_sel[i1,2]=(node1.index+1)) then
          bool1:=true;

      if bool1 then beep
      else
      begin
        s1:=node0.Text;
        PrepararDescricao(s1);
        s1:=s1+node1.text;
        IncluirCanal(Sender,s1,node0.index+1,node1.index+1);
      end;
    end;

    str(Total_Canais:2,s1);   InformaTotalCanais.Caption:=s1;
  end;
end;

procedure TSelecionarCanais.ListaCanaisDragDrop(Sender, Source: TObject; X,Y: Integer);
begin
  if (Source is TTreeview) then AdicionaCanaisClick(Sender);
end;

procedure TSelecionarCanais.ListaCanaisDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept:= (Source is TTreeView) or (Source is TListBox);
end;

procedure TSelecionarCanais.NomeArquivoSaidaDblClick(Sender: TObject);
begin
  { devo pegar a mesma extensao da entrada }

  SelArquivo1.FileName:='*.RSP';

  SelArquivo1.Options:= SelArquivo1.Options - [ofFileMustExist];
  SelArquivo1.Options:= SelArquivo1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if SelArquivo1.Execute then NomeArquivoSaida.Text:=SelArquivo1.FileName;

  SelArquivo1.Options:= SelArquivo1.Options + [ofFileMustExist];
  SelArquivo1.Options:= SelArquivo1.Options - [ofOverwritePrompt,ofHideReadOnly];


end;

procedure TSelecionarCanais.FormCreate(Sender: TObject);
begin
  top:=50;
  left:=20;
end;

end.
