unit CONF_IMPRESSORA;


interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,printers, ExtCtrls,  DBCtrls, ToolWin,
  ComCtrls, DdhSizer, Menus;

type
  tipo_opcoes_texto = record
    titulo:string;
    subtit:string;
    folha :string;
    data:string;
    elaborador:string;
    comentario:string;
    obs1:string;
    obs2:string;
    obs3:string;
  end;

  TMeupanel = class(TPanel)
    procedure Invalidate; override;
  end;

  TConfigurar_impressora = class(TForm)
    PrintDialog1: TPrintDialog;
    Panel2: TPanel;
    Panel0: TPanel;
    Image0: TImage;
    ToolBar3: TToolBar;
    arranjo11: TSpeedButton;
    arranjo12: TSpeedButton;
    arranjo13: TSpeedButton;
    arranjo14: TSpeedButton;
    arranjo15: TSpeedButton;
    arranjo16: TSpeedButton;
    arranjo17: TSpeedButton;
    ToolBar4: TToolBar;
    arranjo21: TSpeedButton;
    arranjo22: TSpeedButton;
    arranjo23: TSpeedButton;
    arranjo24: TSpeedButton;
    arranjo25: TSpeedButton;
    arranjo26: TSpeedButton;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    label_top: TLabel;
    label_height: TLabel;
    label_left: TLabel;
    label_width: TLabel;
    edit_top: TEdit;
    edit_height: TEdit;
    edit_width: TEdit;
    edit_left: TEdit;
    GroupBox1: TGroupBox;
    ListBox1: TListBox;
    GroupBox2: TGroupBox;
    ListBox2: TListBox;
    orientacao: TRadioGroup;
    ToolBar1: TToolBar;
    botao_arranjo1: TSpeedButton;
    botao_arranjo2: TSpeedButton;
    botao_arranjo3: TSpeedButton;
    botao_arranjo4: TSpeedButton;
    ToolBar2: TToolBar;
    imprimir: TSpeedButton;
    ToolBar5: TToolBar;
    arranjo31: TSpeedButton;
    arranjo32: TSpeedButton;
    arranjo33: TSpeedButton;
    arranjo34: TSpeedButton;
    arranjo35: TSpeedButton;
    arranjo36: TSpeedButton;
    arranjo37: TSpeedButton;
    arranjo38: TSpeedButton;
    arranjo39: TSpeedButton;
    ToolBar6: TToolBar;
    arranjo41: TSpeedButton;
    arranjo42: TSpeedButton;
    arranjo43: TSpeedButton;
    arranjo44: TSpeedButton;
    arranjo45: TSpeedButton;
    arranjo46: TSpeedButton;
    arranjo47: TSpeedButton;
    arranjo48: TSpeedButton;
    arranjo49: TSpeedButton;
    arranjo410: TSpeedButton;
    Label1: TLabel;
    label_total: TLabel;
    cabecalho1: TImage;
    cabecalho: TCheckBox;
    rodape: TCheckBox;
    button_atualizar: TSpeedButton;
    button_adicionar: TSpeedButton;
    button_remove: TSpeedButton;
    bconfig: TSpeedButton;
    button_margem: TSpeedButton;
    margem1: TCheckBox;
    image_bitmap1: TImage;
    sair: TSpeedButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    AjustarMaximo: TCheckBox;
    procedure AttachSizer(Sender: TObject);
    procedure orientacaoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure imprimirClick(Sender: TObject);
    procedure botao_arranjo1Click(Sender: TObject);
    procedure button_atualizarClick(Sender: TObject);
    procedure button_adicionarClick(Sender: TObject);
    procedure botao_arranjo2Click(Sender: TObject);
    procedure Combinacoes(sender: TObject; tipo:integer);
    procedure BotaoArranjoClick(Sender: TObject);
    procedure botao_arranjo3Click(Sender: TObject);
    procedure botao_arranjo4Click(Sender: TObject);
    procedure button_removeClick(Sender: TObject);
    procedure cabecalhoClick(Sender: TObject);
    procedure poe_cabecalho(MeuCanvas:TCanvas; prt1:boolean);
    procedure FormCreate(Sender: TObject);
    procedure poe_rodape(MeuCanvas:TCanvas; prt1:boolean);
    procedure rodapeClick(Sender: TObject);
    procedure bconfigClick(Sender: TObject);
    procedure button_margemClick(Sender: TObject);
    procedure poe_margem(MeuCanvas:TCanvas; prt1:boolean);
    procedure margem1Click(Sender: TObject);
    procedure ListBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure sairClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }

    procedure Preparar_Janela;
    procedure Limpar_Janela;

  public
    total_graficos:byte;
    janela_atual:byte;
    janela_associada,MDI_associado:array[1..20] of byte;
    arr_painel:array[1..20] of TMeuPanel;
    arr_image:array[1..20] of TImage;
    tipo_distribuicao_atual:integer;
    tipo_distribuicao:byte;
    iXPrinterFactor,
    iYPrinterFactor:single;
    K_Impr_Tela:single;
    top0, left0, right0, bottom0:single;
    barra_ativa:boolean;

    arr_tag:array[0..128] of integer;


    procedure executar;
    { Public declarations }
  end;

var
  Configurar_impressora: TConfigurar_impressora;
  desc_cabecalho:tipo_opcoes_texto;

implementation

uses Grafico_Grade, Janela_grafico, Menu_Principal, Imagem_imprimir,Clipbrd,
  dialogos_uteis, Grafico_Parametros, form_configurar_impr,
  file_io,Fat2Mat_01, config_margens;

{$R *.DFM}

procedure TMeuPanel.invalidate;
var s1:string;
begin
  inherited;
  str(top:5,s1);       Configurar_impressora.edit_top.Text:=s1;
  str(left:5,s1);      Configurar_impressora.edit_left.Text:=s1;
  str(width:5,s1);     Configurar_impressora.edit_width.Text:=s1;
  str(height:5,s1);    Configurar_impressora.edit_height.Text:=s1;
end;

type
  arr4 = array [1..4] of integer; { x1,y1,x2,y2}

var
  window:arr4;
  world:arr4;
  scale_x,scale_y:single;


procedure meu_window(x1,y1,x2,y2:integer);
begin
  window[1]:=x1;   window[2]:=x2;
  window[3]:=y1;   window[4]:=y2;
end;

procedure meu_world(x1,y1,x2,y2:integer);
begin
  world[1]:=x1;   world[2]:=x2;
  world[3]:=y1;   world[4]:=y2;
  scale_x:=(window[2]-window[1])/(x2-x1);
  scale_y:=(window[4]-window[3])/(y2-y1);
end;

procedure meu_line(x1,y1,x2,y2:integer; MeuCanvas:TCanvas);
var ax1,ay1,ax2,ay2:integer;
begin
  with MeuCanvas do
  begin
    ax1:=window[1]+ round(scale_x*(x1-world[1]));
    ax2:=window[1] + round(scale_x*(x2-world[1]));
    ay1:=window[3]+ round(scale_y*(y1-world[3]));
    ay2:=window[3] + round(scale_y*(y2-world[3]));
    moveto(ax1,ay1);
    lineto(ax2,ay2);
  end;
end;

procedure meu_retangulo(x1,y1,x2,y2:integer; MeuCanvas:TCanvas);
var ax1,ay1,ax2,ay2:integer;
begin
  with MeuCanvas do
  begin
    ax1:=window[1]+ round(scale_x*(x1-world[1]));
    ax2:=window[1]+ round(scale_x*(x2-world[1]));
    ay1:=window[3]+ round(scale_y*(y1-world[3]));
    ay2:=window[3]+ round(scale_y*(y2-world[3]));
    rectangle(ax1,ay1,ax2,ay2);
  end;
end;

procedure meu_texto(x1,y1:integer; s1:string; MeuCanvas:TCanvas);
var ax1,ay1:integer;
begin
  with MeuCanvas do
  begin
    ax1:=window[1]+ round(scale_x*(x1-world[1]));
    ay1:=window[3]+ round(scale_y*(y1-world[3]));
    textout(ax1,ay1,s1);
  end;
end;


procedure  TConfigurar_impressora.AttachSizer(Sender: TObject);
var
  s1:string;
  i1,i2:integer;
begin
  TDdhSizerControl.Create (self, Sender as TControl);
  i1:=strtoint(TPanel(sender).caption);
  label_top.Enabled:=true;
  label_left.Enabled:=true;
  label_height.Enabled:=true;
  label_width.Enabled:=true;
  button_remove.enabled:=true;
  button_atualizar.Enabled:=true;
  edit_top.Enabled:=true;
  edit_left.Enabled:=true;
  edit_height.Enabled:=true;
  edit_width.Enabled:=true;
  groupbox4.Enabled:=true;
  str(i1:2,s1);
  str(arr_painel[i1].left:5,s1);    edit_left.text:=s1;
  str(arr_painel[i1].top:5,s1);     edit_top.text:=s1;
  str(arr_painel[i1].width:5,s1);   edit_width.text:=s1;
  str(arr_painel[i1].height:5,s1);  edit_height.text:=s1;
  i2:=janela_associada[i1]-1;
  GroupBox4.Caption:=listbox2.Items[i2];
  listbox2.ItemIndex:=i2;
  janela_atual:=i1;
end;

procedure TConfigurar_impressora.orientacaoClick(Sender: TObject);
var r1:real;
begin
  case Orientacao.ItemIndex of
    0 :begin
         r1:=(printer.PageWidth/printer.PageHeight);
         panel2.Width:=350;
         panel2.Height:=round(350*r1);
         Printer.Orientation := poPortrait;
         r1:=(printer.PageHeight/Panel2.Height) ;
       end;
    1 :begin
         r1:=(printer.PageHeight/printer.PageWidth) ;
         panel2.Width:=round(350*r1);
         panel2.Height:=350;
         Printer.Orientation := poLandscape;
         r1:=(printer.Pagewidth/panel2.Width) ;
       end;
  end;
  iXPrinterFactor:=GetDeviceCaps(Printer.Handle,LOGPIXELSX)/2.54;
  iYPrinterFactor:=GetDeviceCaps(Printer.Handle,LOGPIXELSY)/2.54;
  K_Impr_tela:=r1;
  Combinacoes(Sender,tipo_distribuicao_atual);
end;

procedure TConfigurar_impressora.button_removeClick(Sender: TObject);
var s1:string;
    i1:integer;
begin
  if janela_atual=0 then exit;
  if janela_associada[janela_atual]=0 then exit;
  ListBox1.setfocus;
  for i1:=1 to 20 do     { acertar os elementos acima do selecionado }
    if janela_associada[i1]>janela_associada[janela_atual] then
    begin
      dec(janela_associada[i1]);
    end;
  arr_image[janela_atual].free;
  arr_painel[janela_atual].free;
  listbox2.Items.Delete(janela_associada[janela_atual]-1);
  janela_associada[janela_atual]:=0;
  MDI_associado[janela_atual]:=0;
  dec(total_graficos);
  str(total_graficos,s1);
  label_total.caption:=s1;
  tipo_distribuicao:=0;
end;

procedure TConfigurar_impressora.button_adicionarClick(Sender: TObject);
var
   s1,s2:string;
   i1,i2:integer;

begin
  tipo_distribuicao:=0;
  if Total_graficos>=20 then  exit;
  if Listbox1.ItemIndex<0 then exit;
  ListBox1.setfocus;

  i2:=0;
  for i1:=1 to 20 do
    if janela_associada[i1]=0 then
    begin
      i2:=i1;
      break;
    end;
  if i2=0 then exit;
  inc(Total_Graficos);
  janela_associada[i2]:=Total_Graficos;
  str(i2:2,s1);  tiraEspacos(s1);

  arr_Painel[i2]:=TMeuPanel.create(panel2);
  with arr_Painel[i2] do
  begin
    parent:=panel0.Parent;
    name:='MeuGrafico'+s1;
    width:=Panel0.Width;
    height:=Panel0.Height;
    left:=Panel0.Left;
    top:=panel0.Top;
    enabled:=true;
    visible:=true;
    OnClick:=panel0.OnClick;
    OnExit:=panel0.OnExit;
    OnMouseDown:=panel0.OnMouseDown;
    BorderStyle:=panel0.BorderStyle;
    Caption:=s1;
  end;

  arr_image[i2]:=TImage.create(arr_Painel[i2]);
  with arr_image[i2] do
  begin
    align:=image0.Align;
    parent:=arr_Painel[i2];
    Enabled:=false;
    AutoSize:=true;
    Stretch:=true;
    OnMouseDown:=image0.OnMouseDown;
  end;
  i1:=mainform.MDIChildCount-Listbox1.ItemIndex-1;
  MDI_associado[i2]:=i1;


  if mainform.MDIChildren[i1].Tag=1 then
  begin
    if TMDICHILD(mainform.MDIChildren[i1]).Copiar_grafico(sender,1050,780) then
    begin
      if Clipboard.HasFormat(CF_METAFILEPICT) then
      begin
        arr_Image[i2].Picture.Metafile:=TMetaFile.Create;
        arr_Image[i2].Picture.Metafile.Assign(Clipboard);
      end;
    end;
  end
  else
  begin
    if TFat2MatChild(mainform.MDIChildren[i1]).Copiar_grafico(sender,1050,780) then
    begin
      if Clipboard.HasFormat(CF_METAFILEPICT) then
      begin
        arr_Image[i2].Picture.Metafile:=TMetaFile.Create;
        arr_Image[i2].Picture.Metafile.Assign(Clipboard);
      end;
    end;
  end;
  arr_painel[i2].visible:=true;
  str(Total_Graficos:2,s1);  tiraEspacos(s1);
  s2:=TMDICHILD(mainform.MDIChildren[i1]).Caption;
  ListBox2.Items.Add(s2);
  label_total.caption:=s1;
end;


procedure TConfigurar_impressora.button_margemClick(Sender: TObject);
begin
  with configurar_imprimir_margens do
  begin
    showmodal;
    if configurar_imprimir_margens.ModalResult=mrOk then
    begin
      top0:=edit_superior.Value;
      left0:=edit_esq.value;
      right0:=edit_direita.value;
      bottom0:=edit_inferior.value;
      Combinacoes(Sender,tipo_distribuicao);
    end;
  end;
end;

procedure TConfigurar_impressora.imprimirClick(Sender: TObject);
var
  i1,i2,i3,w1,h1:integer;
  Metaf:TMetaFile;
  auxr1:TRect;
  bool1:boolean;

begin


  if printdialog1.Execute then
  begin

    if Total_Graficos=0 then exit;
    Printer.BeginDoc;
    poe_margem(printer.canvas,true);
    poe_cabecalho(printer.canvas,true);
    poe_rodape   (printer.canvas,true);
    meu_window(0,0,printer.pageWidth,printer.PageHeight);
    meu_world (0,0,panel2.Width,panel2.Height);

    for i1:=1 to Total_Graficos do
    begin
      i2:=0;
      for i3:=1 to 20 do
        if janela_associada[i3]=i1 then
        begin
          i2:=i3;
          break;
        end;
      if i2>0 then
      begin
        w1 := round(scale_x*(arr_painel[i2].width -world[1]));
        h1 := round(scale_y*(arr_painel[i2].height-world[3]));

        Metaf := TMetaFile.Create;
        i3:=MDI_associado[i3];

        if arr_tag[i1]=1 then
          bool1:=TMDICHILD(mainform.MDIChildren[i3]).ler_grafico(sender,MetaF,w1-1,h1-1)
        else
          bool1:=TFat2MatCHILD(mainform.MDIChildren[i3]).ler_grafico(sender,MetaF,w1-1,h1-1);

        if bool1 then
        begin
          auxr1.left  :=window[1] + round(scale_x*(arr_painel[i2].left-world[1]));
          auxr1.top   :=window[3] + round(scale_y*(arr_painel[i2].top -world[3]));
          auxr1.right:= auxr1.Left+w1;
          auxr1.bottom:=auxr1.Top + h1;
          printer.Canvas.Pen.color:=clblack;
          printer.canvas.Rectangle(auxr1.left-1,auxr1.top-1,auxr1.Right+1,auxr1.Bottom+1);
          Printer.Canvas.Draw(auxr1.left,auxr1.top,Metaf);
        end;
        metaf.free;
      end;
    end;
    Printer.EndDoc;

  end;
end;

procedure TConfigurar_impressora.button_atualizarClick(Sender: TObject);
var s1:string;
begin
  if (total_graficos=0) then exit;
  with arr_painel[janela_atual] do
  begin
    top:=strtoint(edit_top.text);  str(top:5,s1);
    edit_top.text:=s1;
    left:=strtoint(edit_left.text);  str(left:5,s1);
    edit_left.text:=s1;
    width:=strtoint(edit_width.text); str(width:5,s1);
    edit_width.text:=s1;
    height:=strtoint(edit_height.text); str(height:5,s1);
    edit_height.text:=s1;
  end;
end;

procedure TConfigurar_impressora.botao_arranjo1Click(Sender: TObject);
begin
  if barra_ativa=true and toolbar3.visible=true then
  begin
    barra_ativa:=not barra_ativa;
  end;

  toolbar3.visible:=barra_ativa;
  toolbar3.top:=45;
  toolbar3.left:=24;
  toolbar4.visible:=false;
  toolbar6.visible:=false;
  toolbar5.visible:=false;
end;

procedure TConfigurar_impressora.botao_arranjo2Click(Sender: TObject);
begin
  if barra_ativa=true and toolbar4.visible=true then
  begin
    barra_ativa:=not barra_ativa;
  end;
  toolbar4.Visible:=barra_ativa;
  toolbar4.left:=72;
  toolbar4.top:=45;
  toolbar3.visible:=false;
  toolbar5.visible:=false;
  toolbar6.visible:=false;
end;

procedure TConfigurar_impressora.botao_arranjo3Click(Sender: TObject);
begin
  if barra_ativa=true and toolbar5.visible=true then
  begin
    barra_ativa:=not barra_ativa;
  end;
  toolbar5.Visible:=barra_ativa;
  toolbar5.left:=96;
  toolbar5.top:=45;
  toolbar3.visible:=false;
  toolbar4.visible:=false;
  toolbar6.visible:=false;

end;

procedure TConfigurar_impressora.botao_arranjo4Click(Sender: TObject);
begin
  if barra_ativa=true and toolbar6.visible=true then
  begin
    barra_ativa:=not barra_ativa;
  end;

  toolbar6.Visible:=barra_ativa;
  toolbar6.top:=45;
  toolbar6.left:=144;
  toolbar3.visible:=false;
  toolbar4.visible:=false;
  toolbar5.visible:=false;

end;

procedure TConfigurar_impressora.rodapeClick(Sender: TObject);
begin
  Combinacoes(Sender,tipo_distribuicao);
end;

procedure TConfigurar_impressora.bconfigClick(Sender: TObject);
var  bitmap1:Tfilename;
begin
  with Configurar_imprimir do
  begin
    edit_titulo.text:=desc_cabecalho.titulo;
    edit_subtitulo.text:=desc_cabecalho.subtit;
    edit_folha.text:=desc_cabecalho.folha;
    edit_data.text:=desc_cabecalho.data;
    edit_elaborador.text:=desc_cabecalho.elaborador;
    edit_obs1.text:=desc_cabecalho.obs1;
    edit_obs2.text:=desc_cabecalho.obs2;
    edit_obs3.text:=desc_cabecalho.obs3;
    edit_comentario.text:=desc_cabecalho.comentario;
    showmodal;
    if ModalResult=mrOk then
    begin
      desc_cabecalho.titulo:=edit_titulo.text;
      desc_cabecalho.subtit:=edit_subtitulo.text;
      desc_cabecalho.folha:=edit_folha.text;
      desc_cabecalho.data:=edit_data.text;
      desc_cabecalho.elaborador:=edit_elaborador.text;
      desc_cabecalho.obs1:=edit_obs1.text;
      desc_cabecalho.obs2:=edit_obs2.text;
      desc_cabecalho.obs3:=edit_obs3.text;
      desc_cabecalho.comentario:=edit_comentario.text;
      bitmap1:=opendialog1.filename;
      if edit_bitmap.text<>'' then
      begin


        image_bitmap1.Picture.LoadFromFile(bitmap1);
      end
      else
      begin
        if not image_bitmap1.Picture.Bitmap.Empty then
          image_bitmap1.Picture.Bitmap.ReleaseHandle;
      end;
    end;
    Combinacoes(Sender,tipo_distribuicao);
  end;
end;

procedure TConfigurar_impressora.margem1Click(Sender: TObject);
begin
  if margem1.checked=true then
  begin
    cabecalho.enabled:=true;
    rodape.enabled:=true;
  end
  else
  begin
    cabecalho.enabled:=false;
    image_bitmap1.Visible:=false;
    rodape.enabled:=false;
  end;

  Combinacoes(Sender,tipo_distribuicao);
end;


procedure TConfigurar_impressora.cabecalhoClick(Sender: TObject);
begin
  if cabecalho.checked then image_bitmap1.visible:=true
  else image_bitmap1.visible:=false;
  bconfig.enabled:=true;
  Combinacoes(Sender,tipo_distribuicao);
end;

procedure TConfigurar_impressora.sairClick(Sender: TObject);
begin
  listbox1.Items.Clear;
  listbox2.Items.Clear;
  close;
end;

procedure TConfigurar_impressora.BotaoArranjoClick(Sender: TObject);
var s1:string;
    i1:integer;
begin
  s1:=(Sender as TSpeedButton).name;
  if s1='arranjo11' then i1:=1
  else if s1='arranjo12' then i1:=2
  else if s1='arranjo13' then i1:=3
  else if s1='arranjo14' then i1:=4
  else if s1='arranjo15' then i1:=5
  else if s1='arranjo16' then i1:=6
  else if s1='arranjo17' then i1:=7
  else if s1='arranjo21' then i1:=8
  else if s1='arranjo22' then i1:=9
  else if s1='arranjo23' then i1:=10
  else if s1='arranjo24' then i1:=11
  else if s1='arranjo25' then i1:=12
  else if s1='arranjo26' then i1:=13
  else if s1='arranjo31' then i1:=14
  else if s1='arranjo32' then i1:=15
  else if s1='arranjo33' then i1:=16
  else if s1='arranjo34' then i1:=17
  else if s1='arranjo35' then i1:=18
  else if s1='arranjo36' then i1:=19
  else if s1='arranjo37' then i1:=20
  else if s1='arranjo38' then i1:=21
  else if s1='arranjo39' then i1:=22
  else if s1='arranjo41' then i1:=23
  else if s1='arranjo42' then i1:=24
  else if s1='arranjo43' then i1:=25
  else if s1='arranjo44' then i1:=26
  else if s1='arranjo45' then i1:=27
  else if s1='arranjo46' then i1:=28
  else if s1='arranjo47' then i1:=29
  else if s1='arranjo48' then i1:=30
  else if s1='arranjo49' then i1:=31
  else if s1='arranjo410' then i1:=32;

  Combinacoes(Sender,i1);
  if i1<8  then Toolbar3.visible:=false;
  if i1<14 then Toolbar4.visible:=false;
  if i1<23 then Toolbar5.visible:=false
  else toolbar6.visible:=false;
end;

procedure TConfigurar_impressora.ListBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  pt1:TPoint;
  bool1:boolean;
  i0,i1,i2:integer;
begin
  ListBox2.SetFocus;
  pt1.x:=x;       pt1.y:=y;
  i1:=listbox2.ItemAtPos(pt1,bool1);
  if i1<0 then exit;
  if bool1 then listbox2.itemindex:=i1;
  if listbox2.itemindex<0 then exit;
  i0:=i1+1;
  i2:=0;
  for i1:=1 to 20 do     { acertar os elementos acima do selecionado }
    if janela_associada[i1]=i0 then
    begin
      i2:=i1;
      break;
    end;
  if i2=0 then exit;
  arr_painel[i2].onclick(arr_painel[i2]);
end;

procedure TConfigurar_impressora.FormCreate(Sender: TObject);
begin
  height:=580;
  top:=30;
  left:=30;
  bconfig.Enabled:=false;
  top0:=0;
  Bottom0:=0;
  Right0:=0;
  Left0:=0;
end;

procedure TConfigurar_impressora.FormClose(Sender: TObject;
  var Action: TCloseAction);
var i1:integer;
begin
   for i1:=1 to Total_Graficos do
   begin
     arr_image[i1].free;
     arr_painel[i1].free;
   end;
end;


procedure TConfigurar_impressora.poe_margem(MeuCanvas:TCanvas; prt1:boolean);
var
  top1,left1,right1,bottom1,x1,y1,x2,y2:integer;
  s1:string;
begin
  top1:=round(top0 * iYPrinterFactor) ;
  left1:=round(left0 * iXPrinterFactor);
  Right1:=round(Right0 * iXPrinterFactor) ;
  Bottom1:=round(Bottom0 * iYPrinterFactor) ;
  if prt1 then
  begin
    x1:=left1;
    y1:=top1;
    x2:=printer.PageWidth - Right1;
    y2:=round(printer.PageHeight*0.995) - Bottom1;
  end
  else
  begin
    x1:=round(left1/ K_Impr_tela);
    y1:=round(top1/ K_Impr_tela);
    x2:=round(panel2.Width - Right1 / K_Impr_tela);
    y2:=round(panel2.Height - Bottom1 / K_Impr_tela);
  end;
  meu_window(x1,y1,x2,y2);
  meu_world(0,0,350,450);
  with MeuCanvas do
  begin
    Pen.Style:=psSolid;
    Pen.Width:=2;
    pen.color:=clwhite;
    Font.Size:=6;
    rectangle(0,0,cabecalho1.width,cabecalho1.height);
    if not margem1.checked then exit;
    pen.color:=clblack;
    meu_line(1,1,349,1,MeuCanvas);
    if prt1  then
    begin
      meu_line(349,1,349,445,MeuCanvas);
      meu_line(349,445,1,445,MeuCanvas);
      meu_line(1,445,1,1,MeuCanvas);
    end
    else
    begin
      meu_line(349,1,349,449,MeuCanvas);
      meu_line(349,449,1,449,MeuCanvas);
      meu_line(1,449,1,1,MeuCanvas);
    end;
  end;
  if prt1  then
  begin
    s1:='Spectra Tecnologia';
    x2:=meucanvas.TextWidth(s1);
    x1:=window[1]+ round(scale_x*(345-world[1]));
    x1:=x1 - x2;
    y1:=window[3]+ round(scale_y*(447-world[3]));
    meuCanvas.TextOut(x1,y1,s1);
  end;
end;

procedure TConfigurar_impressora.poe_rodape(MeuCanvas:TCanvas; prt1:boolean);
var
  s1:string;
begin
  if (not rodape.checked) or (not margem1.checked) then exit;
  with MeuCanvas do
  begin
    pen.style:=pssolid;
    pen.Width:=2;
    pen.color:=clblack;
    meu_line(1,430,349,430,MeuCanvas);
    if not prt1 then Font.Size:=3 else font.size:=8;
    Font.Name:='arial';
    Font.style:=font.Style+[fsbold];
    s1:=desc_cabecalho.comentario;
    meu_texto(4,431,s1,MeuCanvas);
    Font.style:=font.Style-[fsbold];
 end;
end;

procedure TConfigurar_impressora.poe_cabecalho(MeuCanvas:TCanvas; prt1:boolean);
var s1:string;
    top1,left1,x1,y1,x2,w1,h1:integer;
    info:PBitmapInfo;
    Image:Pointer;
    infosize,ImageSize:DWord;

begin
  top1:=round(top0 * iYPrinterFactor) ;
  left1:=round(left0 * iXPrinterFactor);
  if prt1 then
  begin
    x1:=left1;
    y1:=top1;
  end
  else
  begin
    y1:=round(top1/ K_Impr_tela);
    x1:=round(left1/ K_Impr_tela);
  end;
  if (not cabecalho.checked) or (not margem1.checked) then exit;
  with MeuCanvas do
  begin
{imagem}
    if not prt1 then
    begin
      if orientacao.itemindex=0 then
      begin
        image_bitmap1.left:=window[1]+ round(scale_x*(8-world[1]));
        image_bitmap1.top:=window[3]+ round(scale_y*(15-world[3]));
        image_bitmap1.width := round(scale_x*(35-world[1]));
        image_bitmap1.height:=round(scale_x*(35-world[3]));
      end
      else
      begin
        image_bitmap1.left:=window[1]+ round(scale_x*(8-world[1]));
        image_bitmap1.top:=window[3]+ round(scale_y*(8-world[3]));
        image_bitmap1.width := round(scale_x*(30-world[1]));
        image_bitmap1.height:=round(scale_x*(30-world[3]));
      end;
    end
    else
    begin
      if printer.orientation=poPortrait then
      begin
        x1:=window[1]+ round(scale_x*(8-world[1]));
        y1:=window[3]+ round(scale_y*(17-world[3]));
        w1:=round(scale_x*(35-world[1]));
        h1:=round(scale_x*(35-world[3]));
      end
      else
      begin
        x1:=window[1]+ round(scale_x*(5-world[1]));
        y1:=window[3]+ round(scale_y*(8-world[3]));
        w1 := round(scale_x*(40-world[1]));
        h1:=round(scale_x*(30-world[3]));
      end;

      with image_bitmap1.picture.bitmap do
      begin
        if not empty then
        begin
          GetDIBSizes(Handle,InfoSize,ImageSize);
          GetMem(info,InfoSize);
          try
            GetMem(image,ImageSize);
            try
              GetDIB(Handle, Palette,Info^,Image^);
              with info^.bmiHeader do
              begin
                StretchDIBits(Printer.Canvas.Handle,x1,y1,w1,h1,
                                0,0,biWidth,biHeight,Image,Info^,dib_rgb_colors,srccopy);
              end;
            finally
               FreeMem(Image,ImageSize);
            end;
          finally
            FreeMem(info,InfoSize);
          end;
        end;
      end;
    end;

    meu_line(1,66,349,66,MeuCanvas);
    meu_line(50,1,50,66,MeuCanvas);
    meu_line(266,1,266,66,MeuCanvas);
    meu_line(50,30,349,30,MeuCanvas);
    meu_line(266,45,349,45,MeuCanvas);
    Font.Name:='Arial';
    Font.style:=font.Style-[fsbold];
    if prt1 then font.Size:=6 else Font.Size:=3;
    meu_texto(268,7,'Folha:',MeuCanvas);
    meu_texto(268,34,'Data:',MeuCanvas);
    meu_texto(268,47,'Elaborador:',MeuCanvas);

    Font.style:=font.Style+[fsbold];
    if prt1 then Font.Size:=10 else font.Size:=5;
    s1:=desc_cabecalho.titulo;
    x2:=round(meucanvas.TextWidth(s1)/2);
    x1:=window[1]+ round(scale_x*(150-world[1]));
    x1:=x1 - x2;
    y1:=window[3]+ round(scale_y*(3-world[3]));
    meuCanvas.TextOut(x1,y1,s1);

    s1:=desc_cabecalho.subtit;
    x2:=round(meucanvas.TextWidth(s1)/2);
    x1:=window[1]+ round(scale_x*(150-world[1]));
    x1:=x1 - x2;
    y1:=window[3]+ round(scale_y*(13-world[3]));
    meuCanvas.TextOut(x1,y1,s1);

    Font.style:=font.Style-[fsbold];
    if prt1 then Font.Size:=8 else font.Size:=3;
    meu_texto(53,35,desc_cabecalho.obs1,MeuCanvas);
    meu_texto(53,45,desc_cabecalho.obs2,MeuCanvas);
    meu_texto(53,55,desc_cabecalho.obs3,MeuCanvas);
    Font.Style:=Font.Style + [fsbold];
    meu_texto(282,7,desc_cabecalho.folha,MeuCanvas);
    meu_texto(282,34,desc_cabecalho.data,MeuCanvas);
    meu_texto(268,55,desc_cabecalho.elaborador,MeuCanvas);
    Font.Style:=Font.Style - [fsbold];
  end;
end;

procedure TConfigurar_impressora.Combinacoes(Sender: TObject; tipo:integer);
const
arr_total:array[1..32] of byte = (1,2,3,4,4,6,8,3,3,3,3,3,3,4,4,4,4,
                                  4,4,4,4,4,5,5,5,5,5,5,5,5,5,5);
arr_left:array[1..32,1..8] of integer=

 ((20,0,0,0,0,0,0,0),(40,40,0,0,0,0,0,0),(40,40,40,0,0,0,0,0),(40,180,40,180,0,0,0,0),
  (40,40,40,40,0,0,0,0),(40,200,40,200,40,200,0,0),(60,220,60,220,60,220,60,220),(45,45,215,0,0,0,0,0),
  (45,215,45,0,0,0,0,0),(45,180,180,0,0,0,0,0),(45,45,180,0,0,0,0,0),(60,245,60,0,0,0,0,0),
  (60,160,60,0,0,0,0,0),(40,40,40,200,0,0,0,0),(40,40,200,40,0,0,0,0),(40,200,40,40,0,0,0,0),
  (40,40,180,180,0,0,0,0),(40,180,180,40,0,0,0,0),(40,200,40,200,0,0,0,0),(40,230,40,230,0,0,0,0),
  (40,180,180,180,0,0,0,0),(40,40,40,200,0,0,0,0),(40,40,40,130,130,0,0,0),(40,40,255,255,255,0,0,0),
  (40,200,40,157,254,0,0,0),(40,157,255,40,200,0,0,0),(40,210,40,210,40,0,0,0),(40,40,190,40,190,0,0,0),
  (40,155,155,155,155,0,0,0),(40,40,40,40,230,0,0,0),(40,110,110,110,110,0,0,0),(40,40,40,40,245,0,0,0));

arr_top:array[1..32,1..8] of integer=

 ((5,0,0,0,0,0,0,0),(10,220,0,0,0,0,0,0),(10,155,300,0,0,0,0,0),(20,20,230,230,0,0,0,0),
  (10,110,225,335,0,0,0,0),(10,10,150,150,300,300,0,0),(10,10,115,115,230,230,340,340),(20,235,235,0,0,0,0,0),
  (20,20,255,0,0,0,0,0),(20,20,232,0,0,0,0,0),(20,232,20,0,0,0,0,0),(20,20,250,0,0,0,0,0),
  (20,20,250,0,0,0,0,0),(10,140,265,265,0,0,0,0),(10,145,145,305,0,0,0,0),(10,10,180,300,0,0,0,0),
  (10,130,130,290,0,0,0,0),(10,10,160,300,0,0,0,0),(10,10,275,275,0,0,0,0),(25,25,240,240,0,0,0,0),
  (10,10,160,300,0,0,0,0),(10,160,300,10,0,0,0,0),(10,170,325,10,225,0,0,0),(10,225,10,175,330,0,0,0),
  (10,10,345,345,345,0,0,0),(10,10,10,135,135,0,0,0),(10,10,130,130,225,0,0,0),(10,240,240,345,345,0,0,0),
  (10,10,125,240,358,0,0,0),(10,125,240,358,10,0,0,0),(10,10,125,240,360,0,0,0),(10,125,240,360,10,0,0,0));

arr_height:array[1..32,1..8] of integer=
 ((450,0,0,0,0,0,0,0),(200,200,0,0,0,0,0,0),(125,125,125,0,0,0,0,0),(175,175,175,175,0,0,0,0),
  (95,95,95,95,0,0,0,0),(125,125,125,125,125,125,0,0),(90,90,90,90,90,90,90,90),(170,195,195,0,0,0,0,0),
  (195,195,170,0,0,0,0,0),(410,190,190,0,0,0,0,0),(190,190,400,0,0,0,0,0),(220,215,170,0,0,0,0,0),
  (220,215,170,0,0,0,0,0),(115,115,150,150,0,0,0,0),(115,150,150,115,0,0,0,0),(150,150,115,115,0,0,0,0),
  (115,290,130,130,0,0,0,0),(290,130,130,115,0,0,0,0),(256,256,140,140,0,0,0,0),(175,175,175,175,0,0,0,0),
  (410,123,123,123,0,0,0,0),(123,123,123,415,0,0,0,0),(95,95,95,200,200,0,0,0),(200,200,95,95,95,0,0,0),
  (300,300,95,95,95,0,0,0),(95,95,95,300,300,0,0,0),(75,75,75,75,210,0,0,0),(210,75,75,75,75,0,0,0),
  (415,80,80,80,80,0,0,0),(80,80,80,80,430,0,0,0),(428,80,80,80,80,0,0,0),(80,80,80,80,428,0,0,0));

arr_width:array[1..32,1..8] of integer=
 ((310,0,0,0,0,0,0,0),(270,270,0,0,0,0,0,0),(270,270,270,0,0,0,0,0),(106,106,106,106,0,0,0,0),
  (270,270,270,270,0,0,0,0),(95,95,95,95,95,95,0,0),(85,85,85,85,85,85,85,85),(260,95,95,0,0,0,0,0),
  (95,95,260,0,0,0,0,0),(100,110,110,0,0,0,0,0),(100,110,110,0,0,0,0,0),(130,68,250,0,0,0,0,0),
  (68,130,250,0,0,0,0,0),(262,262,105,105,0,0,0,0),(262,105,105,262,0,0,0,0),(105,105,262,262,0,0,0,0),
  (262,90,120,120,0,0,0,0),(90,120,120,262,0,0,0,0),(108,108,105,105,0,0,0,0),(150,77,150,77,0,0,0,0),
  (95,125,125,125,0,0,0,0),(125,125,125,95,0,0,0,0),(50,50,50,170,170,0,0,0),(170,170,50,50,50,0,0,0),
  (100,100,50,50,50,0,0,0),(50,50,50,98,98,0,0,0),(100,100,100,100,255,0,0,0),(255,100,100,100,100,0,0,0),
  (65,145,145,145,145,0,0,0),(145,145,145,145,65,0,0,0),(60,200,200,200,200,0,0,0),(200,200,200,200,60,0,0,0));

var
  i1,i0,i2,x1,x2,y1,y2:integer;
begin
//  ListBox1.SetFocus;
  if tipo<>0 then
  begin
    tipo_distribuicao:=tipo;
    for i1:= 1 to arr_total[tipo] do
    begin
      if i1<=Total_Graficos then
      begin
        x1:=round(round(left0 * iXPrinterFactor)/ K_Impr_tela);
        y1:=round(round(top0 * iYPrinterFactor)/ K_Impr_tela);
        x2:=round(panel2.Width - round(Right0 * iXPrinterFactor)/ K_Impr_tela);
        y2:=round(panel2.Height - round(Bottom0 * iYPrinterFactor)/ K_Impr_tela);
        if cabecalho.Checked then
        begin
          y1:=y1+70;
          y2:=y2-10;
        end;
        if margem1.checked then
        begin
          y2:=y2-10;
        end;

        if rodape.Checked then y2:=y2-20;
        meu_window(x1,y1,x2,y2);
        meu_world(0,0,350,450);
        i0:=0;
        for i2:=1 to 20 do
          if janela_associada[i2]= i1 then
          begin
            i0:=i2;
            break;
          end;

        if i0>0 then
        begin
          arr_painel[i2].left  :=window[1] + round(scale_x*(arr_left[tipo,i1]-world[1]));
          arr_painel[i2].width :=round(scale_x*(arr_width[tipo,i1]-world[1]));
          arr_painel[i2].top   :=window[3] + round(scale_y*(arr_top[tipo,i1]-world[3]));
          arr_painel[i2].height:=round(scale_y*(arr_height[tipo,i1]-world[3]));
        end;
      end;
    end;
    tipo_distribuicao_atual:=tipo;
  end;
  poe_margem(cabecalho1.canvas,false);
  poe_cabecalho(cabecalho1.canvas,false);
  poe_rodape(cabecalho1.canvas,false);
end;

procedure TConfigurar_impressora.BitBtn1Click(Sender: TObject);
var fl1:file;
    s1,s2:shortstring;
    s8:string[8];
    ior,i1,i2:integer;
begin
  SaveDialog1.Title:='Salvar o Layout da Página';
  SaveDialog1.FileName:='*.LAY';
  if SaveDialog1.Execute then
  begin
    s1:= SaveDialog1.FileName;
    s2:=ExtractFileExt(s1);
    if length(s2)=0 then s1:=s1+'.LAY';

    if Rewrite_File(fl1,s1,true) then
    begin
      s8:='LAYOUT01';  blockWrite(fl1,s8,sizeof(s8));  ior:=ioresult;
      if (ior=0) then  blockwrite(fl1,Total_Graficos,sizeof(Total_Graficos));   ior:=ioresult;
      if (ior=0) then
      begin
        for i1:=1 to Total_Graficos do
        begin
          blockwrite(fl1,arr_painel[i1].left,sizeof(arr_painel[i1].left));    ior:=ioresult; if ior<>0 then break;
          blockwrite(fl1,arr_painel[i1].top,sizeof(arr_painel[i1].top));      ior:=ioresult; if ior<>0 then break;
          blockwrite(fl1,arr_painel[i1].width,sizeof(arr_painel[i1].width));  ior:=ioresult; if ior<>0 then break;
          blockwrite(fl1,arr_painel[i1].height,sizeof(arr_painel[i1].height));ior:=ioresult; if ior<>0 then break;
        end;
      end;
      if ior<>0 then mensagem_erro(ior,'Erro aceessando Arquivo:',s1);
      close_file(fl1);
      if ior<>0 then erase_file(s1);
    end;
  end;
end;

procedure TConfigurar_impressora.BitBtn2Click(Sender: TObject);
var fl1:file;
    i1,tot1:byte;
    s1:string;
    s8:string[8];
    ior,left,top,width,height:integer;
begin
  OpenDialog1.Title:='Restaurar o Layout da Página';
  OpenDialog1.FileName:='*.lay';
  if OpenDialog1.Execute then
  begin
    s1:= OpenDialog1.FileName;
    if Reset_File(fl1,s1,true) then
    begin
      blockRead(fl1,s8,sizeof(s8)); ior:=ioresult;
      if ior=0 then
      begin
        if s8='LAYOUT01' then
        begin
          blockread(fl1,Tot1,sizeof(Tot1));  ior:=ioresult;
          if ior<>0 then mensagem_erro(ior,'Erro aceessando Arquivo:',s1)
          else
          begin
            for i1:=1 to tot1 do
              if (i1<=Total_Graficos) then
              begin
                blockread(fl1,left,sizeof(left));    ior:=ioresult; if ior<>0 then break;
                blockread(fl1,top,sizeof(top));      ior:=ioresult; if ior<>0 then break;
                blockread(fl1,width,sizeof(width));  ior:=ioresult; if ior<>0 then break;
                blockread(fl1,height,sizeof(height));ior:=ioresult; if ior<>0 then break;

                arr_painel[i1].Left:=left;
                arr_painel[i1].Top:=top;
                arr_painel[i1].Width:=width;
                arr_painel[i1].Height:=height;

                if i1=janela_atual then
                begin
                  with arr_painel[janela_atual] do
                  begin
                    top:=strtoint(edit_top.text);  str(top:5,s1);
                    edit_top.text:=s1;
                    left:=strtoint(edit_left.text);  str(left:5,s1);
                    edit_left.text:=s1;
                    width:=strtoint(edit_width.text); str(width:5,s1);
                    edit_width.text:=s1;
                    height:=strtoint(edit_height.text); str(height:5,s1);
                    edit_height.text:=s1;
                  end;
                end;
              end;
          end;
        end;
      end;
      close_file(fl1);
    end;
  end;
end;

//------------------------------------------------------------------------------
//------------------------------------------------------------------------------



procedure TConfigurar_impressora.Preparar_Janela;
var i1:integer;
    r1:single;
begin
  barra_ativa:=false;
  image_bitmap1.visible:=false;
  cabecalho.enabled:=false;
  rodape.enabled:=false;
  iXPrinterFactor:=GetDeviceCaps(Printer.Handle,LOGPIXELSX)/2.54;
  iYPrinterFactor:=GetDeviceCaps(Printer.Handle,LOGPIXELSY)/2.54;
  K_Impr_tela:=printer.PageWidth/panel2.Width;
  tipo_distribuicao_atual:=0;
  label_top.Enabled:=false;
  label_left.Enabled:=false;
  label_height.Enabled:=false;
  label_width.Enabled:=false;
  button_remove.enabled:=false;
  button_atualizar.Enabled:=false;
  edit_top.Enabled:=false;
  edit_left.Enabled:=false;
  edit_height.Enabled:=false;
  edit_width.Enabled:=false;
  edit_top.Text:='';
  edit_left.text:='';
  edit_height.text:='';
  edit_width.text:='';
  groupbox4.Enabled:=false;
  ListBox1.Items.Clear;
  for i1:=mainform.MDIChildCount-1 downto 0 do
  begin
    arr_tag[i1]:= mainform.MDIChildren[i1].tag;
    if mainform.MDIChildren[i1].tag=1 then
      ListBox1.Items.Add(TMDICHILD(mainform.MDIChildren[i1]).Caption)
    else
      ListBox1.Items.Add(TFat2MatCHILD(mainform.MDIChildren[i1]).Caption);
  end;
  image0.visible:=false;
  Panel0.visible:=false;
  Total_Graficos:=0;
  for i1:=1 to 20 do
  begin
    janela_associada[i1]:=0;
    MDI_associado[i1]:=0;
  end;
  if Printer.Orientation = poPortrait then orientacao.ItemIndex:=0
  else orientacao.ItemIndex:=1;
  case Orientacao.ItemIndex of
    0 :begin
         r1:=(printer.PageWidth/printer.PageHeight);
         panel2.Height:=450;
         panel2.Width:=round(450*r1);
        end;
    1 :begin
         r1:=(printer.PageHeight/printer.PageWidth);
         panel2.Height:=round(450*r1);
         panel2.Width:=450;
       end;
  end;
  Panel2.visible:=true;

end;

procedure TConfigurar_impressora.Limpar_Janela;
var i1:integer;
begin

  if total_graficos=0 then exit;

//  ListBox1.setfocus;
  Listbox1.Items.Clear;
  Listbox2.Items.Clear;

  for i1:=1 to 20 do
  begin
    if janela_associada[i1]>0 then
    begin
      arr_image[i1].free;
      arr_painel[i1].free;
      MDI_associado[i1]:=0;
      janela_associada[i1]:=0;
    end;
  end;
  janela_atual:=0;
  label_total.caption:='';

end;

procedure TConfigurar_impressora.executar;
begin

  preparar_janela;

  showModal;

  Limpar_Janela;

end;

end.



