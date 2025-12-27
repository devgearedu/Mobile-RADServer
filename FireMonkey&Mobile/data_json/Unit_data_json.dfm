object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 433
  ClientWidth = 953
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 953
    Height = 433
    ActivePage = TabSheet4
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'josnwrite '
      object StringGrid1: TStringGrid
        Tag = 5
        Left = 16
        Top = 3
        Width = 425
        Height = 374
        FixedCols = 0
        RowCount = 19
        TabOrder = 0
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
      object Button1: TButton
        Left = 460
        Top = 3
        Width = 353
        Height = 62
        Caption = 'Button1'
        TabOrder = 1
        OnClick = Button1Click
      end
      object Memo1: TMemo
        Left = 460
        Top = 88
        Width = 353
        Height = 291
        Lines.Strings = (
          'Memo1')
        TabOrder = 2
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'JSONTextwriter'
      ImageIndex = 1
      object Button2: TButton
        Left = 16
        Top = 16
        Width = 289
        Height = 49
        Caption = 'write'
        TabOrder = 0
        OnClick = Button2Click
      end
      object Memo2: TMemo
        Left = 16
        Top = 88
        Width = 321
        Height = 281
        Lines.Strings = (
          '')
        TabOrder = 1
      end
      object read: TButton
        Left = 480
        Top = 20
        Width = 329
        Height = 41
        Caption = 'read'
        TabOrder = 2
        OnClick = readClick
      end
      object Memo5: TMemo
        Left = 480
        Top = 88
        Width = 321
        Height = 281
        Lines.Strings = (
          '')
        TabOrder = 3
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'tjsonObject'
      ImageIndex = 2
      object Button3: TButton
        Left = 32
        Top = 24
        Width = 225
        Height = 49
        Caption = 'Button3'
        TabOrder = 0
        OnClick = Button3Click
      end
      object Memo3: TMemo
        Left = 24
        Top = 79
        Width = 377
        Height = 329
        Lines.Strings = (
          'Memo3')
        TabOrder = 1
      end
      object Button5: TButton
        Left = 512
        Top = 24
        Width = 257
        Height = 49
        Caption = 'Button5'
        TabOrder = 2
        OnClick = Button5Click
      end
      object Memo6: TMemo
        Left = 440
        Top = 88
        Width = 385
        Height = 289
        Lines.Strings = (
          'Memo6')
        TabOrder = 3
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'TJSONBuilder'
      ImageIndex = 3
      object Button4: TButton
        Left = 40
        Top = 24
        Width = 209
        Height = 41
        Caption = 'Button4'
        TabOrder = 0
        OnClick = Button4Click
      end
      object Memo4: TMemo
        Left = 288
        Top = 32
        Width = 633
        Height = 353
        Lines.Strings = (
          '')
        TabOrder = 1
      end
    end
  end
  object ClientDataSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 323
    Top = 65531
  end
  object BindSourceDB1: TBindSourceDB
    DataSet = ClientDataSet1
    ScopeMappings = <>
    Left = 560
  end
  object BindingsList1: TBindingsList
    Methods = <>
    OutputConverters = <>
    Left = 475
    Top = 65532
    object LinkGridToDataSourceBindSourceDB1: TLinkGridToDataSource
      Category = 'Quick Bindings'
      DataSource = BindSourceDB1
      GridControl = StringGrid1
      Columns = <>
    end
  end
end
