program Project_sawonList;

uses
  System.StartUpCopy,
  FMX.Forms,
  uSawonList in 'uSawonList.pas' {Form65};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm65, Form65);
  Application.Run;
end.
