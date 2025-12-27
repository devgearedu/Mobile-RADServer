program Project_First;

uses
  System.StartUpCopy,
  FMX.Forms,
  unit1 in 'unit1.pas' {Form81};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm81, Form81);
  Application.Run;
end.
