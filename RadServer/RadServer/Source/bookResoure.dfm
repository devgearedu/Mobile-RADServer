object BooksResource1: TBooksResource1
  Height = 375
  Width = 750
  PixelsPerInch = 120
  object ConBookRental: TFDConnection
    Params.Strings = (
      'Database=E:\'#54044#49828#53076'_'#45944#54028#51060#44368#50977'\'#48516#49328#52376#47532'\RadServer\DB\BOOKRENTAL.IB'
      'User_Name=sysdba'
      'Password=masterkey'
      'CharacterSet=UTF8'
      'DriverID=IB')
    Connected = True
    LoginPrompt = False
    BeforeConnect = ConBookRentalBeforeConnect
    Left = 104
    Top = 56
  end
  object qryBook: TFDQuery
    Connection = ConBookRental
    Left = 344
    Top = 56
  end
end
