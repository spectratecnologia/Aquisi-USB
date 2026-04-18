unit Calculo_Rainflow;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,structure,
  StdCtrls, ComCtrls, Buttons, ExtCtrls;

type
  TCalculoRainflow = class(TForm)
    ProgressBar: TProgressBar;
    Label1: TLabel;
    ArqName: TLabel;
    Timer1: TTimer;
    LbPorc: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    Param0:type_param_calculo;
    fl1,flx:file;
    fx_ok,f1_ok:boolean;
    h1,hx :ptr_file_head;
    tipo1:integer;

    calc_ok:boolean;

    function ExecutarRainflow:boolean;
    function Preparar_Arquivos:boolean;



  public
    function executar(P0:type_param_calculo):boolean;
  end;

var
  CalculoRainflow: TCalculoRainflow;

implementation

uses file_io;


{$R *.DFM}

// ***************************************************************************
//  Abre o arquivo origem e le o header e iguala o header destino
// ***************************************************************************

function   TCalculoRainflow.Preparar_Arquivos:boolean;
begin
  Preparar_Arquivos:=false;

  if (param0.tot_sel1=0) then exit;
  if not reset_file(fl1,Param0.infile1,true) then exit;

  fx_ok:=false;
  f1_ok:=false;
  new(h1);
  f1_ok:=ler_header(true,0,fl1,h1,Param0.infile1,tipo1);
  if not f1_ok then
  begin
    close_file(fl1);
    dispose(h1);
    exit;
  end;

  new(hx);
  hx^:=h1^;   // igualo os registros

  Preparar_Arquivos:=true;
end;


function  TCalculoRainflow.ExecutarRainflow:boolean;
label 10;
var
  d1:ptr_vetor_dados;
  regd1:array [1..128] of ptr_rain_type;
  cont1:boolean;
  calculo_ok:boolean;
  i0,i1,i2:integer;
  NErro:integer;
  d_fs:single_arr128;
  tot_bl,pt_blc,ini_pt,pt_last:integer;
  nc1,auxi,pos1:integer;
  r1,r2,kr1,actx:single;
  peakb:bool_arr128;
  amplx,amply,a1,a2:integer;

  go_up:bool_arr128;
  lastx:single_arr128;
  npos,iniband,sum:integer_arr128;
  npilha:array[1..128,1..256] of integer;
  porcento,lastp:integer;
  s1:string;

begin
  ExecutarRainflow:=false;
  if not preparar_Arquivos then exit;

  new(d1);
  for i1:=1 to Param0.tot_sel1 do
  begin
    new(regd1[i1]);
    fillchar (regd1[i1]^,sizeof(regd1[i1]^),0);
  end;

  cont1:=false;
  calculo_ok:=false;

  hx^.nc:=Param0.tot_sel1;
  hx^.tipo_arqu:=7;  // tipo Rainflow
  for i1:=1 to hx^.nc do
  begin
    hx^.desc_can[i1]:=h1^.desc_can[Param0.can_sel1[i1]];


    regd1[i1]^.total:=0;
    regd1[i1]^.nbd:=Param0.nbandas[i1];
    regd1[i1]^.f_scale_max:=Param0.fEscalaMax[i1];
    regd1[i1]^.f_scale_min:=Param0.fEscalaMin[i1];
//    regd1[i1]^.f_scale_max:=Param0.fEscalaSel[i1];
//    regd1[i1]^.f_scale_min:=-Param0.fEscalaSel[i1];
    for i2:=1 to 20 do regd1[i1]^.reserv[i2]:=0;

    d_fs[i1]   :=(regd1[i1]^.f_scale_max-regd1[i1]^.f_scale_min)/regd1[i1]^.nbd;
    if d_fs[i1]<1e-5 then d_fs[i1]:=1;
    regd1[i1]^.d_fscale := d_fs[i1];

  end;

  fx_ok:= rewrite_file(flx,Param0.outfile,true);  // rewrite no arquivo

  if fx_ok then
    cont1:=escrever_header ( flx, hx, Param0.outfile,true);  // salvar header

  if cont1 then
  begin
    pt_blc:=(32768 div h1^.nc);                 { pontos por bloco }
    tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
    pt_last:=h1^.np - pt_blc*(tot_bl-1);

    NErro:=0;

    kr1:=100/(tot_bl);
    lastp:=0;

{    n1:=1;
    ind2:=0;}
    for i0:=0 to tot_bl-1 do
    begin
      if not ler_dados_tempo(tipo1,h1,d1,i0,Param0.infile1,fl1,false) then
      begin
        if (i0<(tot_bl-1)) then
        begin
          NErro:=2;
          goto 10;
        end;
      end
      else
      begin

        if i0=(tot_bl-1) then pt_blc:=pt_last;

        if i0=0 then
        begin
          for i1:=1 to hx^.nc do
          begin
            nc1:=Param0.can_sel1[i1];
            r1:=d1^[i1];             { primeiro ponto do canal }
            r2:=d1^[h1^.nc +i1];     { segundo  ponto do canal }

            go_up [i1] := r2>r1;
            lastx [i1] := r1;
            npos  [i1] := 1;

            auxi:= trunc((r1-regd1[i1]^.f_scale_min)/d_fs[i1])+1;
            if auxi<1 then auxi:=1
            else if auxi>128 then auxi:=128;

            npilha[i1,1]:= auxi;

            iniband[i1]:=1;

            sum[i1]:=0;
          end;
          ini_pt:=2;
        end
        else ini_pt:=1;


        for i1:=1 to 128 do peakb[i1]:=false;
        for i1:= ini_pt to pt_blc do
        begin
          for i2:= 1 to hx^.nc do
          begin
            nc1:=Param0.can_sel1[i2];
            pos1:=(i1-1)*h1^.nc + nc1;
            actx:=d1^[pos1];

            if go_up[i2] then
            begin
              if (actx < lastx[i2]) then
              begin
                peakb[i2]:= true;       { peak }
                go_up[i2] := false;
              end;
            end
            else
            begin
              if (actx> lastx[i2])then
              begin
                peakb[i2] :=true;
                go_up[i2] := true;
              end;
            end;

            if peakb[i2] then
            begin
              inc(npos[i2]);

              auxi:= trunc((lastx[i2]-regd1[i2]^.f_scale_min)/d_fs[i2])+1;
              if auxi<1 then auxi:=1
              else if auxi>128 then auxi:=128;

              npilha[i2,npos[i2]]:= auxi;

              cont1 := false;
              repeat
                if ((npos[i2]-2)<iniband[i2]) then cont1 := true
                else
                begin     // este teste verifica se o ciclo ocorreu na mesma banda e descarta-o
                  if npilha[i2,npos[i2]-1] = npilha[i2,npos[i2]] then npos[i2] := npos[i2]-2
                  else
                  begin
                    amplx := abs(npilha[i2,npos[i2]]-npilha[i2,npos[i2]-1]);
                    amply := abs(npilha[i2,npos[i2]-2]-npilha[i2,npos[i2]-1]);
                    if (amplx<amply) then cont1 := true
                    else
                    begin
                      if (iniband[i2]=(npos[i2]-2)) then
                      begin
                        if (amplx>amply) then inc(iniband[i2]);
                        cont1 := true;
                      end
                      else
                      begin
                        if (amplx >= amply) then
                        begin
                          if (npilha[i2,npos[i2]-2]>npilha[i2,npos[i2]-1]) then
                          begin
                            a1:= npilha[i2,npos[i2]-2];
                            a2:= npilha[i2,npos[i2]-1];
                          end
                          else
                          begin
                            a1:= npilha[i2,npos[i2]-1];
                            a2:= npilha[i2,npos[i2]-2];
                          end;
                          if (a1>0) and (a2>0) and
                               (a1<=128) and (a2<=128) then  {************ 20-7-94, verificar **}
                          begin
                            if abs(regd1[i2]^.mat[a1,a2])<2147483647 then
                              regd1[i2]^.mat[a1,a2] := regd1[i2]^.mat[a1,a2] + 1;
                            npilha[i2,npos[i2]-2] := npilha[i2,npos[i2]];
                            inc(sum[i2]);
                          end;
                          npos[i2] := npos[i2]-2;
                        end;
                      end;
                    end;
                  end;
                end;
              until cont1;
              peakb[i2] := false;
            end;   { contagem do pico }
            lastx[i2]:=actx;
          end;
        end;

        porcento:=round(i0*kr1);
        if porcento<>lastp then
        begin
          lastp:=porcento;
          ProgressBar.Position:=porcento;
          str(porcento:3,s1);
          LbPorc.Caption:=s1+' %';
          LbPorc.repaint;
        end;
      end;
    end;

    for i1:=1 to hx^.nc do
    begIn
      inc(npos[i1]);   { para incluir o ultimo ponto }

      auxi:= trunc((lastx[i1]-regd1[i1]^.f_scale_min)/d_fs[i1])+1;
      if auxi<1 then auxi:=1 else if auxi>128 then auxi:=128;

      npilha[i1,npos[i1]]:= auxi;

      if npilha[i1,npos[i1]]=npilha[i1,npos[i1]-1] then dec(npos[i1]);
      with regd1[i1]^ do
      begin
        cont1 := false;
        repeat
//            if (npos[i1]-2)<iniband[i1]  then cont1 := true
          if (npos[i1]<iniband[i1]) or (npos[i1]<=2) then cont1 := true
          else
          begin
            if npilha[i1,npos[i1]-1] = npilha[i1,npos[i1]] then npos[i1] := npos[i1]-2
            else
            begin
              if (npilha[i1,npos[i1]-2]>npilha[i1,npos[i1]-1]) then
              begin
                a1:= npilha[i1,npos[i1]-2];
                a2:= npilha[i1,npos[i1]-1];
              end
              else
              begin
                a1:= npilha[i1,npos[i1]-1];
                a2:= npilha[i1,npos[i1]-2];
              end;
              if (a1>0) and (a2>0) and (a1<=128) and (a2<=128) then  {************ 20-7-94, verificar **}
              begin
                mat[a1,a2] := mat[a1,a2] + 1;
                npilha[i1,npos[i1]-2] := npilha[i1,npos[i1]];
                inc(sum[i1]);
              end;
              npos[i1] := npos[i1]-2;
            end;
          end;
        until cont1;
        total := sum[i1];
      end;
      if not escrever_dados_rainflow(regd1[i1],i1,Param0.outfile,flx,false) then goto 10;
    end;

    calculo_ok:=true;

    if Param0.AbreGrafico then
    begin
      if TotalJanelas<8 then
      begin
        inc(TotalJanelas);
        Tipo_Display[TotalJanelas]:=7;
        DisplayName[TotalJanelas]:=Param0.Outfile;
      end;
    end;


  end;

10:

  dispose(d1);
  dispose(h1);
  dispose(hx);

  for i1:=1 to Param0.tot_sel1 do dispose(regd1[i1]);

  if f1_ok then close_file(fl1);
  if fx_ok then
  begin
    close_file(flx);
    if not calculo_ok then
    begin
      erase_file(Param0.outfile);
      case NErro of
        1:;
      end;
    end;
  end;
  ExecutarRainflow:=calculo_ok;

end;




function TCalculoRainflow.executar(P0:type_param_calculo):boolean;
var s0:string;
    i1,i2:integer;
begin
  Param0:=p0;

  s0:=Param0.infile1;
  if length(s0)>50 then
  begin
    i2:=length(s0)-50;
    for i1:=1 to 50 do s0[i1]:=s0[i2+i1];
    setlength(s0,50);  s0:='..'+s0;
  end;
  ArqName.Caption:=s0;
  LbPorc.Caption:='  0 %';

  ProgressBar.Position:=0;
  calc_ok:=false;

  Timer1.Enabled:=true;

  showModal;
//  executar:=ExecutarRainflow;
//  hide;

  executar:=calc_ok;
end;

procedure TCalculoRainflow.FormActivate(Sender: TObject);
begin
//  ExecutarRainflow;
end;

procedure TCalculoRainflow.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled:=false;
  calc_ok := ExecutarRainflow;
  ModalResult:=MrOk;

end;

procedure TCalculoRainflow.FormCreate(Sender: TObject);
begin
  top:=150;
  left:=150;
end;

end.
