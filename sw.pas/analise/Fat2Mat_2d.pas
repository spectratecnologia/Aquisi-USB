unit Fat2Mat_2d;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls,structure;

type
  TFat2Mat2D = class(TForm)
    Tabela1: TStringGrid;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    quad: TStaticText;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    Sel_Arquivo: TEdit;
    Label2: TLabel;
    CanaisSelecionados: TComboBox;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    SelArquivo: TBitBtn;
    StaticText2: TStaticText;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Duracao: TLabel;
    NBandas: TLabel;
    LSuperior: TLabel;
    LInferior: TLabel;
    IntBanda: TLabel;
    Label6: TLabel;
    TotalCiclos: TLabel;
    LabelRepeticoes: TLabel;
    NRepete: TLabel;
    LabelDano: TLabel;
    DanoTotal: TLabel;
    LbKt: TLabel;
    LbKf: TLabel;
    LbKf2: TLabel;
    LbKf1: TLabel;
    Fator_Kt: TLabel;
    Fator_Kf1: TLabel;
    Fator_Kf2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Selecionar_Arquivo(Sender: TObject);
    procedure CanaisSelecionadosChange(Sender: TObject);
    procedure Tabela1TopLeftChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    is_dam:boolean;

    nrepet,
    Canal1:integer;
    NomeArquivo:string;
    ini_bx,last_bx,ini_by,last_by:integer;

    reg_f2m: ptr_Fat2Mat_head;
    reg_sig: ptr_reg_tensao;
    reg_def: ptr_reg_deformacao;


    procedure get_limit_bands(regr:ptr_rain_type; var ini_bx,last_bx,ini_by,last_by:integer);
    function MontarListaCanais:boolean;
    procedure MudarCanal;

    procedure escalar_referencia;


    procedure corrige_curva_kf;

  public
    procedure executar (dano:boolean;  rg1: ptr_Fat2Mat_head; rg2: ptr_reg_tensao;
                        rg3: ptr_reg_deformacao; cn1:integer; nome1:string);
  end;

var
  Fat2Mat2D: TFat2Mat2D;

implementation

uses file_io, Rotinas_Uteis, fat2mat_basicas;

{$R *.DFM}

procedure TFat2Mat2D.corrige_curva_kf;
var
  r1,  { Tensao para o ponto Kf1 }
  r2,  { tensao para o ponto Kf2 }
  r3,  { nova inclinacao da curva 1 }
  r4   { nova tensao limite de fadiga }
  :single;
begin
  { ja devo ter checado a validade dos pontos definidos }
  { vou definir os pontos atuais }

  with reg_sig^ do
  begin
    r1:=reg_F2M^.fator_kf1*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf1)) +ln(sig_lf1));
    r2:=reg_F2M^.fator_kf2*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)) +ln(sig_lf1));

    r3:=(ln(r1)-ln(r2))/(ln(reg_F2M^.n_kf2)-ln(reg_F2M^.n_kf1));
    r4:=exp(ln(r2)-r3*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)));

    sig_lf1:=r4;
    if r3<0.01 then r3:=0.01;
    sn_slope_b1:=r3;


    r1:=reg_F2M^.fator_kf1*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf1)) +ln(sig_gd_lf1));
    r2:=reg_F2M^.fator_kf2*exp(sn_slope_b1*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)) +ln(sig_gd_lf1));

    r3:=(ln(r1)-ln(r2))/(ln(reg_F2M^.n_kf2)-ln(reg_F2M^.n_kf1));
    r4:=exp(ln(r2)-r3*(ln(n_cicles1)-ln(reg_F2M^.n_kf2)));

    sig_gd_lf1:=r4;

  end;
end;

procedure TFat2Mat2D.escalar_referencia;
var nx,ny,i1,i2,w1,h1:integer;
begin
  nx:=last_bx-ini_bx;
  ny:=last_by-ini_by;
  w1:=Panel1.Width - 2;
  h1:=Panel1.Height - 2;

  if (nx=0) then
  begin
    i1:= w1;
    i2:= 0;
  end
  else
  begin
    i1:= round(((Tabela1.visibleColCount-1)/nx)*w1) ;
    i2:= round(((Tabela1.LeftCol-1)/nx)*w1);
  end;
  if i1>Panel1.Width then quad.Width:=w1 else quad.Width:=i1;
  quad.Left:=i2+1;

  if (ny=0) then
  begin
    i1:= w1;
    i2:=0;
  end
  else
  begin
    i1:= round(((Tabela1.visibleRowCount-1)/ny)*h1) ;
    i2:= round(((Tabela1.TopRow-1)/ny)*h1);
  end;
  if i1>h1 then quad.height:=h1 else quad.Height:=i1;
  quad.Top:=i2+1;
end;


procedure TFat2Mat2d.executar (dano:boolean;  rg1: ptr_Fat2Mat_head; rg2: ptr_reg_tensao;
                               rg3: ptr_reg_deformacao; cn1:integer; nome1:string);
begin
  is_dam:=dano;

  if dano then caption:='Display bi-dimensional do Dano'
  else caption:='Display bi-dimensional do Rainflow';

  new(reg_f2m);
  new(reg_sig);
  new(reg_def);

  reg_F2M^:=rg1^;
  reg_sig^:=rg2^;
  reg_def^:=rg3^;
  if reg_F2M^.tipo_analise=1 then corrige_curva_kf;

  LabelDano.Visible:= dano;
  DanoTotal.Visible:= dano;
  LbKt.Visible     := dano;
  LbKf.Visible     := dano;
  LbKf1.Visible    := dano and (reg_F2M^.tipo_analise=1);
  LbKf2.Visible    := dano;
  Fator_Kt.Visible := dano;
  Fator_kf1.Visible:= dano;
  Fator_Kf2.Visible:= dano;

  if reg_F2M^.tipo_analise=2 then LbKf.Top:= LbKf2.Top else lbKf.Top:=lbkf1.Top;

  ini_bx:=0; last_bx:=0; ini_by:=0; last_by:=0;

  Tabela1.LeftCol:=1;
  Tabela1.TopRow:=1;
  Tabela1.ColCount:=129;
  Tabela1.RowCount:=129;

  NomeArquivo:=nome1;
  Canal1:=cn1;

  if MontarListaCanais then
  begin
    MudarCanal;
    CanaisSelecionados.Enabled:=true;

    showmodal;
  end;


  dispose(reg_f2m);
  dispose(reg_sig);
  dispose(reg_def);

end;


//******************************************************************************
//
//******************************************************************************

function TFat2Mat2D.MontarListaCanais:boolean;
var
  p1:array [0..255] of char;
  p2:pChar;

  fl1:file;
  h1:ptr_file_head;
  tp1,i1:integer;
  cont1:boolean;
  s0,s1,s2,s3:string;


begin
  CanaisSelecionados.Clear;

  s0:=NomeArquivo;
  NomeArquivo:=ChangeFileExt(NomeArquivo,'')+'.RNF';

  cont1:=reset_file(fl1,NomeArquivo,true);
  if cont1 then
  begin
    Sel_Arquivo.Text:=NomeArquivo;
    new(h1);
    cont1:=ler_header(true,1,fl1,h1,NomeArquivo,tp1);
    close_file(fl1);
    if cont1 then
    begin
      CanaisSelecionados.Clear;
      str(h1^.nc:3,s1); TiraEspacos(s1);
      for i1:= 1 to h1^.nc do
      begin
        str(i1:3,s2); TiraEspacos(s2);
        s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
        s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
        CanaisSelecionados.items.Add(s2);
      end;

      CanaisSelecionados.ItemIndex:=0;

      nrepet:=h1^.nrepet;
      if nrepet=0 then nrepet:=1;

    end;
    dispose(h1);
  end
  else NomeArquivo:=s0;
  MontarListaCanais:=cont1;
end;

//******************************************************************************
//
//******************************************************************************

procedure TFat2Mat2D.get_limit_bands(regr:ptr_rain_type; var ini_bx,last_bx,ini_by,last_by:integer);
var
  i1,i2:integer;
  cont:boolean;

begin
{ acho a banda inicial e a final para plotagem}
{ assim evito plotar bandas que nao tenham nenhum ciclo }

  ini_bx:=1;
  ini_by:=1;
  last_bx:=regr^.nbd;
  last_by:=regr^.nbd;

  cont := true;
  i1:=1;
  while ((i1<=regr^.nbd)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i1,i2]<>0) then cont:=false;
    if (not cont) then ini_bx:=i1;
    inc (i1);
  end;
  cont := true;
  i1:=regr^.nbd;
  while ((i1>0)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i1,i2]<>0) then cont:=false;
    if (not cont) then last_bx:=i1;
    dec (i1);
  end;

  cont := true;
  i1:=1;
  while ((i1<=regr^.nbd)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i2,i1]<>0) then cont:=false;
    if (not cont) then ini_by:=i1;
    inc (i1);
  end;

  cont := true;
  i1:=regr^.nbd;
  while ((i1>0)and(cont)) do
  begin
    for i2:=1 to regr^.nbd do
      if (regr^.mat[i2,i1]<>0) then cont:=false;
    if (not cont) then last_by:=i1;
    dec (i1);
  end;
end;


procedure TFat2Mat2D.MudarCanal;
var
  fl1:file;
  cont1:boolean;
  h1:ptr_file_head;
  d2:ptr_rain_type;
  s1,s2:string;
  hr1,m1,tp1,n1,i1,i2:integer;
  df1,r1,seg1:single;
  min1,max1,danoT:single;

begin
  cont1:=reset_file(fl1,NomeArquivo,true);
  if cont1 then
  begin
    new(h1);
    new(d2);

    cont1:=ler_header(true,1,fl1,h1,NomeArquivo,tp1);
    if cont1 then
    begin
      r1:=h1^.dt*h1^.np;
      hr1:=trunc(r1/3600);
      m1:=trunc((r1-hr1*3600)/60);
      seg1:=r1-hr1*3600-m1*60;

      str(hr1:4,s1); s1:=s1+'h ';
      str(m1:2,s2); s1:=s1+s2+'m ';
      str(seg1:5:2,s2); s1:=s1+s2+'seg';
      duracao.Caption:=s1;

      n1:=CanaisSelecionados.ItemIndex+1;

      if (n1<1) then n1:=1;
      if (n1>h1^.nc) then n1:=h1^.nc;

        if ler_dados_rainflow(d2,n1,tp1,NomeArquivo,fl1,true) then
        begin
          str(d2^.nbd:3,s1);             NBandas.Caption:=s1;
          str(d2^.f_scale_max:10:3,s1);  LSuperior.Caption:=s1;
          str(d2^.f_scale_min:10:3,s1);  LInferior.Caption:=s1;
          str(d2^.total:12,s1);          TotalCiclos.Caption:=s1;

          df1:=d2^.d_fscale;
          str(df1:10:3,s1);               IntBanda.Caption:=s1;

          str(nRepet:4,s1);               NRepete.Caption:=s1;

          if is_dam then
          begin
            str(reg_F2M.fator_kt :10:2,s1); TiraEspacos(s1);  Fator_Kt.Caption:=s1;
            str(reg_F2M.fator_kf1:10:2,s1); TiraEspacos(s1);  Fator_Kf1.Caption:=s1;
            str(reg_F2M.fator_kf2:10:2,s1); TiraEspacos(s1);  Fator_Kf2.Caption:=s1;
          end;

          get_limit_bands(d2,ini_bx,last_bx,ini_by,last_by);

          Tabela1.rowcount:=last_by-ini_by+2;
          Tabela1.colcount:=last_bx-ini_bx+2;

          for i1:=ini_bx to last_bx do
          begin
//            str(d2^.f_scale_min+(i1+0.5)*df1:8:3,s1);
            str(d2^.f_scale_min+(i1-0.5)*df1:8:3,s1);
            Tabela1.Cells[i1-ini_bx+1,0]:=s1;
          end;

          for i1:=ini_by to last_by do
          begin
//            str(d2^.f_scale_min+(i1+0.5)*df1:8:3,s1);
            str(d2^.f_scale_min+(i1-0.5)*df1:8:3,s1);
            Tabela1.Cells[0,i1-ini_by+1]:=s1;
          end;

          DanoT:=0;

          for i1:=ini_bx to last_bx do
          begin
            for i2:=ini_by to last_by do
            begin
              n1:=d2^.mat[i1,i2];
              if is_dam then
              begin
                min1:= (i2-0.5)*df1+d2^.f_scale_min;
                max1:= (i1-0.5)*df1+d2^.f_scale_min;
                r1:=calcula_dano_banda0(reg_f2m, reg_sig,reg_def,n1,min1,max1);
                danoT:=danoT+r1;
                r1:=r1*100;
                if r1>1e-8 then
                begin
                  if r1>1000 then s1:= '   XXXXXXXX' else
                  begin
                    if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then ConvBs1(r1,s1) else str(r1:10:6,s1);
//                    if r1<1e-5 then str(r1:11,s1) else str(r1:9:6,s1);
                  end;
                end
                else s1:='          0';
              end
              else str(n1:9,s1);

              if i1<i2 then s1:='   --------';
              Tabela1.Cells[i1-ini_bx+1,i2-ini_by+1]:=s1;
            end;
          end;

          if is_dam then
          begin
            if danoT>1e-9 then r1:=1/danoT else r1:=1e9;
            str(r1:14:2,s2);        TiraEspacos(s2);
            r1:=danot*100;
            if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then ConvBs1(r1,s1) else str(r1:12:8,s1);
//            str(danoT*100:12:8,s1);
            TiraEspacos(s1);   s1:=s1+'% ';
            if danoT>1000 then s1:='Dano muito Elevado - Verifique curva'
            else if danot>0 then s1:=s1+'   ou '+s2+' Blocos';
            DanoTotal.Caption:=s1;

          end;

          Tabela1.Row:=1;
          Tabela1.col:=1;

          escalar_referencia;
        end;
    end;
    close_file(fl1);
    dispose(h1);
    dispose(d2);
  end;
end;




procedure TFat2Mat2D.FormCreate(Sender: TObject);
begin
  left:=50;
  top:=50;
end;

procedure TFat2Mat2D.Selecionar_Arquivo(Sender: TObject);
var bool1:boolean;
begin
  if OpenDialog1.Execute then
  begin
    NomeArquivo:=OpenDialog1.FileName;
    Sel_Arquivo.Text:=NomeArquivo;

    bool1:=MontarListaCanais;
    if bool1 then MudarCanal;
    CanaisSelecionados.Enabled:=bool1;
    Tabela1.Enabled:=bool1;
  end;
end;

procedure TFat2Mat2D.CanaisSelecionadosChange(Sender: TObject);
begin
  MudarCanal;
end;


procedure TFat2Mat2D.Tabela1TopLeftChanged(Sender: TObject);
begin
  escalar_referencia;
end;

procedure TFat2Mat2D.FormResize(Sender: TObject);
begin
  escalar_referencia;
end;

end.
