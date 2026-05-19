unit arvore_menu;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Ani, FMX.Edit;

type
  Tmenu = class(TForm)
    img_menu: TImage;
    img_config: TImage;
    img_chart: TImage;
    layout_menu: TLayout;
    img_check: TImage;
    img_favorite: TImage;
    img_location: TImage;
    img_cadastro: TImage;
    img_new: TImage;
    img_refresh: TImage;
    img_search: TImage;
    img_lock: TImage;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Cadastro: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    img_opcoes: TImage;
    AnimationOpcoes: TFloatAnimation;
    AnimationMenuOpacity: TFloatAnimation;
    img_seta1: TImage;
    AnimationSeta: TFloatAnimation;
    AnimationMexer: TFloatAnimation;
    FloatAnimation1: TFloatAnimation;
    Edit1: TEdit;
    Rectangle1: TRectangle;
    Button1: TButton;
    Image2: TImage;
    Image1: TImage;
    procedure layout_menuMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Single);
    procedure layout_menuMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure FormCreate(Sender: TObject);
    procedure layout_menuMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure img_chatClick(Sender: TObject);
    procedure img_opcoesClick(Sender: TObject);
    procedure AnimationMenuProcess(Sender: TObject);
    procedure AnimationMenuOpacityFinish(Sender: TObject);
    procedure AnimationOpcoesFinish(Sender: TObject);
    procedure img_locationClick(Sender: TObject);
    procedure img_cadastroClick(Sender: TObject);
    procedure img_favoriteClick(Sender: TObject);
    procedure img_lockClick(Sender: TObject);
    procedure img_newClick(Sender: TObject);
    procedure img_configClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure img_searchClick(Sender: TObject);
    procedure img_checkClick(Sender: TObject);
    procedure img_chartClick(Sender: TObject);
  private
    Pressed: Boolean;
    PosY, CurrentRotation : single;
    procedure acesso;
  public
    { Public declarations }
  end;

var
  menu: Tmenu;

implementation

{$R *.fmx}

uses arvore_entrada, arvore_inicial, arvore_filtro, arvore_fotos1, arvore_dados,
  arvore_novo, arvore_help;


procedure Tmenu.AnimationMenuOpacityFinish(Sender: TObject);
 begin
   AnimationMexer.Start;
   AnimationMenuOpacity.Inverse := NOT AnimationMenuOpacity.Inverse;
 end;


procedure Tmenu.AnimationMenuProcess(Sender: TObject);
begin
    img_menu.Width := img_menu.Height;
end;



procedure Tmenu.AnimationOpcoesFinish(Sender: TObject);
begin
    AnimationOpcoes.Inverse := NOT AnimationOpcoes.Inverse;
end;


procedure Tmenu.Button1Click(Sender: TObject);
begin
      Rectangle1.Visible:=false;
      if Edit1.Text='1122' then
         begin
           Edit1.Text:='';
           acesso;
         end;

end;

procedure Tmenu.FormCreate(Sender: TObject);
begin
    FloatAnimation1.Start;
    Pressed := false;
    img_menu.Opacity := 0; // entra com o me u apagado
    img_seta1.Opacity := 0; // a sete de direcionamento fica aprgada
end;



procedure Tmenu.Image2Click(Sender: TObject);
begin
close;
end;

procedure Tmenu.img_cadastroClick(Sender: TObject);
begin //img_cadastro  / desenho de uma folha / cadastro

       if not Assigned(Inicial) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(TInicial, Inicial);                        // cria o formulario
          Application.MainForm := Inicial      ;                              // informa que o programa MENU se tornou o principal
          Inicial.Show;
end;



procedure Tmenu.acesso;
begin
if not Assigned(entrada) then                                          // pergunta se o programa ja existe, se nao cria
   Application.CreateForm(Tentrada, entrada);                        // cria o formulario
   Application.MainForm := entrada      ;                              // informa que o programa MENU se tornou o principal
   entrada.Show;
end;




procedure Tmenu.img_chartClick(Sender: TObject);
begin // imagem reciclagem
close;
end;

procedure Tmenu.img_chatClick(Sender: TObject);
begin   // imagem de um homem so ... sem funcao
  // no object inspecto todos sao direcionados para este lugar
    showmessage('Em desenvolvimento');
end;



procedure Tmenu.img_checkClick(Sender: TObject);
begin   // imagem do mais
       if not Assigned(arvore_hel) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm( Tarvore_hel, arvore_hel);                        // cria o formulario
          Application.MainForm := arvore_hel      ;                              // informa que o programa MENU se tornou o principal
          arvore_hel .Show;

end;

procedure Tmenu.img_configClick(Sender: TObject);
begin
       if not Assigned(dados_ent) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(Tdados_ent, dados_ent);                        // cria o formulario
          Application.MainForm := dados_ent      ;                              // informa que o programa MENU se tornou o principal
          dados_ent .Show;
end;

procedure Tmenu.img_favoriteClick(Sender: TObject);
begin   // img_favorite // desenho de uma pasta / consultas

      Rectangle1.Visible:=true;
      showmessage('informe o codigo de acesso');

end;

procedure Tmenu.img_locationClick(Sender: TObject);
begin // img_location   // desenho de pessoas
  if not Assigned(novo) then                                          // pergunta se o programa ja existe, se nao cria
        Application.CreateForm(Tnovo, novo);                        // cria o formulario
        Application.MainForm := novo    ;                              // informa que o programa MENU se tornou o principal
        novo.Show;                                                       // abre o novo formulario MENU

end;

procedure Tmenu.img_lockClick(Sender: TObject);
begin // desenho de um boneco
  if not Assigned(filtro) then                                          // pergunta se o programa ja existe, se nao cria
         Application.CreateForm(Tfiltro, filtro);                        // cria o formulario
         Application.MainForm := filtro      ;                              // informa que o programa MENU se tornou o principal
         filtro.Show;                                                       // abre o novo formulario MENU
end;

procedure Tmenu.img_newClick(Sender: TObject);
begin      // imagem de simbolo circulando
//  if not Assigned(aleatorio) then                                          // pergunta se o programa ja existe, se nao cria
//         Application.CreateForm(Taleatorio, aleatorio);                        // cria o formulario
//         Application.MainForm := aleatorio      ;                              // informa que o programa MENU se tornou o principal
//         aleatorio.Show;                                                       // abre o novo formulario MENU
end;

procedure Tmenu.img_opcoesClick(Sender: TObject);
begin
// imagem opcoes // imagem do sinal de mais +
//rotaciona a seta e aparece o icones no circulo
    AnimationSeta.Inverse := AnimationMenuOpacity.Inverse;
    AnimationSeta.Start;

      if Image1.Visible=true then
         begin
          Image1.SendToBack;
         end
         else
          Image1.Visible:=true;

    AnimationOpcoes.Start;
    AnimationMenuOpacity.Start;
    FloatAnimation1.Stop;
 end;



procedure Tmenu.img_searchClick(Sender: TObject);
begin  // manual  - imagem d a lampada
       if not Assigned(arvore_fotos) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(Tarvore_fotos, arvore_fotos);                        // cria o formulario
          Application.MainForm := arvore_fotos      ;                              // informa que o programa MENU se tornou o principal
          arvore_fotos .Show;
end;

procedure Tmenu.layout_menuMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
    layout_menu.Root.Captured := layout_menu;
    Pressed := true;
    PosY := Y;
    CurrentRotation := img_menu.RotationAngle;
end;

procedure Tmenu.layout_menuMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Single);
begin
     if Pressed and (ssLeft In Shift) then
    begin

        img_menu.RotationAngle := CurrentRotation + ((PosY - Y) / 3);


        img_chart.RotationAngle := img_menu.RotationAngle * -1;
        img_config.RotationAngle := img_menu.RotationAngle * -1;
        img_check.RotationAngle := img_menu.RotationAngle * -1;
        img_favorite.RotationAngle := img_menu.RotationAngle * -1;
        img_cadastro.RotationAngle := img_menu.RotationAngle * -1;
        img_location.RotationAngle := img_menu.RotationAngle * -1;
        img_lock.RotationAngle := img_menu.RotationAngle * -1;
        img_search.RotationAngle := img_menu.RotationAngle * -1;
        img_refresh.RotationAngle := img_menu.RotationAngle * -1;
        img_new.RotationAngle := img_menu.RotationAngle * -1;
    end;
end;

procedure Tmenu.layout_menuMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
    Pressed := false;
end;

end.
