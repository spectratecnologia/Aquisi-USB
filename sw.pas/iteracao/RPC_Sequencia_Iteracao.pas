unit RPC_Sequencia_Iteracao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, StdCtrls, Buttons, ExtCtrls, RealEdit, Grids,Structure, FileCtrl;

type
  TSequenciaIteracao = class(TForm)
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    NomeEXP: TEdit;
    BtnEXP: TSpeedButton;
    NomeDES: TEdit;
    BtnDES: TSpeedButton;
    OpenDialog1: TOpenDialog;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label3: TLabel;
    SpeedButton1: TSpeedButton;
    NomeRSP: TEdit;
    GroupBox2: TGroupBox;
    Label11: TLabel;
    BtnFIL: TSpeedButton;
    HabilitaFiltro: TCheckBox;
    NomeFIL: TEdit;
    NomeDRI: TEdit;
    RecalcularFRF: TCheckBox;
    MaxItera: TSEdit;
    IniItera: TSEdit;
    TabelaPeso: TStringGrid;
    StaticText7: TStaticText;
    StaticText2: TStaticText;
    StaticText1: TStaticText;
    Label9: TLabel;
    DirListBox: TDirectoryListBox;
    DriveComboBox1: TDriveComboBox;
    PausaLoop: TCheckBox;
    StaticText3: TStaticText;
    PontoIteracao: TRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure NomeDlbClick(Sender: TObject);
    procedure BtnFileClick(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure TabelaPesoKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaPesoSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure DriveComboBox1Change(Sender: TObject);
    procedure IniIteraValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private

    FNames:reg_fileNames; // 1 - Last RSP; 2 - Last DRi; 3-Last FRF; 4-Last EXP; 5-Last DES ;  6:-Last FIL ;  10 -dur file
    TmpPeso:word_arr16;    // peso dos canais temporário
    TmpRMS :array[1..16] of single;  // Limite do RMS do Erro para aceite

    procedure Selecionar_Arquivo(opt1:integer);
    Procedure Preparar_Janela(first:boolean);

    Procedure Acerta_Valores;

  public
    function executar(first:boolean):boolean;
  end;

var
  SequenciaIteracao: TSequenciaIteracao;

implementation

uses Rotinas_Uteis, file_io, dialogos_uteis;

{$R *.DFM}

{ TSequenciaIteracao }

//**************************************************************************************************
procedure TSequenciaIteracao.Preparar_Janela(first:boolean);
var i1:integer;
    s1:string;
begin
  fNames:=LastFileName;
  s1:=FNames[4];    Limitar_Descricao(50,s1);    NomeExp.Text:=s1;
  s1:=FNames[5];    Limitar_Descricao(50,s1);    NomeDes.Text:=s1;
  s1:=FNames[6];    Limitar_Descricao(50,s1);    NomeFil.Text:=s1;
  s1:=FNames[2];    Limitar_Descricao(50,s1);    NomeDRI.Text:=s1;
  s1:=FNames[1];    Limitar_Descricao(50,s1);    NomeRSP.Text:=s1;
  with conf_system^ do
  begin
    if first then
    begin

//      FNames[1]:='';  // limpo o arquivo de RSP
//      Filtrar_RSP:=false;
//      Recalc_FRF:=false;
//      Itera_Atu:=0;
//      Itera_Max:=9;
//      RMS_Min:=0;
    end;


    MaxItera.Value:=itera_max;
    IniItera.Value:=itera_Atu;
    HabilitaFiltro.Checked:=Filtrar_RSP;
    RecalcularFRF.Checked:=Recalc_FRF;
    PausaLoop.Checked := Pausa_loop;
    PontoIteracao.ItemIndex:=Inicio_Itera;


    for i1:=1 to 8 do
    begin
      str(i1:1,s1);   TabelaPeso.Cells[0,i1-1]:=s1+'   ';
      with conf_system^.canais_DA[i1] do
      begin
        TmpPeso[i1]:=PesoR;
        if ativo then
        begin
          TabelaPeso.Cells[1,i1-1]:=mnemo+' ['+unid+']';
          if (PesoR>999) or (PesoR<0) then PesoR:=0;
          TmpPeso[i1]:=PesoR;
          TmpRMS[i1]:=LimRMS;
          str(PesoR:3,s1);     TabelaPeso.Cells[2,i1-1]:=s1;
          str(LimRMS:7:3,s1);  TabelaPeso.Cells[3,i1-1]:=s1;

        end
        else
        begin
          TabelaPeso.Cells[1,i1-1]:='------------------------------------------------------------';
          TabelaPeso.Cells[2,i1-1]:='-------------';
          TabelaPeso.Cells[3,i1-1]:='-------------';
        end;
      end;
    end;
  end;
end;

//**************************************************************************************************
function TSequenciaIteracao.executar(first:boolean): boolean;
begin
  Preparar_Janela(first);
  ShowModal;
  executar:= (ModalResult=MrOk);
end;

//**************************************************************************************************
procedure TSequenciaIteracao.FormCreate(Sender: TObject);
begin
  Left:=300;
end;

procedure TSequenciaIteracao.IniIteraValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin

end;

//**************************************************************************************************
procedure TSequenciaIteracao.Selecionar_Arquivo(opt1:integer);
const arr1:array[2..6] of string[3] = ('DRI','','EXP','DES','FIL');
      arr2:array[2..6] of integer   = (20,0,5,20,10);
var s1,s2:string;
    fl1:file;
    h1:ptr_file_head;
    i1:integer;
    bool1:boolean;
begin
  OpenDialog1.DefaultExt:=arr1[opt1];
  OpenDialog1.FileName:='*.'+arr1[opt1];
  case opt1 of
    4:OpenDialog1.Filter:='Função de Transferência Invertida e Preparada|*.EXP';
    5:OpenDialog1.Filter:='Arquivo do Sinal Temporal Desejado|*.DES';
    6:OpenDialog1.Filter:='Arquivo de Filtro Digital|*.FIL';
    2:OpenDialog1.Filter:='Arquivo do Sinal de Controle (Drive)|*.DRI';
  end;

  //  FNames:reg_fileNames; // 1 - Last RSP; 2 - Last DRi; 3-Last FRF; 4-Last EXP; 5-Last DES ;  6:-Last FIL ;  10 -dur file

  if OpenDialog1.Execute then
  begin
    s1:=OpenDialog1.FileName;
    s1:=ChangeFileExt(s1,'');
    s2:= s1+'.'+arr1[opt1];
    if reset_file(fl1,s2,true) then
    begin
      new(h1);
      bool1:=false;
      if Ler_Header(true,arr2[opt1],fl1,h1,s2,i1) then
        bool1:=((opt1=4) and (h1^.tipo_arqu=5)) or ((opt1 in [2,5]) and (h1^.tipo_arqu in [0,20..99])) or
               ((opt1=6) and (h1^.tipo_arqu=10));

      close_File(fl1);
      dispose(h1);
      if not bool1 then
      begin
        case opt1 of
          4:s1:='da F.Transferência Invertida';
          5:s1:='do Sinal Temporal Desejado';
          6:s1:='do Filtro Digital';
          2:s1:='do Sinal Temporal de Controle (Drive)';
        end;
        mensagem_erro(6500,'Arquivo '+s1+' Inválido. Favor Verificar.',s2);
      end
      else
      begin
        fNames[opt1]:=s2;
        Limitar_Descricao(50,s2);
        case opt1 of
          4:NomeExp.Text:=s2;
          5:NomeDES.Text:=s2;
          6:NomeFIL.Text:=s2;
          2:NomeDRI.Text:=s2;
        end;
      end;
    end;
  end;
end;


//**************************************************************************************************
procedure TSequenciaIteracao.Acerta_Valores;
var s1:string;
    i1:integer;
    r1:single;
begin
  if conf_system^.canais_DA[TabelaPeso.Row+1].ativo then
  begin
    s1:=TabelaPeso.Cells[TabelaPeso.Col,TabelaPeso.Row];
    case TabelaPeso.col of
      2:begin
          if Converte_string_inteiro(s1,i1) then
          begin
            if i1>999 then i1:=999;
            TMPPeso[TabelaPeso.Row+1] :=i1;
            str(i1:3,s1);
          end;
        end;
      3:begin
          if Converte_string_real(s1,r1) then
          begin
            if r1>999999 then r1:=999999;
            if r1<0.001 then r1:=0.001;
            TMPRMS[TabelaPeso.Row+1]:= r1;
            str(r1:7:3,s1);
          end;
        end;
    end;
    TabelaPeso.Cells[TabelaPeso.Col,TabelaPeso.Row]:=s1;
  end;
end;

//**************************************************************************************************
procedure TSequenciaIteracao.TabelaPesoKeyPress(Sender: TObject; var Key: Char);
var bool1:boolean;
begin
  bool1:=false;
  with TabelaPeso do
  begin
    case col of
      2:begin
          if (key in ['0'..'9']) then
          begin
            if length(TabelaPeso.cells[Col,Row])>3 then bool1:=true
            else bool1:=false;
          end
          else
            if (ord(key)>31) then bool1:=true
            else if key=#13 then Acerta_Valores;
        end;
      3:begin
          if (key in ['0'..'9',',','.','e','E','+','-']) then
          begin
            if length(TabelaPeso.cells[Col,Row])>11 then bool1:=true
          end
          else
          begin
            if (ord(key)>31) then bool1:=true
            else if key=#13 then Acerta_Valores;
          end;
        end;
    end;
    if bool1 then
    begin
      key:=#0;
      beep;
    end;
  end;
end;

//**************************************************************************************************
procedure TSequenciaIteracao.TabelaPesoSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if (TabelaPeso.col<>Acol) or (TabelaPeso.row<>Arow) then Acerta_Valores;
end;

//**************************************************************************************************
procedure TSequenciaIteracao.NomeDlbClick(Sender: TObject);
begin
  Selecionar_Arquivo((Sender as TEdit).Tag);
end;

//**************************************************************************************************
procedure TSequenciaIteracao.BtnFileClick(Sender: TObject);
begin
  Selecionar_Arquivo((Sender as TSpeedButton).Tag);
end;

//**************************************************************************************************
procedure TSequenciaIteracao.BtnOkClick(Sender: TObject);
var err1,n1,i1:integer;
    s1,s2:string;
    fl1:file;
    h1:ptr_file_head;
    freq1:single;

begin
  err1:=0;
  if fNames[4]='' then err1:=14
  else if fNames[5]='' then err1:=15
  else if fNames[2]='' then err1:=12
  else if NomeRSP.Text='' then err1:=11
  else if (fNames[6]='') and (HabilitaFiltro.Checked) then err1:=16;

  s1:='';
  s2:='';
  if err1>0 then
  begin
    case err1 of
      14:s2:='da F.Transferência Invertida';
      15:s2:='do Sinal Temporal Desejado';
      12:s2:='do Drive a Gerar';
      11:s2:='da Resposta a Ler';
      16:s2:='do Filtro Digital';
    end;
    s2:='Nome do Arquivo '+s2+' não Definido. Favor Verificar.';
  end
  else
  begin
    s1:=ChangeFileExt(ExtractFileName(NomeRSP.text),'.RSP');     // Checar arquivo de resposta

    if not rewrite_file(fl1,s1,true) then err1:=1
    else
    begin
      close_file(fl1);
      erase_file(s1);
      fNames[1]:=s1;

      new(h1);

      s1:=ChangeFileExt(fNames[4],'.EXP');     // Checar arquivo da expandida
      if not reset_file(fl1,s1,true) then err1:=1
      else
      begin
        if not Ler_Header(true,5,fl1,h1,s1,n1) then err1:=1
        else
        begin
          freq1:=h1^.freq_amo;
          if h1^.tipo_arqu<>5 then
          begin
            err1:=100;
            s2:='Arquivo da F.Transferência Invertida Inválido. Favor Verificar.';
          end;
        end;
        close_File(fl1);
      end;

      if err1=0 then                                         // checar arquivo desejado
      begin
        s1:=ChangeFileExt(fNames[5],'.DES');
        if not reset_file(fl1,s1,true) then err1:=1
        else
        begin
          if not Ler_Header(true,20,fl1,h1,s1,n1) then err1:=1
          else
          begin
            if h1^.tipo_arqu in [0,20..99] then
            begin
              if h1^.freq_amo<>freq1 then
              begin
                err1:=100;
                s2:='Freq. Amostragem do Sinal Desejado Incompativel com a Função de Tranferência. Favor Verificar.';
              end;
            end
            else
            begin
              err1:=101;
              s2:='Arquivo do Sinal Desejado Inválido. Favor Verificar.';
            end;
          end;
          close_File(fl1);
        end;
      end;

      if (err1=0) and (HabilitaFiltro.Checked) then          // checar arquivo de filtro
      begin
        s1:=ChangeFileExt(fNames[6],'.FIL');
        if not reset_file(fl1,s1,true) then err1:=1
        else
        begin
          if not Ler_Header(true,10,fl1,h1,s1,n1) then err1:=1
          else
          begin
            if h1^.tipo_arqu = 10 then
            begin
              if h1^.freq_amo<>freq1 then
              begin
                err1:=100;
                s2:='Freq. Amostragem do Filtro Digital Incompativel com a Função de Tranferência. Favor Verificar.';
              end;
            end
            else
            begin
              err1:=101;
              s2:='Arquivo do Filtro Digitalo Inválido. Favor Verificar.';
            end;
          end;
          close_File(fl1);
        end;
      end;

      if err1=0 then                                         // checar arquivo drive
      begin

        // CHECAR se escolhi o arquivo do loop adequado.

        str(IniItera.Value:2:0,s2); if (IniItera.Value<10) then s2[1]:='0';
        s1:=ChangeFileExt(fNames[2],'');
        n1:=length(s1);
        if (s1[n1-1]=s2[1]) and (s1[n1]=s2[2]) then // drive adequado ao ciclo escolhido
        begin
          s1:=s1+'.DRI';
          if not reset_file(fl1,s1,true) then err1:=1
          else
          begin
            if not Ler_Header(true,20,fl1,h1,s1,n1) then err1:=1
            else
            begin
              if h1^.tipo_arqu in [0,20..99] then
              begin
                if h1^.freq_amo<>freq1 then
                begin
                  err1:=100;
                  s2:='Freq. Amostragem do Sinal de Controle Incompativel com a Função de Tranferência. Favor Verificar.';
                end;
              end
              else
              begin
                err1:=101;
                s2:='Arquivo do Sinal de Controle (Drive) Inválido. Favor Verificar.';
              end;
            end;
            close_File(fl1);
          end;
        end
        else
        begin
          err1:=102;
          s2:='Arquivo do Sinal de Controle (Drive) Inadequado ao Loop Selecionado. Favor Verificar.';
        end;
      end;
      dispose(h1);
    end;
  end;

  if err1=0 then
  begin
    fNames[1]:=ChangeFileExt(ExtractFileName(NomeRSP.text),'');
    LastFileName:=fNames;

    with conf_system^ do
    begin
      conf_system^.fName:= fNames[1];
      dirTeste:=DirListBox.Directory;

      itera_max   := MaxItera.Value;
      itera_atu   := IniItera.Value;
      Filtrar_RSP := HabilitaFiltro.Checked;
      Recalc_FRF  := RecalcularFRF.Checked;
      Pausa_loop  := PausaLoop.Checked;
      Inicio_Itera:= PontoIteracao.ItemIndex;

      for i1:=1 to 8 do
      begin
        canais_DA[i1].PesoR:=TmpPeso[i1];
        canais_DA[i1].LimRMS:=TmpRMS[i1];
      end;
    end;

    ModalResult:=MrOk;
  end
  else if err1>10 then mensagem_erro(6500,s2,s1);

end;

procedure TSequenciaIteracao.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

end.
