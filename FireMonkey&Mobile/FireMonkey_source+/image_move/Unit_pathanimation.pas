unit Unit_pathanimation;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects;

type
  TForm78 = class(TForm)
    Image1: TImage;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form78: TForm78;
  PathAnimation1 : TPathAnimation;

implementation

{$R *.fmx}

procedure TForm78.Button1Click(Sender: TObject);
begin
   PathAnimation1.Start;
end;

procedure TForm78.FormCreate(Sender: TObject);
begin

  PathAnimation1 := TPathAnimation.Create(Self);
  PathAnimation1.Parent := Image1;
  PathAnimation1.Path.MoveTo(PointF(0, 0));
  PathAnimation1.Path.LineTo(PointF(200,-200));
  PathAnimation1.Path.LineTo(PointF(400,0));
  PathAnimation1.Path.LineTo(PointF(200,200));
  PathAnimation1.Path.ClosePath;
  PathAnimation1.Loop := True;
  PathAnimation1.Duration := 8;
end;



end.
