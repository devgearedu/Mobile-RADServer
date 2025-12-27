program FishFactsMobile;

uses
  System.StartUpCopy,
  FMX.Forms,
  ClientForm in 'ClientForm.pas' {MobileForm},
  ClientModule in 'ClientModule.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TMobileForm, MobileForm);
  Application.Run;
end.
