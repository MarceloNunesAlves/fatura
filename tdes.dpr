program tdes;

uses
  Forms,
  tfdes in 'tfdes.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
