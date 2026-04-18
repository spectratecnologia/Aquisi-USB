unit RPC_Janela_RMS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  arr_RMS_type = array[0..99,1..16] of single;   // ponto e canais

  TRPCJanelaRMS = class(TForm)
    PanelGrf: TPanel;
    ImageGrf: TImage;
    SpeedButton1: TSpeedButton;
    procedure JanelaResize(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    MyMetafile0:Tmetafile;
    ValRMS:arr_RMS_Type;
    iniPt, TotPt,nch:integer;
    ymax:single;

    w0,h0:integer;
    miny,maxy,minx,maxx:single;
    gxi,gxf,gyi,gyf:integer;

//    amostras:integer;

    Procedure Preparar_Escalas(opt1:byte; Aux_meta:TMetafileCanvas);
    Procedure Desenhar_Grafico;


  public
    procedure Atualizar_RMS(ini1,tot1,nc1:byte; vet1:arr_RMS_Type);
    procedure executar(ini1,tot1,nc1:byte; vet1:arr_RMS_Type);
    procedure Fechar;
  end;

var
  RPCJanelaRMS: TRPCJanelaRMS;
  RMS_Inicializado:boolean;

implementation

uses Rotinas_Uteis,Math, structure, RPC_RMS_Color;

{$R *.DFM}


procedure TRPCJanelaRMS.Preparar_Escalas(opt1:byte; Aux_meta:TMetafileCanvas);
var s1:string;
    x1,y1,ix,iy,i1,n1:integer;
    dx,dy,dy1,r1:single;
begin
  with Aux_Meta do
  begin
    s1:='8';
    case opt1 of
      0:Font.name :='MS Sans Serif'; {'Terminal'; {'Verdana';   {'MS Sans Serif'; {conf_system^.grafico.TipoFonte[2].Name;}
      1,3:Font.name :='Arial';
      2:Font.name :='Small Fonts';
    end;
    case opt1 of
      0:font.size:=10; { display }
      1:font.size:=32; { printer }
      2:font.size:=16; { preview }
      3:Font.Size:=16;
    end;

    w0:=textwidth(s1);       h0:=textheight(s1);

    gxi:=6*w0;               gxf:=PanelGrf.Width-4;
    gyi:=1;                  gyf:=PanelGrf.Height - round(1.5*h0);
    x1:= (gxi+gxf) div 2;    y1:= (gyi+gyf) div 2;


    pen.Color:= conf_system^.RMS_Escala;          brush.Color :=conf_system^.RMS_fescala;
    with PanelGrf do rectangle(0,0,Width,height);

    brush.Color:=conf_system^.RMS_fundo;
    rectangle(gxi,gyi,gxf,gyf);

    if panelGrf.Height>200 then
    begin
      pen.Color:= conf_system^.RMS_Grade;
      s1:='Iteração x RMS do Erro';
      textOut(x1 - (textwidth(s1) div 2),5,s1);
    end;

//  Eixo X

    if TotPt=0 then
    begin
      s1:='Nenhuma Iteração Executada';
      textOut(x1 - (textwidth(s1) div 2),y1,s1);
    end
    else
    begin
      pen.Color:= conf_system^.RMS_Escala;
      Font.Color:= conf_system^.RMS_Escala;
      brush.Color :=conf_system^.RMS_fescala;
      dx:=(gxf-gxi)/(TotPt+1);
      for i1:=1 to TotPt do
      begin
        ix:=gxi+round(i1*dx);

        if (panelGrf.Width>200) or (i1=TotPt) or (i1=((TotPt+1) div 2))then
        begin
          str((IniPt+i1-1):2,s1); TiraEspacos(s1);
          TextOut(ix - (textwidth(s1) div 2) , gyf+2,s1);
        end;

        Moveto(ix,gyf); LineTo(ix,gyf+3);

        if conf_system^.RMS_PoeGrade and (i1 in [1..(TotPt)]) then
        begin
          pen.Color:= conf_system^.RMS_Grade;     pen.Style:=psdot;
          Moveto(ix,gyf-1); LineTo(ix,gyi+1);
          pen.Color:= conf_system^.RMS_Escala;    pen.Style:=psSolid;
        end;
      end;
    end;

//  Eixo Y

    dy:=(gyf-gyi)/10;
    iy:=gyi;

    n1:=trunc(log10(ymax));
    if n1>3 then n1:=0 else n1:=3-n1;
    if n1>3 then n1:=3;

    for i1:=0 to 10 do
    begin
      iy:=gyi+round(i1*dy);

      Moveto(gxi+1,iy); LineTo(gxi-4,iy);

      if conf_system^.RMS_PoeGrade and (i1 in [1..9])then
      begin
        pen.Color:= conf_system^.RMS_Grade;   pen.Style:=psdot;
        Moveto(gxi+1,iy); LineTo(gxf-1,iy);
        pen.Color:= conf_system^.RMS_Escala;  pen.Style:=psSolid;
      end;

      if ((panelGrf.height>200) and (panelGrf.Width>200)) or (i1=0) or (i1=10) or (i1=5)then
      begin
        str((10-i1)*(ymax/10):6:n1,s1); TiraEspacos(s1);
        if i1=10 then iy:=iy-h0
        else if i1>0 then iy:=iy-(h0 div 2);
        TextOut(gxi - textwidth(s1)-4 , iy ,s1);
      end;
    end;
  end;
end;


procedure TRPCJanelaRMS.Desenhar_Grafico;


var
  Aux_meta:TMetafileCanvas;
  lx,ly,x1,y1,i1,i2,co:integer;
  bt1:longint;
  kx,ky,r1:single;
  s1:string;

begin

  Aux_Meta:=TMetafileCanvas.Create(MyMetafile0, 0) ;

  MyMetafile0.width:=PanelGrf.Width;
  MyMetafile0.height:=PanelGrf.Height;

  if TotPt=0 then ymax:=1
  else
  begin
    ymax:=0;
    for i1:=1 to TotPt do
      for i2:=1 to nch do
        if valRMS[i1-1,i2]>ymax then ymax:= valRMS[i1-1,i2];

    ymax:=get_next_value(true,ymax);
    if ymax<1e-5 then ymax:=1
  end;

  Preparar_Escalas(0,Aux_Meta);

  if TotPt>0 then kx:=(gxf-gxi)/(TotPt+1) else kx:=1;
  ky:=(gyf-gyi)/(-ymax);



  co:=2;
  with Aux_Meta do
  begin
    brush.Style:=bsSolid;
    for i1:=1 to nch do
    begin
      Font.Color:=conf_system^.RMS_grafico[i1].cor;
      pen.color:= conf_system^.RMS_grafico[i1].cor;
      brush.Color:=pen.color;
      for i2:=1 to TotPt do
      begin
        x1:= gxi + round(i2*kx);
        y1:= gyi + round((valRMS[i2-1,i1]-ymax)*ky);

        if i2=TotPt then
        begin
          str(i1:2,s1);    TiraEspacos(s1); s1:='C'+s1;
          brush.Style:=bsClear;  
          TextOut(x1-(textwidth(s1) div 2),y1,s1);
          brush.Style:=bsSolid;
        end;

        ellipse(x1-co,y1-co,x1+co,y1+co);
        if i2>1 then
        begin
          moveto(lx,ly);  lineto(x1,y1);
        end;

        lx:=x1;
        ly:=y1;
      end;
    end;
  end;


  Aux_Meta.Free;
  ImageGrf.canvas.Draw(0,0,MyMetafile0);


end;






procedure TRPCJanelaRMS.executar(ini1,tot1,nc1:byte; vet1:arr_RMS_Type);
begin
  if not RMS_Inicializado then
  begin
    MyMetafile0 := TMetafile.Create;
    RMS_Inicializado:=true;
  end;
  iniPt:= ini1; TotPt:=tot1;    nch:=nc1;   valRMS:=vet1;
  Desenhar_Grafico;
  show;
  
end;

procedure TRPCJanelaRMS.Atualizar_RMS(ini1, tot1, nc1: byte; vet1: arr_RMS_Type);
begin
  iniPt:=ini1;  TotPt:=tot1;    nch:=nc1;   valRMS:=vet1;
  Desenhar_Grafico;
end;



procedure TRPCJanelaRMS.JanelaResize(Sender: TObject);
begin
  Desenhar_Grafico;
end;

procedure TRPCJanelaRMS.Fechar;
begin
  close;
end;

procedure TRPCJanelaRMS.SpeedButton1Click(Sender: TObject);
begin
  if RPC_RMSColor.executar then Desenhar_Grafico;
end;

procedure TRPCJanelaRMS.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  MyMetafile0.Free;
  RMS_Inicializado:=false;
end;

procedure TRPCJanelaRMS.FormCreate(Sender: TObject);
begin
  RMS_Inicializado:=false;
end;

end.
