unit ClientForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.MultiView, FMX.ListBox, FMX.Layouts,
  FMX.TabControl, FMX.Objects, FMX.ListView.Types, FMX.ListView.Appearances,
  FMX.ListView.Adapters.Base, Fmx.Bind.GenData, Data.Bind.GenData,
  Data.Bind.EngExt, Fmx.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs,
  Fmx.Bind.Editors, Data.Bind.Components, Data.Bind.ObjectScope, FMX.Effects, FMX.Platform,
  FMX.Edit, FMX.ListView, System.Actions, FMX.ActnList, FMX.Gestures, FMX.PhoneDialer, System.Permissions,
  MultiDetailAppearanceU, FMX.Memo.Types, FMX.ScrollBox, FMX.Memo,
  Data.Bind.DBScope, Fmx.Bind.Navigator;

type
  TMobileForm = class(TForm)
    MultiView1: TMultiView;
    ToolBar1: TToolBar;
    Button1: TButton;
    StyleBook1: TStyleBook;
    ListBox1: TListBox;
    ListBoxItem1: TListBoxItem;
    ListBoxItem2: TListBoxItem;
    Layout1: TLayout;
    ToolBar2: TToolBar;
    Button2: TButton;
    Text1: TText;
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    ListView1: TListView;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    ShadowEffect1: TShadowEffect;
    ShadowEffect2: TShadowEffect;
    ShadowEffect3: TShadowEffect;
    GestureManager1: TGestureManager;
    ActionList1: TActionList;
    NextTabAction1: TNextTabAction;
    PreviousTabAction1: TPreviousTabAction;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkListControlToField1: TLinkListControlToField;
    LinkControlToField1: TLinkControlToField;
    LinkControlToField2: TLinkControlToField;
    LinkControlToField3: TLinkControlToField;
    Edit4: TEdit;
    ShadowEffect4: TShadowEffect;
    LinkControlToField4: TLinkControlToField;
    Memo1: TMemo;
    ShadowEffect5: TShadowEffect;
    LinkControlToField6: TLinkControlToField;
    LiveBindingsBindNavigateInsert1: TFMXBindNavigateInsert;
    LiveBindingsBindNavigateDelete1: TFMXBindNavigateDelete;
    LiveBindingsBindNavigatePost1: TFMXBindNavigatePost;
    LiveBindingsBindNavigateCancel1: TFMXBindNavigateCancel;
    LiveBindingsBindNavigateApplyUpdates1: TFMXBindNavigateApplyUpdates;
    LiveBindingsBindNavigateCancelUpdates1: TFMXBindNavigateCancelUpdates;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Host_Edit: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure ListBox1Change(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure LiveBindingsBindNavigateDelete1Execute(Sender: TObject);
    procedure LiveBindingsBindNavigateApplyUpdates1Execute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

    { Private declarations }
  public
    { Public declarations }
  end;

var
  MobileForm: TMobileForm;

implementation
uses
{$IFDEF ANDROID}
  Androidapi.Helpers,
  Androidapi.JNI.JavaTypes,
  Androidapi.JNI.Os,
{$ENDIF}
  FMX.DialogService, ClientModule;
{$R *.fmx}

procedure TMobileForm.Button1Click(Sender: TObject);
begin
    MultiView1.HideMaster;
end;

procedure TMobileForm.Button2Click(Sender: TObject);
begin
    Multiview1.ShowMaster;
end;





procedure TMobileForm.FormCreate(Sender: TObject);
begin
    dm.RestClient1.BaseURL := 'http://' + Host_Edit.text + ':8080/fishfacts';

    dm.RESTRequest1.Execute;
end;

procedure TMobileForm.ListBox1Change(Sender: TObject);
begin
  case ListBox1.ItemIndex of
    0: begin
         TabControl1.ActiveTab := Tabitem1;
         Text1.Text := '물고기 도감 리스트';
       end;
    1: begin
          TabControl1.ActiveTab := Tabitem2;
          Text1.Text := '물고기 상세정보및 편집 ';
       end;

  end;
  Multiview1.hideMaster;
end;

procedure TMobileForm.LiveBindingsBindNavigateApplyUpdates1Execute(
  Sender: TObject);
begin
  dm.SaveData;
end;

procedure TMobileForm.LiveBindingsBindNavigateDelete1Execute(Sender: TObject);
begin
  dm.DeleteData;
end;

end.
