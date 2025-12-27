program Project_SQLite;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_SQLite in 'Unit_SQLite.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
