unit uFirst;

interface

uses
  System.UIConsts,System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects;

type
  TForm28 = class(TForm)
    Layout1: TLayout;
    Button1: TButton;
    StyleBook1: TStyleBook;
    Button2: TButton;
    Text1: TText;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form28: TForm28;

implementation

{$R *.fmx}
{$R *.XLgXhdpiTb.fmx ANDROID}
{$R *.iPhone.fmx IOS}
{$R *.NmXhdpiPh.fmx ANDROID}
{$R *.iPhone4in.fmx IOS}

procedure TForm28.Button1Click(Sender: TObject);
begin
   showMessage('hi');
end;

procedure TForm28.Button2Click(Sender: TObject);
begin
   ShowMessage('circle');
end;

procedure TForm28.Button3Click(Sender: TObject);
begin
  Text1.TextSettings.FontColor := clablue;
  button1.TextSettings.FontColor := clablue;
end;

end.
