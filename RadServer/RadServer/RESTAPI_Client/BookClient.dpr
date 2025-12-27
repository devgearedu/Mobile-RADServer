program BookClient;

uses
  System.StartUpCopy,
  FMX.Forms,
  ClientForm in 'ClientForm.pas' {Form1},
  DataAccessModule in 'DataAccessModule.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
