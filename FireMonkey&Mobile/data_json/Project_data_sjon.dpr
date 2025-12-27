program Project_data_sjon;

uses
  Vcl.Forms,
  UbatchMove in 'UbatchMove.pas' {BatchForm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TBatchForm, BatchForm);
  Application.Run;
end.
