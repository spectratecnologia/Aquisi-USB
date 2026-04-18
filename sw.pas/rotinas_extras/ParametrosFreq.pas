unit ParametrosFreq;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, Buttons, Structure, OleCtrls, ComCtrls, ExtCtrls, RealEdit;

type
  TParametrosArquivoFreq = class(TForm)
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Memo1: TMemo;
    BitBtn2: TBitBtn;
    DuracaoArquivo: TLabel;
    NumeroPontos: TLabel;
    NumeroCanaisCmd: TLabel;
    OpenDialog1: TOpenDialog;
    Label6: TLabel;
    Label7: TLabel;
    TipoArquivo: TLabel;
    NomeArquivo: TEdit;
    BtnAbrir: TSpeedButton;
    BtnTaxa: TBitBtn;
    Label10: TLabel;
    NumeroCanaisResp: TLabel;
    TabC: TTabControl;
    StringGrid1: TStringGrid;
    TaxaAmostr: TSEdit;
    procedure TabCChange(Sender: TObject);
    procedure AlterarArquivo(Sender: TObject);
    procedure StringGrid1Exit(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure Memo1KeyPress(Sender: TObject; var Key: Char);
    procedure BtnTaxaClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,NewHeight: Integer; var Resize: Boolean);
    procedure TaxaAmostrValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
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

    procedure AtualizarTabela;
  public
    { Public declarations }

    procedure executar(GetArquivo:boolean; tp1:byte; name1:string);

  end;

var
  ParametrosArquivoFreq: TParametrosArquivoFreq;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.AtualizarTabela;
var i1,nc0,n1:integer;
    s1:string;
begin
  if TabC.TabIndex=0 then nc0:=head1^.nc else nc0:=head1.nc2;

  StringGrid1.RowCount:=nc0+1;
  if nc0>10 then
  begin
    i1:=10;
    TabC.Width:=600;
    StringGrid1.ScrollBars:=ssVertical;
  end
  else
  begin
    i1:=nc0;
    TabC.Width:=580;
    StringGrid1.ScrollBars:=ssNone;
  end;

  TabC.Anchors:=StringGrid1.Anchors - [akBottom];
  TabC.Height:=round((i1+1)*16)+33;
  height:=TabC.top+TabC.Height+45;
  width:=2*(TabC.Left + +TabC.Width + 20);
  TabC.Anchors:=TabC.Anchors + [akBottom];

  for i1:=1 to nc0 do
  begin
    str(i1:3,s1);
    StringGrid1.Cells[0,i1]:=s1;
    n1:=i1;
    if TabC.TabIndex=0 then n1:=n1+64;

    StringGrid1.Cells[1,i1]:=head1^.desc_can[n1].nome;
    StringGrid1.Cells[2,i1]:=head1^.desc_can[n1].mnemo;
    StringGrid1.Cells[3,i1]:=head1^.desc_can[n1].unid;

    str(head1^.desc_can[n1].escala_v10:15:2,s1);
    StringGrid1.Cells[4,i1]:=s1;
  end;

  StringGrid1.row:=1;
  StringGrid1.col:=1;
  AtuRow1:=1;
  AtuCol1:=1;
end;

//**********************************************************************************************************************
//
function TParametrosArquivoFreq.Preparar_Janela:boolean;
const l_arr1:array[0..4] of integer = (30,300,75,75,80);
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
  str(head1^.nc:3,s1);                                    NumeroCanaisCmd.Caption:=s1;
  str(head1^.nc2:3,s1);                                   NumeroCanaisResp.Caption:=s1;
  TaxaAmostr.Value:= head1^.freq_amo ;

  case tp1 of
    1:TipoArquivo.Caption:='RPC-PC Mi (Real)';
    2:TipoArquivo.Caption:='AQUISI 32';
    3:TipoArquivo.Caption:='RPC-PC   ';
    4:TipoArquivo.Caption:='RPC-PC Mi (Aquisição)';
  end;

  // preparando a tabela

  TabC.Tabs.Clear;
  TabC.Tabs.Add('Descrição dos Canais de Comando');
  TabC.Tabs.Add('Descrição dos Canais de Resposta');
  TabC.TabIndex:=0;

  StringGrid1.cells[0,0]:='Can.';
  StringGrid1.Cells[1,0]:='Descrição do Canal';
  StringGrid1.cells[2,0]:='Menmonico';
  StringGrid1.Cells[3,0]:='Unidade';
  StringGrid1.Cells[4,0]:='Fundo Escala';
  for i1:=0 to 4 do StringGrid1.ColWidths[i1]:=l_arr1[i1];

  memo1.Clear;
  for i1:=0 to 4 do memo1.Lines.Add(head1^.descricao[i1+1]);

  AtualizarTabela;

  Preparar_janela:=true;
  first:=false;

end;

//**********************************************************************************************************************
//
function TParametrosArquivoFreq.Salvar_Header(confirm:boolean):boolean;
var s1:string;
    fl1:file;
    i1:integer;
begin
  Salvar_Header:=false;

  if confirm then
  begin
    s1:= infile1;
    Limitar_Descricao(40,s1);
    if not confirmar_acao('Atenção. Os Parâmetros do Arquivo:',s1,'foram modificados. Salva as Alterações?') then exit;
  end;

  if not reset_file(fl1,infile1,true) then exit;

  for i1:=0 to 9 do head1^.descricao[i1+1]:=memo1.Lines[i1];

  Salvar_Header:= escrever_header(fl1,head1,infile1,true);
  close_file(fl1);
  alterei:=false;

end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.Executar(GetArquivo:boolean; tp1:byte; name1:string);
begin
  new(head1);
  TipoExtensao:=tp1;
  Alterei:=false;
  TaxaAmostr.Enabled:=false;

  if GetArquivo then
  begin
    OpenDialog1.Filename:='*.'+TIPO_EXTENSAO_VALIDA[TipoExtensao];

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

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.AlterarArquivo(Sender: TObject);
var s1:string;
    svh:ptr_file_head;
begin
  if Alterei then Salvar_Header(true);

  OpenDialog1.Filename:='*.'+TIPO_EXTENSAO_VALIDA[TipoExtensao];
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

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.AcertaValoresTabela;
var s1:string;
    r1:single;
    n1:integer;

begin
  with StringGrid1 do
  begin
    s1:=Cells[Col,Row];
    n1:=Row;
    if TabC.TabIndex=0 then n1:=n1+64;

    case Col of
      1:if s1<>head1^.desc_can[n1].Nome then  // Descricao do canal
        begin
          if Length(s1)>50 then SetLength(s1,50);
          head1^.desc_can[n1].Nome:=s1;
          Alterei:=true;
        end;
      2:if s1<>head1^.desc_can[n1].mnemo then  // Mnemonico do Canal
        begin
          if Length(s1)>10 then SetLength(s1,10);
          head1^.desc_can[n1].Mnemo:=s1;
          Alterei:=true;
        end;
      3:if s1<>head1^.desc_can[n1].unid then  // Unidade do canal
        begin
          if Length(s1)>15 then SetLength(s1,15);
          head1^.desc_can[n1].Unid:=s1;
          Alterei:=true;
        end;
      4:if Converte_string_real(s1,r1) then       // Fundo de Escala do Canal
        begin
          r1:=abs(r1);
          if (r1-head1^.desc_can[n1].escala_v10)>1e-5 then
          begin
            head1^.desc_can[n1].escala_v10:=r1;
            str(head1^.desc_can[n1].escala_v10:15:2,s1);
            Alterei:=true;
          end;
        end;
    end;
    Cells[Col,Row]:=s1;
  end;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.StringGrid1Exit(Sender: TObject);
begin
  AcertaValoresTabela;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.ConfigurarCelulaGrafico(Col,Row:integer);
begin
  if (StringGrid1.col<>col) or (StringGrid1.row<>row) then acertavaloresTabela;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.StringGrid1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  with StringGrid1 do
  begin
    bool1:=false;
    case Col of
      1:if length(cells[1,Row])>50 then bool1:=true;
      2:if length(cells[2,Row])>10 then bool1:=true;
      3:if length(cells[3,Row])>15 then bool1:=true;
      4:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(cells[Col,Row])>15 then bool1:=true;
          end
          else bool1:=true;
        end;
    end;
    if bool1 then
    begin
      if (ord(key)>31) then key:=#0;
      beep;
    end;
  end;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.FormCreate(Sender: TObject);
begin
  Top:=50;
  left:=100;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  ConfigurarCelulaGrafico(ACol,ARow);
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.BitBtn2Click(Sender: TObject);
begin
  Salvar_Header(false);
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.Memo1KeyPress(Sender: TObject; var Key: Char);
begin
  alterei:=true;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.BtnTaxaClick(Sender: TObject);
begin
  if TaxaAmostr.Enabled then TaxaAmostr.Enabled:=false
  else
    if confirmar_acao('Atenção. Alterar a Taxa de Amostragem','Modifica Características Relevantes do Arquivo.', 'Deseja Continuar?') then TaxaAmostr.Enabled:=true;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.TabCChange(Sender: TObject);
begin
  AtualizarTabela;
end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.TaxaAmostrValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  if first then exit;

  alterei:=true;
  head1^.freq_amo:= TaxaAmostr.Value;
  head1^.dt:=1/TaxaAmostr.Value;
  head1^.pt_frame:=1;
  head1^.df:=TaxaAmostr.Value/pt_calc_freq[head1^.pt_frame];

end;

//**********************************************************************************************************************
//
procedure TParametrosArquivoFreq.FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if (NewHeight<270) then NewHeight:=270;
  if (NewWidth<>650) then NewWidth:=650;
end;

end.


