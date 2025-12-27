program Project_effect;

uses
  System.StartUpCopy,
  FMX.Forms,
  Umain_effect in 'Umain_effect.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
