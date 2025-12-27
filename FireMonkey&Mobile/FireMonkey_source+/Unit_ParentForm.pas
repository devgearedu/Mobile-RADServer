unit Unit_ParentForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation;

type
  TParentForm = class(TForm)
    Panel1: TPanel;
    procedure FormCreate(Sender: TObject);
  private
    procedure EmbedForm(AParent:TControl; AForm:TCustomForm);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ParentForm: TParentForm;

implementation

{$R *.fmx}

uses Unit_EmbeddedForm;

{ TParentForm }

procedure TParentForm.EmbedForm(AParent: TControl; AForm: TCustomForm);
begin
  while AForm.ChildrenCount > 0 do
        AForm.Children[0].Parent := AParent;
end;

procedure TParentForm.FormCreate(Sender: TObject);
begin
  EmbedForm(Panel1, TembeddedForm.Create(self));
end;

end.
