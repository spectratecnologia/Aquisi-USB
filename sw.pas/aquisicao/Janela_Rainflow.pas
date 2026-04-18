unit Janela_Rainflow;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TJanelaRainflow = class(TForm)
    BtnInicializar: TBitBtn;
    BtnContagem: TBitBtn;
    BtnPausa: TBitBtn;
    BtnTerminar: TBitBtn;
    BtnLer: TBitBtn;
    SaveDialog1: TSaveDialog;
    procedure BtnInicializarClick(Sender: TObject);
    procedure BtnLerClick(Sender: TObject);
    procedure BtnContagemClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure executar;
  end;

var
  JanelaRainflow: TJanelaRainflow;

implementation

uses structure, USB_Control, file_io;

{$R *.dfm}

{ TJanelaRainflow }

procedure TJanelaRainflow.executar;
begin
  showmodal;
end;

procedure TJanelaRainflow.BtnInicializarClick(Sender: TObject);
var
  cmd1:buff_cmd_type;
  i1,i2,tot1,tot2:integer;
  cks:byte;
  nchn:integer;
  err1:integer;

begin
  if not DriverUSB_ok then exit;
  fillchar(cmd1,sizeof(cmd1),0);
  cmd1[0]:=ord('R');
  cmd1[1]:=ord('Z');
  cmd1[2]:=0;         // modulo
  cmd1[3]:=0;         // canal
  tot1:=4;
  if Enviar_Comando_USB(0,1,tot1,cmd1)=0 then
  begin
    // preencher as descricoes dos canais

    cmd1[0]:=ord('R');
    cmd1[1]:=ord('S');  // status
    cmd1[2]:=0;         // modulo - so para manter o padrao
    cmd1[3]:=0;         // canal  - so para manter o padrao
    tot1:=4;

    err1:= Enviar_Comando_USB(0,2,tot1,cmd1);
    if (err1=0) then
      if (cmd1[0]<>ord('R')) or (cmd1[1]<>ord('S')) then err1:=2;

    if (err1=0) then
    begin
      nchn    := cmd1[4];

      for i1:=1 to nchn do
      begin

        cmd1[0]:=ord('R');
        cmd1[1]:=ord('C');  // status
        cmd1[2]:=0;         // modulo - so para manter o padrao
        cmd1[3]:=i1;         // canal  - so para manter o padrao

        tot1:=4;
        tot2:=length(conf_system^.canais_ad[i1].canal.Nome);
        if tot2>45 then tot2:=45;

        for i2:=1 to tot2 do
        begin
          cmd1[i2+4]:=ord(conf_system^.canais_ad[i1].canal.Nome[i2]);
          inc(tot1);
        end;

        tot2:=length(conf_system^.canais_ad[i1].canal.unid);
        if tot2>45 then tot2:=45;

        for i2:=1 to tot2 do
        begin
          cmd1[i2+4]:=ord(conf_system^.canais_ad[i1].canal.unid[i2]);
          inc(tot1);
        end;

        tot2:=length(conf_system^.canais_ad[i1].canal.mnemo);
        if tot2>45 then tot2:=45;

        for i2:=1 to tot2 do
        begin
          cmd1[i2+4]:=ord(conf_system^.canais_ad[i1].canal.mnemo[i2]);
          inc(tot1);
        end;

        err1:= Enviar_Comando_USB(0,2,tot1,cmd1);
        if (err1=0) then
          if (cmd1[0]<>ord('R')) or (cmd1[1]<>ord('C')) then err1:=2;

        if (err1<>0) then break;
      end;
    end;
  end;
end;

procedure TJanelaRainflow.BtnLerClick(Sender: TObject);
var
  cmd1,cmd2:buff_cmd_type;
  i0,i1,tot1:integer;
  cks:byte;
  l1,l2,total:cardinal;

  ind1:integer;
  lin,col:integer;

  err1:integer;
  nband:integer;
  rodando:boolean;
  nchn:integer;
  ad_prog:integer_arr128;
  fScale:single_arr128;

  fl1:file;
  regh: ptr_file_head;
  regd: array [1..128] of ptr_rain_type;

  auxr:^single;
  nm_saida,s1:string;
  nbloc:integer;

begin
  if not DriverUSB_ok then exit;

  SaveDialog1.FileName:='*.RNF';

  if SaveDialog1.Execute then nm_saida:=SaveDialog1.FileName else exit;
  s1:=extractfileext(nm_saida);
  if length(s1)=0 then nm_saida:=nm_saida+'.RNF';

  err1:=0;
  fillchar(cmd1,sizeof(cmd1),0);

  cmd1[0]:=ord('R');
  cmd1[1]:=ord('S');  // status
  cmd1[2]:=0;         // modulo - so para manter o padrao
  cmd1[3]:=0;         // canal  - so para manter o padrao
  tot1:=4;

  err1:= Enviar_Comando_USB(0,2,tot1,cmd1);
  if (err1=0) then
    if (cmd1[0]<>ord('R')) or (cmd1[1]<>ord('S')) then err1:=2;

  if (err1=0) then
  begin

    rodando := (cmd1[2]>0);
    nband   := cmd1[3];
    nchn    := cmd1[4];
    l2      := cmd1[5] + (cmd1[6] shl 8) + (cmd1[7] shl 16) + (cmd1[8] shl 24);

    fillchar(ad_prog,sizeof(ad_prog),0);
    fillchar(fScale,sizeof(fScale),0);
    l1:=0;
    auxr:=@l1;
    for i1:=1 to nchn do
    begin
      ad_prog[i1]:=cmd1[9+(i1-1)*5];
      l1:=  cmd1[10+(i1-1)*5]+ (cmd1[11+(i1-1)*5] shl 8)+ (cmd1[12+(i1-1)*5] shl 16) + (cmd1[13+(i1-1)*5] shl 24);
      fScale[i1] := auxr^;
    end;

    // montagem do header do arquivo

    new(regh);
    for i1:=1 to nchn do
    begin
      new(regd[i1]);
      fillchar(regd[i1]^,sizeof(regd[i1]^),0);
    end;

    inicializar_header_file(2,regh);
    regh^.pt_frame:=conf_system^.npt_frame;
    regh^.nc:=nchn;
    regh^.freq_amo:=l2/10;
    regh^.dt:=1/regh^.freq_amo;
    regh^.df:=regh^.freq_amo/pt_calc_freq[regh^.pt_frame];

    // vou ler as matrizes de todos os canais

    for i0:=1 to nchn do
    begin
      fillchar(cmd1,sizeof(cmd1),0);
      cmd1[0]:=ord('R');
      cmd1[1]:=ord('M');
      cmd1[2]:=0;         // modulo
      cmd1[3]:=i0-1;         // canal
      tot1:=4;
      err1:= Enviar_Comando_USB(0,2,tot1,cmd1);
      if (err1=0) then
        if (cmd1[0]<>ord('R')) or (cmd1[1]<>ord('M')) then err1:=2;

      total:=0;
      if err1=0 then
      begin
        nbloc:=1;

        ind1:=4;
        while (ind1<=tot1) do
        begin
          lin:= cmd1[ind1];
          col:= cmd1[ind1+1];
          l2:=cmd1[ind1+2] + (cmd1[ind1+3] shl 8) + (cmd1[ind1+4] shl 16) + (cmd1[ind1+5] shl 24);

          if ((lin>0) and (lin<=nband)) and ((col>0) and (col<=nband)) then
          begin
            regd[i0].mat[lin,col]:=l2;
            if (not ((col in [10..26]) and (lin=1))) and ((4294967294-total)>l2)  then total:=total+l2;  // excluindo as descrições
          end;
          ind1:=ind1+6;
        end;

        while (cmd1[3]<>255) and (err1=0) do
        begin
          fillchar(cmd1,sizeof(cmd1),0);
          cmd1[0]:=ord('R');
          cmd1[1]:=ord('A');
          cmd1[2]:=0;         // modulo
          cmd1[3]:=i0-1;         // canal
          tot1:=4;
          err1:= Enviar_Comando_USB(0,2,tot1,cmd1);
          if (err1=0) then
            if (cmd1[0]<>ord('R')) or (cmd1[1]<>ord('A')) then err1:=2;

          if (err1=0) then
          begin
            inc(nbloc);

            ind1:=4;
            while (ind1<=tot1) do
            begin
              lin:= cmd1[ind1];
              col:= cmd1[ind1+1];
              l2:=cmd1[ind1+2] + (cmd1[ind1+3] shl 8) + (cmd1[ind1+4] shl 16) + (cmd1[ind1+5] shl 24);

              if ((lin>0) and (lin<=nband)) and ((col>0) and (col<=nband)) then
              begin
                regd[i0].mat[lin,col]:=l2;
                if (not ((col in [10..27]) and (lin=1))) and ((4294967294-total)>l2) then
                begin
                  if l2>999999 then
                  begin
                    l2:=0;
                  end;
                  total:=total+l2;

                end;
              end;
              ind1:=ind1+6;
            end;
          end;
        end;
      end;

      regd[i0]^.total:= total;
      regd[i0]^.nbd:=nband;
      regd[i0]^.d_fscale:= 2*fScale[i0]/nband;
      regd[i0]^.f_scale_max:=fScale[i0];
      regd[i0]^.f_scale_min:=-fScale[i0];

      if (err1=0) then // acabei de ler a matriz do canal. Vou ler os campos com descrição e unidade
      begin
        s1:='';
        for i1:=10 to 19 do
        begin
          l1:=regd[i0].mat[1,i1];

          s1:= s1 + chr(l1 shr 24) + chr((l1 shr 16) and $000000ff) + chr((l1 shr 8) and $000000ff) + chr(l1 and $000000ff);
        end;
        regh^.desc_can[i0].Nome:=s1;

        s1:='';
        for i1:=20 to 23 do
        begin
          l1:=regd[i0].mat[1,i1];
          s1:= s1 + chr(l1 shr 24) + chr((l1 shr 16) and $000000ff) + chr((l1 shr 8) and $000000ff) + chr(l1 and $000000ff);
        end;
        regh^.desc_can[i0].unid:=s1;

        s1:='';
        for i1:=24 to 27 do
        begin
          l1:=regd[i0].mat[1,i1];
          s1:= s1 + chr(l1 shr 24) + chr((l1 shr 16) and $000000ff) + chr((l1 shr 8) and $000000ff) + chr(l1 and $000000ff);
        end;
        regh^.desc_can[i0].mnemo:=s1;
        for i1:=10 to 27 do regd[i0]^.mat[1,i1]:=0;
      end;
    end;

    erase_file(nm_saida);
    if rewrite_file(fl1,nm_saida,true) then
    begin
      if not escrever_header  (fl1,regh,nm_saida,true) then err1:=3
      else
      begin
        for i1:=1 to nchn do
          if not escrever_dados_rainflow(regd[i1],i1,nm_saida,fl1,false) then
          begin
            err1:=4;
            break;
          end;
      end;
    end;

    dispose(regh);
    for i1:=1 to nchn do dispose(regd[i1]);

  end;

  close_file(fl1);
  if (err1>0) then erase_file(nm_saida);
end;





procedure TJanelaRainflow.BtnContagemClick(Sender: TObject);
begin
  // programar os parametros dos canais



  // disparar o inicio do rainflow
end;

end.


