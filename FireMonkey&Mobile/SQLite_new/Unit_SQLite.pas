unit Unit_SQLite;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  Data.Bind.Controls, System.Rtti, FMX.Grid.Style, Data.Bind.EngExt,
  Fmx.Bind.DBEngExt, Fmx.Bind.Grid, System.Bindings.Outputs, Fmx.Bind.Editors,
  Data.Bind.Components, Data.Bind.Grid, FMX.Controls.Presentation,
  FMX.ScrollBox, FMX.Grid, Data.Bind.DBScope, FMX.Layouts, Fmx.Bind.Navigator,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  // 추가
  System.Permissions, FMX.Objects,
  // 추가 끝
  FireDAC.Comp.UI, FMX.Memo.Types, FMX.Memo;

type
  TForm1 = class(TForm)
    fdconnection1: TFDConnection;
    FDTable1: TFDTable;
    BindNavigator1: TBindNavigator;
    BindSourceDB1: TBindSourceDB;
    StringGrid1: TStringGrid;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    Memo1: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure fdconnection1BeforeConnect(Sender: TObject);
  private
    { Private declarations }
    LPath :string;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses
{$IFDEF ANDROID}
  Androidapi.Helpers,
  Androidapi.JNI.JavaTypes,
  Androidapi.JNI.Os,
{$ENDIF}
    IOUtils,FMX.DialogService;

{$R *.fmx}

{ TForm1 }

procedure TForm1.fdconnection1BeforeConnect(Sender: TObject);
begin
  {$IF DEFINED(IOS) or DEFINED(ANDROID)}
  FDConnection1.Params.Values['Database'] := lpath;
  {$ENDIF}

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
 {$IF DEFINED(ANDROID)}
  lpath := TPath.Combine(TPath.GetDocumentsPath, 'fddemo.sdb');
  if not TFile.Exists(LPath) then
     TFile.copy(TPATH.Combine(TPath.GetHomepath,'fddemo.sdb'), lpath);
  {$ENDIF}

   if not fdconnection1.connected then
         fdconnection1.open;
      fdtable1.open;
end;

end.
