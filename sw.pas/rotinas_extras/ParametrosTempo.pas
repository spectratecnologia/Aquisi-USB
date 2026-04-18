unit ParametrosTempo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, Buttons, Structure, OleCtrls, ExtCtrls, RealEdit;

type
  TParametrosArquivoTempo = class(TForm)
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    StringGrid1: TStringGrid;
    Memo1: TMemo;
    BitBtn2: TBitBtn;
    DuracaoArquivo: TLabel;
    NumeroPontos: TLabel;
    NumeroCanais: TLabel;
    OpenDialog1: TOpenDialog;
    Label6: TLabel;
    Label7: TLabel;
    TipoArquivo: TLabel;
    NomeArquivo: TEdit;
    BtnAbrir: TSpeedButton;
    BtnTaxa: TBitBtn;
    TaxaAmostr: TSEdit;
    Label8: TLabel;
    PtFr: TComboBox;
    BitPtFr: TBitBtn;
    procedure AlterarArquivo(Sender: TObject);
    procedure StringGrid1Exit(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure Memo1KeyPress(Sender: TObject; var Key: Char);
    procedure BtnTaxaClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure TaxaAmostrValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure BitPtFrClick(Sender: TObject);
    procedure PtFrChange(Sender: TObject);
  private
    { Private declarations }

    first:boolean;
    TipoExtensao:byte;
    infile1:string;
    head1:ptr_file_head;

    AtuRow1,AtuCol1:integer;
    Alterei:boolean;

    function  Salvar_Header(confirm:boolean):boolean;
    procedure AcertaValoresTabela;
    procedure ConfigurarCelulaGrafico(Col,Row:integer);
    function  Preparar_Janela:boolean;

  public
    { Public declarations }

    procedure executar(GetArquivo:boolean; tp1:byte; name1:string);

  end;

var
  ParametrosArquivoTempo: TParametrosArquivoTempo;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}

function TParametrosArquivoTempo.Preparar_Janela:boolean;
const l_arr1:array[0..4] of integer = (30,300,70,70,83);
var
  fl1:file;
  bool1:boolean;
  s1:string;
  tp1,i1:integer;

begin
  Preparar_Janela:=false;

  s1:=ExtractFileExt(infile1);
  if length(s1)=0 then infile1:=infile1+'.'+TIPO_EXTENSAO_VALIDA[TipoExtensao]
  else
  begin
    Up_Case(s1);
    for i1:=0 to TOTAL_EXTENSOES_VALIDAS do
      if s1=TIPO_EXTENSAO_VALIDA[i1] then
      begin
        TipoExtensao:=i1;
        break;
      end;
  end;

  if not reset_file(fl1,infile1,true) then exit;

  bool1:=ler_header(true,0,fl1,head1,infile1,tp1);
  close_file(fl1);

  if not bool1 then exit;

  first:=true;
  NomeArquivo.Text:=infile1;
  str((head1^.np*head1^.dt):10:2,s1); s1:=s1+' seg';      DuracaoArquivo.Caption:=s1;
  str(head1^.np:10,s1);                                   NumeroPontos.Caption:=s1;
  str(head1^.nc:3,s1);                                    NumeroCanais.Caption:=s1;
  TaxaAmostr.Value:= head1^.freq_amo ;

  i1:=round(head1^.freq_amo/head1^.df);
  case i1 of
    512: PtFr.ItemIndex:=0;
    2048: PtFr.ItemIndex:=2;
    4096: PtFr.ItemIndex:=3;
    else PtFr.ItemIndex:=1;
  end;

  case tp1 of
    1:TipoArquivo.Caption:='RPC-PC Mi (Real)';
    2:TipoArquivo.Caption:='AQUISI 32';
    3:TipoArquivo.Caption:='RPC-PC   ';
    4:TipoArquivo.Caption:='RPC-PC Mi (Aquisição)';
  end;

  { preparando a tabela }

  StringGrid1.cells[0,0]:='Can.';
  StringGrid1.Cells[1,0]:='Descrição do Canal';
  StringGrid1.cells[2,0]:='Menmonico';
  StringGrid1.Cells[3,0]:='Unidade';
  StringGrid1.Cells[4,0]:='Fundo Escala';
  for i1:=0 to 4 do StringGrid1.ColWidths[i1]:=l_arr1[i1];

  memo1.Clear;
  for i1:=0 to 4 do
    memo1.Lines.Add(head1^.descricao[i1+1]);

  StringGrid1.RowCount:=head1^.nc+1;
  if head1^.nc>10 then
  begin
    i1:=10;
    stringgrid1.Width:=585;
    StringGrid1.ScrollBars:=ssVertical;
  end
  else
  begin
    i1:=head1^.nc;
    stringgrid1.Width:=565;
    StringGrid1.ScrollBars:=ssNone;
  end;

  StringGrid1.Anchors:=StringGrid1.Anchors - [akBottom];
  StringGrid1.Height:=round((i1+1)*16)+3;
  height:=StringGrid1.top+StringGrid1.Height+50;
  width:=StringGrid1.Left + +StringGrid1.Width + 30;
  StringGrid1.Anchors:=StringGrid1.Anchors + [akBottom];

  for i1:=1 to head1^.nc do
  begin
    str(i1:3,s1);
    StringGrid1.Cells[0,i1]:=s1;
    StringGrid1.Cells[1,i1]:=head1^.desc_can[i1].nome;
    StringGrid1.Cells[2,i1]:=head1^.desc_can[i1].mnemo;
    StringGrid1.Cells[3,i1]:=head1^.desc_can[i1].unid;

    str(head1^.desc_can[i1].escala_v10:15:2,s1);
    StringGrid1.Cells[4,i1]:=s1;

  end;

  StringGrid1.row:=1;
  StringGrid1.col:=1;
  AtuRow1:=1;
  AtuCol1:=1;

  Preparar_janela:=true;
  first:=false;

end;

function TParametrosArquivoTempo.Salvar_Header(confirm:boolean):boolean;
var s1:string;
    fl1:file;
    i1:integer;
begin
  Salvar_Header:=false;

  if confirm then
  begin
    s1:= infile1;
    Limitar_Descricao(40,s1);
    if not confirmar_acao('Atenção. Os Parâmetros do Arquivo:',s1,
                         'foram modificados. Salva as Alterações?') then exit;
  end;

  if not reset_file(fl1,infile1,true) then exit;

  for i1:=0 to 9 do head1^.descricao[i1+1]:=memo1.Lines[i1];


  Salvar_Header:= escrever_header(fl1,head1,infile1,true);

  close_file(fl1);
  alterei:=false;

end;

procedure TParametrosArquivoTempo.Executar(GetArquivo:boolean; tp1:byte; name1:string);
begin
  new(head1);
  TipoExtensao:=tp1;
  Alterei:=false;
  TaxaAmostr.Enabled:=false;
  PtFr.Enabled:=false;

  if GetArquivo then
  begin
    OpenDialog1.FilterIndex:=TipoExtensao+1;

    if not Opendialog1.Execute then exit;
    infile1:=OpenDialog1.FileName;
  end
  else infile1:=name1;

  if Preparar_Janela then
  begin
    showmodal;

    if Alterei then Salvar_Header(true);

  end;
  dispose(head1);
end;


procedure TParametrosArquivoTempo.AlterarArquivo(Sender: TObject);
var s1:string;
    svh:ptr_file_head;
begin
  if Alterei then Salvar_Header(true);

  OpenDialog1.FilterIndex:=TipoExtensao+1;
  if Opendialog1.Execute then
  begin
    s1:=infile1;
    new(svh);
    svh^:=head1^;
    infile1:=OpenDialog1.FileName;

    if not preparar_janela then
    begin
      head1^:=svh^;
      infile1:=s1;
    end;

    alterei:=false;
    dispose(svh)
  end;
end;

procedure TParametrosArquivoTempo.AcertaValoresTabela;
var s1:string;
    r1:single;

begin
  s1:=StringGrid1.Cells[AtuCol1,AtuRow1];
  case AtuCol1 of
    1:if s1<>head1^.desc_can[AtuRow1].Nome then  // Descricao do canal
      begin
        if Length(s1)>50 then SetLength(s1,50);
        head1^.desc_can[AtuRow1].Nome:=s1;
        Alterei:=true;
      end;
    2:if s1<>head1^.desc_can[AtuRow1].mnemo then  // Mnemonico do Canal
      begin
        if Length(s1)>10 then SetLength(s1,10);
        head1^.desc_can[AtuRow1].Mnemo:=s1;
        Alterei:=true;
      end;
    3:if s1<>head1^.desc_can[AtuRow1].unid then  // Unidade do canal
      begin
        if Length(s1)>15 then SetLength(s1,15);
        head1^.desc_can[AtuRow1].Unid:=s1;
        Alterei:=true;
      end;
    4:if Converte_string_real(s1,r1) then       // Fundo de Escala do Canal
      begin
        r1:=abs(r1);
        if (r1-head1^.desc_can[AtuRow1].escala_v10)>1e-5 then
        begin
          head1^.desc_can[AtuRow1].escala_v10:=r1;
          str(head1^.desc_can[AtuRow1].escala_v10:15:2,s1);
          StringGrid1.Cells[4,AtuRow1]:=s1;

          Alterei:=true;
        end;
      end;
  end;
end;

{ Procedimentos da tabela de Graficos }

procedure TParametrosArquivoTempo.StringGrid1Exit(Sender: TObject);
begin
  AcertaValoresTabela;
end;


procedure TParametrosArquivoTempo.ConfigurarCelulaGrafico(Col,Row:integer);
begin
  if (AtuCol1<>col) or (AtuRow1<>row) then
  begin
    acertavaloresTabela;
    AtuCol1:=col;
    AtuRow1:=Row;
  end;

end;


procedure TParametrosArquivoTempo.StringGrid1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  with StringGrid1 do
  begin
    case Atucol1 of
      1:if length(cells[1,atuRow1])>50 then key:=#0;
      2:if length(cells[2,atuRow1])>10 then key:=#0;
      3:if length(cells[3,atuRow1])>15 then key:=#0;
      4:begin
          bool1:=true;
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(cells[AtuCol1,atuRow1])>15 then key:=#0
            else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0 else bool1:=false;
          if bool1 then beep;
        end;
    end;
  end;
end;




procedure TParametrosArquivoTempo.FormCreate(Sender: TObject);
begin
  Top:=50;
  left:=100;
end;

procedure TParametrosArquivoTempo.StringGrid1SelectCell(Sender: TObject;
  ACol, ARow: Integer; var CanSelect: Boolean);
begin
  ConfigurarCelulaGrafico(ACol,ARow);
end;

procedure TParametrosArquivoTempo.BitBtn2Click(Sender: TObject);
begin
  Salvar_Header(false);
end;


procedure TParametrosArquivoTempo.Memo1KeyPress(Sender: TObject;
  var Key: Char);
begin
  alterei:=true;
end;

procedure TParametrosArquivoTempo.BtnTaxaClick(Sender: TObject);
begin
  if TaxaAmostr.Enabled then TaxaAmostr.Enabled:=false
  else
    if confirmar_acao('Atenção. Alterar a Taxa de Amostragem','Modifica Características Relevantes do Arquivo.', 'Deseja Continuar?') then TaxaAmostr.Enabled:=true;

end;

procedure TParametrosArquivoTempo.BitPtFrClick(Sender: TObject);
begin
  if PtFr.Enabled then PtFr.Enabled:=false
  else
    if confirmar_acao('Atenção. Alterar Pontos po Frame','Modifica Características Relevantes do Arquivo.', 'Deseja Continuar?') then PtFr.Enabled:=true;
end;


procedure TParametrosArquivoTempo.TaxaAmostrValueChanged(Sender: TObject; IsUpDown: Boolean;Value: Variant);
begin
  if first then exit;

  alterei:=true;
  head1^.freq_amo:= TaxaAmostr.Value;
  head1^.dt:=1/TaxaAmostr.Value;
  head1^.pt_frame:=1;
  head1^.df:=TaxaAmostr.Value/pt_calc_freq[head1^.pt_frame];

end;

procedure TParametrosArquivoTempo.PtFrChange(Sender: TObject);
const aux1: array[0..4] of integer = (512, 1024,2048,4096,8192);
begin
  alterei:=true;
  head1^.df:=head1^.freq_amo/aux1[PtFr.ItemIndex];
end;


procedure TParametrosArquivoTempo.FormCanResize(Sender: TObject;
  var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if (NewHeight<300) then NewHeight:=300;

  if (NewWidth<>630) then
  begin
    NewWidth:=630;
//    Resize:=false;
  end;  
end;

end.


