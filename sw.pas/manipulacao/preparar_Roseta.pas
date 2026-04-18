unit preparar_Roseta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, OleCtrls, CWUIControlsLib_TLB, Buttons,structure;

type
  TPrepararRoseta = class(TForm)
    Label1: TLabel;
    LabelArqEstat: TLabel;
    Label3: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Memo1: TMemo;
    OpenDialog1: TOpenDialog;
    Label4: TLabel;
    TipoRoseta: TComboBox;
    ModuloElasticidade: TCWNumEdit;
    CoefPoisson: TCWNumEdit;
    Label5: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DirecaoA: TComboBox;
    DirecaoB: TComboBox;
    DirecaoC: TComboBox;
    DirecaoD: TComboBox;
    Label11: TLabel;
    NCanais: TLabel;
    UnidTensao: TEdit;

    function MontarJanela:boolean;
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;
    procedure TipoRosetaChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);


  private
    { Private declarations }
  public
    ParametrosCalculo:ptr_param_calculo;
    { Public declarations }
  end;

var
  PrepararRoseta: TPrepararRoseta;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}

function TPrepararRoseta.MontarJanela:boolean;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i2:integer;
  cont1:boolean;
  s1,s2:string;

begin
  MontarJanela:=false;
  with ParametrosCalculo^ do
  begin
    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      new(h1);
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        if h1^.nc<3 then
        begin
          Mensagem_erro(993,'Total de Canais Insuficientes para cálculo.','');
          cont1:=false;
        end
        else
        begin
          NomeArquivoTempo.Text:=infile1;

          if (h1^.nc=3) and (TipoRoseta.ItemIndex>1) then TipoRoseta.ItemIndex:=1;
          DirecaoD.Enabled:=(h1^.nc>3) and (TipoRoseta.ItemIndex>1);
          Label10.Enabled:= DirecaoD.Enabled;

          tot_sel1:=h1^.nc;
          str(h1^.nc:3,s1); TiraEspacos(s1);
          Ncanais.Caption:=s1;
          for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

          TipoRoseta.ItemIndex:=0;

          str(h1^.nc:3,s1); TiraEspacos(s1);
          for i2:=1 to h1^.nc do
          begin
            str(i2:3,s2); TiraEspacos(s2);
            s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
            DirecaoA.Items.Add(s2);
            DirecaoB.Items.Add(s2);
            DirecaoC.Items.Add(s2);
            if h1^.nc>3 then DirecaoD.Items.Add(s2);
          end;

          DirecaoA.ItemIndex:=0;
          DirecaoB.ItemIndex:=1;
          DirecaoC.ItemIndex:=2;
          
          if h1^.nc>3 then DirecaoD.ItemIndex:=3;
        end;
      end;
      dispose(h1);
    end;
  end;
  MontarJanela:=cont1;

   {**}
end;

function TPrepararRoseta.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
var m1:TModalResult;
    i1:integer;
begin
  m1:=0;
  new(ParametrosCalculo);
  ParametrosCalculo^:=reg1^;
  if MontarJanela then
  begin

    { devo criar o formulario depois }

    showmodal;

    m1 := ModalResult;
    if m1=MrOk then
    begin
      with ParametrosCalculo^do
      begin
        Tp_Roseta:=TipoRoseta.ItemIndex+1;
        Unid_Tensao:=UnidTensao.Text;
        Modulo_E:= ModuloElasticidade.Value;
        Coef_Poisson:=CoefPoisson.Value;
        dira:=DirecaoA.ItemIndex+1;
        dirb:=DirecaoB.ItemIndex+1;
        dirc:=DirecaoC.ItemIndex+1;
        dird:=DirecaoD.ItemIndex+1;
      end;

      ParametrosCalculo^.outfile:=NomeArquivoSaida.Text;
      for i1:=1 to 5 do ParametrosCalculo^.aux_descricao[i1] := memo1.Lines[i1-1];
      reg1^:=ParametrosCalculo^;
    end;

    { devo destruir o formulario quando criado }

  end;
  dispose(ParametrosCalculo);
  DefinirParametros:=m1;
end;

procedure TPrepararRoseta.TipoRosetaChange(Sender: TObject);
begin
  if (ParametrosCalculo^.tot_sel1<4) and (TipoRoseta.ItemIndex>1) then TipoRoseta.ItemIndex:=1;
  DirecaoD.Enabled:=(ParametrosCalculo^.tot_sel1>3) and (TipoRoseta.ItemIndex>1);
  Label10.Enabled:= DirecaoD.Enabled;
end;

procedure TPrepararRoseta.BitBtn1Click(Sender: TObject);
begin
  if (CoefPoisson.Value>=1) or (abs(CoefPoisson.Value)<1e-4) then
  begin
    mensagem_erro(845,'Coef. de Poisson Invalido.','');
    exit;
  end;

  if (abs(ModuloElasticidade.value)<1e-4) then
  begin
    mensagem_erro(846,'Modulo de Elasticidade Invalido.','');
    exit;
  end;


  ModalResult:=mrOk;
end;

procedure TPrepararRoseta.FormActivate(Sender: TObject);
var  ext1:string;
     i1,i2:integer;

begin
  with ParametrosCalculo^ do
  begin
    ext1:=ExtractFileExt(infile1);
    if length(ext1)=0 then ext1:='.RSP';
    outfile:=ChangeFileExt(infile1,'')+'a'+ext1;
    NomeArquivoTempo.Text:=infile1;
    NomeArquivoSaida.Text:=outfile;
  end;

end;

end.
