unit arvore_filtro;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.StdCtrls, FMX.Controls.Presentation, FMX.Edit, FMX.Layouts,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.Ani, FMX.ListView;

type
  Tfiltro = class(TForm)
    Lay1_cabecalho: TLayout;
    Edit1: TEdit;
    Image3: TImage;
    Label1: TLabel;
    Image2: TImage;
    Label2: TLabel;
    Lay2_central: TLayout;
    ListView1: TListView;
    Image1: TImage;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Line1: TLine;
    Rectangle1: TRectangle;
    Layout1: TLayout;
    procedure Image3Click(Sender: TObject);
    procedure ListView1ItemClickEx(const Sender: TObject; ItemIndex: Integer;
      const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);
    procedure Edit1Resize(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Image2Click(Sender: TObject);
  private
    procedure lateral(Sender: TObject);
    procedure mostra_nalista(nome: string; id: integer);
    { Private declarations }
  public
    resultado_tag : string;
    { Public declarations }
  end;

var
  filtro: Tfiltro;

implementation

{$R *.fmx}

uses arvore_dm, arvore_apresenta, arvore5_rel2;

procedure Tfiltro.Edit1Change(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
 end;

procedure Tfiltro.Edit1Click(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);

end;

procedure Tfiltro.Edit1Resize(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
 end;

procedure Tfiltro.Image2Click(Sender: TObject);
begin
close;
end;

procedure Tfiltro.Image3Click(Sender: TObject);
begin
    lateral(Sender);
 end;


//============================================//
//      LUPA DE CONSULTA NOME             //
//============================================//
procedure Tfiltro.lateral(Sender: TObject);
 begin
  ListView1.items.Clear;
  DM.tab_nomeF.Filtered:=False;  // Carrega minha Query com um filtro sobre o nome e o like faz buscas
  DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+Edit1.Text+'%');
  DM.tab_nomeF.Filtered:=True;    //  QuoTedStr => pega o nome dentro do edit
  DM.tab_nomeF.Open;
  DM.tab_nomeF.First;
  DM.RESTRequest1.Execute;
  DM.RESTRequest2.Execute;
  while NOT DM.tab_nomeF.Eof do     // Vou fazer uma busca na minha Query e listar  na LIST_VIEW
     begin
       mostra_nalista(
       DM.tab_nomeF.FieldByName('nome').AsString ,
       DM.tab_nomeF.FieldByName('id').AsInteger);
       DM.tab_nomeF.Next;
     end;
 end;



//============================================//
//      ITEM CLICK EX - ITEM NA LISTA         //
//============================================//
procedure Tfiltro.ListView1ItemClickEx(const Sender: TObject;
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

        if not Assigned(relatorio) then                                          // pergunta se o programa ja existe, se nao cria
          Application.CreateForm(Trelatorio, relatorio);                        // cria o formulario
          Application.MainForm := relatorio      ;                              // informa que o programa MENU se tornou o principal
          filtro.Close;
          relatorio.Show;
      end;
  end;





//================================//
 //      MOSTRA NA LISTA           //
//================================//
procedure Tfiltro.mostra_nalista(nome: string; id:integer);
begin
   with ListView1.items.Add do
     begin
        TListItemText(Objects.FindDrawable('Text1')).Text :=nome  ;
        TListItemText(Objects.FindDrawable('Text3')).Text :=IntToStr(id);
        TListItemImage(Objects.FindDrawable('Image2')).Bitmap := Image1.Bitmap ;
        tag:=id;
     end;
end;




end.
