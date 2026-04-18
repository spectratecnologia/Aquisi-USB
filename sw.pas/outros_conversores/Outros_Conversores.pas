unit Outros_Conversores;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids,structure;

type
  TOutrosConversores = class(TForm)
    BtnConverter: TBitBtn;
    BtnCancelar: TBitBtn;
    FormatoOrigem: TComboBox;
    Label2: TLabel;
    ArqSel1: TStringGrid;
    BtnSelecionar: TBitBtn;
    OpenDialog1: TOpenDialog;
    BtnRemover: TBitBtn;
    Label4: TLabel;
    Tot1: TLabel;
    Label1: TLabel;
    FormatoDestino: TComboBox;
    Label3: TLabel;
    BtnLimpar: TBitBtn;
    Label5: TLabel;
    Caract: TEdit;
    Sobrep: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormatoDestinoChange(Sender: TObject);
    procedure BtnSelecionarClick(Sender: TObject);
    procedure BtnRemoverClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
  private
    InF1:array[1..100] of string;
    TotalArq:integer;

    procedure PrepararListas;
    procedure limparListas(opt1:byte);
    function ChecarArquivoIn(fn1:string):boolean;
  public
    function executar(reg1:ptr_param_calculo):TModalResult;

  end;

var
  OutrosConversores: TOutrosConversores;

implementation

uses Acessar_dados, Remover_Arquivos, Estrutura_Conversores,file_io,
  dialogos_uteis, Executar_Conversao_io;

{$R *.DFM}

procedure TOutrosConversores.FormCreate(Sender: TObject);
const wid1:array[0..2] of integer = (25,250,275);
      arr1:array[0..2] of string = ('Num','Arquivo a Converter','Arquivo a Gerar');
var
  i1:integer;
  s1:string;
begin
  for i1:=1 to 100 do
  begin
    str(i1:3,s1);
    ArqSel1.Cells[0,i1]:=s1;
    InF1[i1]:='';
  end;

  for i1:=0 to 2 do
  begin
    ArqSel1.ColWidths[i1]:=wid1[i1];
    arqSel1.Cells[i1,0]:=arr1[i1];
  end;

  ArqSel1.FixedCols:=2;
  TotalArq:=0;
  Tot1.Caption:='0';

  Top:=10;
  left:=10;

  BtnSelecionar.Enabled:=false;
  Label2.Enabled:=false;
  FormatoOrigem.Enabled:=false;
end;



procedure TOutrosConversores.PrepararListas;
var i1,tot1:integer;
begin
  LimparListas(2);
  FormatoOrigem.Items.Clear;
  if (FormatoDestino.itemindex<3) then tot1:=13 else tot1:=0;
  for i1:=0 to tot1 do FormatoOrigem.Items.Add(ConversaoOrigem1[i1]);

  FormatoOrigem.ItemIndex:=0;

  Label2.Enabled       := (FormatoDestino.ItemIndex >= 0);
  FormatoOrigem.enabled:= (FormatoDestino.ItemIndex >= 0);
  BtnSelecionar.Enabled:= (FormatoDestino.ItemIndex >= 0);

  BtnLimpar.Enabled   := (TotalArq>0);
  BtnRemover.Enabled  := (TotalArq>0);
  BtnConverter.Enabled:= (TotalArq>0);

end;


procedure TOutrosConversores.FormatoDestinoChange(Sender: TObject);
begin
  PrepararListas;
end;

procedure TOutrosConversores.limparListas(opt1: byte);
var ini1,fin1,i1,i2:integer;
    s1:string;
begin
  if opt1=0 then
  begin
    ini1:=ArqSel1.Row;
    fin1:=ini1;
    if not RemoverArquivos.executar(ini1,fin1) then exit;
    if ini1>fin1 then
    begin
      i1:=ini1; ini1:=fin1; fin1:=ini1;
    end;
    for i1:=fin1+1 to 100 do
    begin
      i2:=ini1+i1-fin1-1;
      ArqSel1.Cells[1,i2]:= ArqSel1.Cells[1,i1];
      ArqSel1.Cells[2,i2]:= ArqSel1.Cells[2,i1];

      InF1[i1]:=InF1[i2];
    end;
  end
  else
  begin
    if (opt1=1) then
       if not confirmar_acao('Deseja Limpar a Lista de Arquivos Selecionados?','','') then exit;
    ini1:=1;
    fin1:=0;
    TotalArq:=0;
  end;

  for i1:=fin1+1 to 100 do
  begin
    InF1[i1]:='';
    ArqSel1.Cells[1,i1]:= '';
    ArqSel1.Cells[2,i1]:= '';
  end;

  TotalArq:=TotalArq-fin1+ini1-1;
  str(TotalArq:3,s1);  Tot1.Caption:=s1;
end;

procedure TOutrosConversores.BtnRemoverClick(Sender: TObject);
begin
  LimparListas((Sender as TBitBtn).tag);
end;

procedure TOutrosConversores.FormResize(Sender: TObject);
begin
//  if width<610 then width:=610;
//  if height<430 then height:=430;
  ArqSel1.ColWidths[2]:=width-343;
end;




function TOutrosConversores.ChecarArquivoIn(fn1:string):boolean;
var bool1,com1:boolean;
    versao,i1:integer;
    fl1:file;
    txt1:textfile;
    ch_sep:char;

begin
  bool1:=false;
  fileName:=fn1;

  case FormatoOrigem.ItemIndex of
    0 :begin
         if reset_file(fl1,fn1,true) then
         begin
           bool1:=Ler_Header (true,0,fl1,MainHeader,fn1,versao);
           close_file(fl1);
         end;
       end;
    1 :begin   // rpciii
        if reset_file(fl1,fn1,true) then
         begin
           bool1:=LerHeaderRPCIII(fl1,MainHeader)=0;
           close_file(fl1);
         end;
       end;
    2 :begin  // nastran
       end;
    3,12,13
       :begin  // ASCII,  ASCII INSTROn, ASCII 3
         AssignFile (txt1,fn1);
         Reset(txt1);
         if ioresult=0 then
         begin
           case FormatoOrigem.ItemIndex of
             3 :bool1:=ler_cabecalho_ascii(txt1,MainHeader,ch_sep);
             12:bool1:=ler_cabecalho_ascii_Instron(txt1,MainHeader);
             13:bool1:=ler_cabecalho_ascii_TXT(0,txt1,MainHeader);
           end;
           closeFile(txt1);
           i1:=ioresult;
         end;
       end;
    4 :bool1:=LerHeaderDiadem(fn1,com1,MainHeader); // DIADEM
    5 :bool1:=LerHeaderPadrao(fn1,MainHeader);   // Padrao
    6 :Bool1:=LerHeaderIotech (fn1,MainHeader);  // IOTech
    7 :bool1:=LerHeaderCatMan(fn1,MainHeader);      // CATMAN
    8 :bool1:=LerHeaderKyowa(fn1,MainHeader);  // Kyowa
    9 :bool1:=ler_cabecalho_ASCII_De(fn1,MainHeader);  // ASC VW
    10:bool1:=ler_cabecalho_iotech_ASC(fn1,MainHeader);  // LogBook ASC
    11:bool1:=LerHeaderIotech (fn1,MainHeader);  // LogBook Bin
  end;

  ChecarArquivoIn:=bool1

end;



procedure TOutrosConversores.BtnSelecionarClick(Sender: TObject);
var i1,i2:integer;
    s1,s2,s3:string;
    bool1:boolean;
begin

  i1:=FormatoOrigem.ItemIndex;
  i2:=formatoDestino.ItemIndex;

  if (i1>0) and(i2>2) then
  begin
    if (i1=i2-2) then
    begin
      mensagem_erro(8800,'Formato de Origem igual ao formato de Destino.','Verificar.');
      exit;
    end;
  end;

  OpenDialog1.Title:='Selecionar Arquivos a Converter:  '+ConversaoOrigem[FormatoOrigem.itemindex] +
                     ' --> '+ ConversaoDestino[FormatoDestino.ItemIndex];

  case FormatoOrigem.ItemIndex of
    0:begin
        case formatoDestino.ItemIndex of
          0..7:OpenDialog1.Filter:='Sinal Temporal de Resposta|*.RSP|Sinal Temporal de Controle|*.DRI';
          8,9 :OpenDialog1.Filter:='Arquivo Rainflow|*.RNF';
          10  :OpenDialog1.Filter:='Arquivo Range Pair|*.RNF';
          11  :OpenDialog1.Filter:='Arquivo de Tempo em Nível|*.T_L';
          12  :OpenDialog1.Filter:='Arquivo de Cruzamentos por Nível|*.L_C';
          13  :OpenDialog1.Filter:='Arquivo de Auto Espectro|*.ASD';
        end;
        case formatoDestino.ItemIndex of
          0..7:OpenDialog1.FileName:='*.RSP';
          8,9 :OpenDialog1.FileName:='*.RNF';
          10  :OpenDialog1.FileName:='*.RNF';
          11  :OpenDialog1.FileName:='*.T_L';
          12  :OpenDialog1.FileName:='*.L_C';
          13  :OpenDialog1.FileName:='*.ASD';
        end;
      end;
    1 :OpenDialog1.Filter:='RPCIII - Sinal Temporal de Resposta|*.RSP';
    2 :OpenDialog1.Filter:='Sinal ASCII do NASTRAN|*.NST';
    3 :OpenDialog1.Filter:='Sinal Temporal ASCII  |*.TXT';
    4 :OpenDialog1.Filter:='Sinal Temporal DIADEM |*.R48';
    5 :OpenDialog1.Filter:='Sinal Temporal Padrão |*.*';
    6 :OpenDialog1.Filter:='Sinal Temporal IOTech |*.DSC';
    7 :OpenDialog1.Filter:='Sinal Temporal Catman |*.MEA';
    8 :OpenDialog1.Filter:='Sinal Temporal Kyowa  |*.*';
    9 :OpenDialog1.Filter:='Sinal Temporal ASC VW |*.TXT';
    10:OpenDialog1.Filter:='IOTech LogBook ASC |*.TXT';
    11:OpenDialog1.Filter:='IOTech LogBook BIN |*.DSC';
    12:OpenDialog1.Filter:='Sinal Temporal ASC Instron |*.TXT';
    13:OpenDialog1.Filter:='Sinal Temporal ASC (Padrão 3) |*.TXT';
  end;


  case FormatoOrigem.ItemIndex of          // por preguiça
    0:;
    1 :OpenDialog1.FileName:='*.RSP';
    2 :OpenDialog1.FileName:='*.NST';
    3 :OpenDialog1.FileName:='*.TXT';
    4 :OpenDialog1.FileName:='*.R48';
    5 :OpenDialog1.FileName:='*.*';
    6 :OpenDialog1.FileName:='*.DSC';
    7 :OpenDialog1.FileName:='*.MEA';
    8 :OpenDialog1.FileName:='*.*';
    9 :OpenDialog1.FileName:='*.TXT';
    10:OpenDialog1.FileName:='*.TXT';
    11:OpenDialog1.FileName:='*.DSC';
    12:OpenDialog1.FileName:='*.TXT';
    13:OpenDialog1.FileName:='*.TXT';
  end;


  if OpenDialog1.execute then
  begin
    for i1:=1 to OpenDialog1.Files.Count do
    begin
      if TotalArq<100 then
      begin
        s1:= OpenDialog1.Files.Strings[i1-1];

        if ChecarArquivoIn(s1) then
        begin

          bool1:=true;
          s2:=ChangeFileExt(s1,'');

          s3:=caract.Text; TiraEspacos(s3); if length(s3)=0 then s3:='A';
          if bool1 then s2:=s2+s3; // 'A';
          case FormatoDestino.ItemIndex of
            0..3:s2:=s2+'.RSP';
            4:s2:=s2+'.NST';
            5:s2:=s2+'.TXT';
            6:s2:=s2+'.R48';
            7:s2:=s2+'.TXT';
            8:s2:=s2+'.RNE';
            9:s2:=s2+'.RNE';
            10:s2:=s2+'.RPE';
            11:s2:=s2+'.TLE';
            12:s2:=s2+'.LCE';
            13:s2:=s2+'.ASE';
          end;

          inc(TotalArq);
          InF1[TotalArq]:=s1;
//          OutF1[TotalArq]:=s2;

          if length(s1)>35 then
          begin
            for i2:=1 to 35 do s1[i2]:=s1[length(s1)-35+i2];
            setlength(s1,35);
            s1:='..'+s1;
          end;

          ArqSel1.Cells[1,TotalArq]:= s1;
          ArqSel1.Cells[2,TotalArq]:= s2;

          str(TotalArq:3,s1);  Tot1.Caption:=s1;
        end;
      end;
    end;

    BtnLimpar.Enabled   := (TotalArq>0);
    BtnRemover.Enabled  := (TotalArq>0);
    BtnConverter.Enabled:= (TotalArq>0);
  end;
end;


function TOutrosConversores.executar(reg1:ptr_param_calculo):TModalResult;
var i1:integer;
begin
  executar:=0;
  new(mainHeader);
  PrepararListas;
  
  showModal;
  dispose(MainHeader);

  if (ModalResult=MrOk) and (TotalArq>0) then
  begin
    reg1^.Total_Arquivos:=TotalArq;
    for i1:=1 to TotalArq do
    begin
      reg1^.arquivos_sel[i1]:=InF1[i1];
      reg1^.arquivos_Dest[i1]:=ArqSel1.Cells[2,i1];
    end;

    reg1^.PontosBloco:=0;
    executar:=MrOk;
    reg1^.SobrepoeArq:=Sobrep.Checked;


    case FormatoDestino.ItemIndex of
      0..2:begin // destino RPCMi, AQ32,rRPCPC
             case FormatoOrigem.ItemIndex of
               0:begin
                   if FormatoDestino.ItemIndex=0 then reg1^.tipo_calculo:=8202   // ok
                   else reg1^.tipo_calculo:=8101+FormatoDestino.ItemIndex;       // ok
                 end;
               1:reg1^.tipo_calculo:=8401+FormatoDestino.ItemIndex; // RPCIII ok
               2:reg1^.tipo_calculo:=8104;                          // Converte_Nastran_RPC;
               3:reg1^.tipo_calculo:=8501+FormatoDestino.ItemIndex; // ASCII  ok
               4:;                             // DIADEM
               5:;                             // Padrao
               6:;                             // IOtech
               7:reg1^.tipo_calculo:=8007;     // Converte_Catman;            ok
               8:;                             // Kyowa
               9:reg1^.tipo_calculo:=8006;     // Converte_ASCII_De;          ok
               10:reg1^.tipo_calculo:=8002;    // Converte_LogBookASC;
               11:reg1^.tipo_calculo:=8003;    // Converte_LogBookBin;
               12:reg1^.tipo_calculo:=8601+FormatoDestino.ItemIndex; // ASCII Instron
               13:reg1^.tipo_calculo:=8701+FormatoDestino.ItemIndex; // ASCII Padrão 3 International
             end;
           end;
      3:reg1^.tipo_calculo:=8101;   // RPCIII - origem sempre Spectra         ok
      4:reg1^.tipo_calculo:=8104;   // Nastran                                ok
      5:reg1^.tipo_calculo:=8105;   // ASCII - Sinal Temporal                 ok
      6:;                           // Diadem
      7:;                           // Padrão
      8:reg1^.tipo_calculo:=8106;   // ASCII - Rainflow (Amplitude x Média)   ok
      9:reg1^.tipo_calculo:=8111;   // ASCII - Rainflow (Pico x Vale)         ok
      10:reg1^.tipo_calculo:=8107;  // ASCII - Range - Pair                   ok
      11:reg1^.tipo_calculo:=8108;  // ASCII - Tempo em Nível                 ok
      12:reg1^.tipo_calculo:=8109;  // ASCII - Cruzamentos por nível          ok
      13:reg1^.tipo_calculo:=8110;  // ASCII - Espectro de Potência           ok
    end;
  end;
end;



procedure TOutrosConversores.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  if (NewWidth<615) then NewWidth:=615;
  if (NewHeight<425) then NewHeight:=425;
  Resize:=true;
end;

end.
