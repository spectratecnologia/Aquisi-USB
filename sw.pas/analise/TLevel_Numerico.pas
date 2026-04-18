unit TLevel_Numerico;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, structure;

type
  TLevelNumerico = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Tabela1: TStringGrid;
    Label1: TLabel;
    Label2: TLabel;
    Sel_Arquivo: TEdit;
    CanaisSelecionados: TComboBox;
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
    OpenDialog1: TOpenDialog;
    BitBtn3: TBitBtn;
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
    procedure Preparar_Janela;
    procedure Sel_ArquivoChange(Sender: TObject);
    procedure Sel_ArquivoDblClick(Sender: TObject);
    procedure CanaisSelecionadosChange(Sender: TObject);
    procedure Tabela1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }

    nrepet,
    TipoDisplay,
    Canal1:integer;
    NomeArquivo:string;

    col_ordenar:byte;
    function MontarListaCanais:boolean;
    procedure MudarCanal;

  public
    { Public declarations }

    reg_f2m: ptr_Fat2Mat_head;
    reg_sig: ptr_reg_tensao;
    reg_def: ptr_reg_deformacao;

    procedure Executar(Open1:boolean; left1,top1,tip1,cn1:byte; Nome1:string);

  end;

var
  LevelNumerico: TLevelNumerico;

implementation

uses dialogos_uteis, file_io, Rotinas_Uteis, fat2mat_basicas;

{$R *.DFM}


const
  str_ext:array[0..7] of string[4] = ('.T_L','.L_C','.T_L','.RNF','.RNF','.RNF','.RNF','.RNF');


procedure TLevelNumerico.Executar(Open1:boolean; left1,top1,tip1,cn1:byte; Nome1:string);
begin
  TipoDisplay:=tip1;
  case tip1 of
    0:OpenDialog1.Title:='Selecionar Arquivo de Tempo em Nível';
    1:OpenDialog1.Title:='Selecionar Arquivo de Cruzamento por Nível';
    2:OpenDialog1.Title:='Selecionar Arquivo de Densidade de Probabilidade';
    3..7:OpenDialog1.Title:='Selecionar Arquivo de Rainflow';
  end;

  LabelRepeticoes.Visible:= (tip1>2);
  NRepete.Visible:= tip1>2;

//  LabelTotal.Visible:= tip1>2;
//  TotCiclos.Visible := tip1>2;

  LabelDano.Visible:= tip1>5;
  DanoTotal.Visible:= tip1>5;
  LbKt.Visible     := tip1>5;
  LbKf.Visible     := tip1>5;
  LbKf1.Visible    := tip1>5;
  LbKf2.Visible    := tip1>5;
  Fator_Kt.Visible := tip1>5;
  Fator_kf1.Visible:= tip1>5;
  Fator_Kf2.Visible:= tip1>5;

  col_ordenar:=1;

  if tip1>5 then
  begin
    LbKf1.Visible    := (tip1>5) and (reg_F2M^.tipo_analise=1);
    if reg_F2M^.tipo_analise=2 then LbKf.Top:= LbKf2.Top else lbKf.Top:=lbkf1.Top;
  end;

  OpenDialog1.FilterIndex:=tip1+1;
  if Open1 then
  begin
    if not OpenDialog1.Execute then exit;

    NomeArquivo:=OpenDIalog1.FileName;
    Canal1:=1;

  end
  else
  begin
    NomeArquivo:=nome1;
    Canal1:=cn1;
    left:=left1;
    top:=top1;
  end;

  if MontarListaCanais then
  begin
    MudarCanal;
    CanaisSelecionados.Enabled:=true;

    Preparar_Janela;

    ShowModal;

  end;
end;

//******************************************************************************
//
//******************************************************************************

function TLevelNumerico.MontarListaCanais:boolean;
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

  NomeArquivo:=ChangeFileExt(NomeArquivo,'')+str_ext[TipoDisplay];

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

procedure TLevelNumerico.MudarCanal;
var
  fl1:file;
  cont1:boolean;
  h1:ptr_file_head;
  d1:ptr_level_type;
  d2:ptr_rain_type;
  bd1:ptr_aux_rainf;
  s1,s2:string;
  hr1,m1,tp1,n1,i1,i2:integer;
  df1,r1,r2,seg1,val1,val2,val3,val4:single;
  total:integer;
  min1,max1:single;
  aux_bd:aux_rainf_disp;
  DanoT:single;

begin
  cont1:=reset_file(fl1,NomeArquivo,true);
  if cont1 then
  begin
    new(h1);
    if TipoDisplay <3 then new(d1)
    else
    begin
      new(d2);
      new(bd1);
      fillchar(bd1^,sizeof(bd1^),0);
    end;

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

      if TipoDisplay <3 then
      begin
        if ler_dados_TLevel(d1,n1,NomeArquivo,fl1,true) then
        begin
          str(d1^.nbd:3,s1);             NBandas.Caption:=s1;
          str(d1^.f_scale_max:10:3,s1);  LSuperior.Caption:=s1;
          str(d1^.f_scale_min:10:3,s1);  LInferior.Caption:=s1;

          df1:=(d1^.f_scale_max-d1^.f_scale_min)/d1^.nbd;

          str(df1:10:3,s1);               IntBanda.Caption:=s1;

          total:=0;
          for i1:=1 to d1^.nbd{256} do total:=total+d1^.val_bd[i1];
          if total=0 then total:=1;

          n1:=0;
          DanoT:=0;
          for i1:=d1^.nbd-1 downto 1 do   // 256 downto 1 do
            if d1^.val_bd[i1]>0 then
            begin
              inc(n1);

              str(n1:3,s1);                   tabela1.Cells[0,n1]:=s1;

              if TipoDisplay in [0,2] then
              begin
                r1:=d1^.f_scale_min+i1*df1;
                str(r1:10:3,s1);                tabela1.Cells[1,n1]:=s1;

                r1:=d1^.f_scale_min+(i1-1)*df1;
                str(r1:10:3,s1);                tabela1.Cells[2,n1]:=s1;

                r1:=d1^.val_bd[i1]*h1^.dt;
                str(r1:10:3,s1);                tabela1.Cells[3,n1]:=s1;

                r1:=d1^.val_bd[i1]/h1^.np*100;
                str(r1:10:3,s1);                tabela1.Cells[4,n1]:=s1;

                DanoT:=DanoT+r1;
                str(DanoT:10:3,s1);             tabela1.Cells[5,n1]:=s1;
              end
              else
              begin
                r1:=d1^.f_scale_min+i1*df1;
                str(r1:10:3,s1);                tabela1.Cells[1,n1]:=s1;

                r1:=d1^.val_bd[i1];
                str(r1:10:3,s1);                tabela1.Cells[2,n1]:=s1;

                r1:=d1^.val_bd[i1]/Total*100;
                str(r1:10:3,s1);                tabela1.Cells[3,n1]:=s1;

              end;
            end;
          Tabela1.RowCount:=n1+1;

        end;
      end
      else
      begin  { display numérico do rainflow, range-pair e dano }
        if ler_dados_rainflow(d2,n1,tp1,NomeArquivo,fl1,true) then
        begin
          str(d2^.nbd:3,s1);                         NBandas.Caption:=s1;
          str(d2^.f_scale_max:10:3,s1);              LSuperior.Caption:=s1;
          str(d2^.f_scale_min:10:3,s1);              LInferior.Caption:=s1;
          str(d2^.total:12,s1);   TiraEspacos(s1);   TotalCiclos.Caption:=s1;

          df1:=(d2^.f_scale_max-d2^.f_scale_min)/d2^.nbd;

          str(df1:10:3,s1);               IntBanda.Caption:=s1;

          str(nRepet:4,s1);               NRepete.Caption:=s1;


          if (TipoDisplay>5) then
          begin
            str(reg_F2M.fator_kt :10:2,s1); TiraEspacos(s1);  Fator_Kt.Caption:=s1;
            str(reg_F2M.fator_kf1:10:2,s1); TiraEspacos(s1);  Fator_Kf1.Caption:=s1;
            str(reg_F2M.fator_kf2:10:2,s1); TiraEspacos(s1);  Fator_Kf2.Caption:=s1;
          end;


          if TipoDisplay=5 then   // range pair
          begin
            for i1:=1 to d2^.nbd do bd1^[i1].ncyc:=0;

            for i1:= 1 to d2^.nbd-1 do
              for i2:=1 to d2^.nbd-1 do
                if (d2^.mat[i1,i2]<>0) and (i1<>i2)then
                begin
                  min1:= (i2-0.5)*df1+d2^.f_scale_min;
                  max1:= (i1-0.5)*df1+d2^.f_scale_min;
                  n1:=abs(i2-i1)+1;

                  bd1^[n1].rl1:=(max1-min1);
                  bd1^[n1].ncyc:=bd1^[n1].ncyc+d2^.mat[i1,i2];
                end;

            for i1:=1 to d2^.nbd-1 do
            begin
              for i2:= i1+1 to d2^.nbd do
              begin
                case col_ordenar of
                  1:begin
                      val1:=bd1^[i1].rl1;
                      val2:=bd1^[i2].rl1;
                    end;
                  2,3:begin
                      val1:=bd1^[i1].ncyc;
                      val2:=bd1^[i2].ncyc;
                    end;
                end;
                if val2>val1 then
                begin
                  aux_bd:=bd1^[i1];
                  bd1^[i1]:=bd1^[i2];
                  bd1^[i2]:=aux_bd;
                end;
              end;
            end;

            n1:=0;
            for i1:=1 to d2^.nbd do
            begin
              if bd1^[i1].ncyc>0 then
              begin
                str(i1:3,s1);                   tabela1.Cells[0,i1]:=s1;
                str(bd1^[i1].rl1:10:3,s1);      tabela1.Cells[1,i1]:=s1;
                str(bd1^[i1].ncyc:10,s1);       tabela1.Cells[2,i1]:=s1;

                if d2^.total>0 then r1:=bd1^[i1].ncyc*100/d2^.total else r1:=0;
                str(r1:10:3,s1);                tabela1.Cells[3,i1]:=s1;
                inc(n1);
              end;
            end;
          end
          else
          begin  // rainflow e dano

            DanoT:=0;

            n1:=0;
            for i1:= 1 to d2^.nbd do
              for i2:=1 to d2^.nbd do
                if d2^.mat[i1,i2]<>0 then
                begin
                  inc(n1);
                  with bd1^[n1] do
                  begin
                    min1:= (i2-0.5)*df1+d2^.f_scale_min;
                    max1:= (i1-0.5)*df1+d2^.f_scale_min;
                    if TipoDisplay in [4,7] then  { Rainflow e Dano por amplitude }
                    begin
                      rl1:=(max1-min1);    { amplitude }
                      rl2:=(max1+min1)/2;  { media }
                    end
                    else
                    begin                  { Rainflow por bandas }
                      rl1:=min1;
                      rl2:=max1;
                    end;
                    ncyc:=d2^.mat[i1,i2];

                    if TipoDisplay in [6,7] then
                      dan:=calcula_dano_banda0(reg_F2M, reg_sig,reg_def, ncyc,min1,max1)
                    else dan:=0;

                  end;
                end;

            // vou ordenar da maior amplitude para a menor

            for i1:=1 to n1-1 do
            begin
              for i2:= i1+1 to n1 do
              begin
                case col_ordenar of
                  1:begin
                      val1:=bd1^[i1].rl1;
                      val2:=bd1^[i2].rl1;
                    end;
                  2:begin
                      val1:=bd1^[i1].rl2;
                      val2:=bd1^[i2].rl2;
                    end;
                  3,4:
                    begin
                      val1:=bd1^[i1].ncyc;
                      val2:=bd1^[i2].ncyc;
                    end;
                  5:
                    begin
                      val1:=bd1^[i1].dan;
                      val2:=bd1^[i2].dan;
                    end;
                end;

                if val2>val1 then  { bd1^[i2].rl1>bd1^[i1].rl1 then }
                begin
                  aux_bd:=bd1^[i1];
                  bd1^[i1]:=bd1^[i2];
                  bd1^[i2]:=aux_bd;
                end;
              end;
            end;

            for i1:=1 to n1-1 do
            begin
              for i2:= i1+1 to n1 do
              begin
                case col_ordenar of
                  1:begin
                      val1:=bd1^[i1].rl1;
                      val2:=bd1^[i2].rl1;
                      val3:=bd1^[i1].rl2;
                      val4:=bd1^[i2].rl2;
                    end;
                  2:begin
                      val1:=bd1^[i1].rl2;
                      val2:=bd1^[i2].rl2;
                      val3:=bd1^[i1].rl1;
                      val4:=bd1^[i2].rl1;
                    end;
                  3,4:
                    begin
                      val1:=bd1^[i1].ncyc;
                      val2:=bd1^[i2].ncyc;
                      val3:=bd1^[i1].rl1;
                      val4:=bd1^[i2].rl1;
                    end;
                end;


                if abs(val1-val2)<1e-4 then
                  if val4>val3 then
                  begin
                    aux_bd:=bd1^[i1];
                    bd1^[i1]:=bd1^[i2];
                    bd1^[i2]:=aux_bd;
                  end;
              end;
            end;

            for i1:=1 to n1 do
            begin
              str(i1:3,s1);                   tabela1.Cells[0,i1]:=s1;
              str(bd1^[i1].rl1:10:3,s1);      tabela1.Cells[1,i1]:=s1;
              str(bd1^[i1].rl2:10:3,s1);      tabela1.Cells[2,i1]:=s1;

              str(bd1^[i1].ncyc:10,s1);       tabela1.Cells[3,i1]:=s1;

              if d2^.total>0 then r1:=bd1^[i1].ncyc*100/d2^.total else r1:=0;
              str(r1:10:3,s1);                tabela1.Cells[4,i1]:=s1;

              if TipoDisplay in [6,7] then
              begin
                if TipoDisplay=6 then
                begin
                  r1:= bd1^[i1].rl1;
                  r2:= bd1^[i1].rl2;
                end
                else
                begin
                  r1:= bd1^[i1].rl2 - (bd1^[i1].rl1/2);
                  r2:= bd1^[i1].rl2 + (bd1^[i1].rl1/2);
                end;

                r1:= bd1^[i1].dan*100;
                if r1>1e-8 then
                begin
                  if r1>1000 then s1:= '  XXXXXXXX'
                  else
                  begin
//                  if (r1<1e-5) then str(r1:11,s1) else str(r1:9:6,s1);
                    if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then ConvBs1(r1,s1) else str(r1:10:6,s1);
                  end;
                end
                else s1:='          0';

                tabela1.Cells[5,i1]:=s1;
                DanoT:=DanoT+bd1^[i1].dan;
              end;

            end;
          end;
        end;

        Tabela1.RowCount:=n1+1;

        if TipoDisplay in [6,7] then
        begin
          if danoT>1e-9 then r1:=1/danoT else r1:=1e9;
          str(r1:14:2,s2);        TiraEspacos(s2);
          r1:=danot*100;
          if (r1<1e-5) or (reg_Fat2Mat_head^.forma_exp) then ConvBs1(r1,s1) else str(r1:12:8,s1);
//          str(danoT*100:12:8,s1);
          TiraEspacos(s1);   s1:=s1+'% ';
          if danoT>1000 then s1:='Dano muito Elevado - Verifique curva'
          else if danot>0 then s1:=s1+'   ou '+s2+' Blocos';
          DanoTotal.Caption:=s1;

        end;
      end;
    end;
    close_file(fl1);
    dispose(h1);
    if TipoDisplay<3 then dispose(d1)
    else
    begin
      dispose(d2);
      dispose(bd1);
    end;
  end;
end;

//******************************************************************************
//
//******************************************************************************

procedure TLevelNumerico.Preparar_Janela;
var i1,w1:integer;
begin
  case TipoDisplay of
    0,2:begin
        if TipoDisplay=0 then Caption:='Display Numérico do Tempo em Nível (Time at Level)'
        else Caption:='Display Numérico da Densidade de Probabilidade';
        with Tabela1 do
        begin
          ColCount:=6;
          Cells[1,0]:='Limite Superior';
          Cells[2,0]:='Limite Inferior';
          Cells[3,0]:='T. em Nível(seg)';
          Cells[4,0]:='Dens.Probabil.(%)';
          Cells[5,0]:='Dens.Acumulada';
          for i1:=1 to 5 do ColWidths[i1]:=100;
        end;
      end;
    1:begin
        Caption:='Display Numérico do Cruzamento por Niveis (LevelCrossing)';
        with Tabela1 do
        begin
          ColCount:=4;
          Cells[1,0]:='Valor do Nível';
          Cells[2,0]:='Cruzamentos p/Nivel';
          Cells[3,0]:='% do Total';
          for i1:=1 to 3 do ColWidths[i1]:=167;
        end;
      end;
    3,6:
      begin
        with Tabela1 do
        begin
          if TipoDisplay=3 then
          begin
            Caption:='Display Numérico do Rainflow por Bandas';
            ColCount:=5;
            w1:=125;
          end
          else
          begin
            Caption:='Display Numérico do Cálculo do Dano por Bandas';
            ColCount:=6;
            w1:=100;
          end;
          Cells[1,0]:='Limite Inferior';
          Cells[2,0]:='Limite Superior';
          Cells[3,0]:='Total de Ciclos';
          Cells[4,0]:='Ocorrencia (%)';
          if TipoDisplay in [6,7] then Cells[5,0]:=' Dano (%)';
          for i1:=1 to (ColCount-1) do ColWidths[i1]:=w1;
        end;
      end;
    4,7:
      begin
        with Tabela1 do
        begin
          if TipoDisplay=4 then
          begin
            Caption:='Display Numérico do Rainflow por Amplitude';
            ColCount:=5;
            w1:=125;
          end
          else
          begin
            Caption:='Display Numérico do Rainflow por Amplitude';
            ColCount:=6;
            w1:=100;
          end;
          Cells[1,0]:='Amplitude';
          Cells[2,0]:='  Media';
          Cells[3,0]:='Total de Ciclos';
          Cells[4,0]:='Ocorrencia (%)';
          if TipoDisplay in [6,7] then Cells[5,0]:=' Dano (%)';
          for i1:=1 to (ColCount-1) do ColWidths[i1]:=w1;
        end;
      end;
    5:begin
        Caption:='Display Numérico do Range-Pair';
        with Tabela1 do
        begin
          Cells[1,0]:='Amplitude';
          Cells[2,0]:='Total de Ciclos';
          Cells[3,0]:='Ocorrencia (%)';
          for i1:=1 to 3 do ColWidths[i1]:=166;
          ColCount:=4;
        end;
      end;
  end;

  col_ordenar:=1;
  Sel_Arquivo.Text:=NomeArquivo;
  Label6.Visible:= TipoDisplay>2;
end;

//******************************************************************************
//
//******************************************************************************

procedure TLevelNumerico.Sel_ArquivoChange(Sender: TObject);
var bool1:boolean;
    s1:string;

begin
  NomeArquivo:=Sel_Arquivo.Text;

  bool1:=MontarListaCanais;
  if bool1 then MudarCanal
  else
  begin
    NomeArquivo:=s1;
    sel_arquivo.text:=s1;
    bool1:=true;
  end;

  CanaisSelecionados.Enabled:=bool1;
  Tabela1.Enabled:=bool1;
end;

//******************************************************************************
//
//******************************************************************************

procedure TLevelNumerico.Sel_ArquivoDblClick(Sender: TObject);
var bool1:boolean;

begin
  case tipoDisplay of
    0:OpenDialog1.Title:='Selecionnar Arquivo de Tempo em Nível';
    1:OpenDialog1.Title:='Selecionnar Arquivo de Cruzamento por Nível';
    2:OpenDialog1.Title:='Selecionnar Arquivo de Densidade de Probabilidade';
  end;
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

//******************************************************************************
//
//******************************************************************************

procedure TLevelNumerico.CanaisSelecionadosChange(Sender: TObject);
begin
  MudarCanal;
end;

//******************************************************************************
//
//******************************************************************************

procedure TLevelNumerico.Tabela1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var gr1:TGridCoord;
begin
  gr1:=Tabela1.MouseCoord(X, Y);
  if gr1.Y=0 then
  begin
    beep;
    col_ordenar:=gr1.X;
    MudarCanal;
  end;
end;

end.




