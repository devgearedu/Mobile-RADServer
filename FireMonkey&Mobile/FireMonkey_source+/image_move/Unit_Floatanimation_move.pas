unit Unit_Floatanimation_move;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects, FMX.Ani;

type
  TForm78 = class(TForm)
    Image1: TImage;
    Button1: TButton;
    FloatAnimation1: TFloatAnimation;
    FloatAnimation2: TFloatAnimation;
    FloatAnimation3: TFloatAnimation;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FloatAnimation2Finish(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form78: TForm78;

implementation

{$R *.fmx}

procedure TForm78.Button1Click(Sender: TObject);
begin
    if not FloatAnimation1.Running then
  begin
    FloatAnimation1.Start;
    FloatAnimation2.Start;
  end;
end;

procedure TForm78.FloatAnimation2Finish(Sender: TObject);
begin
 FloatAnimation3.Start;
end;

procedure TForm78.FormCreate(Sender: TObject);
begin
  FloatAnimation1.PropertyName := 'Position.X';
  FloatAnimation1.StartFromCurrent := True;
  FloatAnimation1.StopValue := Image1.Position.X + 400;
  FloatAnimation1.Duration := 4;
  FloatAnimation1.Loop := True;
  FloatAnimation1.AutoReverse := True;

  FloatAnimation2.PropertyName := 'Position.Y';
  FloatAnimation2.StartFromCurrent := True;
  FloatAnimation2.StopValue := Image1.Position.Y - 200;
  FloatAnimation2.Duration := 2;

  FloatAnimation3.PropertyName := 'Position.Y';
  FloatAnimation2.StartFromCurrent := True;
  FloatAnimation3.StopValue := Image1.Position.Y + 200;
  FloatAnimation3.Duration := 4;
  FloatAnimation3.Loop := True;
  FloatAnimation3.AutoReverse := True;

end;


end.
