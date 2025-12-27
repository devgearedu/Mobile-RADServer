unit MainForm;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, System.Rtti,
  FMX.Grid.Style, IPPeerClient, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.Bind.EngExt, Fmx.Bind.DBEngExt, Fmx.Bind.Grid,
  System.Bindings.Outputs, Fmx.Bind.Editors, Data.Bind.Components,
  Data.Bind.Grid, Data.Bind.DBScope, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.ObjectScope, FMX.ScrollBox, FMX.Grid, FMX.Controls.Presentation,
  FMX.StdCtrls, FMX.Memo, FMX.Edit, FMX.Layouts, FMX.ExtCtrls, DataAccessModule,
  FMX.Memo.Types;

type
  TForm1 = class(TForm)
    btnLoadData: TButton;
    Grid1: TGrid;
    Label1: TLabel;
    edtTitle: TEdit;
    Label2: TLabel;
    edtAuthor: TEdit;
    Label3: TLabel;
    edtISBN: TEdit;
    Label4: TLabel;
    edtPrice: TEdit;
    Label5: TLabel;
    edtLink: TEdit;
    Label6: TLabel;
    mmoDescription: TMemo;
    btnNewData: TButton;
    btnSaveData: TButton;
    ImageControl1: TImageControl;
    btnDeleteData: TButton;
    Edit1: TEdit;
    BindSourceDB1: TBindSourceDB;
    BindingsList1: TBindingsList;
    LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource;
    BindSourceDB2: TBindSourceDB;
    LinkControlToField1: TLinkControlToField;
    LinkControlToField2: TLinkControlToField;
    LinkControlToField3: TLinkControlToField;
    LinkControlToField4: TLinkControlToField;
    LinkControlToField5: TLinkControlToField;
    LinkControlToField6: TLinkControlToField;
    procedure btnLoadDataClick(Sender: TObject);
    procedure Grid1SelChanged(Sender: TObject);
    procedure btnNewDataClick(Sender: TObject);
    procedure btnSaveDataClick(Sender: TObject);
    procedure btnDeleteDataClick(Sender: TObject);
  private
    FSelectedSeq: Integer;
    procedure RequestDetail(ASeq: Integer);
    procedure LoadPhoto(ASeq: Integer);
    procedure ClearControls;
    // Shift + Ctrl + C :  선언부의 메소드를 구현부에 추가 단축키
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  System.JSON, REST.Types;

{$R *.fmx}

procedure TForm1.btnLoadDataClick(Sender: TObject);
var
  path:string;
begin
//   path := 'http://' + Edit1.Text + ':8080/books';

   path := 'http://localhost:8080';
   dm.RestClient1.BaseURL := path;
   dm.RestClient1.ProxyPort := 8080;
//   dm.RestClient1.ProxyServer := Edit1.Text;
   dm.reqList.Execute;
end;

procedure TForm1.btnNewDataClick(Sender: TObject);
begin
  FSelectedSeq := -1;
  ClearControls;
end;

procedure TForm1.btnSaveDataClick(Sender: TObject);
var
  Data: TJSONObject;
begin
  if FSelectedSeq = -1 then
  begin
    dm.RESTRequest.Method := TRESTRequestMethod.rmPOST;
    dm.RESTRequest.Resource := '/books/';
  end
  else
  begin
    dm.RESTRequest.Method := TRESTRequestMethod.rmPUT;
    dm.RESTRequest.Resource := '/books/{item}/';
    dm.RESTRequest.Params.ParameterByName('item').Value := FSelectedSeq.ToString;
  end;
  dm.RESTRequest.ClearBody;
  Data := dm.GetBookData;
  dm.RESTRequest.Body.Add(Data);
  dm.RESTRequest.Execute;

  ShowMessage('저장');
end;

procedure TForm1.btnDeleteDataClick(Sender: TObject);
begin
  dm.RESTRequest.Method := TRESTRequestMethod.rmDELETE;
  dm.RESTRequest.Resource := '/books/{item}/';
  dm.RESTRequest.Params.ParameterByName('item').Value := FSelectedSeq.ToString;
  dm.RESTRequest.Execute;

  ShowMessage('삭제');
end;

procedure TForm1.Grid1SelChanged(Sender: TObject);
var
  Seq: Integer;
begin
  if dm.memBookList.RecordCount = 0 then
    Exit;

  Seq := dm.memBookList.FieldByName('BOOK_SEQ').AsInteger;
  RequestDetail(Seq);
end;

procedure TForm1.ClearControls;
begin
  dm.memBookDetail.EmptyDataSet;
  ImageControl1.Bitmap.Assign(nil);
end;

procedure TForm1.RequestDetail(ASeq: Integer);
begin
  FSelectedSeq := ASeq;

  ClearControls;

  dm.reqDetail.Params.ParameterByName('item').Value := ASeq.ToString;
  BindSourceDB2.DataSource.Enabled := False;
  dm.reqDetail.ExecuteAsync(procedure
  begin
    BindSourceDB2.DataSource.Enabled := True;
  end);

  LoadPhoto(ASeq);
end;

procedure TForm1.LoadPhoto(ASeq: Integer);
var
  Stream: TMemoryStream;
begin
  dm.RESTRequest.Method := TRESTRequestMethod.rmGET;
  dm.RESTRequest.Resource := '/books/{item}/photo/';
  dm.RESTRequest.Params.ParameterByName('item').Value := ASeq.ToString;
Exit;
  dm.RESTRequest.ExecuteAsync(procedure
    begin
      if dm.RESTResponse.StatusCode = 404 then
        Exit;
      Stream := TMemoryStream.Create;
      try
        Stream.WriteData(
            dm.RESTResponse.RawBytes,
            dm.RESTResponse.ContentLength);
        ImageControl1.Bitmap.LoadFromStream(Stream);
      finally
        Stream.Free;
      end;
    end);

end;

end.
