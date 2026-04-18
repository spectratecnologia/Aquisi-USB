unit UMostrador;

interface

uses
  SysUtils, Classes, Controls, StdCtrls, ExtCtrls, Graphics, Windows;

type
  TMostrador = class(TWinControl)
    constructor Create(AOwner: TComponent); override;
    destructor Destroy(); override;
  private
    FMinimo: Double;
    FMinimoInicializado: Boolean;
    FMaximo: Double;
    FMaximoInicializado: Boolean;
    FAtual:  Double;
    
    ShapeFundo: TShape;
    ShapeLinhaVertical: TShape;
    ShapeLinhaHorizontal: TShape;
    LabelMin: TLabel;
    LabelMax: TLabel;
    LabelAtual: TLabel;
    LabelValorMin: TLabel;
    LabelValorMax: TLabel;
    LabelValorAtual: TLabel;

    function GetAtual(): Double;
    function GetMinimo(): Double;
    function GetMaximo(): Double;

    procedure SetMaximo(valor: Double);
    procedure SetMinimo(valor: Double);
    procedure SetAtual (valor: Double);
  protected
  public
      procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
      procedure Limpa();

  published
    property Minimo: Double read GetMinimo;
    property Maximo: Double read GetMaximo;
    property Atual:  Double read GetAtual write SetAtual;
  end;


const
  CAPTION_INICIAL = 'XXXX.XX';
  ESPACAMENTO = 2;
  ESPACAMENTO_2 = 12;

procedure Register;


implementation

procedure Register;
begin
  RegisterComponents('Lameiro', [TMostrador]);
end;

{ TMostrador }


constructor TMostrador.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);
   ShapeFundo:= TShape.Create(AOwner);
   with ShapeFundo do
   begin
    Width:= 250;
    Height:= 80;
    Brush.Color := clBlack;
    Shape:= stRoundRect;
    Parent := self;
   end;

  ShapeLinhaVertical := TShape.Create(AOwner);
  with ShapeLinhaVertical do
  begin
    Width:= 1;
    Height:= Round(ShapeFundo.Height/2);
    Pen.Color:= clWhite;
    Parent := self;
  end;

  ShapeLinhaHorizontal := TShape.Create(AOwner);
  with ShapeLinhaHorizontal do
  begin
    Width:= ShapeFundo.Width;
    Height:= 1;
    Pen.Color:= clWhite;
    Parent := self;
  end;

  LabelMin := TLabel.Create(AOwner);
  with LabelMin do
  begin
    Width:= 18;
    Height:= 14;
    Caption:= 'Min';
    Font.Charset := DEFAULT_CHARSET;
    Font.Color:= clWhite;
    Font.Height:= -12;
    Font.Name:= 'Tahoma';
    Font.Style:= [];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  LabelMax:= TLabel.Create(AOwner);
  with LabelMax do
  begin
    Width:= 21;
    Height:= 14;
    Caption:= 'Max';
    Font.Charset:= DEFAULT_CHARSET;
    Font.Color:= clWhite;
    Font.Height:= -12;
    Font.Name:= 'Tahoma';
    Font.Style:= [];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  LabelAtual := TLabel.Create(AOwner);
  with LabelAtual do
  begin
    Width:= 28;
    Height:= 14;
    Caption:= 'Atual';
    Font.Charset:= DEFAULT_CHARSET;
    Font.Color:= clWhite;
    Font.Height:= -12;
    Font.Name:= 'Tahoma';
    Font.Style:= [];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  LabelValorMin := TLabel.Create(AOwner);
  with LabelValorMin do
  begin
    Width:= 98;
    Height:= 29;
    Caption:= CAPTION_INICIAL;
    Font.Charset:= DEFAULT_CHARSET;
    Font.Color:= clLime;
    Font.Height:= -24;
    Font.Name:= 'Tahoma';
    Font.Style:= [fsBold];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  LabelValorMax := TLabel.Create(AOwner);
  with LabelValorMax do
  begin
    Width:= 98;
    Height:= 29;
    Caption:= CAPTION_INICIAL;
    Font.Charset:= DEFAULT_CHARSET;
    Font.Color:= clLime;
    Font.Height:= -24;
    Font.Name:= 'Tahoma';
    Font.Style:= [fsBold];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  LabelValorAtual := TLabel.Create(AOwner);
  with LabelValorAtual do
  begin
    AutoSize := False;
    Alignment := taCenter ;
    Width:= ShapeFundo.Width;
    Height:= 29;
    Caption:= CAPTION_INICIAL;
    Font.Charset:= DEFAULT_CHARSET;
    Font.Color:= clYellow;
    Font.Height:= -24;
    Font.Name:= 'Tahoma';
    Font.Style:= [fsBold];
    ParentFont:= False;
    Transparent:= True;
    Parent := self;
  end;

  Self.SetBounds(self.Left, self.Top, ShapeFundo.Width, ShapeFundo.Height);
end;

destructor TMostrador.Destroy;
begin
  LabelMin.Destroy();
  LabelMax.Destroy();
  LabelAtual.Destroy();
  LabelValorMin.Destroy();
  LabelValorMax.Destroy();
  LabelValorAtual.Destroy();
  ShapeFundo.Destroy();
  ShapeLinhaVertical.Destroy();
  ShapeLinhaHorizontal.Destroy();
  inherited;
end;

function TMostrador.GetAtual: Double;
begin
  result := FAtual;
end;

function TMostrador.GetMaximo(): Double;
begin
  result := self.FMaximo;
end;

function TMostrador.GetMinimo(): Double;
begin
  result := self.FMinimo;
end;

procedure TMostrador.Limpa;
begin
     self.FMinimoInicializado := False;
     self.FMaximoInicializado := False;
end;

procedure TMostrador.SetAtual(valor: Double);
var
  decimal_separator_antigo: Char;
begin
  FAtual := valor;
  decimal_separator_antigo := DecimalSeparator;
  DecimalSeparator := '.';
  LabelValorAtual.Caption := Format('%4.2f', [valor]);
  DecimalSeparator := decimal_separator_antigo;

  if not FMinimoInicializado then
  begin
    SetMinimo(valor);
    FMinimoInicializado := True;
  end;

  if not FMaximoInicializado then
  begin
    SetMaximo(valor);
    FMaximoInicializado := True;
  end;

  if valor < self.GetMinimo() then
  begin
    self.SetMinimo(valor);
  end;

  if valor > self.GetMaximo() then
  begin
    self.SetMaximo(valor);
  end;
end;

procedure TMostrador.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
  inherited SetBounds(ALeft, ATop, ShapeFundo.Width, AHeight);

  with ShapeFundo do
  begin
    Left := 0;
    Top := 0;
  end;

  with ShapeLinhaVertical do
  begin
    Left:= ShapeFundo.Left + Round(ShapeFundo.Width/2);
    Top:= ShapeFundo.Top;
  end;

  with ShapeLinhaHorizontal do
  begin
    Left:= ShapeFundo.Left;
    Top:= ShapeFundo.Top + Round(ShapeFundo.Height/2);
  end;

  with LabelMin do
  begin
    Left:= ShapeFundo.Left + ESPACAMENTO_2;
    Top:= ShapeFundo.Top + ESPACAMENTO;
  end;

  with LabelMax do
  begin
    Left:= ShapeLinhaVertical.BoundsRect.Right + ESPACAMENTO_2;
    Top:= LabelMin.Top;
  end;

  with LabelAtual do
  begin
    Left:= Round ((ShapeFundo.Width - LabelAtual.Width)/2);
    Top:= ShapeLinhaHorizontal.BoundsRect.Bottom + ESPACAMENTO;
  end;

  with LabelValorMin do
  begin
    Left:= LabelMin.Left;
    Top:= LabelMin.BoundsRect.Bottom - 4;
  end;

  with LabelValorMax do
  begin
    Left:= LabelMax.Left;
    Top:= LabelValorMin.Top;
  end;

  with LabelValorAtual do
  begin
    Left := Round((ShapeFundo.Width - LabelValorAtual.Width)/2);
    Top := LabelAtual.BoundsRect.Bottom - 4; // ???
  end;
end;

procedure TMostrador.SetMaximo(valor: Double);
var
  decimal_separator_antigo: Char;
begin
  self.FMaximo := valor;
  decimal_separator_antigo := DecimalSeparator;
  DecimalSeparator := '.';
  LabelValorMax.Caption := Format('%4.2f', [valor]);
  DecimalSeparator := decimal_separator_antigo;
end;

procedure TMostrador.SetMinimo(valor: Double);
var
  decimal_separator_antigo: Char;
begin
  self.FMinimo := valor;
  decimal_separator_antigo := DecimalSeparator;
  DecimalSeparator := '.';
  LabelValorMin.Caption := Format('%4.2f', [valor]);
  DecimalSeparator := decimal_separator_antigo;
end;

end.
