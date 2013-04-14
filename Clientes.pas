unit Clientes;

interface

uses
  SysUtils, Windows, Messages, Classes, Graphics, Controls,
  StdCtrls, Forms, DBCtrls, DB, Buttons, DBTables, Mask, ExtCtrls;

type
  TForm2 = class(TForm)
    Table1CODIGO: TFloatField;
    Table1NOME: TStringField;
    Table1ENDERECO: TStringField;
    Table1TELEFONE: TStringField;
    ScrollBox: TScrollBox;
    Label1: TLabel;
    EditCODIGO: TDBEdit;
    Label2: TLabel;
    EditNOME: TDBEdit;
    Label3: TLabel;
    EditENDERECO: TDBEdit;
    Label4: TLabel;
    EditTELEFONE: TDBEdit;
    DataSource1: TDataSource;
    Panel2: TPanel;
    Table1: TTable;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Panel1: TPanel;
    DBNavigator: TDBNavigator;
    RadioGroup1: TRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private
    { private declarations }
  public
    { public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.DFM}

procedure TForm2.FormCreate(Sender: TObject);
begin
  Table1.Open;
end;


procedure TForm2.BitBtn1Click(Sender: TObject);
var
     strcod : string;
     valcod : integer;
     strnome : string;
begin
     if table1.IndexName := 'ICODIGO' then
     begin
     strcod := inputbox('Ir Para','Código do cliente:','');
     if strcod <> '' then
        valcod := strtoint(strcod);
     table1.FindKey([valcod]);
     end
     else
     begin
     strnome := inputbox('Ir Para','Nome do cliente:','');
     if strnome <> '' then
        table1.FindKey([strnome]);
     end;
end;

procedure TForm2.RadioGroup1Click(Sender: TObject);
begin
     if radiogroup1.ItemIndex := 0 then
        table1.IndexName := 'ICODIGO';
     else
         table1.IndexName := 'INOME';
end;

end.