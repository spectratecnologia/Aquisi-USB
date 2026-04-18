program ST5200;

uses
  Forms,
  FJanelaST5000 in 'FJanelaST5000.pas' {JanelaST5000},
  ThUSBRecebimento in 'ThUSBRecebimento.pas',
  ThPlotagem in 'ThPlotagem.pas',
  UThreadEp3 in 'UThreadEp3.pas',
  UMostrador in 'UMostrador.pas',
  UUSBEnvio in 'UUSBEnvio.pas',
  UThreadEP1 in 'UThreadEP1.pas',
  UThreadACK in 'UThreadACK.pas',
  UConstantes in 'UConstantes.pas',
  UEP2 in 'UEP2.pas',
  UGlobais in 'UGlobais.pas',
  FConfiguracaoCanais in 'FConfiguracaoCanais.pas' {ConfiguracaoCanais},
  UTipos in 'UTipos.pas',
  UEP4 in 'UEP4.pas',
  Structure_reduzido in 'Structure_reduzido.pas',
  FileIO in 'FileIO.pas',
  Rotinas_Uteis in 'Rotinas_Uteis.pas',
  Mensagem_erro in 'Mensagem_erro.pas' {mensagemerro},
  IO_BAS in 'IO_BAS.PAS',
  dialogos_uteis in 'dialogos_uteis.pas' {DialogoUtil},
  Preparar_Teste in 'Preparar_Teste.pas' {PrepararTeste};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'ST5000';
  Application.CreateForm(TJanelaST5000, JanelaST5000);
  Application.CreateForm(TConfiguracaoCanais, ConfiguracaoCanais);
  Application.CreateForm(Tmensagemerro, mensagemerro);
  Application.CreateForm(TDialogoUtil, DialogoUtil);
  Application.CreateForm(TPrepararTeste, PrepararTeste);
  Application.Run;
end.
