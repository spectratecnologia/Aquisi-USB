unit grafico_configurar;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ExtCtrls, Grids, Mask,structure, Dialogs, ComCtrls, checklst,
  Menus, AxCtrls, OleCtrls, DbOleCtl, CWUIControlsLib_TLB;

type

  TConfigurar_Grafico = class(TForm)
    BotaoOK: TBitBtn;
    BotaoCancela: TBitBtn;
    BtnTracoCor: TBitBtn;
    BtnParamGerais: TBitBtn;
    BtnGrade: TBitBtn;
    BtnLerConfig: TBitBtn;
    BtnSalvarConfig: TBitBtn;
    SelArquivo1: TOpenDialog;
    BtnEscalas: TBitBtn;
    ColorDialog1: TColorDialog;

    ListaArquivos: TTreeView;
    ListaGraficos: TStringGrid;
    ListaCanais  : TListBox;

    AbrirArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    RemoveSelecionados: TBitBtn;
    SeleTodosCanais: TBitBtn;
    AdicionaCanais: TBitBtn;
    AdicionaSelecionados: TBitBtn;
    FecharArquivo: TBitBtn;
    MaisGraficos: TBitBtn;
    MenosGraficos: TBitBtn;
    MenosCanais: TBitBtn;
    StaticText2: TStaticText;


    StaticText0: TStaticText;
    CorGraf1: TStaticText;
    CorGraf2: TStaticText;
    CorGraf3: TStaticText;
    CorGraf4: TStaticText;
    CorGraf5: TStaticText;
    CorGraf6: TStaticText;
    CorGraf7: TStaticText;
    CorGraf8: TStaticText;
    CorGraf9: TStaticText;
    CorGraf10: TStaticText;
    CorGraf11: TStaticText;
    CorGraf12: TStaticText;
    MaisCanais: TBitBtn;
    StaticText1: TStaticText;
    ParamtrosArquivo: TBitBtn;
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    InformaTotalArquivos: TLabel;
    InformaTotalCanais: TLabel;
    EliminarEspacos: TBitBtn;
    LimparGraficos: TBitBtn;
    Bevel2: TBevel;
    Sobrepor: TSpeedButton;
    Separar: TSpeedButton;
    CorGraf13: TStaticText;
    CorGraf14: TStaticText;
    CorGraf15: TStaticText;
    CorGraf16: TStaticText;
    PopupGraficos: TPopupMenu;
    Removerf1: TMenuItem;
    PopupCanais: TPopupMenu;
    SubstituirnaListaGrficos1: TMenuItem;
    AcrescentarnoGrficoAtual1: TMenuItem;
    AcrescentaremnovoGrfico1: TMenuItem;
    RemoverCanaisSelecionados1: TMenuItem;
    Cancelar1: TMenuItem;
    cancelar2: TMenuItem;
    Inserirnalistadegrficos1: TMenuItem;
    LimparSeleo1: TMenuItem;
    SelecionarTodosCanais1: TMenuItem;
    BtnSepararTodos: TBitBtn;
    Label3: TLabel;
    Label4: TLabel;
    nLin: TCWNumEdit;
    nCol: TCWNumEdit;
    CorCurva1: TStaticText;
    CorCurva2: TStaticText;
    CorCurva3: TStaticText;
    CorCurva4: TStaticText;
    CorCurva5: TStaticText;
    CorCurva6: TStaticText;
    CorCurva7: TStaticText;
    CorCurva8: TStaticText;
    CorCurva9: TStaticText;
    CorCurva10: TStaticText;
    CorCurva11: TStaticText;
    CorCurva12: TStaticText;
    CorCurva13: TStaticText;
    CorCurva14: TStaticText;
    CorCurva15: TStaticText;
    CorCurva16: TStaticText;
    BtnIncluir: TSpeedButton;
    procedure AbrirArquivoClick(Sender: TObject);
    procedure FecharArquivoClick(Sender: TObject);
    procedure RemoveTodosClick(Sender: TObject);
    procedure IncluirCanal(Sender: TObject; s1:string; Arquivo,Canal:byte);
    procedure AdicionaCanaisClick(Sender: TObject);
    procedure CorCurva1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
{    procedure ListaArquivosDblClick(Sender: TObject);}
    procedure Zera_registros;
    procedure MaisGraficosClick(Sender: TObject);
    procedure AtualizarCoresGraficos(Sender: TObject);
    procedure ColocarCorGrafico(Sender: TObject; Graf1,Canal1:integer);
    procedure MenosGraficosClick(Sender: TObject);
    procedure MaisCanaisClick(Sender: TObject);
    procedure MenosCanaisClick(Sender: TObject);
    procedure ColocarCorCurva(Sender: TObject; Canal1:integer);
    procedure SelecionarTodosCanais(Sender: TObject);
    procedure RemoverCanaisSelecionados(Sender: TObject);
    procedure ListaCanaisDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure ListaCanaisDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure IncluirCanaisLista(Sender: TObject; canal1:byte);
    procedure PreencherLista(Sender: TObject);
    procedure ListaGraficosDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure BotaoOKClick(Sender: TObject);
    procedure ListaGraficosDragDrop(Sender, Source: TObject; X,Y: Integer);
    procedure SobreporClick(Sender: TObject);
    procedure SepararClick(Sender: TObject);
    procedure EliminarEspacosClick(Sender: TObject);

    procedure CorGrafDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);

    procedure AdicionarCanaisLista(Sender: TObject);
    procedure CorGrafDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure BtnTracoCorClick(Sender: TObject);
    procedure BtnGradeClick(Sender: TObject);
    procedure BtnEscalasClick(Sender: TObject);
    procedure BtnParamGeraisClick(Sender: TObject);
    procedure BtnLerConfigClick(Sender: TObject);
    procedure BtnSalvarConfigClick(Sender: TObject);
    procedure LimparGraficosClick(Sender: TObject);
    function  LimparListas(Sender: TObject; pergunta,zerar:boolean):boolean;
    procedure FormActivate(Sender: TObject);
    function  LerArquivos(Sender: TObject):boolean;

    procedure RemontarListas;
    procedure ParamtrosArquivoClick(Sender: TObject);
    procedure ListaGraficosKeyPress(Sender: TObject; var Key: Char);
    procedure ListaGraficosMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ListaCanaisMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Removerf1Click(Sender: TObject);
    procedure InserirCanais(Sender: TObject);
    procedure AcrescentarGraficoAtual(Sender: TObject);
    procedure AcrescentarNovoGrafico(Sender: TObject);
    procedure BtnSepararTodosClick(Sender: TObject);

    procedure nColValueChanged(Sender: TObject; var Value,PreviousValue: OleVariant; OutOfRange: WordBool);
    procedure BtnIncluirClick(Sender: TObject);
    
  private


    function  PrepararListaFinal(Sender: TObject):boolean;
    function  LerArquivoAuto(fname:string):boolean;

    procedure AdicionarCanaisSelecionados(Sender:TObject; GrIni:integer; inc1,NewG:boolean);
    procedure IncluirCanaisSelecionados(Sender:TObject; GrIni:integer);

  public

    grafico:reg_config_grafico;

    total_arquivos:byte;          { lista de arquivos }
    Total_Canais:byte;            { lista de canais }
    Total_Canais_Plotar:byte;     { lista de canais a plotar }

    Ultima_Selecao_Ok:boolean;
    Ultima_Canais_plotar:byte;

    arr_arquivos:type_lista_arquivos;
    arr_canais:type_lista_canais; {0:arquivo; 1-canal do arquivo 2:no' }

    Canais_Plotar,
    Ultima_Selecao:type_lista_graficos; { 1:grafico; 2:posicao na lista de canais}

    Primeira_Vez:boolean;


    Procedure Atualizar_BtnIncluir;
    function Configurar_Escalas_Tempo_Freq:boolean;

    function executar(Sender:TObject; auto:boolean; opt1,tp1:integer; st1,fname:string):boolean;

  end;

var
  Configurar_Grafico: TConfigurar_Grafico;

implementation

uses dialogos_uteis, file_io, Graficos_cores, Grafico_Grade,
  Grafico_escalas, Grafico_Parametros, Escalas_Histogramas, ParametrosTempo,
  Layout;

{$R *.DFM}


function TConfigurar_Grafico.LerArquivoAuto(fname:string):boolean;
var
  i2:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s1,s2:string;

begin
//  LerArquivoAuto:=false;

  new(h1);
  if reset_file(fl1,fname,true) then
  begin
    if ler_header(true,grafico.tipo_arquivo,fl1,h1,fname,tp1) then
    begin
      tt1:=nil;
      tt1:=ListaArquivos.Items.Add(nil,fname);
      str(h1^.nc:3,s1); TiraEspacos(s1);
      for i2:=1 to h1^.nc do
      begin
        str(i2:3,s2); TiraEspacos(s2);
        s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
        tt2:=ListaArquivos.Items.Addchild(tt1,s2);
      end;
    end;
    close_file(fl1);
    inc(total_arquivos);
    arr_arquivos[total_arquivos]:=fname;
  end;
  dispose(h1);
  LerArquivoAuto:=true;
end;


function TConfigurar_Grafico.Executar(Sender:TObject; auto:boolean; opt1,tp1:integer; st1,fname:string):boolean;
var i1:integer;
begin
  Executar:=false;

  LimparListas(Sender,false,true);
  grafico.tipo_arquivo:=opt1;
  grafico.linhas:=1;
  grafico.colunas:=1;

  nLin.Value:=grafico.linhas;
  ncol.Value:=grafico.colunas;


  AtualizarCoresGraficos(sender);
  Atualizar_BtnIncluir;

  if auto then
  begin
    if LerArquivoAuto(fname) then
    begin

      BotaoOKClick(Sender);

      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=opt1;
      grafico.tipo_grafico:=tp1;
      grafico.TituloJanela:=st1;
      grafico.linhas:=1;
      grafico.colunas:=1;

      if (opt1 in [0..4]) then
      begin
        grafico.EscalaX[1].TipoEscala:=0;
        for i1:=1 to 16 do grafico.EscalaY[i1].TipoEscala:=0;
      end;

      executar:=true;
    end;
  end
  else
  begin

    if LerArquivos(Sender) then
    begin
      primeira_vez:=true;
      grafico:=conf_system^.grafico;
      grafico.tipo_arquivo:=opt1;
      grafico.tipo_grafico:=tp1;
      grafico.TituloJanela:=st1;

      if (opt1 in [0..4]) then
      begin
        grafico.EscalaX[1].TipoEscala:=0;
        for i1:=1 to 16 do grafico.EscalaY[i1].TipoEscala:=0;
      end;


      ShowModal;

      Executar:= ModalResult=mrOK;

      
    end;
  end;
end;


procedure TConfigurar_Grafico.Zera_registros;
var i1,i2:byte;
begin
  total_arquivos:=0;
  for i1:=1 to 100 do arr_arquivos[i1]:='';
  total_canais:=0;
  for i1:=1 to 200 do
    for i2:=1 to 3 do arr_canais[i1,i2]:=0;

  Total_Canais_Plotar:=1;
  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    for i2:=1 to 2 do Canais_Plotar[i1,i2]:=0;
    ListaGraficos.Cells[0,i1-1]:='';
  end;
  Canais_plotar[1,1]:=1;
  Ultima_Selecao_Ok:=false;
  Ultima_Canais_Plotar:=1;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.FormCreate(Sender: TObject);
var i1:integer;
begin
  grafico:=conf_system^.grafico;
  for i1:=1 to MAX_CANAIS_DISPLAY do ColocarCorCurva(sender,i1);
  Zera_Registros;
  top:=5;
  left:=5;
end;


{****************************************************************************}
{****************************************************************************}
{ rotinas para controlar a janela com os arquivos                            }
{****************************************************************************}
{****************************************************************************}

function TConfigurar_Grafico.LerArquivos(Sender: TObject):boolean;
var
  i1,i2:integer;
  tt1,tt2:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;

begin
  LerArquivos:=false;
  with SelArquivo1 do
  begin
    FileName:='*.' + TIPO_EXTENSAO_VALIDA[grafico.tipo_arquivo];

    if execute then
    begin
      new(h1);
      for i1:=0 to files.count-1 do { em cima de variaveis do windows }
      begin
        if total_arquivos<99 then
        begin
          s0:=files.strings[i1];
          if reset_file(fl1,s0,true) then
          begin
            if ler_header(true,grafico.tipo_arquivo,fl1,h1,s0,tp1) then
            begin
              tt1:=nil;
              tt1:=ListaArquivos.Items.Add(nil,s0);
              str(h1^.nc:3,s1); TiraEspacos(s1);
              for i2:=1 to h1^.nc do
              begin
                str(i2:3,s2); TiraEspacos(s2);
                s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome;
                tt2:=ListaArquivos.Items.Addchild(tt1,s2);
              end;
            end;
            close_file(fl1);
            inc(total_arquivos);
            arr_arquivos[total_arquivos]:=s0;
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

{****************************************************************************}

procedure TConfigurar_Grafico.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos(Sender);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.FecharArquivoClick(Sender: TObject);
var node1:TTreeNode;
    i1,i2,tot1:integer;
    s1:string;

begin
  if (ListaArquivos.Selected=nil) or (Total_Arquivos=0) then exit;

  if not confirmar_acao('Ao remover este arquivo, serão também excluídas das','',
                        'outras listas as referências aos seus canais.') then exit;

  Node1:=ListaArquivos.Selected;
  if node1.Level<>0 then node1:=node1.Parent;

  tot1:=total_canais;   

  for i1:=tot1 downto 1 do          { removendo os canais da lista que estiverem associados }
    if arr_canais[i1,1]=node1.Index+1 then
    begin
      for i2:=1 to Total_Canais_Plotar do  { removendo da lista de graficos }
        if Canais_Plotar[i2,2]=i1 then
        begin
          if i2>1 then Canais_Plotar[i2,1]:=0;
          Canais_Plotar[i2,2]:=0;
          ListaGraficos.Cells[0,i2-1]:='';
        end;

      ListaCanais.Items.Delete(i1-1);
      for i2:=i1 to total_canais-1 do arr_canais[i2]:=arr_canais[i2+1];
      dec(total_canais);
    end;

  for i1:=1 to total_canais  do
    if arr_canais[i1,1]>node1.index+1 then dec(arr_canais[i1,1]);

  if total_arquivos>1 then
  begin
    for i1:=node1.Index+1 to total_arquivos-1 do
      arr_arquivos[i1]:=arr_arquivos[i1+1];
  end;

  dec(total_arquivos);

  ListaArquivos.Items.Delete(node1);

  str(Total_Arquivos:2,s1);    InformaTotalArquivos.Caption:=s1;
  str(Total_Canais:2,s1);      InformaTotalCanais.Caption:=s1;
end;

{****************************************************************************}

function  TConfigurar_Grafico.LimparListas(Sender: TObject; pergunta,zerar:boolean):boolean;
var
  i1:integer;
  node1:TTreeNode;

begin
  LimparListas:=true;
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

  for i1:=1 to MAX_CANAIS_DISPLAY do ListaGraficos.Cells[0,i1-1]:='';

  if zerar then Zera_registros;

end;

{****************************************************************************}

procedure TConfigurar_Grafico.RemoveTodosClick(Sender: TObject);
var s1:string;
begin
  if not LimparListas(Sender,true,true) then exit;
  str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
  str(Total_Canais:2,s1);     InformaTotalCanais.Caption:=s1;

  AtualizarCoresGraficos(sender);

end;


{****************************************************************************}
{****************************************************************************}
{ rotinas da tabela da lista dos canais }
{****************************************************************************}
{****************************************************************************}

procedure TConfigurar_Grafico.SelecionarTodosCanais(Sender: TObject);
var i1:integer;
    s1:string;
begin
  if ListaCanais.Items.Count=0 then exit;

  for i1:=0 to ListaCanais.Items.Count-1 do ListaCanais.Selected[i1]:=true;

  str(Total_Canais:2,s1);  InformaTotalCanais.Caption:=s1;
end;

{****************************************************************************}



procedure TConfigurar_Grafico.RemoverCanaisSelecionados(Sender: TObject);
var i1,i2:integer;
    s1:string;
begin
  if ListaCanais.Items.Count=0 then exit;

  for i1:=ListaCanais.Items.Count downto 1 do
    if ListaCanais.Selected[i1-1] then
    begin

      for i2:=1 to Total_Canais_Plotar do
        if Canais_Plotar[i2,2]=i1 then
        begin
          Canais_Plotar[i2,2]:=0;
          ListaGraficos.Cells[0,i2-1]:='';
        end;


      ListaCanais.Items.Delete(i1-1);
      for i2:=i1 to total_canais-1 do arr_canais[i2]:=arr_canais[i2+1];
      dec(total_canais);
    end;

  str(Total_Canais:2,s1);   InformaTotalCanais.Caption:=s1;

end;

{****************************************************************************}

procedure TConfigurar_Grafico.IncluirCanal(Sender: TObject; s1:string; Arquivo,Canal:byte);
begin
  if (Total_canais=200) then exit;
  ListaCanais.Items.Add(s1);
  inc(Total_Canais);
  arr_canais[Total_Canais,1]:=Arquivo;
  arr_canais[Total_Canais,2]:=Canal;
end;


{****************************************************************************}
procedure TConfigurar_Grafico.InserirCanais(Sender: TObject);
var GrIni:Integer;
begin
  if (ListaCanais.Items.Count=0) then exit;
  GrIni:=ListaGraficos.Row+1;
  if Grini>Total_Canais_Plotar then GrIni:=Total_Canais_Plotar;
  IncluirCanaisSelecionados(Sender,GrIni);
end;

{****************************************************************************}
procedure TConfigurar_Grafico.AcrescentarGraficoAtual(Sender: TObject);
var GrIni,gr1,i1:Integer;
begin
  if (ListaCanais.Items.Count=0) then exit;
  GrIni:=ListaGraficos.Row+1;
  if Grini>=Total_Canais_Plotar then GrIni:=Total_Canais_Plotar
  else
  begin
    gr1:=Canais_Plotar[GrIni,1];
    if gr1>0 then
    begin
      for i1:=GrIni+1 to TOTAL_CANAIS_PLOTAR do
        if Canais_Plotar[i1,1]<>gr1 then
        begin
          GrIni:=i1-1;
          break;
        end;
    end;
  end;
  IncluirCanaisSelecionados(Sender,GrIni);
end;

{****************************************************************************}
procedure TConfigurar_Grafico.AcrescentarNovoGrafico(Sender: TObject);
var GrIni:Integer;
begin
  if (ListaCanais.Items.Count=0) then exit;
  GrIni:=Total_Canais_Plotar+1;
  AdicionarCanaisSelecionados (Sender,GrIni,false,true);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.PreencherLista(Sender: TObject);
var GrIni:Integer;
begin
  if (ListaCanais.Items.Count=0) then exit;
  GrIni:=ListaGraficos.Row+1;

  AdicionarCanaisSelecionados(Sender,GrIni,BtnIncluir.Down,false);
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

procedure TConfigurar_Grafico.AdicionaCanaisClick(Sender: TObject);
var node0,node1:TTreeNode;
    s0,s1:string;
    i1,i2,aux1:integer;
    remove1:array[1..200,1..3] of byte;
    tot_remove:byte;
    bool1:boolean;

begin
  if (ListaArquivos.Selected=nil) then exit;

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
        if (arr_canais[i1,1]=aux1) then
        begin
          for i2:=i1+1 to Total_Canais do
            if (arr_canais[i2,1]=aux1) and (arr_canais[i1,2]=arr_canais[i2,2]) then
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
            arr_canais[i2]:= arr_canais[i2+1];

          dec(Total_Canais);
          for i2:=1 to tot_remove do
          begin
            if i2>=i1 then dec(remove1[i2,2]);
            if (remove1[i2,3]>remove1[i1,2]) then dec(remove1[i2,3]);
          end;
        end;

        for i1:=1 to tot_remove do
          for i2:=1 to Total_Canais_Plotar do
            if Canais_Plotar[i2,2]=remove1[i1,1] then
            begin
              Canais_Plotar[i2,2]:=remove1[i1,3];
              break;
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
      if (arr_canais[i1,1]=(node0.index+1)) and (arr_canais[i1,2]=(node1.index+1)) then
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




{****************************************************************************}
{****************************************************************************}
{     rotinas para apenas definir as cores dos graficos                      }
{****************************************************************************}
{****************************************************************************}


procedure TConfigurar_Grafico.CorCurva1Click(Sender: TObject);
var i1:integer;
begin
  i1:=(Sender as TStaticText).tag;
  case i1 of
    1 :ColorDialog1.Color:=CorCurva1.Color;
    2 :ColorDialog1.Color:=CorCurva2.Color;
    3 :ColorDialog1.Color:=CorCurva3.Color;
    4 :ColorDialog1.Color:=CorCurva4.Color;
    5 :ColorDialog1.Color:=CorCurva5.Color;
    6 :ColorDialog1.Color:=CorCurva6.Color;
    7 :ColorDialog1.Color:=CorCurva7.Color;
    8 :ColorDialog1.Color:=CorCurva8.Color;
    9 :ColorDialog1.Color:=CorCurva9.Color;
    10:ColorDialog1.Color:=CorCurva10.Color;
    11:ColorDialog1.Color:=CorCurva11.Color;
    12:ColorDialog1.Color:=CorCurva12.Color;
    13:ColorDialog1.Color:=CorCurva13.Color;
    14:ColorDialog1.Color:=CorCurva14.Color;
    15:ColorDialog1.Color:=CorCurva15.Color;
    16:ColorDialog1.Color:=CorCurva16.Color;
  end;

  if ColorDialog1.Execute then
  begin
    case i1 of
      1:CorCurva1.Color:=ColorDialog1.Color;
      2:CorCurva2.Color:=ColorDialog1.Color;
      3:CorCurva3.Color:=ColorDialog1.Color;
      4:CorCurva4.Color:=ColorDialog1.Color;
      5:CorCurva5.Color:=ColorDialog1.Color;
      6:CorCurva6.Color:=ColorDialog1.Color;
      7:CorCurva7.Color:=ColorDialog1.Color;
      8:CorCurva8.Color:=ColorDialog1.Color;
      9:CorCurva9.Color:=ColorDialog1.Color;
      10:CorCurva10.Color:=ColorDialog1.Color;
      11:CorCurva11.Color:=ColorDialog1.Color;
      12:CorCurva12.Color:=ColorDialog1.Color;
      13:CorCurva13.Color:=ColorDialog1.Color;
      14:CorCurva14.Color:=ColorDialog1.Color;
      15:CorCurva15.Color:=ColorDialog1.Color;
      16:CorCurva16.Color:=ColorDialog1.Color;
    end;
    grafico.grafico_sel[i1].CorGrafico:=ColorDialog1.color;
  end;
end;

{****************************************************************************}
{    fim das rotinas de definicao das cores dos graficos                          }
{****************************************************************************}
Const
  CoresRegiaoGrafico:array [1..MAX_CANAIS_DISPLAY] of integer =
        ($444444,$555555,$666666,$777777,$888888,$999999,$AAAAAA,$999000,
         $772200,$994400,$AA4400,$CC3322,$FF3322,$FF7700,$FFF333,$44FF44);


procedure TConfigurar_Grafico.ColocarCorCurva(Sender: TObject; Canal1:integer);
var aux1:integer;
begin
  aux1:=grafico.grafico_sel[canal1].CorGrafico;
  case canal1 of
    1 :CorCurva1.Color :=aux1;
    2 :CorCurva2.Color :=aux1;
    3 :CorCurva3.Color :=aux1;
    4 :CorCurva4.Color :=aux1;
    5 :CorCurva5.Color :=aux1;
    6 :CorCurva6.Color :=aux1;
    7 :CorCurva7.Color :=aux1;
    8 :CorCurva8.Color :=aux1;
    9 :CorCurva9.Color :=aux1;
    10:CorCurva10.Color :=aux1;
    11:CorCurva11.Color:=aux1;
    12:CorCurva12.Color:=aux1;
    13:CorCurva13.Color:=aux1;
    14:CorCurva14.Color:=aux1;
    15:CorCurva15.Color:=aux1;
    16:CorCurva16.Color:=aux1;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.ColocarCorGrafico(Sender: TObject; Graf1,Canal1:integer);
var aux1:integer;
    s1:string;

begin
  if graf1=0 then
  begin
    aux1:=Configurar_Grafico.Color;
    s1:='';
  end
  else
  begin
    str(graf1:2,s1); s1:='  '+s1;
    aux1:=CoresRegiaoGrafico[graf1];
  end;

  case canal1 of
    1 :corGraf1.Color :=aux1;
    2 :corGraf2.Color :=aux1;
    3 :corGraf3.Color :=aux1;
    4 :corGraf4.Color :=aux1;
    5 :corGraf5.Color :=aux1;
    6 :corGraf6.Color :=aux1;
    7 :corGraf7.Color :=aux1;
    8 :corGraf8.Color :=aux1;
    9 :corGraf9.Color :=aux1;
    10:corGraf10.Color :=aux1;
    11:corGraf11.Color:=aux1;
    12:corGraf12.Color:=aux1;
    13:corGraf13.Color:=aux1;
    14:corGraf14.Color:=aux1;
    15:corGraf15.Color:=aux1;
    16:corGraf16.Color:=aux1;
  end;
  case canal1 of
    1 :corGraf1.Caption :=s1;
    2 :corGraf2.Caption :=s1;
    3 :corGraf3.Caption :=s1;
    4 :corGraf4.Caption :=s1;
    5 :corGraf5.Caption :=s1;
    6 :corGraf6.Caption :=s1;
    7 :corGraf7.Caption :=s1;
    8 :corGraf8.Caption :=s1;
    9 :corGraf9.Caption :=s1;
    10:corGraf10.Caption :=s1;
    11:corGraf11.Caption:=s1;
    12:corGraf12.Caption:=s1;
    13:corGraf13.Caption:=s1;
    14:corGraf14.Caption:=s1;
    15:corGraf15.Caption:=s1;
    16:corGraf16.Caption:=s1;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.AtualizarCoresGraficos(Sender: TObject);
var i1:integer;
begin
{  if Total_Canais_Plotar=0 then
  begin
    Total_Canais_Plotar:=1;
    Canais_Plotar[1,1]:=1;
    Canais_Plotar[1,2]:=0;
  end;                      }

  for i1:=1 to MAX_CANAIS_DISPLAY do
    ColocarCorGrafico(Sender,Canais_Plotar[i1,1],i1);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.MaisGraficosClick(Sender: TObject);
var
  aux1:byte;
begin
  if (Total_Canais_plotar>=MAX_CANAIS_DISPLAY)  then exit;

  if Total_Canais_Plotar=0 then aux1:=0 else aux1:=Canais_Plotar[Total_Canais_Plotar,1];

  inc(Total_Canais_Plotar);
  Canais_Plotar[Total_Canais_Plotar,1]:=aux1+1;
  AtualizarCoresGraficos(sender);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.MenosGraficosClick(Sender: TObject);
var i1,i2,graf1:integer;
begin
  if Total_Canais_Plotar<1 then exit;
  if Canais_Plotar[Total_Canais_Plotar,1]=1 then exit;

  i1:=ListaGraficos.Row+1;
  if i1>Total_Canais_Plotar then i1:=Total_Canais_Plotar;
  if i1<1 then i1:=1;
  graf1:=Canais_Plotar[i1,1];

  i1:=1;
  repeat
    if (Canais_Plotar[i1,1]=graf1) then
    begin
      for i2:=i1 to Total_Canais_Plotar-1 do Canais_Plotar[i2]:=Canais_Plotar[i2+1];

      Canais_Plotar[Total_Canais_Plotar,1]:=0;
      Canais_Plotar[Total_Canais_Plotar,2]:=0;
      ListaGraficos.Cells[0,Total_Canais_Plotar-1]:='';

      if (Total_Canais_Plotar>1) then dec(Total_Canais_Plotar);
    end
    else inc(i1);
  until (Canais_Plotar[Total_Canais_Plotar,1]=1) or (i1>Total_Canais_plotar);


  for i1:=1 to Total_Canais_Plotar do
    if Canais_Plotar[i1,1]>graf1 then dec(Canais_Plotar[i1,1]);

  if Total_Canais_Plotar=0 then Total_Canais_Plotar:=1;
  if ListaGraficos.Row >= Total_Canais_Plotar then ListaGraficos.Row:=Total_Canais_Plotar-1;

  AtualizarCoresGraficos(Sender);

end;

{****************************************************************************}

procedure TConfigurar_Grafico.MaisCanaisClick(Sender: TObject);
var i1,Graf1:integer;
begin
  graf1:=ListaGraficos.row+1;
  if (graf1>Total_Canais_Plotar) then exit;

  if grafico.sobrepoe_graficos then
  begin
    Ultima_selecao_ok:=false;
    grafico.sobrepoe_graficos:=false;
    Separar.Down:=true;
  end;


  if Total_Canais_Plotar<MAX_CANAIS_DISPLAY then inc(Total_Canais_Plotar);

  for i1:=Total_Canais_Plotar downto Graf1+1 do
  begin
    Canais_Plotar[i1]:=Canais_Plotar[i1-1];
    ListaGraficos.Cells[0,i1-1]:=ListaGraficos.Cells[0,i1-2];
  end;

  Canais_Plotar[graf1,2]:=0;
  ListaGraficos.Cells[0,graf1-1]:='';

  AtualizarCoresGraficos(Sender);

end;

{****************************************************************************}

procedure TConfigurar_Grafico.MenosCanaisClick(Sender: TObject);
var
  i1,i2,graf1:integer;
begin
  graf1:=ListaGraficos.row+1;
  if (graf1>Total_Canais_Plotar) then exit;

  if (Total_Canais_Plotar=1) then
  begin
    Canais_Plotar[1,2]:=0;
    ListaGraficos.Cells[0,0]:='';
  end
  else
  begin
    i2:=0;
    for i1:=1 to Total_Canais_Plotar do
      if Canais_Plotar[i1,1]=Canais_Plotar[graf1,1] then inc(i2);

    if i2>1 then
    begin
      for i1:=graf1 to Total_Canais_Plotar-1 do
      begin
        Canais_Plotar[i1]:=Canais_Plotar[i1+1];
        ListaGraficos.Cells[0,i1-1]:=ListaGraficos.Cells[0,i1];
        ListaGraficos.Cells[1,i1-1]:=ListaGraficos.Cells[1,i1];
      end;

      Canais_Plotar[Total_Canais_Plotar,1]:=0;
      Canais_Plotar[Total_Canais_Plotar,2]:=0;
      ListaGraficos.Cells[0,Total_Canais_Plotar-1]:='';
      dec(Total_Canais_Plotar);
    end;
  end;

  if ListaGraficos.Row >= Total_Canais_Plotar then ListaGraficos.Row:=Total_Canais_Plotar-1;
  AtualizarCoresGraficos(Sender);

end;


{****************************************************************************}

function TConfigurar_Grafico.PrepararListaFinal(Sender: TObject):boolean;
var i1,i2,tot1:integer;
    node1:TTreeNode;
    s0,s1:string;
    mx_can:array[1..MAX_CANAIS_DISPLAY] of byte;
begin
  EliminarEspacosClick(Sender);
  if (Total_Canais=0) then
  begin
    tot1:=ListaArquivos.Items.Count;
    for i1:=1 to tot1 do
    begin
      node1:=ListaArquivos.Items[i1-1];
      if (node1.HasChildren) and (node1.Level=0) then
      begin
        s1:=node1.Text;
        PrepararDescricao(s1);
        for i2:= 1 to node1.Count do
        begin
          s0:=s1+node1.item[i2-1].text;
          IncluirCanal(Sender,s0,i1,i2);
        end;
      end;
    end;
    Total_Canais_Plotar:=1;
    Canais_Plotar[1,1]:=1;
    Canais_Plotar[1,2]:=1;
    ListaGraficos.Cells[0,0]:=ListaCanais.Items.Strings[0];
  end;
  if Canais_Plotar[1,2]=0 then Canais_Plotar[1,2]:=1;


  for i1:=1 to MAX_CANAIS_DISPLAY do mx_can[i1]:=0;
  for i1:=1 to Total_Canais_Plotar do inc(mx_can[canais_plotar[i1,1]]);
  tot1:=0;
  for i1:=1 to Total_Canais_Plotar do
    if (mx_can[i1]>0) then inc(tot1);

    
  if ncol.Value*nlin.Value< tot1 then
  begin
    grafico.linhas:=tot1;
    grafico.colunas:=1;
  end
  else
  begin
    grafico.linhas:=nlin.Value;
    grafico.colunas:=ncol.Value;
  end;
  PrepararListaFinal:=true;
end;



{****************************************************************************}

procedure TConfigurar_Grafico.BotaoOKClick(Sender: TObject);

begin
  if total_arquivos=0 then Mensagem_Erro(990,'Nenhum arquivo foi selecionado.','')
  else
  begin

    PrepararListaFinal(Sender);

    Configurar_Grafico.ModalResult:=mrOk;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.EliminarEspacosClick(Sender: TObject);
var i1,i2,tot1,last1:integer;
begin
  if Total_Canais_Plotar=1 then exit;
  tot1:=Total_Canais_Plotar;
  for i1:=tot1 downto 2 do              { elimino espacos em branco }
    if Canais_Plotar[i1,2]=0 then
    begin
      for i2:=i1 to Total_Canais_Plotar-1 do
      begin
        Canais_Plotar[i2]:=Canais_Plotar[i2+1];
        ListaGraficos.Cells[0,i2-1]:=ListaGraficos.Cells[0,i2];
      end;
      Canais_Plotar[Total_Canais_plotar,1]:=0;
      Canais_Plotar[Total_Canais_plotar,2]:=0;
      ListaGraficos.Cells[0,Total_Canais_plotar-1]:='';
      dec(Total_Canais_Plotar);
    end;

  { acerto para eliminar graficos em branco }

  if Total_Canais_Plotar>1 then
  begin
    Canais_Plotar[1,1]:=1;
    last1:=1;
    for i1:=2 to Total_Canais_Plotar do
    begin
      if Canais_Plotar[i1,1]>last1 then
      begin
        if Canais_Plotar[i1,1]>(last1+1) then
        begin
          tot1:=Canais_Plotar[i1,1]-(last1+1);
          for i2:=i1 to Total_Canais_PLotar do
            Canais_Plotar[i1,2]:=Canais_Plotar[i2,1]-tot1;
        end;

        last1:=Canais_Plotar[i1,1];
      end;
    end;
  end;
  if Total_Canais_Plotar=0 then Total_Canais_Plotar:=1;

  AtualizarCoresGraficos(Sender);

end;

{****************************************************************************}
{****************************************************************************}
{ rotinas drag and drop }
{****************************************************************************}
{****************************************************************************}

procedure TConfigurar_Grafico.ListaCanaisDragOver(Sender, Source: TObject;
  X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept:= (Source is TTreeView) or (Source is TListBox);
end;


procedure TConfigurar_Grafico.ListaCanaisDragDrop(Sender, Source: TObject;
  X, Y: Integer);

var pt1:TPoint;
    i1,i2,n0,n1:integer;
    bt1,bt2,bt3:byte;
    s1:string;

begin
  if (Source is TTreeview) then AdicionaCanaisClick(Sender)
  else
  begin
    if (Source is TListBox) then
    begin
      pt1.x:=x;
      pt1.y:=y;
      n1:=ListaCanais.ItemAtPos(pt1,true);  // posicao de destino
      if n1>=0 then { mover na lista }
      begin
        n0:=ListaCanais.ItemIndex;         // posicao de origem
        if (n0>=0) and (n1<>n0) then
        begin
//          tot1:=ListaCanais.Items.Count;

          bt1:=arr_canais[n0+1,1];  bt2:=arr_canais[n0+1,2];  bt3:=arr_canais[n0+1,3];

          // remover o elemento a ser movido da lista interna e da lista visual

          s1:=ListaCanais.Items[n0];
          ListaCanais.Items.Delete(n0);

          for i1:=n0+1 to total_canais-1 do
          begin
            arr_canais[i1]:=arr_canais[i1+1];

            // acerto a lista de canais a plotar
            for i2:=1 to Total_Canais_plotar do
              if Canais_plotar[i2,2]=(i1+1) then
              begin
                Canais_plotar[i2,2]:=i1;
                break;
              end;
          end;
          dec(total_canais);

          if n1>n0 then dec(n1);

          // incluir o elemento na nova posicao nas duas listas

          ListaCanais.Items.insert(n1,s1);
          inc(Total_Canais);

          for i1:=total_Canais downto n1+2 do
          begin
            arr_canais[i1]:=arr_canais[i1-1];

            // acerto a lista de canais a plotar
            for i2:=1 to Total_Canais_plotar do
              if Canais_plotar[i2,2]=(i1-1) then
              begin
                Canais_plotar[i2,2]:=i1;
                break;
              end;
          end;

          arr_canais[n1+1,1]:=bt1;  arr_canais[n1+1,2]:=bt2;   arr_canais[n1+1,3]:=bt3;

          // verificar se o elemento a ser movido esta na lista de canais a plotar
          for i1:=1 to Total_Canais_Plotar do
            if Canais_Plotar[i1,2]=(n0+1) then Canais_Plotar[i1,2]:= (n1+1);

        end;
      end;
    end;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.AdicionarCanaisSelecionados(Sender:TObject; GrIni:integer;inc1,Newg:boolean);
var i1,i2,gr1,sv1:integer;
begin
 // if GrIni=0 then GrIni:=1;

  sv1:=Total_Canais_plotar;
  if GrIni=0 then gr1:=1 else
  begin
    for i1:=1 to GrIni-1 do
      if Canais_Plotar[i1,2]=0 then
      begin
        GrIni:=i1;
        break;
      end;

    if inc1 and (Canais_Plotar[GrIni,2]>0) then
    begin
      if Total_Canais_Plotar<MAX_CANAIS_DISPLAY then
      begin
        i2:=0;
        for i1:=1 to MAX_CANAIS_DISPLAY do
          if Canais_Plotar[i1,2]>0 then inc(i2) else break;
        if (GrIni<=i2) then GrIni:=i2+1;

        if GrIni>1 then gr1:=Canais_Plotar[GrIni-1,1] else gr1:=1;
      end;
      ListaGraficos.row:=GrIni-1;
    end
    else gr1:=Canais_Plotar[GrIni,1];

    if newg then inc(gr1);
    if gr1>MAX_CANAIS_DISPLAY then gr1:=MAX_CANAIS_DISPLAY;
  end;


//  if GrIni>Total_Canais_Plotar then grIni:=Total_Canais_Plotar;
  if GrIni>MAX_CANAIS_DISPLAY then grIni:=MAX_CANAIS_DISPLAY;

  for i1:=1 to ListaCanais.items.count do
    if ListaCanais.Selected[i1-1] then
    begin
      if (Canais_Plotar[GrIni,1]=0) then
      begin
        if not grafico.sobrepoe_graficos then inc(gr1)
        else if (gr1=0) then gr1:=1;

        Canais_Plotar[GrIni,1]:=gr1;
        inc(Total_Canais_Plotar);
      end;
      Canais_Plotar[GrIni,2]:=i1;
      ListaGraficos.Cells[0,GrIni-1]:=ListaCanais.Items.Strings[i1-1];

      gr1:=Canais_Plotar[GrIni,1];
      inc(GrIni);

      if GrIni>MAX_CANAIS_DISPLAY then break;
    end;
  if sv1<>Total_Canais_Plotar then AtualizarCoresGraficos(Sender);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.IncluirCanaisSelecionados(Sender:TObject; GrIni:integer);
var i1,i2,tot1,gr1:integer;

    sv_Total:byte;
    sv_Canais:type_lista_graficos;



begin
  if ListaCanais.items.count=0 then exit;

  sv_Total:=Total_Canais_Plotar;
  sv_Canais:=Canais_Plotar;

  if GrIni=0 then gr1:=1 else gr1:=Canais_Plotar[GrIni,1];

  if GrIni>=Total_Canais_Plotar then grIni:=Total_Canais_Plotar
  else
  begin

    tot1:=0;
    for i1:=1 to ListaCanais.items.count do
      if ListaCanais.Selected[i1-1] then inc(tot1);

    if tot1>0 then
    begin

      for i1:=Total_Canais_Plotar downto grIni do
      begin
        i2:=i1+tot1;
        if i2<= MAX_CANAIS_DISPLAY then
        begin
          Canais_Plotar[i2]:=Canais_Plotar[i1];
          ListaGraficos.Cells[0,i2]:=ListaGraficos.Cells[0,i1];
        end;
        ListaGraficos.Cells[0,i1]:='';
        Canais_Plotar[i1,2]:=0;

      end;
      Total_Canais_plotar:=Total_canais_Plotar+tot1;
      if Total_Canais_plotar>MAX_CANAIS_DISPLAY then Total_Canais_plotar:=MAX_CANAIS_DISPLAY;
    end;
  end;

  for i1:=1 to ListaCanais.items.count do
    if ListaCanais.Selected[i1-1] then
    begin
      Canais_Plotar[GrIni,1]:=gr1;
      inc(Total_Canais_Plotar);

      Canais_Plotar[GrIni,2]:=i1;
      ListaGraficos.Cells[0,GrIni-1]:=ListaCanais.Items.Strings[i1-1];
      inc(GrIni);

//      if not grafico.sobrepoe_graficos then inc(gr1);

      if GrIni>MAX_CANAIS_DISPLAY then break;
    end;


  if sv_total<>Total_Canais_Plotar then AtualizarCoresGraficos(Sender);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.ListaGraficosDragOver(Sender,
  Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);

var cel1:TGridCoord;
begin
  cel1:=ListaGraficos.MouseCoord(x,y);
  if (cel1.x<0) or (cel1.y<0) then exit;   { row, col }
  Accept:=( (Source is TListBox) or (Source is TTreeview))  //  or((Source is TStringGrid) and ((cel1.y)=ListaGraficos.Row)))
           and ((cel1.y+1)<=(Total_Canais_Plotar+1));
end;

{****************************************************************************}

procedure TConfigurar_Grafico.ListaGraficosDragDrop(Sender,
  Source: TObject; X, Y: Integer);
var cel1:TGridCoord;
    GrIni,sav1,i1:integer;

begin
  cel1:=ListaGraficos.MouseCoord(x,y);
  if (cel1.x<0) or (cel1.y<0) then exit;    { x:col; y:row }

  if ((Source is TTreeView) or (Source is TListBox)) then
  begin
    if (Source is TTreeview) then
    begin
      for i1:=1 to Total_Canais do ListaCanais.Selected[i1-1]:=false;
      sav1:=Total_Canais+1;
      AdicionaCanaisClick(Sender);
      for i1:=sav1 to Total_Canais do ListaCanais.Selected[i1-1]:=true;
    end;

    GrIni:=cel1.y+1;
    For i1:=1 to GrIni do
      if Canais_Plotar[i1,2]=0 then
      begin
        GrIni:=i1;
        break;
      end;

    AdicionarCanaisSelecionados(Sender,GrIni,false,false);
  end
  else
  begin



  end;

end;

{****************************************************************************}

procedure TConfigurar_Grafico.CorGrafDragOver(Sender, Source: TObject; X,
  Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept:= (Source is TTreeView) or (Source is TListBox);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.AdicionarCanaisLista(Sender: TObject);
var sav1,i1:integer;
begin
  for i1:=1 to Total_Canais do ListaCanais.Selected[i1-1]:=false;
  sav1:=Total_Canais+1;
  AdicionaCanaisClick(Sender);
  for i1:=sav1 to Total_Canais do ListaCanais.Selected[i1-1]:=true;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.IncluirCanaisLista(Sender: TObject; canal1:byte);
var i1,graf1,tot1,act1:integer;
    sv1:type_lista_graficos;
    pos_sel:array[1..MAX_CANAIS_DISPLAY] of byte;
    sv_str:array[0..MAX_CANAIS_DISPLAY-1] of string;

begin
  tot1:=0;
  for i1:=1 to ListaCanais.items.count do
    if ListaCanais.Selected[i1-1] then
    begin
      inc(tot1);
      pos_sel[tot1]:=i1;
      if tot1>=MAX_CANAIS_DISPLAY then break;
    end;
  if tot1=0 then exit;


  sv1:=Canais_Plotar;
  for i1:=0 to 15 do sv_str[i1]:=ListaGraficos.Cells[0,i1];

  if canal1>Total_Canais_Plotar then
  begin
    graf1:=Canais_Plotar[Total_Canais_Plotar,1];
    if graf1<6 then inc(graf1);
    Canal1:=Total_Canais_Plotar+1;

  end
  else graf1:=Canais_Plotar[canal1,1];

  if canal1+tot1>MAX_CANAIS_DISPLAY then tot1:=MAX_CANAIS_DISPLAY-canal1+1;
  act1:=canal1;
  for i1:=0 to tot1-1 do
  begin
    Canais_Plotar[act1,1]:=graf1;
    Canais_Plotar[act1,2]:=pos_sel[i1+1];
    ListaGraficos.Cells[0,act1-1]:=ListaCanais.Items.Strings[pos_sel[i1+1]-1];
    inc(act1);
    if act1>MAX_CANAIS_DISPLAY then break;
  end;

  for i1:=act1 to MAX_CANAIS_DISPLAY do
  begin
    Canais_Plotar[i1]:=sv1[canal1+i1-act1];
    ListaGraficos.Cells[0,i1-1]:=sv_str[canal1+i1-act1-1];
  end;

  Total_Canais_plotar:=Total_Canais_plotar+tot1;
  if Total_Canais_Plotar>MAX_CANAIS_DISPLAY then Total_Canais_Plotar:=MAX_CANAIS_DISPLAY;
  AtualizarCoresGraficos(Sender);

end;

{****************************************************************************}

procedure TConfigurar_Grafico.CorGrafDragDrop(Sender, Source: TObject; X,Y: Integer);
var i1:integer;
begin
  i1:=(Sender as TStaticText).tag;
  if (Source is TTreeview) then AdicionarCanaisLista(Sender);
  IncluirCanaisLista(Sender,i1);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.BtnTracoCorClick(Sender: TObject);
var i1:integer;
begin
  with CoresTracados do
  begin
    CorFundo:=grafico.CorFundoGrafico;
    CorEscalas:=grafico.CorTexto;
    CorFEscalas:=grafico.CorFundoExterno;
    for i1:=1 to MAX_CANAIS_DISPLAY do
    begin
      CorCurva[i1]:=grafico.grafico_sel[i1].CorGrafico;
      Estilo[i1]:=grafico.grafico_sel[i1].TipoGrafico;
//      Espes[i1]:=grafico.grafico_sel[i1].TipoLinha;
    end;

    ShowModal;

    if modalREsult=mrOk then
    begin
      grafico.CorFundoGrafico:=CorFundo;
      grafico.CorTexto := CorEscalas;
      grafico.CorFundoExterno := CorFEscalas;
      for i1:=1 to MAX_CANAIS_DISPLAY do
      begin
        grafico.grafico_sel[i1].CorGrafico:=CorCurva[i1];
        grafico.grafico_sel[i1].TipoGrafico:=Estilo[i1];
//        grafico.grafico_sel[i1].TipoLinha:=Espes[i1];

      end;


      CorCurva1.Color  :=grafico.grafico_sel[1].CorGrafico;
      CorCurva2.Color  :=grafico.grafico_sel[2].CorGrafico;
      CorCurva3.Color  :=grafico.grafico_sel[3].CorGrafico;
      CorCurva4.Color  :=grafico.grafico_sel[4].CorGrafico;
      CorCurva5.Color  :=grafico.grafico_sel[5].CorGrafico;
      CorCurva6.Color  :=grafico.grafico_sel[6].CorGrafico;
      CorCurva7.Color  :=grafico.grafico_sel[7].CorGrafico;
      CorCurva8.Color  :=grafico.grafico_sel[8].CorGrafico;
      CorCurva9.Color  :=grafico.grafico_sel[9].CorGrafico;
      CorCurva10.Color :=grafico.grafico_sel[10].CorGrafico;
      CorCurva11.Color :=grafico.grafico_sel[11].CorGrafico;
      CorCurva12.Color :=grafico.grafico_sel[12].CorGrafico;
      CorCurva13.Color :=grafico.grafico_sel[13].CorGrafico;
      CorCurva14.Color :=grafico.grafico_sel[14].CorGrafico;
      CorCurva15.Color :=grafico.grafico_sel[15].CorGrafico;
      CorCurva16.Color :=grafico.grafico_sel[16].CorGrafico;
    end;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.BtnGradeClick(Sender: TObject);
begin
  with config_grade do
  begin
    Mostra_Grade.ItemIndex:=grafico.MostraGrade;
    SelTracado.ItemIndex:=grafico.TipoLinhaGrade;
    MostraCor.Color:=grafico.CorGrade;
    GradeSobreGrafico.checked:=grafico.GradeFrente;

    ShowModal;
    if modalResult=mrOk then
    begin
      grafico.MostraGrade:=Mostra_Grade.ItemIndex;
      grafico.TipoLinhaGrade:=SelTracado.ItemIndex;
      grafico.CorGrade:=MostraCor.Color;
      grafico.GradeFrente:=GradeSobreGrafico.checked;
    end;
  end;
end;

//****************************************************************************
procedure TConfigurar_Grafico.Atualizar_BtnIncluir;
begin
  if BtnIncluir.Down then BtnIncluir.Caption:='Incluir' else BtnIncluir.Caption:='Sobrepor';
end;


//****************************************************************************
procedure TConfigurar_Grafico.BtnIncluirClick(Sender: TObject);
begin
  Atualizar_BtnIncluir;
end;

//****************************************************************************
function TConfigurar_Grafico.Configurar_Escalas_Tempo_Freq:boolean;
var tot1,i1:integer;
begin
  Tot1:=0;

  for i1:=1 to Total_Canais_Plotar do
      if Canais_Plotar[i1,1]>tot1 then Tot1:=Canais_Plotar[i1,1];

  Configurar_Escalas_Tempo_Freq:=ConfigurarEscalas.executar(false,Tot1,grafico);
end;



//****************************************************************************
procedure TConfigurar_Grafico.BtnEscalasClick(Sender: TObject);
begin
  case grafico.tipo_arquivo of
    0..4,10,11..17,30,31,32,33,40,41:Configurar_Escalas_Tempo_freq;
    20:with ConfigurarEscalasHistogramas do
       begin
         TotalBandas.Value:=grafico.NBandasHistogramas;
         TipoHisto.ItemIndex:=grafico.TipoHistograma-1;
         TipoTracado1.ItemIndex:=grafico.TipoTracado;
         ShowModal;
         if ModalResult=mrOk then
         begin
           grafico.NBandasHistogramas:=TotalBandas.Value;
           grafico.TipoHistograma:=TipoHisto.ItemIndex+1;
           grafico.TipoTracado:=TipoTracado1.ItemIndex+1;
           if grafico.TipoTracado<1 then Grafico.TipoTracado:=1;
         end;
       end;
//    30,31,32:Configurar_Escalas_Range_Pair(Sender);
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.BtnParamGeraisClick(Sender: TObject);
begin
  with ParametrosGerais do
  begin
    TituloJanela.text:=grafico.TituloJanela;
    Texto_Titulo.text:=grafico.Titulo;
    Fonte_Titulo.ItemIndex:=grafico.FonteTitulo.Fonte;
    Tit_negrito.Checked:=grafico.FonteTitulo.Negrito;
    Tit_Italico.Checked:=grafico.FonteTitulo.Italico;
    Tit_Sublinhado.Checked:=grafico.FonteTitulo.Sublinhado;

    Fonte_Escala.ItemIndex:= grafico.FonteGrafico.Fonte;
    Tamanho_Escala.ItemIndex:=grafico.TamanhoGeralFonte;{FonteGrafico.Tamanho;}
    Esc_negrito.Checked:=grafico.FonteGrafico.Negrito;
    Esc_Italico.Checked:=grafico.FonteGrafico.Italico;
    Esc_Sublinhado.Checked:=grafico.FonteGrafico.Sublinhado;

    CorFundoEscala.Color:=grafico.CorFundoExterno;
    CorTexto.color:=grafico.CorTexto;

    ShowModal;

    if ModalResult=mrOk then
    begin
      grafico.TituloJanela:=TituloJanela.text;
      grafico.Titulo:=Texto_Titulo.text;
      grafico.FonteTitulo.Fonte:=Fonte_Titulo.ItemIndex;
      grafico.FonteTitulo.Negrito:=Tit_negrito.Checked;
      grafico.FonteTitulo.Italico:=Tit_Italico.Checked;
      grafico.FonteTitulo.Sublinhado:=Tit_Sublinhado.Checked;

      grafico.FonteGrafico.Fonte:=Fonte_Escala.ItemIndex;
      grafico.TamanhoGeralFonte:=Tamanho_Escala.ItemIndex;
      grafico.FonteGrafico.Negrito:=Esc_negrito.Checked;
      grafico.FonteGrafico.Italico:=Esc_Italico.Checked;
      grafico.FonteGrafico.Sublinhado:=Esc_Sublinhado.Checked;

      grafico.CorTexto:=CorTexto.color;
      grafico.CorFundoExterno:=CorFundoEscala.Color;
      grafico.CorSombraGrafico:=CorFundoEscala.Color;
    end;
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.BtnLerConfigClick(Sender: TObject);
var reg1:reg_config_grafico;
begin
  if ler_configuracao_grafico(reg1,true) then { acertar novos parametros }
  begin
    grafico:=reg1;
    AtualizarCoresGraficos(sender);
  end;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.BtnSalvarConfigClick(Sender: TObject);
begin
  gravar_configuracao_grafico(grafico,true);
end;

{****************************************************************************}

procedure TConfigurar_Grafico.LimparGraficosClick(Sender: TObject);
var i1,i2:integer;
begin
  for i1:=1 to MAX_CANAIS_DISPLAY do
  begin
    for i2:=1 to 2 do Canais_Plotar[i1,i2]:=0;
    ListaGraficos.Cells[0,i1-1]:='';
  end;
  Total_Canais_Plotar:=1;
  Canais_plotar[1,1]:=1;
  AtualizarCoresGraficos(sender);

end;

{****************************************************************************}

procedure TConfigurar_Grafico.RemontarListas;
var
  i1,i2,i3,tp1,tot1:integer;
  fl1:file;
  h1:ptr_file_head;
  s0,s1,s2:string;
  tt1,tt2:TTreeNode;
  tot_nc:array[1..100] of byte;

begin
  new(h1);
  for i1:=1 to 100 do tot_nc[i1]:=0;


  tot1:=0;
  for i1:=0 to Total_Arquivos-1 do { em cima de variaveis do windows }
  begin
    s0:=arr_Arquivos[i1+1];
    if reset_file(fl1,s0,true) then
    begin
      if ler_header(true,grafico.tipo_arquivo,fl1,h1,s0,tp1) then
      begin
        tt1:=nil;
        tt1:=ListaArquivos.Items.Add(nil,s0);
        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i2:=1 to h1^.nc do
        begin
          str(i2:3,s2); TiraEspacos(s2);
          s2:='('+s1+'.'+s2+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
          tt2:=ListaArquivos.Items.Addchild(tt1,s2);
        end;
        tot_nc[i1+1]:=h1^.nc;
        inc(tot1);
      end;
      close_file(fl1);
    end;
  end;
  dispose(h1);

  for i1:=1 to Total_Canais do
  begin
    if (arr_canais[i1,1]>0) and (arr_canais[i1,1]<=tot1) then
    begin
      i3:=0;
      for i2:=1 to arr_canais[i1,1]-1 do i3:=i3+tot_nc[i2]+1;
      i3:=i3+arr_canais[i1,2];

      s0:=arr_arquivos[arr_canais[i1,1]];
      PrepararDescricao(s0);
      s1:=ListaArquivos.items[i3].text;
      s1:=s0+s1;
      ListaCanais.Items.Add(s1);
    end;
  end;

  for i1:=1 to Total_Canais_Plotar do
    ListaGraficos.Cells[0,i1-1]:=ListaCanais.Items.Strings[Canais_Plotar[i1,2]-1];

end;


procedure TConfigurar_Grafico.FormActivate(Sender: TObject);
var
  s1:string;
  i1:integer;
begin

  if not primeira_vez then
  begin
    LimparListas(Sender,false,false);
    RemontarListas;
  end
  else
  begin
    top:=5;
    left:=5;
  end;

  str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
  str(Total_Canais:2,s1);     InformaTotalCanais.Caption:=s1;

  sobrepor.Down:=grafico.sobrepoe_graficos;
  separar.Down:=not grafico.sobrepoe_graficos;
  ListaGraficos.row:=0;

  AtualizarCoresGraficos(sender);
  for i1:=1 to MAX_CANAIS_DISPLAY do ColocarCorCurva(sender,i1);

  Caption:='Configurar Gráfico ';
  BtnEscalas.Caption:='&Escalas Graf.';

  case grafico.tipo_arquivo of
    0..4:Caption:=Caption+'- Sinal no Tempo';
    10:Caption:=Caption+'- Espectro de Potência';
    11:Caption:=Caption+'- Espectro de Potência Cruzado';
    12:Caption:=Caption+'- Coerência entre Canais';
    13:Caption:=Caption+'- Análise de Ordem';

    20:begin
         Caption:=Caption+'- Histograma';
         BtnEscalas.Caption:='&Tipo Histogram.';
       end;
    30..33:Caption:=Caption+'- Histograma';
  end;
end;

procedure TConfigurar_Grafico.ParamtrosArquivoClick(Sender: TObject);
var node1:TTreeNode;
  s1:string;
begin
  Node1:=ListaArquivos.Selected;
  if node1.Level=1 then node1:=node1.Parent;

  s1:=node1.Text;


  ParametrosArquivoTempo.executar(false,grafico.tipo_arquivo,s1);

end;

procedure TConfigurar_Grafico.ListaGraficosKeyPress(Sender: TObject;
  var Key: Char);

var i1:integer;
begin

  i1:= ord(key);

  primeira_vez := (i1=24);

end;

procedure TConfigurar_Grafico.ListaCanaisMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var pt1:TPoint;
begin
  if ListaCanais.Focused and (Total_Canais>0) then
  begin
    pt1.x:=x;   pt1.y:=y;  pt1:=ListaCanais.ClientToScreen(pt1);
    if Button = mbRight then PopupCanais.Popup ( pt1.X,pt1.y);
  end;
end;

procedure TConfigurar_Grafico.ListaGraficosMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var pt1:TPoint;
begin
  if ListaGraficos.Focused and (Total_Canais_Plotar>0) then
  begin
    pt1.x:=x;   pt1.y:=y;  pt1:=ListaGraficos.ClientToScreen(pt1);
    if Button = mbRight then Popupgraficos.Popup ( pt1.X,pt1.y);
  end;
end;


procedure TConfigurar_Grafico.Removerf1Click(Sender: TObject);
begin
//  primeira_vez := (i1=24);

end;


{****************************************************************************}
procedure TConfigurar_Grafico.BtnSepararTodosClick(Sender: TObject);
var i1:integer;
begin
  for i1:=1 to Total_Canais_Plotar do Canais_Plotar[i1,1]:=i1;

  AtualizarCoresGraficos(Sender);
  Ultima_selecao_ok:=false;
  grafico.sobrepoe_graficos:=false;

end;


{****************************************************************************}

procedure TConfigurar_Grafico.SobreporClick(Sender: TObject);
var i1:integer;
begin
  if grafico.sobrepoe_graficos then exit;

  Ultima_Selecao:=Canais_Plotar;
  Ultima_Selecao_Ok:=true;
  Ultima_Canais_Plotar:=Total_Canais_Plotar;
  for i1:=1 to Total_Canais_Plotar do Canais_Plotar[i1,1]:=1;
  AtualizarCoresGraficos(Sender);
  grafico.sobrepoe_graficos:=true;
end;

{****************************************************************************}

procedure TConfigurar_Grafico.SepararClick(Sender: TObject);
var i1:integer;
begin
  if not grafico.sobrepoe_graficos then exit;

  if (Ultima_Selecao_Ok) then
  begin
    Canais_Plotar:=Ultima_Selecao;
    Total_Canais_Plotar:=Ultima_Canais_Plotar;
    Canais_Plotar:=Ultima_Selecao;
    for i1:=1 to MAX_CANAIS_DISPLAY do
    begin
      if (Canais_Plotar[i1,2]=0) or (Canais_Plotar[i1,2]>Total_Canais) then
      begin
        ListaGraficos.Cells[0,i1-1]:='';
        Canais_Plotar[i1,2]:=0;
      end
      else ListaGraficos.Cells[0,i1-1]:=ListaCanais.Items.Strings[Canais_Plotar[i1,2]-1];
    end;
  end
  else
    for i1:=1 to Total_Canais_Plotar do Canais_Plotar[i1,1]:=i1;

  AtualizarCoresGraficos(Sender);
  Ultima_selecao_ok:=false;
  grafico.sobrepoe_graficos:=false;

end;


procedure TConfigurar_Grafico.nColValueChanged(Sender: TObject; var Value,
  PreviousValue: OleVariant; OutOfRange: WordBool);
begin
  case value of
    1:nlin.Maximum:=16;
    2:nlin.Maximum:=8;
    3:nlin.Maximum:=5;
    4:nlin.Maximum:=4
  end;
end;

end.











