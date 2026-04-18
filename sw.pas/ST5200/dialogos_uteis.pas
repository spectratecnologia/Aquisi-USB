unit dialogos_uteis;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls;

type
  TDialogoUtil = class(TForm)
    BotaoSim: TBitBtn;
    BotaoNao: TBitBtn;
    msg1: TStaticText;
    msg2: TStaticText;
    msg3: TStaticText;
    Exclamacao: TImage;
    Cancelar: TBitBtn;
    ProgressBar: TProgressBar;
    CheckBox1: TCheckBox;
    Interrogacao: TImage;
    LerArquivo: TOpenDialog;
    GravarArquivo: TSaveDialog;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DialogoUtil: TDialogoUtil;

  procedure alerta(opt1:byte;ms2:string);    {## criei um alerta para nao sair sem salvar}

  function confirmar_acao(opt1:byte; ms1,ms2,ms3:string):byte;
  function confirmar_acao_opt(cor:boolean;ms1,ms2,ms3,ms4:string):byte;

  procedure mensagem_erro(cod1:integer; ms1,ms2:string);
  function Ler_Arquivo(head:string; var s1:string):boolean;
  function Gravar_Arquivo(head:string; var s1:string):boolean;


implementation

{$R *.DFM}


//******************************************************************************
//## criei uma funcao warning, alerta
procedure alerta(opt1:byte;ms2:string);
begin
  with DialogoUtil do
  begin
    Caption:='Atenção';
    msg1.caption:='' ;
    msg2.caption:=ms2;
    msg3.caption:='';

    Cancelar.Visible:=(opt1<>0);
    BotaoNao.Visible:=(opt1<>0);
    BotaoSim.Caption:='OK';

    ProgressBar.Visible:=false;
    Exclamacao.Visible:=true;
    Interrogacao.Visible:=false;

    MessageBeep(MB_ICONQUESTION);

    if visible then show else showmodal;//visible:=false;

    BotaoSim.Caption:='&Sim';
  end;
end;

//******************************************************************************
//
function confirmar_acao(opt1:byte; ms1,ms2,ms3:string):byte;
begin
  with DialogoUtil do
  begin
    color:=clyellow;
    Caption:='Confirme';
    msg1.caption:=ms1;
    msg2.caption:=ms2;
    msg3.caption:=ms3;

    Cancelar.Visible:= (opt1<>0);
    BotaoNao.visible:=true;
    ProgressBar.Visible:=false;
    Exclamacao.Visible:=true;

    MessageBeep(MB_ICONQUESTION);

    if visible then show else showmodal;//visible:=false;

    case modalResult of
      MrNo:confirmar_acao:=1;
      MrYes:confirmar_acao:=2;
      Mrcancel:confirmar_acao:=3;
      else confirmar_acao:=0;
    end;
    color:=clBtnFace;
  end;
end;

//******************************************************************************
//
function confirmar_acao_opt(cor:boolean;ms1,ms2,ms3,ms4:string):byte;
begin
  with DialogoUtil do
  begin
    if cor then Color:=clYellow else Color:=clBtnFace;

    Caption:='Confirme';
    msg1.caption:=ms1;
    msg2.caption:=ms2;
    msg3.caption:=ms3;
    CheckBox1.Caption:=ms4;
    CheckBox1.Visible:=true;
    CheckBox1.Left:=70;
    CheckBox1.Top:=65;
    CheckBox1.Width:=500;
    Interrogacao.Visible:=true;


    Cancelar.Visible:=true;
    BotaoNao.visible:=false;

    ProgressBar.Visible:=false;
    Exclamacao.Visible:=false;

    if cor then MessageBeep(MB_ICONEXCLAMATION);  // som a mais diferente para fechamento de elemento
    MessageBeep(MB_ICONQUESTION);

    if visible then visible:=false;

    CheckBox1.Checked:=true;

    ShowModal;

    case modalResult of
      MrNo:confirmar_acao_opt:=1;
      MrYes:begin
               if CheckBox1.Checked then confirmar_acao_opt:=3
               else confirmar_acao_opt:=2;
             end;
      Mrcancel:confirmar_acao_opt:=0;
      else confirmar_acao_opt:=0;
    end;
    CheckBox1.Visible:=false;
    BotaoNao.Visible:=true;

    Color:=clBtnFace;
  end;
end;

//******************************************************************************
//
procedure TDialogoUtil.FormCreate(Sender: TObject);
begin
  top:=80;
  left:=80;
end;

//******************************************************************************
//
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
    BotaoSim.Caption:='&Ok';
    BotaoNao.Visible:=false;
    Cancelar.Visible:=false;

    Exclamacao.Visible:=false;
    ProgressBar.Visible:=false;
    Exclamacao.Visible:=true;

    if visible then show else ShowModal;

    BotaoSim.Caption:='&Sim';
    BotaoNao.Visible:=true;
    Cancelar.Visible:=true;
    Color:=clBtnFace;
  end;
end;


//******************************************************************************
//
function Ler_arquivo(head:string; var s1:string):boolean;
begin
  Ler_Arquivo:=false;
  with DialogoUtil.LerArquivo do
  begin
    Title:=head;
    FileName:=s1;
    if not execute then exit;
    s1:=FileName;
    Ler_Arquivo:=true;
  end;
end;

//******************************************************************************
//
function Gravar_Arquivo(head:string; var s1:string):boolean;
var y1:integer;
begin
  Gravar_Arquivo:=false;
  with DialogoUtil do
  begin
    y1:=top;
    Show;
    Top:=-200;
    with GravarArquivo do
    begin
      Title:=head;
      FileName:=s1;
      if execute then
      begin
        s1:=FileName;
        Gravar_Arquivo:=true;
      end;
    end;
    Top:=y1;
    Close;
  end;

end;


end.


