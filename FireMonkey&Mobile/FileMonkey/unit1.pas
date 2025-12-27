unit unit1;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects;

type
  TForm81 = class(TForm)
    Layout1: TLayout;
    Button1: TButton;
    Label1: TLabel;
    StyleBook1: TStyleBook;
    Button2: TButton;
    Button3: TButton;
    Text1: TText;
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form81: TForm81;

implementation

{$R *.fmx}
{$R *.XLgXhdpiTb.fmx ANDROID}
{$R *.LgXhdpiPh.fmx ANDROID}
{$R *.NmXhdpiPh.fmx ANDROID}

procedure TForm81.Button1Click(Sender: TObject);
begin
  close;
end;

procedure TForm81.Button3Click(Sender: TObject);
begin
  showmessage('test');
end;

end.
