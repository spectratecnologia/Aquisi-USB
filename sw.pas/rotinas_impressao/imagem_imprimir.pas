unit Imagem_imprimir;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus,Printers, ExtCtrls, StdCtrls, Buttons,Clipbrd;

type
  TImagemImprimir = class(TForm)
    PrinterSetupDialog1: TPrinterSetupDialog;
    PrintDialog1: TPrintDialog;
    Image1: TImage;
    Image2: TImage;
    procedure Print1Click(Sender:TObject);
    procedure PrintSetup1Click(Sender:TObject);
    procedure Exit1Click(Sender:TObject);
  private
    { Private declarations }
  public
    procedure PrintDocument(Sender: TObject);
    procedure contorno;
    procedure imagem_centro;
    procedure contorno_paisagem;
    procedure Imagem_paisagem;

  end;

var
  ImagemImprimir: TImagemImprimir;

implementation

uses Janela_grafico;


{$R *.DFM}
procedure TImagemImprimir.Print1Click(Sender: TObject);
begin
   PrintDocument(sender);
end;

procedure TImagemImprimir.PrintSetup1Click(Sender: TObject);
begin
  PrinterSetupDialog1.Execute;
end;

procedure TImagemImprimir.Exit1Click(Sender: TObject);
begin
  Halt;
end;

procedure TImagemImprimir.contorno;
begin
  with printer.canvas do
  begin
    Pen.Style:=psSolid;
    Pen.Width:=10;
    Moveto(0,0);
    Lineto(4799,0);
    Lineto(4799,6323);
    Lineto(0,6323);
    Lineto(0,0);
    Pen.width:=5;
    Moveto(0,1000);
    Lineto(4799,1000);
    Moveto(1000,0);
    Lineto(1000,1000);
    Pen.style:=psDashdot;
    Pen.Color:=clblack;
    Moveto(3799,0);
    Lineto(3799,1000);
    Pen.Style:=psSolid;
    Moveto(1000,400);
    Lineto(4799,400);
    Moveto(3799,700);
    Lineto(4799,700);
    Font.Size:=16;
    Font.Name:='Arial';
    TextOut(1430,50,'RELATÓRIO DE PERFORMANCE');
    Font.Size:=12;
    Font.Name:='Arial';
    TextOut(1888,250,'Laboratório de Testes');
    Font.Size:=10;
    Font.Name:='Arial';
    TextOut(3808,10,'Folha:');
    TextOut(3808,410,'Data do Teste :');
    TextOut(3808,710,'Elaborador');
    TextOut(4060,6210,'Spectra Tecnologia');
  end;
end;

procedure TImagemImprimir.Contorno_Paisagem;
begin
  with Printer.Canvas do
  begin
    Pen.style:=psSolid;
    Pen.Width:=10;
    Moveto(0,0);
    Lineto(6323,0);
    Lineto(6323,4799);
    Lineto(0,4799);
    Lineto(0,0);
    Pen.width:=5;
    Moveto(1000,0);
    Lineto(1000,1000);
    Moveto(0,1000);
    Lineto(6323,1000);
    Moveto(1000,400);
    Lineto(5323,400);
    Pen.style:=psdashdot;
    Moveto(5323,0);
    Lineto(5323,1000);
    Pen.style:=pssolid;
    Moveto(5323,400);
    Lineto(6323,400);
    Moveto(5323,700);
    Lineto(6323,700);
    Font.Name:='Arial';
    Font.Size:=16;
    TextOut(2000,95,'RELATÓRIO DE PERFORMANCE');
    Font.Size:=14;
    TextOut(2500,250,'Laboratório de Testes');
    Font.Size:=10;
    TextOut(5400,22,'Folha:');
    TextOut(5400,422, 'Data do Teste:');
    TextOut(5400,722,'Elaborador');
    TextOut(6000,4600,'Spectra Tecnologia');

  end;
end;

procedure TImagemImprimir.Imagem_centro;
var
  info:PBitmapInfo;
  Image:Pointer;
  infosize,ImageSize:DWord;
begin
  inherited;
  with image2.picture.bitmap do
  begin
    GetDIBSizes(Handle,InfoSize,ImageSize);
    GetMem(info,InfoSize);
    try
      GetMem(image,ImageSize);
      try
         GetDIB(Handle, Palette,Info^,Image^);
         with info^.bmiHeader do
         begin
            try
              StretchDIBits(Printer.Canvas.Handle,850,1500,3000,3000,
                            0,0,biWidth,biHeight,Image,Info^,dib_rgb_colors,srccopy);
            finally
            end;
         end;
      finally
        FreeMem(Image,ImageSize);
      end;
    finally
      FreeMem(info,InfoSize);
    end;
  end;
end;


procedure TImagemImprimir.Imagem_paisagem;
var
  info:PBitmapInfo;
  Image:Pointer;
  infosize,ImageSize:DWord;
begin

  with image1.picture.bitmap do
  begin
    GetDIBSizes(Handle,InfoSize,ImageSize);
    GetMem(info,InfoSize);
    try
      GetMem(image,ImageSize);
      try
         GetDIB(Handle, Palette,Info^,Image^);
         with info^.bmiHeader do
         begin
            try
              StretchDIBits(Printer.Canvas.Handle,210,210,600,600,
                            0,0,biWidth,biHeight,Image,Info^,dib_rgb_colors,srccopy);
            finally
            end;
         end;
      finally
        FreeMem(Image,ImageSize);
      end;
    finally
      FreeMem(info,InfoSize);
    end;
  end;
end;

{procedure TForm1.ler_clipboard(Sender: TObject);
var memo1:TMemo;
    info:PBitmapInfo;
    infosize:Integer;
    ImageSize:DWord;

begin
    if clipboard.HasFormat(cf_BitMap) then
    begin
      if image1.Picture.graphic=nil then
        Image1.Picture.Graphic:=TBitmap.create;
      Image1.Picture.Graphic.Assign(clipboard);
      with image1.picture.bitmap do
      begin
        GetDIBSizes(Handle,InfoSize,ImageSize);
        GetMem(info,InfoSize);
        GetDIB(Handle, Palette,Info^,Image1);
         with info^.bmiHeader do
         begin
           try
             StretchDIBits(Printer.Canvas.Handle,210,210,600,600,
                        0,0,biWidth,biHeight,Image1,Info^,dib_rgb_colors,srccopy);
           finally
           end;
         end;

         freemem(info);

      end;
    end;
end;
}
procedure TImagemImprimir.PrintDocument(Sender: TObject);
var
  iXPrintFactor: Integer;
  iYPrintFactor: Integer;
  begin
  if PrintDialog1.Execute then
  begin
    iXPrintFactor := GetDeviceCaps(Printer.Handle, LOGPIXELSX);
    iYPrintFactor := GetDeviceCaps(Printer.Handle, LOGPIXELSY);
  end;
end;



end.


