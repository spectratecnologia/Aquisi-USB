unit RPC_Drive_Intermediario;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, StdCtrls, Buttons, ExtCtrls, RealEdit, Grids,Structure, FileCtrl;

type
  TRPCDriveIntermediario = class(TForm)
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    NomeEXP: TEdit;
    BtnEXP: TSpeedButton;
    NomeDES: TEdit;
    BtnDES: TSpeedButton;
    OpenDialog1: TOpenDialog;
    Label9: TLabel;
    DirListBox: TDirectoryListBox;
    DriveComboBox1: TDriveComboBox;
    NomeRSP: TEdit;
    BtnRSP: TSpeedButton;
    Label7: TLabel;
    Label10: TLabel;
    NomeDRI1: TEdit;
    BtnDRI1: TSpeedButton;
    Label12: TLabel;
    NomeDRI2: TEdit;
    Label4: TLabel;
    Ganho: TSEdit;
    procedure FormCreate(Sender: TObject);
    procedure NomeDlbClick(Sender: TObject);
    procedure BtnFileClick(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure DriveComboBox1Change(Sender: TObject);
  private

    FNames:reg_fileNames; // 1 - Last RSP; 2 - Last DRi; 3-Last FRF; 4-Last EXP; 5-Last DES ;  6:-Last FIL ; 7-Next DRI; 10 -dur file

    procedure Selecionar_Arquivo(opt1:integer);
    Procedure Preparar_Janela;

  public
    function executar:boolean;
  end;

var
  RPCDriveIntermediario: TRPCDriveIntermediario;

implementation

uses Rotinas_Uteis, file_io, dialogos_uteis, rpc_calculo;

{$R *.DFM}

{ TSequenciaIteracao }

//**************************************************************************************************
procedure TRPCDriveIntermediario.Preparar_Janela;
var i1:integer;
    s1:string;
begin
  fNames:=LastFileName;
  s1:=FNames[4];    Limitar_Descricao(80,s1);    NomeExp.Text:=s1;
  s1:=FNames[5];    Limitar_Descricao(80,s1);    NomeDes.Text:=s1;
  s1:=FNames[1];    Limitar_Descricao(80,s1);    NomeRSP.Text:=s1;
  s1:=FNames[2];    Limitar_Descricao(80,s1);    NomeDRI1.Text:=s1;
  Ganho.Value:=conf_system^.Ganho_Ini;

  NomeDRI2.Text:='';
end;

//**************************************************************************************************
function TRPCDriveIntermediario.executar: boolean;
begin
  Preparar_Janela;
  ShowModal;
  executar:= (ModalResult=MrOk);
end;

//**************************************************************************************************
procedure TRPCDriveIntermediario.FormCreate(Sender: TObject);
begin
  Left:=300;
end;

//**************************************************************************************************
procedure TRPCDriveIntermediario.Selecionar_Arquivo(opt1:integer);
const arr1:array[1..6] of string[3] = ('RSP','DRI','','EXP','DES','FIL');
      arr2:array[1..6] of integer   = (20,20,20,5,20,10);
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
    1:OpenDialog1.Filter:='Arquivo do Ultimo Sinal de Resposta|*.RSP';
    2:OpenDialog1.Filter:='Arquivo do Ultimo Sinal de Controle (Drive)|*.DRI';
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
        bool1:=((opt1=4) and (h1^.tipo_arqu=5)) or ((opt1 in [1,2,5]) and (h1^.tipo_arqu in [0,20..99]));

      close_File(fl1);
      dispose(h1);
      if not bool1 then
      begin
        case opt1 of
          4:s1:='da F.Transferência Invertida';
          5:s1:='do Sinal Temporal Desejado';
          1:s1:='do Ultimo Sinal Temporal de Resposta';
          2:s1:='do Ultimo Sinal Temporal de Controle (Drive)';
        end;
        mensagem_erro(6500,'Arquivo '+s1+' Inválido. Favor Verificar.',s2);
      end
      else
      begin
        fNames[opt1]:=s2;
        Limitar_Descricao(80,s2);
        case opt1 of
          4:NomeExp.Text:=s2;
          5:NomeDES.Text:=s2;
          1:NomeRSP.Text:=s2;
          2:NomeDRI1.Text:=s2;
        end;
      end;
    end;
  end;
end;

//**************************************************************************************************
procedure TRPCDriveIntermediario.NomeDlbClick(Sender: TObject);
begin
  Selecionar_Arquivo((Sender as TEdit).Tag);
end;

//**************************************************************************************************
procedure TRPCDriveIntermediario.BtnFileClick(Sender: TObject);
begin
  Selecionar_Arquivo((Sender as TSpeedButton).Tag);
end;

//**************************************************************************************************
procedure TRPCDriveIntermediario.BtnOkClick(Sender: TObject);
var err1,n1,i1:integer;
    s0,s1,s2,sd2:string;
    fl1:file;
    h1:ptr_file_head;
    freq1:single;
    bool1:boolean;

    PesoCan:word_arr16;

begin
  err1:=0;
  new(h1);

  if fNames[4]='' then err1:=14
  else if fNames[5]='' then err1:=15
  else if fNames[1]='' then err1:=11
  else if fNames[2]='' then err1:=12
  else if NomeDRI2.Text='' then err1:=13;

  s1:='';
  s2:='';
  if err1>0 then
  begin
    case err1 of
      14:s2:='da F.Transferência Invertida';
      15:s2:='do Sinal Temporal Desejado';
      11:s2:='da Ultima Resposta';
      12:s2:='do Ultimo Drive Gerado';
      13:s2:='do Proximo Drive a Gerar';
    end;
    s2:='Nome do Arquivo '+s2+' não Definido. Favor Verificar.';
  end
  else
  begin
    sd2:=ChangeFileExt(ExtractFileName(NomeDRI2.text),'.DRI');     // Checar existencia do novo arquivo drive

    if not rewrite_file(fl1,sd2,true) then err1:=1
    else
    begin
      close_file(fl1);
      erase_file(sd2);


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

      if err1=0 then                                         // checar o ultimo arquivo de resposta
      begin
        s1:=ChangeFileExt(fNames[1],'.RSP');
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
                s2:='Freq. Amostragem do Ultimo Sinal de Resposta Incompativel com a Função de Tranferência. Favor Verificar.';
              end;
            end
            else
            begin
              err1:=101;
              s2:='Arquivo do Ultimo Sinal de Resposta Inválido. Favor Verificar.';
            end;
          end;
          close_File(fl1);
        end;
      end;

      if err1=0 then                                         // checar o ultimo arquivo drive
      begin
        s1:=ChangeFileExt(fNames[2],'.DRI');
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
              s2:='Arquivo do Ultimo Sinal de Controle (Drive) Inválido. Favor Verificar.';
            end;
          end;
          close_File(fl1);
        end;
      end;

    end;
  end;

  if err1=0 then
  begin
    LastFileName:=fNames;
    conf_system^.Ganho_Ini := Ganho.Value;

    bool1 := RPCCalculo.Calcular_Erro_Drive(0, 0, fNames[5], fNames[1]);               // calculo do erro - Desejado - rsp
    if bool1 then
    begin

      for i1:=1 to 16 do PesoCan[i1]:=conf_system^.Ganho_Ini;
      s0:=ChangeFileExt(fNames[1],'.ERR');
      s1:=ChangeFileExt(fNames[2],'a.COR');   erase_file(s1);

      bool1 := RPCCalculo.Calcular_Convolucao(1,s0,fNames[4],s1,PesoCan, h1^.descricao); // calculo a correcao a partir do erro
    end;

    if bool1 then
    begin
      bool1 := RPCCalculo.Calcular_Erro_Drive(2,0,fNames[2], sd2);          // Somando o COR no DRI do loop anterior

    end;

    if bool1 then ModalResult:=MrOk;
  end
  else if err1>10 then mensagem_erro(6500,s2,s1);

  dispose(h1);
end;

procedure TRPCDriveIntermediario.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

end.
