unit UbatchMove;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ComCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, FireDAC.Comp.BatchMove.Text, FireDAC.Comp.BatchMove,
  FireDAC.Comp.BatchMove.DataSet, Vcl.Grids, Vcl.DBGrids, Data.Bind.EngExt,
  Vcl.Bind.DBEngExt, Vcl.Bind.Grid, System.Rtti, System.Bindings.Outputs,
  Vcl.Bind.Editors, Data.Bind.Components, Data.Bind.Grid, Data.Bind.DBScope,
  Datasnap.DBClient, FireDAC.Comp.BatchMove.JSON, FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait, FireDAC.Comp.UI, FireDAC.Stan.StorageJSON;

type
  TBatchForm = class(TForm)
    FDBatchMove1: TFDBatchMove;
    FDBatchMoveDataSetReader1: TFDBatchMoveDataSetReader;
    FDBatchMoveTextWriter1: TFDBatchMoveTextWriter;
    FDMemTable1: TFDMemTable;
    BindingsList1: TBindingsList;
    ClientDataSet1: TClientDataSet;
    BindSourceDB1: TBindSourceDB;
    BindSourceDB2: TBindSourceDB;
    FDBatchMoveJSONWriter1: TFDBatchMoveJSONWriter;
    FDBatchMove4: TFDBatchMove;
    FDBatchMoveTextReader2: TFDBatchMoveTextReader;
    FDBatchMoveDataSetReader3: TFDBatchMoveDataSetReader;
    BindSourceDB3: TBindSourceDB;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Button2: TButton;
    RichEdit1: TRichEdit;
    TabSheet2: TTabSheet;
    Button4: TButton;
    Button5: TButton;
    Memo3: TMemo;
    TabSheet4: TTabSheet;
    Button7: TButton;
    Button8: TButton;
    Memo2: TMemo;
    Memo1: TMemo;
    FDBatchMoveDataSetWriter1: TFDBatchMoveDataSetWriter;
    FDBatchMoveTextReader1: TFDBatchMoveTextReader;
    FDBatchMove2: TFDBatchMove;
    StringGrid1: TStringGrid;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    StringGrid2: TStringGrid;
    BindSourceDB4: TBindSourceDB;
    LinkGridToDataSourceBindSourceDB4: TLinkGridToDataSource;
    StringGrid3: TStringGrid;
    ClientDataSet2: TClientDataSet;
    BindSourceDB5: TBindSourceDB;
    LinkGridToDataSourceBindSourceDB5: TLinkGridToDataSource;
    FDStanStorageJSONLink1: TFDStanStorageJSONLink;
    TabSheet3: TTabSheet;
    Button1: TButton;
    RichEdit2: TRichEdit;
    FDBatchMove3: TFDBatchMove;
    FDBatchMoveTextReader3: TFDBatchMoveTextReader;
    FDBatchMoveJSONWriter2: TFDBatchMoveJSONWriter;
    Button3: TButton;
    Memo4: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BatchForm: TBatchForm;

implementation

{$R *.dfm}

uses System.JSON,System.IOUtils;

procedure TBatchForm.Button1Click(Sender: TObject);
begin
  RichEdit2.Lines.Clear;
  RichEdit2.lines.LoadFromFile('Mysample.txt');
end;

procedure TBatchForm.Button2Click(Sender: TObject);
begin
  if FileExists('Mysample.txt') then
     DeleteFile('Mysample.txt');

  FDBatchMove1.Execute;

  RichEdit1.Lines.Clear;
  RichEdit1.Lines.LoadFromFile('Mysample.txt');
end;

procedure TBatchForm.Button3Click(Sender: TObject);
begin
 if FileExists('sample1.json') then
    DeleteFile('sample1.json');

  FDBatchMove3.Execute;
  Memo4.Lines.LoadFromFile('sample1.json');
end;

procedure TBatchForm.Button4Click(Sender: TObject);
begin
  Memo3.Lines.Clear;
  Memo3.lines.LoadFromFile('Mysample.txt');
end;

procedure TBatchForm.Button5Click(Sender: TObject);
begin
  FDMemTable1.Close;
  FDMemTable1.FieldDefs.Add('CODE',ftinteger,0,true);
  FDMemTable1.FieldDefs.Add('NAME',ftString,5,false);
  FDMemTable1.FieldDefs.Add('LONG_NAME',ftString,20,false);
  FDMemTable1.CreateDataSet;
  FDMemTable1.Open;

  FDBatchMove2.Execute;
end;


procedure TBatchForm.Button7Click(Sender: TObject);
begin
 if FileExists('sample.json') then
    DeleteFile('sample.json');

  FDBatchMove4.Execute;
  Memo1.Lines.LoadFromFile('sample.json');
 end;

procedure TBatchForm.Button8Click(Sender: TObject);
var
  FileName: TFileName;
  JSONValue, jv: TJSONValue;
begin
 // FileName := TPath.Combine(TPath.GetHomePath,'sample.json');
  FileName := 'sample.json';
  Memo2.Clear;
  JSONValue := TJSONObject.ParseJSONValue(TFile.ReadAllText(FileName));
  try
    if JSONValue is TJSONArray then
    begin
      for jv in TJSONArray(JSONValue) do
      begin
        Memo2.Lines.add('"' + jv.GetValue<string>('Name')+ '"' + ','
        + '"' + jv.GetValue<string>('Capital') + '"'+ ',' +
        '"' + jv.GetValue<string>('Continent') + '"'+ ',' +
        '"' + IntToStr(jv.GetValue<integer>('Area')) + '"'+ ',' +
        '"' + IntTostr(jv.GetValue<integer>('Population'))+ '"');
      end;
    end;
  finally
    JSONValue.Free;
  end;
end;

procedure TBatchForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  action := caFree;
end;


end.
