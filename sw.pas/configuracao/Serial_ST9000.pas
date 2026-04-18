unit Serial_ST9000;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Serial_IO,Structure;

const
//**********************************************************************

// valores dos resitores que nao sao de precisao - mercedes, Ford ,Nielson: 99.318, 299.82, 691.88, 991.41
//  r_calib:array[1..4] of longint = (604000,200000,86600,60400);
//
// valores dos resitores de precisao - Volvo,  FIAT e Volkswagen : 100, 500, 1000, 2000
//  r_calib:array[1..4] of longint = (599880,119880,59880,29880);

  ST9000_calib:array[0..1,1..4] of longint = ((604000,200000,86600,60400),
                                              (599880,119880,59880,29880));

  ST9000_gain :array[0..1,1..8] of integer = ((202,405,5057,5779,6742,8092,9194,10115),
                                              (200,500,1000,2000,2500,4000,5000,10000));
  ST9000_excit:array[1..8] of single =  (0.25,0.50,1.00,2.00,3.00,5.00,7.50,10.0);


//*************************************************


type
  TSerialST9000 = class(TForm)
    BtnOk: TBitBtn;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    porta1: TComboBox;
    BtnDetectar1: TBitBtn;
    StatusCom1: TStaticText;
    BtnConfigurar: TBitBtn;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Porta2: TComboBox;
    BtnDetectar2: TBitBtn;
    StatusCom2: TStaticText;
    GroupBox3: TGroupBox;
    Label2: TLabel;
    Porta3: TComboBox;
    BtnDetectar3: TBitBtn;
    StatusCom3: TStaticText;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    Porta4: TComboBox;
    BtnDetectar4: TBitBtn;
    StatusCom4: TStaticText;
    Ganho1: TComboBox;
    Label4: TLabel;
    Label6: TLabel;
    Calibra1: TComboBox;
    Label7: TLabel;
    Ganho2: TComboBox;
    Label8: TLabel;
    Calibra2: TComboBox;
    Label9: TLabel;
    Ganho3: TComboBox;
    Label10: TLabel;
    Calibra3: TComboBox;
    Label11: TLabel;
    Ganho4: TComboBox;
    Label12: TLabel;
    Calibra4: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure PortaChange(Sender: TObject);
    procedure DetectarClick(Sender: TObject);
  private
    { Private declarations }


    procedure AtualizarSerial(n1:byte);


  public  { Public declarations }
    Total_Racks:integer;
    SerialRack:array [1..4] of TSerialIO;


    procedure Autobalance       (can1:integer; glb1:boolean);
    procedure Aplicar_Calibracao(can1,opt1: integer; glb1:boolean);
    function  calibrar_canais_auto(can1:byte; Global:boolean):boolean;


    procedure configurar_Canais_ST9000;

    procedure Detectar_Rack(n1:byte);
    procedure Fechar_Rack(n1:byte);

    procedure detectar_racks;
    procedure fechar_racks;
    function executar:boolean;

  end;

  function checa_canal(can1:integer; echo1:boolean):boolean;


var
  SerialST9000: TSerialST9000;

implementation

uses dialogos_uteis,rotinas_uteis, Rack_basicas, Checar_EscalaST9000,
  Controle_Aquisicao;

{$R *.DFM}



//********************************************************************
//

procedure TSerialST9000.detectar_racks;
var i1:integer;
begin
  Total_Racks:=0;
  for i1:=1 to 4 do
  begin
    if conf_ST9000^[i1].RackOk then Fechar_Rack(i1);
    Detectar_Rack(i1);
    if conf_ST9000^[i1].RackOk then inc(Total_Racks);
  end;
end;

procedure TSerialST9000.fechar_racks;
var i1:integer;
begin
  for i1:=1 to 4 do
    if conf_ST9000^[1].RackOk then Fechar_Rack(i1);
end;


function TSerialST9000.executar: boolean;
var i1:integer;
begin
  executar:=false;

  for i1:=1 to 4 do
    if (conf_ST9000^[i1].Porta_Serial<0) or (conf_ST9000^[i1].Porta_Serial>8) then conf_ST9000^[i1].Porta_Serial:=0;

  porta1.ItemIndex:=conf_ST9000^[1].Porta_Serial;
  porta2.ItemIndex:=conf_ST9000^[2].Porta_Serial;
  porta3.ItemIndex:=conf_ST9000^[3].Porta_Serial;
  porta4.ItemIndex:=conf_ST9000^[4].Porta_Serial;

  Ganho1.ItemIndex:=conf_ST9000^[1].tp_ganho;
  Ganho2.ItemIndex:=conf_ST9000^[2].tp_ganho;
  Ganho3.ItemIndex:=conf_ST9000^[3].tp_ganho;
  Ganho4.ItemIndex:=conf_ST9000^[4].tp_ganho;

  Calibra1.ItemIndex:= conf_ST9000^[1].tp_resist;
  Calibra2.ItemIndex:= conf_ST9000^[2].tp_resist;
  Calibra3.ItemIndex:= conf_ST9000^[3].tp_resist;
  Calibra4.ItemIndex:= conf_ST9000^[4].tp_resist;

  ShowModal;

  conf_ST9000^[1].Porta_Serial := porta1.ItemIndex;
  conf_ST9000^[2].Porta_Serial := porta2.ItemIndex;
  conf_ST9000^[3].Porta_Serial := porta3.ItemIndex;
  conf_ST9000^[4].Porta_Serial := porta4.ItemIndex;

  conf_ST9000^[1].tp_ganho := Ganho1.ItemIndex;
  conf_ST9000^[2].tp_ganho := Ganho2.ItemIndex;
  conf_ST9000^[3].tp_ganho := Ganho3.ItemIndex;
  conf_ST9000^[4].tp_ganho := Ganho4.ItemIndex;

  conf_ST9000^[1].tp_resist := Calibra1.ItemIndex;
  conf_ST9000^[2].tp_resist := Calibra2.ItemIndex;
  conf_ST9000^[3].tp_resist := Calibra3.ItemIndex;
  conf_ST9000^[4].tp_resist := Calibra4.ItemIndex;

  executar:=true;

end;

//********************************************************************
//

procedure TSerialST9000.Detectar_Rack(n1: byte);
begin
  with conf_ST9000^[n1] do
  begin
    if not RackOk then
    begin
      if SerialRack[n1].CreateRegCOMM(conf_ST9000^[n1].porta_serial,0,9600,8,2,1) then
      begin
        if SerialRack[n1].OpenConnection then
        begin
          if SerialRack[n1].ST9000_rack_conect then
            if SerialRack[n1].get_rack_config(n1) then
              if SerialRack[n1].ST9000_Remoto_Local(true) then RackOk:=true;

          if not RackOk then Fechar_Rack(n1);
        end
        else SerialRack[n1].DestroyRegCOMM;
      end;
    end;
  end;
  AtualizarSerial(n1);
end;

//********************************************************************
//

procedure TSerialST9000.FormCreate(Sender: TObject);
var i1:integer;
begin
  top:=100;
  left:=100;

//  Total_Racks:=0;
//  Total_Canais:=0;

  for i1:=1 to 4 do Application.CreateForm(TSerialIO, SerialRack[i1]);


end;


//********************************************************************
//
procedure TSerialST9000.Fechar_Rack(n1:byte);
begin
  SerialRack[n1].ST9000_Remoto_Local(false);
  SerialRack[n1].CloseConnection;
  SerialRack[n1].DestroyRegCOMM;

  conf_ST9000^[n1].RackOk:=false;

  AtualizarSerial(n1);
end;

//********************************************************************
//

procedure TSerialST9000.PortaChange(Sender: TObject);
var i1,n1,p1:integer;
begin

  n1:= (Sender as TComboBox).tag;
  p1:= (Sender as TComboBox).itemindex;

  if p1>0 then
  begin
    for i1:=1 to 4 do
      if (conf_ST9000^[i1].Porta_Serial=p1) and (i1<>n1) then
      begin
        mensagem_Erro(1400,'Serial Selecionada já está atribuida a outro Rack.','Selecione outra.');
        (Sender as TComboBox).itemindex:=conf_ST9000^[n1].Porta_Serial;
        exit;
      end;
  end;

  if conf_ST9000^[n1].RackOk then Fechar_Rack(n1);
  conf_ST9000^[n1].Porta_Serial:=p1;
  
   Detectar_Rack(n1);
   
end;

//********************************************************************
//

procedure TSerialST9000.DetectarClick(Sender: TObject);
var n1:integer;
begin
  n1:=(Sender as TBitBtn).tag;

  if conf_ST9000^[n1].RackOk then Fechar_Rack(n1)
  else Detectar_Rack(n1);

end;


//********************************************************************
//
procedure TSerialST9000.AtualizarSerial(n1: byte);
const
  arr_desc1:array [false..true] of string[12] = ('Desconectado','Conectado');
  arr_desc2:array [false..true] of string[12] = ('Conectar','Desconectar');
  arr_cl:array[false..true] of TColor = (clBtnFace,clLime);
begin

  case n1 of
    1:begin
        StatusCom1.Color:=arr_cl[conf_ST9000^[n1].RackOk];
        StatusCom1.Caption:=arr_desc1[conf_ST9000^[n1].RackOk];
        BtnDetectar1.Caption:=arr_desc2[conf_ST9000^[n1].RackOk];
      end;
    2:begin
        StatusCom2.Color:=arr_cl[conf_ST9000^[n1].RackOk];
        StatusCom2.Caption:=arr_desc1[conf_ST9000^[n1].RackOk];
        BtnDetectar2.Caption:=arr_desc2[conf_ST9000^[n1].RackOk];
      end;
    3:begin
        StatusCom3.Color:=arr_cl[conf_ST9000^[n1].RackOk];
        StatusCom3.Caption:=arr_desc1[conf_ST9000^[n1].RackOk];
        BtnDetectar3.Caption:=arr_desc2[conf_ST9000^[n1].RackOk];
      end;
    4:begin
        StatusCom4.Color:=arr_cl[conf_ST9000^[n1].RackOk];
        StatusCom4.Caption:=arr_desc1[conf_ST9000^[n1].RackOk];
        BtnDetectar4.Caption:=arr_desc2[conf_ST9000^[n1].RackOk];
      end;
  end;
end;


//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
//&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&
//********************************************************************
//********************************************************************
//
//  OK
//
//********************************************************************
//********************************************************************

function checa_canal(can1:integer; echo1:boolean):boolean;
begin
  Checa_Canal:=false;
  if (can1=0) or (can1>MAX_CANAIS_AD) then exit;
  with conf_system^.canais_ad[can1] do
  begin
    if ativo and (not bloq_remoto) and (canal.nRack_ass>0) and (canal.tipo_modulo=10) then checa_canal:=true
    else
    begin
      if echo1 and bloq_remoto then mensagem_Erro(2010,'Canal Bloqueado na configuracao.', '');
      Checa_canal:=false;
    end;
  end;
end;


//********************************************************************
//********************************************************************

procedure TSerialST9000.Autobalance(can1:integer; glb1:boolean);
var i1:integer;
begin
  if not glb1 then
  begin
    if checa_canal(can1,true) then
    begin
      with conf_system^.canais_ad[can1] do
        SerialRack[canal.nRack_ass].ST9000_AutoBalance(canal_1);
    end;
  end
  else
  begin
    for i1:=1 to MAX_CANAIS_AD do
      if checa_canal(i1,false) then
      begin
        with conf_system^.canais_ad[i1] do
          SerialRack[ canal.nRack_ass ].ST9000_AutoBalance(canal_1);
      end;
  end;
end;


//********************************************************************
//********************************************************************
//
procedure TSerialST9000.Aplicar_Calibracao(can1,opt1: integer; glb1:boolean);
var i1:integer;
begin
  if not Glb1 then
  begin
    if checa_canal(can1,true) then
    begin
      with conf_system^.canais_ad[can1] do
      begin
        SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,opt1);
        calib_ativa:=opt1;
      end;
    end;
  end
  else
  begin
    for i1:=1 to MAX_CANAIS_AD do
    begin
      if checa_canal(i1,false) then
      begin
        with conf_system^.canais_ad[i1] do
        begin
          SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,opt1);
          calib_ativa:=opt1;
        end;
      end;
    end;
  end;
end;

//********************************************************************
//
procedure TSerialST9000.configurar_Canais_ST9000;
var i1:integer;
begin
  for i1:=1 to MAX_CANAIS_AD do
  begin
    with conf_system^.canais_ad[i1] do
    begin
      if (canal.nRack_ass>0) and (canal.tipo_modulo=10) then
      begin
        SerialRack[canal.nRack_ass].ST9000_Configurar_Canal(i1);
      end;
    end;
  end;
end;



//********************************************************************
//********************************************************************

function TSerialST9000.calibrar_canais_auto(can1:byte; Global:boolean):boolean;  {desabilita,is_global,board_present:boolean;}
{                                chn1:byte; var calib_ok:bool_arr128):boolean;}
var
  bool1:boolean;
  i1,i2,totp,rk0,cn0:integer;
  min_v,max_v:double_arr128;
  vet1:single_arr128;
  r1:single;
  s1,s2:string;

begin
//   EmCalibracao:=true;
  calibrar_canais_auto:=false;

  totp:=5;
  if Global then
  begin
    for i1:=1 to MAX_CANAIS_AD do
    begin
      min_v[i1]:=0;
      max_v[i1]:=0;
      if checa_canal(i1,false) then
      begin
        with conf_system^.canais_ad[i1] do
        begin
          SerialST9000.SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,0);  // cancela cal
          delay_joao(50);
          SerialST9000.SerialRack[canal.nRack_ass].ST9000_AutoBalance(canal_1);  // autobal
        end;
      end;
    end;
    delay_joao(2000);

    bool1:=true;
    if bool1 then
    begin
      for i1:=1 to MAX_CANAIS_AD do
      begin
        if checa_canal(i1,false) then
        begin
          with conf_system^.canais_ad[i1] do
          begin
            if not SerialST9000.SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,1) then  // cal +
            begin
              bool1:=false;
              break;
            end;
          end;
        end;
      end;
    end;

    if bool1 then
    begin
      delay_joao(50);
      for i1:=1 to totp do  // media de totp pontos
      begin
        ControleAquisicao.Ler_dados_AD(vet1);  //ler_dados(vet1) then
        for i2:=1 to MAX_CANAIS_AD do max_v[i2]:=max_v[i2]+vet1[i2];
        delay_joao(10);
      end;

      if bool1 then
      begin
        for i1:=1 to MAX_CANAIS_AD do
        begin
          if checa_canal(i1,false) then
          begin
            with conf_system^.canais_ad[i1] do
            begin
              if not SerialST9000.SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,2) then  // cal -
              begin
                bool1:=false;
                break;
              end;
            end;
          end;
        end;
      end;
    end;

    if bool1 then
    begin
      delay_joao(50);
      for i1:=1 to totp do
      begin
        ControleAquisicao.Ler_dados_AD(vet1);  //ler_dados(vet1) then
        for i2:=1 to MAX_CANAIS_AD do min_v[i2]:=min_v[i2]+vet1[i2];
        delay_joao(10);
      end;

      if bool1 then
      begin
        for i1:=1 to MAX_CANAIS_AD do
        begin
          if checa_canal(i1,false) then
          begin
            with conf_system^.canais_ad[i1] do
            begin
              if not SerialST9000.SerialRack[canal.nRack_ass].ST9000_Calibracao(canal_1,0) then  // cancela cal
              begin
                bool1:=false;
                break;
              end;
            end;
          end;
        end;
      end;
    end;

    if bool1 then
    begin
      for i1:=1 to MAX_CANAIS_AD do
      begin
        if checa_canal(i1,false) then
        begin
          min_v[i1]:=10*min_v[i1]/totp;      // valor em Volts
          max_v[i1]:=10*max_v[i1]/totp;      // valor em Volts


          with conf_system^.canais_ad[i1].canal do
          begin
            str(nRack_ass:2,s1);
            str(conf_system^.canais_ad[i1].canal_1:2,s2);
            gage_ok:=false;

            if (abs(min_v[i1])>9.5) or (abs(max_v[i1])>9.5) then
              mensagem_erro(778,'Rack '+s1+' - Canal '+s2+' está com Valor Saturado.','')
            else
            begin
              if abs(max_v[i1]-min_v[i1])>0.5 then
              begin

                r1:=rgage/(c_bridge[bridge]*gage_factor0*
                          (rgage+ST9000_calib[conf_ST9000^[nRack_ass].tp_resist,nResCalib]))*1e6;
                r1:=r1*conv_factor;

                escala_v10:=r1*10/((max_v[i1]-min_v[i1])/2);
                gage_ok:=checarEscala.executar(i1,false);
              end
              else Mensagem_erro(889,'Rack '+s1+' - Canal '+s2+' com Valores de Calibracao muito baixos.','');
            end;
          end;
        end;
      end;
    end
    else mensagem_erro(502,'Erro na Calibração dos Canais.','');
  end
  else
  begin
    if not checa_canal(can1,true) then exit;

    rk0:=conf_system^.canais_ad[can1].canal.nRack_ass;
    cn0:=conf_system^.canais_ad[can1].canal_1;

    bool1 := SerialST9000.SerialRack[rk0].ST9000_Calibracao(cn0,0);  // cancela cal

    if bool1 then
    begin
      delay_joao(50);
      SerialST9000.SerialRack[Rk0].ST9000_AutoBalance(cn0);  // autobal
      delay_joao(500);
    end;

    if bool1 then
    begin
      min_v[1]:=0;
      max_v[1]:=0;
      bool1 := SerialST9000.SerialRack[rk0].ST9000_Calibracao(cn0,1);  // cal +
    end;

    if bool1 then
    begin
      delay_joao(50);
      for i1:=1 to totp do
      begin
        ControleAquisicao.Ler_dados_AD(vet1);  //ler_dados(vet1) then
        max_v[1]:=max_v[1]+vet1[can1];
        delay_joao(1);
      end;
      bool1 := SerialST9000.SerialRack[Rk0].ST9000_Calibracao(cn0,2);  // cal -
    end;

    if bool1 then
    begin
      delay_joao(50);
      for i1:=1 to totp do
      begin
        ControleAquisicao.Ler_dados_AD(vet1);  //ler_dados(vet1) then
        min_v[1]:=min_v[1]+vet1[can1];
        delay_joao(1);
      end;
      bool1 := SerialST9000.SerialRack[rk0].ST9000_Calibracao(cn0,0);  // Cancela cal
    end;

    if bool1 then
    begin
      min_v[1]:=10*min_v[1]/totp;  // valor em Volts
      max_v[1]:=10*max_v[1]/totp;  // valor em Volts

      str(Rk0:2,s1);
      str(cn0:2,s2);

      with conf_system^.canais_ad[can1].canal do
      begin
        gage_ok:=false;

        if (abs(min_v[1])>9.5) or (abs(max_v[1])>9.5) then
          mensagem_erro(778,'Rack '+s1+' - Canal '+s2+' está com Valor Saturado.','')
        else
        begin
          if abs(max_v[1]-min_v[1])>0.5 then
          begin                                             
            r1:=rgage/(c_bridge[bridge]*gage_factor0*
                      (rgage+ST9000_calib[conf_ST9000^[nRack_ass].tp_resist,nResCalib]))*1e6;

            r1:=r1*conv_factor;

            escala_v10:=r1*10/((max_v[1]-min_v[1])/2);
            gage_ok:=checarEscala.executar(can1,false);
            calibrar_canais_auto:=gage_ok;
          end
          else Mensagem_erro(889,'Rack '+s1+' - Canal '+s2+' com Valores de Calibracao muito baixos.','');
        end;
      end;
    end
    else mensagem_erro(502,'Erro na Calibração do Canal.','');
  end;

  Calibrar_Canais_Auto:=bool1;
end;





end.
