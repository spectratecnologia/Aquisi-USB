unit Preparar_Combinar_Escalar;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, CWUIControlsLib_TLB, StdCtrls, Buttons, Grids, ExtCtrls,structure;

type
  TCombinarEscalarSinais = class(TForm)
    TpCalculo: TRadioGroup;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    LabelArqEstat: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    NomeArquivo1: TEdit;
    NomeArquivoSaida: TEdit;
    Memo1: TMemo;
    Label6: TLabel;
    NomeArquivo2: TEdit;
    Tabela1: TStringGrid;
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    BtnGlobal: TCWButton;
    NCanais: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    OpenDialog1: TOpenDialog;
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Tabela1Moved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure BtnOkClick(Sender: TObject);
    procedure SelArquivoA(Sender: TObject);
    procedure SelArquivoB(Sender: TObject);
    procedure TpCalculoClick(Sender: TObject);
    procedure NomeArquivoSaidaChange(Sender: TObject);
  private
    ParametrosCalculo:ptr_param_calculo;
    TotSel1,
    AtuCol1,AtuRow1:integer;

    h1,h2:ptr_file_head;
    file1_ok,file2_ok:boolean;

    procedure AcertaValoresTabela;

    procedure checarArquivoA;
    procedure checarArquivoB;

  public
    function DefinirParametros(reg1:ptr_param_calculo):TModalResult;
  end;

var
  CombinarEscalarSinais: TCombinarEscalarSinais;

implementation

uses file_io, Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}


procedure TCombinarEscalarSinais.ChecarArquivoB;
var fl2:file;
    tp2,err1:integer;
    cont2:boolean;
    s1:string;
begin
  with ParametrosCalculo^ do
  begin
    cont2:=true;
    if infile1=infile2 then
    begin
      cont2:=false;
      mensagem_erro(1210,'Arquivos devem ser diferentes.','');
    end;

    if cont2 then
    begin
      cont2:=reset_file(fl2,infile2,true);
      if cont2 then
        begin
        cont2:=ler_header(true,8,fl2,h2,infile2,tp2);
        close_file(fl2);
      end;
    end;
    if cont2 then
    begin
      err1:=0;
      if (h1^.nc<>h2^.nc) then err1:=1
      else if (h1^.dt<>h2^.dt) then err1:=2
      else if (h1^.np<>h2^.np) then err1:=3;

      if err1>0 then
      begin
        case err1 of
          1:s1:='Arquivos com Total de Canais Diferentes.';
          2:s1:='Arquivos com Taxas de amostragem diferentes';
          3:s1:='Arquivos com Duracao Total Incompativel.';
        end;
        mensagem_erro(1200,s1,'');
        cont2:=false;
      end;
    end;
    if not cont2 then
    begin
      infile2:='';
      if TpCalculo.ItemIndex>1 then TpCalculo.ItemIndex:=0;
    end;
    NomeArquivo2.Text:=infile2;
  end;
  file2_ok:=cont2;
end;



procedure TCombinarEscalarSinais.checarArquivoA;
var fl1:file;
    tp1:integer;
    cont1:boolean;
    s1:string;
    i1,i2,tot1:integer;

begin

  with ParametrosCalculo^ do
  begin
    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
    end;

    if cont1 then
    begin
      for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

      tot_sel1:=h1^.nc;
      str(h1^.nc:3,s1); TiraEspacos(s1);
      Ncanais.Caption:=s1;
      Tabela1.RowCount:=h1^.nc+1;
      if h1^.nc>10 then
      begin
        tot1:=10;
        Tabela1.Width:=521;
        Tabela1.ScrollBars:=ssVertical;
      end
      else
      begin
        tot1:=h1^.nc;
        Tabela1.Width:=504;
        Tabela1.ScrollBars:=ssnone;
      end;

      Tabela1.Height:=round((tot1+1)*16)+1;

      for i2:=1 to h1^.nc do
      begin
        str(i2:3,s1);                                Tabela1.Cells[0,i2]:=s1;
        Tabela1.Cells[1,i2]:=h1^.desc_Can[i2].Nome;//mnemo;
        str(ParametrosCalculo.valR[i2]:10:5,s1);     Tabela1.Cells[2,i2]:=s1;
        str(ParametrosCalculo.valS[i2]:10:5,s1);     Tabela1.Cells[3,i2]:=s1;
        str(ParametrosCalculo.valK[i2]:10:5,s1);     Tabela1.Cells[4,i2]:=s1;
      end;

      if TpCalculo.ItemIndex>1 then ChecarArquivoB;

      Outfile:=ChangeFileExt(infile1,'')+'1.RSP';
    end
    else
    begin
      infile1:='';
      infile2:='';
      OutFile:='';
    end;
    NomeArquivo1.Text:=infile1;
    NomeArquivoSaida.Text:=Outfile;
    NomeArquivo2.Text:=infile2;

    file1_ok:=cont1;
  end;

  AtuCol1:=2;
  AtuRow1:=1;
  Tabela1.row:=1;
  Tabela1.col:=2;

end;


(*
procedure TCombinarEscalarSinais.PrepararTabela;
var fl1,fl2:file;
    h1,h2:ptr_file_head;
    tp1,tp2:integer;
    cont1,cont2:boolean;
    err1:byte;
    s1:string;
    i1,i2,tot1:integer;

begin
  new(h1);
  new(h2);

  Tabela1.RowCount:=2;
  Tabela1.ColCount:=5;
  Tabela1.cells[0,0]:='Canal';
  Tabela1.Cells[1,0]:='Descrição';
  Tabela1.cells[2,0]:='Const  r';
  Tabela1.Cells[3,0]:='Const  s';
  Tabela1.Cells[4,0]:='Const  t';

{  for i1:=1 to 4 do
    for i2:=1 to 128 do
      Tabela1.Cells[i1,i2]:='';}

  with ParametrosCalculo^ do
  begin
    cont1:=reset_file(fl1,infile1,true);
    if cont1 then
    begin
      cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
      close_file(fl1);
    end;

    if cont1 then
    begin
      for i2:=1 to 5 do memo1.Lines[i2-1]:=h1^.descricao[i2];

      tot_sel1:=h1^.nc;
      str(h1^.nc:3,s1); TiraEspacos(s1);
      Ncanais.Caption:=s1;
      Tabela1.RowCount:=h1^.nc+1;
      if h1^.nc>10 then
      begin
        tot1:=10;
        Tabela1.Width:=521;
        Tabela1.ScrollBars:=ssVertical;
      end
      else
      begin
        tot1:=h1^.nc;
        Tabela1.Width:=504;
        Tabela1.ScrollBars:=ssnone;
      end;

      Tabela1.Height:=round((tot1+1)*16)+1;

      for i2:=1 to h1^.nc do
      begin
        str(i2:3,s1);                                Tabela1.Cells[0,i2]:=s1;
        Tabela1.Cells[1,i2]:=h1^.desc_Can[i2].Nome;//mnemo;
        str(ParametrosCalculo.valR[i2]:10:3,s1);     Tabela1.Cells[2,i2]:=s1;
        str(ParametrosCalculo.valS[i2]:10:3,s1);     Tabela1.Cells[3,i2]:=s1;
        str(ParametrosCalculo.valT[i2]:10:3,s1);     Tabela1.Cells[4,i2]:=s1;
      end;

      if TpCalculo.ItemIndex>1 then // cont2:=ChecarArquivoB;


      begin
        cont2:=reset_file(fl2,infile2,true);
        if cont2 then
        begin
          cont2:=ler_header(true,8,fl2,h2,infile2,tp2);
          close_file(fl2);
        end;
      end
      else cont2:=false;

      if cont2 then
      begin
        err1:=0;
        if (h1^.nc<>h2^.nc) then err1:=1
        else if (h1^.dt<>h2^.dt) then err1:=2
        else if (h1^.np<>h2^.np) then err1:=3;

        if err1>0 then
        begin
          case err1 of
            1:s1:='Arquivos com Total de Canais Diferentes.';
            2:s1:='Arquivos com Taxas de amostragem diferentes';
            3:s1:='Arquivos com Duracao Total Incompativel.';
          end;
          infile2:='';
          TpCalculo.ItemIndex:=0;
        end;
      end
      else infile2:='';
      NomeArquivo2.Text:=infile2;

      s1:='';
      for i1:=1 to length(infile1) do
        if infile1[i1]='.' then break else s1:=s1+infile1[i1];
      OutFile:=s1+'1.RSP';

    end
    else infile1:='';
    NomeArquivo1.Text:=infile1;
    NomeArquivoSaida.Text:=Outfile;
  end;

  dispose(h1);
  dispose(h2);

  AtuCol1:=2;
  AtuRow1:=1;
  Tabela1.row:=1;
  Tabela1.col:=2;

end;
*)


function TCombinarEscalarSinais.DefinirParametros(reg1:ptr_param_calculo):TModalResult;
begin
  AtuCol1:=2;
  AtuRow1:=1;

  Tabela1.row:=1;
  Tabela1.col:=2;

  Tabela1.RowCount:=2;
  Tabela1.ColCount:=5;

  Tabela1.cells[0,0]:='Canal';
  Tabela1.Cells[1,0]:='Descrição';
  Tabela1.cells[2,0]:='Const  s';
  Tabela1.Cells[3,0]:='Const  t';
  Tabela1.Cells[4,0]:='Const  k';


  new(ParametrosCalculo);
  new(h1);
  new(h2);

  ParametrosCalculo^:=reg1^;
  TpCalculo.ItemIndex:=0;

  NomeArquivo1.Text:='';
  NomeArquivo2.Text:='';

  file1_ok:=false;
  file2_ok:=false;

  ChecarArquivoA;

  showmodal;

  if ModalResult=MrOk then
  begin
    AcertaValoresTabela;
    reg1^:=ParametrosCalculo^;
    reg1^.OptComb:=TpCalculo.ItemIndex;
  end;

  DefinirParametros:= ModalResult;

  dispose(ParametrosCalculo);
  dispose(h1);
  dispose(h2);
end;

procedure TCombinarEscalarSinais.Tabela1KeyPress(Sender: TObject;
  var Key: Char);
var bool1:boolean;
begin
  with ParametrosCalculo^ do
  begin
    if key=#13 then
    begin
      AcertaValoresTabela;
    end
    else
    begin
      bool1:=true;
      if (key in ['0'..'9',',','.','e','E','+','-']) then
      begin
        if length(Tabela1.cells[AtuCol1,atuRow1])>14 then key:=#0
        else bool1:=false;
      end
      else
      begin
        if (ord(key)>31) then key:=#0
        else bool1:=false;
      end;
      if bool1 then beep;
    end;
  end;
end;

procedure TCombinarEscalarSinais.AcertaValoresTabela;
var s1:string;
    i1,ini1,tot1:integer;
    r1:single;

begin
  s1:= Tabela1.Cells[AtuCol1,AtuRow1];
  with ParametrosCalculo^ do
  begin
    if Converte_string_real(s1,r1) then
    begin
      if BtnGlobal.Value then
      begin
        ini1:=1;
        tot1:= h1^.nc; // totSel1;
      end
      else
      begin
        ini1   := AtuRow1;
        Tot1 := AtuRow1;
      end;

      for i1:= ini1 to tot1 do
      begin
        case AtuCol1 of
          2:ValR[i1]:=r1;
          3:ValS[i1]:=r1;
          4:ValK[i1]:=r1;
        end;
        str(r1:10:5,s1);     Tabela1.Cells[AtuCol1,i1]:=s1;
      end;
    end;
  end;
end;


procedure TCombinarEscalarSinais.Tabela1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  if (AtuCol1<>Acol) or (AtuRow1<>Arow) then acertavaloresTabela;

  AtuCol1:=Acol;
  AtuRow1:=ARow;

end;

procedure TCombinarEscalarSinais.Tabela1Moved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  acertavaloresTabela;
end;

procedure TCombinarEscalarSinais.BtnOkClick(Sender: TObject);
var
    err1:integer;
    s1:string;
    
begin

  with ParametrosCalculo^ do
  begin
    err1:=0;

    if (infile1='') then err1:=1
    else if (infile1=infile2) and (TpCalculo.itemindex>1) then err1:=2
    else if (infile1=outfile) then err1:=3
    else if (infile2=outfile) then err1:=4
    else if (not file1_ok) then err1:=5
    else if (TpCalculo.ItemIndex>1) and (not file2_ok) then err1:=6;

    if err1>0 then
    begin
      case err1 of
        1:s1:='Definir o nome do arquivo 1.';
        2:s1:='Arquivos devem ser diferentes. ';
        3,4:s1:='Arquivo a gerar deve ser diferente do arquivo Origem';
        5:s1:='Arquivo de Origem A Indefinido.';
        6:s1:='Arquivo de Origem B Indefinido.';
      end;
      mensagem_erro(1300,s1,'');
    end
    else
    begin
      ModalResult:=MrOk;
(*
        cont1:=reset_file(fl1,infile1,true);
        if cont1 then
        begin
          cont1:=ler_header(true,8,fl1,h1,infile1,tp1);
          close_file(fl1);
        end;

        if cont1 then
        begin
          if TpCalculo.ItemIndex>1 then
          begin
            cont2:=reset_file(fl2,infile2,true);
            if cont2 then
            begin
              cont2:=ler_header(true,8,fl2,h2,infile2,tp2);
              close_file(fl2);
            end;
          end
          else
          begin
            cont2:=false;
            ModalResult:=MrOk;
          end;

          if cont2 then
          begin
            err1:=0;
            if (h1^.nc<>h2^.nc) then err1:=1
            else if (h1^.dt<>h2^.dt) then err1:=2
            else if (h1^.np<>h2^.np) then err1:=3;

            if err1>0 then
            begin
              case err1 of
                1:s1:='Arquivos com Total de Canais Diferentes.';
                2:s1:='Arquivos com Taxas de amostragem diferentes';
                3:s1:='Arquivos com Duracao Total Incompativel.';
              end;
              infile2:='';
              TpCalculo.ItemIndex:=0;
            end
            else ModalResult:=MrOk;
          end
          else infile2:='';
          NomeArquivo2.Text:=infile2;
        end
        else infile1:='';
        NomeArquivo1.Text:=infile1;
      end;              *)
    end;  
  end;
end;

procedure TCombinarEscalarSinais.SelArquivoA(Sender: TObject);
begin
  OpenDialog1.Title:='Selecionar Arquivo Temporal "A"';
  Opendialog1.FilterIndex:=1;
  if OpenDialog1.Execute then
  begin
    ParametrosCalculo^.infile1:=OpenDialog1.FileName;
    ChecarArquivoA;
  end;

end;

procedure TCombinarEscalarSinais.SelArquivoB(Sender: TObject);
begin
  OpenDialog1.Title:='Selecionar Arquivo Temporal "B"';
  Opendialog1.FilterIndex:=1;
  if OpenDialog1.Execute then
  begin
    ParametrosCalculo^.infile2:=OpenDialog1.FileName;
    ChecarARquivoB;
  end;

  if (not file2_ok) and (TpCalculo.ItemIndex>1) then TpCalculo.ItemIndex:=0;

end;

procedure TCombinarEscalarSinais.TpCalculoClick(Sender: TObject);
begin
  if (TpCalculo.ItemIndex>1) and (not file2_ok) then
  begin
    SelArquivoB(Sender);
  end;
end;

procedure TCombinarEscalarSinais.NomeArquivoSaidaChange(Sender: TObject);
begin
  ParametrosCalculo^.outfile:=NomeArquivoSaida.Text;
end;

end.
