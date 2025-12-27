unit uSawonList;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.MultiView, FMX.ListBox, FMX.Layouts,
  FMX.TabControl, FMX.Objects, FMX.ListView.Types, FMX.ListView.Appearances,
  FMX.ListView.Adapters.Base, Fmx.Bind.GenData, Data.Bind.GenData,
  Data.Bind.EngExt, Fmx.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs,
  Fmx.Bind.Editors, Data.Bind.Components, Data.Bind.ObjectScope, FMX.Effects, FMX.Platform,
  FMX.Edit, FMX.ListView, System.Actions, FMX.ActnList, FMX.Gestures, FMX.PhoneDialer, System.Permissions;

type
  TForm65 = class(TForm)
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
    ImageControl1: TImageControl;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    ShadowEffect1: TShadowEffect;
    ShadowEffect2: TShadowEffect;
    ShadowEffect3: TShadowEffect;
    Button3: TButton;
    PrototypeBindSource1: TPrototypeBindSource;
    BindingsList1: TBindingsList;
    LinkListControlToField1: TLinkListControlToField;
    LinkControlToField1: TLinkControlToField;
    LinkControlToField2: TLinkControlToField;
    LinkControlToField3: TLinkControlToField;
    GestureManager1: TGestureManager;
    ActionList1: TActionList;
    NextTabAction1: TNextTabAction;
    PreviousTabAction1: TPreviousTabAction;
    procedure Button1Click(Sender: TObject);
    procedure ListBox1Change(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    FPhoneDialerService: IFMXPhoneDialerService;
    FCallPhonePermission: string;
    procedure DisplayRationale(Sender: TObject; const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
    procedure MakePhoneCallPermissionRequestResult(Sender: TObject; const APermissions: TClassicStringDynArray; const AGrantResults: TClassicPermissionStatusDynArray);

    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form65: TForm65;

implementation
uses
{$IFDEF ANDROID}
  Androidapi.Helpers,
  Androidapi.JNI.JavaTypes,
  Androidapi.JNI.Os,
{$ENDIF}
  FMX.DialogService;
{$R *.fmx}

procedure TForm65.Button1Click(Sender: TObject);
begin
    MultiView1.HideMaster;
end;

procedure TForm65.Button2Click(Sender: TObject);
begin
    Multiview1.ShowMaster;
end;

procedure TForm65.Button3Click(Sender: TObject);
begin
  if Edit3.Text = '' then   exit;

  TPlatformServices.Current.SupportsPlatformService(IFMXPhoneDialerService, FPhoneDialerService);
  if FPhoneDialerService = nil then
     raise Exception.Create('전화걸기 지원안됩니다');

  PermissionsService.RequestPermissions([FCallPhonePermission], MakePhoneCallPermissionRequestResult, DisplayRationale);

end;

procedure TForm65.DisplayRationale(Sender: TObject;
  const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
begin
  // Show an explanation to the user *asynchronously* - don't block this thread waiting for the user's response!
  // After the user sees the explanation, invoke the post-rationale routine to request the permissions
    TDialogService.ShowMessage('The app needs to be able to support your making phone calls',
    procedure(const AResult: TModalResult)
    begin
      APostRationaleProc;
    end)
end;

procedure TForm65.FormCreate(Sender: TObject);
begin
  {$IFDEF ANDROID}
  FCallPhonePermission := JStringToString(TJManifest_permission.JavaClass.CALL_PHONE);
  {$ENDIF}
end;

procedure TForm65.ListBox1Change(Sender: TObject);
begin
  case ListBox1.ItemIndex of
    0: begin
         TabControl1.ActiveTab := Tabitem1;
         Text1.Text := '사원목록';
       end;
    1: begin
          TabControl1.ActiveTab := Tabitem2;
          Text1.Text := '사원상세정보';
       end;
  end;
  Multiview1.hideMaster;
end;

procedure TForm65.MakePhoneCallPermissionRequestResult(Sender: TObject;
  const APermissions: TClassicStringDynArray;
  const AGrantResults: TClassicPermissionStatusDynArray);
begin
        // 1 permission involved: CALL_PHONE
  if (Length(AGrantResults) = 1) and (AGrantResults[0] = TPermissionStatus.Granted) then
    FPhoneDialerService.Call(edit3.Text)
  else
    TDialogService.ShowMessage('전화걸기 권한이 없음');
end;

end.
