unit fat2mat_io;

interface
uses structure;



procedure inicializar_registro_tensao    (var regc:reg_tensao);
procedure inicializar_registro_deformacao(var regc:reg_deformacao);
procedure inicializar_header_Fat2Mat     (var regc:fat2Mat_head);

{
function  ler_header_Fat2Mat   (regc:ptr_Fat2Mat_head; get_fname:boolean):boolean;
procedure gravar_header_Fat2Mat(regc:ptr_Fat2Mat_head; get_fname:boolean);

function  acessar_registro_tensao    (is_read:boolean; pos1:integer; var regc:reg_tensao):boolean;
function  acessar_registro_deformacao(is_read:boolean; pos1:integer; var regc:reg_deformacao):boolean;
}
function  Ler_lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
function  gravar_lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;

implementation

uses file_io,dialogos_uteis,dialogs,graphics;

procedure inicializar_registro_tensao    (var regc:reg_tensao);
var i1:integer;
begin
  with regc do
  begin

    codigo:='';
    descricao:='';
    unid_b    :='ustrain';
    arq_bmp_ok:=false;
    arq_bmp   :='';

    // analise por tensao

    E1:=0;               // modulo de elasticidade do material da junta
    ni:=0;               // coeficiente de poisson
    sig_esc:=0;          // tensao de escoamento do material principal
    sig_rup:=1500;          // tensao de ruptura do material principal
    sig_lf1:=500;          // tensao limite de fadiga (p/ R=0)
    sig_gd_lf1:=250;
    n_cicles1:=2000000;  // Num. de ciclos de d1
    sig_lf2:=0;          // tensao limite de fadiga do ponto p/ definir a inclinacao 2 da curva
    sig_gd_lf2:=0;
    n_cicles2:=10000000; //  Num. de ciclos de d2
    sn_slope_b1:=0.25;      // inclinacao da reta 1 da curva
    sn_slope_b2:=0;      // inclinacao da reta 2 da curva
    mgd_slope_m:=1;      // coef. M para goodman modificado
    d_padrao:=0;         // desvio padrao do ensaio

    for i1:=1 to 50 do reserv0[i1]:=0;
  end;
end;

procedure inicializar_registro_deformacao(var regc:reg_deformacao);
begin
  with regc do
  begin
    codigo:='';
    descricao:='';
    unid_b    :='ustrain';
    arq_bmp_ok:=false;
    arq_bmp   :='';

    // analise por deformacao

    n1:=0.14;          // n' - era 0.2
    k1:=490;           // k' - era 1200
    E1:=207000;        // E - modulo de elasticidade do material

    def_Ef:=0.15;     // E'f - coef. de ductilidade a fadiga - era 0.26
    c1:=-0.43;        // c   - expoente de ductilidade a fadiga  - era -0.47
    sig_lf:=579;      // tensao limite de fadiga                 - era 917
    b1:=-0.09;        // b   - inclinacao da reta de fadiga elastica - era-0.095
    def_max:=0.15;
    d_padrao:=0;

  end;
end;

procedure inicializar_header_Fat2Mat (var regc:fat2Mat_head);
var i1:integer;
begin
  with regc do
  begin
    ident := 'F2M001';
    for i1:=1 to 10 do descricao[i1]:='';

    BackColor:=clwhite;
    ScaleColor:=clblack;
    GridColor:=clLtGray;
    with Fonte0 do
    begin
      Fonte:=0;              { MainTitleFont }
      Negrito:=false;        { MainTitleBold }
      Italico:=false;        { MainTitleItalic }
      Sublinhado:=false;     { MainTitleUnderLine }
      Cor:=clblack;
    end;

    tipo_bar:=0;          // 0 - cheio; 1 -vazio
    for i1:=1 to 20 do arr_color[i1]:=clblue;
    arr_color[ 1]:=clDkGray;
    arr_color[ 2]:=clGray;
    arr_color[ 3]:=clMaroon;
    arr_color[ 4]:=clBlue;
    arr_color[ 5]:=clNavy;
    arr_color[ 6]:=clGreen;
    arr_color[ 7]:=clOlive;
    arr_color[ 8]:=clRed;
    arr_color[ 9]:=clRed;
    arr_color[10]:=clRed;

    tipo_analise:=0;

    fator_kt:=1;

//    kt_sig:=1;
//    kt_def:=1;
    lim_kt1:=0.1;
    lim_kt2:=2;
    nkt_div:=9;
    tot_pt_kt:=20;
    for i1:=1 to 32 do
    begin
      val_kt[i1]:=i1/10;
      val_kf2[i1]:=i1/10;
    end;

    fator_kf1:=1;
    fator_kf2:=1;
    n_kf1:=1000;
    n_kf2:=2000000;
    lim_kf2i:=0.1;
    lim_kf2f:=2;

    nkf_div:=9;
    tot_pt_kf:=20;

    tot_elem_sig:=0;
    tot_elem_def:=0;
    elem_sel_sig:=0;
    elem_sel_def:=0;
    forma_exp:=false;  // indica se o dano será mostrado em notacao cientifica

    for i1:=1 to 99 do reserv0[i1]:=0;
  end;
end;


function  acessar_registro_tensao (is_read:boolean; pos1:integer; var regc:reg_tensao):boolean;
begin


end;

function  acessar_registro_deformacao(is_read:boolean; pos1:integer;var regc:reg_deformacao):boolean;
begin

end;

function  ler_header_Fat2Mat   (regc:ptr_Fat2Mat_head; get_fname:boolean):boolean;
var
  fname:string;
  bool1:boolean;
  fl1:file;
  ior:integer;

begin
  ler_header_Fat2Mat:= false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Arquivo de Configuração do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Fat2Mat_Padrao.F2M';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
  ler_header_Fat2Mat:= (ior=0);
  if ior<>0 then inicializar_header_Fat2Mat(regc^);
end;


procedure gravar_header_Fat2Mat(regc:ptr_Fat2Mat_head; get_fname:boolean);
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Arquivo de Configuração do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regc^,sizeof(regc^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'');
    close_file(fl1);
  end;
end;


function  Ler_Lib_Fat2Mat ( get_fname:boolean; regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
var fname:string;
    bool1:boolean;
    fl1:file;
    ior,i1:integer;
begin
  Ler_Lib_FaT2mAT:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Ler Biblioteca do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  ior:=100;
  if reset_file(fl1,fname,get_fname) then
  begin
    blockread(fl1,regh^,sizeof(regh^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    else
    begin
      blockread(fl1,regc^,sizeof(regc^));
      ior:=ioresult;
      if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    end;
    close_file(fl1);
  end;

  if (ior<>0) or (regh^.ident<>'F2M001') then
  begin
    inicializar_header_Fat2Mat(regh^);
    for i1:=1 to 50 do inicializar_registro_tensao    (regc^.sig_arr[i1]);
    for i1:=1 to 50 do inicializar_registro_deformacao(regc^.def_arr[i1]);
  end;

  Ler_Lib_Fat2Mat:= (ior=0);
end;


function  gravar_Lib_Fat2Mat ( get_fname:boolean;
                                regh:ptr_Fat2Mat_head; regc:ptr_Fat2Mat_arr):boolean;
var fname:string;
    bool1:boolean;
    fl1:file;
    ior:integer;
begin
  gravar_Lib_FaT2mAT:=false;
  if get_fname then
  begin
    with DialogoUtil.SelecionarArquivo do
    begin
      Title:='Salvar Biblioteca do Fat2Mat';
      Options:=Options+[ofNoReadOnlyReturn];
      fileName:='*.F2M';
      bool1:=execute;
      Options:=Options-[ofNoReadOnlyReturn];
      if not bool1 then exit;
      fname:=FileName;
    end;
  end
  else fname:=dir_instalacao+'Configuracao_Fat2Mat.F2M';

  ior:=100;
  if rewrite_file(fl1,fname,get_fname) then
  begin
    blockwrite(fl1,regh^,sizeof(regh^));
    ior:=ioresult;
    if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    else
    begin
      blockwrite(fl1,regc^,sizeof(regc^));
      ior:=ioresult;
      if (ior<>0) and (get_fname) then mensagem_erro(ior,fname,'')
    end;

    close_file(fl1);
    if (ior<>0) then erase_file(fname);
  end;
  gravar_Lib_Fat2Mat:= (ior=0);
end;

end.
