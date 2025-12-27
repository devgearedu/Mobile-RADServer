program Project_First;

uses
  System.StartUpCopy,
  FMX.Forms,
  uFirst in 'uFirst.pas' {Form28};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm28, Form28);
  Application.Run;
end.
