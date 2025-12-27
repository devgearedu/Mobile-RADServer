unit UCamera;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.MediaLibrary, FMX.MediaLibrary.Actions, System.Actions, FMX.ActnList,
  FMX.StdActns, FMX.Objects, FMX.StdCtrls, FMX.Controls.Presentation,System.Permissions;

type
  TForm65 = class(TForm)
    Layout1: TLayout;
    StyleBook1: TStyleBook;
    ToolBar1: TToolBar;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Image1: TImage;
    ActionList1: TActionList;
    TakePhotoFromLibraryAction1: TTakePhotoFromLibraryAction;
    TakePhotoFromCameraAction1: TTakePhotoFromCameraAction;
    ShowShareSheetAction1: TShowShareSheetAction;
    procedure Button1Click(Sender: TObject);
    procedure TakePhotoFromCameraAction1DidFinishTaking(Image: TBitmap);
    procedure TakePhotoFromLibraryAction1DidFinishTaking(Image: TBitmap);
    procedure ShowShareSheetAction1BeforeExecute(Sender: TObject);

  private const
      StoragePermission = 'android.permission.WRITE_EXTERNAL_STORAGE';
  private
      procedure DisplayRationale(Sender: TObject; const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
      procedure TakePicturePermissionRequestResult(Sender: TObject; const APermissions: TClassicStringDynArray; const AGrantResults: TClassicPermissionStatusDynArray);

    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form65: TForm65;

implementation
uses
  FMX.DialogService;

{$R *.fmx}

{ TForm65 }

procedure TForm65.Button1Click(Sender: TObject);
begin
 if TOSVersion.Check(11) then
   TakePhotoFromCameraaction1.Execute
  else
    PermissionsService.RequestPermissions([StoragePermission], TakePicturePermissionRequestResult, DisplayRationale);
end;

procedure TForm65.DisplayRationale(Sender: TObject;
  const APermissions: TClassicStringDynArray; const APostRationaleProc: TProc);
begin
    // Show an explanation to the user *asynchronously* - don't block this thread waiting for the user's response!
  // After the user sees the explanation, invoke the post-rationale routine to request the permissions
  TDialogService.ShowMessage('The app needs to access the device''s storage to save the photos',
    procedure(const AResult: TModalResult)
    begin
      APostRationaleProc;
    end)
end;

procedure TForm65.ShowShareSheetAction1BeforeExecute(Sender: TObject);
begin
   ShowShareSheetAction1.Bitmap.Assign(Image1.Bitmap);
end;

procedure TForm65.TakePhotoFromCameraAction1DidFinishTaking(Image: TBitmap);
begin
     Image1.Bitmap.Assign(Image);
end;

procedure TForm65.TakePhotoFromLibraryAction1DidFinishTaking(Image: TBitmap);
begin
  image1.Bitmap.Assign(image);
end;

procedure TForm65.TakePicturePermissionRequestResult(Sender: TObject;
  const APermissions: TClassicStringDynArray;
  const AGrantResults: TClassicPermissionStatusDynArray);
begin
   // 1 permission involved: WRITE_EXTERNAL_STORAGE
  if (Length(AGrantResults) = 1) and (AGrantResults[0] = TPermissionStatus.Granted) then
   TakePhotoFromCameraAction1.Execute
  else
    TDialogService.ShowMessage('Cannot take photos because the required permission has not been granted');

end;

end.
