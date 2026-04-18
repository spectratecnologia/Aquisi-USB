unit Preparar_Ordem;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Mask, OleCtrls, Buttons,structure,checklst;

type
  TPrepararOrdem = class(TForm)
    NomeArquivo1: TEdit;
    NomeArquivo2: TEdit;
    NumPontosFrame: TComboBox;
    TipoJanela: TComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    CanaisSelecionados: TCheckListBox;
    Label3: TLabel;
    SelecionarTodosCanais: TButton;
    Button1: TButton;
    TotalCanais: TLabel;
    AbrirJanela: TCheckBox;
    CanalRef: TComboBox;
    Bevel1: TBevel;
    Label11: TLabel;
    Label12: TLabel;
    Ordem0: TComboBox;
    Label13: TLabel;
    UnidadeRef: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    ValInicial: TEdit;
    ValFinal: TEdit;
    ValPasso: TEdit;
    Label9: TLabel;
    ndf: TComboBox;
    procedure ChecaArquivo;
    procedure NomeArquivo1DblClick(Sender: TObject);
    procedure NomeArquivo2DblClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SelecionarTodosCanaisClick(Sender: TObject);
    procedure CanaisSelecionadosClickCheck(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ChecaValInicial(Sender: TObject);
    procedure ValInicialKeyPress(Sender: TObject; var Key: Char);
    procedure ChecaValFinal(Sender: TObject);
    procedure ValFinalKeyPress(Sender: TObject; var Key: Char);
    procedure ValPassoKeyPress(Sender: TObject; var Key: Char);
    procedure ChecaValPasso(Sender: TObject);

  private
    val_ini,val_fin,val_pas,dt0:single;
    np0:integer;

    function  MontarListaCanais:boolean;
  public
    { Public declarations }

    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;


  end;

var
  PrepararOrdem: TPrepararOrdem;

implementation

uses file_io,dialogos_uteis, Rotinas_Uteis;

{$R *.DFM}

function TPrepararOrdem.MontarListaCanais:boolean;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1,i2:integer;
  cont1:boolean;
  s1,s2,s3:string;

begin
  with ParametrosCalculo^ do
  begin
    CanalRef.ItemIndex:=-1;
    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,1,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        dt0:=h1^.dt;
        np0:=h1^.np;

        str(h1^.nc:3,s1); TiraEspacos(s1);
        for i1:= 1 to h1^.nc do
        begin
          str(i1:3,s2); TiraEspacos(s2);
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
          CanaisSelecionados.items.Add(s2);
          CanaisSelecionados.Checked[i1-1]:=true;

          CanalRef.Items.Add(s2);

          s3:= h1^.desc_can[i1].unid;   TiraEspacos(s3);
          for i2:=1 to length(s3) do s3[i2]:=UpCase(s3[i2]);

          if CanalRef.ItemIndex=-1 then
          begin
            if (s3='RPM') then
            begin
              CanalRef.ItemIndex:=i1-1;
              UnidadeRef.ItemIndex:=0;
            end
            else
            begin
              if (s3='HZ') then
              begin
                CanalRef.ItemIndex:=i1-1;
                UnidadeRef.ItemIndex:=1;
              end;
            end;

            if (CanalRef.ItemIndex>=0) then
            begin
              CanaisSelecionados.Checked[i1-1]:=false;
              if (UnidadeRef.itemIndex=0) then Val_pas:=50 else val_pas:=1;

              Val_Ini:=round(h1^.desc_can[i1].stat[1]/Val_pas)*val_pas;
              Val_fin:=round(h1^.desc_can[i1].stat[2]/Val_pas)*val_pas;


            end;

          end;

        end;
      end;
      dispose(h1);
    end;
  end;
  MontarListaCanais:=cont1;
end;


procedure TPrepararOrdem.ChecaArquivo;
const ext1:array[1..4] of string[5]=('.RSP','.DRI','.ERR','.COR');
var  fl1:file;
     h1:ptr_file_head;
     tipo1:integer;
begin
  new(h1);
  with ParametrosCalculo^ do
  begin
    infile1:=ChangeFileExt(infile1,'');
    outfile:=infile1;

    with OpenDialog1 do
    begin
      if FilterIndex<1 then FilterIndex:=1;
      if FilterIndex>4 then FIlterIndex:=4;
      infile1:=infile1+ext1[OpenDialog1.FilterIndex];

      if FilterIndex=2 then { drive }
      begin
        if reset_file(fl1,infile1,true) then
          if ler_header(true,1,fl1,h1,infile1,tipo1) then
          begin
            npt_calculo:=h1^.pt_frame;
            Porc_Overlap:=0;
            NumPontosFrame.Enabled:=false;
          end;
      end
      else
      begin
        NumPontosFrame.Enabled:=true;
      end;
    end;


  end;
  dispose(h1);
end;

procedure TPrepararOrdem.NomeArquivo1DblClick(Sender: TObject);
var s1:string;

begin
  if OpenDialog1.Execute then
  begin
    ParametrosCalculo.infile1:=OpenDialog1.FileName;
    checaArquivo;
    NumPontosFrame.ItemIndex:=ParametrosCalculo.npt_calculo-1;

    NomeArquivo1.Text:=ParametrosCalculo.infile1;
    CanaisSelecionados.Clear;


    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;
  end;
end;


procedure TPrepararOrdem.NomeArquivo2DblClick(Sender: TObject);
begin
  OpenDialog1.FileName:='*.ORD';
  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivo2.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];
end;




procedure TPrepararOrdem.FormActivate(Sender: TObject);
var  s1:string;

begin
  with ParametrosCalculo^ do
  begin
    tipo_calculo:=401;
    Opendialog1.FilterIndex:=tipo_entrada;

    ChecaArquivo;

    NomeArquivo1.Text:=infile1;
    NomeArquivo2.Text:=outfile;

    NumPontosFrame.ItemIndex:=npt_calculo-1;
    TipoJanela.ItemIndex:=Tipo_Janela-1;

    CanalRef.Clear;
    CanaisSelecionados.Clear;
    CanaisSelecionados.Enabled:=MontarListaCanais;

    str(CanaisSelecionados.Items.Count:4,s1); TiraEspacos(s1);
    TotalCanais.Caption:=s1;

    AbrirJanela.Checked:=AbreGrafico;

//    val_ini:=val_inicial;     val_fin:=val_final;     val_pas:=val_passo;

    str(Val_ini:10:3,s1);     ValInicial.Text:=s1;    ValInicial.SelStart:=0;      ValInicial.SelLength:=10;
    str(Val_fin:10:3,s1);     Valfinal.Text:=s1;      Valfinal.SelStart:=0;        ValFinal.SelLength:=10;
    str(Val_pas:10:3,s1);     ValPasso.Text:=s1;      ValPasso.SelStart:=0;        ValPasso.SelLength:=10;

  end;
end;

procedure TPrepararOrdem.BitBtn1Click(Sender: TObject);
var  i1:integer;
     fl1:file;
     h1:ptr_file_head;
     tp1:integer;
     err1:integer;
     bool1:boolean;
     s1:string;

begin

  err1:=0;
  if CanalRef.ItemIndex<0 then err1:=1
  else if UnidadeRef.ItemIndex<0 then err1:=2
  else if Ordem0.ItemIndex<0 then err1:=3
  else if (val_pas=0) then err1:=4
  else
  begin
    if (val_ini>val_fin) then
    begin
      if (val_ini-val_pas)<val_fin then err1:=5;
    end
    else
      if ((val_ini+val_pas)>val_fin) then err1:=6;
  end;

  if err1>0 then
  begin
    case err1 of
      1:s1:='Selecionar Canal de Rotação/Freqüência.';
      2:s1:='Selecionar a unidade do canal de referência.';
      3:s1:='Selecionar a Ordem da Análise.';
      4,5,6:s1:='Valor do passo definido Invalido.';
    end;

    mensagem_erro(300,'',s1);
    exit;
  end;

  with ParametrosCalculo^ do
  begin
    ModalResult:=0;        { mudo por default }

    infile1:=ChangeFileExt(NomeArquivo1.Text,'.RSP');
    if not reset_file(fl1,infile1,true) then exit;

    new(h1);
    bool1:=ler_header(true,1,fl1,h1,infile1,tp1);
    close_file(fl1);

    if bool1 then
    begin
      if h1^.np<512 then
      begin
        mensagem_erro(300,infile1,'Total de pontos do arquivo insuficiente p/ Calculo.');
        bool1:=false;
      end
      else
      begin
        if h1^.np < pt_calc_freq[NumPontosFrame.ItemIndex+1] then
        begin
          mensagem_erro(300,infile1,'Total p/Calculo maior que total de pontos do arquivo.');

          for i1:=4 downto 1 do
            if h1^.np>pt_calc_freq[i1] then
            begin
              NumPontosFrame.ItemIndex:=i1-1;
              break;
            end;
          bool1:=false;
        end;
      end;
    end;


    Val_Inicial:=val_ini;
    Val_final  :=val_fin;
    Val_Passo  :=val_pas;

    Canal_Ref:= canalRef.ItemIndex+1;
    tipo_ref := UnidadeRef.itemIndex+1;
    grau_ordem:= Ordem0.itemindex+1;


    pt_ini:=0;
    pt_fin:=h1^.np;

    dispose(h1);
    if not bool1 then exit;

    outfile:=ChangeFileExt(NomeArquivo2.Text,'.ORD');

    if not rewrite_file(fl1,outfile,true) then exit;
    close_file(fl1);
    erase_file(outfile);

    tipo_calculo:=406;   
    Tipo_Janela:=TipoJanela.ItemIndex+1;
    npt_calculo:=NumPontosFrame.ItemIndex+1;
    df_calc:= ndf.ItemIndex+1;

    tot_sel1:=0;
    tot_sel2:=0;
    for i1:=1 to CanaisSelecionados.Items.Count do
      if CanaisSelecionados.Checked[i1-1] then
      begin
        inc(tot_sel1);
        can_sel1[tot_sel1]:=i1;
      end;

    all_file1:=true;

    AbreGrafico:=AbrirJanela.Checked;

    ModalResult:=mrOk;
  end;
end;

procedure TPrepararOrdem.SelecionarTodosCanaisClick(Sender: TObject);
var i1:integer;
    bool1:boolean;
    s1:string;
begin
  bool1:=(sender as TButton).name=SelecionarTodosCanais.name;
  for i1:=1 to CanaisSelecionados.Items.Count do
     CanaisSelecionados.Checked[i1-1]:=bool1;

  if bool1 then str(CanaisSelecionados.Items.Count:4,s1) else s1:='0';
  TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;

procedure TPrepararOrdem.CanaisSelecionadosClickCheck(Sender: TObject);
var s1:string;
    i0,i1:integer;
begin
  i0:=0;
  for i1:=1 to CanaisSelecionados.Items.Count do
    if CanaisSelecionados.Checked[i1-1] then inc(i0);
  str(i0:4,s1); TiraEspacos(s1);
  TotalCanais.Caption:=s1;
end;


function TPrepararOrdem.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);

  { devo criar o formulario depois }

  ParametrosCalculo^:=reg1^;
  showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;


procedure TPrepararOrdem.FormCreate(Sender: TObject);
begin
  UnidadeRef.ItemIndex:=0;
  Ordem0.ItemIndex:=1;
  val_ini:=0;
  val_fin:=0;
  val_pas:=0;
  ndf.ItemIndex:=0;
end;

procedure TPrepararOrdem.ChecaValInicial(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= ValInicial.Text;
  if Converte_string_Real(s1,n1) then
  begin
    if (n1<0) then n1:=0;
    val_ini:=n1;
    str(Val_ini:10:3,s1);          ValInicial.Text:=s1;
    ValInicial.SelStart:=0;        ValInicial.SelLength:=10;
  end;
end;

procedure TPrepararOrdem.ValInicialKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaValInicial(Self);{ cr }
end;

procedure TPrepararOrdem.ChecaValFinal(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= ValFinal.Text;
  if Converte_string_Real(s1,n1) then
  begin
    if (n1<=val_ini) or (n1<0) then n1:=0;
    val_fin:=n1;
    str(Val_fin:10:3,s1);          ValFinal.Text:=s1;
    ValFinal.SelStart:=0;          ValFinal.SelLength:=10;
  end;
end;

procedure TPrepararOrdem.ValFinalKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaValFinal(Self);{ cr }
end;

procedure TPrepararOrdem.ValPassoKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaValPasso(Self);{ cr }
end;

procedure TPrepararOrdem.ChecaValPasso(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= ValPasso.Text;
  if Converte_string_Real(s1,n1) then
  begin
    if (n1<0) then n1:=0;
    val_pas:=n1;
    str(Val_pas:10:3,s1);          ValPasso.Text:=s1;
    ValPasso.SelStart:=0;            ValPasso.SelLength:=10;
  end;
end;

end.
