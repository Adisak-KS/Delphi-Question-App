object QuestionForm: TQuestionForm
  Left = 0
  Top = 0
  Caption = 'QuestionForm'
  ClientHeight = 445
  ClientWidth = 840
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 840
    Height = 50
    Align = alTop
    Caption = #3649#3610#3610#3607#3604#3626#3629#3610
    Color = 8454143
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitTop = 8
  end
  object Panel2: TPanel
    Left = 0
    Top = 395
    Width = 840
    Height = 50
    Align = alBottom
    Color = 8421631
    ParentBackground = False
    TabOrder = 1
    ExplicitTop = 399
    DesignSize = (
      840
      50)
    object BtnClose: TButton
      Left = 720
      Top = 15
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #3611#3636#3604
      TabOrder = 0
      OnClick = BtnCloseClick
      ExplicitTop = 6
    end
    object BtnSubmitAnswer: TButton
      Left = 34
      Top = 14
      Width = 75
      Height = 25
      Caption = #3605#3619#3623#3592#3588#3635#3605#3629#3610
      TabOrder = 1
      OnClick = BtnSubmitAnswerClick
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 50
    Width = 840
    Height = 345
    Align = alClient
    TabOrder = 2
    ExplicitTop = 41
    ExplicitHeight = 363
    object RadioGroup1: TRadioGroup
      Left = 32
      Top = 12
      Width = 761
      Height = 105
      Caption = #3586#3657#3629' 1. '#3588#3635#3626#3633#3656#3591#3651#3604#3651#3594#3657#3651#3609#3585#3634#3619#3626#3636#3657#3609#3626#3640#3604#3650#3611#3619#3649#3585#3619#3617' Delphi ?'
      Columns = 2
      Items.Strings = (
        'A. Integer'
        'B. Real'
        'C. String'
        'D. Boolean')
      TabOrder = 0
    end
    object RadioGroup2: TRadioGroup
      Left = 32
      Top = 123
      Width = 761
      Height = 105
      Caption = #3586#3657#3629' 2 '#3588#3635#3626#3633#3656#3591#3651#3604#3651#3594#3657#3651#3609#3585#3634#3619#3627#3618#3640#3604#3585#3634#3619#3607#3635#3591#3634#3609#3586#3629#3591#3650#3611#3619#3649#3585#3619#3617' Delphi ?'
      Columns = 2
      Items.Strings = (
        'A. Application.Terminate;'
        'B. EndProgram;'
        'C. Stop;'
        'D. Exit();')
      TabOrder = 1
    end
    object RadioGroup3: TRadioGroup
      Left = 32
      Top = 234
      Width = 761
      Height = 105
      Caption = #3586#3657#3629' 3 '#3588#3635#3626#3633#3656#3591' ShowMessage('#39'Hello'#39'); '#3607#3635#3627#3609#3657#3634#3607#3637#3656#3629#3632#3652#3619' ?'
      Columns = 2
      Items.Strings = (
        'A. '#3649#3626#3604#3591#3586#3657#3629#3588#3623#3634#3617#3585#3621#3656#3629#3591#3586#3657#3629#3588#3623#3634#3617' (MessageBox)'
        'B. '#3649#3626#3604#3591#3612#3621#3610#3609' Console'
        'C. '#3648#3586#3637#3618#3609#3586#3657#3629#3588#3623#3634#3617#3621#3591#3652#3615#3621#3660
        'D. '#3649#3626#3604#3591#3586#3657#3629#3588#3623#3634#3617#3651#3609' Label')
      TabOrder = 2
    end
    object RadioGroup4: TRadioGroup
      Left = 32
      Top = 345
      Width = 761
      Height = 105
      Caption = #3586#3657#3629' 4 '#3588#3635#3623#3656#3634' := '#3651#3609' Delphi '#3651#3594#3657#3607#3635#3629#3632#3652#3619'?'
      Columns = 2
      Items.Strings = (
        'A. '#3585#3635#3627#3609#3604#3588#3656#3634#3651#3627#3657#3605#3633#3623#3649#3611#3619')'
        'B. '#3648#3611#3619#3637#3618#3610#3648#3607#3637#3618#3610#3588#3656#3634#3648#3607#3656#3634#3585#3633
        'C. '#3651#3594#3657#3651#3609#3585#3634#3619#3610#3623#3585#3648#3621#3586
        'D. '#3651#3594#3657#3651#3609#3585#3634#3619#3605#3619#3623#3592#3626#3629#3610#3594#3609#3636#3604#3586#3657#3629#3617#3641#3621'l')
      TabOrder = 3
    end
    object RadioGroup5: TRadioGroup
      Left = 32
      Top = 456
      Width = 761
      Height = 105
      Caption = #3586#3657#3629' 5 '#3605#3633#3623#3588#3623#3610#3588#3640#3617#3651#3604#3651#3609' Delphi '#3651#3594#3657#3626#3635#3627#3619#3633#3610#3611#3657#3629#3609#3586#3657#3629#3588#3623#3634#3617#3592#3634#3585#3612#3641#3657#3651#3594#3657'?'
      Columns = 2
      Items.Strings = (
        'A. TEdit'
        'B. TLabel'
        'C. TButton'
        'D. TCheckBox')
      TabOrder = 4
    end
  end
end
