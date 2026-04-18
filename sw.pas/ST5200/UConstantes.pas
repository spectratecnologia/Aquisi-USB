unit UConstantes;

interface
  uses Graphics;

const
     TAMANHO_MAXIMO_PACOTE_USB = 64;
     NUM_RETRANSMISSOES = 5;
     NUM_CANAIS = 16;

     VENDOR_ID = $AFFF;
     PRODUCT_ID = $5100;

     SLEEP_ESPERA_ACK = 100;

     ST_STATUS_RD    = $01;
     ST_STATUS_RESET =$02;
     //ST_CONFIG_WR = $03; // obsoleto
     //ST_CONFIG_RD = $04; // obsoleto
     ACK           = $06;
     ST_RESET      = $0F;

     // CONFIGURAÇÂO AD
     ADC_RUN       = $21;
     ADC_STOP      = $22;
     ADC_CONFIG_WR = $23;
     ADC_CONFIG_RD = $24;
     ADC_SNAPSHOT  = $25;
     NACK          = $26;
     ADC_MUX_WR    = $27;
     ADC_MUX_RD    = $28;
     ADC_STATUS    = $29;

     // RAINFLOW
     RF_CONFIG_WR  = $41;
     RF_CONFIG_RD  = $42;
     RF_CLOSE      = $43;
     RF_READ       = $44;
     RF_RESET      = $45;
     RF_COUNTER_RD = $46;
     RF_DATA_WR	   = $47;
     RF_DATA_RD	   = $48;
     RF_PATTERN	   = $5F;

     // CONFIGURAçÃO PGA
     PGA_ALARMS	  = $61;
     PGA_REGS_WR	= $62;
     PGA_REGS_RD	= $63;
     PGA_FOFFS_WR	= $64;
     PGA_FOFFS_RD	= $65;
     PGA_FGAIN_WR	= $66;
     PGA_FGAIN_RD	= $67;
     PGA_VEXC_WR	= $68;
     PGA_VEXC_RD	= $69;
     PGA_OGAIN_WR	= $6A;
     PGA_OGAIN_RD	= $6B;
     PGA_IGAIN_WR	= $6C;
     PGA_IGAIN_RD	= $6D;
     PGA_COFFS_WR	= $6E;
     PGA_COFFS_RD	= $6F;
     PGA_OS_BAL	  = $70;

     FF_CONFIG_WR  = $81;
     FF_CONFIG_RD  = $82;

     TABELA_ESCALAS: array[0..21] of Double = (0.1, 0.2, 0.5, 1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 10000, 20000, 50000, 1000000, 2000000, 5000000, 10000000);
     COR_CANAL_ATIVO  = clLime;
     COR_CANAL_INATIVO = clYellow;

     INFINITAS_AMOSTRAS = 0;

     SIMOUNAO: array[False..True] of string = ('<Não>','<Sim>');

     STRING_TAXA_AMOSTRAGEM     = 'TaxaAmostragem';
     STRING_GERAL               = 'GERAL';
     STRING_FORMATO_SECAO_CANAL = 'Canal %d';
     STRING_ATIVO               = 'Ativo';
     STRING_MNEMONICO           = 'Mnemonico';
     STRING_UE                  = 'UE';
     STRING_FE10V               = 'FE10V';

     // Grafico

     COR_GRADE = clGray;


     // Debug

     CAMINHO_ARQUIVO_LOG = 'C:/logst5000.txt';


     PGA_CBRIDGE : array[1..3] of byte = (1,2,4);
     PGA_IGAIN : array[1..8] of single = (4, 8, 16, 23.27, 32, 42.67, 64, 128);
     PGA_OGAIN : array[1..7] of single = (2, 2.4, 3, 3.6, 4.5, 6, 9);

implementation

end.

