unit dialogos_uteis;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls;

type
  TDialogoUtil = class(TForm)
    BotaoSim: TBitBtn;
    BotaoNao: TBitBtn;
    Alerta: TImage;
    msg1: TStaticText;
    msg2: TStaticText;
    msg3: TStaticText;
    SelecionarArquivo: TOpenDialog;
    Exclamacao: TImage;
    Cancelar: TBitBtn;
    ProgressBar: TProgressBar;
    SalvarArquivo: TSaveDialog;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DialogoUtil: TDialogoUtil;


function confirmar_acao(ms1,ms2,ms3:string):boolean;
procedure mensagem_erro(cod1:integer; ms1,ms2:string);
procedure TiraEspacos(var s1:string);
procedure crono( pos1:integer);


implementation

{$R *.DFM}

function confirmar_acao(ms1,ms2,ms3:string):boolean;
begin
  with DialogoUtil do
  begin
    Caption:='Confirme';
    msg1.caption:=ms1;
    msg2.caption:=ms2;
    msg3.caption:=ms3;
    BotaoSim.Visible:=true;
    BotaoNao.Visible:=true;
    Cancelar.Visible:=false;
    ProgressBar.Visible:=false;
    Exclamacao.Visible:=true;
    Alerta.Visible:=false;


    MessageBeep(MB_ICONQUESTION);

    if visible then visible:=false;
    ShowModal;
    confirmar_acao:=ModalResult=mrYes;
  end;
end;

procedure mensagem_erro(cod1:integer; ms1,ms2:string);
var s1,s2,s3:string;
begin
  with DialogoUtil do
  begin
//    Color:=clRed;
    Caption:='Erro durante Execução';
    s1:=ms1;
    case cod1 of
      2  :s2:='Arquivo Definido não existe.';
      5  :s2:='Acesso ao arquivo Negado. Nao pode ser "Read-Only"';
      100:s2:='Erro de leitura do arquivo.';
      101:s2:='Erro de escrita no arquivo.';
      102:s2:='Erro acessando arquivo.';
      103:s2:='Arquivo não está aberto.';
      104:s2:='Arquivo não está aberto para leitura.';
      105:s2:='Arquivo não está aberto para escrita.';
      106:s2:='Formato dos dados do Arquivo Invalidos.';
      else s2:=ms2;
    end;
    str(cod1:4,s3); s3:='Codigo de Erro: '+s3;
    msg1.caption:=s1;
    msg2.caption:=s2;
    msg3.caption:=s3;
    BotaoSim.Visible:=true;
    BotaoSim.Caption:='&Ok';
    BotaoNao.Visible:=false;
    Cancelar.Visible:=false;

    Exclamacao.Visible:=false;
    ProgressBar.Visible:=false;
    Exclamacao.Visible:=true;
    Alerta.Visible:=true;

//    if visible then visible:=false;
    if visible then show else ShowModal;
    BotaoSim.Caption:='&Sim';
    BotaoNao.Visible:=true;
    Cancelar.Visible:=true;
    Color:=clBtnFace;
  end;
end;

procedure crono( pos1:integer);
begin
{  exit;  }

  with DialogoUtil do
  begin
    if pos1=-1 then
    begin
      if not DialogoUtil.visible then exit;
      DialogoUtil.msg1.Caption:='Por Favor, aguarde. Processando Dados.';
      DialogoUtil.Close;
    end
    else
    begin
      if not DialogoUtil.visible then
      begin

        dialogoUtil.msg2.caption:='';
        dialogoUtil.msg3.caption:='';
        BotaoSim.Visible:=false;
        BotaoNao.Visible:=false;
        Cancelar.Visible:=false;

        Caption:='Processando Dados';
        ProgressBar.Position:=0;
        ProgressBar.visible:=true;
        dialogoUtil.msg1.invalidate;
        msg1.visible:=true;
        msg1.Enabled:=true;
        msg3.visible:=true;
        DialogoUtil.show;
        DialogoUtil.Refresh;
      end;
      ProgressBar.Position:=pos1;
    end;
  end;
end;



procedure TiraEspacos(var s1:string);
var i1,i2:integer;

begin
  i2:=0;
  for i1:=1 to length(s1) do
  begin
    if s1[i1]<>' ' then
    begin
      inc(i2);
      s1[i2]:=s1[i1];
    end;
  end;
  SetLength(s1,i2);
end;



procedure TDialogoUtil.FormCreate(Sender: TObject);
begin
  top:=200;
  left:=200;
end;

end.
