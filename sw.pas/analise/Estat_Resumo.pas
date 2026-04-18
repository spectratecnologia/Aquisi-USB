unit Estat_Resumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, Structure,Printers;

type
  TEstatResumo = class(TForm)
    BtnImprimir: TBitBtn;
    BtnAsc: TBitBtn;
    BitBtn1: TBitBtn;
    Tabela1: TStringGrid;
    Label1: TLabel;
    NArq: TLabel;
    Label3: TLabel;
    ncan: TLabel;
    procedure BtnAscClick(Sender: TObject);
    procedure BtnImprimirClick(Sender: TObject);
  private
    tit_cent:boolean;
    TipoMargem:byte;
    tit0,obs1,msg1,msg2,msg3:string;
    textw,texth,gw1,gh1,xi,yi,xf,yf,x1,y1,x2,y2,xmed:integer;
    aux_meta:TMetaFileCanvas;

    hd1:ptr_file_head;

    { Private declarations }
  public
    { Public declarations }

    procedure executar(fname:string; h1:ptr_file_head);
  end;

var
  EstatResumo: TEstatResumo;

implementation

uses file_io, dialogos_uteis, Rotinas_Uteis, Fat2Mat_Prep_Imp_resumo;

{$R *.DFM}

procedure TEstatResumo.executar(fname:string; h1:ptr_file_head);
const wd1:array[0..8] of integer = (25,100,140,140,75,75,75,75,60);
var i1,i2:integer;
    s1,s01,s02:string;

begin
  hd1:=h1;

  NArq.Caption:=fname;
  str(h1^.nc:3,s1); ncan.Caption:=s1;

  with Tabela1 do
  begin
    for i1:=0 to 8 do Tabela1.ColWidths[i1]:=wd1[i1];

    Cells[0,0]:='Can';
    Cells[1,0]:='Descrição';
    Cells[2,0]:='Mínimo  (instante)';
    Cells[3,0]:='Máximo  (instante)';
    Cells[4,0]:='    Média';
    Cells[5,0]:='Variancia';
    Cells[6,0]:='Desv. Padrão';
    Cells[7,0]:='  RMS';
    Cells[8,0]:='F.Crista';
  end;

  Tabela1.RowCount:=h1^.nc+1;

  for i1:=1 to h1^.nc do
  begin
    str(i1:4,s1);                   Tabela1.Cells[0,i1]:=s1;
    Tabela1.Cells[1,i1]:= h1^.desc_can[i1].Nome+'['+h1^.desc_can[i1].unid+']';
    str((h1^.desc_can[i1].dt_min*h1^.dt):10:3,s01);
    str((h1^.desc_can[i1].dt_max*h1^.dt):10:3,s02);

    for i2:=1 to 4 do
    begin
//      str(h1^.desc_can[i1].stat[i2]:10:3,s1);
      convbs(h1^.desc_can[i1].stat[i2],s1);
      case i2 of
        1:s1:=s1+'  ('+s01+' s)';
        2:s1:=s1+'  ('+s02+' s)';
//        4:convbs1(h1^.desc_can[i1].stat[i2],s1);
      end;
      Tabela1.Cells[i2+1,i1]:=s1;
    end;

//    str(sqrt(h1^.desc_can[i1].stat[4]):10:3,s1);          Tabela1.Cells[5,i1]:=s1;
    convBS((sqrt(h1^.desc_can[i1].stat[4])),s1);         Tabela1.Cells[6,i1]:=s1;
    convBS(h1^.desc_can[i1].stat[5],s1);                 Tabela1.Cells[7,i1]:=s1;
    str(h1^.desc_can[i1].stat[6]:7:3,s1);                Tabela1.Cells[8,i1]:=s1;

  end;

  showModal;

end;


procedure TEstatResumo.BtnAscClick(Sender: TObject);
label 10;
var
  txt1:System.text;
  fl1:file;
  s1,s01,s02:string;
  i1,i2,ior:integer;
  com_erro:boolean;

begin
  s1:=ChangeFileExt(NArq.Caption,'');

  if not rewrite_file(fl1,s1+'.TXT',true) then exit;
  close_file(fl1);

  erase_file(s1+'.TXT');

  com_erro:=true;
  System.Assign(txt1,s1+'.TXT');
  rewrite(txt1);
  ior:=ioresult;
  if ior<>0 then goto 10;


  writeln(txt1,'Arquivo ; '+s1+'.RSP;');  if ioresult<>0 then goto 10;

  writeln(txt1,'Canal;  Descricao ;    Minimo   ; dt min (s) ;     Maximo  ; dt Max (s) ;     Media   ;  Variancia  ; Desv.Padrao ;       RMS    ; Fator Crista ;');
  if ioresult<>0 then goto 10;

  for i1:=1 to Tabela1.RowCount-1 do
  begin
    str((hd1^.desc_can[i1].dt_min*hd1^.dt):10:3,s01);
    str((hd1^.desc_can[i1].dt_max*hd1^.dt):10:3,s02);

    for i2:=0 to 8 do
    begin
      if i2 in [2,3] then
      begin
        convbs(hd1^.desc_can[i1].stat[i2-1],s1);
        write(txt1,s1+' ; ');
        if ioresult<>0 then goto 10;
        if i2=2 then write(txt1,s01+' ; ')
        else write(txt1,s02+' ; ');
      end
      else write(txt1,Tabela1.cells[i2,i1]+' ; ');
      if ioresult<>0 then goto 10;
    end;
    writeln(txt1); if ioresult<>0 then goto 10;
  end;


  com_erro:=false;

10:

  System.close(txt1);
  ior:=ioresult;

  if com_erro then
  begin
    mensagem_erro(ior,'Erro Criando Arquivo ASC II.','Verifique o Disco.');
    erase_file(s1+'.TXT');
  end;
end;



procedure TEstatResumo.BtnImprimirClick(Sender: TObject);
var
    i3,i4:integer;
    s1:string;
    MyMetafile1:Tmetafile;


    procedure Abrir_Margem;
    begin
      Printer.Title:=str_programa+' - Resumo Estat';
      Printer.BeginDoc;

      MyMetafile1 := TMetafile.Create;
      Aux_Meta:=TMetafileCanvas.Create(MyMetafile1, 0) ;

  //*********************************

      gw1:=Printer.PageWidth;
      gh1:=Printer.PageHeight;
      MyMetafile1.width :=gw1;
      MyMetafile1.height:=gh1;

      s1:='8';
      with aux_meta do
      begin
        font.name :='Arial';
        font.size:=32;    //printer e preview, para ajustar os eixos

        textw:=textwidth(s1);
        texth:=textheight(s1);


        xi:=0;
        yi:=0;
        xf:=xi + gw1 - round(textw);
        yf:=yi + gh1 - round(0.1*texth);

        if (printer.Orientation=poportrait) then
        begin
          if TipoMargem=2 then yf:=yf-8*texth   // ## area util do retrato é menor
          else
          yf:=yf-5*texth;
        end;

        aux_meta.Pen.Color:=clBlack;   aux_meta.pen.Width:=3;

        x1:=4*textw;  y1:=texth;
        x2:=Printer.PageWidth-textw;
        y2:=Printer.Pageheight-texth;


        pen.Width:=3;
        moveto(x1,y1);
        lineto(x1,y2);
        lineto(x2,y2);
        lineto(x2,y1);
        lineto(x1,y1);


        if tipoMargem=2 then
        begin
          moveto(x1,7*texth);             lineto(x2,7*texth);
          moveto(15*textw,y1);            lineto(15*textw,7*texth);
          moveto(15*textw,5*texth);       lineto(x2,5*texth);

          if printer.Orientation=poLandscape then
          begin
            moveto(x2-30*textw,y1);         lineto(x2-30*textw,7*texth);
            moveto(x2-30*textw,3*texth); lineto(x2,3*texth);
          end
          else
          begin
            moveto(x1,y2-6*texth);       lineto(x2,y2-6*texth);
            moveto(x1,y2-4*texth);       lineto(x2,y2-4*texth);
            moveto(x1,y2-2*texth);       lineto(x2,y2-2*texth);
          end;

          Font.Size:=24;
          brush.Style:=bsclear;
          textout(x1+round(textw),y1+round(6.5*texth),'Arq: '+NArq.caption);   // ## nome do arquivo
  //          textout(x1+round(textw/2),y1+7*texth,'Canal: '+canalselecionado.Text);   // ## canal escolhido

          // ## inserindo título, observacao e campos
          font.Size:=60;
          if Tit_cent then
          begin
            if printer.Orientation=poLandscape then xmed:=(x2-30*textw+15*textw) div 2
            else xmed:=(x2+15*textw) div 2;   // ## média entre os 2 tracos verticais da margem
            s1:=tit0;
            textout(xmed-(textwidth(s1) div 2),2*texth,s1);
          end
          else textout(16*textw,2*texth,tit0);

          font.Size:=32;
          textout(16*textw,round(5.5*texth),'Obs: '+obs1);

          if printer.Orientation=polandscape then
          begin
            textout(x2-29*textw,round(1.5*texth),msg1);
            textout(x2-29*textw,round(3.5*texth),msg2);
            textout(x2-29*textw,round(5.5*texth),msg3);
          end
          else
          begin
            textout(x1+textw,y2-round(5.5*texth),msg1);
            textout(x1+textw,y2-round(3.5*texth),msg2);
            textout(x1+textw,y2-round(1.5*texth),msg3);
          end;
        end
        else
        begin
          Font.Size:=24;
          brush.Style:=bsclear;
          textout(x1+round(textw),y1+round(2*texth),'Arq: '+NArq.caption);   // ## nome do arquivo
        end;
      end;


      // ## imprime spectra para qquer impressao
      Aux_Meta.Font.Size:=20;
      s1:='Spectra Tecnologia';
      i3:=Printer.PageWidth-textw-2*textw-aux_meta.TextWidth(s1);
      i4:=Printer.Pageheight-texth+(texth div 9);//+(aux_meta.TextWidth(s1) div 2);
      aux_meta.TextOut(i3,i4,s1);
      aux_meta.Font.Size:=32;


      s1:='Resumo das Estatísticas dos Canais';
      xmed:= (xi+xf) div 2;
      aux_meta.TextOut(xmed - (Aux_Meta.textwidth(s1) div 2),10*texth,s1);

      s1:='8';
      Aux_Meta.Font.Size:=34;
      texth:=Aux_Meta.textheight(s1);
      Aux_Meta.Font.Size:=26;
      textw:=Aux_Meta.textwidth(s1);


    end;


    procedure Fechar_Margem;
    begin

//      Colocar_Info_junta_material;
      Aux_Meta.Free;
      Printer.canvas.Draw(0,0,MyMetafile1);
      Printer.EndDoc;
      MyMetafile1.Free;


    end;

var
  i1,h1:integer;

begin
  if PrepararImpressaoResumo.executar(tit_cent,TipoMargem,tit0,obs1,msg1,msg2,msg3) then
  begin
    Abrir_Margem;

//**************************


    h1:=y1+12*texth;
    xi:=x1+4*textw;

    with Aux_Meta do
    begin
      MoveTo(x1+4*textw,h1-texth-1);  LineTo(x1+116*textw,h1-texth-1);
      MoveTo(x1+4*textw,h1- texth);   LineTo(x1+4*textw,h1);
      MoveTo(x1+8*textw,h1-texth);    LineTo(x1+8*textw,h1);
      MoveTo(x1+32*textw,h1-texth);   LineTo(x1+32*textw,h1);
      MoveTo(x1+56*textw,h1-texth);   LineTo(x1+56*textw,h1);
      MoveTo(x1+69*textw,h1-texth);   LineTo(x1+69*textw,h1);
      MoveTo(x1+82*textw,h1-texth);   LineTo(x1+82*textw,h1);
      MoveTo(x1+95*textw,h1-texth);   LineTo(x1+95*textw,h1);
      MoveTo(x1+108*textw,h1-texth);  LineTo(x1+108*textw,h1);
      MoveTo(x1+116*textw,h1-texth);  LineTo(x1+116*textw,h1);

      for i1:=0 to hd1^.nc do
      begin

        if i1=0 then Font.Size:=24;

        s1:=' '+Tabela1.Cells[0,i1] ; textout(x1+7*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[1,i1] ; textout(x1+31*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[2,i1] ; textout(x1+55*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[3,i1] ; if i1>0 then TiraEspacos(s1); textout(x1+68*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[4,i1] ; if i1>0 then TiraEspacos(s1); textout(x1+81*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[5,i1] ; if i1>0 then TiraEspacos(s1); textout(x1+94*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[6,i1] ; if i1>0 then TiraEspacos(s1); textout(x1+107*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[7,i1] ; if i1>0 then TiraEspacos(s1); textout(x1+115*textw-textwidth(s1),h1,s1);

        if i1=0 then Font.Size:=26;

        h1:=h1+texth;

        if i1=hd1^.nc then h1:=h1--(texth div 10);

        MoveTo(x1+4*textw,h1- texth);  LineTo(x1+4*textw,h1);
        MoveTo(x1+8*textw,h1-texth);   LineTo(x1+8*textw,h1);
        MoveTo(x1+32*textw,h1-texth);  LineTo(x1+32*textw,h1);
        MoveTo(x1+56*textw,h1-texth);  LineTo(x1+56*textw,h1);
        MoveTo(x1+69*textw,h1-texth);  LineTo(x1+69*textw,h1);
        MoveTo(x1+82*textw,h1-texth);  LineTo(x1+82*textw,h1);
        MoveTo(x1+95*textw,h1-texth);  LineTo(x1+95*textw,h1);
        MoveTo(x1+108*textw,h1-texth); LineTo(x1+108*textw,h1);
        MoveTo(x1+116*textw,h1-texth); LineTo(x1+116*textw,h1);

        MoveTo(x1+4*textw,h1-(texth div 10));      LineTo(x1+116*textw,h1-(texth div 10));
      end;
    end;

//*********************

    Fechar_Margem;

  end;

end;

end.
