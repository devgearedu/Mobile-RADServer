program Project_Camera;

uses
  System.StartUpCopy,
  FMX.Forms,
  UCamera in 'UCamera.pas' {Form65};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm65, Form65);
  Application.Run;
end.
