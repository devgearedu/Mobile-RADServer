unit Unit_Layout_scale;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Layouts;

type
  TForm4 = class(TForm)
    Layout1: TLayout;
    Button1: TButton;
    Label1: TLabel;
    Layout2: TLayout;
    Button2: TButton;
    Label2: TLabel;
    Layout4: TLayout;
    Button4: TButton;
    Label4: TLabel;
    Layout6: TLayout;
    Button6: TButton;
    Label6: TLabel;
    Layout7: TLayout;
    Button7: TButton;
    Label7: TLabel;
    ScaledLayout1: TScaledLayout;
    TrackBar1: TTrackBar;
    procedure TrackBar1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.fmx}

procedure TForm4.TrackBar1Change(Sender: TObject);
begin
 ScaledLayout1.Scale.X := trackbar1.Value;
 ScaledLayout1.Scale.y := trackbar1.Value;

end;

end.
