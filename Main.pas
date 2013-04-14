unit Main;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TForm1 = class(TForm)
    Button1: TBitBtn;
    Button2: TBitBtn;
    Button3: TBitBtn;
    Button4: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Bevel1: TBevel;
    procedure Button1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button3MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button4MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Clientes, uLivros, Vendas;


{$R *.DFM}









procedure TForm1.Button1MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
     label3.Visible :=true;
     label5.Visible := false;
     label6.Visible := false;
     label7.Visible := false;
end;

procedure TForm1.Button2MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
     label3.Visible :=false;
     label5.Visible := true;
     label6.Visible := false;
     label7.Visible := false;
end;

procedure TForm1.Button3MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
     label3.Visible :=false;
     label5.Visible := false;
     label6.Visible := true;
     label7.Visible := false;
end;

procedure TForm1.Button4MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
     label3.Visible :=false;
     label5.Visible := false;
     label6.Visible := false;
     label7.Visible := true;
end;

procedure TForm1.FormMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
     label3.Visible :=false;
     label5.Visible := false;
     label6.Visible := false;
     label7.Visible := false;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
     form2.Show;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
     form3.Show;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
     form4.Show;
end;

end.
