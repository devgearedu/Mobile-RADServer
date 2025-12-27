program Project_pathanimation;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_pathanimation in 'Unit_pathanimation.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
