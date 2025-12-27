unit howto_jsonwrite_read;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Memo1: TMemo;
    Memo2: TMemo;
    Memo3: TMemo;
    TabSheet2: TTabSheet;
    Button4: TButton;
    Memo4: TMemo;
    Button5: TButton;
    Memo5: TMemo;
    Button6: TButton;
    Memo6: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
uses
   system.JSON,
   System.JSON.Writers,
   System.JSON.Builders,
   System.JSON.Readers,
   System.JSON.Types;
{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
    JSONColor  : TJSONObject;
    JSONObject : TJSONObject;
    JSONArray  : TJSONArray;
begin
   try
     JSONColor := TJSONObject.Create;
     JSONColor.AddPair('name', 'red');
     JSONColor.AddPair('hex', '#f00');
     JSONArray := TJSONArray.Create;
     JSONArray.Add(JSONColor);
     JSONObject := TJSONObject.Create;
     JSONObject.AddPair('colors', JSONArray);
     Memo1.Text := JSONObject.ToString;
   finally
     JSONObject.Free;
    end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  writer: TJsonWriter;
  StringWriter: TStringWriter;
begin
  try
    StringWriter := TStringWriter.Create;
    Writer := TJsonTextWriter.Create( StringWriter );

    Writer.WriteStartObject;
    Writer.WritePropertyName('colors');
    Writer.WriteStartArray;
    Writer.WriteStartObject;
    Writer.WritePropertyName('name');
    Writer.WriteValue('red');
    Writer.WritePropertyName('hex');
    Writer.WriteValue('#f00');
    Writer.WriteEndObject;
    Writer.WriteEndArray;
    Writer.WriteEndObject;
    memo2.Text := Stringwriter.ToString;
  finally
     StringWriter.Free;
     Writer.Free;
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  Builder : TJSONObjectBuilder;
  writer: TJsontextWriter;
  StringWriter: TStringWriter;
  StringBuilder: TStringBuilder;
begin
  try
  StringBuilder := TStringBuilder.Create;
  StringWriter := TStringWriter.Create(StringBuilder);
  Writer := TJsonTextWriter.Create(StringWriter);
  Writer.Formatting := TJsonFormatting.Indented;
  Builder := TJSONObjectBuilder.Create(Writer);
  Builder
    .BeginObject
      .BeginArray('colors')
        .BeginObject
          .Add('name', 'red')
          .Add('hex', '#f00')
        .EndObject
    .EndArray
  .EndObject;
  memo3.Text := Stringbuilder.tostring;
  finally
    Builder.Free;
    writer.Free;
    StringWriter.Free;
    StringBuilder.Free;
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  JSONValue : TJSONvalue;
begin
  JSONValue := TJSONObject.ParseJSONValue('{"colors":[{"name":"red", "hex":"#f00"}]}');
  try
    Memo4.Lines.Add('READER:');
    if JSONValue is TJSONArray then
  //...
    else if JSONVAlue is TJSONObject then
     Memo4.Lines.Add('colors');
     Memo4.Lines.Add('name: '+ JSONValue.GetValue<string>('colors[0].name'));
     Memo4.Lines.Add('hex: '+ JSONValue.GetValue<string>('colors[0].hex'));
  finally
     JSONVAlue.Free;
  end;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  LStringReader : TStringReader;
  LJsonTextReader : TJsonTextReader;
begin
 LStringReader := TStringReader.Create('{"colors":[{"name":"red", "hex":"#f00"}]}');
 LJsonTextReader:= TJsonTextReader.Create(LStringReader);
try
  while LJsonTextReader.read do
    case LJsonTextReader.TokenType of
      TJsonToken.PropertyName:
      Memo5.Lines.Add(LJsonTextReader.Value.AsString);
	  TJsonToken.String:
      Memo5.Lines[Memo5.Lines.Count-1] := Memo5.Lines[Memo5.Lines.Count-1] + ': ' +LJsonTextReader.Value.AsString;
    end;
finally
    LStringReader.free;
    LJsonTextReader.Free;
end;
end;

procedure TForm1.Button6Click(Sender: TObject);
var
  LStringReader : TStringReader;
  LJsonTextReader : TJsonTextReader;
  LIterator : TJSONIterator;
begin
  LStringReader := TStringReader.Create('{"colors":[{"name":"red", "hex":"#f00"}]}');
  LJsonTextReader := TJsonTextReader.Create(LStringReader);
  LIterator := TJSONIterator.Create(LJsonTextReader);
 try
    LIterator.Next;
    Memo6.Lines.Add(LIterator.Key);
    LIterator.Recurse;
    LIterator.Next;
    LIterator.Recurse;
    LIterator.Next;
    Memo6.Lines.Add(LIterator.Key +': '+ LIterator.AsString);
    LIterator.Next;
    Memo6.Lines.Add(LIterator.Key +': '+ LIterator.AsString);
 finally
    LStringReader.Free;
    LJsonTextReader.Free;
    LIterator.Free;
  end;
end;

end.
