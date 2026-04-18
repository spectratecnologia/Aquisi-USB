unit Mensagem_erro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  Tmensagemerro = class(TForm)
    Image1: TImage;
    texto: TLabel;
    BitBtn1: TBitBtn;
    texto2: TLabel;
    texto1: TLabel;
  private
    { Private declarations }
  public
    procedure executar(ior:integer; s1,s2:string);
  end;

var
  MensagemErro: Tmensagemerro;

implementation

{$R *.DFM}

procedure Tmensagemerro.executar(ior:integer;s1,s2:string);
var s0:string;
begin
  if ior>0 then
  begin
    case ior of
      10001: 	s2:=' Hidraulica Ligada!  ';
      10002: 	s2:=' Hidraulica Desligada';
      10003: 	s2:=' Funcao Bloq. em RUN ';
      10004: 	s2:=' Lim.Max.Ciclos Ating';
      10005: 	s2:=' Loop em Forca       ';
      10006: 	s2:=' Loop em Deslocamento';

      10009: 	s2:=' Erro na Escr.E2PROM';
      10010: 	s2:=' Sistema em Pr.Baixa';
      10100: 	s2:='                     ';
      10200: 	s2:=' Erro nao Catalogado ';

      10500: 	s2:=' INTERLOCK ACIONADO  ';
      10501: 	s2:=' LIM.FORCA ACIONADOS ';
      10502: 	s2:=' LIM.DESL. ACIONADOS ';
      10504: 	s2:=' LIM.Erro DC ACIONADO';

      10550: 	s2:=' EMERGENCIA ACIONADA ';

      10800:  s2:=' TESTE RODANDO       ';
      10801:  s2:=' TAXA AQUISI ERRADA  ';
      10802:  s2:=' TESTE RODANDO 2     ';
      10803:  s2:=' TESTE NAO CONFIGURA ';
      10804:  s2:=' ERRO NO RUN DO TESTE';

      // erros durante processamento

      11001:  s2:=' Bad Trap Int 1 no Rack';
      11002:	s2:=' Bad Trap NMI   no Rack';
      11003:  s2:=' SPI na Resposta';

      11004:	s2:=' ERRO USB no Rack';
      11010:	s2:=' Teclado Habilitado no Rack';
    end;
    str(ior:6,s0);
    s0:='Codigo de Erro: '+s0;
  end
  else s0:='';
  texto.Caption:=s0;
  texto1.Caption:=s1;
  texto2.caption:=s2;

  if visible then show else ShowModal;

end;

end.
