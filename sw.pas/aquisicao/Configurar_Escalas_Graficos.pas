unit Configurar_Escalas_Graficos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids,structure;

type
  TConfigurarEscalasGraficos = class(TForm)
    Tabela1: TStringGrid;
    Panel10: TPanel;
    Label20: TLabel;
    Label21: TLabel;
    Panel12: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    Panel13: TPanel;
    Label26: TLabel;
    Label27: TLabel;
    Panel1: TPanel;
    Label1: TLabel;
    Panel2: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Panel3: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure FormResize(Sender: TObject);
    procedure Tabela1KeyPress(Sender: TObject; var Key: Char);
    procedure Tabela1RowMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Tabela1ColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
  private
    cn_ass:byte_arr128;
    procedure PrepararJanela;
    procedure AcertaValoresTabela1;


  public
    procedure executar;
  end;

var
  ConfigurarEscalasGraficos: TConfigurarEscalasGraficos;

implementation

uses  Rack_basicas, Rotinas_Uteis;

{$R *.DFM}

//******************************************************************************
procedure TConfigurarEscalasGraficos.executar;
var sv1:^arr_cnf_chn_ad;

begin
  new(sv1);
  sv1^:=conf_system^.canais_ad;
  PrepararJanela;
  showmodal;

  if ModalResult=MrOk then AcertaValoresTabela1 else conf_system^.canais_ad:=sv1^;
  dispose(sv1);
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.PrepararJanela;
var i1,n1:integer;
    s1:string;
    r1:single;
begin
  Tabela1.RowCount:=0;
  n1:=0;
  fillchar(cn_ass,sizeof(cn_ass),0);

  for i1:=1 to Total_Canais_Detectados do
  begin
    with conf_system^.canais_ad[i1] do
    begin
      if ativo then
      begin
        cn_ass[n1+1]:=i1;
        Tabela1.RowCount:=n1+1;
        str(i1:3,s1);                   Tabela1.Cells[0,n1]:=s1;
                                        Tabela1.Cells[1,n1]:=canal.mnemo;
                                        Tabela1.Cells[2,n1]:=canal.Nome;
                                        Tabela1.Cells[3,n1]:=canal.unid;
        r1:=canal.escala_v10*canal.conv_factor;
        str(r1:10:3,s1);  Tabela1.Cells[4,n1]:=s1;
        str(disp_lim[1]:10:3,s1);       Tabela1.Cells[5,n1]:=s1;
        str(disp_lim[2]:10:3,s1);       Tabela1.Cells[6,n1]:=s1;
        inc(n1);
      end;
    end;
  end;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.FormCreate(Sender: TObject);
const arr_a1:array[0..6] of integer = (29,69,175,69,69,74,74);
var i1:integer;
begin
  top:=10;    left:=10;
  for i1:=0 to 6  do Tabela1.ColWidths[i1]:=arr_a1[i1];
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.FormCanResize(Sender: TObject;
  var NewWidth, NewHeight: Integer; var Resize: Boolean);
begin
  if (NewHeight<150) then
  begin
    NewHeight:=150;
    Resize:=false;
  end
  else Resize:=true;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.FormResize(Sender: TObject);
begin
  Width:=700;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.Tabela1KeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=false;
  if Tabela1.col in [5,6] then
  begin
    if (key in ['0'..'9',',','.','e','E','+','-']) then
    begin
//      if length(tabela1.cells[Tabela1.Col,Tabela1.Row])>12 then bool1:=true
    end
    else
    begin
      if (ord(key)>31) then bool1:=true
      else
      if key=#13 then AcertaValoresTabela1;
    end;
  end;
  if bool1 then
  begin
    key:=#0;
    beep;
  end;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.AcertaValoresTabela1;
var ACol1,ARow1,n1:integer;
    s1:string;
    r1,max1:single;
begin
  ACol1:=Tabela1.col;
  ARow1:=Tabela1.Row+1;
  n1:=cn_ass[ARow1];
  if n1=0 then exit;
  if not conf_system^.canais_AD[n1].ativo then exit;

  s1:=Tabela1.Cells[ACol1,ARow1-1];

  with conf_system^.canais_AD[n1] do
  begin
    max1:= canal.escala_v10*canal.conv_factor;

    if Converte_string_real(s1,r1) then
    begin
      if aCol1=5 then    // maximo
      begin
        if r1>max1 then r1:=max1;
        if r1<=disp_lim[2] then
        begin
          r1:=disp_lim[2]+1;
          beep;
        end;
      end
      else
      begin
        if r1<-max1 then r1:=-max1;
        if r1>=disp_lim[1] then
        begin
          r1:=disp_lim[1]-1;
          beep;
        end;
      end;
      disp_lim[aCol1-4]:=r1;
    end
    else r1:=disp_lim[aCol1-4];

    str(r1:10:3,s1);
    Tabela1.Cells[ACol1,ARow1-1]:=s1;
  end;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.Tabela1RowMoved(Sender: TObject; FromIndex, ToIndex: Integer);
begin
  AcertaValoresTabela1;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.Tabela1SelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  AcertaValoresTabela1;
end;

//******************************************************************************
procedure TConfigurarEscalasGraficos.Tabela1ColumnMoved(Sender: TObject; FromIndex, ToIndex: Integer);
begin
  AcertaValoresTabela1;
end;

end.
