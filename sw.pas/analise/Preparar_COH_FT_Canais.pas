unit Preparar_COH_FT_Canais;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, StdCtrls, Buttons,structure, ExtCtrls;

type
  TPrepararCoerenciaFTCanais = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    NomeArquivo1: TEdit;
    NomeArquivo2: TEdit;
    TipoJanela: TComboBox;
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label3: TLabel;
    Label6: TLabel;
    Canal1: TComboBox;
    Canal2: TComboBox;
    SpeedButton1: TSpeedButton;
    AbrirJanela: TCheckBox;
    Label7: TLabel;
    Label8: TLabel;
    DtInicial: TEdit;
    DtFinal: TEdit;
    Label10: TLabel;
    EditOverlap: TEdit;
    NumPontosFrame: TComboBox;
    procedure SelecArquivo(Sender: TObject);

    procedure ChecaOverlap(Sender: TObject);
    procedure EditOverlapKeyPress(Sender: TObject; var Key: Char);

    procedure ChecaInicial(Sender: TObject);
    procedure ChecaFinal(Sender: TObject);
    procedure ChecaDtInicial(Sender: TObject; var Key: Char);
    procedure ChecaDtfinal(Sender: TObject; var Key: Char);
    procedure BtnOkClick(Sender: TObject);

  private

    Overlap:integer;
    dt0,dt_ini,dt_fin:single;
    np0:integer;

    procedure preparar_janela;
    procedure  MontarListaCanais;

  public
    { Public declarations }
    ParametrosCalculo:ptr_param_calculo;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararCoerenciaFTCanais: TPrepararCoerenciaFTCanais;

implementation

uses Rotinas_Uteis, file_io, dialogos_uteis;

{$R *.DFM}

procedure  TPrepararCoerenciaFTCanais.MontarListaCanais;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i1:integer;
  cont1:boolean;
  s1,s2,s3:string;

begin
  with ParametrosCalculo^ do
  begin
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

        dt_ini:=pt_ini*dt0;
        dt_fin:=pt_fin*dt0;

        if (dt_fin>(np0*dt0)) or (dt_fin=0) then dt_fin:=np0*dt0;
        if (dt_ini<0) or (dt_ini>=dt_fin) then dt_ini:=0;

        str(dt_ini:10:3,s1);   dtInicial.Text:=s1;
        str(dt_fin:10:3,s1);   dtFinal.Text:=s1;

        Canal1.Clear;
        Canal2.Clear;

        str(h1^.nc:3,s1); TiraEspacos(s1);

        for i1:= 1 to h1^.nc do
        begin
          str(i1:3,s2); TiraEspacos(s2);
          s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
          s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;


          Canal1.Items.Add(s2);
          Canal2.items.Add(s2);
        end;
      end;
      dispose(h1);
    end;

    if not cont1 then infile1:=''
    else
    begin
      Canal1.ItemIndex:=-1;
      Canal2.ItemIndex:=-1;
    end;

    NomeArquivo1.Text:=infile1;
    outfile:=infile1;
    if length(outfile)>4 then setlength(outfile,length(outfile)-4);
    NomeArquivo2.Text:=outfile;
  end;

end;


procedure TPrepararCoerenciaFTCanais.preparar_janela;
var s1:string;
begin
  with ParametrosCalculo^ do
  begin
    tipo_entrada:=1;

    if tipo_calculo=403 then          // coerência
    begin
      Label2.Caption:='Nome do arquivo de Coerência a gerar (*.coh):';
      Caption:='Calcular a Coerência entre 2 Canais';
    end
    else                             // Função de Transferência
    begin
      Label2.Caption:='Nome do arquivo de Função de Transferênciaa a gerar (*.FRF):';
      Caption:='Calcular a Função de Transferência entre 2 Canais';
    end;
    //    tipo_calculo:=3;   // 1:PSD; 2; cross; 3: coerencia

    Opendialog1.FilterIndex:=tipo_entrada;

    Overlap:=Porc_Overlap;
    str(Overlap:4,s1);             EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;       EditOverlap.SelLength:=4;

    NumPontosFrame.ItemIndex:=npt_calculo-1;
    TipoJanela.ItemIndex:=Tipo_Janela-1;

    AbrirJanela.Checked:=AbreGrafico;


    MontarListaCanais;


  end;
end;

procedure TPrepararCoerenciaFTCanais.SelecArquivo(Sender: TObject);
begin
  OpenDialog1.FileName:='*.RSP';
  if OpenDialog1.Execute then
  begin
    ParametrosCalculo.infile1:=OpenDialog1.FileName;
    MontarListaCanais;
  end;
end;

function TPrepararCoerenciaFTCanais.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
begin
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  { devo criar o formulario depois }

  preparar_janela;

  showmodal;

  m1 := ModalResult;
  if m1=MrOk then reg1^:=ParametrosCalculo^;
  DefinirParametros:=m1;
  dispose(ParametrosCalculo);
end;


procedure TPrepararCoerenciaFTCanais.ChecaOverlap(Sender: TObject);
var s1:string;
    n1:integer;
begin
  s1:= EditOverlap.Text;
  if Converte_string_inteiro(s1,n1) then
  begin
    if n1>99 then n1:=99 else if n1<0 then n1:=0;
    Overlap:=n1;
    str(Overlap:4,s1);                EditOverlap.Text:=s1;
    EditOverlap.SelStart:=0;          EditOverlap.SelLength:=4;
  end;
end;

procedure TPrepararCoerenciaFTCanais.EditOverlapKeyPress(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaOverlap(Self);{ cr }
end;


procedure TPrepararCoerenciaFTCanais.ChecaInicial(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= DtInicial.Text;
  if Converte_string_Real(s1,n1) then
  begin
    if (n1>=dt_fin) or (n1<0) then n1:=0;
    dt_ini:=n1;
    str(dt_ini:10:3,s1);
    DtInicial.Text:=s1;
    DtInicial.SelStart:=0;
    DtInicial.SelLength:=10;
  end;
end;

procedure TPrepararCoerenciaFTCanais.ChecaFinal(Sender: TObject);
var s1:string;
    n1:single;
begin
  s1:= DtFinal.Text;
  if Converte_string_real(s1,n1) then
  begin
    if n1>(dt0*np0) then n1:=(dt0*np0) else if n1<dt_ini then n1:=dt_ini;
    dt_fin:=n1;
    str(dt_fin:10:3,s1);
    DtFinal.Text:=s1;
    DtFinal.SelStart:=0;
    DtFinal.SelLength:=10;
  end;

end;

procedure TPrepararCoerenciaFTCanais.ChecaDtInicial(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaInicial(Self);{ cr }
end;


procedure TPrepararCoerenciaFTCanais.ChecaDtfinal(Sender: TObject; var Key: Char);
begin
  if (not (key in ['0'..'9',',','.','+'])) and (ord(key)>31) then key:=#0
  else if ord(key)=13 then ChecaFinal(Self);{ cr }

end;


procedure TPrepararCoerenciaFTCanais.BtnOkClick(Sender: TObject);
var
     i1,nerr:integer;
     fl1:file;
     h1:ptr_file_head;
     tp1:integer;
     bool1:boolean;
     s1:string;

begin
  with ParametrosCalculo^ do
  begin
    ModalResult:=0;        { mudo por default }

    infile1:=NomeArquivo1.Text;
    outfile:=NomeArquivo2.Text;

    s1:=ExtractFileExt(infile1);
    if length(s1)=0 then infile1:=infile1+'.RSP';
    if not reset_file(fl1,infile1,true) then exit;

    new(h1);
    bool1:=ler_header(true,1,fl1,h1,infile1,tp1);
    close_file(fl1);

    if bool1 then
    begin
      if h1^.np<1024 then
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

//    pt_ini:=0;
//    pt_fin:=h1^.np;

    pt_ini:=round(dt_ini/h1^.dt);
    pt_fin:=round(dt_fin/h1^.dt);

    dispose(h1);

    nerr:=0;
    if (Canal1.ItemIndex<0) then nerr:=1
    else if (canal2.itemIndex<0) then nerr:=2
    else if (Canal1.itemIndex=Canal2.ItemIndex) then nerr:=3;

    if nerr>0 then
    begin
      bool1:=false;
      case nerr of
        1:s1:='Canal numero 1 Não selecionado.';
        2:s1:='Canal numero 2 não selecionado.';
        3:s1:='Selecionar Canais Diferentes.';
      end;
      mensagem_erro(700+nerr,s1,'');
    end;

    if not bool1 then exit;

    outfile:=ChangeFileExt(outfile,'');
    if tipo_calculo=403 then outfile:=outfile+'.COH' else outfile:=outfile+'.FTR';

    if not rewrite_file(fl1,outfile,true) then exit;
    close_file(fl1);
    erase_file(outfile);

    Porc_Overlap:=Overlap;
    Tipo_Janela:=TipoJanela.ItemIndex+1;
    npt_calculo:=NumPontosFrame.ItemIndex+1;

    tot_sel1:=2;

    can_sel1[1]:=canal1.ItemIndex+1;
    can_sel1[2]:=canal2.ItemIndex+1;

    all_file1:=true;

    AbreGrafico:=AbrirJanela.Checked;

    ModalResult:=mrOk;
  end;

end;

end.
