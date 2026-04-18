unit Reamostrar_Arquivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ComCtrls, ExtCtrls, RealEdit;

type
  TReamostrarArquivo = class(TForm)
    Label1: TLabel;
    NomeArquivo1: TEdit;
    BtnArq: TSpeedButton;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DuracaoArquivo: TLabel;
    NumeroPontos: TLabel;
    NumeroCanais: TLabel;
    Label7: TLabel;
    TipoArquivo: TLabel;
    Memo1: TMemo;
    TaxaArquivo: TLabel;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    Label11: TLabel;
    NomeArquivo2: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    crono1: TProgressBar;
    TaxaAm: TSEdit;
    procedure BtnArqClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure NomeArquivo2Change(Sender: TObject);
    procedure TaxaAmValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure FormCreate(Sender: TObject);
  private
    fname,newName:string;
    newFreq:single;

    function  AbrirArquivo:boolean;
    function  CalculoReamostrarArquivo:boolean;
    procedure PrepararJanela(bool1:boolean);
    procedure habilitarCampos(bool1:boolean);
  public
    function  executar(Dialogo:boolean; nm1,nm2:string; freq2:single):boolean;
  end;

var
  ReamostrarArquivo: TReamostrarArquivo;

implementation

uses structure, file_io, Mensagem_erro, Rotinas_Uteis;

{$R *.dfm}

{ THBMReamostrar }


//*************************************************************************************************
// Numerical Recipes pag. 96
// rotina monta o vertor com o calculo da segunda derivada de um vetor de dados
//
function spline (n:integer; yp1,ypn:single; xa,ya,y2a:p_arr2050):boolean;
var i,k:integer;
    p,qn,sig,un:double;
    u:p_arr2050;
begin
  spline:=false;
  new(u);
  try
    if (yp1>=1e30) then begin y2a^[1]:=0; u^[1]:=0; end
    else
    begin
      y2a^[1]:=-0.5;
      u^[1]:=(3.0/(xa^[2]-xa^[1]))*((ya^[2]-ya^[1])/(xa^[2]-xa^[1])-yp1);
    end;

    for i:=2 to n-1 do
    begin
      sig:=(xa^[i]-xa^[i-1])/(xa^[i+1]-xa^[i-1]);
      p:=sig*y2a^[i-1]+2;
      y2a^[i]:=(sig-1)/p;
      u^[i]:=(ya^[i+1]-ya^[i])/(xa^[i+1]-xa^[i]) - (ya^[i]-ya^[i-1])/(xa^[i]-xa^[i-1]);
      u^[i]:=(6.0*u^[i]/(xa^[i+1]-xa^[i-1])-sig*u^[i-1])/p;
    end;

    if ypn>1e30 then begin qn:=0; un:=0; end
    else
    begin
      qn:=0.5;
      un:=(3/(xa^[n]-xa^[n-1]))*(ypn-(ya^[n]-ya^[n-1])/(xa^[n]-xa^[n-1]));
    end;

    y2a^[n]:=(un-qn*u^[n-1])/(qn*y2a^[n-1]+1);
    for k:=n-1 downto 1 do y2a^[k]:=y2a^[k]*y2a^[k+1]+u^[k];

    spline:=true;
  except

  end;
  dispose(u);
end;

//*************************************************************************************************
// Numerical Recipes pag. 97
// retorna o valor interpolado em Y, dado um valor x
//
function splint(n:integer; x:double; xa,ya,y2a:p_arr2050; var y:double):boolean;
var
  klo,khi,k:integer;
  h,b,a:single;

begin
  splint:=false;
  klo:=1;
  khi:=n;
  while ((khi-klo)>1) do
  begin
    k:=(khi+klo) div 2; // shr 1;
    if (xa^[k]>x) then khi:=k
    else klo:=k;
  end;

  if (x<xa^[klo]) then x:=xa^[klo];
  if (x>xa^[khi]) then x:=xa^[khi];

  h:= xa^[khi]-xa^[klo];
  if (abs(h)<1e-6) then mensagemErro.executar(3344,'Erro nos Dados de Entrada.','Verificar Arquivo.')
  else
  begin
    a:=(xa^[khi]-x)/h;
    b:=(x-xa^[klo])/h;
    y:=a*ya^[klo]+b*ya^[khi]+((a*a*a-a)*y2a^[klo]+(b*b*b-b)*y2a^[khi])*(h*h)/6;
    splint:=true;
  end;
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.HabilitarCampos(bool1:boolean);
begin

  NomeArquivo1.Enabled:=bool1;
  BtnArq.Enabled:=bool1;
  NomeArquivo2.Enabled:=bool1;
  Memo1.Enabled:=bool1;
  TaxaAm.Enabled:=bool1;

  Label14.Visible:= not bool1;
  crono1.Visible:= not bool1;
end;

//*************************************************************************************************
//
function  TReamostrarArquivo.CalculoReamostrarArquivo;
var
    fl1,flx:file;
    h1,hx:ptr_file_head;
    s1:string;
    tipo1:integer;
    pos1,pos2,np1,np2,pt_blc,tot_bl,pt_last,bl2:integer;
    i0,i1,i2:integer;
    d1,d2:ptr_vetor_dados;
    xa: p_arr2050;
    ya,y2a:array[1..MAX_CANAIS_AD] of p_arr2050;
    yp1,ypn:single;

    nError:integer;
    ndt,ry:double;

    function interpolar_dados(totp:integer):integer;
    var ii2,ii3,np3:integer;
    begin
      interpolar_dados:=0;
      for ii2:= 1 to hx^.nc do
      begin
        fillchar(y2a[ii2]^,sizeof(y2a[ii2]),0);
        yp1:=(ya[ii2]^[2]-ya[ii2]^[1])/(xa^[2]-xa^[1]);
        ypn:=(ya[ii2]^[totp]-ya[ii2]^[totp-1])/(xa^[totp]-xa^[totp-1]);
        if not spline (totp,yp1,ypn,xa,ya[ii2],y2a[ii2]) then
        begin
          interpolar_dados:=2;
          exit;
        end;
      end;

      if (nError=0) then
      begin
        np3:=1;
        repeat
          inc(np2);
          if ((np2+1)*ndt>=xa[totp]) then
          begin
             ii3:=1;
          end;
          
          for ii3:=1 to hx^.nc do
          begin
            inc(pos2);
            if splint(totp,np2*ndt,xa,ya[ii3],y2a[ii3],ry) then d2^[pos2]:=ry
            else
            begin
              interpolar_dados:=3;
              exit;
            end;
          end;

          if (pos2+hx^.nc)>32768 then  // salvo dados arquivo 2
          begin
            if not escrever_dados_tempo (-1,flx,d2,newName,true) then
            begin
              interpolar_dados:=4;
              exit;
            end;
            pos2:=0;
            np3:=0;
            inc(bl2);
          end;
          inc(np3);
        until (np2*ndt>=xa[totp]);
      end;
    end;


begin
  CalculoReamostrarArquivo:=false;

  HabilitarCampos(false);
  crono1.Position:=0;

  if rewrite_file(flx,newName,true) then
  begin

    new(h1);
    new(hx);
    ndt:=1/newFreq;

    if reset_file(fl1,fname,true) then
    begin
      if ler_header(true,0,fl1,h1,fname,tipo1) then
      begin
        hx^:=h1^;
        ry:=NewFreq/h1^.freq_amo;
        hx^.np:=trunc(h1^.np*ry);;
        hx^.freq_amo:=newFreq;
        hx^.dt:=1/newFreq;
        hx^.df:=ry*h1^.df;
        hx^.ident :='RPCWR1';               // valor dos canais real

        if escrever_header  (flx,hx,newName,true) then
        begin
          new(d1);
          new(d2);
          new(xa);
          for i1:= 1 to h1^.nc do
          begin
            new(ya[i1]);
            new(y2a[i1]);
            fillchar(ya[i1]^,sizeof(ya[i1]^),0);
            fillchar(y2a[i1]^,sizeof(y2a[i1]^),0);
          end;

          fillchar (d1^,sizeof(d1^),0);
          fillchar (d2^,sizeof(d2^),0);
          fillchar(xa^,sizeof(xa^),0);

          pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
          tot_bl:=((h1^.np-1) div pt_blc) + 1;           { total de blocos do arquivo }
          pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }

          np1:=0;             // instante do arquivo origem
          np2:=0;             // instante do arquivo destino

          pos1:=1;
          pos2:=0;

          bl2:=0;

          nError:=0;
          ReamostrarArquivo.Refresh;
          for i0:=0 to tot_bl-1 do
          begin
            if not ler_dados_tempo(tipo1,h1,d1,i0,fname,fl1,true) then nError:=1
            else
            begin
              if i0=(tot_bl-1) then pt_blc:=pt_last;

              for i1:= 1 to pt_blc do
              begin
                inc(pos1);
                inc(np1);

                xa^[pos1]:=np1*h1^.dt;
                for i2:= 1 to hx^.nc do ya[i2]^[pos1]:= d1^[(i1-1)*h1^.nc + i2];

                if (pos1>=2000) then // fechei um pacote de 2000 pontos
                begin
                  nError:=interpolar_dados(2000);
                  pos1:=0;
                  fillchar(xa^,sizeof(xa^),0);
                  for i2:= 1 to h1^.nc do fillchar(ya[i2]^,sizeof(ya[i2]^),0);
                end;
                if (nError>0) then break;
                
              end;
            end;
            if nError<>0 then break;

            crono1.Position:= round(100*i0/tot_bl);
          end;

          // interpolar e salvar os ultimos pontos do

          if (pos1>1) then nError:=interpolar_dados(pos1);

          if (pos2>0) and (nError=0) then  // salvo dados arquivo 2
            if not escrever_dados_tempo (-1,flx,d2,newName,true) then nError:=4;

          hx^.np:=np2;
          escrever_header(flx,hx,newName,true);


          dispose(xa);
          dispose(d1);
          dispose(d2);
          for i1:= 1 to h1^.nc do
          begin
            dispose(ya[i1]);
            dispose(y2a[i1]);
          end;
        end;
      end;
      close_File(fl1);
    end;

    close_file(flx);
    if nError>0 then erase_file(newName);  // apagar arquivo

    dispose(h1);
    dispose(hx);
  end;
  HabilitarCampos(true);
  close;
  CalculoReamostrarArquivo:=(nError=0);
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.PrepararJanela(bool1:boolean);
var
    fl1:file;
    hd1:ptr_file_head;
    i1,tp1:integer;
    fok:boolean;
    s1:string;
begin
  new(hd1);
  fok:=false;
  memo1.Clear;
  if reset_file(fl1,fname,true) then
  begin
    if ler_header(true,0,fl1,hd1,fname,tp1) then
    begin
      NomeArquivo1.Text:=fname;
      NomeArquivo1.SelStart:=0;
      NomeArquivo1.SelLength:=Length(fname);
      case tp1 of
        1:TipoArquivo.Caption:='RPC-PC XP (Real)';
        2:TipoArquivo.Caption:='AQUISI 32';
        3:TipoArquivo.Caption:='RPC-PC   ';
        4:TipoArquivo.Caption:='RPC-PC XP (Aquisição)';
      end;

      str(hd1^.nc:3,s1);                                    NumeroCanais.Caption:=s1;
      str((hd1^.np*hd1^.dt):10:2,s1); s1:=s1;               DuracaoArquivo.Caption:=s1+' seg';
      str(hd1^.np:10,s1);                                   NumeroPontos.Caption:=s1;
      str(hd1^.freq_amo:10:3,s1);       s1:=s1;             TaxaArquivo.Caption:=s1+' Hz' ;
                                                            TaxaAm.Text:=s1;

      for i1:=0 to 4 do memo1.Lines.Add(hd1^.descricao[i1+1]);

      if bool1 then
      begin
        newFreq:=hd1^.freq_amo;
        NewName:=fname;
        NewName:=ChangeFileExt(NewName,'R.rsp');
      end;
      NomeArquivo2.Text:=NewName;
      NomeArquivo2.enabled:=bool1;
      TaxaAm.Value:=NewFreq;
      TaxaAm.enabled:=bool1;
    end;
    fok:=true;
    close_file(fl1);
  end;

  if not fOk then
  begin
    fname:='';
    NomeArquivo1.Text:='';
    TipoArquivo.Caption:='----------';
    NumeroCanais.Caption:='--------';
    TaxaArquivo.Caption:='----------';
    DuracaoArquivo.Caption:='----------';
    NumeroPontos.Caption:='----------';

    TaxaAm.Text:='';
  end;

  TaxaAm.Enabled:=fOk;

  dispose(hd1)

end;

//*************************************************************************************************
//
function  TReamostrarArquivo.executar(Dialogo: boolean; nm1,nm2: string; freq2: single):boolean;
var bool1:boolean;
begin
  fname:=nm1;
  NewName:=nm2;
  NewFreq:=freq2;
  crono1.position:=0;

  if Dialogo then
  begin
    if not AbrirArquivo then exit;
    ShowModal;
    executar:=true;
  end
  else
  begin
    PrepararJanela(false);
    show;
    executar:=CalculoReamostrarArquivo;
  end;

end;

//*************************************************************************************************
//
function TReamostrarArquivo.AbrirArquivo: boolean;
begin
  OpenDialog1.FilterIndex:=1;
  if Opendialog1.Execute then
  begin
    fname:=OpenDialog1.FileName;
    PrepararJanela(true);
    AbrirArquivo:=true;
  end
  else AbrirArquivo:=false;

end;


//*************************************************************************************************
//
procedure TReamostrarArquivo.BtnArqClick(Sender: TObject);
begin
  AbrirArquivo;
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.BtnOKClick(Sender: TObject);
begin
  CalculoReamostrarArquivo;
  ModalResult:=MrOk;
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.NomeArquivo2Change(Sender: TObject);
begin
  NewName:=NomeArquivo2.text;
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.TaxaAmValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  NewFreq:=Value;
end;

//*************************************************************************************************
//
procedure TReamostrarArquivo.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=200;
end;

end.
