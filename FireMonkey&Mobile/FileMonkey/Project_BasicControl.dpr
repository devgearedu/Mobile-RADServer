program Project_BasicControl;

uses
  System.StartUpCopy,
  FMX.Forms,
  unit_BasicControl in 'unit_BasicControl.pas' {Form81};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm81, Form81);
  Application.Run;
end.
