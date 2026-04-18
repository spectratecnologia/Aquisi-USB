unit FJanelaST5000;

interface

uses
  ThPlotagem, Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, TeeProcs, TeEngine, Chart, Series, UMostrador,
  Buttons, UConstantes, XPMan;

type
  TJanelaST5000 = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    BtndtMaior: TSpeedButton;
    BtndtMenor: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    BtnEscalaAuto: TRadioButton;
    BtnFEscala: TRadioButton;
    XPManifest1: TXPManifest;
    GroupTeste: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    CanaisAtivosLabel: TLabel;
    TotalCanaisLabel: TLabel;
    NomeArquivoLabel: TLabel;
    DataHoraLabel: TLabel;
    DuracaoTesteLabel: TLabel;
    PontosAquisitadosLabel: TLabel;
    GroupBox4: TGroupBox;
    PararTesteBitBtn: TBitBtn;
    IniciarTesteBitBtn: TBitBtn;
    ConfigurarCanaisBitBtn: TBitBtn;
    PrepararTesteBitBtn: TBitBtn;
    TimerAtualizacaoDeInformacoesDaAquisicao: TTimer;
    MostradoresTimer: TTimer;
    LimparDigitaisButton: TButton;
    RainflowSaveDialog: TSaveDialog;
    GroupRainflow: TGroupBox;
    ZerarRainflowBitBtn: TBitBtn;
    IniciarRainflowButton: TButton;
    BaixaRainflowBitbtn: TBitBtn;
    FechaRainflowBitbtn: TBitBtn;
    TerminarRainflowButton: TButton;
    BtnCancelar: TBitBtn;
    BtnSair: TBitBtn;
    ProximaPaginaBitBtn: TBitBtn;
    BtnPattern: TBitBtn;
    IniciaRainflowCheckbox: TCheckBox;
    CongelarGraficoBitBtn: TBitBtn;
    DescongelarGraficoBitBtn: TBitBtn;
    GridPanel1: TGridPanel;
    GridPanel2: TGridPanel;
    GridPanel3: TGridPanel;
    GridPanel4: TGridPanel;
    BtnRNFStatus: TBitBtn;

    procedure ProximaPaginaBitBtnClick(Sender: TObject);
    procedure ZerarRainflowBitBtnClick(Sender: TObject);
    procedure BaixaRainflowBitbtnClick(Sender: TObject);
    procedure FechaRainflowBitbtnClick(Sender: TObject);
    procedure IniciarRainflowButtonClick(Sender: TObject);
    procedure LimparDigitaisButtonClick(Sender: TObject);
    procedure MostradoresTimerTimer(Sender: TObject);
    procedure TimerAtualizacaoDeInformacoesDaAquisicaoTimer(Sender: TObject);
    procedure PrepararTesteBitBtnClick(Sender: TObject);
    procedure BtnEscalaClick(Sender: TObject);
    procedure GridPanelResize(Sender: TObject);
    procedure PararTesteBitBtnClick(Sender: TObject);
    procedure IniciarTesteBitBtnClick(Sender: TObject);
    procedure ConfigurarCanaisBitBtnClick(Sender: TObject);
    procedure BtndtMenorClick(Sender: TObject);
    procedure BtndtMaiorClick(Sender: TObject);
    destructor Destroy(); override;
    procedure FormCreate(Sender: TObject);
    procedure BtnPatternClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TerminarRainflowButtonClick(Sender: TObject);
    procedure CongelarGraficoBitBtnClick(Sender: TObject);
    procedure DescongelarGraficoBitBtnClick(Sender: TObject);
    procedure BtnRNFStatusClick(Sender: TObject);


  private
    quantidade_ocupados: Integer;
    procedure OnGraficoClick(Sender: TObject);
    procedure OnGraficoResize(Sender: TObject);
    function  NovoGrafico(Pai: TWinControl; Titulo: String): TChart;
    procedure AtivaRainflow();
    procedure DesativaRainflow();


  public
    procedure LimpaGraficos();
    function  CriaGrafico(Titulo: String): TChart;
    function  CriaMostrador(): TMostrador;
    procedure AdicionaGraficoEMostrador(grafico: TChart; mostrador: TMostrador);
    procedure RedimensionaGridPanel();

  end;

var
  JanelaST5000: TJanelaST5000;

implementation
  uses UUSBEnvio, UGlobais, UTipos, Preparar_Teste, FConfiguracaoCanais;

{$R *.dfm}

procedure TJanelaST5000.FormActivate(Sender: TObject);
begin
    quantidade_ocupados := 0;
    ConfirmouConfiguracaoDosCanais();
    IniciaAquisicao(false);
    MostradoresTimer.Enabled := True;

end;

procedure TJanelaST5000.FormCreate(Sender: TObject);
begin
{ TODO 1: Mexer no DFM e arrancar depois }
  PrepararTesteBitBtn.Top  := PararTesteBitBtn.Top;
  PrepararTesteBitBtn.Left := PararTesteBitBtn.Left;

  IniciarTesteBitBtn.Top   := PararTesteBitBtn.Top;
  IniciarTesteBitBtn.Left  := PararTesteBitBtn.Left;

  BtnSair.Top  := BtnCancelar.Top;
  BtnSair.Left := BtnCancelar.Left;
end;

procedure TJanelaST5000.DesativaRainflow;
begin
     CallbackAtivaRainflow();
     IniciarRainflowButton.BringToFront();
end;

destructor TJanelaST5000.Destroy;
begin
  FechaAplicacao();
  inherited;
end;

procedure TJanelaST5000.MostradoresTimerTimer(Sender: TObject);
begin
     CallbackMostradoresTimer();
end;

procedure TJanelaST5000.ProximaPaginaBitBtnClick(Sender: TObject);
begin
     GridPanel1.Visible := not GridPanel1.Visible;
     GridPanel2.Visible := not GridPanel2.Visible;
     GridPanel3.Visible := not GridPanel3.Visible;
     GridPanel4.Visible := not GridPanel4.Visible;
end;

function TJanelaST5000.NovoGrafico(Pai: TWinControl; Titulo: String): TChart;
var
  grafico: TChart;
  fls: TFastLineSeries;
  tam: Integer;
begin

     grafico := TChart.Create(Self);
     tam := Length(Titulo);
     grafico.Tag := StrToInt(Titulo[tam]);
     fls := TFastLineSeries.Create(Self);

     fls.AutoRepaint := False;
     fls.XValues.Order := loNone;
     fls.YValues.Order := loNone;

     grafico.OnClick := OnGraficoClick;
     grafico.OnResize := OnGraficoResize;

     result := grafico;
     with grafico do
     begin
          AllowPanning := pmVertical;
          AllowZoom := False;
          Parent := Pai;
          AddSeries(fls);
          Align := alClient;
          BackWall.Brush.Color := clWhite;
          BackWall.Brush.Style := bsClear;
          Gradient.EndColor := clSilver;
          Gradient.StartColor := -1;
          Title.Text.Add(Titulo);
          Title.Font.Color := clYellow;
          BottomAxis.Axis.Color := clWhite;
          BottomAxis.Grid.Color := COR_GRADE;
          BottomAxis.Grid.SmallDots := True;
          BottomAxis.LabelsFont.Charset := DEFAULT_CHARSET;
          BottomAxis.LabelsFont.Color := clWhite;
          BottomAxis.LabelsFont.Height := -11;
          BottomAxis.LabelsFont.Name := 'Arial';
          BottomAxis.LabelsFont.Style := [];
          BottomAxis.LabelsSeparation := 25;
          BottomAxis.MinorGrid.Color := clWhite;
          BottomAxis.MinorTicks.Color := clWhite;
          BottomAxis.Ticks.Color := clWhite;
          BottomAxis.TicksInner.Color := clWhite;
          BottomAxis.Title.Caption := 'Tempo';
          BottomAxis.Title.Caption := '';
          BottomAxis.Title.Font.Charset := DEFAULT_CHARSET;
          BottomAxis.Title.Font.Color := clWhite;
          BottomAxis.Title.Font.Height := -11;
          BottomAxis.Title.Font.Name := 'Arial';
          BottomAxis.Title.Font.Style := [];
          BottomAxis.Automatic := False;
          BottomAxis.Minimum := 0;
          BottomAxis.Maximum := escala_horizontal;

          LeftAxis.Axis.Color := clWhite;
          LeftAxis.Grid.Color := COR_GRADE;
          LeftAxis.Grid.SmallDots := True;
          LeftAxis.LabelsFont.Charset := DEFAULT_CHARSET;
          LeftAxis.LabelsFont.Color := clWhite;
          LeftAxis.LabelsFont.Height := -11;
          LeftAxis.LabelsFont.Name := 'Arial';
          LeftAxis.LabelsFont.Style := [];
          LeftAxis.MinorGrid.Color := clWhite;
          LeftAxis.MinorTicks.Color := clWhite;
          LeftAxis.Ticks.Color := clWhite;
          LeftAxis.TicksInner.Color := clWhite;
          LeftAxis.Title.Caption := 'Tens'#227'o';
          LeftAxis.Title.Font.Charset := DEFAULT_CHARSET;
          LeftAxis.Title.Font.Color := clWhite;
          LeftAxis.Title.Font.Height := -11;
          LeftAxis.Title.Font.Name := 'Arial';
          LeftAxis.Title.Font.Style := [];
          LeftAxis.AutomaticMaximum := true;
          LeftAxis.AutomaticMinimum := true;
          LeftAxis.Automatic:=true;
          LeftAxis.Minimum := 0.0;
          LeftAxis.Maximum := 10.0;

          Legend.Visible := False;
          RightAxis.Axis.Color := clWhite;
          RightAxis.Grid.Color := clWhite;
          RightAxis.Ticks.Color := clWhite;
          RightAxis.Title.Caption := 'Tempo';
          View3D := False;
          View3DWalls := False;
          Color := -1;
          TabOrder := 1;
          ClipPoints := True;
          Canvas.ReferenceCanvas.Pen.Style := psSolid;
          Canvas.ReferenceCanvas.Pen.Width := 3;
          Tag := 0;
     end;
end;

function TJanelaST5000.CriaGrafico(Titulo: String): TChart;
var
  pai: TGridPanel;
begin
     if quantidade_ocupados < 8 then
     begin
          pai := GridPanel1;
     end else
     begin
          pai := GridPanel3;
     end;

     result := NovoGrafico(pai, Titulo);
end;

function TJanelaST5000.CriaMostrador(): TMostrador;
begin
     result := TMostrador.Create(JanelaST5000);
end;

procedure TJanelaST5000.AdicionaGraficoEMostrador(grafico: TChart; mostrador: TMostrador);
var
  pai_grafico: TGridPanel;
  pai_mostrador: TGridPanel;
begin

     if quantidade_ocupados < 8 then
     begin
          pai_grafico := GridPanel1;
          pai_mostrador := GridPanel2;
     end else
     begin
          pai_grafico := GridPanel3;
          pai_mostrador := GridPanel4;
     end;
     mostrador.Parent := pai_mostrador;
     pai_grafico.ControlCollection.AddControl(grafico, 0, quantidade_ocupados);
     pai_mostrador.ControlCollection.AddControl(mostrador, 0, quantidade_ocupados);
     Inc(quantidade_ocupados);
end;

procedure TJanelaST5000.LimpaGraficos;
begin
     GridPanel1.ControlCollection.Clear();
     GridPanel2.ControlCollection.Clear();
     GridPanel3.ControlCollection.Clear();
     GridPanel4.ControlCollection.Clear();

     GridPanel1.RowCollection.Clear();
     GridPanel2.RowCollection.Clear();
     GridPanel3.RowCollection.Clear();
     GridPanel4.RowCollection.Clear();

end;

procedure TJanelaST5000.LimparDigitaisButtonClick(Sender: TObject);
begin
     LimparDigitais();
end;

procedure TJanelaST5000.OnGraficoClick(Sender: TObject);
begin
     ClicouNoGrafico(Sender as TChart);
end;

procedure TJanelaST5000.OnGraficoResize(Sender: TObject);
var
  I: Integer;
  grafico: TChart;
begin
     for I := Low(canais) to High(canais) do
     begin
          grafico := (Sender as TChart);
          LimpaGrafico(grafico, I);
     end;
end;

procedure TJanelaST5000.RedimensionaGridPanel;
var
  I: Integer;
begin
    GridPanel1.RowCollection.BeginUpdate();
    GridPanel2.RowCollection.BeginUpdate();
    GridPanel3.RowCollection.BeginUpdate();
    GridPanel4.RowCollection.BeginUpdate();

    for I := 0 to GridPanel1.RowCollection.Count - 1 do
    begin
        GridPanel1.RowCollection.Items[I].SizeStyle := ssPercent;
        GridPanel1.RowCollection.Items[I].Value := 100/GridPanel1.RowCollection.Count;
    end;

    for I := 0 to GridPanel2.RowCollection.Count - 1 do
    begin
        GridPanel2.RowCollection.Items[I].SizeStyle := ssPercent;
        GridPanel2.RowCollection.Items[I].Value := 100/GridPanel1.RowCollection.Count;
    end;

    for I := 0 to GridPanel3.RowCollection.Count - 1 do
    begin
        GridPanel3.RowCollection.Items[I].SizeStyle := ssPercent;
        GridPanel3.RowCollection.Items[I].Value := 100/GridPanel1.RowCollection.Count;
    end;

    for I := 0 to GridPanel4.RowCollection.Count - 1 do
    begin
        GridPanel4.RowCollection.Items[I].SizeStyle := ssPercent;
        GridPanel4.RowCollection.Items[I].Value := 100/GridPanel1.RowCollection.Count;
    end;


    GridPanel1.RowCollection.EndUpdate();
    GridPanel2.RowCollection.EndUpdate();
    GridPanel3.RowCollection.EndUpdate();
    GridPanel4.RowCollection.EndUpdate();

end;

procedure TJanelaST5000.GridPanelResize(Sender: TObject);
begin
    (Sender as TGridPanel).RowCollection.BeginUpdate();
    (Sender as TGridPanel).RowCollection.EndUpdate();
end;


procedure TJanelaST5000.BtnEscalaClick(Sender: TObject);
begin
     AjustaGraficoCanalAtivo((Sender as TRadioButton).tag=1);
end;

procedure TJanelaST5000.BtndtMaiorClick(Sender: TObject);
begin
     AumentaEscalaHorizontal();
end;

procedure TJanelaST5000.BtndtMenorClick(Sender: TObject);
begin
     DiminuiEscalaHorizontal();
end;

procedure TJanelaST5000.ConfigurarCanaisBitBtnClick(Sender: TObject);
begin
  ParaAquisicao();
  if ConfiguracaoCanais.executar then
  begin
    quantidade_ocupados := 0;
    ConfirmouConfiguracaoDosCanais();
    IniciaAquisicao(false);
  end;
end;

procedure TJanelaST5000.PrepararTesteBitBtnClick(Sender: TObject);
begin
     CallbackPrepararTeste();
end;

procedure TJanelaST5000.IniciarTesteBitBtnClick(Sender: TObject);
begin
     InicioTeste:=Now();
     DataHoraLabel.Caption := DateTimeToStr(InicioTeste);
     TimerAtualizacaoDeInformacoesDaAquisicao.Enabled := True;
     GroupTeste.Visible:=true;
     if IniciaRainflowCheckbox.Checked then
     begin
       AtivaRainflow();
     end;
     IniciaAquisicao(true);
     ConfigurarCanaisBitBtn.Enabled:=false;

end;

procedure TJanelaST5000.PararTesteBitBtnClick(Sender: TObject);
begin
     if IniciaRainflowCheckbox.Checked then
     begin
       DesativaRainflow();
     end;
     ParaAquisicao();
     PrepararTesteBitBtn.BringToFront();
     ConfigurarCanaisBitBtn.Enabled:=true;
     IniciaAquisicao(false);
     TimerAtualizacaoDeInformacoesDaAquisicao.Enabled := false;

     GroupTeste.Visible:=false;

end;

procedure TJanelaST5000.TerminarRainflowButtonClick(Sender: TObject);
begin
     DesativaRainflow();
end;

procedure TJanelaST5000.TimerAtualizacaoDeInformacoesDaAquisicaoTimer(Sender: TObject);
var dt1:TdateTime;
begin
     PontosAquisitadosLabel.Caption := IntToStr (FPontos);
     dt1:=Now()-inicioTeste;
     DuracaoTesteLabel.Caption := TimeToStr(dt1);
end;



procedure TJanelaST5000.ZerarRainflowBitBtnClick(Sender: TObject);
begin
     CallbackZerarRainflow();
end;

procedure TJanelaST5000.IniciarRainflowButtonClick(Sender: TObject);
begin
     AtivaRainflow();
end;

procedure TJanelaST5000.FechaRainflowBitbtnClick(Sender: TObject);
begin
     CallbackFechaRainflow();
end;

procedure TJanelaST5000.AtivaRainflow;
begin
     TerminarRainflowButton.BringToFront();
     CallbackAtivaRainflow();
end;

procedure TJanelaST5000.BaixaRainflowBitbtnClick(Sender: TObject);
begin
     CallbackBaixaRainflow();
end;

procedure TJanelaST5000.DescongelarGraficoBitBtnClick(Sender: TObject);
begin
     CallbackDescongelarGrafico();
     CongelarGraficoBitBtn.BringToFront();
end;

procedure TJanelaST5000.CongelarGraficoBitBtnClick(Sender: TObject);
begin
     CallbackCongelarGrafico();
     DescongelarGraficoBitBtn.BringToFront();
end;

procedure TJanelaST5000.BtnPatternClick(Sender: TObject);
begin
     CallbackSetaPattern();
end;

procedure TJanelaST5000.BtnRNFStatusClick(Sender: TObject);
begin
  CallbackStatusRainflow();
end;

end.
