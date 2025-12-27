object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 433
  ClientWidth = 983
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
    Width = 983
    Height = 433
    ActivePage = TabSheet2
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'josn '#45936#51060#53552' '#49373#49457
      object Button1: TButton
        Left = 32
        Top = 32
        Width = 265
        Height = 49
        Caption = 'JSON Objects Framework'
        TabOrder = 0
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 368
        Top = 32
        Width = 249
        Height = 49
        Caption = 'TJSonWriter'
        TabOrder = 1
        OnClick = Button2Click
      end
      object Button3: TButton
        Left = 696
        Top = 32
        Width = 233
        Height = 49
        Caption = 'TJSONObjectBuilder'
        TabOrder = 2
        OnClick = Button3Click
      end
      object Memo1: TMemo
        Left = 32
        Top = 112
        Width = 281
        Height = 241
        Lines.Strings = (
          '')
        TabOrder = 3
      end
      object Memo2: TMemo
        Left = 368
        Top = 112
        Width = 257
        Height = 233
        Lines.Strings = (
          '')
        TabOrder = 4
      end
      object Memo3: TMemo
        Left = 696
        Top = 120
        Width = 249
        Height = 225
        Lines.Strings = (
          '')
        TabOrder = 5
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'JSON '#51069#44592
      ImageIndex = 1
      object Button4: TButton
        Left = 24
        Top = 20
        Width = 217
        Height = 41
        Caption = 'JSON Objects '
        TabOrder = 0
        StyleName = 'silver'
        OnClick = Button4Click
      end
      object Memo4: TMemo
        Left = 24
        Top = 96
        Width = 249
        Height = 273
        Lines.Strings = (
          '')
        TabOrder = 1
      end
      object Button5: TButton
        Left = 344
        Top = 20
        Width = 209
        Height = 41
        Caption = 'TJSonReader'
        TabOrder = 2
        StyleName = 'auric'
        OnClick = Button5Click
      end
      object Memo5: TMemo
        Left = 344
        Top = 96
        Width = 249
        Height = 273
        Lines.Strings = (
          '')
        TabOrder = 3
      end
      object Button6: TButton
        Left = 688
        Top = 16
        Width = 217
        Height = 49
        Caption = 'TJSONIterator'
        TabOrder = 4
        OnClick = Button6Click
      end
      object Memo6: TMemo
        Left = 672
        Top = 96
        Width = 233
        Height = 257
        TabOrder = 5
      end
    end
  end
end
