unit Umain_effect;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Layouts,
  FMX.ListBox, FMX.Effects, FMX.StdCtrls, FMX.Controls.Presentation,FMX.Filter,
  FMX.Filter.Effects, FMX.Objects, SYSTEM.RTTI, FMX.ANI;

type
  TForm78 = class(TForm)
    ListBox1: TListBox;
    ShadowEffect1: TShadowEffect;
    ImageControl1: TImageControl;
    Button2: TButton;
    Layout1: TLayout;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ListBox1Change(Sender: TObject);
  private
    FEffect: TFilter;
    FilterRec: TFilterRec;
    FRawBitmap: TBitmap;
    procedure LoadFilterSettings(Rec: TFilterRec);
    procedure DoOnChangedEffectParam(Sender: TObject);
    { Private declarations }

  public
    FFilterParams: TFilterRec;
    procedure SetEffect(const AFilterName: string);
    procedure UpdateEffect;
//    procedure UpdatePreview;

    { Public declarations }
  end;

var
  Form78: TForm78;

implementation

{$R *.fmx}

{ TForm78 }


procedure TForm78.Button2Click(Sender: TObject);
begin
   FreeAndNil(FEffect);
   ImageControl1.Bitmap.assign(FRawBitmap);

end;


procedure TForm78.DoOnChangedEffectParam(Sender: TObject);
var
  TrackBarTmp: TTrackBar;
begin
  if not (Sender is TTrackBar) then
    Exit;
  TrackBarTmp := Sender as TTrackBar;
  FEffect.ValuesAsFloat[TrackBarTmp.TagString] := TrackBarTmp.Value;
  UpdateEffect;
end;



procedure TForm78.FormCreate(Sender: TObject);
var
  CategoryList: TStrings;

begin
   FRawBitmap := TBitmap.Create(0, 0);
   FRawBitmap.Assign(ImageControl1.Bitmap);
//   CategoryList := TStringList.Create;
//  try
//    TFilterManager.FillCategory(CategoryList);
//    listbox1.Items.Assign(CategoryList);
//  finally
//    CategoryList.Free;
//  end;

end;

procedure TForm78.ListBox1Change(Sender: TObject);
begin
  SetEffect(ListBox1.Items[ListBox1.ItemIndex]);
end;

procedure TForm78.LoadFilterSettings(Rec: TFilterRec);
var
  TB: TTrackBar;
  Item: TListboxItem;
  RecValue: TFilterValueRec;
  Shape: TSelectionPoint;
begin
 Layout1.DeleteChildren;
 for RecValue in Rec.Values do
  begin
   if RecValue.ValueType <> TFilterValueType.Float then
      Continue;
    TB := TTrackBar.Create(Self);
    TB.Parent := Layout1;
    TB.Orientation := TOrientation.vertical;
    TB.Align := TAlignLayout.Left;
    TB.Min := RecValue.Min.AsExtended;
    TB.Max := RecValue.Max.AsExtended;
    TB.Value := RecValue.Value.AsExtended;
    TB.TagString := RecValue.Name;
    TB.Tracking := False;
    TB.OnChange := DoOnChangedEffectParam;
  {
    for var i:integer   := 0 to High(FFilterParams.Values) do
     with FFilterParams.Values[i] do
     begin
       case ValueType of
         TFilterValueType.Float:
           begin
             Item := TListboxItem.Create(listbox2);
             Item.Parent := ListBOX2;
             Item.Height := 64;
             Item.StyleLookup := 'trackitem';
   //          Item.ApplyStyleLookup;
             Item.Text := Name + ' (' + FloatToStrF(Min.AsExtended, ffFixed, 10, 2) + '-' + FloatToStrF(Max.AsExtended, ffFixed, 10, 2) + ')';
             Item.StylesData['desc'] := desc;
             if Assigned(Item.FindStyleResource('track')) then
             begin
               TTrackBar(Item.FindStyleResource('track')).Min := Min.AsExtended;
               TTrackBar(Item.FindStyleResource('track')).Max := Max.AsExtended;
               TTrackBar(Item.FindStyleResource('track')).Value := Default.AsExtended;
               TTrackBar(Item.FindStyleResource('track')).Tag := i;
               Item.StylesData['track'] := TValue.From<TNotifyEvent>(DoFloatTrackChange);
               if Name = 'Progress' then
               begin
                 FTransitionAni := TFloatAnimation.Create(Self);
                 FTransitionAni.Parent := TTrackBar(Item.FindStyleResource('track'));
                 FTransitionAni.StartValue := 0;
                 FTransitionAni.StopValue := 100;
                 FTransitionAni.PropertyName := 'Value';
                 FTransitionAni.Duration := 2;
                 FTransitionAni.Loop := true;
                 FTransitionAni.AutoReverse := true;
               end;
             end;
             Item.Opacity := 0;
             Item.AnimateFloatDelay('Opacity', 1, 0.5, i / 10);
           end;
         TFilterValueType.Point:
           begin
             Shape := TSelectionPoint.Create(Self);
             Shape.Parent := Imagecontrol1;
             Shape.GripSize := 7;
             Shape.Position.X := Default.AsType<TPointF>.x;
             Shape.Position.Y := Default.AsType<TPointF>.y;
             Shape.OnTrack := DoPointChanged;
             Shape.Tag := i;
           end;
 }
 //     TFilterValueType.Color:
 //       begin
 //         Item := TListboxItem.Create(nil);
 //         Item.Parent := Listbox2;
 //         Item.Height := 64;
 //         Item.StyleLookup := 'coloritem';
 //         Item.ApplyStyleLookup;
 //         Item.Text := Name;
 //         Item.StylesData['desc'] := desc;
 //         Item.StylesData['color'] := Default;
 //         Item.StylesData['color'] := TValue.From<TNotifyEvent>(DoColorChanged);
 //         if Assigned(Item.FindStyleResource('color')) then
  //          TFmxObject(Item.FindStyleResource('color')).Tag := i;
  //        Item.Opacity := 0;
  //        Item.AnimateFloatDelay('Opacity', 1, 0.5, i / 10);
  //      end;
    end;
  end;
//  UpdatePreview;
//  LIsTransition := (listCat.ListItems[listCat.ItemIndex].Text = 'Transition');
//  LIsTransitionEnable := (panelTransition.Visible and Assigned(FTransitionAni));
//  if (panelTransition.Visible <> LIsTransition) or
//    (panelTransition.Visible <> (LIsTransition and LIsTransitionEnable)) then
//  begin
 //   if panelTransition.Visible then
//    begin
//     btnPlay.AnimateFloatWait('Opacity', 0, 0.3);
//      panelTransition.AnimateFloatWait('Height', 0, 0.3);
//      panelTransition.Visible := false;
//    end
 //   else
//    begin
//      panelTransition.Visible := true;
//      panelTransition.Height := 0;
//      panelTransition.AnimateFloat('Height', 36, 0.3);
//      btnPlay.Opacity := 0;
//      btnPlay.AnimateFloatDelay('Opacity', 1, 0.3, 0.3);
//    end;
 // end;
//end;

procedure TForm78.SetEffect(const AFilterName: string);

begin
  FreeAndNil(FEffect);

  FEffect := TFilterManager.FilterByName(AFilterName);
  if Assigned(FEffect) then
  begin
    // Create settings
    FilterRec := FEffect.FilterAttr;
    UpdateEffect;
    LoadFilterSettings(FilterRec);
  end;


end;

procedure TForm78.UpdateEffect;
begin
  if Assigned(FEffect) then
  begin
    FEffect.ValuesAsBitmap['Input'] := FRawBitmap;
    ImageControl1.Bitmap := FEffect.ValuesAsBitmap['Output'];
  end;
end;


end.
