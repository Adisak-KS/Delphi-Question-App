unit QuestionUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TQuestionForm = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BtnClose: TButton;
    ScrollBox1: TScrollBox;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    RadioGroup3: TRadioGroup;
    RadioGroup4: TRadioGroup;
    RadioGroup5: TRadioGroup;
    BtnSubmitAnswer: TButton;
    procedure BtnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnSubmitAnswerClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QuestionForm: TQuestionForm;

implementation

{$R *.dfm}

procedure TQuestionForm.BtnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TQuestionForm.BtnSubmitAnswerClick(Sender: TObject);
var
  Score, I: Integer;
  QuestionList, AnswerList: TStringList;
  CorrectAnswer: String;
begin
  Score := 0;
  QuestionList := TStringList.Create;

  try
    QuestionList.LoadFromFile('Question.txt', TEncoding.UTF8);

    for I := 0 to QuestionList.Count - 1 do
    begin
      AnswerList := TStringList.Create;
      try
        AnswerList.LoadFromFile('Answer' + IntToStr(I + 1) + '.txt',
          TEncoding.UTF8);

        if AnswerList.Count > 0 then
        begin
          CorrectAnswer := AnswerList[0];

          case I of
            0:
              if RadioGroup1.ItemIndex = 0 then
                Inc(Score);
            1:
              if RadioGroup2.ItemIndex = 0 then
                Inc(Score);
            2:
              if RadioGroup3.ItemIndex = 0 then
                Inc(Score);
            3:
              if RadioGroup4.ItemIndex = 0 then
                Inc(Score);
            4:
              if RadioGroup5.ItemIndex = 0 then
                Inc(Score);
          end;
        end;

      finally
        AnswerList.Free;
      end;

    end;
  finally
    QuestionList.Free;
  end;
  ShowMessage('Your Score = ' + IntToStr(Score));
end;

procedure TQuestionForm.FormShow(Sender: TObject);
var
  Ts: TStringList;
  I: Integer;
  RG: TRadioGroup;
begin
  Ts := TStringList.Create;
  try
    Ts.LoadFromFile('Question.txt', TEncoding.UTF8);

    for I := 0 to Ts.Count - 1 do
    begin
      RG := TRadioGroup.Create(Self);
      RG.Parent := ScrollBox1; // แนะนำใช้ ScrollBox จะได้เลื่อน
      RG.Align := alTop; // วางเรียงจากบนลงล่างอัตโนมัติ
      RG.Caption := Format('ข้อ %d. %s', [I + 1, Ts[I]]);
      RG.Columns := 2; // ให้เลือก 2 คอลัมน์เหมือนใน dfm
      RG.Items.LoadFromFile('Answer' + IntToStr(I + 1) + '.txt',
        TEncoding.UTF8);
      RG.ItemIndex := -1; // ยังไม่เลือกคำตอบ
      RG.Tag := I; // เก็บ index ไว้ใช้ตอนตรวจคำตอบ
      // RG.OnClick := RadioGroupClick;  // ถ้ามี event ใช้ร่วมกันได้
    end;

  finally
    Ts.Free;
  end;
end;

end.
