unit uMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, OleServer, catman_TLB, StdCtrls;

type
  TForm1 = class(TForm)
    Button3: TButton;
    catman: TcatInterface;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  Param : variant;
begin
  catman.ShowDialog(0);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  catman.ShowDialog(3);
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  i,j,IOChan, DevID, Source, HWType, HWSlot, HWSubSlot, ScaleType : Integer;
  Port, Bit, Signal, SRGroup, dt : Integer;
  Formula : string;

begin

//Public Const TYPE_MGCPLUS := 2000;
//Public Const PORT_TCPIP := 100;

//Clear any existing I/O definition
catman.IO.Clear();

{Create the device - since this will be the first (and only) device it
'will be addressed via Index 1 in all subsequent functions requiring a device
'index. The name specified (MyMGC) is of no concern in this example. Observe that
'many parameters are 0 (of no concern for TCPIP port). We use a receive buffer of
'16000 Bytes, a timeout of 5000 ms and a sample rate of 1200 Hz.}
//catman.IO.CreateDevice ('MyMGC', 2000, 100, 0, 0, 0, 0, 16000, '192.168.0.134', 5000, 1200);

catman.IO.CreateDevice ('MyMGC', 2000, 200, 0, 0, 0, 0, 16000, 'CP42p11317', 5000, 1200);

//Tip: the samplerate can be changed at any later stage via IO.SetDeviceProperty.

i:=Catman.LastError;

catman.IO.AutoConnect(0);
i:=Catman.LastError;

//As a first I/O channel (1) we create a time channel


(*
IOChan := 1;
Source := -1; //Time channel
HWType := 0; //Analog input
HWSlot := 3; //2 + Device index
HWSubSlot := 0; //No concern
Port := 0; //No concern
Bit := 0; //No concern
Signal := 0; //No concern
ScaleType := 1; //s (seconds)
SRGroup := 0; //First samplerate group (we only have one: the 1200 Hz group)
dt := 0; //No concern
Formula := ''; //No concern

 
catman.IO.ConnectChannel (IOChan, Source, HWType, HWSlot, HWSubSlot, Port, Bit, Signal, ScaleType, SRGroup, dt, Formula);

//Now we connect the following 16 I/O channels to the 2 x 8 hardware channels
//of the two ML801 boards


IOChan := 1;
Source := 1 ;//'Device No. 1
HWType := 0;// 'Analog input
Port := 0;// 'No concern
Bit := 0 ;//'No concern
Signal := 1 ;//'NET signal (i.e. consider tare buffers)
ScaleType := 0;// 'Engineering units
SRGroup := 0;// 'Belongs to first samplerate group (we only have one: the 1200 Hz group)
dt := 0;// //'No concern
Formula := '';// 'No concern

For i := 1 To 2 do
begin
 HWSlot := i;
 For j := 1 To 8 do
 begin
  IOChan := IOChan + 1;
  HWSubSlot := j;
  catman.IO.ConnectChannel (IOChan, Source, HWType, HWSlot, HWSubSlot, Port, Bit, Signal, ScaleType, SRGroup, dt, Formula);
  //It's a good idea to provide a name for our channels
  catman.IO.SetChannelProperty (IOChan, 1, 'ML801_' + IntToStr(i) + '_CH_' + IntToStr(j));
 end;
end;


//Finally we activate our newly created I/O channels for data acquisition. This is
//important, since only active channels participate in DAQ!
For i := 1 To 17 do
 catman.IO.SetChannelProperty (i, 0, true);

*)
//Of course we can save our I/O definition for later use
catman.IO.SaveDefinition (ExtractFilePath(Application.ExeName) + 'MYFIRSTIODEF.IOD');


end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  catman.Disconnect();
end;

end.
