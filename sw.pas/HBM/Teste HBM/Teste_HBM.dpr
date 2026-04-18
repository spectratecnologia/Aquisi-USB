program Teste_HBM;

uses
  Forms,
  HBM_Constantes in 'HBM_Constantes.pas',
  HBM_Interface in 'HBM_Interface.pas' {InterfaceHBM};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TInterfaceHBM, InterfaceHBM);
  Application.Run;
end.
