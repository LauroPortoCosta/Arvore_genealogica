unit arvore_fotos1;

interface

uses
 System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
 FMX.Types, FMX.Controls,  FMX.Forms,  FMX.Graphics,  FMX.Dialogs,  FMX.Controls.Presentation,
 FMX.Edit,  FMX.Objects,  FMX.Layouts,  FMX.StdCtrls,  FMX.Ani,   FMX.ScrollBox,
 FMX.Memo,  FMX.TabControl,  FMX.Grid,  FMX.ListView.Types,  FMX.ListView.Appearances,
 FMX.ListView.Adapters.Base,  FMX.ListView,  FMX.VirtualKeyboard,  FMX.Platform, System.Actions,
 FMX.ActnList,  Fmx.Bind.Editors,  REST.Types,  FireDAC.Stan.Intf,  FireDAC.Stan.Option,
 FireDAC.Stan.Param,  FireDAC.Stan.Error,  FireDAC.DatS,  FireDAC.Phys.Intf,  FireDAC.DApt.Intf,
 REST.Client,  REST.Authenticator.Basic,  Data.DB,  FireDAC.Comp.DataSet,  FireDAC.Comp.Client,
 REST.Response.Adapter,  Data.Bind.Components,  Data.Bind.ObjectScope,  System.Json.Types,
 System.Json.Readers,  System.Json.Writers,  System.Json,
 System.Rtti,   FMX.Grid.Style,  Data.Bind.EngExt,  Fmx.Bind.DBEngExt,  Fmx.Bind.Grid,
 System.Bindings.Outputs,  Data.Bind.Grid,   Data.Bind.DBScope, FMX.DialogService,
  FMX.DateTimeCtrls, FMX.Memo.Types, FMX.ListBox;

type
  Tarvore_fotos = class(TForm)
    Lay_cabecalho: TLayout;
    Rectangle1: TRectangle;
    Image7: TImage;
    Label1: TLabel;
    Lay_central: TLayout;
    ListBox1: TListBox;
    ListBoxItem_1: TListBoxItem;
    ListBoxItem_3: TListBoxItem;
    ListBoxItem_4: TListBoxItem;
    ListBoxItem_5: TListBoxItem;
    ListBoxItem_6: TListBoxItem;
    ListBoxItem_7: TListBoxItem;
    ListBoxItem_8: TListBoxItem;
    ListBoxItem_9: TListBoxItem;
    ListBoxItem_10: TListBoxItem;
    ListBoxItem_2: TListBoxItem;
    Layout1: TLayout;
    Layout_1_1: TLayout;
    Layout_1_2: TLayout;
    Layout3: TLayout;
    Layout_3_1: TLayout;
    Layout_3_2: TLayout;
    Image3: TImage;
    Memo2: TMemo;
    Layout4: TLayout;
    Layout_4_1: TLayout;
    Layout_4_2: TLayout;
    Image4: TImage;
    Layout5: TLayout;
    Layout_5_1: TLayout;
    Layout_5_2: TLayout;
    Image5: TImage;
    Layout6: TLayout;
    Layout_6_1: TLayout;
    Layout_6_2: TLayout;
    Image6: TImage;
    Memo5: TMemo;
    Layout7: TLayout;
    Layout_7_1: TLayout;
    Layout_7_2: TLayout;
    Image8: TImage;
    Memo6: TMemo;
    Layout8: TLayout;
    Layout_8_1: TLayout;
    Layout_8_2: TLayout;
    Image9: TImage;
    Memo7: TMemo;
    Layout9: TLayout;
    Layout_9_1: TLayout;
    Layout_9_2: TLayout;
    Image10: TImage;
    Memo8: TMemo;
    Layout10: TLayout;
    Layout_10_1: TLayout;
    Layout_10_2: TLayout;
    Image11: TImage;
    Memo9: TMemo;
    Layout2: TLayout;
    Layout_2_1: TLayout;
    Layout_2_2: TLayout;
    Image12: TImage;
    Memo10: TMemo;
    Image13: TImage;
    Memo1: TMemo;
    Memo3: TMemo;
    Memo4: TMemo;
    StyleBook1: TStyleBook;
    img_seta1: TImage;
    AnimationSeta: TFloatAnimation;
    AnimationMexer: TFloatAnimation;
    procedure Image14Click(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Memo1Change(Sender: TObject);
    procedure Memo5Click(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure Image1Click(Sender: TObject);
  private
    procedure carrega;
    procedure atualiza;
    procedure volta;
    procedure fecha;
    { Private declarations }
  public
    { Public declarations }

    explica01 : string;
    explica02 : string;
    explica03 : string;
    explica04 : string;
    explica05 : string;
    explica06 : string;
    explica07 : string;
    explica08 : string;
    explica09 : string;
    explica10 : string;
    explica11 : string;



  end;

var
  arvore_fotos: Tarvore_fotos;

implementation

{$R *.fmx}

uses arvore_menu;





procedure Tarvore_fotos.FormKeyUp(Sender: TObject; var Key: Word;
  var KeyChar: Char; Shift: TShiftState);
{$IFDEF ANDROID}
var
    FService : IFMXVirtualKeyboardService;
{$ENDIF}
begin
{$IFDEF ANDROID}
   if (Key = vkHardwareBack) then
      begin
       TPlatformServices.Current.SupportsPlatformService(IFMXVirtualKeyboardService,IInterface(FService));
               if (FService <> nil) and
                   (TVirtualKeyboardState.Visible in FService.VirtualKeyBoardState) then
                begin
                // botao back pressionado e teclado  visivel
                // apenas fecha o teclado
              end
               else
               begin
            if  not Assigned(menu) then
            begin
                Key := 0;
                fecha;
            end
            else if  not Assigned(menu) then   // executo no relatorio e vou para o menu
            begin
                Key := 0;
                fecha;
            end
            else if  not Assigned(menu) then
                 key :=0;
                 fecha;
         end;
      end;
{$ENDIF}


end;

procedure Tarvore_fotos.FormShow(Sender: TObject);
begin
carrega;
end;


procedure Tarvore_fotos.Image14Click(Sender: TObject);
begin
volta;
end;

procedure Tarvore_fotos.Image1Click(Sender: TObject);
begin
explica01:= Memo1.Lines.Text ;
explica02:= Memo2.Lines.Text ;
explica03:= Memo3.Lines.Text ;
explica04:= Memo4.Lines.Text ;
explica05:= Memo5.Lines.Text ;
explica06:= Memo6.Lines.Text ;
explica07:= Memo7.Lines.Text ;
explica08:= Memo8.Lines.Text ;
explica09:= Memo9.Lines.Text ;
explica10:= Memo10.Lines.Text ;

atualiza;
end;


procedure Tarvore_fotos.Image7Click(Sender: TObject);
begin
volta;
end;

procedure Tarvore_fotos.Label1Click(Sender: TObject);
begin
volta;
end;

procedure Tarvore_fotos.Memo1Change(Sender: TObject);
begin
//showmessage( 'ola linha 154');
end;

procedure Tarvore_fotos.Memo5Click(Sender: TObject);
begin
showmessage('eou sou o memo 5 ');
end;

procedure Tarvore_fotos.volta;
begin
fecha;
end;


procedure Tarvore_fotos.carrega;
var
a,b :string;
begin


//imagem 13 layout 1.1
    explica01 := ' 01 -  As Telas seguem padrões, observe que no canto superior esquerdo tem uma ⇦ seta azul, inclinada para fora da tela. Significa: FECHAR APLICATIVO.';

//imagem 3  layout 3.1
    explica02 := ' 02 -  Escreva um nome ou parte dele sobre a linha, em seguida accione a lupa, a linha representa [entrada de dados], e a lupa consulta.';

//imagem 4  layout 4.1
    explica03 := ' 03 - O sistema vincula o NOME aos registros de pai, mãe, cônjuge (se for o caso). E muito importante seguir os seguintes passos: 1 - Se existe um cadastro, faça uma consulta primeiro, 2 - Caso contrario, inclua o nome completo sem abreviar e não acentue.';


//imagem 5  layout 5.1
    explica04 := ' 04 -  Se nada for digitado a pesquisa (lupa) apresenta todos os nomes em ordem alfabética, parte do nome o sistema executa da mesma forma.';


//imagem 6  layout 6.1
    explica05 := ' 05 -  Nome completo, e os campos a serem preenchidos. As setas para a direita ⇨, significam que você pode recorrer à lista de nomes. De preferência a nomes já cadastrados, pois o sistema vincula o parentesco.';



//imagem 8  layout 7.1
    explica06 := ' 06 -  O processamento da Árvore Genealógica, pode ser lento, dependendo da capacidade de processamento do celular e da velocidade da internet, aguarde até que a ampulheta suma da tela.';


//imagem 9  layout 8.1
    explica07 := ' 07 - Relatório que filtra sua família.';



//imagem 10  layout 9.1
    explica08 := ' 08 - As mensagens na tela indicam que o sistema está buscando informações nos arquivos, pode ficar lento. ';



//imagem 11  layout 10.1
    explica09 := ' 09 - O disco azul pode ser arrastado circularmente, surgindo então mais opções do aplicativo.';

//imagem 12  layout 2.1  Memo10
     a := ' 10 - Se a ordem de digitação for dos avós para os filhos, o resultado no gráfico sera mais eficiente. ';
     b := ' 11 - Repita o cadastro seu, sempre que houver alterações em nomes (pai, mãe, cônjuge) dos seus dados. O motivo e que estes nomes fazem parte de seus vínculos, e se foram alterados interferirá no seu resultado.';


Memo1.Lines.Text:=  explica01 ;
Memo2.Lines.Text:=  explica02 ;
Memo3.Lines.Text:=  explica03 ;
Memo4.Lines.Text:=  explica04 ;
Memo5.Lines.Text:=  explica05 ;
Memo6.Lines.Text:=  explica06 ;
Memo7.Lines.Text:=  explica07 ;
Memo8.Lines.Text:=  explica08 ;
Memo9.Lines.Text:=  explica09 ;
Memo10.Lines.Text:= a+b ;


end;


procedure Tarvore_fotos.atualiza;
begin

 end;


procedure Tarvore_fotos.fecha;
begin
close;
end;


end.
