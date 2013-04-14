program Livros;

uses
  Forms,
  Main in 'Main.pas' {Form1},
  uLivros in 'uLivros.pas' {Form3},
  Vendas in 'Vendas.pas' {Form4},
  Clientes in 'Clientes.pas' {Form2};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TForm4, Form4);
  Application.Run;
end.
