program Project_floatanimation_move;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_Floatanimation_move in 'Unit_Floatanimation_move.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
