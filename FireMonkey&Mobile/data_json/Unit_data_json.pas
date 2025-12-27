unit Unit_data_json;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.Bind.EngExt, Vcl.Bind.DBEngExt,
  Vcl.Bind.Grid, System.Rtti, System.Bindings.Outputs, Vcl.Bind.Editors,
  Data.Bind.Components, Data.Bind.Grid, Data.Bind.DBScope, Vcl.Grids, Data.DB,
  Datasnap.DBClient, Vcl.ComCtrls, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    ClientDataSet1: TClientDataSet;
    StringGrid1: TStringGrid;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    Button1: TButton;
    Memo1: TMemo;
    Button2: TButton;
    Memo2: TMemo;
    TabSheet3: TTabSheet;
    Button3: TButton;
    Memo3: TMemo;
    TabSheet4: TTabSheet;
    Button4: TButton;
    Memo4: TMemo;
    read: TButton;
    Memo5: TMemo;
    Button5: TButton;
    Memo6: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure readClick(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses   System.JSON.Writers,
       System.JSON.Types,
       System.json,
       System.JSON.Builders,
       System.JSON.Readers,
       System.IOUtils;
var
 Writer: TJsonObjectWriter;
 StringWriter: TStringWriter;
{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
StringWriter := TStringWriter.Create;
Writer := TJsonObjectWriter.Create;

    try
      Writer.WriteStartObject; // start resource
      Writer.WritePropertyName('Countries');
      Writer.WriteStartObject; // start item
      Writer.WritePropertyName('total');
      Writer.WriteValue(ClientDataset1.RecordCount);

      Writer.WritePropertyName('Country');
      Writer.WriteStartArray;
      ClientDataset1.First;

      while not ClientDataset1.Eof do
      begin
        Writer.WriteStartObject;
        Writer.WritePropertyName('Name');
        Writer.WriteValue(ClientDataset1.FieldByName('Name').AsString);
        Writer.WritePropertyName('Capital');
        Writer.WriteValue(ClientDataset1.FieldByName('Capital').AsString);
        Writer.WritePropertyName('Continent');
        Writer.WriteValue(ClientDataset1.FieldByName('Continent').AsString);
        Writer.WritePropertyName('Area');
        Writer.WriteValue(ClientDataset1.FieldByName('Area').AsInteger);
        Writer.WritePropertyName('Population');
        Writer.WriteValue(ClientDataset1.FieldByName('Population').AsInteger);
        Writer.WriteEndObject;

        ClientDataset1.Next;
      end;

      Writer.WriteEndArray;
      Writer.WriteEndObject;  // end item
      Writer.WriteEndObject;  // end resource
      memo1.Text := tjsonvalue(writer.json).ToString;
    except
      stringwriter.Free;
      Writer.Free;
      raise;
    end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  Writer: TJsonTextWriter;
  StringWriter: TStringWriter;
begin
  StringWriter := TStringWriter.Create;
  Writer := TJsonTextWriter.Create( StringWriter );
  try
    // json object 생성
       Writer.WriteStartObject;               //{
       Writer.WritePropertyName('Employees'); //"Employees":

        Writer.WriteStartArray;
        Writer.WriteStartObject;
        Writer.WritePropertyName('id');
        Writer.WriteValue( 11111 );
        Writer.WritePropertyName('이름');
        Writer.WriteValue( '홍길동' );
        Writer.WritePropertyName('직급');
        Writer.WriteValue( '대리' );
        Writer.WriteEndObject;

        Writer.WriteStartObject;
        Writer.WritePropertyName('id');
        Writer.WriteValue( 22222 );
        Writer.WritePropertyName('이름');
        Writer.WriteValue( '이순신' );
        Writer.WritePropertyName('직급');
        Writer.WriteValue( '과장' );
        Writer.WriteEndObject;

        Writer.WriteStartObject;
        Writer.WritePropertyName('id');
        Writer.WriteValue( 33333 );
        Writer.WritePropertyName('이름');
        Writer.WriteValue( '아무개' );
        Writer.WritePropertyName('직급');
        Writer.WriteValue( '과장' );
        Writer.WriteEndObject;
        Writer.WriteEndArray;

        Writer.WriteEndObject;

    // 만들어진 json string을 메모장에 표시 한다.
        Memo2.Text := StringWriter.ToString;
  finally
      FreeAndNil( Writer );
      FreeAndNil( StringWriter );
  end;


end;

procedure TForm1.Button3Click(Sender: TObject);
var
 jRecord,jRecord2: TJSONObject;
 jsonArray :TJSONArray;
 I: Integer;
begin

  jsonarray := TJSonArray.Create;

  while not ClientDataset1.EOF do
  begin
     jRecord := TJSONObject.Create;
     for I := 0 to ClientDataset1.FieldCount - 1 do
     begin
       jRecord.AddPair( ClientDataset1.Fields[I].FieldName,TJSONString.Create (ClientDataset1.Fields[I].AsString));
       jsonarray.AddElement(jRecord);
       ClientDataset1.Next;
     end;
     memo3.Text := jsonarray.ToString;
  end;
 
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  Builder: TJSONObjectBuilder;
  Writer: TJsonTextWriter;
  StringWriter: TStringWriter;
  StringBuilder: TStringBuilder;

begin
  StringBuilder := TStringBuilder.Create;
  StringWriter := TStringWriter.Create(StringBuilder);
  Writer := TJsonTextWriter.Create(StringWriter);
  Writer.Formatting := TJsonFormatting.Indented;
  Builder := TJSONObjectBuilder.Create(Writer);

  Builder
    .BeginObject
      .BeginArray('Transaction')
        .BeginObject.Add('id', 662713)
          .Add('firstName', 'John')
          .Add('lastName', 'Doe')
          .Add('price', 2.1)
          .AddNull('parent_id')
          .Add('validated', true)
        .EndObject
        .BeginObject
          .Add('id', 662714)
          .Add('firstName', 'Anna')
          .Add('lastName', 'Smith')
          .Add('price', 4.5)
          .AddNull('parent_id')
          .Add('validated', false)
        .EndObject
        .BeginObject
          .Add('id', 662715)
          .Add('firstName', 'Peter')
          .Add('lastName', 'Jones')
          .Add('price', 3.6)
          .AddNull('parent_id')
          .Add('validated', true)
        .EndObject
      .EndArray
    .EndObject;

  memo4.Text := StringBuilder.ToString;
  stringBuilder.Free;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  FileName: TFileName;
  JSONValue, jv: TJSONValue;
 begin
  //...
  stringGrid1.ColCount := 5;
  StringGrid1.rowcount := 10;
  FileName := 'sample.json';
  memo6.Clear;
  JSONValue := TJSONObject.ParseJSONValue(TFile.ReadAllText(FileName));
  try
    if JSONValue is TJSONArray then
    begin
      for jv in TJSONArray(JSONValue) do
      // Get the fir or last names
      Memo6.Lines.add('"' + jv.GetValue<string>('Name')+ '"' + ','
        + '"' + jv.GetValue<string>('Capital') + '"'+ ',' +
        '"' + jv.GetValue<string>('Continent') + '"'+ ',' +
        '"' + IntToStr(jv.GetValue<integer>('Area')) + '"'+ ',' +
        '"' + IntTostr(jv.GetValue<integer>('Population'))+ '"');
    end;
      // Get the whole string {"FirstName": "Oleg", "Surname": "Buckley"}
  finally
    JSONValue.Free;
  end;
end;

procedure TForm1.readClick(Sender: TObject);
var
    Sr: TStringReader;
    Reader: TJsonTextReader;
    PropName:string;
begin
try
  Sr := TStringReader.Create(memo2.text);
  Reader := TJsonTextReader.Create(Sr);
  memo5.Clear;
  while Reader.read do
  begin
    case Reader.TokenType of
       TJsonToken.startobject:
       Memo5.Lines.Add('(StartObject) ' + '- Token Path : ' + Reader.Path);
       TJsonToken.StartArray:
       Memo5.Lines.Add('(StartArray) ' + '- Token Path : ' + Reader.Path );
       TJsonToken.PropertyName:
       Memo1.Lines.Add('PropertyName : ' + Reader.Value.ToString + '- Token Path : ' + Reader.Path );
       TJsonToken.integer:
       Memo1.Lines.Add('integer Value : ' + Reader.Value.ToString + '- Token Path : ' + Reader.Path);
       TJsonToken.string:
       Memo1.Lines.Add('String Value : ' + Reader.Value.ToString + '- Token Path : ' + Reader.Path);
       TJsonToken.EndArray:
       Memo5.Lines.Add('(EndArray) ' + '- Token Path : ' + Reader.Path);
       TJsonToken.EndObject:
       Memo5.Lines.Add('(EndObject) ' + '- Token Path : ' + Reader.Path);
      //since date is format yyyy-mm-dd need to use TFormatSettings
    //formatSetting := TFormatSettings.Create;
    //formatSetting.DateSeparator := '-';
    end;
    end;
finally
    FreeAndNil(sr);
    FreeAndnIL(reader);
end;
end;
end.
