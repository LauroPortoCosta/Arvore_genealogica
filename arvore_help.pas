unit arvore_help;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects;

type
  Tarvore_hel = class(TForm)
    Rectangle15: TRectangle;
    Label28: TLabel;
    Label30: TLabel;
    Label29: TLabel;
    Image2: TImage;
    procedure Rectangle15Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
  private
    procedure fim;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  arvore_hel: Tarvore_hel;

implementation

{$R *.fmx}

uses arvore_menu;


procedure Tarvore_hel.Image2Click(Sender: TObject);
begin
       if not Assigned(menu) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(Tmenu, menu);                        // cria o formulario
          Application.MainForm := menu       ;                              // informa que o programa MENU se tornou o principal
          arvore_hel.Close                   ;
          menu.Show                          ;
end;

procedure Tarvore_hel.Rectangle15Click(Sender: TObject);
begin
fim;
end;

procedure Tarvore_hel.fim;
begin
//    if  not Assigned(manicure1) then
//        Application.CreateForm(Tmanicure1, manicure1);               // cria o formulario
//        Application.MainForm := manicure1;                                // informa que o programa MENU se tornou o principal
//        manicure1.Show;                                                   // abre o novo formulario MENU
//      FrmPrincipal.Close;                                                   // abre o novo formulario MENU

end;




end.
