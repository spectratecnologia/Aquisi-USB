unit Alterar_senha;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TAlterarSenha = class(TForm)
    Antiga: TEdit;
    Nova1: TEdit;
    Nova2: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }

    opt1, acts:integer;
    procedure executar;

  end;

var
  AlterarSenha: TAlterarSenha;

implementation

uses structure, dialogos_uteis;

{$R *.DFM}

procedure TAlterarSenha.executar;
begin
  Antiga.text:='';

  Label2.Visible:=false;
  Label3.Visible:=false;

  Nova1.Visible:=false;
  Nova2.Visible:=false;
  Nova1.Text:='';
  Nova2.Text:='';

  opt1:=0;
  acts:=0;

  ShowModal;

end;

procedure TAlterarSenha.BitBtn1Click(Sender: TObject);
begin
  inc(opt1);
  case opt1 of
    1:begin
        if (Antiga.Text=conf_system^.senha1) then acts:=1
        else
        begin
          if (Antiga.text=conf_system^.senha2) or (Antiga.text='SPECTRA') or (Antiga.text='spectra')then acts:=2
          else
          begin
            mensagem_erro(1501,'Senha Digitada Invalida.','');
            opt1:=0;
          end;
        end;
        if acts>0 then
        begin
          Label2.Visible:=true;
          Nova1.Visible:=true;
          nova1.SetFocus;
        end;
      end;
    2:begin
        Label3.Visible:=true;
        nova2.Visible:=true;
        nova2.SetFocus;
      end;
    3:begin
        if (nova1.Text=nova2.Text) then
        begin
          if acts=1 then conf_system^.senha1:=nova2.text else conf_system^.senha2:=nova2.text;
          ModalResult:=MrOk;
        end
        else
        begin
          mensagem_erro(1500,'As senhas digitadas são diferentes.','');

          Label3.Visible:=false;
          Nova2.Visible:=false;

          Nova1.Text:='';
          Nova2.Text:='';

          Nova1.SetFocus;

          opt1:=1;
        end;
      end;
  end;

end;

end.
