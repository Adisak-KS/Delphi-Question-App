program QuestionProject;

uses
  Forms,
  MainUnit in 'MainUnit.pas' {MainForm},
  QuestionUnit in 'QuestionUnit.pas' {QuestionForm},
  QuestionEditorUnit in 'QuestionEditorUnit.pas' {QuestionEditorForm};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
