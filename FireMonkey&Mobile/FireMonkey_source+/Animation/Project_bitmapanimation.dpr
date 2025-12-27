program Project_bitmapanimation;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_bitmapanimation in 'Unit_bitmapanimation.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
