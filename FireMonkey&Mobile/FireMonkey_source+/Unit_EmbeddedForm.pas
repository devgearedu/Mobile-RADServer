unit Unit_EmbeddedForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.DateTimeCtrls,fmx.calendar, FMX.Controls.Presentation;

type
  TEmbeddedForm = class(TForm)
    Calendar1: TCalendar;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  EmbeddedForm: TEmbeddedForm;

implementation

{$R *.fmx}

procedure TEmbeddedForm.Button1Click(Sender: TObject);
begin
  close;
end;

end.
