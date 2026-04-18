unit grafico_preparar_FTransf;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Buttons,structure, Grids;

type
  TConfigurar_grafico_FTrans = class(TForm)
    AbrirArquivo: TBitBtn;
    FecharArquivo: TBitBtn;
    RemoveTodos: TBitBtn;
    ListaArquivos: TTreeView;
    LayoutDisplay: TRadioGroup;
    ModoDados: TRadioGroup;
    BotaoOK: TBitBtn;
    BotaoCancela: TBitBtn;
    BtnEscalas: TBitBtn;
    BtnGrade: TBitBtn;
    BtnTracoCor: TBitBtn;
    BtnLerConfig: TBitBtn;
    BtnSalvarConfig: TBitBtn;
    TipoDisplay: TRadioGroup;
    ColorDialog1: TColorDialog;
    SelArquivo1: TOpenDialog;
    Label1: TLabel;
    InformaTotalArquivos: TLabel;
    ModoGrafico: TRadioGroup;
    Panel1: TPanel;
    PreencherAuto: TBitBtn;
    LimparMatriz: TBitBtn;
    MatrizAtual: TListBox;
    CorElem: TGroupBox;
    Cor_Elemento: TEdit;
    AlterarCorElem: TButton;
    GroupBox1: TGroupBox;
    Cor_Fundo: TEdit;
    AlteraCorFundo: TButton;
    TCor1: TStaticText;
    TCor2: TStaticText;
    TCor3: TStaticText;
    TCor4: TStaticText;
    TabControl1: TTabControl;
    DisplayMatriz: TStringGrid;
    BtnParametros: TBitBtn;
    BtnRDn: TSpeedButton;
    BtnRUp: TSpeedButton;
    Label2: TLabel;
    Label3: TLabel;
    BtnCUp: TSpeedButton;
    BtnCDn: TSpeedButton;
    Label4: TLabel;
    BtnAUp: TSpeedButton;
    BTnADn: TSpeedButton;
    procedure BtnEscalasClick(Sender: TObject);
    procedure BtnParametrosClick(Sender: TObject);
    procedure LayoutDisplayClick(Sender: TObject);

    function LerArquivos(Sender: TObject):boolean;
    procedure AbrirArquivoClick(Sender: TObject);
    procedure FecharArquivoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BotaoOKClick(Sender: TObject);
    procedure TipoDisplayClick(Sender: TObject);
    procedure MatrizAtualClick(Sender: TObject);
    procedure AlteraCorFundoClick(Sender: TObject);
    procedure AlterarCorElemClick(Sender: TObject);
    procedure TCorClick(Sender: TObject);
    procedure PreencherAutoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TabControl1Change(Sender: TObject);
    procedure DisplayMatrizDragOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure DisplayMatrizDragDrop(Sender, Source: TObject; X, Y: Integer);
    procedure RemoveTodosClick(Sender: TObject);
    procedure DisplayMatrizSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure LimparMatrizClick(Sender: TObject);
    procedure BtnAClick(Sender: TObject);
    procedure BtnGradeClick(Sender: TObject);
    procedure BtnTracoCorClick(Sender: TObject);
    procedure BtnLerConfigClick(Sender: TObject);
    procedure BtnSalvarConfigClick(Sender: TObject);


  private  { Private declarations }
    procedure Zera_registros;
    procedure Montar_Lista_Arquivos;

    procedure atualizar_campos_sobrepor;
    procedure PreencherAutomatico;
    procedure AcertarMatriz;

  public  { Public declarations }    {preciso manter compatibilidade }

    grafico:reg_config_grafico;

    total_arquivos:byte;          { lista de arquivos }
    Total_Canais:byte;            { lista de canais }
    Total_Canais_Plotar:byte;     { lista de canais a plotar }

    max_lin,max_col: integer_arr128;   // lin:=
    arr_arquivos   :type_lista_arquivos;
    arr_canais     :type_lista_canais; {1:arquivo; 2-canal do arquivo ou linha  3:coluna }
    Canais_Plotar  :type_lista_graficos; { 1:grafico; 2:posicao na lista de canais}

    Primeira_Vez:boolean;

    function executar(init:boolean; var graf1:reg_config_grafico):boolean;

  end;

var
  Configurar_grafico_FTrans: TConfigurar_grafico_FTrans;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis, ParametrosFreq, Grafico_escalas, Grafico_Grade, Graficos_cores;

{$R *.DFM}


//**********************************************************************************************************************
// ok
procedure TConfigurar_Grafico_FTrans.Zera_registros;
var i1,i2:byte;
    s1:string;
begin
  total_arquivos:=0;
  total_canais:=0;

  fillchar(arr_arquivos,sizeof(arr_arquivos),0);
  fillchar(arr_canais,sizeof(arr_canais),0);
  fillchar(max_lin,sizeof(max_lin),0);
  fillchar(max_col,sizeof(max_col),0);
  fillchar(Canais_Plotar,sizeof(Canais_Plotar),0);

  Total_Canais_Plotar:=1;
  for i1:=0 to 3 do
  begin
//    for i2:=1 to 2 do Canais_Plotar[i1+1,i2]:=0;
    for i2:=0 to 3 do
    begin
      if (i1>LayoutDisplay.ItemIndex) or (i2>LayoutDisplay.ItemIndex) then s1:='  ##########' else s1:=' ';
      DisplayMatriz.Cells[i2,i1]:='';
    end;
  end;
  Canais_plotar[1,1]:=1;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.Montar_Lista_Arquivos;
var
  i1,i2:integer;
  tt1,tt2,tt3,tt4:TTreeNode;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  s0,s1,s2:string;
  fok:boolean;

begin
  ListaArquivos.Items.Clear;
  new(h1);
  for i1:=1 to Total_Arquivos do
  begin
    fok:=false;
    s0:=arr_arquivos[i1];
    if reset_file(fl1,s0,true) then
    begin
      if ler_header(true,4,fl1,h1,s0,tp1) then
      begin
        str((i1):1,s1);
        tt1:=nil;
        tt1:=ListaArquivos.Items.Add(nil,s1+'-'+s0);
        tt3:=ListaArquivos.Items.Addchild(tt1,'Colunas - Entradas (Comando)');
        tt2:=ListaArquivos.Items.Addchild(tt1,'Linhas - Saídas (Resposta)');

        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i2:=1 to h1^.nc do
        begin
          str(i2:3,s2); TiraEspacos(s2);
          s2:='('+s1+'.'+s2+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome+' ['+h1^.desc_can[i2].unid+']';
          tt4:=ListaArquivos.Items.Addchild(tt2,s2);
        end;

        str(h1^.nc2:3,s1); TiraEspacos(s1);
        for i2:=1 to h1^.nc2 do
        begin
          str(i2:3,s2); TiraEspacos(s2);
          s2:='('+s1+'.'+s2+') '+h1^.desc_can[64+i2].mnemo+' - '+h1^.desc_can[64+i2].nome+' ['+h1^.desc_can[64+i2].unid+']' ;
          tt4:=ListaArquivos.Items.Addchild(tt3,s2);
        end;
        max_lin[i1]:=h1^.nc;
        max_col[i1]:=h1^.nc2;
        fok:=true;
      end;
      close_file(fl1);
    end;

    if not fok then
    begin
      for i2:=i1+1 to Total_Arquivos do arr_arquivos[i2-1]:=arr_arquivos[i2];
      arr_arquivos[Total_Arquivos]:='';
      dec(Total_arquivos);
    end;
  end;
  dispose(h1);

  str(Total_Arquivos:2,s1);
  InformaTotalArquivos.Caption:=s1;
end;

//**********************************************************************************************************************
//  ok
function TConfigurar_Grafico_FTrans.LerArquivos(Sender: TObject):boolean;
var i1:integer;
begin
  LerArquivos:=true;
  if total_arquivos>=4 then exit;
  LerArquivos:=false;
  with SelArquivo1 do
  begin
    FileName:='*.FRF';
    if execute then
    begin
      for i1:=0 to files.count-1 do { em cima de variaveis do windows }
        if (total_arquivos<4) then
        begin
          inc(total_arquivos);
          arr_arquivos[total_arquivos]:=files.strings[i1];
        end;

      Montar_Lista_Arquivos;
      LerArquivos:=true;
    end;
  end;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_Grafico_FTrans.AcertarMatriz;
var i1,i2,i3,mt1:integer;
    s0,s1:string;
begin
  mt1:=MatrizAtual.ItemIndex; if mt1<0 then mt1:=0;
  for i1:=0 to 3 do
    for i2:=0 to 3 do
    begin
      if (i1>LayoutDisplay.ItemIndex) or (i2>LayoutDisplay.ItemIndex) then s0:='  ##########'
      else
      begin
        i3:=16*mt1 + i1*4 + i2 + 1;
        if (arr_canais[i3,1]>0) and (arr_canais[i3,2]>0)and (arr_canais[i3,3]>0) then
        begin
  //        str(i1:1,s0);
  //        str(i2:1,s1);
          str(arr_canais[i3,2]:2,s0);
          str(arr_canais[i3,3]:2,s1);
          s0:=' (L'+s0+'.C'+s1+')';
          str(arr_canais[i3,1]:2,s1);
          s0:='Arq.'+s1+s0;
        end
        else s0:='';
      end;
      DisplayMatriz.Cells[i2,i1]:=s0;
    end;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_Grafico_FTrans.PreencherAutomatico;
var
  node1:TTreeNode;
  i1,i2,i3,n1,tot1,mt1:integer;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;

begin
  if (total_arquivos=0) then exit;
  if (ListaArquivos.Selected=nil) then n1:=1
  else
  begin
    Node1:=ListaArquivos.Selected;
    while node1.Level<>0 do node1:=node1.Parent;
    n1:=node1.index+1;
  end;

  new(h1);
  if reset_file(fl1,arr_arquivos[n1],true) then
  begin
    if ler_header(true,4,fl1,h1,arr_arquivos[n1],tp1) then
    begin
      if h1^.nc>4 then tot1:=4 else tot1:=h1^.nc;
      mt1:=MatrizAtual.ItemIndex; if mt1<0 then mt1:=0;
      for i1:=1 to LayoutDisplay.ItemIndex+1 do // tot1 do     // linha
        for i2:=1 to LayoutDisplay.ItemIndex+1 do // tot1 do   // coluna
        begin
          i3:=16*mt1 + (i1-1)*4 + i2;
          arr_canais[i3,1]:=n1;
          arr_canais[i3,2]:=i1;
          arr_canais[i3,3]:=i2;
        end;

      AcertarMatriz;
    end;
    close_file(fl1);
  end;
  dispose(h1);
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.AbrirArquivoClick(Sender: TObject);
begin
  LerArquivos(Sender);
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.FecharArquivoClick(Sender: TObject);
var node1:TTreeNode;
    i1:integer;

begin
  if (ListaArquivos.Selected=nil) or (Total_Arquivos=0) then exit;
  if not confirmar_acao('Atenção. Ao remover este arquivo,','','serão excluídas as referências aos seus canais.') then exit;

  Node1:=ListaArquivos.Selected;
  if node1.Level<>0 then node1:=node1.Parent;

  for i1:=1 to 200 do
  begin
    if arr_canais[i1,1]=(node1.Index+1) then
    begin
      arr_canais[i1,1]:=0;
      arr_canais[i1,2]:=0;
      arr_canais[i1,3]:=0;
    end;
    if arr_canais[i1,1]>(node1.Index+1) then dec(arr_canais[i1,1]);
  end;

  if total_arquivos>1 then
  begin
    for i1:=node1.Index+1 to total_arquivos-1 do arr_arquivos[i1]:=arr_arquivos[i1+1];
  end;
  dec(total_arquivos);

  Montar_Lista_Arquivos;
  AcertarMatriz;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.RemoveTodosClick(Sender: TObject);
begin
  if confirmar_acao('Deseja remover todos os arquivos da lista?','',
                  'A lista dos canais selecionados também será inicializada.') then
  begin
    Zera_registros;
    Montar_Lista_Arquivos;
    AcertarMatriz;
  end;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.BtnParametrosClick(Sender: TObject);
var
  node1:TTreeNode;
  n1:integer;
  fl1:file;
  h1:ptr_file_head;
  tp1:integer;
  bool1:boolean;
begin
  if (total_arquivos=0) then exit;
  if (ListaArquivos.Selected=nil) then n1:=1
  else
  begin
    Node1:=ListaArquivos.Selected;
    while node1.Level<>0 do node1:=node1.Parent;
    n1:=node1.index+1;
  end;

  new(h1);
  if reset_file(fl1,arr_arquivos[n1],true) then
  begin
    bool1:= ler_header(true,4,fl1,h1,arr_arquivos[n1],tp1);
    close_file(fl1);
    if bool1 then ParametrosArquivoFreq.Executar(false,15,arr_arquivos[n1]);
  end;
  dispose(h1);
end;

//**********************************************************************************************************************
//  ok
procedure TConfigurar_grafico_FTrans.LayoutDisplayClick(Sender: TObject);
begin
  AcertarMatriz;
  PreencherAutomatico;
end;

//**********************************************************************************************************************
//  ok
procedure TConfigurar_grafico_FTrans.atualizar_campos_sobrepor;
var bool1:boolean;
    i1:integer;
begin
  bool1:= TipoDisplay.ItemIndex=0;
  ModoGrafico.visible:=bool1;
  MatrizAtual.visible:=not bool1;
  for i1 := 1 to 4 do TStaticText(FindComponent('TCor'+IntToStr(i1))).Visible:= not bool1;

  TAbControl1.Tabs.Clear;
  if bool1 then TabControl1.Tabs.Add('Matriz')
  else
  begin
    TabControl1.Tabs.Add('Matriz 1');
    TabControl1.Tabs.Add('Matriz 2');
    TabControl1.Tabs.Add('Matriz 3');
    TabControl1.Tabs.Add('Matriz 4');
  end;
end;
//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.TipoDisplayClick(Sender: TObject);
begin
  atualizar_campos_sobrepor;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.DisplayMatrizDragOver(Sender,Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
var cel1:TGridCoord;
begin
  cel1:=DisplayMatriz.MouseCoord(x,y);
  if (cel1.x<0) or (cel1.y<0) then exit;   // x:col; y:row
  Accept:=((Source is TTreeview)) and (Cel1.X<=LayoutDisplay.ItemIndex) and (Cel1.Y<=LayoutDisplay.ItemIndex);
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.DisplayMatrizDragDrop(Sender,Source: TObject; X, Y: Integer);
var
  cel1:TGridCoord;
  node0,node2:TTreeNode;
  pos1:integer;

begin
  cel1:=DisplayMatriz.MouseCoord(x,y);
  if (cel1.x<0) or (cel1.y<0) or (not (Source is TTreeView)) then exit;    // x:col; y:row

  Node0:=ListaArquivos.Selected;
  Node2:=ListaArquivos.Selected;

  while node0.Level<>0 do node0:=node0.Parent;      // levo para o nivel do arquivo

  pos1:=MatrizAtual.ItemIndex; if pos1<0 then pos1:=0;  // posicao do canal
  pos1:=pos1*16+cel1.y*4+cel1.x+1;

  if (Node2.Level=2) then
  begin
    if (Node2.Parent.index=0) then    // coluna
    begin
      arr_canais[pos1,3]:=Node2.index+1;
      if (node0.index+1)<>arr_canais[pos1,1] then arr_canais[pos1,2]:=1;
    end
    else
    begin
      arr_canais[pos1,2]:=Node2.index+1;
      if (node0.index+1)<>arr_canais[pos1,1] then arr_canais[pos1,3]:=1;
    end;
  end
  else
  begin
    arr_canais[pos1,2]:=1;
    arr_canais[pos1,3]:=1;
  end;

  arr_canais[pos1,1]:=node0.index+1;
  AcertarMatriz;

end;

//**********************************************************************************************************************
//  ok
procedure TConfigurar_grafico_FTrans.DisplayMatrizSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
var n1:integer;
begin
  n1:=ARow*4+ACol+1;
  Cor_Elemento.Color:=grafico.grafico_sel[n1].CorGrafico;
end;

//**********************************************************************************************************************
//  ok
procedure TConfigurar_grafico_FTrans.TabControl1Change(Sender: TObject);
begin
  if TipoDisplay.ItemIndex<=0 then exit;
  MatrizAtual.ItemIndex:=tabControl1.TabIndex;
  AcertarMatriz;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.PreencherAutoClick(Sender: TObject);
begin
  PreencherAutomatico;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.MatrizAtualClick(Sender: TObject);
begin
//  Cor_Matriz.Color:=grafico.CorMatriz[MatrizAtual.ItemIndex+1];
  tabControl1.TabIndex:=MatrizAtual.ItemIndex;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.LimparMatrizClick(Sender: TObject);
begin
  if confirmar_acao('Deseja Limpar Todos os elementos das Matrizes?','','') then
  begin
    Zera_Registros;
    AcertarMatriz;
  end;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.AlteraCorFundoClick(Sender: TObject);
begin
  ColorDialog1.Color:=grafico.MatrizCorFundo;
  if colordialog1.execute then
  begin
    grafico.MatrizCorFundo:=colordialog1.Color;
    Cor_fundo.Color:=colordialog1.Color;
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.AlterarCorElemClick(  Sender: TObject);
var n1:integer;
begin
  n1:=DisplayMatriz.Row*4+DisplayMatriz.Col+1;
  ColorDialog1.Color:= grafico.grafico_sel[n1].CorGrafico;
  if colordialog1.execute then
  begin
    grafico.grafico_sel[n1].CorGrafico:=colordialog1.Color;
    Cor_Elemento.Color:=colordialog1.Color;
  end;
end;

//**********************************************************************************************************************
// ok
procedure TConfigurar_grafico_FTrans.TCorClick(Sender: TObject);
var i1:integer;
begin
  i1:=(Sender as TStaticText).tag;
  case i1 of
    1 :ColorDialog1.Color:=TCor1.Color;
    2 :ColorDialog1.Color:=TCor2.Color;
    3 :ColorDialog1.Color:=TCor3.Color;
    4 :ColorDialog1.Color:=TCor4.Color;
  end;

  if ColorDialog1.Execute then
  begin
    case i1 of
      1:TCor1.Color:=ColorDialog1.Color;
      2:TCor2.Color:=ColorDialog1.Color;
      3:TCor3.Color:=ColorDialog1.Color;
      4:TCor4.Color:=ColorDialog1.Color;
    end;
    grafico.CorMatriz[i1]:=ColorDialog1.Color;
  end;
end;

//**********************************************************************************************************************
//  ok
function TConfigurar_grafico_FTrans.executar(init:boolean; var graf1:reg_config_grafico):boolean;
begin
  executar:=false;
  grafico:=graf1;
  if init then
  begin
    Zera_Registros;
    grafico.tipo_arquivo:=15;
    grafico.tipo_grafico:=3;
    grafico.EscalaX[1].TipoEscala:=1;
    grafico.EscalaY[1].TipoEscala:=1;
    if not LerArquivos(Self) then exit;
    DisplayMatriz.Row:=0;
    DisplayMatriz.Col:=0;

    ModoDados.ItemIndex:=grafico.tipo_grafico-1;
    TipoDisplay.ItemIndex:=0;
    LayoutDisplay.ItemIndex:=0;
    MatrizAtual.ItemIndex:=0;
  end;

  Montar_Lista_Arquivos;
  AcertarMatriz;

  ShowModal;

  if (ModalResult=MrOk) then graf1:=grafico;
  executar := (ModalResult=MrOk);
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnAClick(Sender: TObject);
var n1,p1,p2,pos1:integer;
begin
  pos1:=MatrizAtual.ItemIndex; if pos1<0 then pos1:=0;  // posicao do canal
  pos1:=pos1*16+DisplayMatriz.Row*4+DisplayMatriz.Col+1;

  p2:=(Sender as TSpeedButton).Tag;
  p1:=p2 div 10;
  p2:=p2 - p1*10;

  n1:=arr_canais[pos1,p1];
  if (p2=1) then
  begin
    case p1 of
      1:if (n1<total_arquivos) then inc(n1);
      2:if (n1<max_lin[arr_canais[pos1,1]]) then inc(n1);
      3:if (n1<max_col[arr_canais[pos1,1]]) then inc(n1);
    end;
  end
  else if (n1>1) then dec(n1);
  if (n1<>arr_canais[pos1,p1]) then
  begin
    arr_canais[pos1,p1]:=n1;
    if (p1=1) then
    begin
      arr_canais[pos1,2]:=1;
      arr_canais[pos1,3]:=1;
    end;
    AcertarMatriz;
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnEscalasClick(Sender: TObject);
var tot1,i1:integer;
begin
  Tot1:=0;
  for i1:=1 to Total_Canais_Plotar do
      if Canais_Plotar[i1,1]>tot1 then Tot1:=Canais_Plotar[i1,1];

  ConfigurarEscalas.executar(false,Tot1,grafico);
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnGradeClick(Sender: TObject);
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

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnTracoCorClick(Sender: TObject);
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
      end;
    end;
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnLerConfigClick(Sender: TObject);
var reg1:reg_config_grafico;
begin
  if ler_configuracao_grafico(reg1,true) then { acertar novos parametros }
  begin
    grafico:=reg1;
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BtnSalvarConfigClick(Sender: TObject);
begin
  gravar_configuracao_grafico(grafico,true);
end;


//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.FormActivate(Sender: TObject);
begin
  Montar_Lista_Arquivos;
  AcertarMatriz;

{
  if not primeira_vez then
  begin
    LimparListas(Sender,false,false);
    RemontarListas;
  end;

  str(Total_Arquivos:2,s1);   InformaTotalArquivos.Caption:=s1;
  }
  with grafico do
  begin
    Cor_Fundo.Color:=MatrizCorFundo;
    atualizar_campos_sobrepor;

    TCor1.Color:=CorMatriz[1];
    TCor2.Color:=CorMatriz[2];
    TCor3.Color:=CorMatriz[3];
    TCor4.Color:=CorMatriz[4];

    DisplayMatriz.Row:=0;
    DisplayMatriz.Col:=0;
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.BotaoOKClick(Sender: TObject);
var i1,i2,i3,n1:integer;

begin
  if total_arquivos=0 then
  begin
    Mensagem_Erro(990,'Nenhum arquivo foi selecionado.','');
    exit;
  end;

  if TipoDisplay.ItemIndex=0 then { modo padrao }
  begin
    Total_Canais:=0;
    Total_Canais_Plotar:=0;
    fillchar(Canais_Plotar,sizeof(Canais_Plotar),0);
    for i1:=0 to layoutDisplay.ItemIndex do
      for i2:=0 to layoutDisplay.ItemIndex do
      begin
        n1:= i1*4+i2+1;
        if (arr_canais[n1,1]>0) and (arr_canais[n1,2]>0) and
           (arr_canais[n1,3]>0) then
        begin
          inc(Total_Canais);
          inc(Total_Canais_Plotar);
          if ModoGrafico.itemIndex=1 then i3:=1 else i3:=Total_Canais_Plotar;
          Canais_Plotar[Total_Canais_Plotar,1]:=i3;
          Canais_Plotar[Total_Canais_Plotar,2]:=n1;
        end;
      end;
  end
  else
  begin
    Total_Canais:=0;
    Total_Canais_Plotar:=0;



  end;

  if total_Canais=0 then
  begin
    Total_canais_Plotar:=1;
    Total_Canais:=1;
    arr_canais[1,1]:=1;
    arr_canais[1,2]:=1;
    arr_canais[1,3]:=1;
    Canais_Plotar[Total_Canais_Plotar,1]:=1;
    Canais_Plotar[Total_Canais_Plotar,2]:=1;
  end;

  Configurar_Grafico_FTrans.ModalResult:=mrOk;

  grafico.sobrepoe_graficos := (ModoGrafico.ItemIndex=1);
  grafico.ModoFTrans:= (TipoDisplay.ItemIndex=1);
  with grafico do
  begin
    linhas :=layoutDisplay.ItemIndex+1;
    colunas:=layoutDisplay.ItemIndex+1;

    for i1:=1 to Total_Canais_Plotar do
      grafico.EscalaY[i1]:=grafico.EscalaY [1];


{
    case layoutDisplay.itemIndex of
      0:begin
          linhas:=1;
          colunas:=1;
        end;
      1:begin
          linhas:=2;
          colunas:=1;
        end;
      2,3,4:begin
              linhas:=layoutDisplay.ItemIndex;
              colunas:=layoutDisplay.ItemIndex;
            end;
    end;  }
  end;
end;

//**********************************************************************************************************************
//
procedure TConfigurar_grafico_FTrans.FormCreate(Sender: TObject);
begin
  grafico:=conf_system^.grafico;
  Zera_Registros;
end;


end.

