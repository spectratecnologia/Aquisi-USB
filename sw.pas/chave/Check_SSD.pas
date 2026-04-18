unit Check_SSD;

interface

function inicializar_SSD:boolean;
function Status_SSD:boolean;


implementation

uses dialogos_uteis,SproMeps,Structure,SysUtils, file_io;

var  thePacket : RB_SPRO_APIPACKET;
     DevID:word;
     chave_ok:boolean;



function Inicializar_SSD:boolean;
var status:integer;
    data,data1,dataAccessCode : WORD;
    auxi:integer;

    d_atual:integer;
    d1,d2,d3:word;
    dt1:TDateTime;

    fh:file;

begin
  if Sem_Chave then
  begin
    case usuario of
      51:begin  //  so para MWM
           tipo_sistema:=2;
           Com_Hardware:=true;
           Com_Fat2Mat:=false;
           Inicializar_SSD:=true;

         end;
      52:begin      // em conjunto com o rpc8
           if reset_file(fh,'c:\rpc8\rpc8.ovr',false) then
           begin
             close_file(fh);
             if reset_file(fh,'c:\arquivos de programas\spectra tecnologia\aquisi mi\winrt\winrt.inf',false) then
             begin
               close_file(fh);
               tipo_sistema:=2;
               Com_Hardware:=false;
               Com_Fat2Mat:=false;
               Inicializar_SSD:=true;
             end;
           end;
         end;
      else
      begin
        tipo_sistema:=1;  // RPC
//        tipo_sistema:=2;  // Aquisi
        Com_Hardware:=true;
        Com_Fat2Mat:=true;
        Inicializar_SSD:=true;
      end;
    end;

    exit;
  end;

  if em_desenvolvimento then
  begin
    Inicializar_SSD:=true;
                   Com_Hardware:=true;
                   com_Fat2Mat:=true;
                   Tipo_sistema:=1;

    exit;
  end;
   { Initialize the driver }

   DevID:=$F655;
   status:=SproInitialize(@thePacket);

   if status=0 then
   begin
     status := SproFindFirstUnit(@thePacket, DevID);

     if status=0 then
     begin
        status := SproExtendedRead(@thePacket, 12 , data, dataAccessCode);       // tipo de program

        if status=0 then
        begin
          status := SproExtendedRead(@thePacket, 13 , data1, dataAccessCode);    // cliente

//          data:=100;    //*******************************************************  para testes

          auxi:=data div 100;      // 1xx - RPCPC  ; 2xx - Aquisi
          if auxi=0 then status:=1
          else
          begin
            Tipo_sistema:=auxi;
            auxi:= data mod 100;

           // auxi:=0;

            case auxi of
              0 :begin  // completo
                   Com_Hardware:=true;
                 end;
              1:begin  // completo sem fat2mat
                   com_Hardware:=true;
                   Com_Fat2Mat:=false;
                 end;
              10,
              30,31,32,33            // mercedes
              :begin  // playback/(sem aquisicao) com fat2mat
                   Com_Hardware:=false;
                 end;
              11:begin  // playback/(sem aquisicao) sem fat2mat
                   Com_Hardware:=false;
                   com_Fat2Mat:=false;
                 end;
              40,      // aquisicao Fiat em demonstracao com Severidade - 240=$f0
              50:begin // aquisicao GM

                  // datas para teste da data
                  if status=0 then status := SproExtendedRead(@thePacket, 14 , d1, dataAccessCode);   // Data de Programação
                  if status=0 then status := SproExtendedRead(@thePacket, 15 , d2, dataAccessCode);   // Data limite
                  if status=0 then
                  begin
                    status := SproExtendedRead(@thePacket, 16 , d3, dataAccessCode);                  // Última data de Acesso
                    if (status=0) then
                    begin
                      dt1:=date;        // 37797 - 25/06/2003
                      d_atual:=round(dt1);
                      status := SproWrite(@thePacket, $6b19, 16 , d_atual, dataAccessCode);
                    end;
                  end;

                  if d2>0 then  // tenho data limite programada
                  begin
                    if (d_atual>d2) then status:=100 // data limite expirou
                    else

                  end;


                  if (d2<d_atual) then status:=902; // expirou limite
                  if (d3>d_atual) then status:=903; // data atual anterior ao último acesso (pode ter mudado a data do PC)

                  Com_Hardware:=true;

                 end;
              else status:=1;
            end;
            usuario:=data1;
          end;
        end;
     end;
   end;

  chave_ok:=(status=0);

  Inicializar_SSD:= (Status=0);

end;


function Status_SSD:boolean;
var status:integer;
    data, dataAccessCode : WORD;
    fh:file;
begin
  status:=100;
  if em_desenvolvimento or Sem_Chave then
  begin
    case usuario of
      51:Status:=0;  //  so para MWM
      52:begin      // em conjunto com o rpc8
           if reset_file(fh,'c:\rpc8\rpc8.ovr',false) then
           begin
             close_file(fh);
             if reset_file(fh,'c:\arquivos de programas\spectra tecnologia\aquisi mi\winrt\winrt.inf',false) then
             begin
               close_file(fh);
               Status:=0;
             end;
           end;
         end;
      else Status:=0;
    end;
  end
  else
  begin
    if not chave_ok then status:=-1
    else
    begin
      status := SproExtendedRead(@thePacket, 12, data, dataAccessCode);


  {    if status=0 then
        if data<>$2001 then status:=-1;}
    end;
  end;

  if status<>0 then
  begin
    mensagem_erro(status,'Erro acessando Chave de Proteção do sistema.',
                         'Verifique se a mesma está instalada na porta paralela.');

{    status := SproExtendedRead(@thePacket, $18, data, dataAccessCode);
    if status=0 then
      if data<>$2001 then status:=-1;
    if status<>0 then
    begin
      mensagem_erro(status,'Erro acessando Chave de Proteção do sistema.',
                           'Copia nao autorizada do Programa.');
    end;}
//    halt;
  end;

  Status_SSD:= (status=0);
end;


end.


procedure ler_gravar_SSD(var user1:byte; var data_lim:word; nova_data:word; gravar:boolean);
var
  status:integer;
  d1,d2,dataAccessCode : WORD;

  thePacket : RB_SPRO_APIPACKET;
  DevID:word;

begin
  { Initialize the driver }

  DevID:=$F655;
  status:=SproInitialize(@thePacket);

  if status=0 then
  begin
    status := SproFindFirstUnit(@thePacket, DevID);

    if status=0 then
    begin
      status := SproExtendedRead(@thePacket, 13 , d1, dataAccessCode);               // cliente
      if status=0 then user1:=d1;  // descubro username pelo hardlock
    end;


    if status=0 then status := SproExtendedRead(@thePacket, 15 , d2, dataAccessCode);                  // Data Limite

    if status=0 then
    begin
      if gravar then
      begin
        if status=0 then status := SproWrite(@thePacket, $6b19, 15 , nova_data, dataAccessCode);     // sobrescrevendo data limite
      end
      else data_lim:=d2;
    end
    
  end;

end;


// ###################### Status da Chave #################################
 function StatusDesc(status: WORD): string;
begin
   case (status and $FF) of
       SP_SUCCESS                  : result := '0 - Success';
       SP_INVALID_FUNCTION_CODE    : result := '1 - Invalid Function Code';
       SP_INVALID_PACKET           : result := '2 - Invalid Packet';
       SP_UNIT_NOT_FOUND           : result := '3 - Unit Not Found';
       SP_ACCESS_DENIED            : result := '4 - Access Denied';
       SP_INVALID_MEMORY_ADDRESS   : result := '5 - Invalid Memory Address';
       SP_INVALID_ACCESS_CODE      : result := '6 - Invalid Access Code';
       SP_PORT_IS_BUSY             : result := '7 - Port Is Busy';
       SP_WRITE_NOT_READY          : result := '8 - Write Not Ready';
       SP_NO_PORT_FOUND            : result := '9 - No Port Found';
       SP_ALREADY_ZERO             : result := '10 - Already Zero';
       SP_DRIVER_OPEN_ERROR        : result := '11 - Error Opening the Driver';
       SP_DRIVER_NOT_INSTALLED     : result := '12 - System Driver Not Installed';
       SP_IO_COMMUNICATIONS_ERROR  : result := '13 - Communiction Error';
       SP_PACKET_TOO_SMALL         : result := '15 - Packet Size Too Small';
       SP_INVALID_PARAMETER        : result := '16 - Invalid Parameter';
       SP_MEM_ACCESS_ERROR         : result := '17 - Error Accessing Memory';
       SP_VERSION_NOT_SUPPORTED    : result := '18 - Invalid Driver Version';
       SP_OS_NOT_SUPPORTED         : result := '19 - Invalid Operating System';
       SP_QUERY_TOO_LONG           : result := '20 - Query String Too Long';
       SP_INVALID_COMMAND          : result := '21 - Invalid Command';
       SP_MEM_ALIGNMENT_ERROR      : result := '29 - Memory Allignment Error';
       SP_DRIVER_IS_BUSY           : result := '30 - Driver is Busy';
       SP_PORT_ALLOCATION_FAILURE  : result := '31 - Cannot Allocate Port';
       SP_PORT_RELEASE_FAILURE     : result := '32 - Canot Deallocate Port';
       SP_ACQUIRE_PORT_TIMEOUT     : result := '39 - Timed out Wating for Port';
       SP_SIGNAL_NOT_SUPPORTED     : result := '42 - Signal Not Supported';
       SP_UNKNOWN_MACHINE          : result := '44 - Machine Type Unknown';
       SP_SYS_API_ERROR            : result := '45 - System API Error';
       SP_UNIT_IS_BUSY             : result := '46 - Unit Busy';
       SP_INVALID_PORT_TYPE        : result := '47 - Invalid Port Type';
       SP_INVALID_MACH_TYPE        : result := '48 - Invalid Machine Type';
       SP_INVALID_IRQ_MASK         : result := '49 - Invalid IRQ Mask';
       SP_INVALID_CONT_METHOD      : result := '50 - Contention Method Invalid';
       SP_INVALID_PORT_FLAGS       : result := '51 - Invalid Port Flags';
       SP_INVALID_OS_TYPE          : result := '53 - Invalid OS Type';
       SP_INVALID_ROUTER_FLGS      : result := '56 - Invalid Router Flags';
       SP_INIT_NOT_CALLED          : result := '57 - Must Call Init First';
       SP_DRVR_TYPE_NOT_SUPPORTED  : result := '58 - Dirver Type Invalid';
       SP_FAIL_ON_DRIVER_COMM      : result := '59 - Driver Communication Failed ';
   else
       result := IntToStr(status and $FF) + ' - Internal Error';
   end;
end;

procedure TMainForm.Check_SSD;
const  DevID = $F655;
var
  status,dado : WORD;
  address:integer;
begin
    status := SproFindFirstUnit(@thePacket, DevID);

    MessageDlg(StatusDesc(status),mtError, [mbOK], 0);
    try
    address := $0C;
    status := SproRead(@thePacket, address, dado);
    except
    on EConvertError do
       MessageDlg('Invalid hex number!  Valid range for Cell Number is 00-3F.',
                   mtError, [mbOK], 0);
    end;
    if dado=$5555 then  MessageDlg('Key Ok!!!',
                   mtInformation	, [mbOK], 0)

    else  MessageDlg('Key Error!!!!',
                   mtError, [mbOK], 0);

end;
