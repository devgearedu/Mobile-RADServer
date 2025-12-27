program Project_json_readwrite;

uses
  Vcl.Forms,
  howto_jsonwrite_read in 'howto_jsonwrite_read.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
