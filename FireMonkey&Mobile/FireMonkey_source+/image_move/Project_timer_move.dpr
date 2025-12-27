program Project_timer_move;

uses
  System.StartUpCopy,
  FMX.Forms,
  Unit_timer_Move in 'Unit_timer_Move.pas' {Form78};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm78, Form78);
  Application.Run;
end.
