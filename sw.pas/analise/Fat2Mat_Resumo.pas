unit Fat2Mat_Resumo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, Structure,fat2Mat_02, OleCtrls, printers, ExtCtrls, Menus, RealEdit;

type
  TFat2MatResumo = class(TForm)
    BtnImprimir: TBitBtn;
    BtnASC: TBitBtn;
    BtnFechar: TBitBtn;
    Tabela1: TStringGrid;
    Label1: TLabel;
    NArq: TLabel;
    Label3: TLabel;
    ncan: TLabel;
    LbKt: TLabel;
    LbKf: TLabel;
    Fator_Kt: TLabel;
    LbKf1: TLabel;
    LbKf2: TLabel;
    Fator_Kf2: TLabel;
    Fator_Kf1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Descri1: TEdit;
    BitBtn2: TBitBtn;
    BtnRemover: TBitBtn;
    Label5: TLabel;
    LbMetodo: TLabel;
    Val_Equiv: TSEdit;
    procedure BtnASCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Descri1Change(Sender: TObject);
    procedure BtnImprimirClick(Sender: TObject);
    procedure Alterar_elem(Sender: TObject);
    procedure BtnRemoverClick(Sender: TObject);
    procedure Val_EquivValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
  private
    first_seq:boolean;
    tit_cent:boolean;
    TipoMargem:byte;
    tit0,obs1,msg1,msg2,msg3:string;
    aux_meta:TMetaFileCanvas;
    textw,texth,gw1,gh1,xi,yi,xf,yf,x1,y1,x2,y2,xmed:integer;

    local_grf:ptr_RegiaoGrafico_3D;

    nc1:integer;

    arr_junta:integer_arr128;
    arr_dano:single_arr128;

    sv_reg_f2m: ptr_Fat2Mat_head;
    sv_reg_sig: ptr_reg_tensao;
    sv_reg_def: ptr_reg_deformacao;


    procedure Colocar_Info_junta_material(kp:single);
    procedure Calcular_Dano_Canal(n1:integer);


  public
    { Public declarations }

    procedure executar(grf:ptr_RegiaoGrafico_3D);
  end;

var
  Fat2MatResumo: TFat2MatResumo;

implementation

uses file_io, dialogos_uteis, Fat2Mat_Prep_Imp_resumo, Fat2Mat_sel_elem_lib,
  Rotinas_Uteis, Fat2Mat_Remover_Frames, fat2mat_basicas;

{$R *.DFM}

//**************************************************************************************************
//
procedure  TFat2MatResumo.Calcular_Dano_Canal(n1:integer);
var
    max_rain,max_dano,danot,r1:single;
    s1,s2,s3:string;

begin
  with Tabela1 do
  begin

    if local_grf^.reg_F2M^.tipo_analise=1 then
    begin
      local_grf^.reg_F2M^.elem_sel_sig:=arr_junta[n1];
      local_grf.reg_sig^:=reg_Fat2Mat_arr^.sig_arr[arr_junta[n1]];
    end
    else
    begin
      local_grf^.reg_F2M^.elem_sel_def:=arr_junta[n1];
      local_grf^.reg_def^:=reg_Fat2Mat_arr^.def_arr[arr_junta[n1]];
    end;


    local_grf^.Selecionar_Canal(n1);
    calcular_dano (local_grf^.reg_f2m,local_grf^.reg_sig,local_grf^.reg_def,local_grf^.regr,local_grf^.n_repet,max_rain,max_dano,danot);

    str(max_rain:12:3,s1);                Tabela1.Cells[2,n1]:=s1;
    str(local_grf^.regr^.total:10,s1);    Tabela1.Cells[3,n1]:=s1;

    danot:=danot*100*local_grf^.n_repet;
    arr_dano[n1]:=danot;

    if danot>10000 then
    begin
      s1:='  XXXXXXXXXX';
      s2:='  XXXXXXXXX';
      s3:='  XXXXXXXXX';
    end
    else
    begin
      if (danot<1e-9) then
      begin
        s1:='  sem dano ';
        s2:=' ------------- ';
        s3:=' ------------- ';
      end
      else
      begin
        if (reg_Fat2Mat_head^.forma_exp) then
        begin
          ConvBs1(danot,s1);
          ConvBs1(100/danot,s2);
          ConvBs1((Val_Equiv.Value*100/danot),s3);
         end
         else
         begin
           str(danot:10:6,s1);
           r1:=100/danot;  if (r1<1e8) then str(r1:8:2,s2) else s2:='  XXXXXXXXX';
           r1:=Val_Equiv.Value*100/danot; if (r1<1e8) then str(r1:10:2,s3) else s3:='  XXXXXXXXX';
         end;
//        if (danot <1e-5) or (reg_Fat2Mat_head^.forma_exp) then str(danot:10,s1) else str(danot:10:6,s1);

      end;
    end;

    Tabela1.Cells[4,n1]:=s1;
    Tabela1.Cells[5,n1]:=s2;
    Tabela1.Cells[6,n1]:=s3;


    str(arr_junta[n1]:2,s1);

    if local_grf^.reg_F2M^.tipo_analise=1 then s1:=s1+'-'+reg_Fat2Mat_arr^.sig_arr[arr_junta[n1]].codigo
    else s1:=s1+'-'+reg_Fat2Mat_arr^.def_arr[arr_junta[n1]].codigo;
    Tabela1.Cells[7,n1]:=s1;

  end;
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.executar( grf:ptr_RegiaoGrafico_3D);
var i1,sv_cn1:integer;
    s1:string;
    r1,r2,r3:single;

begin
  Local_grf:=grf;
  sv_cn1:=grf^.canal0;

  new(sv_reg_f2m);   new(sv_reg_sig);     new(sv_reg_def);
  sv_reg_f2m^:=grf^.reg_f2m^;
  sv_reg_sig^   :=grf^.reg_sig^;
  sv_reg_def^   :=grf^.reg_def^;

  NArq.Caption:= grf^.Nome_Arquivo;
  str(grf^.hd1^.nc:3,s1); ncan.Caption:=s1;

  with Tabela1 do
  begin
    Cells[0,0]:='Can';
    Cells[1,0]:='Descrição';
    Cells[2,0]:='Ampl.Maxim';
    Cells[3,0]:='Total Ciclos';
    Cells[4,0]:='Dano Canal(%)';
    Cells[5,0]:='Blocos Equiv.'; // grf^.Desc_equiv;
    Cells[6,0]:=Descri1.Text;
    Cells[7,0]:='Elem.Calculo';
  end;

  Tabela1.RowCount:=grf^.hd1^.nc+1;


  str(grf^.reg_f2m^.fator_kt:10:2,s1);  TiraEspacos(s1);  Fator_Kt.caption:=s1;
  str(grf^.reg_f2m^.fator_kf1:10:2,s1);  TiraEspacos(s1);  Fator_Kf1.caption:=s1;
  str(grf^.reg_f2m^.fator_kf2:10:2,s1);  TiraEspacos(s1);  Fator_Kf2.caption:=s1;

  if grf^.reg_F2M^.tipo_analise=1 then
  begin
    case grf^.reg_F2M^.metodo of
      1:LbMetodo.Caption:='Goodman Mod.';
      2:LbMetodo.Caption:='Goodman';
      3:LbMetodo.Caption:='Gerber';
    end;
  end
  else LbMetodo.Caption:='Deformação';

  nc1:=grf^.hd1^.nc;

  if first_seq then
  begin
    for i1:=1 to nc1 do arr_junta[i1]:=sv_reg_F2M^.elem_sel_sig; // mantenho inalterada durante a secao
    first_seq:=false;
  end;

  for i1:=1 to grf^.hd1^.nc do
  begin
    str(i1:3,s1);                   Tabela1.Cells[0,i1]:=s1;
    Tabela1.Cells[1,i1]:=grf^.hd1^.desc_can[i1].Nome;

    calcular_dano_canal(i1);

  end;

  showModal;

// restaurar os elementos

  grf^.reg_f2m^ := sv_reg_f2m^;
  grf^.reg_sig^ := sv_reg_sig^;
  grf^.reg_def^ := sv_reg_def^;

  grf^.Selecionar_Canal(sv_cn1);
  calcular_dano (grf^.reg_f2m, grf^.reg_sig, grf^.reg_def, grf^.regr, grf^.n_repet, r1, r2, r3);

  dispose(sv_reg_f2m);   dispose(sv_reg_sig);     dispose(sv_reg_def);
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.BtnASCClick(Sender: TObject);
label 10;
var
  txt1:System.text;
  fl1:file;
  s1:string;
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


  for i1:=0 to Tabela1.RowCount do
  begin
    for i2:=0 to 7 do
    begin
      write(txt1,Tabela1.cells[i2,i1]+' ; ');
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

//**************************************************************************************************
//
procedure TFat2MatResumo.FormCreate(Sender: TObject);
var i1:integer;
begin
  Left:=50;
  Top:=100;
  Descri1.Text:='Quilometragem';
  Val_Equiv.Value:=1;

  tit_cent:=false;
  TipoMargem:= 1;

  tit0 := '';
  obs1 := '';
  msg1 := '';
  msg2 := '';
  msg3 := '';

  for i1:=1 to 128 do arr_junta[i1]:=1;
  first_seq:=true;
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.Descri1Change(Sender: TObject);
begin
  Tabela1.Cells[6,0]:=Descri1.Text;
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.Val_EquivValueChanged(Sender: TObject; IsUpDown: Boolean; Value: Variant);
var i1:integer;
    s3:string;
begin
  for i1:=1 to nc1 do
  begin

    if arr_dano[i1]>10000 then s3:='  XXXXXXXXX'
    else
    begin
      if arr_dano[i1]<1e-9 then s3:=' ------------- '
      else
      begin
        if (arr_dano[i1]<1e-5) or (reg_Fat2Mat_head^.forma_exp) then
          ConvBs1((Val_Equiv.Value*100/arr_dano[i1]),s3)
        else str((Val_Equiv.Value*100/arr_dano[i1]):10:2,s3);
      end;
    end;
    Tabela1.Cells[6,i1]:=s3;
  end;

end;

//**************************************************************************************************
//
procedure TFat2MatResumo.Colocar_Info_junta_material(kp:single);
const
arr_metodo :array[1..3] of string[12] = ('Goodman Mod.','Goodman','Gerber');

var a0,a1,a2:integer;
    a3,a4:integer;   // ## variam conforme o grafico
    s1:string;
begin
  aux_meta.font.Size:=trunc(24*kp);
  a1:=texth div 2;
  a2:=round(6.5*texth/8);
  a0:=4*textw;


  a3:=printer.PageWidth-15*textw;
  a4:=round(6.5*texth);

  if tipomargem=0 then a4:=a4-5*texth;
  Aux_Meta.TextOut(a3,a4+a1     ,'Kt ');
  Aux_Meta.TextOut(a3,a4+a1+  a2,'Kf1');
  Aux_Meta.TextOut(a3,a4+a1+2*a2,'Kf2');

  str(sv_Reg_F2M^.fator_kt:8:3,s1);  TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a3+a0,a4+a1     ,s1);
  str(sv_Reg_F2M^.fator_kf1:8:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a3+a0,a4+a1+a2  ,s1);
  str(sv_Reg_F2M^.fator_kf2:8:3,s1); TiraEspacos(s1);   s1:=': '+s1;    aux_meta.textOut (a3+a0,a4+a1+2*a2,s1);

  str(Val_Equiv.Value:8:3,s1); TiraEspacos(s1);

   a3:=71*textw;

  Aux_Meta.TextOut(6*textw,y1+round(7*texth),descri1.text+' do arquivo: '+s1);


(*
    //      if printer.Orientation=poportrait then yd2:=yd2-6*texth;  // ## ajuste que terá que ser visto no retrato
  aux_meta.Brush.Style:=bsclear;
  if reg_F2M^.Tipo_Analise = 1 then  // dano por tensao
  begin
    aux_meta.textOut (a3,a4+a1      ,'m  ');
    aux_meta.textOut (a3,a4+a1+   a2,'n1 ');
    aux_meta.textOut (a3,a4+a1+ 2*a2,'lf1');
    aux_meta.textOut (a3,a4+a1+ 3*a2,'b1 ');
    aux_meta.textOut (a3,a4+a1+ 4*a2,'n2 ');
    aux_meta.textOut (a3,a4+a1+ 5*a2,'lf2');
    aux_meta.textOut (a3,a4+a1+ 6*a2,'b2 ');

    str(reg_sig^.mgd_slope_m:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1       ,s1);
    str(reg_sig^.n_cicles1:12:0,s1);   TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 +   a2,s1);
    str(reg_sig^.sig_lf1:10:3,s1);     TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 2*a2,s1);
    str(reg_sig^.sn_slope_b1:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 3*a2,s1);
    str(reg_sig^.n_cicles2:12:0,s1);   TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 4*a2,s1);
    str(reg_sig^.sig_lf2:10:3,s1);     TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 5*a2,s1);
    str(reg_sig^.sn_slope_b2:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 6*a2,s1);

  end
  else
  begin
    aux_meta.textOut (a3,a4+a1      ,'n');
    aux_meta.textOut (a3,a4+a1+   a2,'k');
    aux_meta.textOut (a3,a4+a1+ 2*a2,'E');
    aux_meta.textOut (a3,a4+a1+ 3*a2,'Ef');
    aux_meta.textOut (a3,a4+a1+ 4*a2,'c');
    aux_meta.textOut (a3,a4+a1+ 5*a2,'lf');
    aux_meta.textOut (a3,a4+a1+ 6*a2,'b');
    aux_meta.textOut (a3,a4+a1+ 7*a2,'def.Mx');

    str(reg_def^.n1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1       ,s1);
    str(reg_def^.k1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 +   a2,s1);
    str(reg_def^.E1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 2*a2,s1);
    str(reg_def^.def_Ef :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 3*a2,s1);
    str(reg_def^.c1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 4*a2,s1);
    str(reg_def^.sig_lf :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 5*a2,s1);
    str(reg_def^.b1     :10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 6*a2,s1);
    str(reg_def^.def_max:10:3,s1); TiraEspacos(s1);   s1:=':  '+s1;    aux_meta.textOut (a3+a0,a4+a1 + 7*a2,s1);
  end;
  aux_meta.textOut (a3-round(0.5*textw),a4+a1+ 8*a2,'Método: '+arr_metodo[reg_F2M^.metodo]);  // ## sempre mostra o método
*)

end;

//**************************************************************************************************
//
procedure TFat2MatResumo.BtnImprimirClick(Sender: TObject);
var
    i3,i4:integer;
    s1:string;
    MyMetafile1:Tmetafile;
    kp:single; // fator de correcao do fonte


    procedure Abrir_Margem;
    begin
      Printer.Title:=str_programa+' - Resumo do Dano';
      Printer.BeginDoc;

      MyMetafile1 := TMetafile.Create;
      Aux_Meta:=TMetafileCanvas.Create(MyMetafile1, 0) ;

  //*********************************

      gw1:=Printer.PageWidth;
      gh1:=Printer.PageHeight;
      MyMetafile1.width :=gw1;
      MyMetafile1.height:=gh1;

//      kp:=gw1/2339;
      kp:=gw1/2400;

      s1:='8';
      with aux_meta do
      begin
        font.name :='Arial';
        font.size:=trunc(32*kp);    //printer e preview, para ajustar os eixos

        textw:=textwidth(s1);
        texth:=textheight(s1);


        xi:=0;
        yi:=0;
        xf:=xi + gw1 - round(textw);
        yf:=yi + gh1 - round(0.1*texth);

        if (printer.Orientation=poportrait) then
        begin
          if TipoMargem=2 then yf:=yf-8*texth   // ## area util do retrato é menor
          else yf:=yf-5*texth;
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

          Font.Size:=trunc(24*kp);
          brush.Style:=bsclear;
          textout(x1+round(textw),y1+round(6.5*texth),'Arq: '+NArq.caption);   // ## nome do arquivo
  //          textout(x1+round(textw/2),y1+7*texth,'Canal: '+canalselecionado.Text);   // ## canal escolhido

          // ## inserindo título, observacao e campos
          font.Size:=trunc(60*kp);
          if Tit_cent then
          begin
            if printer.Orientation=poLandscape then xmed:=(x2-30*textw+15*textw) div 2
            else xmed:=(x2+15*textw) div 2;   // ## média entre os 2 tracos verticais da margem
            s1:=tit0;
            textout(xmed-(textwidth(s1) div 2),2*texth,s1);
          end
          else textout(16*textw,2*texth,tit0);

          font.Size:=trunc(32*kp);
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
        end;
      end;

      // ## imprime spectra para qquer impressao
      Aux_Meta.Font.Size:=trunc(20*kp);
      s1:='Spectra Tecnologia';
      i3:=Printer.PageWidth-textw-2*textw-aux_meta.TextWidth(s1);
      i4:=Printer.Pageheight-texth;//+(aux_meta.TextWidth(s1) div 2);
      aux_meta.TextOut(i3,i4,s1);
      aux_meta.Font.Size:=trunc(32*kp);


      s1:='Resumo do Dano Calculado dos Canais';
      xmed:= (xi+xf) div 2;
      aux_meta.TextOut(xmed - (Aux_Meta.textwidth(s1) div 2),11*texth,s1);

      s1:='8';
      Aux_Meta.Font.Size:=trunc(34*kp);
      texth:=Aux_Meta.textheight(s1);
      Aux_Meta.Font.Size:=trunc(26*kp);
      textw:=Aux_Meta.textwidth(s1);


    end;


    procedure Fechar_Margem;
    begin

      Colocar_Info_junta_material(kp);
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
      MoveTo(x1+4*textw,h1-texth);    LineTo(x1+115*textw,h1-texth);
      MoveTo(x1+4*textw,h1- texth);   LineTo(x1+4*textw,h1);
      MoveTo(x1+9*textw,h1-texth);    LineTo(x1+9*textw,h1);
      MoveTo(x1+39*textw,h1-texth);   LineTo(x1+39*textw,h1);
      MoveTo(x1+50*textw,h1-texth);   LineTo(x1+50*textw,h1);
      MoveTo(x1+61*textw,h1-texth);   LineTo(x1+61*textw,h1);
      MoveTo(x1+75*textw,h1-texth);   LineTo(x1+75*textw,h1);
      MoveTo(x1+88*textw,h1-texth);   LineTo(x1+88*textw,h1);
      MoveTo(x1+101*textw,h1-texth);  LineTo(x1+101*textw,h1);
      MoveTo(x1+115*textw,h1-texth);  LineTo(x1+115*textw,h1);

      for i1:=0 to nc1 do
      begin

        if i1=0 then Font.Size:=trunc(24*kp);

        s1:=' '+Tabela1.Cells[0,i1] ; textout(x1+8*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[1,i1] ; textout(x1+10*textw,h1,s1);
        s1:=    Tabela1.Cells[2,i1] ;
        if i1>0 then TiraEspacos(s1); textout(x1+49*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[3,i1] ;
        if i1>0 then TiraEspacos(s1); textout(x1+60*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[4,i1] ;
        {if i1>0 then TiraEspacos(s1);}
        textout(x1+74*textw-textwidth(s1),h1,s1);

        s1:=    Tabela1.Cells[5,i1] ;
        if i1>0 then TiraEspacos(s1); textout(x1+87*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[6,i1] ;
        if i1>0 then TiraEspacos(s1); textout(x1+100*textw-textwidth(s1),h1,s1);
        s1:=    Tabela1.Cells[7,i1] ;
        //if i1>0 then TiraEspacos(s1);
        textout(x1+103*textw,h1,s1);

        if i1=0 then Font.Size:=trunc(26*kp);

        h1:=h1+texth;

        MoveTo(x1+4*textw,h1- texth);  LineTo(x1+4*textw,h1);
        MoveTo(x1+9*textw,h1-texth);   LineTo(x1+9*textw,h1);
        MoveTo(x1+39*textw,h1-texth);  LineTo(x1+39*textw,h1);
        MoveTo(x1+50*textw,h1-texth);  LineTo(x1+50*textw,h1);
        MoveTo(x1+61*textw,h1-texth);  LineTo(x1+61*textw,h1);
        MoveTo(x1+75*textw,h1-texth);  LineTo(x1+75*textw,h1);
        MoveTo(x1+88*textw,h1-texth);  LineTo(x1+88*textw,h1);
        MoveTo(x1+101*textw,h1-texth); LineTo(x1+101*textw,h1);
        MoveTo(x1+115*textw,h1-texth); LineTo(x1+115*textw,h1);

        MoveTo(x1+4*textw,h1);        LineTo(x1+115*textw,h1);
      end;
    end;

//*********************

    Fechar_Margem;

  end;
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.Alterar_elem(Sender: TObject);
var i1:integer;
    s1:string;
begin
  str(tabela1.row:3,s1);
  s1:=s1+' - '+Tabela1.Cells[1,tabela1.row];
  i1:=arr_junta[tabela1.row];

  i1:=Selecionar_Elem_Calculo.executar(local_grf^.reg_F2M^.tipo_analise,i1,s1);
  if i1>0 then
  begin
    if i1<>arr_junta[tabela1.row] then
    begin
      arr_junta[tabela1.Row]:=i1;
      calcular_dano_Canal(Tabela1.Row);
    end;
  end;
end;

//**************************************************************************************************
//
procedure TFat2MatResumo.BtnRemoverClick(Sender: TObject);
begin
  Fat2MatRemoverFrames.executar(NArq.caption);
end;

end.
