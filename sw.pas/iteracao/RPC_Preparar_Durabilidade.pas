unit RPC_Preparar_Durabilidade;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, OleCtrls, StdCtrls, Buttons,Structure, ExtCtrls, RealEdit;

type
  TPrepararDurabilidade = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    ArqDurabilidade: TEdit;
    SpeedButton1: TSpeedButton;
    CompararRef: TCheckBox;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Descricao: TEdit;
    Unidade: TEdit;
    GroupBox3: TGroupBox;
    TabelaArq: TStringGrid;
    OpenDialog1: TOpenDialog;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    StaticText8: TStaticText;
    StaticText9: TStaticText;
    BtnOk: TBitBtn;
    BtnCancelar: TBitBtn;
    Label7: TLabel;
    SaveDialog1: TSaveDialog;
    BtnSalvarComo: TBitBtn;
    BtnLimpar: TBitBtn;
    BtnRemover: TBitBtn;
    BtnInserir: TBitBtn;
    BitBtn1: TBitBtn;
    Label8: TLabel;
    TotalPasses: TSEdit;
    NumPasses: TSEdit;
    Relacao: TSEdit;
    ValInicial: TSEdit;
    pAtual: TSEdit;
    BtnSalvar: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure SelArquivoDur(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
    procedure TabelaArqDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure BtnSalvarComoClick(Sender: TObject);
    procedure CompararRefClick(Sender: TObject);
    procedure TabelaArqSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure TabelaArqKeyPress(Sender: TObject; var Key: Char);
    procedure TabelaArqDblClick(Sender: TObject);
    procedure TabelaArqEnter(Sender: TObject);
    procedure BtnLimparClick(Sender: TObject);
    procedure BtnInserirClick(Sender: TObject);
    procedure BtnRemoverClick(Sender: TObject);
    procedure TabelaArqExit(Sender: TObject);
    procedure TotalPassesValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure NumPassesValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure DescricaoChange(Sender: TObject);
    procedure UnidadeChange(Sender: TObject);
    procedure RelacaoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure ValInicialValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure pAtualValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    Regdur_Modificado:boolean;
    Regdur:ptr_durab_reg;

    procedure Preparar_Janela;
    procedure Atualizar_Proximo;
    procedure Atualizar_linha(aRow:integer);
    procedure Atualizar_Tabela;

    procedure Habilitar_Campos(ACol,ARow:integer);
    procedure Modificar_Acao;
    procedure AcertaValoresTabelaArq;
    procedure SelecionarArqDRI;
    procedure SelecionarArqRSP;

  public
    function executar(opt1:byte):boolean;
    function Selecionar(var fname:string):boolean;
  end;

var
  PrepararDurabilidade: TPrepararDurabilidade;

function  Ler_Arq_durabilidade(var fname:string;regc:ptr_durab_reg; get_fname: boolean):boolean;
procedure gravar_Arq_durabilidade(opt1:byte; fname:string; regc:ptr_durab_reg);
function  Verificar_Reg_Durabilidade(regd:ptr_durab_reg):boolean;

implementation

{$R *.DFM}

// TPrepararDurabilidade

uses Rotinas_Uteis, file_io, dialogos_uteis;

//******************************************************************************
procedure Inicializar_durab_reg(reg1:ptr_durab_reg);
var i1,i2:integer;
begin
  fillchar(reg1^,sizeof(reg1^),0);
  with reg1^ do
  begin
    descri:='DUR001';
    use_desejado:=false;
    Global_Count:=1;
    Global_Total:=1;
    equiv_desc:='';
    equiv_unid:='';
    equiv_k:=1;
    equiv_ini:=0;
    iBlocos:=1;
    tBlocos:=1;
    for i1:=1 to 32 do
    begin
      Bloco[i1].iPassos:=1;
      Bloco[i1].TPassos:=1;
      Bloco[i1].bRepeat:=1;
      Bloco[i1].bTotal:=1;
      for i2:=1 to 32 do
      begin
        Bloco[i1].passo[i2].pRepeat:=1;
        Bloco[i1].passo[i2].pTotal:=1;
      end;
    end;
  end;
end;

//******************************************************************************
function Ler_Arq_durabilidade(var fname:string;regc:ptr_durab_reg; get_fname: boolean):boolean;
var ior,i1,i2:integer;
    fl1:file;
    prv1:ptr_durab_reg;
    bool1:boolean;
begin
  ler_Arq_Durabilidade:= false;
  fname:=ChangeFileExt(fName,'');

  if get_fname then
  begin
    PrepararDurabilidade.OpenDialog1.FileName:=fname;
    PrepararDurabilidade.OpenDialog1.Filter:='Arq. de Durabilidade|*.DUR';
    if not PrepararDurabilidade.OpenDialog1.execute then exit;
    fname:=PrepararDurabilidade.OpenDialog1.FileName;
    fname:=ChangeFileExt(fName,'.DUR');
  end
  else
  begin
    if (length(fname)=0) then fname:=dir_instalacao+'Durabilidade_Padrao.DUR'
    else fName:=fName+'.DUR';
  end;

  new(prv1);
  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,prv1^,sizeof(prv1^));
    ior:=ioresult;
    if ior=0 then
      if prv1^.descri<>'DUR001' then ior:=100;

    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;

  if (ior<>0) and (not get_fname)then
  begin
    fname:='Durabilidade_Padrao.DUR';

    if reset_file(fl1,fname,get_fname) then
    begin
      blockread(fl1,prv1^,sizeof(prv1^));
      ior:=ioresult;
      if ior=0 then
        if prv1^.descri<>'DUR001' then ior:=100;
      if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
      else
      begin
        
      end;
      close_file(fl1);
    end;
  end;

  if (ior=0) then if not Verificar_Reg_Durabilidade(prv1) then ior:=20;
  if ior<>0 then inicializar_durab_reg(prv1);

  bool1:= (ior=0) or (not Get_fname);
  if bool1 then regc^:=prv1^;
  ler_Arq_Durabilidade:= bool1;
  
  dispose(prv1);
end;

//******************************************************************************
procedure gravar_Arq_durabilidade(opt1:byte; fname:string; regc:ptr_durab_reg);
var fl1:file;
    ior:integer;
begin
  case opt1 of
    0:begin
        PrepararDurabilidade.SaveDialog1.FileName:='';
        PrepararDurabilidade.SaveDialog1.Filter:='Arq. de Durabilidade|*.DUR';
        if not PrepararDurabilidade.SaveDialog1.execute then exit;
        fname:=PrepararDurabilidade.SaveDialog1.FileName;
        fname:=ChangeFileExt(fName,'.DUR');
      end;
    1:fname:=dir_instalacao+'Durabilidade_Padrao.DUR';
    2:;  // Salva com confirmação
    3:;  // salva sem confirmação
  end;

  if rewrite_file(fl1,fname,(opt1 in [2])) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) then mensagem_erro(ior,'Erro Salvando Arquivo','"'+fname+'"');
    close_file(fl1);
    if ior=0 then PrepararDurabilidade.ArqDurabilidade.text:=fName;
  end;
end;

//******************************************************************************
function  Verificar_Reg_Durabilidade(regd:ptr_durab_reg):boolean;
var i1,i2,err1:integer;
    fl1:file;
    hd1:ptr_file_head;
    ptBlc,totBl,tip1:integer;
    d1:ptr_vetor_dados;
    s1,s2:string;
    auxr:single;

begin
  err1:=0;
  new(hd1);
  new (d1);

  // Verificação dos indices
  if (regd^.Global_Total<1) then regd^.Global_Total:=1;
  if (regd^.Global_Count<1) then regd^.Global_Count:=1;
  if (regd^.Global_Count>regd^.Global_Total) then regd^.Global_Count:=regd^.Global_Total;

  if (regd^.tBlocos<1) or (regd^.tBlocos>32) then regd^.tBlocos:=1;
  if (regd^.iBlocos<1) then regd^.iBlocos:=1;
  if (regd^.iBlocos>regd^.tBlocos) then regd^.iBlocos:=regd^.tBlocos;

  for i1:=1 to regd^.tBlocos do
  begin
    with regd^.Bloco[i1] do
    begin
      if (btotal<1)  then btotal:=1;
      if (bRepeat<1) then bRepeat:=1;
      if (bRepeat>btotal) then bRepeat:=btotal;

      if (tPassos<0) or (tPassos>32) then tPassos:=0;
      if (iPassos<1) then iPassos:=1;
      if (iPassos>tPassos) then iPassos:=tPassos;
    end;

    for i2:=1 to regd^.Bloco[i1].tPassos do
      with regd^.Bloco[i1].Passo[i2] do
      begin
        if (pTotal<1) then pTotal:=1;
        if (pRepeat<1) then pRepeat:=1;
        if (pRepeat>pTotal) then pRepeat:=pTotal;
      end;
  end;

  auxr:=0;
  for i1:=1 to regd^.bloco[1].tPassos do
    with regd^.bloco[1].Passo[i1] do
    begin
      if not drv_sel then err1:=1
      else if (regd^.use_desejado and (not des_sel)) then err1:=2
      else
      begin
        if drv_sel then  // vou checar o arquivo drive
        begin
          if not reset_file(fl1,drv_name,true) then err1:=103
          else
          begin
            if not Ler_header(true,1,fl1, hd1,drv_name,tip1) then err1:=104
            else
            begin
              dur_file:=hd1^.np*hd1^.dt;
              auxr:=auxr+dur_file*pTotal;
              if hd1^.nc<>conf_system^.nc_da then
              begin
                s1:=drv_name;
                Limitar_Descricao(50,s1);
                mensagem_erro(3105,'Canais do Arquivo "'+s1+'"','Diferente do total configurado no Sistema (D/A).');
                err1:=105;
              end
              else
              begin
                if (abs(hd1^.freq_amo-conf_system^.freq_amost)>1e-3) then
                begin
                  str(hd1^.freq_amo:10:2,s1); TiraEspacos(s1);
                  str(conf_system^.freq_amost:10:2,s2); TiraEspacos(s2);
                  mensagem_erro(3105,'Freq. de Amostragem do Arquivo de Comando ('+s1+' Hz)','Diferente da configurada no Sistema ('+s2+' Hz).');
                  err1:=105;
                end
                else
                begin
                  ptBlc:=(32768 div hd1^.nc);
                  totbl:=((hd1^.np-1) div ptBlc); // vai de 0 a bloco-1

                  for i2 := 0 to totBl do
                  begin
                    if not ler_dados_tempo ( tip1, hd1, d1, i2, des_name, fl1,true) then err1:=106;
                    if err1<>0 then break;
                  end;
                end;
              end;
            end;
            close_file(fl1);
          end;
        end;

        if (des_sel) and (err1=0) then  // vou checar arquivos desejados
        begin
          if not reset_file(fl1,des_name,true) then err1:=107
          else
          begin
            if not Ler_header(true,1,fl1, hd1,des_name,tip1) then err1:=108
            else
            begin
              if hd1^.nc<>conf_system^.nc_ad then
              begin
                s1:=des_name;
                Limitar_Descricao(50,s1);
                mensagem_erro(3109,'Canais do Arquivo "'+s1+'"','Diferente do total configurado no Sistema (A/D).');
                err1:=109;
              end
              else
              begin
                if (abs(hd1^.freq_amo-conf_system^.freq_amost)>1e-3) then
                begin
                  str(hd1^.freq_amo:10:2,s1); TiraEspacos(s1);
                  str(conf_system^.freq_amost:10:2,s2); TiraEspacos(s2);
                  mensagem_erro(3105,'Freq. de Amostragem do Arquivo Desejado ('+s1+' Hz)','Diferente da configurada no Sistema ('+s2+' Hz).');
                  err1:=105;
                end
                else
                begin
                  ptBlc:=(32768 div hd1^.nc);
                  totbl:=((hd1^.np-1) div ptBlc); // vai de 0 a bloco-1

                  for i2 := 0 to totBl do
                  begin
                    if not ler_dados_tempo ( tip1, hd1, d1, i2, des_name, fl1,true) then err1:=110;
                    if err1<>0 then break;
                  end;
                end;
              end;
            end;
            close_file(fl1);
          end;
        end;
      end;

      if (err1 in [1,2]) then // err1>100 já foi dado aviso ao usuario
      begin
        str(i1:2,s1);
        case err1 of
          1:s1:='Favor definir o arquivo de drive do Passo '+s1;
          2:s1:='Favor definir o arquivo de referência do Passo '+s1;
        end;
        mensagem_erro(3000+err1,s1,'');
      end;
      if (err1>0) then break;
    end;

  regd^.bloco[1].dur_bloco:=auxr;

  Verificar_Reg_Durabilidade:=(err1=0);
  dispose(d1);
  dispose(hd1);
end;

//**************************************************************************************************
//**************************************************************************************************
procedure TPrepararDurabilidade.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if RegDur_Modificado then
    CanClose := confirmar_acao('Atenção!!! Parâmetros da Sequência de Durabilidade foram Modificados.','','Deseja ABANDONAR as Alterações?');
end;

//*****************************************************************************
procedure TPrepararDurabilidade.FormCreate(Sender: TObject);
const arr1:array[0..6] of integer = (34,229,44,44,229,49,54);
var i1:integer;
    s1:string;
begin
  left:=150;
  top:=80;

  for i1:=0 to 6 do tabelaArq.ColWidths[i1]:=arr1[i1];
  for i1:=1 to 32 do
  begin
    str(i1:5,s1);  TabelaArq.Cells[0,i1-1]:=s1;
  end;
end;

//*****************************************************************************
procedure TPrepararDurabilidade.Preparar_Janela;
begin

  with RegDur^ do
  begin
    CompararRef.Checked:=use_desejado;
    NumPasses.Value:=Global_Count;
    NumPasses.Maximum:=Global_Total;
    TotalPasses.Value:= Global_total;
    Descricao.Text:=equiv_desc;
    Unidade.Text:=equiv_unid;
    Relacao.Value:=equiv_k;
    ValInicial.Value:=equiv_ini;
  end;

  Atualizar_Tabela;

  RegDur_Modificado:=false;
end;

//******************************************************************************
procedure TPrepararDurabilidade.Atualizar_linha(aRow: integer);
var s1:string;
    i1:integer;
begin
  for i1:=1 to 6 do TabelaArq.cells[i1,aRow]:='';

  if (aRow)<RegDur^.Bloco[1].tPassos then
  begin
    with RegDur^.Bloco[1].Passo[aRow+1] do
    begin
      if drv_sel then
      begin
        if (pTotal<=0) then pTotal:=1;
        if (pRepeat<=0) then pRepeat:=0;
        if (pRepeat>pTotal) then pRepeat:=pTotal;

        s1:=drv_name;       Limitar_descricao(35,s1);    TabelaArq.Cells[1,aRow]:=s1;
        str(pRepeat:4,s1);                               TabelaArq.Cells[2,aRow]:=s1;
        str(pTotal:4,s1);                                TabelaArq.Cells[3,aRow]:=s1;

        if des_sel and RegDur^.use_desejado then
        begin
          s1:=des_name;       Limitar_descricao(35,s1);  TabelaArq.Cells[4,aRow]:=s1;
          str(toler:4,s1);                               TabelaArq.Cells[5,aRow]:=s1;
          if (acao>1) then acao:=1;
          
          TabelaArq.Cells[6,aRow]:=Tipo_Acao_durabilidade[acao];
        end;
      end;
    end;
  end
  else
  begin
   TabelaArq.Cells[1,aRow]:= ' -------------------------------------------------------------------------';
   TabelaArq.Cells[2,aRow]:= ' ------------';
   TabelaArq.Cells[3,aRow]:= ' ------------';
   TabelaArq.Cells[4,aRow]:= ' -------------------------------------------------------------------------';
   TabelaArq.Cells[5,aRow]:= ' ------------';
   TabelaArq.Cells[6,aRow]:= ' ------------';
  end;

end;

//******************************************************************************
procedure TPrepararDurabilidade.Atualizar_Proximo;
var i1:integer;
begin
  with RegDur.Bloco[1] do
  begin
    for i1 := 1 to tPassos do
      if (i1<iPassos) then Passo[i1].pRepeat:=Passo[i1].pTotal
      else if (i1>iPassos) then Passo[i1].pRepeat:=1;
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.Atualizar_Tabela;
var i1:integer;
begin
  pAtual.Value  :=regDur^.Bloco[1].iPassos;
  pAtual.Maximum:=regDur^.Bloco[1].TPassos;
  Atualizar_Proximo;

  for i1 := 0 to 31 do  Atualizar_Linha(i1);
end;

//******************************************************************************
function TPrepararDurabilidade.executar(opt1:byte): boolean;
var fname:string;
begin
{  if not Ler_arq_durabilidade(fname,regDur,get_fname) then exit;
  if not get_fname then fname:='';
 }

  new(regDur);
  if (opt1=0) then
  begin
    fname:='';
    inicializar_durab_reg(regDur);
  end
  else Ler_arq_durabilidade(fname,regDur,(opt1=1));

  ArqDurabilidade.Text:=fname;

  preparar_janela;

  ShowModal;

  if (ModalResult=MrOK) then gravar_Arq_durabilidade(1,'',regDur);

  dispose(regDur);

  executar:=(ModalResult=MrOK) ;
end;

//******************************************************************************
function TPrepararDurabilidade.Selecionar(var fname: string): boolean;
begin
  new(regDur);
  fname:= LastFilename[10];
  Selecionar := Ler_Arq_durabilidade(fname,regDur,true);
  dispose(regDur);
end;

//******************************************************************************
procedure TPrepararDurabilidade.SelArquivoDur(Sender: TObject);
var fname:string;
begin
  Ler_arq_durabilidade(fname,regDur,true);
  ArqDurabilidade.Text:=fname;
  Preparar_Janela;
end;

//******************************************************************************
procedure TPrepararDurabilidade.BtnOkClick(Sender: TObject);
var i1,err1:integer;
    s1:string;
begin
  // vou checar se selecionei todos os arquivos desejados- quando habilitado
  if CompararRef.Checked then
  begin
    with regDur^.Bloco[1] do
    begin
      err1:=0;
      for i1:= 1 to tPassos do
      begin
        if not Passo[i1].des_sel then err1:=i1;
        if (err1<>0) then break;
      end;

      if (err1>0) then
      begin
        str(err1:2,s1);
        mensagem_erro(8200,'Favor Definir o Arquivo Desejado do Passo '+s1+'.','');
        exit;
      end;
    end;
  end;

  if RegDur_Modificado then
  begin
    if confirmar_acao('Atenção!!! Parâmetros da Sequência de Durabilidade foram Modificados.','','Deseja ABANDONAR as Alterações?') then ModalResult:=MrOk;
  end
  else ModalResult:=MrOk;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqDrawCell(Sender: TObject; ACol,ARow: Integer; Rect: TRect; State: TGridDrawState);
var cl1:TColor;
begin
  if (State = [gdSelected]) or (ACol=0) then exit;
  if (ACol in [4,5,6]) and (not CompararRef.Checked)  then cl1:= clBtnFace else cl1:=clWindow;
  TabelaArq.Canvas.brush.Color:=cl1;
  TabelaArq.Canvas.TextRect(Rect,Rect.Left,Rect.Top,TabelaArq.Cells[aCol,aRow]);
end;

//******************************************************************************
procedure TPrepararDurabilidade.BtnSalvarComoClick(Sender: TObject);
begin
  gravar_Arq_durabilidade((Sender as TBitBtn).tag,ArqDurabilidade.Text,regDur);
  RegDur_Modificado:=false;
end;

//******************************************************************************
procedure TPrepararDurabilidade.CompararRefClick(Sender: TObject);
begin
  regDur^.use_desejado:=CompararRef.Checked;
  Atualizar_Tabela;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.Habilitar_Campos(aCol,ARow:integer);
var bool1:boolean;
begin
  with regDur^.Bloco[1] do
  begin
{    bool1:= ((Acol in [5]) and (not CompararRef.Checked)) or (ACol in [1,4,5]) or (ARow>=tPassos)
          or ((not passo[aRow+1].drv_sel) and (ACol in [2,3]))
          or ((not passo[aRow+1].des_sel) and (ACol in [5])) ;
    if bool1 then TabelaArq.Options:=TabelaArq.Options-[goediting]
    else TabelaArq.Options:=TabelaArq.Options+[goediting];       }


    bool1:=(ACol in [1,4,6]) or (ARow>=TPassos) or ((not passo[aRow+1].des_sel) and (ACol = 5)) ;


    if bool1 then TabelaArq.Options:=TabelaArq.Options-[goediting]
    else TabelaArq.Options:=TabelaArq.Options+[goediting];

    BtnInserir.Enabled:= (ARow<tPassos) and (tPassos>0);
    BtnRemover.Enabled:= (ARow<tPassos) and (tPassos>0);
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  AcertaValoresTabelaArq;//salva a cell atual
  habilitar_Campos(ACol,ARow);
end;

//******************************************************************************
procedure TPrepararDurabilidade.NumPassesValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  regDur^.Global_Count:=Value;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.pAtualValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  if (Value<1) then pAtual.Value:=1
  else
  begin
    if Value>pATual.Maximum then pAtual.Value:=pATual.Maximum
    else
    begin
      regDur^.Bloco[1].iPassos:=Value;
      with regDur.Bloco[1] do Passo[iPassos].pRepeat:=1;
      Atualizar_Tabela;
      RegDur_Modificado:=true;
    end;
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TotalPassesValueChanged(Sender: TObject; IsUpDown: Boolean;   Value: Variant);
begin
  NumPasses.Maximum:=Value;
  regDur^.Global_Total:=Value;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.DescricaoChange(Sender: TObject);
begin
  regDur^.equiv_desc:=descricao.Text;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.UnidadeChange(Sender: TObject);
begin
  regDur^.equiv_unid:=unidade.Text;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.RelacaoValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  regDur^.equiv_k:=Value;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.ValInicialValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
begin
  regDur^.equiv_ini:=value;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqEnter(Sender: TObject);
begin
  habilitar_Campos(TabelaArq.Col,TAbelaArq.Row);
end;

//******************************************************************************
procedure TPrepararDurabilidade.Modificar_Acao;
begin
  with regDur^.Bloco[1].Passo[TabelaArq.Row+1] do
  begin
    inc(acao);
    if acao>1 then acao:=0;
    TabelaArq.Cells[6,TabelaArq.Row]:=Tipo_Acao_durabilidade[acao];
  end;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.AcertaValoresTabelaArq;
var s1:string;
    i1:integer;
    tRow,tCol:integer;
begin
  tRow:=TabelaArq.Row;
  tCol:=TabelaArq.Col;
  if (not (tCol in [2,3,5])) then exit;

  with regDur^.Bloco[1] do
  begin
    if (tRow>tPassos) or ((tCol<4) and (not passo[tRow+1].drv_sel)) or ((tCol>3) and (not passo[tRow+1].des_sel))then exit;

    s1:=TabelaArq.Cells[tCol,tRow];
    Converte_string_inteiro(s1,i1);
    case tCol of
      2:begin                              // Num. repetições atual
          if i1>Passo[tRow+1].pTotal then i1:=Passo[tRow+1].pTotal;
          if (i1<1) then i1:=1;
          
          Passo[tRow+1].pRepeat:=i1;
          str(i1:4,s1);
          iPassos:=tRow+1;
          Atualizar_proximo;
        end;
      3:begin                           // Total de repetições
          Passo[tRow+1].pTotal:=i1;
          str(i1:4,s1);
          if Passo[tRow+1].pRepeat>i1 then
          begin
            Passo[tRow+1].pRepeat:=i1;
            TabelaArq.Cells[2,tRow]:=s1;
          end;
        end;
      5:begin // % tolerancia
          if i1<1 then i1:=1;
          if i1>100 then i1:=100;
          Passo[tRow+1].toler:=i1;
          str(i1:4,s1);
        end;
    end;
    TabelaArq.Cells[tCol,tRow]:=s1;
  end;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqKeyPress(Sender: TObject;var Key: Char);
var bool1:boolean;
begin
  if (key=#13) then
  begin
    case TabelaArq.Col of
      1:SelecionarArqDRI; // selecionar arquivo Drive
      4:SelecionarArqRSP; // Selecionar Arquivo RSP de referencia
      6:Modificar_acao;
      else AcertaValoresTabelaArq;
    end;
  end
  else
  begin
    if TabelaArq.Col in [2,3,5] then
    begin
      bool1:=false;
      if (key in ['0'..'9']) then
      begin
        if length(TabelaArq.cells[TabelaArq.col,TabelaArq.Row])>4 then bool1:=true
      end
      else
      begin
        if (ord(key)>31) then bool1:=true;
      end;

      if bool1 then
      begin
        key:=#0;
        beep;
      end;
    end;
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqDblClick(Sender: TObject);
begin
  case TabelaArq.Col of
    1:SelecionarArqDRI; // selecionar arquivo Drive
    4:SelecionarArqRSP; // Selecionar Arquivo RSP de Referencia
    6:Modificar_acao;
  end;

end;

//******************************************************************************
procedure TPrepararDurabilidade.SelecionarArqDRI;
var fname,s1:string;
    fl1:file;
    hd1:ptr_file_head;
    i1,err1:integer;
begin
  if TabelaArq.Row>0 then
    if (TabelaArq.Row)>regDur^.Bloco[1].tPassos then exit;

  OpenDialog1.Filter:='Arquivo de Comando (Drive)|*.DRI';
  OpenDialog1.FileName:='';
  if not OpenDialog1.execute then exit;

  fname:=PrepararDurabilidade.OpenDialog1.FileName;
  fname:=ChangeFileExt(fName,'.DRI');

  if reset_File(fl1,fName,true) then
  begin
    new(hd1);
    if ler_header(true,1,fl1,hd1,fname,i1) then
    begin
      err1:=0;
      with regDur^.Bloco[1].Passo[TabelaArq.Row+1] do
      begin
        if (hd1^.nc<>conf_system^.nc_da) then
        begin
          err1:=4;
          s1:='Número de Canais do Arquivo diferente do configurado no Sistema';
        end
        else
        begin

          drv_sel:=true;
          drv_name:=fname;
          drv_freq:=hd1^.freq_amo;
          drv_np:=hd1^.np;
          drv_nc:=hd1^.nc;

          if des_sel then
          begin
            if drv_np<>des_np then err1:=1
            else if drv_freq<>des_freq then err1:=2
            else if drv_nc<>des_nc then err1:=3;
            if err1>0 then
            begin
              des_sel:=false;
              with TabelaArq do Cells[4,Row]:='';
              case err1 of
                1:s1:='Duração';
                2:s1:='Freqüência de Amostragem';
                3:s1:='Número de canais';
              end;
              s1:=s1+' do Arquivo de Drive diferente do Desejado.';
            end;
          end;
        end;
      end;

      if (err1>0) then mensagem_erro(8200+err1,s1,'Favor Verificar os parâmetros.')
      else if (regDur^.Bloco[1].tPassos=TabelaArq.row) then
      begin
        regDur^.Bloco[1].tPassos:=TabelaArq.row+1;
//        pAtual.Maximum:=regDur^.Bloco[1].TPassos;
      end;
      pAtual.Minimum:= 1;
      pAtual.Maximum:= regDur^.Bloco[1].tPassos;
      if (pAtual.value=0) then pAtual.Value:=1;
      
      Atualizar_Linha(TabelaArq.Row);
      RegDur_Modificado:=(err1=0);

    end;
    dispose(hd1);
    close_file(fl1);
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.SelecionarArqRSP;
var fname,s1:string;
    fl1:file;
    hd1:ptr_file_head;
    i1,err1:integer;
begin
  if TabelaArq.Row>0 then
    if (TabelaArq.Row)>regDur^.Bloco[1].tPassos then exit;
  if not compararRef.Checked then exit;
  if not regDur^.Bloco[1].Passo[TabelaArq.Row+1].drv_sel then
  begin
    mensagem_erro(8201,'Por favor, Selecione o Arquivo de Drive primeiro .','');
    exit;
  end;

  OpenDialog1.FileName:='';
  OpenDialog1.Filter:='Arquivo Desejado|*.RSP';
  if not OpenDialog1.execute then exit;

  fname:=PrepararDurabilidade.OpenDialog1.FileName;
  fname:=ChangeFileExt(fName,'.RSP');

  if reset_File(fl1,fName,true) then
  begin
    new(hd1);
    if ler_header(true,1,fl1,hd1,fname,i1) then
    begin
      err1:=0;
      with regDur^.Bloco[1].Passo[TabelaArq.Row+1] do
      begin
        if drv_sel then
        begin
          if drv_np<>hd1^.np then err1:=1
          else if drv_freq<>hd1^.freq_amo then err1:=2
          else if conf_system^.nc_ad<>hd1^.nc then err1:=3;

          if err1>0 then
          begin
            des_sel:=false;
            case err1 of
              1:s1:='Duração do Arquivo de Drive diferente do Desejado.';
              2:s1:='Freqüência de Amostragem do Arquivo de Drive diferente do Desejado.';
              3:s1:='Número de Canais do Arquivo diferente do configurado no Sistema';
            end;
            mensagem_erro(8200,s1,'Favor Verificar os parâmetros.');
          end
          else
          begin
            des_sel:=true;
            des_name:=fname;
            des_freq:=hd1^.freq_amo;
            des_np:=hd1^.np;
            des_nc:=hd1^.nc;
          end;
        end;
      end;
      Atualizar_Linha(TabelaArq.Row);
      RegDur_Modificado:=(err1=0);
    end;
    dispose(hd1);
    close_file(fl1);
  end;
end;

//******************************************************************************
procedure TPrepararDurabilidade.BtnLimparClick(Sender: TObject);
begin
  if not confirmar_acao('Deseja Limpar a lista de Arquivos?','','') then exit;

  fillchar(regDur^.Bloco[1],sizeof(regDur^.Bloco[1]),0);
  regDur^.Bloco[1].iPassos:=1;
  regDur^.Bloco[1].bRepeat:=1;
  regDur^.Bloco[1].bTotal:=1;

  Atualizar_Tabela;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.BitBtn1Click(Sender: TObject);
begin
  if not confirmar_acao('Deseja Limpar o arquivo de Durabilidade?','','') then exit;
  Inicializar_durab_reg(regDur);
  Preparar_Janela;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.BtnInserirClick(Sender: TObject);
var s1:string;
    var i1:integer;
begin
  str(TabelaArq.row+1,s1);
  if not confirmar_acao('Deseja Inserir uma linha em Branco','','na Posição '+s1) then exit;

  with regDur^.Bloco[1] do
  begin
    for i1:=31 downto TabelaArq.row+1 do Passo[i1+1]:=Passo[i1];
    fillchar(Passo[TabelaArq.row+1],sizeof(Passo[TabelaArq.row+1]),0);

    if tPassos<32 then inc(tPassos);
  end;
  Atualizar_Tabela;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.BtnRemoverClick(Sender: TObject);
var s1:string;
    i1:integer;
begin
  with regDur^.Bloco[1] do
  begin
    if tPassos=0 then exit;

    str(TabelaArq.row+1,s1);
    if not confirmar_acao('Deseja Remover a linha '+s1,'','') then exit;
    for i1:= TabelaArq.row+1 to 31 do Passo[i1]:=Passo[i1+1];
    fillchar(Passo[32],sizeof(Passo[32]),0);

    dec(tPassos);
  end;
  Atualizar_Tabela;
  RegDur_Modificado:=true;
end;

//******************************************************************************
procedure TPrepararDurabilidade.TabelaArqExit(Sender: TObject);
begin
  AcertaValoresTabelaArq; //salva a cell atual
end;

end.
