program Project_Layout;

uses
  FMX.Forms,
  Unit_Layout_scale in 'Unit_Layout_scale.pas' {Form4};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm4, Form4);
  Application.Run;
end.
