program Teste_HBM;

uses
  Forms,
  HBM_Constantes in 'HBM_Constantes.pas',
  HBM_Interface in 'HBM_Interface.pas' {InterfaceHBM},
  structure in '..\rotinas_basicas\structure.pas',
  Senha in '..\utilitarios\Senha.pas' {Senha1},
  Mensagem_erro in '..\rotinas_basicas\Mensagem_erro.pas' {mensagemerro},
  dialogos_uteis in '..\rotinas_basicas\dialogos_uteis.pas' {DialogoUtil};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TInterfaceHBM, InterfaceHBM);
  Application.CreateForm(TSenha1, Senha1);
  Application.CreateForm(Tmensagemerro, mensagemerro);
  Application.CreateForm(TDialogoUtil, DialogoUtil);
  Application.Run;
end.
