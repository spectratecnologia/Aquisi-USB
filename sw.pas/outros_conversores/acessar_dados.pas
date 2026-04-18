unit acessar_dados;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, Structure;

type
  TAcessarDados = class(TForm)
    ProgressBar1: TProgressBar;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BitBtn1: TBitBtn;
  private
  public

    function converter_Para_Spectra(tp_in,tp_out:integer; nm1,nm2:string):boolean;
    function converter_Para_Padrao(tp_in:integer; nm1,nm2:string):boolean;
    function converter_Para_Diadem(tp_in:integer; nm1,nm2:string):boolean;

  end;

//

function LerHeaderCatMan(fn1:string):boolean;
function LerHeaderDiadem(fn1:string; var com_implicit:boolean):boolean;
function LerHeaderIotech(fn1:string):boolean;
function LerHeaderKyowa(nm1:string):boolean;
function LerHeaderPadrao(nm1:string):boolean;



var
  AcessarDados: TAcessarDados;

implementation

uses dialogos_uteis,file_io, Rotinas_Uteis,Estrutura_Conversores;

{$R *.DFM}

//*****************************************************************************
//
//

function EscreverHeaderSpectra (var fl1:file; Versao:integer; h1:ptr_file_head ;fname:string; echo:boolean):boolean;
var ior,i1:integer;
    aux_h2: ptr_head_aquisi;
    aux_h3: ptr_head_rpc8;
    s1:string;

begin
  EscreverHeaderSpectra:=false;
  if not seek_file(fl1,0,fname,true) then exit;

  Case Versao of
    1:begin        // rpc128 canais
        blockwrite(fl1,h1^,sizeof(h1^));
      end;
    2:begin       // aquisi 32 canais
        new(aux_h2);
        inicializar_header_aquisi(aux_h2);

        if h1^.nc>32 then h1^.nc:=32;

        aux_h2^.npon:=h1^.np;
        aux_h2^.nchn:=h1^.nc;
        aux_h2^.dt:=h1^.dt;
        aux_h2^.df:=h1^.df;
        aux_h2^.nyq:=h1^.freq_amo/2;

        for i1:=1 to h1^.nc do
        begin
          with aux_h2^.chn_desc[i1] do
          begin
            s1:=h1^.desc_can[i1].Nome;    if length(s1)>20 then SetLength(s1,20); name:=s1;
            s1:=h1^.desc_can[i1].Unid;    if length(s1)>10 then SetLength(s1,10); unid:=s1;
            f_scale:=h1^.desc_can[i1].escala_v10;
            stat:=h1^.desc_can[i1].stat;
          end;
        end;

        blockwrite(fl1,aux_h2^,sizeof(aux_h2^));
        dispose(aux_h2);
      end;
    3:begin       // rpcpc
        new(aux_h3);
        Inicializar_header_rpc8(aux_h3);

        if h1^.nc>8 then h1^.nc:=8;

        aux_h3^.np:=h1^.np;
        aux_h3^.nc:=h1^.nc;
        aux_h3^.dt:=h1^.dt;
        aux_h3^.df:=h1^.df;
        aux_h3^.nyq:=h1^.freq_amo/2;

        for i1:=1 to h1^.nc do
        begin
          aux_h3^.f_scale[i1]:=h1^.desc_can[i1].escala_v10;
          s1:=h1^.desc_can[i1].Nome;    if length(s1)>20 then SetLength(s1,15); aux_h3^.nome[i1]:=s1;
          s1:=h1^.desc_can[i1].Unid;    if length(s1)>10 then SetLength(s1,15); aux_h3^.unid[i1]:=s1;
        end;

        blockwrite(fl1,aux_h3^,sizeof(aux_h3^));
        dispose(aux_h3);
      end;
  end;


  ior:=ioresult;
  if (ior<>0) and echo then mensagem_erro(ior,fname,'')
  else
  begin
    if versao=3 then seek_file(fl1,sizeof(arr256),'',false);


  end;
  EscreverHeaderSpectra:= (ior=0);
end;

//*****************************************************************************
//
//

function escrever_dados_128 (pos1:longint; var fl1:file; d1:ptr_vetor_dados; fname:string; echo1:boolean):boolean;
var ior:integer;
begin
  escrever_dados_128:=false;
  if pos1<>-1 then
  begin
    pos1:=pos1-1;
    pos1:=pos1*sizeof(vetor_dados) + sizeof(file_head); { dados  128 canais }
    if not seek_file(fl1,pos1,fname,true) then exit;
  end;

  blockwrite(fl1,d1^,sizeof(vetor_dados));
  ior:=ioresult;
  if (ior<>0) then mensagem_erro(ior,fname,'');
  escrever_dados_128:=true;
end;

//*****************************************************************************
//
//
function LerHeaderCatMan(fn1:string):boolean;
var ior:integer;
    fl1:file;

    total_can:integer; // smallint;

    n_can:integer; // smallint;
    npon: array [1..128] of int64;  // integer;
    n_char:integer;  //smallint;
    ch1:char;

    i1,i2:integer;
    s1:string;
    pos0:integer;
    data_cat:array[1..128] of ptr_double_arr1024;
    bool1:boolean;

    aux:array[1..1024] of char;


begin
  LerHeaderCatMan:=false;
  inicializar_header_file(2,MainHeader);  // por enquanto gero Real

  if reset_file(fl1,fn1,true) then
  begin
    blockread(fl1,aux,sizeof(aux));   ior:=ioresult;
//    blockread(fl1,file_id,sizeof(file_id));   ior:=ioresult;
    if ior=0 then
    begin
      blockread(fl1,total_can,sizeof(total_can));   ior:=ioresult;
      if ior=0 then
      begin

        for i1:=1 to total_can do
        begin
          blockread(fl1,n_can,sizeof(n_can));     ior:=ioresult;  if ior<>0 then break;
          blockread(fl1,npon[i1],sizeof(npon[i1]));       ior:=ioresult;  if ior<>0 then break;
          blockread(fl1,n_char,sizeof(n_char));   ior:=ioresult;  if ior<>0 then break;

          s1:='';
          for i2:=1 to n_char do
          begin
            blockread(fl1,ch1,sizeof(ch1));   ior:=ioresult;  if ior<>0 then break;
            s1:=s1+ch1;
          end;
          if ior<>0 then break;
          MainHeader^.desc_can[i1].Nome:=s1;

          s1:='';
          for i2:=1 to n_char do
          begin
            blockread(fl1,ch1,sizeof(ch1));   ior:=ioresult;  if ior<>0 then break;
            s1:=s1+ch1;
          end;
          if ior<>0 then break;
          MainHeader^.desc_can[i1].unid:=s1;

          // data jogo fora
          s1:='';
          for i2:=1 to n_char do
          begin
            blockread(fl1,ch1,sizeof(ch1));   ior:=ioresult;  if ior<>0 then break;
            s1:=s1+ch1;
          end;
          if ior<>0 then break;

          // hora jogo fora
          s1:='';
          for i2:=1 to n_char do
          begin
            blockread(fl1,ch1,sizeof(ch1));   ior:=ioresult;  if ior<>0 then break;
            s1:=s1+ch1;
          end;
          if ior<>0 then break;

          // comentario
          s1:='';
          for i2:=1 to n_char do
          begin
            blockread(fl1,ch1,sizeof(ch1));   ior:=ioresult;  if ior<>0 then break;
            s1:=s1+ch1;
          end;
          if ior<>0 then break;
        end;

        if ior=0 then
        begin
          bool1:=false;
          for i1:=2 to total_can do
            if npon[i1]<>npon[1] then bool1:=true;

          if bool1 then
            mensagem_erro(2200,'Erro na Formatação do Arquivo.','Todos os canais devem Ter o mesmo númer de Pontos.')
          else
          begin
            MainHeader^.nc:=total_can;

            pos0:=filepos(fl1);

            for i1:=1 to total_can do new(data_cat[i1]);

            for i1:=1 to total_can do dispose(data_cat[i1]);
          end;
        end;
      end;
    end;

    if ior<>0 then
    begin
      mensagem_erro(ior,'Erro acessando Arquivo:','.'+fn1);
    end;

    close_file(fl1);
  end;
end;


function EscreverHeaderCatMan:boolean;

begin
  EscreverHeaderCatMan:=false;

end;

//*****************************************************************************
//
//
function LerHeaderDiadem(fn1:string; var com_implicit:boolean):boolean;
Label 10;
var fl1:text;
    ior,i0,n1:integer;
    s1,s2:string;

    cont1,chn_ok:boolean;
    r1:single; //double;

begin

  LerHeaderDiadem:=false;
  inicializar_header_file(2,MainHeader);
  com_implicit:=false;

  assign(fl1,fn1);
  reset(fl1);
  ior:=ioresult;
  if ior=0 then
  begin
    while not eof(fl1) do
    begin
      readln(fl1,s1);
      ior:=ioresult;
      if ior<>0 then goto 10;

      if s1='#BEGINGLOBALHEADER' then
      begin
        // lendo o header principal

        cont1:=false;
        repeat
          readln(fl1,s1);
          ior:=ioresult;
          if ior<>0 then goto 10;

          if s1='#ENDGLOBALHEADER' then cont1:=true
          else
          begin
            i0:=pos(',',s1);  s2:=copy(s1,1,i0-1);

            if not Converte_string_inteiro(s2,n1) then goto 10;
            s2:=copy(s1,i0+1,length(s1)-i0-1);

            case n1 of
              112:if s2='High -> Low'then
                  begin
                  end;
            end;
          end;
        until cont1;
      end
      else
      begin
        if s1='#BEGINCHANNELHEADER' then
        begin
          inc(MainHeader^.nc);
          cont1:=false;
          chn_ok:=true;
          repeat
            readln(fl1,s1);
            ior:=ioresult;
            if ior<>0 then goto 10;

            if s1='#ENDCHANNELHEADER' then cont1:=true
            else
            begin
              if chn_ok then     // para excluir os IMPLICIT
              begin
                i0:=pos(',',s1);  s2:=copy(s1,1,i0-1);

                if not Converte_string_inteiro(s2,n1) then goto 10;
                s2:=copy(s1,i0+1,length(s1)-i0);

                with mainHeader^.desc_can[MainHeader^.nc] do
                begin
                  case n1 of
                    200:begin
                          if length(s2)>50 then SetLength(s2,50);
                          Nome:=s2;
                        end;
                    202:begin
                          if length(s2)>15 then SetLength(s2,15);
                          Unid:=s2;
                        end;
                    210:begin
                          if s2='IMPLICIT' then
                          begin
                            chn_ok:=false;
                            dec(MainHeader^.nc);
                            com_implicit:=true;
                          end;
                        end;
                    213:if s2='CHANNEL'then aux_byte0:=1 else aux_byte0:=2;
                    214:begin
                          if s2='INT16' then aux_byte1:=1
                          else if s2='INT32' then aux_byte1:=2
                          else if s2='WORD8' then aux_byte1:=3
                          else if s2='WORD16' then aux_byte1:=4
                          else if s2='WORD32' then aux_byte1:=5
                          else if s2='TWOC12' then aux_byte1:=6
                          else if s2='TWOC16' then aux_byte1:=7
                          else if s2='REAL32' then aux_byte1:=8
                          else if s2='REAL48' then aux_byte1:=9
                          else if s2='REAL64' then aux_byte1:=10
                          else if s2='MSREAL32' then aux_byte1:=11
                          else if s2='ASCII' then aux_byte1:=12;


                          if not (aux_byte1 in [1,8,9]) then
                          begin
                            ior:=10;
                            goto 10;
                          end;

                        end;

                    220:if converte_string_inteiro(s2,n1) then aux_int0:=n1;

                    240:if converte_string_Real(s2,r1) then aux_real0:=r1;
                    241:if converte_string_Real(s2,r1) then aux_real1:=r1;
                    250:if converte_string_Real(s2,r1) then stat[1]:=r1;
                    251:if converte_string_Real(s2,r1) then stat[2]:=r1;
                  end;
                end;
              end;
            end;
          until cont1;
        end;
      end;
    end;

    MainHeader^.np:=MainHeader^.desc_can[1].aux_int0;
    MainHeader^.dt:= (MainHeader^.desc_can[1].stat[2]-MainHeader^.desc_can[1].stat[1])/ (MainHeader^.np-1);
    MainHeader^.freq_amo:=1/MainHeader^.dt;

    MainHeader^.pt_frame:=1;
    MainHeader^.df:=MainHeader^.freq_amo/pt_calc_freq[MainHeader^.pt_frame];

10:

    if (ior>0) or (MainHeader^.nc=0) then Mensagem_erro(3300,'Arquivo Selecionado Inválido.','Verifique formato')
    else LerHeaderDiadem:=true;

    close(fl1);
    ior:=ioresult;
  end;

end;

//

function EscreverHeaderDiadem(fn1:string):boolean;
label 10;
var fl0:text;
    s0,s1,s2:string;
    i1,ior:integer;

begin
  EscreverHeaderDiadem:=false;

  s0:=ChangeFileExt(fn1,'');

  AssignFile(fl0,s0+'.DAT');
  rewrite(fl0);
  ior:=ioresult;   if ior<>0 then goto 10;

  writeln(fl0,'DIAEXTENDED  {@:ENGLISH');    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#BEGINGLOBALHEADER');         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'1,WINDOWS');                  ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'2,{@R:202');                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'101,---');                    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'102,');                       ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'103,---');                    ior:=ioresult; if ior<>0 then goto 10;

  FormatSettings.DateSeparator := '.';
  s2:=FormatDateTime('dd/mm/yyyy',date);
  writeln(fl0,'104,',s2);                    ior:=ioresult; if ior<>0 then goto 10;

  FormatSettings.TimeSeparator := ':';
  s2:=FormatDateTime('hh/mm/ss',time);

  writeln(fl0,'105,',s2);                    ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'110,#dd.mm.yyyy hh:nn:ss');   ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'111, 9.90000000000003E+0034');ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'112,High -> Low');            ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#ENDGLOBALHEADER');           ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'#BEGINCHANNELHEADER');                   ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'200,Tempo');                             ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'202,s');                                 ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'210,EXPLICIT');                          ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0,'211,',ExtractFileName(s0),'.R48');       ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'213,CHANNEL');                           ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'214,REAL48');                            ior:=ioresult; if ior<>0 then goto 10;
  str(MainHeader^.np:10,s1);                 TiraEspacos(s1);
  writeln(fl0,'220,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'221,1');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'240,0');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'241,1');                                  ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'250,0');                                  ior:=ioresult; if ior<>0 then goto 10;

  str(MainHeader^.np*MainHeader^.dt:14:6,s1);   TiraEspacos(s1);
  writeln(fl0,'251,',s1);         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'252,No');                 ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'253,increasing');         ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'260,Numeric');            ior:=ioresult; if ior<>0 then goto 10;
  writeln(fl0,'#ENDCHANNELHEADER');      ior:=ioresult; if ior<>0 then goto 10;

  writeln(fl0);                              ior:=ioresult; if ior<>0 then goto 10;

  for i1:=1 to MainHeader^.nc do
  begin

    writeln(fl0,'#BEGINCHANNELHEADER');                   ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'200,',MainHeader^.desc_can[i1].nome);                             ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'202,',MainHeader^.desc_can[i1].unid);                                 ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'210,EXPLICIT');                          ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'211,',ExtractFileName(s0),'.R48');       ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'213,CHANNEL');                           ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'214,REAL48');                            ior:=ioresult; if ior<>0 then goto 10;
    str(MainHeader^.np:12,s1);                     TiraEspacos(s1);
    writeln(fl0,'220,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
    str((MainHeader^.np*i1+1):12,s1);              TiraEspacos(s1);
    writeln(fl0,'221,',s1);                                  ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'240,0');                                  ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'241,1');                                  ior:=ioresult; if ior<>0 then goto 10;

    str(MainHeader^.desc_can[i1].stat[1]:14:6,s1); TiraEspacos(s1);
    writeln(fl0,'250,',s1);                                ior:=ioresult; if ior<>0 then goto 10;

    str(MainHeader^.desc_can[i1].stat[2]:14:6,s1); TiraEspacos(s1);
    writeln(fl0,'251,',s1);                                ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'252,No');                                 ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'253,,not monotone');                         ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'260,Numeric');                            ior:=ioresult; if ior<>0 then goto 10;
    writeln(fl0,'#ENDCHANNELHEADER');                      ior:=ioresult; if ior<>0 then goto 10;

    writeln(fl0);                                          ior:=ioresult; if ior<>0 then goto 10;

  end;

  ior:=0;
10:

  if ior<>0 then
  begin
     Mensagem_erro(ior,'Erro acessando Arquivo Selecionado .','. '+s1+'.DAT');
     exit;
  end;

  EscreverHeaderDiadem:= (ior=0);

  closeFile(fl0);
  ior:=ioresult;

end;


function LerDadosDiadem(var fl1:file; blc1,pt_blc,size1:integer; data1:ptr_vetor_dados; com_implicit:boolean):boolean;
var ior,i0,i1,i2,nc1,pos1,mult1:integer;

    vet0:array [1..128] of ^ivetor_dados; //byte;
    vet1:array [1..128] of ptr_vetor_dados;
    vet2:array [1..128] of ^vetor_r48;


begin
  LerDadosDiadem:=false;

  nc1:=MainHeader^.nc;

  if not com_implicit then inc(nc1); 

  mult1:=0;
  case MainHeader^.desc_can[1].aux_byte1 of
    1 :begin
         for i2:=1 to nc1 do new(vet0[i2]);//'INT16'
         mult1:=2;
       end;
    2 :;// 'INT32'
    3 :;// 'WORD8'
    4 :;// 'WORD16'
    5 :;// 'WORD32'
    6 :;// 'TWOC12'
    7 :;// 'TWOC16'
    8 :begin
         for i2:=1 to nc1 do new(vet1[i2]); // 'REAL32'
         mult1:=4;
       end;
    9 :begin
         for i2:=1 to nc1 do new(vet2[i2]); // 'REAL48'
         mult1:=6;
       end;
    10:; // 'REAL64'
    11:; // 'MSREAL32'
    12:; // 'ASCII'
  end;

  fillchar(data1^,sizeof(data1^),0);

  ior:=100;
  for i1:=1 to nc1 do
  begin
    pos1:= MainHeader^.np*(i1-1) + (blc1-1)*pt_blc;


    if seek_file(fl1, pos1*mult1,'',false) then
    begin
      case MainHeader^.desc_can[1].aux_byte1 of
        1 :blockread(fl1,vet0[i1]^,size1*2);  //'INT16'
        2 :;// 'INT32'
        3 :;// 'WORD8'
        4 :;// 'WORD16'
        5 :;// 'WORD32'
        6 :;// 'TWOC12'
        7 :;// 'TWOC16'
        8 :blockread(fl1,vet1[i1]^,size1*4);  // 'REAL32'
        9 :blockread(fl1,vet2[i1]^,size1*6);// 'REAL48'
        10:; // 'REAL64'
        11:; // 'MSREAL32'
        12:; // 'ASCII'
      end;

      ior:=ioresult;
      if ior<>0 then break;

    end;
  end;

  if ior=0 then
  begin
    i0:=1;

    case MainHeader^.desc_can[1].aux_byte1 of
      1:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet0[i2]^[i1]*MainHeader^.desc_can[i2].aux_real1 + MainHeader^.desc_can[i2].aux_real0;
              inc(i0);
            end;
        end;
      8:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet1[i2]^[i1];
              inc(i0);
            end;
        end;
      9:begin
          for i1:=1 to size1 do
            for i2:=2 to nc1 do
            begin
              data1^[i0]:= vet2[i2]^[i1];
              inc(i0);
            end;
        end;
    end;


  end;

  LerDadosDiadem:=(ior=0);

  case MainHeader^.desc_can[1].aux_byte1 of
    1 :for i2:=1 to nc1 do dispose(vet0[i2]);//'INT16'
    2 :;// 'INT32'
    3 :;// 'WORD8'
    4 :;// 'WORD16'
    5 :;// 'WORD32'
    6 :;// 'TWOC12'
    7 :;// 'TWOC16'
    8 :for i2:=1 to nc1 do dispose(vet1[i2]); // 'REAL32'
    9 :for i2:=1 to nc1 do dispose(vet2[i2]); // 'REAL48'
    10:; // 'REAL64'
    11:; // 'MSREAL32'
    12:; // 'ASCII'
  end;



end;



//*****************************************************************************
//
//
function LerHeaderIotech(fn1:string):boolean;
var
  head1:head_Iotech;
  reg_ch1:chan_iotech;
  fl1:file;

  ior,i1,i2:integer;
  d1:array[1..32] of smallint;

{
    Version:double;
    dFreq:double;
    nchn:longint;
    nPreScans:longint;
    NumScans:longint;
    NRates:longint;
    TrgType:longint;
    TrgChn:longint;
    RawDataType:longint;  // 2-4 byte float binary data
    lastSeg:longint;
    Reserv3:longint;
    Reserv4:longint;
  end;


  chan_iotech = record
    chan:longint;
    sLabel:array[1..16] of char;
    sUnit :array[1..16] of char;
    reserv00:longint;
    chanType:longint;
    reserv01:longint;
    reserv0:double;
    m:double;
    b:double;
    lo_lim:double;
    hi_lim:double;
    reserv1:double;
    reserv2:longint;
    reserv3:longint;
    reserv4:longint;
    reserv5:longint;
}

begin
  LerHeaderIotech:=false;
  inicializar_header_file(2,MainHeader);

  if reset_file(fl1,fn1,true) then
  begin
    blockread(fl1,d1,sizeof(d1));
    seek(fl1,0);

    blockread(fl1,head1,sizeof(head1));
    ior:=ioresult;
    if ior=0 then
    begin

      MainHeader^.nc:=head1.nchn;
      MainHeader^.freq_amo:=head1.dFreq;
      MainHeader^.np:=head1.NumScans;//+head1.nPreScans;
      MainHeader^.dt:=1/MainHeader^.freq_amo;

      for i1:=1 to head1.nchn do
      begin
        blockread(fl1,reg_ch1,sizeof(reg_ch1));
        ior:=ioresult;
        if ior<>0 then break;

        with MainHeader^.desc_can[i1] do
        begin
          nome:='';
          i2:=1;
          while (reg_ch1.sLabel[i2]<>#0) and (i2<=16) do
          begin
            Nome:=Nome+reg_ch1.sLabel[i2];
            inc(i2);
          end;
          mnemo:=nome;

          unid:='';
          i2:=1;
          while (reg_ch1.sunit[i2]<>#0) and (i2<=16) do
          begin
            Unid:=Unid+reg_ch1.sunit[i2];
            inc(i2);
          end;
        end;
      end;
    end;

    if ior<>0 then
    begin
      mensagem_erro(ior,'Erro acessando Arquivo:','.'+fn1);
    end;

    close_file(fl1);

    LerHeaderIotech:=(ior=0);
  end;
end;


function LerDadosIotech(var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;
var ior:integer;

begin
  LerDadosIotech:=false;

  if seek_file(fl1, pos1,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosIotech:=(ior=0);
  end;
end;


//*****************************************************************************
//
//
function LerHeaderKyowa(nm1:string):boolean;
var ior,i1,i2:integer;
    fl1:file;
    arr1:array[1..12] of byte;
begin
  LerHeaderKyowa:=false;
  inicializar_header_file(2,MainHeader);
  if not reset_file(fl1,nm1,true) then exit;

  blockread(fl1,arr1,sizeof(arr1));
  ior:=ioresult;
  if ior<>0 then mensagem_erro(ior,'',nm1)
  else
  begin
    i1:=arr1[1];  MainHeader^.nc:=i1*256+arr1[2];
    i1:=arr1[3];  i1:= i1*256+arr1[4];
    i2:=arr1[5];  i2:= i2*256+arr1[6];
    MainHeader^.np:= i1*10000+i2;

    i1:=arr1[7];
    i1:=i1*256+arr1[8];  // provisorio

    MainHeader^.pt_frame:=1;
    for i2:=1 to 4 do
      if i1=pt_calc_freq[i2] then MainHeader^.pt_frame:=i2;

    i1:=arr1[9];   i1:= i1*256+arr1[10];
    i2:=arr1[11];  i2:= i2*256+arr1[12];

    i2:=i1*10000 + i2;
    if (i2>0) then
    begin
      MainHeader^.freq_amo:= i2;
      MainHeader^.dt:=1/i2;

      LerHeaderKyowa:=true;
    end;
  end;
  close_file(fl1);
end;

//

function EscreverHeaderKyowa:boolean;
begin
  EscreverHeaderKyowa:=false;
end;

//

function LerDadosKyowa(var fl1:file; pos1,size1:integer; data1:ptr_vetor_byte):boolean;
var ior:integer;


begin
  LerDadosKyowa:=false;

  if seek_file(fl1, pos1 + 12 ,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosKyowa:=(ior=0);
  end;
end;

//*****************************************************************************
//
//
function LerHeaderPadrao(nm1:string):boolean;
var ior:integer;
    fl1:file;
    arr1:array[1..6] of single;
begin
  LerHeaderPadrao:=false;
  inicializar_header_file(2,MainHeader);
  if not reset_file(fl1,nm1,true) then exit;

  blockread(fl1,arr1,sizeof(arr1));
  ior:=ioresult;
  if ior<>0 then mensagem_erro(ior,'',nm1)
  else
  begin
    MainHeader^.nc:= round(arr1[3]);
    MainHeader^.np:= round(arr1[4]);
    if arr1[6]>0 then
    begin
      MainHeader^.freq_amo:=1/arr1[6];
      MainHeader^.dt:=arr1[6];

      LerHeaderPadrao:=true;
    end;
  end;
  close_file(fl1);
end;

//

function EscreverHeaderPadrao(var fl1:file; nm1:string) :boolean;
var ior:integer;
    r1:single;
begin
  EscreverHeaderPadrao:=false;

  if not seek_file(fl1,0,nm1,true) then exit;

  r1:=0;
  blockwrite(fl1,r1,sizeof(r1));  // data
  ior:=ioresult;
  if ior=0 then
  begin
    blockwrite(fl1,r1,sizeof(r1));   // hora
    ior:=ioresult;
    if ior=0 then
    begin
      r1:= MainHeader^.nc;
      blockwrite(fl1,r1,sizeof(r1));   // n. canais
      ior:=ioresult;
      if ior=0 then
      begin
        r1:= MainHeader^.np;
        blockwrite(fl1,r1,sizeof(r1));   // n. canais
        ior:=ioresult;
        if ior=0 then
        begin
          r1:= 0;
          blockwrite(fl1,r1,sizeof(r1));   // vago
          ior:=ioresult;
          if ior=0 then
          begin
            r1:= MainHeader^.dt;
            blockwrite(fl1,r1,sizeof(r1));   // dt
            ior:=ioresult;
          end;
        end;
      end;
    end;
  end;

  if ior<>0 then mensagem_erro(ior,'',nm1) else EscreverHeaderPadrao:=true;

end;

//

function LerDadosPadrao(var fl1:file; pos1,size1:integer; data1:ptr_vetor_dados ):boolean;
var ior:integer;

begin
  LerDadosPadrao:=false;

  if seek_file(fl1, pos1 + 24 ,'',false) then
  begin
    fillchar(data1^,sizeof(data1^),0);
    blockread(fl1,data1^,size1);
    ior:=ioresult;
    LerDadosPadrao:=(ior=0);
  end;
end;

//*****************************************************************************
//
//
function TAcessarDados.converter_Para_Spectra(tp_in,tp_out:integer; nm1,nm2:string):boolean;
label 10;

var
  fl_in,fl_out:file;
  tot_bl,pt_blc,pt_last,auxi:integer;
  i1,i2,i3,nblc,nc1,np1,np2,np3,np4,ior:integer;
  auxr:single;
  data0,data1:ptr_vetor_dados;
  arq_ok:boolean;
  ar1:^smallint;
  auxw:word;

  blc2:integer;

  data3:ptr_vetor_byte;

  data2:array[1..32] of ptr_arr256;
  media,min,max:array[1..128] of double;

  s1:string;
  com_implicit:boolean;


begin
  converter_Para_Spectra:=false;
  ar1:=@auxw;

  if nm1=nm2 then
  begin
    mensagem_erro(800,'Arquivo a gerar nao pode ter o mesmo nome da Origem.','');
    exit;
  end;

  case tp_in of
    1:;  // CatMan
    2:begin
        if not LerHeaderDiadem(nm1,com_implicit) then exit;  //Diadem
        s1:=ChangeFileExt(nm1,'');
        case MainHeader^.desc_can[2].aux_byte1 of
          1:nm1:=s1+'.I16';
          8:nm1:=s1+'.R32';
          9:nm1:=s1+'.R48';
        end;

        if not com_implicit then dec(MainHeader^.nc);

      end;
    3:begin
        if not LerHeaderIotech(nm1) then exit;  // Iotech
        s1:=ChangeFileExt(nm1,'');
        nm1:=s1+'.BIN';
      end;
    4:if not LerHeaderKyowa(nm1) then exit;   // Kyowa
    5:if not LerHeaderPadrao(nm1) then exit;   // Padrao
  end;

  if not reset_file(fl_in,nm1,true) then exit;

  if not rewrite_file(fl_out,nm2,true) then
  begin
    close_file(fl_in);
    exit;
  end;

  Label2.Caption:=nm1;
  Label4.Caption:=nm2;
  AcessarDados.Show;

  nc1:=MainHeader^.nc;
  case tp_out of
    1: if nc1>128 then MainHeader^.nc:=128;
    2: if nc1>32 then MainHeader^.nc:=32;
    3: if nc1>8 then MainHeader^.nc:=8;
  end;

  new(data0);
  new(data1);
  new(data3);
  for i1:=1 to MainHeader^.nc do
  begin
    new(data2[i1]);
    min[i1]:=1e30;
    max[i1]:=-1e30;
    media[i1]:=0;
  end;

  arq_ok:=false;

  ior:=100;

  if EscreverHeaderSpectra (fl_out,tp_out,mainHeader,nm2,true) then
  begin
    pt_blc:=(32768 div nc1);                    { pontos por bloco }
    tot_bl:=((MainHeader^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=MainHeader^.np - pt_blc*(tot_bl-1);

    np2:=0;
    blc2:=0;

    ProgressBar1.Max:=tot_bl;
    ProgressBar1.Position:=0;

    np4:=0;


    for i1:=1 to tot_bl do
    begin
      if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;

      case tp_in of
        1:;  // CatMan
        2:if not LerDadosDiadem(fl_in,i1,pt_blc,auxi,data0,com_implicit) then goto 10;  //  Diadem
        3:if not LerDadosIotech(fl_in,(i1-1)*(pt_blc*nc1*4), (auxi*nc1*4), data0) then goto 10;  // Iotech
        4:begin  // Kyowa
            if not LerDadosKyowa(fl_in,(i1-1)*(pt_blc*nc1*2), (auxi*nc1*2), data3) then goto 10;
            for i2:=1 to auxi*nc1 do
            begin
              auxw:=(data3^[2*i2-1] shl 8 ) + data3^[2*i2];
              data0^[i2]:=ar1^*pt_calc_freq[mainHeader^.pt_frame]*0.0005;
            end;
          end;
        5:if not LerDadosPadrao(fl_in,(i1-1)*(pt_blc*nc1*4), (auxi*nc1*4), data0) then goto 10;  // Padrao
      end;

      np1:=0;
      for i2:=1 to auxi do
      begin
        for i3:=1 to mainHeader^.nc do
        begin
          if data0^[np1+i3]>max[i3] then max[i3]:=data0^[np1+i3];
          if data0^[np1+i3]<min[i3] then min[i3]:=data0^[np1+i3];
          media[i3]:=media[i3]+data0^[np1+i3];
        end;
        np1:=np1+nc1;
      end;

      np3:=0;

      case tp_out of
        1:if (nc1=MainHeader^.nc) then     // dados rpc2000
          begin
            if not escrever_dados_128 (-1,fl_out,data0,nm2,true) then goto 10;
          end
          else
          begin
            repeat
              for i2:=1 to nc1 do
              begin
                inc(np2);
                data1^[np2]:=data0^[np3+i2];
              end;

              if (np2+MainHeader^.nc)>32768 then
              begin
                if not escrever_dados_128 (-1,fl_out,data1,nm2,true) then goto 10;
                np2:=0;
                fillchar(data1^,sizeof(data1^),0);
              end;

              np3:=np3+nc1;
            until (np3>32768) or (np3>(auxi*nc1));

          end;
        2,3:  // dados aquisi ou rpcpc
          begin
            repeat
              inc(np2);
              inc(np4);
              for i2:=1 to MainHeader^.nc do
                data2[i2]^[np2]:=data0^[np3+i2];

              if (np2>=256) then
              begin
                inc(blc2);
                for i2:=1 to mainHeader^.nc do
                begin
                  i3:=filepos(fl_out);
                  i3:=i2;
                  blockwrite(fl_out,data2[i3]^,sizeof(data2[i3]^));
                  ior:=ioresult;
                  if ior<>0 then goto 10;
                  fillchar(data2[i3]^,sizeof(data2[i3]^),0);
                end;
                np2:=0;
              end;
              np3:=np3+nc1;
            until (np3>=32768) or (np3>=(auxi*nc1));
          end;
      end;
      ProgressBar1.StepBy(1);
    end;

    if np2>0 then
    begin
      case tp_out of
        2:if not escrever_dados_128 (-1,fl_out,data1,nm2,true) then goto 10;
        3:begin
            MainHeader^.np:=(((MainHeader^.np-1) div 256)+1)*256;
            for i1:=np2+1 to 256 do
            begin
              for i2:=1 to MainHeader^.nc do
                data2[i2]^[i1]:=data2[i2]^[np2];
            end;
            for i2:=1 to MainHeader^.nc do
            begin
              blockwrite(fl_out,data2[i2]^,sizeof(data2[i2]^));
              ior:=ioresult;
              if ior<>0 then goto 10;
            end;
          end;
      end;
    end;


    if tp_in=2 then
    begin
      for i1:=1 to mainHeader^.nc do
        MainHeader^.desc_can[i1]:=MainHeader^.desc_can[i1+1];
    end;

    for i1:=1 to mainHeader^.nc do
    begin
      media[i1]:=media[i1]/mainHeader^.np;
      if abs(max[i1])>abs(min[i1]) then auxr:=abs(max[i1]) else auxr:=abs(min[i1]);
      MainHeader^.desc_can[i1].escala_v10:=auxr;
      MainHeader^.desc_can[i1].stat[1]:=min[i1];
      MainHeader^.desc_can[i1].stat[2]:=max[i1];
      MainHeader^.desc_can[i1].stat[3]:=media[i1];
    end;

    if not EscreverHeaderSpectra (fl_out,tp_out,mainHeader,nm2,true) then goto 10;
    
    Arq_ok:=true;
    ior:=0;
  end;

10:

  dispose(data0);
  dispose(data1);
  dispose(data3);
  for i1:=1 to MainHeader^.nc do dispose(data2[i1]);

  close_file(fl_in);
  close_file(fl_out);
  Converter_Para_Spectra:=Arq_Ok;

  if (ior<>0) then mensagem_erro(ior,'',nm2);


  AcessarDados.Hide;

end;


//*****************************************************************************
//
//
function TAcessarDados.converter_Para_Padrao(tp_in:integer; nm1,nm2:string):boolean;
label 10;
var
  fl_in,fl_out:file;
  ver1:integer;
  tot_bl,pt_blc,pt_last,auxi,nc1:integer;
  i1,i2,ior:integer;

  data0,data1:ptr_vetor_dados;
  data3:ptr_vetor_byte;

  Arq_Ok:boolean;

  ar1:^smallint;
  s1:string;

  auxw:word;
  com_implicit:boolean;

begin
  converter_Para_Padrao:=false;
  ar1:=@auxw;

  if nm1=nm2 then
  begin
    mensagem_erro(800,'Arquivo a gerar nao pode ter o mesmo nome da Origem.','');
    exit;
  end;

  case tp_in of
    1:begin
        if not reset_file(fl_in,nm1,true) then exit;
        if not Ler_Header(true,0,fl_in,MainHeader,nm1,ver1) then
        begin
          close_file(fl_in);
          exit;
        end;
      end;
    2:;  // CatMan
    3:begin  // Diadem
        if not LerHeaderDiadem(nm1,com_implicit) then exit;  //Diadem

        s1:=ChangeFileExt(nm1,'');
        case MainHeader^.desc_can[1].aux_byte1 of
          1:nm1:=s1+'.I16';
          8:nm1:=s1+'.R32';
          9:nm1:=s1+'.R48';
        end;

        if not com_implicit then dec(MainHeader^.nc);
      end;
    4:;  // Iotech
    5:if not LerHeaderKyowa(nm1) then exit;   // Kyowa
  end;

  if tp_in>1 then
    if not reset_file(fl_in,nm1,true) then exit;

  if not rewrite_file(fl_out,nm2,true) then
  begin
    close_file(fl_in);
    exit;
  end;


  Label2.Caption:=nm1;
  Label4.Caption:=nm2;
  AcessarDados.Show;


  new(data0);
  new(data1);
  new(data3);

  arq_ok:=false;

  if EscreverHeaderPadrao(fl_out,nm2) then
  begin
    nc1:=MainHeader^.nc;
    pt_blc:=(32768 div nc1);                    { pontos por bloco }
    tot_bl:=((MainHeader^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=MainHeader^.np - pt_blc*(tot_bl-1);


    ProgressBar1.Max:=tot_bl;
    ProgressBar1.Position:=0;

    for i1:=1 to tot_bl do
    begin
      if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;

      case tp_in of
        1:begin  // Spectra
            if not ler_dados_tempo(ver1,MainHeader,data0,(i1-1),nm1,fl_in,true) then exit;
          end;
        2:;  // CatMan
        3:if not LerDadosDiadem(fl_in,i1,pt_blc,auxi,data0,com_implicit) then goto 10;  //  Diadem
        4:;  // Iotech
        5:begin  // Kyowa
            if not LerDadosKyowa(fl_in,(i1-1)*(pt_blc*nc1*2), (auxi*nc1*2), data3) then goto 10;
            for i2:=1 to auxi*nc1 do
            begin
              auxw:=(data3^[2*i2-1] shl 8 ) + data3^[2*i2];
              data0^[i2]:=ar1^*pt_calc_freq[mainHeader^.pt_frame]*0.0005;
            end;
          end;
      end;


      blockwrite(fl_out,data0^,auxi*nc1*4);
      ior:=ioresult;
      if ior<>0 then goto 10;

      ProgressBar1.StepBy(1);

    end;

    if tp_in=2 then
    begin
      for i1:=1 to mainHeader^.nc do
        MainHeader^.desc_can[i1]:=MainHeader^.desc_can[i1+1];
    end;

    if EscreverHeaderPadrao(fl_out,nm2) then Arq_Ok:=true;
  end;

10:

  dispose(data0);
  dispose(data1);
  dispose(data3);


  close_file(fl_in);
  close_file(fl_out);
  Converter_Para_Padrao:=Arq_Ok;

  if ior<>0 then mensagem_erro(ior,'',nm2);

  AcessarDados.Hide;

end;




//*****************************************************************************
//
//
function TAcessarDados.converter_Para_Diadem(tp_in:integer; nm1,nm2:string):boolean;
label 10;
var
  fl_in,fl_out:file;
  ver1:integer;
  tot_bl,pt_blc,pt_last,auxi,nc1:integer;
  i0,i1,i2,ior:integer;

  data0,data1:ptr_vetor_dados;
  data3:ptr_vetor_byte;
  data4:^vetor_r48;

  Arq_Ok:boolean;

  ar1:^smallint;
  auxw:word;

begin
  converter_Para_Diadem:=false;
  ar1:=@auxw;

  if nm1=nm2 then
  begin
    mensagem_erro(800,'Arquivo a gerar nao pode ter o mesmo nome da Origem.','');
    exit;
  end;

  case tp_in of
    1:begin                      // spectra
        if not reset_file(fl_in,nm1,true) then exit;
        if not Ler_Header(true,0,fl_in,MainHeader,nm1,ver1) then
        begin
          close_file(fl_in);
          exit;
        end;
      end;
    2:;  // CatMan
    3:if not LerHeaderKyowa(nm1) then exit;   // Kyowa
    4:if not LerHeaderPadrao(nm1) then exit;   // Padrao
  end;

  if tp_in>1 then
    if not reset_file(fl_in,nm1,true) then exit;

  if not rewrite_file(fl_out,nm2,true) then
  begin
    close_file(fl_in);
    exit;
  end;

  Label2.Caption:=nm1;
  Label4.Caption:=nm2;
  AcessarDados.Show;


  new(data0);
  new(data1);
  new(data3);
  new(data4);

  arq_ok:=false;

  if EscreverHeaderDiadem(nm2) then
  begin
    nc1:=MainHeader^.nc;
    pt_blc:=(32768 div nc1);                    { pontos por bloco }
    tot_bl:=((MainHeader^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=MainHeader^.np - pt_blc*(tot_bl-1);


    ProgressBar1.Max:=tot_bl*MainHeader^.nc;
    ProgressBar1.Position:=0;


    for i1:=1 to tot_bl do
    begin
      if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;
      for i2:=1 to auxi do data4^[i2]:=((i1-1)*pt_blc + (i2-1))*MainHeader^.dt;

      blockwrite(fl_out,data4^,auxi*6);
      ior:=ioresult;
      if ior<>0 then goto 10;

      ProgressBar1.StepBy(1);
    end;


    for i0:=1 to MainHeader^.nc do
    begin
      for i1:=1 to tot_bl do
      begin
        if i1=tot_bl then auxi:=pt_last else auxi:=pt_blc;

        case tp_in of
          1:begin  // Spectra
              if not ler_dados_tempo(ver1,MainHeader,data0,(i1-1),nm1,fl_in,true) then exit;
            end;
          2:;  // CatMan
          3:begin  // Kyowa
              if not LerDadosKyowa(fl_in,(i1-1)*(pt_blc*nc1*2), (auxi*nc1*2), data3) then goto 10;
              for i2:=1 to auxi*nc1 do
              begin
                auxw:=(data3^[2*i2-1] shl 8 ) + data3^[2*i2];
                data0^[i2]:=ar1^*pt_calc_freq[mainHeader^.pt_frame]*0.0005;
              end;
            end;
          4:if not LerDadosPadrao(fl_in,(i1-1)*(pt_blc*nc1*4), (auxi*nc1*4), data0) then goto 10;  // Padrao
        end;


        for i2:=1 to auxi do data4^[i2]:=data0^[(i2-1)*MainHeader^.nc+i0];

        blockwrite(fl_out,data4^,auxi*6);
        ior:=ioresult;
        if ior<>0 then goto 10;

        ProgressBar1.StepBy(1);

      end;
    end;
  end;

10:

  dispose(data0);
  dispose(data1);
  dispose(data3);
  dispose(data4);

  close_file(fl_in);
  close_file(fl_out);
  Converter_Para_Diadem:=Arq_Ok;

  if ior<>0 then mensagem_erro(ior,'',nm2);

  AcessarDados.Hide;
end;






end.
