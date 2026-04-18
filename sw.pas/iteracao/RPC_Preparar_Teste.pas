unit RPC_Preparar_Teste;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, RealEdit, FileCtrl;

type
  TRPC_PrepararTeste = class(TForm)
    Label1: TLabel;
    NomeAD: TEdit;
    DirListBox: TDirectoryListBox;
    Label2: TLabel;
    Descricao: TMemo;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    PtFrame: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    BtnOK: TBitBtn;
    BtnCancelar: TBitBtn;
    DriveComboBox1: TDriveComboBox;
    Label13: TLabel;
    NomeDA: TEdit;
    BtnFile: TSpeedButton;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Duracao: TSEdit;
    Label12: TLabel;
    Repet_DA: TSEdit;
    FAmostr: TSEdit;
    Label14: TLabel;
    Label15: TLabel;
    Lb_CanaisAD: TStaticText;
    Lb_CanaisDA: TStaticText;
    OpenDialog1: TOpenDialog;
    LbFRF: TLabel;
    NomeFRF: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure DriveComboBox1Change(Sender: TObject);
    procedure Repet_DAValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure BtnFileClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure Atualizar_TotalPt(Sender: TObject; IsUpDown: Boolean; Value: Variant);


  private
    Opcao:integer;

    Com_DA,Com_AD:boolean;
    DA_fname:string;
    FRF_fname:string;

    DA_freq:single;
    Total_pt:integer;

    procedure preparar_campos;
    procedure preparar_Janela;

    function Verificar_arquivos:boolean;
  public

    function executar(opt1:integer):boolean;

  end;

var
  RPC_PrepararTeste: TRPC_PrepararTeste;

implementation

uses structure, Rotinas_Uteis, dialogos_uteis, Rack_basicas,
  HBM_Constantes, Mensagem_erro, file_io, RPC_Janela_display;

{$R *.DFM}

//**************************************************************************************************
procedure TRPC_PrepararTeste.FormCreate(Sender: TObject);
begin
  top:=100;
  left:=100;
end;


//**************************************************************************************************
procedure TRPC_PrepararTeste.preparar_campos;
var nm1:string;
begin

  Label4.Enabled  := (not Com_DA) and (opcao=0);
  Duracao.Enabled := (not Com_DA) and (opcao=0);;

  Label6.Enabled  := (not Com_DA) and (opcao=0);
  fAmostr.Enabled := (not Com_DA) and (opcao=0);

  Label12.Enabled  := Com_DA;
  Repet_DA.Enabled := Com_DA;


  if Com_DA then
  begin
    nm1:= DA_Fname;
    Limitar_descricao(80,nm1);
    NomeDA.Text:=nm1;
    Duracao.Value:=Repet_DA.Value*Total_pt/DA_freq;
    fAmostr.Value:=DA_freq;
  end
  else
  begin
    NomeDA.Text:='';
    Duracao.value:=conf_system^.dur_teste;
    fAmostr.Value:=conf_system^.freq_amost;
  end;
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.preparar_Janela;
var s1:string;
    i1:integer;
begin
  Com_DA:=false;
  Com_AD:=false;
  DA_fname:='';
  FRF_fname:='';

  DA_freq:=conf_system^.freq_amost;
  FAmostr.value:=DA_freq;
  Total_Pt:=0;
  Duracao.Value :=0;

  Repet_DA.Value:=1;
  NomeAD.Text:='';
  NomeDA.Text:='';

  with conf_system^ do
  begin
    str(nc_ad:2,s1);  Lb_CanaisAD.caption:=s1;
    str(nc_da:2,s1);  Lb_CanaisDA.caption:=s1;
  end;

  s1:=ExtractFileName(conf_system^.fName);
  NomeAD.Text:=ChangeFileExt(s1,'');

  for i1:=1 to 10 do Descricao.lines[i1-1]:=conf_system^.descricao[i1];
  PtFrame.ItemIndex:=conf_system^.npt_frame-1;

  LbFRF.Visible    := (opcao=1);
  NomeFRF.Visible  := (opcao=1);

  Label12.Visible  :=(opcao=0);
  Repet_DA.Visible :=(opcao=0);
  Label5.visible   :=(opcao=0);
  PtFrame.Visible  :=(opcao=0);

  if (opcao=0) then
  begin
    Caption:='Preparação do Teste';
    Label3.caption:='Descrição do Arquivo de Aquisição (A/D)';
  end
  else
  begin
    Caption := 'Levantamento de Função de Transferência (FRF)';
    Label3.caption:='Descrição do Arquivo de Função de Transferência (FRF)';
  end;

  Preparar_Campos;
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.Repet_DAValueChanged(Sender: TObject; IsUpDown: Boolean;   Value: Variant);
begin
  Duracao.Value:=Value*total_pt/DA_freq;
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.FormActivate(Sender: TObject);
begin
  NomeAD.SetFocus;
end;

//**************************************************************************************************
function TRPC_PrepararTeste.Executar(opt1:integer):boolean;
var i1:integer;
    s1:string;
begin

  Opcao:=opt1;

  preparar_janela;

  ShowModal;

  if ModalResult=MrOk then
  begin
    if opcao=0 then
    begin
      conf_system^.freq_amost:=fAmostr.Value;
      conf_system^.dur_teste:=duracao.Value;
      conf_system^.npt_frame:=PtFrame.ItemIndex+1;
      for i1:=1 to 10 do conf_system^.descricao[i1]:=Descricao.Lines[i1-1];
    end
    else
    begin

    end;
    RPCJanelaDisplay.executar_teste(opcao, Com_AD, Com_DA, DA_fname,FRF_fname, Repet_DA.Value,Total_pt);
  end;

  Executar:= (ModalResult=MrOk);
end;

//**************************************************************************************************
function TRPC_PrepararTeste.Verificar_arquivos: boolean;
var
  bool1:boolean;
  s1:string;
  fh:file;
begin
  bool1:=true;
  if (Com_DA) then bool1:=Verificar_FEscala_arquivo(DA_fname); // vou checar se não passa do fundo de escala

  if bool1 then                      // verificando o arquivo da AD
  begin
    bool1:=false;
    s1:=ExtractFileName(NomeAD.text);
    s1:= ChangeFileExt(s1,'');
    conf_system^.fName :=s1;

    tiraEspacos(s1);
    if (length(s1)=0) and (not Com_DA) then mensagemErro.executar(3601,'Não foi definido Arquivo de Resposta (A/D)','Favor Verificar!')
    else
    begin
      s1:=conf_system^.fName+'.RSP';
      conf_system^.dirTeste:=DirListBox.Directory;
      if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+s1;
      if rewrite_file(fh,s1,true) then
      begin
        close_file(fh);
        erase_file(s1);
        Com_AD:=true;
        bool1:=true;
      end;
    end;
  end;

  if bool1 and (opcao=1) then
  begin
    bool1:=false;
    s1 := ExtractFileName(NomeFRF.text);
    s1 := ChangeFileExt(s1,'');
    tiraEspacos(s1);
    if (length(s1)=0) then mensagemErro.executar(3601,'Não foi definido o Nome da FRF.','Favor Verificar!!!')
    else
    begin
      s1:=ExtractFileName(NomeFRF.text);
      s1:=ChangeFileExt(s1,'');
      FRF_fname:= s1;
      tiraEspacos(s1);
      if (length(s1)=0) then mensagemErro.executar(3601,'Não foi definido Arquivo da Função de Transferencia (FRF)','Favor Verificar!')
      else
      begin
        s1:= FRF_fname+'.FRF';
        if conf_system^.dirTeste<>'' then s1:=conf_system^.dirTeste+'\'+ s1;
        if rewrite_file(fh,s1,true) then
        begin
          close_file(fh);
          erase_file(s1);
          bool1:=true;
        end;
      end;
    end;
  end;

  Verificar_arquivos:=bool1;
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.BtnOKClick(Sender: TObject);
begin
  if not Verificar_arquivos then ModalResult:=Mrnone;

end;

procedure TRPC_PrepararTeste.DriveComboBox1Change(Sender: TObject);
begin
  DirListBox.Drive:=DriveComboBox1.Drive;
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.Atualizar_TotalPt(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  Total_pt:= round(Duracao.Value*DA_freq/Repet_DA.Value);
end;

//**************************************************************************************************
procedure TRPC_PrepararTeste.BtnFileClick(Sender: TObject);
var nm1,s1:string;
    fh:file;
    hd1:ptr_file_head;
    tip1,err1:integer;
begin
  Opendialog1.FileName:='*.dri';
  if Opendialog1.Execute() then
  begin
    nm1:= Opendialog1.FileName;
    if reset_file(fh,nm1,true) then
    begin
      new(hd1);
      if  ler_header (true, 1, fh, hd1, nm1, tip1) then
      begin
        // Checando Freq  e num de canais com a configuração
        err1:=0;
        if conf_system^.nc_da<>hd1^.nc then err1:=1;
        //else if abs(conf_system^.freq_amost-hd1^.freq_amo)>0.001 then err1:=2;

        if err1>0 then
        begin
          if (err1=1) then mensagemErro.executar(3500,'Atenção. Numero de Canais do Arquivo','é diferente do total configurado.')
          else if (err1=2) then  mensagemErro.executar(3501,'Atenção. A Frequência do Arquivo','é diferente da configurada no sistema.')
        end
        else
        begin
          DA_fname:=nm1;
          DA_Freq := hd1^.freq_amo;
          Total_pt:=hd1^.np;
          Repet_DA.value:=1;
        end;

        Com_DA:= (err1=0);
      end;
      dispose(hd1);
      close_file(fh);
    end;
  end
  else Com_DA:=false;

  Preparar_Campos;
end;



end.
