unit unit_BasicControl;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Colors,
  FMX.ListBox, FMX.ComboEdit, FMX.DateTimeCtrls, FMX.Controls.Presentation,
  FMX.Edit, FMX.Layouts, FMX.TabControl,system.UIConsts, FMX.ListView.Types,
  FMX.ListView.Appearances, FMX.ListView.Adapters.Base, Data.Bind.EngExt,
  Fmx.Bind.DBEngExt, System.Rtti, System.Bindings.Outputs, Fmx.Bind.Editors,
  Data.Bind.Components, Data.Bind.DBScope, Data.DB, Datasnap.DBClient,
  FMX.ListView, FMX.Gestures, System.Actions, FMX.ActnList, FMX.Grid.Style,
  Fmx.Bind.Grid, Fmx.Bind.GenData, Data.Bind.GenData, Data.Bind.ObjectScope,
  Data.Bind.Grid, FMX.StdCtrls, FMX.Grid, FMX.ScrollBox, MultiDetailAppearanceU,
  FMX.Ani, FMX.Objects, FMX.Effects, FMX.Filter.Effects;

type
  TForm81 = class(TForm)
    Layout1: TLayout;
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    TabItem3: TTabItem;
    TabItem4: TTabItem;
    TabItem5: TTabItem;
    ListBox1: TListBox;
    ListBoxGroupHeader1: TListBoxGroupHeader;
    ListBoxItem1: TListBoxItem;
    ListBoxItem2: TListBoxItem;
    ListBox2: TListBox;
    ListBoxItem3: TListBoxItem;
    ListBoxItem4: TListBoxItem;
    ListBoxItem5: TListBoxItem;
    ListBoxItem6: TListBoxItem;
    ListBoxItem7: TListBoxItem;
    Edit1: TEdit;
    DateEdit1: TDateEdit;
    ComboEdit1: TComboEdit;
    ComboBox1: TComboBox;
    StyleBook1: TStyleBook;
    ColorComboBox1: TColorComboBox;
    ClientDataSet1: TClientDataSet;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkFillControlToField1: TLinkFillControlToField;
    LinkFillControlToField2: TLinkFillControlToField;
    ActionList1: TActionList;
    NextTabAction1: TNextTabAction;
    PreviousTabAction1: TPreviousTabAction;
    GestureManager1: TGestureManager;
    Grid1: TGrid;
    StringGrid1: TStringGrid;
    Button1: TButton;
    ClientDataSet2: TClientDataSet;
    BindSourceDB2: TBindSourceDB;
    LinkGridToDataSourceBindSourceDB22: TLinkGridToDataSource;
    PrototypeBindSource1: TPrototypeBindSource;
    LinkGridToDataSourcePrototypeBindSource1: TLinkGridToDataSource;
    Rectangle1: TRectangle;
    ColorAnimation1: TColorAnimation;
    Rectangle2: TRectangle;
    Rectangle3: TRectangle;
    TabItem6: TTabItem;
    ImageControl1: TImageControl;
    Image1: TImage;
    ImageControl2: TImageControl;
    BitmapAnimation1: TBitmapAnimation;
    FloatAnimation1: TFloatAnimation;
    Button2: TButton;
    Button3: TButton;
    CheckBox1: TCheckBox;
    FloatAnimation2: TFloatAnimation;
    CheckBox2: TCheckBox;
    FloatAnimation3: TFloatAnimation;
    Button4: TButton;
    FloatAnimation4: TFloatAnimation;
    FloatAnimation5: TFloatAnimation;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit13: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    ShadowEffect1: TShadowEffect;
    BlurEffect1: TBlurEffect;
    InnerGlowEffect1: TInnerGlowEffect;
    BevelEffect1: TBevelEffect;
    ReflectionEffect1: TReflectionEffect;
    ListView1: TListView;
    LinkFillControlToField3: TLinkFillControlToField;
    ListView2: TListView;
    LinkFillControlToField4: TLinkFillControlToField;
    RippleEffect1: TRippleEffect;
    TilerEffect1: TTilerEffect;
    PaperSketchEffect1: TPaperSketchEffect;
    SharpenEffect1: TSharpenEffect;
    PencilStrokeEffect1: TPencilStrokeEffect;
    ToonEffect1: TToonEffect;
    FillRGBEffect1: TFillRGBEffect;
    GlowEffect1: TGlowEffect;
    BandsEffect1: TBandsEffect;
    FillRGBEffect2: TFillRGBEffect;
    MaskToAlphaEffect1: TMaskToAlphaEffect;
    procedure DateEdit1Change(Sender: TObject);
    procedure ColorComboBox1Change(Sender: TObject);
    procedure FormGesture(Sender: TObject; const EventInfo: TGestureEventInfo;
      var Handled: Boolean);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form81: TForm81;

implementation
var
  MyAni : TFloatAnimation;
{$R *.fmx}

procedure TForm81.Button1Click(Sender: TObject);
begin
    Grid1.AnimateFloat('Height', 20, 1);
    StringGrid1.AnimateFloat('Height', 20, 1);

    Grid1.AnimateFloatdelay('position.y', stringGrid1.Position.y ,1,1);
    stringGrid1.AnimateFloatdelay('position.y', Grid1.Position.y ,1,1);

    Grid1.AnimateFloatDelay('height', 200 ,1,2);
    stringGrid1.AnimateFloatDelay('height', 200 ,1,2);
end;

procedure TForm81.Button2Click(Sender: TObject);
begin
  rectangle2.AnimateFloat('RotationAngle', 360, 3);
end;

procedure TForm81.Button3Click(Sender: TObject);
begin
   MyAni := TFloatAnimation.create(rectangle3);
   Myani.Parent := rectangle3;
   Myani.PropertyName := 'RotationAngle';
   myAni.StopValue := 360;
   Myani.Duration := 3;
   Myani.loop := true;
   myAnI.Start; //STOP;
end;

procedure TForm81.ColorComboBox1Change(Sender: TObject);
begin
   ListBoxItem7.StyledSettings := ListBoxitem7.styledsettings - [TStyledSetting.FontColor];
   ListBoxItem7.TextSettings.FontColor := ColorCombobox1.color;
end;

procedure TForm81.DateEdit1Change(Sender: TObject);
begin
    ListBoxItem4.ItemData.Text := DateToStr(DateEdit1.Date);
end;

procedure TForm81.FormGesture(Sender: TObject;
  const EventInfo: TGestureEventInfo; var Handled: Boolean);
begin
  case EventInfo.GestureID of
    sgiCircle : Showmessage('원');
    sgiSquare : showmessage('네모');
    sgitriangle : showmessage('세모');

  end;
end;

end.
