unit QuestionEditorUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TQuestionEditorForm = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BtnClose: TButton;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    QuestionListBox: TListBox;
    GroupBox3: TGroupBox;
    BtnAddQuestion: TButton;
    BtnEditQuestion: TButton;
    BtnDeleteQuestion: TButton;
    AnswerMemo: TMemo;
    BtnSaveAnswer: TButton;
    procedure BtnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnAddQuestionClick(Sender: TObject);
    procedure BtnEditQuestionClick(Sender: TObject);
    procedure BtnDeleteQuestionClick(Sender: TObject);
    procedure QuestionListBoxClick(Sender: TObject);
    procedure BtnSaveAnswerClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  QuestionEditorForm: TQuestionEditorForm;

implementation

uses MainUnit, QuestionUnit;

{$R *.dfm}

procedure TQuestionEditorForm.BtnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TQuestionEditorForm.BtnAddQuestionClick(Sender: TObject);
var
  S, AnswerFileName: String;
  AnswerList: TStringList;
  Index: Integer;
begin
  S := '';

  if InputQuery('Question', 'Question', S) then
  begin
    if Trim(S) = '' then
    begin
      ShowMessage('Question cannot be empty!');
      Exit;
    end;

    // Add Question to file
    QuestionListBox.Items.Add(S);
    QuestionListBox.Items.SaveToFile('Question.txt', TEncoding.UTF8);

    // Create Answer
    Index := QuestionListBox.Items.Count;
    AnswerFileName := 'Answer' + IntToStr(Index) + '.txt';
    AnswerList := TStringList.Create;
    try

      AnswerList.Add('A.');
      AnswerList.Add('B.');
      AnswerList.Add('C.');
      AnswerList.Add('D.');
      AnswerList.SaveToFile(AnswerFileName, TEncoding.UTF8);

      ShowMessage('Create Successfully');
      Exit;
    finally
      AnswerList.Free;
    end;
  end;

end;

procedure TQuestionEditorForm.BtnEditQuestionClick(Sender: TObject);
var
  S: String;
begin
  // Validate Select
  if QuestionListBox.ItemIndex = -1 then
  begin
    ShowMessage('Please Select Question.');
    Exit;
  end;

  S := QuestionListBox.Items[QuestionListBox.ItemIndex];
  if InputQuery('Question', 'Question', S) then
  begin
    if Trim(S) = '' then
    begin
      ShowMessage('Question cannot be empty!');
      Exit;
    end;

    QuestionListBox.Items[QuestionListBox.ItemIndex] := S;

    // Save to File
    QuestionListBox.Items.SaveToFile('Question.txt', TEncoding.UTF8);
  end;

end;

procedure TQuestionEditorForm.BtnDeleteQuestionClick(Sender: TObject);
var
  AnswerFileName: string;
  Index: Integer;
begin
  if QuestionListBox.ItemIndex = -1 then
  begin
    ShowMessage('Please Select Question for Delete');
    Exit;
  end;

  // Delete File Answer
  Index := QuestionListBox.ItemIndex + 1;
  AnswerFileName := 'Answer' + IntToStr(Index) + '.txt';
  if FileExists(AnswerFileName) then
    DeleteFile(AnswerFileName);
  AnswerMemo.Lines.Clear;

  // Delete File Question
  QuestionListBox.Items.Delete(QuestionListBox.ItemIndex);
  QuestionListBox.Items.SaveToFile('Question.txt', TEncoding.UTF8);

  ShowMessage('Delete Successfully');
  Exit;
end;

procedure TQuestionEditorForm.BtnSaveAnswerClick(Sender: TObject);
var
  FileName: String;
begin
  FileName := 'Answer' + IntToStr(QuestionListBox.ItemIndex + 1) + '.txt';
  AnswerMemo.Lines.SaveToFile(FileName, TEncoding.UTF8);

  ShowMessage('Update Answer Success');
  Exit;

end;

procedure TQuestionEditorForm.FormShow(Sender: TObject);
begin
  QuestionListBox.Items.LoadFromFile('Question.txt', TEncoding.UTF8);
end;

procedure TQuestionEditorForm.QuestionListBoxClick(Sender: TObject);
var
  FileName: String;
begin

  FileName := 'Answer' + IntToStr(QuestionListBox.ItemIndex + 1) + '.txt';
  if FileExists(FileName) then
    AnswerMemo.Lines.LoadFromFile(FileName, TEncoding.UTF8)
  else
    AnswerMemo.Lines.Clear;
end;

end.
