unit Estat_Numerico;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, Structure;

type
  TEstatNumerico = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Tabela1: TStringGrid;
    Label1: TLabel;
    Label2: TLabel;
    Sel_Arquivo: TEdit;
    CanaisSelecionados: TComboBox;
    OpenDialog1: TOpenDialog;
    BitBtn3: TBitBtn;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    VMaximo: TLabel;
    VMinimo: TLabel;
    VMedio: TLabel;
    RMSMedio: TLabel;
    Label5: TLabel;
    TotalBlocos: TLabel;
    Label7: TLabel;
    TBloco: TLabel;
    BtnResumo: TBitBtn;
    BtnLer: TSpeedButton;
    procedure Sel_ArquivoChange(Sender: TObject);
    procedure Sel_ArquivoDblClick(Sender: TObject);
    procedure CanaisSelecionadosChange(Sender: TObject);
    procedure BtnResumoClick(Sender: TObject);
  private
    { Private declarations }

    h1:ptr_file_head;

    function MontarListaCanais:boolean;
    procedure MudarCanal;


  public
    { Public declarations }

    TipoDisplay:byte;
    NomeArquivo:string;
    Canal1:integer;

    procedure executar;

  end;

var
  EstatNumerico: TEstatNumerico;

implementation

uses dialogos_uteis, file_io, Estat_Resumo;

{$R *.DFM}



function TEstatNumerico.MontarListaCanais:boolean;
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
  NomeArquivo:=ChangeFileExt(NomeArquivo,'.STA');
  cont1:=reset_file(fl1,NomeArquivo,true);
  if cont1 then
  begin
    Sel_Arquivo.Text:=NomeArquivo;
    new(h1);
    cont1:=ler_header(true,1,fl1,h1,NomeArquivo,tp1);
    close_file(fl1);
    if cont1 then
    begin
      str(h1^.nc:3,s1); TiraEspacos(s1);
      for i1:= 1 to h1^.nc do
      begin
        str(i1:3,s2); TiraEspacos(s2);
        s3:=h1^.desc_can[i1].mnemo+'          '; setlength(s3,10);
        s2:='('+s2+'.'+s1+') '+s3+'['+h1^.desc_can[i1].unid+'] - '+h1^.desc_can[i1].nome ;
        CanaisSelecionados.items.Add(s2);
      end;

      CanaisSelecionados.ItemIndex:=0;
    end;
    dispose(h1);
  end
  else NomeArquivo:=s0;
  MontarListaCanais:=cont1;
end;

procedure TEstatNumerico.MudarCanal;
var
  fl1:file;
  cont1:boolean;
  d1:ptr_stat_type;
  s1,s2,s3:string;
  tp1,n1,i1,cn1:integer;
  r1:single;
  total,pos1:integer;





begin
  cont1:=reset_file(fl1,NomeArquivo,true);
  if cont1 then
  begin
    new(d1);
    cont1:=ler_header(true,1,fl1,h1,NomeArquivo,tp1);
    if cont1 then
    begin
      cn1:=CanaisSelecionados.ItemIndex+1; { canal escolhido }

      if (cn1<1) then cn1:=1;
      if (cn1>h1^.nc) then cn1:=h1^.nc;
      total:=h1^.np div h1^.stat_w_size;

      str(Total:10,s1); TotalBlocos.Caption:=s1;
      str(h1^.desc_can[cn1].stat[2]:10:3,s1);

      r1:=h1^.desc_can[cn1].dt_max*h1^.dt;
      str(r1:10:3,s2);
      str(((h1^.desc_can[cn1].dt_max-1)div h1^.stat_w_size)+1:6,s3);
      VMaximo.Caption:=s1+'  em '+s2+' segs ( bloco '+s3+').';

      str(h1^.desc_can[cn1].stat[1]:10:3,s1);
      r1:=h1^.desc_can[cn1].dt_min*h1^.dt;
      str(r1:10:3,s2);
      str(((h1^.desc_can[cn1].dt_min-1)div h1^.stat_w_size)+1:6,s3);
      VMinimo.Caption:=s1+'  em '+s2+' segs ( bloco '+s3+').';

      str(h1^.desc_can[cn1].stat[3]:10:3,s1);
      VMedio.Caption:=s1;

      str(h1^.desc_can[cn1].stat[5]:10:3,s1);
      RMSMedio.Caption:=s1;

      str((h1^.stat_w_size*h1^.dt):10:3,s1);
      TBloco.Caption:=s1;


      n1:=1;
      pos1:=1024+cn1;
      for i1:=1 to total do
      begin
        if pos1>1024 then
        begin
          if not ler_dados_Estatisticas(d1,n1,NomeArquivo,fl1,true) then break;
          inc(n1);
          pos1:=pos1-1024;
        end;

          str(i1:8,s1);                   Tabela1.Cells[0,i1]:=s1;
          str(d1^[pos1,1]:10:3,s1);       Tabela1.Cells[1,i1]:=s1;
          str(d1^[pos1,2]:10:3,s1);       Tabela1.Cells[2,i1]:=s1;
          str(d1^[pos1,3]:10:3,s1);       Tabela1.Cells[3,i1]:=s1;
          str(d1^[pos1,4]:10:3,s1);       Tabela1.Cells[4,i1]:=s1;
          str(sqrt(d1^[pos1,4]):10:3,s1); Tabela1.Cells[5,i1]:=s1;
          str(d1^[pos1,5]:10:3,s1);       Tabela1.Cells[6,i1]:=s1;
          str(d1^[pos1,6]:10:3,s1);       Tabela1.Cells[7,i1]:=s1;

        pos1:=pos1+h1^.nc;
      end;
      Tabela1.RowCount:=total+1;
    end;
    close_file(fl1);
    dispose(d1);
  end;
end;


procedure TEstatNumerico.executar;
var bool1:boolean;
begin
  new(h1);
  with Tabela1 do
  begin
    Cells[1,0]:='Bloco';
    Cells[1,0]:='Mínimo';
    Cells[2,0]:='Máximo';
    Cells[3,0]:='Média';
    Cells[4,0]:='Variancia';
    Cells[5,0]:='Desv. Padrão';
    Cells[6,0]:='  RMS';
    Cells[7,0]:='Fator Crista';
  end;

  bool1:=MontarListaCanais;
  if bool1 then MudarCanal;
  CanaisSelecionados.Enabled:=bool1;
  Tabela1.Enabled:=bool1;
  Sel_Arquivo.Text:=NomeArquivo;

  showmodal;

  dispose(h1);
end;



procedure TEstatNumerico.Sel_ArquivoChange(Sender: TObject);

begin
(*  NomeArquivo:=Sel_Arquivo.Text;

  bool1:=MontarListaCanais;
  if bool1 then MudarCanal
  else
  begin
    NomeArquivo:=s1;
    sel_arquivo.text:=s1;
    bool1:=true;
  end;      *)
end;

procedure TEstatNumerico.Sel_ArquivoDblClick(Sender: TObject);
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

procedure TEstatNumerico.CanaisSelecionadosChange(Sender: TObject);
begin
  MudarCanal;
end;

procedure TEstatNumerico.BtnResumoClick(Sender: TObject);
begin
  EstatResumo.executar(NomeArquivo,h1);
end;

end.
