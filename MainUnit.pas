unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus;

type
  TMainForm = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Exit1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    procedure Exit1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

uses QuestionEditorUnit, QuestionUnit;

{$R *.dfm}

procedure TMainForm.Exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.N2Click(Sender: TObject);
begin
  QuestionForm := TQuestionForm.Create(Application);

  QuestionForm.ShowModal;

  QuestionForm.free;
end;

procedure TMainForm.N3Click(Sender: TObject);
begin
  QuestionEditorForm := TQuestionEditorForm.Create(Application);
  QuestionEditorForm.ShowModal;
  QuestionEditorForm.free;
end;

end.
