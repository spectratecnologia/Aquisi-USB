unit Converter_Arquivos01;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  Grids, StdCtrls, Buttons, ExtCtrls, OleCtrls, CWUIControlsLib_TLB;

type
  TPrepararConverterArquivos = class(TForm)
    Label1: TLabel;
    LabelArqEstat: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    Label2: TLabel;
    OpenDialog1: TOpenDialog;
    NCanais: TLabel;
    Memo1: TMemo;
    Label3: TLabel;
    BitBtn3: TBitBtn;
    Freq_amo: TCWNumEdit;
    Label4: TLabel;
    Label5: TLabel;
    procedure NomeArquivoTempoDblClick(Sender: TObject);
    procedure NomeArquivoSaidaDblClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure NomeArquivoSaidaChange(Sender: TObject);
  private
    { Private declarations }

    infile1,outfile,titulo1:string;
    opcao:integer;
    function SelecionarArquivoEntrada:boolean;

  public
    { Public declarations }

    function MontarJanela:boolean;
    function executar(var tit1:string; reg1:ptr_param_calculo):TModalResult;

  end;

var
  PrepararConverterArquivos: TPrepararConverterArquivos;

implementation

uses file_io, dialogos_uteis,math, Rotinas_Uteis, ParametrosTempo;{, Executar_Conversao;}

{$R *.DFM}



const
  descricao1_arr:array[1..4]  of string[9] =  ('RPC-PC XP','AQUISI','RPC-PC','RPC III');
  descricao2_arr:array[1..11] of string[25] = ('RPC III','','RPC-PC','NASTRAN','ASCII (Sinal Temporal)',
                                               'ASCII (Rainflow)','ASCII (Range Pair)','ASCII (Tempo em Nível)',
                                               'ASCII (Cruz. p/Nível)','ASCII (AutoEspectro)','ASCII (Rainflow)');


function TPrepararConverterArquivos.Montarjanela:boolean;
var
  fl1:file;
  h1:ptr_file_head;
  tp1,i2,tp2:integer;
  cont1:boolean;
  s1:string;

begin
  NomeArquivoTempo.Text:=infile1;
  NomeArquivoSaida.Text:=outfile;
  tp1:=opcao div 100;
    if tp1>0 then tp2:=opcao - tp1*100 else tp2:=0;

  height:=240;

  case tp1 of
    0:begin
        for i2:=1 to 5 do memo1.Lines[i2-1]:='';
        case opcao of
          2:memo1.Lines[0]:='Converter Arq. LogBook ASC para RPCPC/AQUISI Mi';
          3:memo1.Lines[0]:='Converter Arq. LogBook BIN para RPCPC/AQUISI Mi';
          4:memo1.Lines[0]:='Converter Arq. NASTRAN para RPCPC/AQUISI Mi';
          6:memo1.Lines[0]:='Converter Arq. ASC(Tipo 2) para RPCPC/AQUISI Mi';
          7:memo1.Lines[0]:='Converter Arq. CatMan 3.0 para RPCPC/AQUISI Mi';
          8:memo1.Lines[0]:='Converter Arq. CatMan para RPCPC/AQUISI Mi';
//          8:memo1.Lines[0]:='Converter Arq. ASC(Tipo 3) para RPCPC/AQUISI Mi';
        end;
      end;
    4:begin // arquivo RPC III
        for i2:=1 to 5 do memo1.Lines[i2-1]:='';
        case tp2 of
          1:memo1.Lines[0]:='Conversao de Arquivo RPCIII para RPCPC/AQUISI Mi';
          2:memo1.Lines[0]:='Conversao de Arquivo RPCIII para AQUISI';
          3:memo1.Lines[0]:='Conversao de Arquivo RPCIII para RPCPC';
        end;
      end;
    5,6,7:begin // arquivo ASC
        for i2:=1 to 5 do memo1.Lines[i2-1]:='';
        case tp2 of
          1:memo1.Lines[0]:='Conversao de Arquivo ASCII para RPCPC/AQUISI Mi';
          2:memo1.Lines[0]:='Conversao de Arquivo ASCII para AQUISI';
          3:memo1.Lines[0]:='Conversao de Arquivo ASCII para RPCPC';
        end;
        if tp1=6 then  height:=290;
      end;
    else
    begin
      cont1:=reset_file(fl1,infile1,true);
      if cont1 then
      begin
        new(h1);
        cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
        close_file(fl1);
        if cont1 then
        begin
          for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

          str(h1^.nc:3,s1); TiraEspacos(s1);
          Ncanais.Caption:=s1;
        end;
        dispose(h1);
      end;
    end;  
  end;
  Montarjanela:=cont1;
end;



function TPrepararConverterArquivos.SelecionarArquivoEntrada:boolean;
const arr1:array[1..4] of string[9] = ('RPC-PC XP','Aquisi 32','RPC-PC 08','RPC-PC Mi');
var
  tp1,tp2,i1,i2:integer;
  s1:shortstring;
  ext1:shortstring;
  fl1:file;
  hd1:ptr_file_head;
  cont1:boolean;


begin
  tp1:=opcao div 100;
  if tp1>0 then tp2:=opcao - tp1*100 else tp2:=0;

  case tp1 of
    0:begin
        case opcao of
          2:begin
              OpenDialog1.title:='LogBook ASC p/ RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal ASCII do LogBook|*.TX$';
            end;
          3:begin
              OpenDialog1.title:='LogBook BIN p/ RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal BIN do LogBook|*.DSC';
            end;
          4:begin
              OpenDialog1.title:='NASTRAN p/ RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal ASCII do NASTRAN|*.NST';
            end;
          5:begin
              OpenDialog1.title:='NASTRAN p/ RPCPC/Aquisi Mi';
              OpenDialog1.Filter:='Sinal ASCII do NASTRAN|*.NST';
            end;
          6:begin
              OpenDialog1.title:='ASCII(2) p/ RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal Temporal ASCII (Tipo 2) |*.TXT';
            end;
          7:begin
              OpenDialog1.title:='CatMan 3.0 p/ RPCPC/Aquisi Mi';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (CatMan)|*.*';
            end;
          8,9,10:begin
              OpenDialog1.title:='CatMan p/ RPCPC/Aquisi Mi';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (CatMan)|*.*';
            end;
{          8:begin
              OpenDialog1.title:='ASCII(3) p/ RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal Temporal ASCII (Tipo 3) |*.TXT';
            end;
{          7:begin
              OpenDialog1.title:='RPC III para RPC-PC 99';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (RPC III)|*.RSP|Sinal Temporal de Controle (RPC III)|*.DRVI;
            end;}
        end;
      end;
    1,2:begin
          s1:=descricao1_arr[tp1]+' para '+descricao2_arr[tp2];
          if tp2=2 then
          begin
            if tp1=1 then s1:=s1+'AQUISI' else s1:=s1+'RPC-PC XP';
          end;
          OpenDialog1.title:=s1;

          case tp2 of
            1..5:OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
            6 :OpenDialog1.Filter:='Arquivo Rainflow|*.RNF';
            7 :OpenDialog1.Filter:='Arquivo Range Pair|*.RNF';
            8 :OpenDialog1.Filter:='Arquivo de Tempo em Nível|*.T_L';
            9 :OpenDialog1.Filter:='Arquivo de Cruzamentos por Nível|*.L_C';
            10:OpenDialog1.Filter:='Arquivo de Auto Espectro|*.ASD';
          end;
        end;
    3:begin
        OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
        case tp2 of
          1:s1:='RPC-PC XP';
          2:s1:='AQUISI';
        end;
        s1:=descricao1_arr[tp1]+' para '+s1;
        OpenDialog1.title:=s1;
      end;
    4:begin
        case tp2 of
          1:begin
              OpenDialog1.title:='RPC III para RPCPC/AQUISI Mi';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (RPC III)|*.RSP|Sinal Temporal de Controle (RPC III)|*.DRI';
            end;
          2:begin
              OpenDialog1.title:='RPC III para AQUISI';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (RPC III)|*.RSP|Sinal Temporal de Controle (RPC III)|*.DRI';
            end;
          3:begin
              OpenDialog1.title:='RPC III para RPC-PC';
              OpenDialog1.Filter:='Sinal Temporal de Resposta (RPC III)|*.RSP|Sinal Temporal de Controle (RPC III)|*.DRI';
            end;
        end;
      end;
    5:begin
        OpenDialog1.Filter:='Sinal Temporal ASCII|*.TXT';
        case tp2 of
          1:OpenDialog1.title:='ASCII para RPCPC/AQUISI Mi';
          2:OpenDialog1.title:='ASCII para AQUISI';
          3:OpenDialog1.title:='ASCII para RPC-PC';
        end;
      end;
    6:begin
        OpenDialog1.Filter:='Sinal Temporal ASCII (Instron-Schenck)|*.TXT';
        case tp2 of
          1:OpenDialog1.title:='ASCII(Instron-Schenck) para RPCPC/AQUISI Mi';
          2:OpenDialog1.title:='ASCII(Instron-Schenck) para AQUISI';
          3:OpenDialog1.title:='ASCII(Instron-Schenck) para RPC-PC';
        end;
      end;
    7:begin
        OpenDialog1.Filter:='Sinal Temporal ASCII|*.TXT';
        case tp2 of
          1:OpenDialog1.title:='ASCII-3 para RPCPC/AQUISI Mi';
          2:OpenDialog1.title:='ASCII-3 para AQUISI';
          3:OpenDialog1.title:='ASCII-3 para RPC-PC';
        end;
      end;
  end;

  OpenDialog1.title:='Converter Arquivo: '+OpenDialog1.title;
  Titulo1:=Opendialog1.Title;
  OpenDialog1.FileName:='';
  if OpenDialog1.Execute then
  begin

    { devo checar se o arquivo esta no formato certo }

    cont1:=true;
    if tp1 in [1,2,3] then { rpc99, aquisi, rpcpc }
    begin
      cont1:=reset_file(fl1,OpenDialog1.FileName,true);
      if cont1 then
      begin
        new(hd1);
        cont1:=ler_header(true,0,fl1,hd1,OpenDialog1.FileName,i1);
        dispose(hd1);
        close_file(fl1);
      end;

      if cont1 then
      begin
        cont1:= (tp1=i1) or ((tp1=1) and (i1=4)); // sinal Mi inteiro
        if not cont1 then
          mensagem_erro(441,'Tipo do Arquivo Invalido com o Selecionado.','Arquivo ('+arr1[i1]+'): '+Opendialog1.FileName);
      end;
    end;

    if cont1 then
    begin
      infile1:=OpenDialog1.FileName;

      ext1:=ExtractFileExt(infile1);
      if length(ext1)=0 then ext1:='.RSP';
      outfile:=ChangeFileExt(infile1,'');

      case tp1 of
        0:ext1:='.RSP';
        1,2:begin
              case tp2 of
                1..3:begin
                       if i2=0 then ext1:='.RSP';
                       outfile:=outfile+'a';
                     end;
                4:ext1:='.NST'; // Nastran
                5:ext1:='.TXT';
                6,11:ext1:='.RNE';
                7:ext1:='.RPE';
                8:ext1:='.TLE';
                9:ext1:='.LCE';
                10:ext1:='.ASE';
              end;
            end;
        3:begin
            if i2=0 then ext1:='.RSP';
            outfile:=outfile+'a';
          end;
        4:begin
            if i2=0 then ext1:='.RSP';
            outfile:=outfile+'a';
          end;
        5,6,7:
          begin
            ext1:='.RSP';
            outfile:=outfile;
          end;
      end;

      outfile:=outfile+ext1;
      NomeArquivoTempo.Text:=infile1;
      NomeArquivoSaida.Text:=outfile;

      SelecionarArquivoEntrada :=true;
    end;
  end;
end;


function TPrepararConverterArquivos.Executar(var tit1:string; reg1:ptr_param_calculo):TModalResult;
var
  i1:integer;


begin
  executar:=mrcancel;
  opcao:=reg1.tipo_calculo-8000;


  if (reg1^.FreqAmost<1) or (reg1^.FreqAmost>50000) then reg1^.FreqAmost:=256;
  freq_amo.Value:=reg1^.FreqAmost;

  if SelecionarArquivoEntrada then
  begin
    { devo criar o formulario depois }

    MontarJanela;
    showmodal;

    if ModalResult=MrOk then
    begin
      Executar:=MrOk;
      tit1:=titulo1;
      for i1:=1 to 5 do reg1^.aux_descricao[i1]:=memo1.Lines[i1-1];
      reg1^.infile1:=infile1;
      reg1^.outfile:=outfile;
      reg1^.PontosBloco:=0;  { por enquanto }
      reg1^.FreqAmost:=Freq_amo.Value;
    end;
  end;
  { devo destruir o formulario quando criado }
end;


procedure TPrepararConverterArquivos.NomeArquivoTempoDblClick(Sender: TObject);
begin
  if SelecionarArquivoEntrada then
  begin
    { devo criar o formulario depois }

    MontarJanela;
  end;
end;



procedure TPrepararConverterArquivos.NomeArquivoSaidaDblClick(Sender: TObject);
begin
  { devo pegar a mesma extensao da entrada }

  OpenDialog1.FileName:='*.RSP';

  OpenDialog1.Options:= OpenDialog1.Options - [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options + [ofOverwritePrompt,ofHideReadOnly];

  if OpenDialog1.Execute then NomeArquivoSaida.Text:=OpenDialog1.FileName;

  OpenDialog1.Options:= OpenDialog1.Options + [ofFileMustExist];
  OpenDialog1.Options:= OpenDialog1.Options - [ofOverwritePrompt,ofHideReadOnly];

end;



procedure TPrepararConverterArquivos.BitBtn3Click(Sender: TObject);
begin
  ParametrosArquivoTempo.executar(false,0,infile1);

end;

procedure TPrepararConverterArquivos.BtnOkClick(Sender: TObject);
begin
  ModalResult:=MrOk;
end;

procedure TPrepararConverterArquivos.NomeArquivoSaidaChange(
  Sender: TObject);
begin
  outfile:=NomeArquivoSaida.Text;
end;

end.
