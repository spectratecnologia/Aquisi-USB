unit Definir_espectro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids,Structure, ExtCtrls;

type
  TDefinirEspectro = class(TForm)
    TabelaPontos: TStringGrid;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    NCanal: TLabel;
    TabelaPSD: TStringGrid;
    BtnAtualizar: TBitBtn;
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    Label1: TLabel;
    TCanais: TLabel;
    Panel19: TPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Bevel2: TBevel;
    Panel1: TPanel;
    Label2: TLabel;
    Panel2: TPanel;
    Label4: TLabel;
    Label6: TLabel;
    Panel4: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Bevel1: TBevel;
    procedure FormCreate(Sender: TObject);
    procedure TabelaPSDExit(Sender: TObject);
    procedure TabelaPSDKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaPSDSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure TabelaPontosSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure TabelaPontosExit(Sender: TObject);
    procedure TabelaPontosKeyPress(Sender: TObject; var Key: Char);
    procedure BtnOkClick(Sender: TObject);
    procedure BtnAtualizarClick(Sender: TObject);
    procedure TabelaPontosDblClick(Sender: TObject);

  private
    Canal1:integer;
    reg1:Ptr_ParametrosGeracao;

    procedure Preparar_Janela;
    procedure Preparar_Tabela_PSD;

    procedure AcertaValoresTabelaPontos;
    procedure AcertaValoresTabelaPSD;

  public
    function executar(param:Ptr_ParametrosGeracao):boolean;
  end;

var
  DefinirEspectro: TDefinirEspectro;

implementation

uses Rotinas_Uteis, dialogos_uteis;

{$R *.DFM}

//******************************************************************************
//
procedure TDefinirEspectro.FormCreate(Sender: TObject);
const
  arra2:array[0..5] of integer = (33,65,63,40,83,43);
  arrb1:array[0..2] of string[15] = ('Ponto','Frequência (Hz)','Amplitude (PSD)');
  arrb2:array[0..2] of integer = (35,85,85);

var i1:integer;
    s1:string;
begin
  Top:=90;
  left:=150;

//  for i1:=0 to 5 do TabelaPontos.ColWidths[i1]:=arra2[i1];

  for i1:=0 to 2 do
  begin
    TabelaPSD.ColWidths[i1]:=arrb2[i1];
    TabelaPSD.Cells[i1,0]:=arrb1[i1];
  end;
  for i1:=1 to 30 do
  begin
    str(i1:2,s1);
    if i1<17 then TabelaPontos.Cells[0,i1-1]:='   '+s1;
    TabelaPSD.Cells[0,i1]:='   '+s1;
  end;
end;

//******************************************************************************
//
procedure TDefinirEspectro.Preparar_Tabela_PSD;
var s1,s2:string;
    i1:integer;
begin
  if (Canal1<1) or (canal1>16) then exit;

  str(Canal1:2,s1);   NCanal.Caption:=s1;
  with reg1^.pgeracao[canal1] do
  begin
    for i1:=1 to 30 do
    begin
      if i1<=np_canal then
      begin
        ConvRS(12,6,PSD0[1,i1],s1);
        ConvRS(12,6,PSD0[2,i1],s2);
      end
      else
      begin
        s1:='-----------------------';
        s2:='-----------------------';
      end;
      TabelaPSD.Cells[1,i1]:=s1;
      TabelaPSD.Cells[2,i1]:=s2;
    end;
  end;
  TabelaPSD.row:=1;
  TabelaPSD.col:=1;
end;

//******************************************************************************
//
procedure TDefinirEspectro.Preparar_Janela;
var i1,i2:integer;
    s1:string;
begin

  if reg1^.tpGeracao=0 then
  begin
    Caption:= 'Definir Valores para Cálculo com 1/Fn';
    Width:=405;
    Label4.Caption:='Valor';
    Label6.Caption:='de n';
  end
  else
  begin
    Caption:= 'Definicao do Espectro para Geracao Aleatória';
    Width:= 670;
    Height:=285;
    Label4.Caption:='Pontos';
    Label6.Caption:='do PSD';
  end;

  GroupBox1.Enabled:= (reg1^.tpGeracao=1);
  BtnAtualizar.Enabled:= (reg1^.tpGeracao=1);

  Canal1:=0;  // para que quando acontece o evento OnSelectCell o programa caia fora

  TabelaPontos.col:=4;
  TabelaPontos.row:=0;
  Canal1:=1;

  for i1:=1 to MAX_CANAIS_DA_RPC do
  begin
    if i1<=reg1^.nchn then
    begin
      TabelaPontos.Cells[1,i1-1]:=' '+reg1^.pGeracao[i1].mnemo;
      str(reg1^.pGeracao[i1].escala_v10:10:3,s1);  TabelaPontos.Cells[2,i1-1]:=' '+s1;
      TabelaPontos.Cells[3,i1-1]:=' '+SimouNao[reg1^.pGeracao[i1].Usa_3sig];

      ConvRS(10,3,reg1^.pGeracao[i1].sigma3,s1);  TabelaPontos.Cells[4,i1-1]:=s1;

      if reg1^.tpGeracao=0 then str(reg1^.pGeracao[i1].n_exp:6:3,s1)
      else str(reg1^.pGeracao[i1].np_canal:2,s1);

      TabelaPontos.Cells[5,i1-1]:=s1;
    end
    else
    begin
      for i2:=1 to 5 do
        TabelaPontos.Cells[i2,i1-1]:='---------------------------';
    end;
  end;

  str(reg1^.nchn:2,s1); TCanais.Caption:=s1;
  Preparar_Tabela_PSD;
end;

//******************************************************************************
//
function TDefinirEspectro.executar(param:Ptr_ParametrosGeracao):boolean;
begin
  new(reg1);
  reg1^:=param^;
  Preparar_Janela;

  ShowModal;

  executar:= ( modalResult=MrOk);
  if ModalResult=MrOk then param^:=reg1^;
  dispose(reg1);
end;

//******************************************************************************
//******************************************************************************
//
procedure TDefinirEspectro.AcertaValoresTabelaPontos;
var s1,s2:string;
    i1:integer;
    r1:single;
begin
  with TabelaPontos do
  begin
    if (col<3) or (row>=reg1^.nchn) or (Canal1=0) then exit;

    s1:=Cells[Col,Row];

    case col of
      4:if Converte_string_real(s1,r1) then
        begin
          r1:=abs(r1);
          if r1>reg1^.pgeracao[Row+1].escala_v10 then r1:=reg1^.pgeracao[Row+1].escala_v10;
          ConvRS(10,3,r1,s1);
          Cells[Col,Row]:=s1;
          reg1^.pgeracao[Row+1].sigma3:=r1;
        end;
      5:begin
          if (reg1^.tpGeracao=0) then
          begin
            if Converte_string_real(s1,r1) then
            begin
              r1:=abs(r1);
              if r1>5 then r1:=5;
              reg1^.pgeracao[Row+1].n_exp:=r1;
              str(r1:6:3,s1);             Cells[Col,Row]:=s1;
            end;
          end
          else
          begin
            if Converte_string_inteiro(s1,i1) then
            begin
              if i1<2 then i1:=2;
              if i1>32 then i1:=32;
              if i1<>reg1^.pgeracao[Row+1].np_canal then
              begin
                reg1^.pgeracao[Row+1].np_canal:=i1;
                Preparar_Tabela_PSD;
              end;
              str(i1:2,s1);  Cells[Col,Row]:=s1;
            end;
          end;
        end;  
    end;
  end;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPontosExit(Sender: TObject);
begin
  AcertaValoresTabelaPontos;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPontosKeyPress(Sender: TObject;var Key: Char);
var bool1:boolean;
begin
  with TabelaPontos do
  begin
    if Col<3 then exit;
    bool1:=true;
    case col of
      3:if (key=CR_KEY) or ((col=3)and(key=' ')) then TabelaPontosDblClick(Sender);
      4:if (key=CR_KEY) then AcertaValoresTabelaPontos
        else
        begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(cells[col,row])>10 then key:=#0 else bool1:=false;
          end
          else
            if (ord(key)>31) then key:=#0 else bool1:=false;
        end;
      5:if (key=CR_KEY) then AcertaValoresTabelaPontos
        else
        begin
          if (reg1^.tpGeracao=0) then
          begin
            if (key in ['0'..'9',',','.']) then
            begin
              if length(cells[col,row])>6 then key:=#0 else bool1:=false;
            end
            else
              if (ord(key)>31) then key:=#0 else bool1:=false;
          end
          else
          begin
            if (key in ['0'..'9']) then
            begin
              if length(cells[col,row])>2 then key:=#0 else bool1:=false;
            end
            else
              if (ord(key)>31) then key:=#0 else bool1:=false;
          end;
        end;
    end;
    if bool1 and (col<>3) then beep;
  end;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPontosSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  if Canal1=0 then exit;
  
  if (ARow>reg1^.nchn) or (ACol<4) or ((ACol=4) and (not reg1^.pgeracao[ARow+1].usa_3sig))
  then TabelaPontos.Options:=TabelaPontos.Options-[goediting]
  else TabelaPontos.Options:=TabelaPontos.Options+[goediting];

  AcertaValoresTabelaPontos;

  if ARow<>TabelaPontos.Row then
  begin
    if (ARow<reg1^.nchn) then
    begin
      tabelaPSD.row:=1; 
      canal1:=ARow+1;
      Preparar_Tabela_PSD;
    end;
  end;
end;



//******************************************************************************
//******************************************************************************
//
procedure TDefinirEspectro.AcertaValoresTabelaPSD;
var r1:single;
    s1:string;
    bool1:boolean;
    i1,i2:integer;
begin
  if (reg1^.tpGeracao=0) then exit;     // geracao tipo 1/n
  with TabelaPSD do
  begin
    if (row<1) or (col<1) or (canal1<1) or (Canal1>16) then exit;
    if (row>reg1^.pgeracao[canal1].np_canal) then exit;

    s1:=Cells[Col,Row];

    if Converte_string_real(s1,r1) then
    begin
      bool1:=false;
      if r1<0 then r1:=0
      else if r1> (reg1^.freq_amost/2) then
      begin
        bool1:=true;
        r1:=reg1^.freq_amost/2;
      end;

      if ((row>1) and (col=1)) then
      begin
        if r1<=reg1^.pgeracao[canal1].PSD0[1,row-1] then
        begin
          r1:=reg1^.pgeracao[canal1].PSD0[1,row];
          mensagem_erro(5100,'A freqüência deve ser crescente.','Favor Verificar.');
        end;
      end;
      i1:=row;
      i2:=col;
      reg1^.pgeracao[canal1].PSD0[col,row]:=r1;
      ConvRS(12,6,r1,s1);                            Cells[Col,Row]:=s1;

      if bool1 then beep;
    end;
  end;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPSDKeyPress(Sender: TObject;var Key: Char);
var bool1:boolean;
begin
  if key=CR_KEY then AcertaValoresTabelaPSD
  else
  begin
    bool1:=true;

    if (key in ['0'..'9',',','.','e','E','+','-']) then
    begin
      with TabelaPSD do
      begin
        if length(cells[col,row])>12 then key:=#0
        else bool1:=false;
      end;
    end
    else
      if (ord(key)>31) then key:=#0
      else bool1:=false;

    if bool1 then beep;
  end;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPSDExit(Sender: TObject);
begin
  AcertaValoresTabelaPSD;
end;

//******************************************************************************
//
procedure TDefinirEspectro.TabelaPSDSelectCell(Sender: TObject; ACol,ARow: Integer; var CanSelect: Boolean);
begin
  if ARow>reg1^.pgeracao[Canal1].np_canal then TabelaPSD.Options:=TabelaPSD.Options-[goediting]
  else TabelaPSD.Options:=TabelaPSD.Options+[goediting];

  AcertaValoresTabelaPSD;
end;


//******************************************************************************
procedure TDefinirEspectro.BtnOkClick(Sender: TObject);
var i1,i2,tot1,err1:integer;
    s1:string;

begin

  AcertaValoresTabelaPontos;
  AcertaValoresTabelaPSD;

  // fazer a consistencia dos pontos dos canais se não for 1/fn

  if (reg1^.tpGeracao>0) then
  begin
    err1:=0;
    for i1:=1 to reg1^.nchn do
    begin
      with reg1^.pgeracao[i1] do
      begin
        if np_canal<2 then err1:=100+i1
        else
        begin
          tot1:=0;
          for i2:=1 to np_canal do
          begin
            if (i2<np_canal) then
              if PSD0[1,i2]>=PSD0[1,i2+1] then err1:=200+i1;
            if err1=0 then
              if (i2>1) and (PSD0[1,i2]<1e-9) then err1:=300+i1;

            if err1>0 then break;
          end;
        end;
      end;
      if err1<>0 then break;
    end;

    if err1>0 then
    begin
      i1:=err1 div 100;
      i2:=err1 mod 100;
      str(i2:2,s1);
      case i1 of
        1:s1:='Pontos do PSD do Canal '+s1+' Menor que 2.';
        2:s1:='Valores da Freqüência do Canal '+s1+' devem ser Crescentes.';
        3:s1:='Valores da Freqüência do Canal '+s1+' não foi definido.';
      end;

      mensagem_erro(6000+err1,s1,'Favor Verificar Parametros do Canal');

      Canal1:=i2;
      TabelaPontos.row:=i2-1;
      Preparar_Tabela_PSD;
      exit;
    end;
  end;
  ModalResult:=MrOk;
end;

procedure TDefinirEspectro.BtnAtualizarClick(Sender: TObject);
var s1:string;
    i1:integer;
begin
  str(Canal1:2,s1);
  if not confirmar_acao('Deseja Atualizar Todos os Canais com','','os Valores do PSD do Canal '+s1) then exit;

  for i1:=1 to reg1^.nchn do
  begin

    reg1^.pgeracao[i1].np_canal:= reg1^.pgeracao[canal1].np_canal;
    reg1^.pgeracao[i1].Usa_3Sig:= reg1^.pgeracao[canal1].Usa_3Sig;
    reg1^.pgeracao[i1].Sigma3  := reg1^.pgeracao[canal1].Sigma3;
    reg1^.pgeracao[i1].PSD0    := reg1^.pgeracao[canal1].PSD0;

  end;
end;

//******************************************************************************
procedure TDefinirEspectro.TabelaPontosDblClick(Sender: TObject);
begin
  if (TabelaPontos.col=3) and (TabelaPontos.row<reg1^.nchn) then
  begin
    reg1^.pgeracao[Canal1].Usa_3Sig:= not reg1^.pgeracao[canal1].Usa_3Sig;
    TabelaPontos.Cells[3,Canal1-1]:=' '+SimouNao[reg1^.pGeracao[Canal1].Usa_3sig];
  end;
end;

end.


