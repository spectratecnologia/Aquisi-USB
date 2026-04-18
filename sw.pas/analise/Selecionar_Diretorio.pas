unit Selecionar_Diretorio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, FileCtrl;

type
  TSelecionarDiretorio = class(TForm)
    DriveList: TDriveComboBox;
    DirList: TDirectoryListBox;
    BtnOk: TBitBtn;
    BitBtn2: TBitBtn;
    FileList: TFileListBox;
    procedure DriveListChange(Sender: TObject);
    procedure DirListChange(Sender: TObject);
  private
    { Private declarations }
  public
    function executar:boolean;
  end;

var
  SelecionarDiretorio: TSelecionarDiretorio;

implementation

{$R *.DFM}

{ TSelecionarDiretorio }

function TSelecionarDiretorio.executar: boolean;
var sv1:string;

begin
  sv1:=DirList.Directory;
  ShowModal;
  if ModalResult<>MrOk then DirList.Directory:=sv1;
  executar:=ModalResult=MrOk;
end;

procedure TSelecionarDiretorio.DriveListChange(Sender: TObject);
begin
  DirList.Drive:=DriveList.Drive;
end;

procedure TSelecionarDiretorio.DirListChange(Sender: TObject);
begin
  FileList.Drive:=DirList.Drive;
  FileList.Directory:=DirList.Directory;
end;

end.
