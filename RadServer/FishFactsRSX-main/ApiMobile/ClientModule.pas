unit ClientModule;

interface

uses
  System.SysUtils, System.Classes, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.StorageBin, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope;

type
  TDM = class(TDataModule)
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    FDMemTable1: TFDMemTable;
    RESTRequest2: TRESTRequest;
    RESTResponse2: TRESTResponse;
    RESTRequestDataSetAdapter1: TRESTRequestDataSetAdapter;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    procedure CreateData;
    procedure UpdateData;

  public
    { Public declarations }
    procedure SaveData;
    procedure DeleteData;
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}
//POST 메소드로 Body에 JSON 데이터를 담아 요청 전송
//(Body에 JSON 데이터를 담는 과정은 TRESTRequestDataSetAdapter에서 처리됨)
procedure TDM.CreateData;
var
  Item: string;
begin
  Item := FDMemTable1.FieldByName('species_no').AsString;

  RESTRequest2.Method := rmPOST;
  RESTRequest2.Resource := 'biolifes/';
  RESTRequest2.Params.Clear;
  RESTRequest2.Params.AddItem('species_no', Item);

  RESTRequestDataSetAdapter1.Request := RESTRequest2; // JSON 데이터 자동 생성

  RESTRequest2.Execute;
end;

procedure TDM.DataModuleCreate(Sender: TObject);
begin
//    dm.RestClient1.BaseURL := 'http://' + Host_Edit.text + ':8080/fishfacts';

//    dm.RESTRequest1.Execute;
end;

//Delete 메소드로 요청 전송(Body 데이터 불필요)
procedure TDM.DeleteData;
var
  Item: string;
begin
  Item := FDMemTable1.FieldByName('species_no').AsString;

  RESTRequest2.Method := rmDelete;
  RESTRequest2.Resource := 'biolifes/{item}';
  RESTRequest2.Params.ParameterByName('item').Value := Item;

  RESTRequestDataSetAdapter1.Request := nil;

  RESTRequest2.Execute;

  FDMemTable1.Delete;
end;

procedure TDM.SaveData;
begin
  if FDMemTable1.State = dsInsert then
    CreateData
  else if FDMemTable1.State = dsEdit then
    UpdateData
  else
    Exit;

  FDMemTable1.Post;
end;

//PUT 메소드로 Body에 JSON 데이터를 담아 요청 전송
procedure TDM.UpdateData;
var
  Item: string;
begin
  Item := FDMemTable1.FieldByName('species_no').AsString;

  RESTRequest2.Method := rmPUT;
  RESTRequest2.Resource := 'biolifes/{item}';
  RESTRequest2.Params.ParameterByName('item').Value := Item;

  RESTRequestDataSetAdapter1.Request := RESTRequest2;

  RESTRequest2.Execute;

end;

end.
