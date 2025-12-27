program Project_aimation;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_animation in 'Unit_animation.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
