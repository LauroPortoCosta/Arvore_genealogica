
unit arvore_inicial;

interface

uses
  System.SysUtils,
  System.Types,
  System.UITypes,
  System.Classes,
  System.Variants,
  FMX.Types,
  FMX.Controls,
  FMX.Forms,
  FMX.Graphics,
  FMX.Dialogs,
  FMX.Layouts,
  FMX.ListView.Types,
  FMX.ListView.Appearances,
  FMX.ListView.Adapters.Base,
  FMX.ListView,
  FMX.Objects,

  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat,
  FireDAC.FMXUI.Wait,
  FireDAC.Stan.Param,
  FireDAC.DatS,
  FireDAC.DApt.Intf,
  FireDAC.DApt,
  Data.DB,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  FMX.Edit,
  FMX.Controls.Presentation,
  FMX.StdCtrls, FMX.Ani
  //uLoading
  ;

type
  TInicial = class(TForm)
    Lay1_cabecalho: TLayout;
    Lay2_central: TLayout;
    ListView1: TListView;
    Image1: TImage;
    Label1: TLabel;
    Edit1: TEdit;
    Image3: TImage;
    Image2: TImage;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    Label2: TLabel;
    Rectangle1: TRectangle;
    Line1: TLine;
    Layout1: TLayout;
    procedure FormCreate(Sender: TObject);
    procedure ListView1ItemClickEx(const Sender: TObject; ItemIndex: Integer;
      const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);
    procedure Image2Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure Edit1Resize(Sender: TObject);
  private
    procedure add_nalista;
    procedure mostra_nalista(nome: string; id:integer);
    procedure lateral(Sender: TObject);
    procedure ThreadLoginTerminate(Sender: TObject);
    procedure AnimationLargFinish(Sender: TObject);
    procedure animacao;
    procedure animacao_fim;
    { Private declarations }
  public
    resultado_tag : string;
    { Public declarations }
  end;

var
  Inicial: TInicial;

implementation

{$R *.fmx}

uses arvore_dm, arvore_apresenta, arvore3_Unit1, arvore_menu;

procedure TInicial.FormCreate(Sender: TObject);
begin
add_nalista;
end;




procedure TInicial.Image2Click(Sender: TObject);
begin
  if not Assigned(menu) then                                                    // pergunta se o programa ja existe, se nao cria
     Application.CreateForm(Tmenu, menu);                                       // cria o formulario
     Application.MainForm := menu       ;                                       // informa que o programa MENU se tornou o principal
     Inicial.Close                 ;
     menu.Show                          ;

end;

procedure TInicial.Image3Click(Sender: TObject);
begin
    lateral(Sender);
 end;


//----------------------------------------------------//
//  ENCONTRA ITEM DIGITADO NA LIST_VIEW              //
//--------------------------------------------------//
procedure TInicial.ListView1ItemClickEx(const Sender: TObject;
  ItemIndex: Integer; const LocalClickPos: TPointF;
  const ItemObject: TListItemDrawable);
var
  item : TListViewItem;                                                           // estou criando uma variável  Item ( sem o 's' de items ) do timpo TListViewItem ( dentro dela vai ter vários items )
 begin

       if ItemObject <> nil then // se nao foi escolhido nenhum objeto ... fui                                               // se foi clicado em um lucar nao determinado (objeto), ele evita que vem para ca

       if ItemObject.Name = 'Image2' then // identificou em que objeto estou                                      // testa se o item (objeto) clicado e nossa image7
          begin
          item := ListView1.Items[ItemIndex];                                 // capturei o item da listiviw que foi clicado
          resultado_tag := IntToStr(Item.Tag);

       if not Assigned(apresentacao) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(Tapresentacao, apresentacao);                        // cria o formulario
          Application.MainForm := apresentacao      ;                              // informa que o programa MENU se tornou o principal
          Inicial.Close;
          apresentacao.Show;
          end;
  end;





procedure TInicial.add_nalista;
var
  t : TThread;
begin
      animacao;
  t:= TThread.CreateAnonymousThread(procedure
      begin
       DM.RESTRequest1.Execute;
      end );
        t.OnTerminate := ThreadLoginTerminate;
        t.Start;


//  while Not DM.tab_nomeF.Eof do  //  esta parte do programa parou de funcionar, pois a thread jogou o fluxo para o ONTERMINATE
//   begin
//    mostra_nalista(DM.tab_nomeF.FieldByName('nome').AsString ,
//    DM.tab_nomeF.FieldByName('id').AsInteger);
//    DM.tab_nomeF.Next;
//  end;
end;




 procedure TInicial.ThreadLoginTerminate(Sender: TObject);
 begin
    animacao_fim;
    if Sender is TThread then
    begin
        if Assigned(TThread(Sender).FatalException) then
        begin
            showmessage(Exception(TThread(sender).FatalException).Message);
            exit;
        end;
    end;
 end;




procedure TInicial.mostra_nalista(nome: string; id:integer);
begin
   with ListView1.items.Add do
        begin
        TListItemText(Objects.FindDrawable('Text1')).Text :=nome  ;
        TListItemText(Objects.FindDrawable('Text3')).Text :=IntToStr(id);
        TListItemImage(Objects.FindDrawable('Image2')).Bitmap := Image1.Bitmap ;
        tag:=id;
        end;
end;



//============================================//
//      LUPA DE CONSULTA NOME             //
//============================================//
procedure TInicial.lateral(Sender: TObject);
  var
  nome:string;
 begin
  nome:= Trim(Edit1.Text);
  ListView1.items.Clear;
  DM.tab_nomeF.Filtered:=False;  // Carrega minha Query com um filtro sobre o nome e o like faz buscas
  DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+nome+'%');
  DM.tab_nomeF.Filtered:=True;    //  QuoTedStr => pega o nome dentro do edit
  DM.tab_nomeF.Open;
  DM.tab_nomeF.First;
        while NOT DM.tab_nomeF.Eof do     // Vou fazer uma busca na minha Query e listar  na LIST_VIEW
            begin
              mostra_nalista(
              DM.tab_nomeF.FieldByName('nome').AsString ,
              DM.tab_nomeF.FieldByName('id').AsInteger);
              DM.tab_nomeF.Next;
            end;
 end;


procedure TInicial.AnimationLargFinish(Sender: TObject);
begin
    if NOT AnimationLarg.Inverse then
    begin
        Arc1.Visible := true;
        AnimationArc.Start;
    end;
end;




procedure TInicial.Edit1Change(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
RoundRect3.Visible:=FALSE;
end;




procedure TInicial.Edit1Click(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
  RoundRect3.Visible:=false;
end;





procedure TInicial.Edit1Resize(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
end;

procedure TInicial.animacao;
begin
    Arc1.Visible:=True;
    AnimationArc.Start;
    RoundRect3.Visible:=true;
    AnimationLarg.Inverse := false;
    AnimationLarg.Start;
    lbl_arc.AnimateFloat('Opacity', 0, 0.4);
end;


procedure TInicial.animacao_fim;
begin
    AnimationArc.Stop;
    Arc1.Visible := false;
    AnimationLarg.Inverse := true;
    AnimationLarg.Start;
    lbl_arc.Text := 'Informe um nome.';
    lbl_arc.AnimateFloat('Opacity', 1, 0.4);
end;






end.
