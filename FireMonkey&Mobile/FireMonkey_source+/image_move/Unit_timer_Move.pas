unit Unit_timer_Move;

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
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form78: TForm78;
  PathAnimation1 : TPathAnimation;
  Timer1 : TTimer;

implementation

{$R *.fmx}

procedure TForm78.Button1Click(Sender: TObject);
begin
    Timer1.Enabled :=  True;
end;

procedure TForm78.FormCreate(Sender: TObject);
begin
  Timer1 := TTimer.Create(Self);
  Timer1.Interval := 100;
  Timer1.OnTimer := Timer1Timer;
  Timer1.Enabled := False;

end;

procedure TForm78.Timer1Timer(Sender: TObject);
begin
with Image1.Position do
  begin
    { Left to Top }
    if (X < 200) and (Y <= 200) then
    begin
      X := X + 10;
      Y := Y - 10;
    end
    { Top to Right }
    else if (X >= 200) and (Y < 200) then
    begin
      X := X + 10;
      Y := Y + 10;
    end
    { Right to Bottom }
    else if (X > 200) and (Y >= 200) then
    begin
      X := X - 10;
      Y := Y + 10;
    end
    { Bottom to Left }
    else
    begin
      X := X - 10;
      Y := Y - 10;
    end;
end;
end;
end.
