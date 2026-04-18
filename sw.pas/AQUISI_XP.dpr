program AQUISI_XP;



uses
  Forms,
  menu_principal in 'menu_principal.pas' {MainForm},
  structure in 'rotinas_basicas\structure.pas',
  file_io in 'rotinas_basicas\file_io.pas',
  dialogos_uteis in 'rotinas_basicas\dialogos_uteis.pas' {DialogoUtil},
  Rotinas_Uteis in 'rotinas_basicas\Rotinas_Uteis.pas',
  Parametros_geracao_regular in 'utilitarios\Parametros_geracao_regular.pas' {ParametrosGeracaoRegular},
  configurar_Frequencia in 'configuracao\configurar_Frequencia.pas' {Frequencia_Teste},
  Janela_grafico in 'graficos\Janela_grafico.pas' {MDIChild},
  grafico_configurar in 'graficos\grafico_configurar.pas' {Configurar_Grafico},
  Graficos_cores in 'graficos\Graficos_cores.pas' {CoresTracados},
  Grafico_Grade in 'graficos\Grafico_Grade.pas' {Config_Grade},
  Grafico_escalas in 'graficos\Grafico_escalas.pas' {ConfigurarEscalas},
  Grafico_Parametros in 'graficos\Grafico_Parametros.pas' {ParametrosGerais},
  grafico_preparar_FTransf in 'graficos\grafico_preparar_FTransf.pas' {Configurar_grafico_FTrans},
  Thread_Controle in 'analise\Thread_Controle.pas' {ThreadControle},
  Mathematic_FFT in 'rotinas_basicas\Mathematic_FFT.pas',
  Preparar_Ordem in 'analise\Preparar_Ordem.pas' {PrepararOrdem},
  Preparar_CRO in 'analise\Preparar_CRO.pas' {PrepararCRO},
  preparar_estat in 'analise\preparar_estat.pas' {PrepararEstatisticas},
  Preparar_TimeLevel in 'analise\Preparar_TimeLevel.pas' {PrepararTimeLevel},
  TLevel_Numerico in 'analise\TLevel_Numerico.pas' {LevelNumerico},
  Preparar_Rainflow in 'analise\Preparar_Rainflow.pas' {PrepararRainflow},
  Escalas_Histogramas in 'graficos\Escalas_Histogramas.pas' {ConfigurarEscalasHistogramas},
  About in 'rotinas_extras\About.pas' {AboutBox},
  Estat_numerico in 'analise\Estat_numerico.pas' {EstatNumerico},
  Ddhsizer in 'rotinas_impressao\Ddhsizer.pas',
  imagem_imprimir in 'rotinas_impressao\imagem_imprimir.pas' {ImagemImprimir},
  form_configurar_impr in 'rotinas_impressao\form_configurar_impr.pas' {Configurar_imprimir},
  Preparar_Atraso_Canais in 'manipulacao\Preparar_Atraso_Canais.pas' {PrepararAtrasarCanais},
  ParametrosFreq in 'rotinas_extras\ParametrosFreq.pas' {ParametrosArquivoFreq},
  Preparar_Multi_Rainflow in 'analise\Preparar_Multi_Rainflow.pas' {PrepararMultiRainflow},
  Selecionar_Canais in 'manipulacao\Selecionar_Canais.pas' {SelecionarCanais},
  Preparar_Retificar_Canais in 'manipulacao\Preparar_Retificar_Canais.pas' {PrepararRetificarCanais},
  Preparar_integracao in 'manipulacao\Preparar_integracao.pas' {PrepararIntegracao},
  Preparar_derivacao in 'manipulacao\Preparar_derivacao.pas' {PrepararDerivacao},
  Preparar_geracao_regular in 'utilitarios\Preparar_geracao_regular.pas' {PrepararGeracaoRegular},
  Preparar_remover_media in 'manipulacao\Preparar_remover_media.pas' {PrepararRemoverMedia},
  Sel_Range_blocos in 'manipulacao\Sel_Range_blocos.pas' {SelRangeBlocos},
  Sel_Range_criterio in 'manipulacao\Sel_Range_criterio.pas' {SelCriterio},
  Preparar_remover_Blocos in 'manipulacao\Preparar_remover_Blocos.pas' {PrepararRemoverBlocos},
  Converter_Arquivos01 in 'utilitarios\Converter_Arquivos01.pas' {PrepararConverterArquivos},
  Executar_Conversao_io in 'outros_conversores\Executar_Conversao_io.pas',
  preparar_Roseta in 'manipulacao\preparar_Roseta.pas' {PrepararRoseta},
  Montar_filtro_Digital in 'manipulacao\Montar_filtro_Digital.pas' {PrepararFiltro},
  filtro_digital in 'rotinas_basicas\filtro_digital.pas',
  Preparar_Combinar_Escalar in 'manipulacao\Preparar_Combinar_Escalar.pas' {CombinarEscalarSinais},
  Preparar_filtro_Digital in 'manipulacao\Preparar_filtro_Digital.pas' {PrepararFiltroDigital},
  RPC_Geracao_Aleatoria in 'iteracao\RPC_Geracao_Aleatoria.pas' {RPCGeracaoAleatoria},
  Definir_espectro in 'iteracao\Definir_espectro.pas' {DefinirEspectro},
  RPC_Eliminar_Bandas in 'iteracao\RPC_Eliminar_Bandas.pas' {RPCEliminarBandas},
  Thread_Calculo in 'analise\Thread_Calculo.pas',
  Tipo_Escalas in 'graficos\Tipo_Escalas.pas' {TipoEscalas},
  Estat_Resumo in 'analise\Estat_Resumo.pas' {EstatResumo},
  Rack_basicas in 'hardware\Rack_basicas.pas',
  Preparar_Teste in 'aquisicao\Preparar_Teste.pas' {PrepararTeste},
  Janela_Aquisicao in 'aquisicao\Janela_Aquisicao.pas' {JanelaAquisicao},
  Grafico_Rotinas in 'graficos\Grafico_Rotinas.pas',
  Preparar_remover_Tempo in 'manipulacao\Preparar_remover_Tempo.pas' {PrepararRemoverTempo},
  fat2mat_01 in 'analise\fat2mat_01.pas' {Fat2MatChild},
  Calculo_Rainflow in 'analise\Calculo_Rainflow.pas' {CalculoRainflow},
  Fat2Mat_02 in 'analise\Fat2Mat_02.pas',
  fat2mat_basicas in 'analise\fat2mat_basicas.pas',
  Definir_Fator_Kt_Kt in 'analise\Definir_Fator_Kt_Kt.pas' {DefinirFatorKtKf},
  Fat2Mat_2d in 'analise\Fat2Mat_2d.pas' {Fat2Mat2D},
  Fat2Mat_Kf_Vida in 'analise\Fat2Mat_Kf_Vida.pas' {PrepararKfVida},
  Fat2Mat_Kt_Vida in 'analise\Fat2Mat_Kt_Vida.pas' {PrepararKtVida},
  Preparar_CRO_FTR in 'analise\Preparar_CRO_FTR.pas' {PrepararCRO_FTR},
  Fat2Mat_Prep_impressao in 'analise\Fat2Mat_Prep_impressao.pas' {Fat2MatPrepararImpressao},
  Fat2Mat_elemento_sig in 'analise\Fat2Mat_elemento_sig.pas' {SelecionarElementoSig},
  Fat2Mat_elemento_def in 'analise\Fat2Mat_elemento_def.pas' {SelecionarElementoDef},
  Fat2Mat_cores in 'analise\Fat2Mat_cores.pas' {Fat2MatCores},
  Spromeps in 'chave\Spromeps.pas',
  Check_SSD in 'chave\Check_SSD.pas',
  Fat2Mat_Resumo in 'analise\Fat2Mat_Resumo.pas' {Fat2MatResumo},
  Outros_Conversores in 'outros_conversores\Outros_Conversores.pas' {OutrosConversores},
  acessar_dados in 'outros_conversores\acessar_dados.pas' {AcessarDados},
  Remover_Arquivos in 'outros_conversores\Remover_Arquivos.pas' {RemoverArquivos},
  Estrutura_Conversores in 'outros_conversores\Estrutura_Conversores.pas',
  Janela_Inicial in 'Janela_Inicial.pas' {JanelaInicial},
  Selecionar_Canal_Lista in 'graficos\Selecionar_Canal_Lista.pas' {SelecionarCanalLista1},
  Fat2Mat_Prep_Imp_resumo in 'analise\Fat2Mat_Prep_Imp_resumo.pas' {PrepararImpressaoResumo},
  Fat2Mat_sel_elem_lib in 'analise\Fat2Mat_sel_elem_lib.pas' {Selecionar_Elem_Calculo},
  Confirmar_Descricao in 'aquisicao\Confirmar_Descricao.pas' {ConfirmarDescricao},
  Configurar_AD0 in 'configuracao\Configurar_AD0.pas' {ConfigurarAD1},
  Serial_ST9000 in 'configuracao\Serial_ST9000.pas' {SerialST9000},
  Serial_def in 'configuracao\Serial_def.pas',
  Serial_IO in 'configuracao\Serial_IO.pas' {SerialIO},
  Selecionar_Diretorio in 'analise\Selecionar_Diretorio.pas' {SelecionarDiretorio},
  Layout in 'graficos\Layout.pas' {Def_Layout},
  Preparar_COH in 'analise\Preparar_COH.pas' {PrepararCoerencia},
  Preparar_COH_FT_Canais in 'analise\Preparar_COH_FT_Canais.pas' {PrepararCoerenciaFTCanais},
  Checar_EscalaST9000 in 'configuracao\Checar_EscalaST9000.pas' {ChecarEscala},
  Tipo_Ativo_Global in 'configuracao\Tipo_Ativo_Global.pas' {TipoAtivoGlobal},
  Alterar_senha in 'utilitarios\Alterar_senha.pas' {AlterarSenha},
  Senha in 'utilitarios\Senha.pas' {Senha1},
  Combinar_Canais in 'manipulacao\Combinar_Canais.pas' {CombinarCanais},
  Configurar_Escalas_Graficos in 'aquisicao\Configurar_Escalas_Graficos.pas' {ConfigurarEscalasGraficos},
  Matriz_distribuicao in 'analise\Matriz_distribuicao.pas' {MatrizDistribuicao},
  Preparar_ASD in 'analise\Preparar_ASD.pas' {PrepararASD},
  Concatenar_Arquivos in 'manipulacao\Concatenar_Arquivos.pas' {ConcatenarArquivos},
  Multi_Roseta in 'analise\Multi_Roseta.pas' {Form2},
  Regiao_Excluir in 'graficos\Regiao_Excluir.pas' {RegiaoExcluir},
  RPC_calculo in 'iteracao\RPC_calculo.pas' {RPCCalculo},
  RPC_Preparar_Durabilidade in 'iteracao\RPC_Preparar_Durabilidade.pas' {PrepararDurabilidade},
  RPC_Sequencia_Iteracao in 'iteracao\RPC_Sequencia_Iteracao.pas' {SequenciaIteracao},
  RPC_Janela_display in 'iteracao\RPC_Janela_display.pas' {RPCJanelaDisplay},
  RPC_Janela_RMS in 'iteracao\RPC_Janela_RMS.pas' {RPCJanelaRMS},
  RPC_Janela_Verifica in 'iteracao\RPC_Janela_Verifica.pas' {RPCJanelaVerifica},
  RPC_RMS_Color in 'iteracao\RPC_RMS_Color.pas' {RPC_RMSColor},
  FRF_Configurar_Graficos in 'aquisicao\FRF_Configurar_Graficos.pas' {FRFConfigurarGraficos},
  Mensagem_erro in 'rotinas_basicas\Mensagem_erro.pas' {mensagemerro},
  Selecionar_CanalAD in 'iteracao\Selecionar_CanalAD.pas' {SelecionarCanalAD},
  FRF_Grafico_rotinas in 'aquisicao\FRF_Grafico_rotinas.pas',
  HBM_Constantes in 'HBM\HBM_Constantes.pas',
  HBM_Interface in 'HBM\HBM_Interface.pas' {InterfaceHBM},
  Reamostrar_Arquivo in 'manipulacao\Reamostrar_Arquivo.pas' {ReamostrarArquivo},
  Fat2Mat_Remover_Frames in 'analise\Fat2Mat_Remover_Frames.pas' {Fat2MatRemoverFrames},
  Janela_Durabilidade in 'analise\Janela_Durabilidade.pas' {JanelaDurabilidade},
  Modo_Tapper_Individual in 'manipulacao\Modo_Tapper_Individual.pas' {ModoTapperIndividual},
  Controle_Aquisicao in 'hardware\Controle_Aquisicao.pas' {ControleAquisicao},
  Janela_Rainflow in 'aquisicao\Janela_Rainflow.pas' {JanelaRainflow},
  Preparar_Multi_Filtro in 'analise\Preparar_Multi_Filtro.pas' {PrepararMultiFiltro},
  ParametrosTempo in 'rotinas_extras\ParametrosTempo.pas' {ParametrosArquivoTempo},
  conf_f_escala_bandas in 'analise\conf_f_escala_bandas.pas' {ConfigurarFEscalaBandas},
  Preparar_Multi_Analise in 'analise\Preparar_Multi_Analise.pas' {PrepararMultiAnalise},
  USB_Control in 'hardware\USB_Control.pas' {USBControl},
  USB_Basic in 'hardware\USB_Basic.pas',
  AQPC7_USB in 'AQPC7\AQPC7_USB.pas',
  AQPC7_Basicas in 'AQPC7\AQPC7_Basicas.pas' {AQPC7Basicas},
  RPC_Calcular_FRF in 'iteracao\RPC_Calcular_FRF.pas' {RPC_CalcularFRF},
  RPC_Preparar_Sistema in 'iteracao\RPC_Preparar_Sistema.pas' {RPCPrepararSistema},
  conf_impressora in 'rotinas_impressao\conf_impressora.pas' {Configurar_impressora},
  config_margens in 'rotinas_impressao\config_margens.pas' {COnfigurar_imprimir_margens},
  RPC_Preparar_Teste in 'iteracao\RPC_Preparar_Teste.pas' {RPC_PrepararTeste},
  RPC_Drive_Intermediario in 'iteracao\RPC_Drive_Intermediario.pas' {RPCDriveIntermediario};

{$R *.RES}

begin


//  Tipo_sistema:=2;

  Application.Initialize;

  JanelaInicial:=TJanelaInicial.Create(nil);
  JanelaInicial.Show;   // show a splash screen contain ProgressBar control
  JanelaInicial.Update; // force display of Form5


  JanelaInicial.ProgressBar1.StepBy(10);

// preparando chave e hardware

  if em_desenvolvimento then Com_hardware:=false
  else
  begin
    if not Inicializar_SSD then
    begin
      com_hardware:=false;
      Com_Fat2Mat:=false;
    end;
  end;


//**********************


  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5


  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TDialogoUtil, DialogoUtil);
  Application.CreateForm(TParametrosGeracaoRegular, ParametrosGeracaoRegular);
  Application.CreateForm(TFrequencia_Teste, Frequencia_Teste);
  Application.CreateForm(TConfigurar_Grafico, Configurar_Grafico);
  Application.CreateForm(TCoresTracados, CoresTracados);
  Application.CreateForm(TConfig_Grade, Config_Grade);
  Application.CreateForm(TConfigurarEscalas, ConfigurarEscalas);
  Application.CreateForm(TParametrosGerais, ParametrosGerais);
  Application.CreateForm(TConfigurar_grafico_FTrans, Configurar_grafico_FTrans);
  Application.CreateForm(TSelecionarCanalLista, SelecionarCanalLista);
  Application.CreateForm(TPrepararImpressaoResumo, PrepararImpressaoResumo);
  Application.CreateForm(TSelecionar_Elem_Calculo, Selecionar_Elem_Calculo);
  Application.CreateForm(TConfirmarDescricao, ConfirmarDescricao);
  Application.CreateForm(TSerialIO, SerialIO);
  Application.CreateForm(TSelecionarDiretorio, SelecionarDiretorio);
  Application.CreateForm(TDef_Layout, Def_Layout);
  Application.CreateForm(TPrepararCoerencia, PrepararCoerencia);
  Application.CreateForm(TPrepararCoerenciaFTCanais, PrepararCoerenciaFTCanais);
  Application.CreateForm(TChecarEscala, ChecarEscala);
  Application.CreateForm(TTipoAtivoGlobal, TipoAtivoGlobal);
  Application.CreateForm(TAlterarSenha, AlterarSenha);
  Application.CreateForm(TSenha1, Senha1);
  Application.CreateForm(TCombinarCanais, CombinarCanais);
  Application.CreateForm(TConfigurarEscalasGraficos, ConfigurarEscalasGraficos);
  Application.CreateForm(TMatrizDistribuicao, MatrizDistribuicao);
  Application.CreateForm(TPrepararASD, PrepararASD);
  Application.CreateForm(TConcatenarArquivos, ConcatenarArquivos);
  Application.CreateForm(TPrepararMultiRainflow, PrepararMultiRainflow);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TRegiaoExcluir, RegiaoExcluir);
  Application.CreateForm(TRPCCalculo, RPCCalculo);
  Application.CreateForm(TPrepararDurabilidade, PrepararDurabilidade);
  Application.CreateForm(TSequenciaIteracao, SequenciaIteracao);
  Application.CreateForm(TRPCJanelaDisplay, RPCJanelaDisplay);
  Application.CreateForm(TRPCJanelaRMS, RPCJanelaRMS);
  Application.CreateForm(TRPCJanelaVerifica, RPCJanelaVerifica);
  Application.CreateForm(TRPC_RMSColor, RPC_RMSColor);
  Application.CreateForm(TFRFConfigurarGraficos, FRFConfigurarGraficos);
  Application.CreateForm(Tmensagemerro, mensagemerro);
  Application.CreateForm(TSelecionarCanalAD, SelecionarCanalAD);
  Application.CreateForm(TInterfaceHBM, InterfaceHBM);
  Application.CreateForm(TReamostrarArquivo, ReamostrarArquivo);
  Application.CreateForm(TFat2MatRemoverFrames, Fat2MatRemoverFrames);
  Application.CreateForm(TJanelaDurabilidade, JanelaDurabilidade);
  Application.CreateForm(TModoTapperIndividual, ModoTapperIndividual);
  Application.CreateForm(TControleAquisicao, ControleAquisicao);
  Application.CreateForm(TJanelaRainflow, JanelaRainflow);
  Application.CreateForm(TPrepararMultiFiltro, PrepararMultiFiltro);
  Application.CreateForm(TParametrosArquivoTempo, ParametrosArquivoTempo);
  Application.CreateForm(TParametrosArquivoFreq, ParametrosArquivoFreq);
  Application.CreateForm(TConfigurarFEscalaBandas, ConfigurarFEscalaBandas);
  Application.CreateForm(TPrepararMultiAnalise, PrepararMultiAnalise);
  Application.CreateForm(TUSBControl, USBControl);
  Application.CreateForm(TAQPC7Basicas, AQPC7Basicas);
  Application.CreateForm(TRPC_CalcularFRF, RPC_CalcularFRF);
  Application.CreateForm(TRPCPrepararSistema, RPCPrepararSistema);
  Application.CreateForm(TConfigurar_impressora, Configurar_impressora);
  Application.CreateForm(TCOnfigurar_imprimir_margens, COnfigurar_imprimir_margens);
  Application.CreateForm(TRPC_PrepararTeste, RPC_PrepararTeste);
  Application.CreateForm(TRPCDriveIntermediario, RPCDriveIntermediario);
  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5

  Application.CreateForm(TThreadControle, ThreadControle);
  Application.CreateForm(TPrepararOrdem, PrepararOrdem);
  Application.CreateForm(TPrepararCRO, PrepararCRO);
  Application.CreateForm(TPrepararCoerencia, PrepararCoerencia);
  Application.CreateForm(TPrepararCoerenciaFTCanais, PrepararCoerenciaFTCanais);
  Application.CreateForm(TPrepararEstatisticas, PrepararEstatisticas);
  Application.CreateForm(TPrepararTimeLevel, PrepararTimeLevel);
  Application.CreateForm(TConfigurarFEscalaBandas, ConfigurarFEscalaBandas);
  Application.CreateForm(TLevelNumerico, LevelNumerico);
  Application.CreateForm(TPrepararRainflow, PrepararRainflow);
  Application.CreateForm(TConfigurarEscalasHistogramas, ConfigurarEscalasHistogramas);

  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5

  Application.CreateForm(TAboutBox, AboutBox);
  Application.CreateForm(TEstatNumerico, EstatNumerico);
  Application.CreateForm(TImagemImprimir, ImagemImprimir);
  Application.CreateForm(TCOnfigurar_imprimir_margens, COnfigurar_imprimir_margens);
  Application.CreateForm(TPrepararAtrasarCanais, PrepararAtrasarCanais);
  Application.CreateForm(TParametrosArquivoTempo, ParametrosArquivoTempo);
  Application.CreateForm(TConcatenarArquivos, ConcatenarArquivos);
  Application.CreateForm(TSelecionarCanais, SelecionarCanais);
  Application.CreateForm(TPrepararRetificarCanais, PrepararRetificarCanais);
  Application.CreateForm(TPrepararIntegracao, PrepararIntegracao);

  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5

  Application.CreateForm(TPrepararDerivacao, PrepararDerivacao);
  Application.CreateForm(TPrepararGeracaoRegular, PrepararGeracaoRegular);
  Application.CreateForm(TPrepararRemoverMedia, PrepararRemoverMedia);
  Application.CreateForm(TSelRangeBlocos, SelRangeBlocos);
  Application.CreateForm(TSelCriterio, SelCriterio);
  Application.CreateForm(TPrepararRemoverBlocos, PrepararRemoverBlocos);
  Application.CreateForm(TPrepararConverterArquivos, PrepararConverterArquivos);
  Application.CreateForm(TPrepararRoseta, PrepararRoseta);
  Application.CreateForm(TPrepararFiltro, PrepararFiltro);

  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5

  Application.CreateForm(TCombinarEscalarSinais, CombinarEscalarSinais);
  Application.CreateForm(TPrepararFiltroDigital, PrepararFiltroDigital);
  Application.CreateForm(TRPCGeracaoAleatoria, RPCGeracaoAleatoria);
  Application.CreateForm(TDefinirEspectro, DefinirEspectro);
  Application.CreateForm(TRPCEliminarBandas, RPCEliminarBandas);
  Application.CreateForm(TConfigurar_imprimir, Configurar_imprimir);

  JanelaInicial.ProgressBar1.StepBy(10);
  JanelaInicial.Update; // force display of Form5

  Application.CreateForm(TConfigurar_impressora, Configurar_impressora);
  Application.CreateForm(TTipoEscalas, TipoEscalas);
  Application.CreateForm(TEstatResumo, EstatResumo);
  Application.CreateForm(TPrepararTeste, PrepararTeste);
  Application.CreateForm(TPrepararASD, PrepararASD);
  Application.CreateForm(TJanelaAquisicao, JanelaAquisicao);
  Application.CreateForm(TPrepararRemoverTempo, PrepararRemoverTempo);
  Application.CreateForm(TCalculoRainflow, CalculoRainflow);

  JanelaInicial.ProgressBar1.StepBy(10);

  Application.CreateForm(TDefinirFatorKtKf, DefinirFatorKtKf);
  Application.CreateForm(TFat2Mat2D, Fat2Mat2D);
  Application.CreateForm(TPrepararKfVida, PrepararKfVida);
  Application.CreateForm(TPrepararKtVida, PrepararKtVida);
  Application.CreateForm(TPrepararCRO_FTR, PrepararCRO_FTR);
  Application.CreateForm(TFat2MatPrepImpressao, Fat2MatPrepImpressao);
  Application.CreateForm(TSelecionarElementoSig, SelecionarElementoSig);
  Application.CreateForm(TSelecionarElementoDef, SelecionarElementoDef);
  Application.CreateForm(TFat2MatCores, Fat2MatCores);

  JanelaInicial.ProgressBar1.StepBy(10);

  Application.CreateForm(TFat2MatResumo, Fat2MatResumo);
  Application.CreateForm(TOutrosConversores, OutrosConversores);
  Application.CreateForm(TAcessarDados, AcessarDados);
  Application.CreateForm(TRemoverArquivos, RemoverArquivos);
  Application.CreateForm(TConfigurarAD1, ConfigurarAD1);
  Application.CreateForm(TSerialST9000, SerialST9000);

  JanelaInicial.ProgressBar1.StepBy(10);

  JanelaInicial.free;

  Application.Run;
end.
