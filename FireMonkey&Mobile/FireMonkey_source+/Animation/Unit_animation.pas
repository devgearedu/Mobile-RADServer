unit Unit_animation;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, System.TypInfo,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.ListBox,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects, FMX.Ani,system.UIConsts;

type
  TForm78 = class(TForm)
    Rectangle1: TRectangle;
    Button1: TButton;
    Button2: TButton;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    FloatAnimation1: TFloatAnimation;
    FloatAnimation2: TFloatAnimation;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormPaint(Sender: TObject; Canvas: TCanvas; const ARect: TRectF);
    procedure FloatAnimation1Process(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form78: TForm78;

implementation
var
  saveX, saveY: Single;
  oldPos: TPointF;
  posArray: array [0 .. 3000] of TPointF;
  next: Integer;

{$R *.fmx}

procedure TForm78.Button1Click(Sender: TObject);
var
  AniType: TAnimationType;
  InterpType: TInterpolationType;
begin
  AniType := TAnimationType(Integer(ComboBox2.ListBox.Items.Objects[ComboBox2.ItemIndex]));
  FloatAnimation2.AnimationType := AniType;
  InterpType := TInterpolationType(Integer(ComboBox1.ListBox.Items.Objects[ComboBox1.ItemIndex]));
  FloatAnimation2.Interpolation := InterpType;
  FloatAnimation1.Start;
  FloatAnimation2.Start;
  Button1.Enabled := false;
  Button2.Enabled :=true;

end;

procedure TForm78.Button2Click(Sender: TObject);
begin
   // Returns the rectangle to the starting position
  Rectangle1.Position.X := saveX;
  Rectangle1.Position.Y := saveY;
  oldPos.X := saveX;
  oldPos.Y := saveY;
  button1.Enabled := true;
  button2.Enabled := false;
end;

procedure TForm78.FloatAnimation1Process(Sender: TObject);
var
  newPos: TPointF;
begin
  newPos.X := Rectangle1.Position.X;
  newPos.Y := Rectangle1.Position.Y;
  if ((oldPos.X <> newPos.X) OR (oldPos.Y <> newPos.Y)) then
  begin
    next := next + 1;
    posArray[next] := newPos;
    oldPos := newPos;
    Invalidate;
  end;

end;

procedure TForm78.FormCreate(Sender: TObject);
var
  i: Integer;
  s: string;
begin
  //  Populate the ComboBox items with possible values for Interpolation
  for i := Integer(Low(TInterpolationType)) to Integer(High(TInterpolationType)) do
  begin
    s := GetEnumName(TypeInfo(TInterpolationType), i);
    ComboBox1.ListBox.Items.AddObject(s, TObject(i));
  end;
  ComboBox1.ItemIndex := 0;

  // Populate the ComboBox items with possible values for AnimationType
  for i := Integer(Low(TAnimationType)) to Integer(High(TAnimationType)) do
  begin
    s := GetEnumName(TypeInfo(TAnimationType), i);
    ComboBox2.ListBox.Items.AddObject(s, TObject(i));
  end;
  ComboBox2.ItemIndex := 0;

  saveX := Rectangle1.Position.X;
  saveY := Rectangle1.Position.Y;
  oldPos.X := Rectangle1.Position.X;
  oldPos.Y := Rectangle1.Position.Y;
  next := 0;
  posArray[next] := oldPos;

  Self.Fill.Color := claSilver;

  // Attach the FloatAnimations to the Rectangle's position
  FloatAnimation1.Parent := Rectangle1;
  FloatAnimation1.PropertyName := 'Position.X';
  FloatAnimation1.StopValue := Rectangle1.Position.X + 200;
  FloatAnimation1.Duration := 5;
  FloatAnimation1.AnimationType := TAnimationType.In;
  FloatAnimation1.Interpolation := TInterpolationType.Linear;
  FloatAnimation1.StartFromCurrent := True;

  FloatAnimation2.Parent := Rectangle1;
  FloatAnimation2.PropertyName := 'Position.Y';
  FloatAnimation2.StopValue := Rectangle1.Position.Y - 200;
  FloatAnimation2.Duration := 5;
  FloatAnimation2.AnimationType := TAnimationType.In;
  FloatAnimation2.Interpolation := TInterpolationType.Linear;
  FloatAnimation2.StartFromCurrent := True;
end;


procedure TForm78.FormPaint(Sender: TObject; Canvas: TCanvas;
  const ARect: TRectF);
var
  i: Integer;
begin
  Canvas.BeginScene;
  Canvas.Stroke.Thickness := 4;
  Canvas.Fill.Color := claBlack;
  Canvas.FillEllipse(RectF(FloatAnimation1.StopValue - 2,
    FloatAnimation2.StopValue - 2, FloatAnimation1.StopValue + 2,
    FloatAnimation2.StopValue + 2), 100);
  Canvas.FillEllipse(RectF(saveX - 2, saveY - 2, saveX + 2, saveY + 2), 100);
  Canvas.FillEllipse(RectF(Rectangle1.Position.X - 2, Rectangle1.Position.Y - 2,
    Rectangle1.Position.X + 2, Rectangle1.Position.Y + 2), 100);
  for i := 0 to next - 1 do
  begin
    if ((posArray[i].X <> FloatAnimation1.StopValue) and
      (posArray[i].Y <> FloatAnimation2.StopValue)) then
    begin
      Canvas.DrawLine(posArray[i], posArray[i + 1], 1.0);
    end;
  end;
  Canvas.EndScene;

end;

end.
