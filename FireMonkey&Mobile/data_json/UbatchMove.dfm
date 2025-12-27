object BatchForm: TBatchForm
  Left = 0
  Top = 0
  Caption = #48176#52824#52376#47532
  ClientHeight = 465
  ClientWidth = 868
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnClose = FormClose
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 868
    Height = 465
    ActivePage = TabSheet4
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 862
    ExplicitHeight = 456
    object TabSheet1: TTabSheet
      Caption = #53580#51060#53552#49483#51012#53581#49828#53944#47196
      DesignSize = (
        860
        437)
      object Button2: TButton
        Left = 408
        Top = 16
        Width = 410
        Height = 25
        Caption = #49892#54665'('#45936#51060#53552'-->'#53581#49828#53944')'
        TabOrder = 0
        OnClick = Button2Click
      end
      object RichEdit1: TRichEdit
        Left = 392
        Top = 47
        Width = 481
        Height = 379
        Anchors = [akLeft, akTop, akRight, akBottom]
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Lines.Strings = (
          '')
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
      end
      object StringGrid1: TStringGrid
        Tag = 3
        Left = 16
        Top = 16
        Width = 361
        Height = 418
        ColCount = 3
        FixedCols = 0
        RowCount = 8
        TabOrder = 2
        ColWidths = (
          64
          56
          124)
        ColAligments = (
          1
          0
          0)
      end
    end
    object TabSheet2: TTabSheet
      Caption = #53581#49828#53944#47484#45936#51060#53552#49483#51004#47196
      ImageIndex = 1
      object Button4: TButton
        Left = 3
        Top = 8
        Width = 430
        Height = 34
        Caption = #53581#49828#53944#47196#46300
        TabOrder = 0
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 448
        Top = 8
        Width = 409
        Height = 34
        Caption = 'TEXT-->DATASET'
        TabOrder = 1
        OnClick = Button5Click
      end
      object Memo3: TMemo
        Left = 8
        Top = 48
        Width = 425
        Height = 377
        ScrollBars = ssBoth
        TabOrder = 2
      end
      object StringGrid2: TStringGrid
        Left = 448
        Top = 48
        Width = 409
        Height = 369
        ColCount = 1
        FixedCols = 0
        RowCount = 2
        TabOrder = 3
      end
    end
    object TabSheet4: TTabSheet
      Caption = #45936#51060#53552#49483#51012'JSON'#51004#47196
      ImageIndex = 3
      DesignSize = (
        860
        437)
      object Button7: TButton
        Left = 0
        Top = 8
        Width = 473
        Height = 41
        Anchors = [akLeft, akTop, akRight]
        Caption = 'DataSet ---> Json'
        TabOrder = 0
        OnClick = Button7Click
      end
      object Button8: TButton
        Left = 479
        Top = 8
        Width = 362
        Height = 41
        Caption = 'Json '#54028#49905
        TabOrder = 1
        OnClick = Button8Click
      end
      object Memo2: TMemo
        Left = 448
        Top = 55
        Width = 409
        Height = 383
        Anchors = [akLeft, akTop, akRight, akBottom]
        ScrollBars = ssBoth
        TabOrder = 2
      end
      object Memo1: TMemo
        Left = 231
        Top = 55
        Width = 211
        Height = 379
        Anchors = [akLeft, akTop, akBottom]
        Lines.Strings = (
          '')
        TabOrder = 3
      end
      object StringGrid3: TStringGrid
        Tag = 5
        Left = 3
        Top = 64
        Width = 222
        Height = 361
        FixedCols = 0
        RowCount = 19
        TabOrder = 4
        ColWidths = (
          148
          148
          148
          64
          64)
        ColAligments = (
          0
          0
          0
          1
          1)
      end
    end
    object TabSheet3: TTabSheet
      Caption = #53581#49828#53944#47484'json'#51004#47196
      ImageIndex = 3
      object Button1: TButton
        Left = 24
        Top = 16
        Width = 297
        Height = 33
        Caption = #53581#49828#53944#47196#46300' '
        TabOrder = 0
        OnClick = Button1Click
      end
      object RichEdit2: TRichEdit
        Left = 24
        Top = 80
        Width = 321
        Height = 345
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Lines.Strings = (
          'RichEdit2')
        ParentFont = False
        TabOrder = 1
      end
      object Button3: TButton
        Left = 408
        Top = 20
        Width = 393
        Height = 29
        Caption = 'Button3'
        TabOrder = 2
        OnClick = Button3Click
      end
      object Memo4: TMemo
        Left = 408
        Top = 88
        Width = 425
        Height = 217
        Lines.Strings = (
          'Memo4')
        TabOrder = 3
      end
    end
  end
  object FDBatchMove1: TFDBatchMove
    Reader = FDBatchMoveDataSetReader1
    Writer = FDBatchMoveTextWriter1
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 36
    Top = 32
  end
  object FDBatchMoveDataSetReader1: TFDBatchMoveDataSetReader
    DataSet = ClientDataSet1
    Left = 196
    Top = 32
  end
  object FDBatchMoveTextWriter1: TFDBatchMoveTextWriter
    FileName = 'Mysample.txt'
    DataDef.Fields = <>
    Left = 316
    Top = 32
  end
  object FDMemTable1: TFDMemTable
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'I_CODE'
        Fields = 'CODE'
        Options = [ixPrimary, ixUnique]
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 380
    Top = 120
  end
  object BindingsList1: TBindingsList
    Methods = <>
    OutputConverters = <>
    Left = 748
    Top = 341
    object LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource
      Category = 'Quick Bindings'
      DataSource = BindSourceDB1
      GridControl = StringGrid1
      Columns = <>
    end
    object LinkGridToDataSourceBindSourceDB4: TLinkGridToDataSource
      Category = 'Quick Bindings'
      DataSource = BindSourceDB4
      GridControl = StringGrid2
      Columns = <>
    end
    object LinkGridToDataSourceBindSourceDB5: TLinkGridToDataSource
      Category = 'Quick Bindings'
      DataSource = BindSourceDB5
      GridControl = StringGrid3
      Columns = <>
    end
  end
  object ClientDataSet1: TClientDataSet
    PersistDataPacket.Data = {
      250100009619E0BD010000001800000003000700000003000000710008494E44
      5F434F4445020001001000000008494E445F4E414D4501004900100001000557
      49445448020002000500094C4F4E475F4E414D45010049001000010005574944
      54480200020014000100044C4349440200010009040000FB0D05536F66745711
      436F6D707574657220536F66747761726500007E0E044175746F0C4175746F20
      2620547275636B0000880E044165726F114165726F73706163652F446566656E
      73650000581B05486F74656C0C486F74656C2F47616D696E670000401F034D65
      64104D65646963616C2053657276696365730000F50D04436F6D7011436F6D70
      757465722048617264776172650000CA120454656C651254656C65636F6D6D75
      6E69636174696F6E73}
    Active = True
    Aggregates = <>
    Params = <>
    Left = 132
    Top = 32
  end
  object BindSourceDB1: TBindSourceDB
    DataSet = ClientDataSet1
    ScopeMappings = <>
    Left = 752
    Top = 264
  end
  object BindSourceDB2: TBindSourceDB
    ScopeMappings = <>
    Left = 656
    Top = 336
  end
  object FDBatchMoveJSONWriter1: TFDBatchMoveJSONWriter
    FileName = 'sample.json'
    DataDef.Fields = <>
    Left = 436
    Top = 360
  end
  object FDBatchMove4: TFDBatchMove
    Reader = FDBatchMoveDataSetReader3
    Writer = FDBatchMoveJSONWriter1
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 36
    Top = 264
  end
  object FDBatchMoveTextReader2: TFDBatchMoveTextReader
    DataDef.Fields = <>
    Left = 408
    Top = 264
  end
  object FDBatchMoveDataSetReader3: TFDBatchMoveDataSetReader
    DataSet = ClientDataSet2
    Left = 216
    Top = 304
  end
  object BindSourceDB3: TBindSourceDB
    ScopeMappings = <>
    Left = 760
    Top = 96
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 652
    Top = 248
  end
  object FDBatchMoveDataSetWriter1: TFDBatchMoveDataSetWriter
    DataSet = FDMemTable1
    Left = 276
    Top = 120
  end
  object FDBatchMoveTextReader1: TFDBatchMoveTextReader
    FileName = 'Mysample.txt'
    DataDef.Fields = <>
    Left = 140
    Top = 120
  end
  object FDBatchMove2: TFDBatchMove
    Reader = FDBatchMoveTextReader1
    Writer = FDBatchMoveDataSetWriter1
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 28
    Top = 120
  end
  object BindSourceDB4: TBindSourceDB
    DataSet = FDMemTable1
    ScopeMappings = <>
    Left = 752
    Top = 176
  end
  object ClientDataSet2: TClientDataSet
    PersistDataPacket.Data = {
      5F0400009619E0BD010000001800000005001200000003000000CA00044E616D
      650100490010000100055749445448020002001800074361706974616C010049
      001000010005574944544802000200180009436F6E74696E656E740100490010
      000100055749445448020002001800044172656108000400100000000A506F70
      756C6174696F6E080004001000000003000D44454641554C545F4F5244455204
      00820001000000010000000B5052494D4152595F4B4559040082000100000001
      000000044C43494402000100090800000009417267656E74696E610C4275656E
      6F732041697265730D536F75746820416D6572696361000000806B3145410000
      0030BECD7E4100000007426F6C69766961064C612050617A0D536F7574682041
      6D6572696361000000004FC3304100000000E8D85B41000000064272617A696C
      0842726173696C69610D536F75746820416D657269636100000080DB3B604100
      000000D8EDA1410000000643616E616461064F74746177610D4E6F7274682041
      6D6572696361000000602A07634100000000BA457941000000054368696C6508
      53616E746961676F0D536F75746820416D6572696361000000009E1927410000
      0000502D694100000008436F6C6F6D626961064261676F74610D536F75746820
      416D657269636100000000DB60314100000000A4787F41000000044375626106
      486176616E610D4E6F72746820416D657269636100000000C0F5FB4000000000
      C83764410000000745637561646F7205517569746F0D536F75746820416D6572
      6963610000000038CD1B4100000000C83764410000000B456C2053616C766164
      6F720C53616E2053616C7661646F720D4E6F72746820416D6572696361000000
      004060D44000000000C837544100000006477579616E610A47656F726765746F
      776E0D536F75746820416D657269636100000000C83D0A4100000000006A2841
      000000074A616D61696361084B696E6773746F6E0D4E6F72746820416D657269
      6361000000000050C64000000000D0124341000000064D657869636F0B4D6578
      69636F20436974790D4E6F72746820416D6572696361000000004C043E410000
      0000B71F9541000000094E6963617261677561074D616E616775610D4E6F7274
      6820416D657269636100000000C0F700410000000030C14D4100000008506172
      6167756179084173756E63696F6E0D536F75746820416D657269636100000000
      C0D0184100000000C8C651410000000450657275044C696D610D536F75746820
      416D6572696361000000005F9C3341000000007099744100000018556E697465
      6420537461746573206F6620416D65726963610A57617368696E67746F6E0D4E
      6F72746820416D657269636100000040D7DB614100000000FBB4AD4100000007
      557275677561790A4D6F6E7465766964656F0D536F75746820416D6572696361
      00000000608005410000000048E746410000000956656E657A75656C61074361
      72616361730D536F75746820416D6572696361000000005ED52B410000000092
      C97241}
    Active = True
    Aggregates = <>
    Params = <>
    Left = 324
    Top = 376
  end
  object BindSourceDB5: TBindSourceDB
    DataSet = ClientDataSet2
    ScopeMappings = <>
    Left = 536
    Top = 216
  end
  object FDStanStorageJSONLink1: TFDStanStorageJSONLink
    Left = 488
    Top = 176
  end
  object FDBatchMove3: TFDBatchMove
    Reader = FDBatchMoveTextReader3
    Writer = FDBatchMoveJSONWriter2
    Mappings = <>
    LogFileName = 'Data.log'
    Left = 508
    Top = 40
  end
  object FDBatchMoveTextReader3: TFDBatchMoveTextReader
    FileName = 'mysample.txt'
    DataDef.Fields = <>
    Left = 652
    Top = 40
  end
  object FDBatchMoveJSONWriter2: TFDBatchMoveJSONWriter
    FileName = 'sample1.json'
    DataDef.Fields = <
      item
        FieldName = 'ind_code'
      end
      item
        FieldName = 'ind_name'
        FieldSize = 5
      end
      item
        FieldName = 'long_name'
        FieldSize = 20
      end>
    Left = 772
    Top = 40
  end
end
