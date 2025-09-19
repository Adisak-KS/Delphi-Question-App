object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'MainForm'
  ClientHeight = 439
  ClientWidth = 852
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 24
    Top = 16
    object File1: TMenuItem
      Caption = 'File'
      object Exit1: TMenuItem
        Caption = 'Exit'
        OnClick = Exit1Click
      end
    end
    object N1: TMenuItem
      Caption = #3649#3610#3610#3607#3604#3626#3629#3610
      object N2: TMenuItem
        Caption = ' '#3649#3626#3604#3591#3649#3610#3610#3607#3604#3626#3629#3610
        OnClick = N2Click
      end
      object N3: TMenuItem
        Caption = #3649#3585#3657#3652#3586#3649#3610#3610#3607#3604#3626#3629#3610
        OnClick = N3Click
      end
    end
  end
end
