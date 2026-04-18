unit Matriz_distribuicao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, OleCtrls, structure, RealEdit;

type
  TMatrizDistribuicao = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    Label1: TLabel;
    LabelArqEstat: TLabel;
    Label11: TLabel;
    NCanais: TLabel;
    NomeArquivoTempo: TEdit;
    NomeArquivoSaida: TEdit;
    Label3: TLabel;
    Memo1: TMemo;
    AbrirArquivo: TSpeedButton;
    TipoResultado: TRadioGroup;
    GroupBox1: TGroupBox;
    CanalX: TComboBox;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    CanalY: TComboBox;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    BandaX: TLabel;
    BandaY: TLabel;
    MinX: TSEdit;
    MaxX: TSEdit;
    NX: TSEdit;
    MinY: TSEdit;
    MaxY: TSEdit;
    NY: TSEdit;
    procedure FormCreate(Sender: TObject);
    procedure AbrirArquivoClick(Sender: TObject);
    procedure CanalXYChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure MinValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure MaxValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure NValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
    InName,AscName:string;

    h1:ptr_file_head;
    nbandas:array[1..2] of integer;
    fEscalaMin,fEscalaMax:array[1..2] of single;



    function AbrirTemporal:boolean;
    procedure AlterarCanalXY(opt1:integer);

    function CalcularMatriz:boolean;

  public
    procedure executar;
  end;

var
  MatrizDistribuicao: TMatrizDistribuicao;

implementation

uses Rotinas_Uteis, file_io, dialogos_uteis;

{$R *.DFM}

procedure TMatrizDistribuicao.FormCreate(Sender: TObject);
begin
  top:=50;
  left:=50;
end;


function TMatrizDistribuicao.AbrirTemporal:boolean;
var
  fl1:file;
  tp1,i2:integer;
  cont1:boolean;
  s1,s2:string;
begin
  cont1:=false;
  OpenDialog1.FileName:='*.RSP';
  OpenDialog1.Title:='Cálcular Matriz de Distribuíção';
  if OpenDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;

    cont1:=reset_file(fl1,s1,true);

    if cont1 then
    begin
      cont1:=ler_header(true,8,fl1,h1,s1,tp1);
      close_file(fl1);
      if cont1 then
      begin
        if h1^.nc=1 then
        begin
          Mensagem_erro(993,'Total de Canais Insuficientes para cálculo.','');
          cont1:=false;
        end
        else
        begin
          InName:=s1;
          AscName:=ChangeFileExt(s1,'.TXT');

          NomeArquivoTempo.Text:=inName;
          NomeArquivoSaida.Text:=AscName;

          CanalX.Clear;
          CanalY.Clear;

          str(h1^.nc:3,s1); TiraEspacos(s1);
          Ncanais.Caption:=s1;
          for i2:=1 to h1^.nc do
          begin
            str(i2:3,s2); TiraEspacos(s2);
            s2:='('+s2+'.'+s1+') '+h1^.desc_can[i2].mnemo+' - '+h1^.desc_can[i2].nome ;
            CanalX.Items.Add(s2);
            CanalY.Items.Add(s2);
          end;

          for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];
          TipoResultado.ItemIndex:=0;
          CanalX.ItemIndex:=0;
          CanalY.ItemIndex:=1;


          nbandas[1]:=128;
          nBandas[2]:=128;

          AlterarCanalXY(1);
          AlterarCanalXY(2);

        end;
      end;
    end;
  end;

  AbrirTemporal:=cont1;
end;



procedure TMatrizDistribuicao.executar;
begin
  new(h1);

  if AbrirTemporal then showModal;

  dispose(h1);
end;

procedure TMatrizDistribuicao.AbrirArquivoClick(Sender: TObject);
begin
  AbrirTemporal;
end;


procedure TMatrizDistribuicao.AlterarCanalXY(opt1:integer);
var stat_ok:boolean;
    cn1:integer;
    lbd:single;
    s1:string;
begin
  if opt1=1 then cn1:= CanalX.ItemIndex+1 else cn1:=CanalY.ItemIndex+1;

  stat_ok:= (h1^.desc_can[cn1].stat[2] - h1^.desc_can[cn1].stat[1]) > 1e-4;

  if stat_ok then
  begin
    FEscalaMin[opt1]:=get_next_value(false, h1^.desc_can[cn1].stat[1]);
    FEscalaMax[opt1]:=get_next_value(true , h1^.desc_can[cn1].stat[2]);
  end
  else
  begin
    FEscalaMax[opt1]:=h1^.desc_can[cn1].escala_v10;
    FEscalaMin[opt1]:=-h1^.desc_can[cn1].escala_v10;
  end;

  lBd:=(FEscalaMax[opt1]-FEscalaMin[opt1])/nbandas[opt1];
  str(lbd:10:3,s1);  s1:= 'Valor da Banda: '+s1+' ';

  if opt1=1 then
  begin
    MinX.Value:=FEscalaMin[1];
    MaxX.Value:=FEscalaMax[1];
    NX.Value:=nbandas[1];
    BandaX.Caption:=s1;
  end
  else
  begin
    MinY.Value:=FEscalaMin[2];
    MaxY.Value:=FEscalaMax[2];
    NY.Value:=nbandas[2];
    BandaY.Caption:=s1;
  end;

end;

procedure TMatrizDistribuicao.CanalXYChange(Sender: TObject);
begin
  AlterarCanalXY((Sender as TComboBox).Tag);
end;

procedure TMatrizDistribuicao.MinValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var n1:integer;
    lbd:single;
    s1:string;
begin
  with (Sender as TSEdit) do
  begin
    n1:=tag;
    if Value< FEscalaMax[n1] then
    begin
      FEscalaMin[n1]:=Value;

      lBd:=(FEscalaMax[n1]-FEscalaMin[n1])/nbandas[n1];
      str(lbd:10:3,s1); s1:= 'Valor da Banda: '+s1+' ';
      if n1=1 then BandaX.Caption:=s1 else  BandaY.Caption:=s1;
    end
    else Value:=FEscalaMin[n1];
  end;

end;

procedure TMatrizDistribuicao.MaxValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var n1:integer;
    lbd:single;
    s1:string;
begin
  with (Sender as TSEdit) do
  begin
    n1:=tag;
    if Value> FEscalaMin[n1] then
    begin
      FEscalaMax[n1]:=Value;

      lBd:=(FEscalaMax[n1]-FEscalaMin[n1])/nbandas[n1];
      str(lbd:10:3,s1);  s1:= 'Valor da Banda: '+s1+' ';
      if n1=1 then BandaX.Caption:=s1 else  BandaY.Caption:=s1;
    end
    else Value:=FEscalaMax[n1];
  end;
end;

procedure TMatrizDistribuicao.NValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var n1:integer;
    lbd:single;
    s1:string;
begin
  with (Sender as TSEdit) do
  begin
    n1:=tag;
    nbandas[n1]:=value;
    lBd:=(FEscalaMax[n1]-FEscalaMin[n1])/nbandas[n1];
    str(lbd:10:3,s1); s1:= 'Valor da Banda: '+s1+' ';
    if n1=1 then BandaX.Caption:=s1 else  BandaY.Caption:=s1;
  end;

end;

function Gerar_Arquivo_ASC(arr1:mat_f):integer;
Label 10;
var txt1:text;
    fl1:file;
    ior,nc1,nc2,i1,i2:integer;
    db1,db2,r1:single;

begin
  Gerar_Arquivo_Asc:=100;

  if not rewrite_file(fl1,MatrizDistribuicao.AscName,true) then exit;
  close_file(fl1);
  erase_file(MatrizDistribuicao.AscName);

  assignFile(txt1,MatrizDistribuicao.AscName);
  rewrite(txt1);
  ior:=ioresult;
  if ior=0 then
  begin

    with MatrizDistribuicao do
    begin

      writeln(txt1,'Arquivo;',InName);  ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,';');

      nc1:= CanalX.ItemIndex+1;
      nc2:= CanalY.ItemIndex+1;

      writeln(txt1,'Canal 1 - X       ;',nc1:3,';',CanalX.Items[nc1-1],';'); ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'; minimo          ;',fEscalaMin[1]:10:3,';');               ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'; maximo          ;',fEscalaMax[1]:10:3,';');               ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'; Numero de Bandas;',nbandas[1]:3,';');

      db1:=(FEscalaMax[1]-FEscalaMin[1])/nbandas[1];
      writeln(txt1,'; Interv. de Banda;',db1:10:3,';');
      writeln(txt1,';');                                              ior:=ioresult; if ior>0 then goto 10;

      writeln(txt1,'Canal 2 - Y;',nc2:3,';',CanalY.Items[nc2-1],';'); ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'; minimo;',fEscalaMin[2]:10:3,';');               ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'; maximo;',fEscalaMax[2]:10:3,';');               ior:=ioresult; if ior>0 then goto 10;

      db2:=(FEscalaMax[2]-FEscalaMin[2])/nbandas[2];
      writeln(txt1,'; Interv. de Banda;',db2:10:3,';');
      writeln(txt1,';');                                              ior:=ioresult; if ior>0 then goto 10;

      writeln(txt1,'Canal1 - X: Valor inicial das Bandas;');          ior:=ioresult; if ior>0 then goto 10;
      write  (txt1,'           ;');                                   ior:=ioresult; if ior>0 then goto 10;
      for i1:=0 to nBandas[1] do
      begin
        r1:=fEscalaMin[1]+i1*db1;
        write(txt1,r1:10:3,';');      ior:=ioresult; if ior>0 then goto 10;
      end;
      writeln(txt1);                                              ior:=ioresult; if ior>0 then goto 10;
      writeln(txt1,'Canal 2 - Y;');                                              ior:=ioresult; if ior>0 then goto 10;

      for i1:=1 to nBandas[2] do
      begin
        r1:=fEscalaMin[2]+(i1-1)*db2;
        write(txt1,r1:10:3,';');      ior:=ioresult; if ior>0 then goto 10;

        for i2:=1 to nBandas[1] do
        begin

          r1:=arr1[i2,i1];
          if TipoResultado.ItemIndex=0 then r1:=r1*100/h1^.np else r1:=r1*h1^.dt;
          write(txt1,r1:10:3,';');      ior:=ioresult; if ior>0 then goto 10;
        end;
        writeln(txt1);                                              ior:=ioresult; if ior>0 then goto 10;
      end;

      r1:=fEscalaMax[2];
      writeln(txt1,r1:10:3,';');      ior:=ioresult; if ior>0 then goto 10;

    end;
  end;

10:

  closeFile(txt1);  ior:=ioresult;

  if ior<>0 then
  begin
    mensagem_erro(ior,MatrizDistribuicao.AscName,'');
    erase_File(MatrizDistribuicao.AscName);
  end;

  Gerar_Arquivo_Asc:=0;
end;

function TMatrizDistribuicao.CalcularMatriz:boolean;
var i1,i2:integer;
    fl1:file;
    s1:string;
    tp1,err1:integer;
    d1:ptr_vetor_dados;
    pt_blc,pt_last,tot_bl,pos1:integer;
    lBdx,lBdy:single;
    arr1:mat_f;
    nc1,nc2,bd1,bd2: integer;

begin
  CalcularMatriz:=false;

  lBdx:=(FEscalaMax[1]-FEscalaMin[1])/nbandas[1];
  lBdy:=(FEscalaMax[2]-FEscalaMin[2])/nbandas[2];

  if (lBdx<1e-3) or (lBdy<1e-3) then
  begin
    mensagem_erro(4000,'Valores das Bandas Definidas são Inválidos.','');
    exit;
  end;

  s1:=InName;
  err1:=100;
  new(d1);

  if reset_file(fl1,s1,true) then
  begin
    if ler_header(true,1,fl1,h1,s1,tp1) then
    begin

      pt_blc:=(32768 div h1^.nc);                    { pontos por bloco }
      tot_bl:=((h1^.np-1) div pt_blc) + 1;  { total de blocos do arquivo }
      pt_last:=h1^.np-pt_blc*(tot_bl-1);             { pontos do ultimo bloco }
      fillchar(d1^,sizeof(d1^),#0);
      fillchar(arr1,sizeof(arr1),#0);

      nc1:= CanalX.ItemIndex+1;
      nc2:= CanalY.ItemIndex+1;


      err1:=0;
      for i1:=0 to tot_bl-1 do
      begin
        if ler_dados_tempo(tp1,h1,d1,i1,s1,fl1,true) then
        begin
          if i1=tot_bl then pt_blc:=pt_last;

          for i2:=1 to pt_blc do
          begin
            pos1:= (i2-1)*h1^.nc;

            bd1:=trunc((d1^[pos1+nc1]-FEscalaMin[1])/lBdx)+1;
            bd2:=trunc((d1^[pos1+nc2]-FEscalaMin[2])/lBdy)+1;

            if bd1<1 then bd1:=1 else if bd1>nBandas[1] then bd1:=nBandas[1];
            if bd2<1 then bd2:=1 else if bd2>nBandas[2] then bd2:=nBandas[2];

            inc(arr1[bd1,bd2]);

          end;
        end
        else
        begin
          err1:=102;
          break;
        end;
      end;
    end
    else err1:=101;
    close_file(fl1);
  end;

  if err1>0 then mensagem_erro(err1,'',s1)
  else err1:=Gerar_Arquivo_ASC(arr1);

  CalcularMatriz:=(err1=0);
  dispose(d1);

end;



procedure TMatrizDistribuicao.BitBtn1Click(Sender: TObject);
begin
  AscName:=NomeArquivoSaida.Text;
  if CalcularMatriz then ModalResult:=MrOk;
end;

end.
