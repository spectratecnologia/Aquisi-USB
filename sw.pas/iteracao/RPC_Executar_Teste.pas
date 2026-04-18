unit RPC_Executar_Teste;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, RealEdit, Buttons, structure;
                                                
type
  TRPCExecutarTeste = class(TForm)
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    Label10: TLabel;
    Label13: TLabel;
    BtnFile: TSpeedButton;
    TEdit_ADname: TEdit;
    TEdit_DAname: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    Repet_DA: TSEdit;
    Duracao: TSEdit;
    Lb_CanaisAD: TStaticText;
    Lb_Freq: TStaticText;
    OpenDialog1: TOpenDialog;
    Label5: TLabel;
    Lb_CanaisDA: TStaticText;
    Label6: TLabel;
    Label7: TLabel;
    procedure BtnFileClick(Sender: TObject);
    procedure Repet_DAValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
    Com_DA:boolean;
    DA_fname:string;
    nrepet:integer;
    npt_da:integer;

    procedure Preparar_Janela;
    procedure Preparar_botoes;

    function preparar_arquivos:boolean;

  public
    procedure executar;
  end;

var
  RPCExecutarTeste: TRPCExecutarTeste;

implementation

uses file_io, Rotinas_Uteis, Mensagem_erro, RPC_Janela_display;

{$R *.dfm}

//******************************************************************************
procedure TRPCExecutarTeste.Preparar_botoes;
var nm1:string;
begin

  Label3.Enabled  := not Com_DA;
  Duracao.Enabled := not Com_DA;

  Label4.Enabled  := Com_DA;
  Repet_DA.Enabled:= Com_DA;

  if Com_DA then
  begin
    nm1:= DA_Fname;
    Limitar_descricao(50,nm1);
    Duracao.Value:=Repet_DA.Value*npt_da/conf_system^.freq_amost;
  end
  else nm1:='';
  TEdit_DAname.Text:=nm1;

end;

//******************************************************************************
procedure TRPCExecutarTeste.Preparar_Janela;
var s1:string;
begin
  Com_DA:=false;
  DA_fname:='';
  nrepet:=1;


  Repet_DA.Value:=nRepet;
  TEdit_ADname.Text:='';
  TEdit_DAname.Text:='';
  Duracao.Value:=0;

  with conf_system^ do
  begin
    str(nc_ad:2,s1);  Lb_CanaisAD.caption:=s1;
    str(nc_da:2,s1);  Lb_CanaisDA.caption:=s1;
    str(freq_amost:8:2,s1); Lb_Freq.caption:=s1;

  end;

end;

//******************************************************************************
procedure TRPCExecutarTeste.Repet_DAValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  Duracao.Value:=Value*npt_da/conf_system^.freq_amost;
end;

//******************************************************************************
procedure TRPCExecutarTeste.BtnFileClick(Sender: TObject);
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
        if conf_system^.nc_da<>hd1^.nc then err1:=1
        else if abs(conf_system^.freq_amost-hd1^.freq_amo)>0.001 then err1:=2;

        if err1>0 then
        begin
          if (err1=1) then mensagemErro.executar(3500,'Atenção. Numero de Canais do Arquivo','é diferente do total configurado.')
          else if (err1=2) then  mensagemErro.executar(3501,'Atenção. A Frequência do Arquivo','é diferente da configurada no sistema.')
        end
        else
        begin
          DA_fname:=nm1;
          npt_da:=hd1^.np;
          nrepet:=1;
        end;

        Com_DA:= (err1=0);
      end;
      close_file(fh);
    end;
  end
  else Com_DA:=false;

  Preparar_Botoes;

end;

//******************************************************************************
procedure TRPCExecutarTeste.executar;

begin
  Preparar_Janela;
  ShowModal;
  if (ModalResult=MrOk) then
  begin
    if preparar_arquivos then
    begin

      RPCJanelaDisplay.executar(0);
    end;
  end;
end;

//******************************************************************************
function TRPCExecutarTeste.preparar_arquivos: boolean;
var hd1:ptr_file_head;
    d1:ptr_vetor_dados;
    i1,i2,i3,i4,tip1, n1:integer;
    fh:file;
    ptBlc,Totbl:integer;
    bool1:boolean;
    err1:integer;
    s1:string;

begin
  bool1:=false;
  err1:=0;
  if (Com_DA) then  // vou checar se não passa do fundo de escala
  begin
    if reset_file(fh,DA_fname,true) then
    begin
      new(hd1);
      if  ler_header (true, 1, fh, hd1, DA_fname, tip1) then
      begin
        ptBlc:=(32768 div hd1^.nc);
        totbl:=((hd1^.np-1) div ptBlc); // vai de 0 a bloco-1

        new(d1);
        for i1 := 0 to totBl do
        begin
          bool1:= ler_dados_tempo ( tip1, hd1, d1, i1, DA_fname, fh,true);
          if not bool1 then break
          else
          begin
            for i2:=0 to ptBlc - 1 do
            begin
               for i3:=1 to hd1^.nc do
               begin
                 i4:=i2*hd1^.nc+i3;
                 if abs(d1^[i4]/conf_system^.canais_DA[i3].escala_v10)>=1 then
                 begin
                   err1:=i3;
                   break;
                 end;
               end;
               if err1>0 then break;
            end;
          end;
          if (err1>0) then break;
        end;
        dispose(d1);
      end;
      dispose(hd1);
      if (err1>0) then
      begin
        str(err1:2,s1);
        mensagemErro.executar(3600,'Canal '+s1+' Passou do Fundo de Escala.','Favor Verificar o Arquivo');
      end;
    end;
  end;




  preparar_arquivos:=bool1;
end;

end.
