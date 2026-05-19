unit arvore_inicio;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.StdCtrls, FMX.ListView, FMX.Ani, FMX.Objects, FMX.Controls.Presentation,
  FMX.Edit, FMX.Layouts;

type
  TInicial = class(TForm)
    Layout2: TLayout;
    Rectangle3: TRectangle;
    Edit10: TEdit;
    Label1: TLabel;
    Image3: TImage;
    FloatAnimation2: TFloatAnimation;
    Lay_listview: TLayout;
    ListView1: TListView;
    Rectangle1: TRectangle;
    Edit_nome: TEdit;
    Edit_url: TEdit;
    Edit_nascimento: TEdit;
    Edit_falecimento: TEdit;
    Edit_tronco: TEdit;
    Edit_sangue: TEdit;
    Edit_profissao: TEdit;
    L1_nome: TLabel;
    L10_profissao: TLabel;
    L11_url: TLabel;
    L2_nascimento: TLabel;
    L3_falecimento: TLabel;
    L4_tronco: TLabel;
    L5_pai: TLabel;
    L6_mae: TLabel;
    L7_conjuge: TLabel;
    L8_sangue: TLabel;
    Edit_causamorte: TEdit;
    Edit_cid_nasc: TEdit;
    Edit_localmorte: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Layout5: TLayout;
    Edit_conjuge: TEdit;
    Image5: TImage;
    Layout4: TLayout;
    Edit_mae: TEdit;
    Image4: TImage;
    Layout3: TLayout;
    Edit_pai: TEdit;
    Image6: TImage;
    Button1: TButton;
    Button2: TButton;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    Line1: TLine;
    Edit1: TEdit;
    procedure Image3Click(Sender: TObject);
  private
    procedure AddLancamentosListView(listview: TListView; id: integer;
      nome: string);
    procedure ThreadLoginTerminate(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Inicial: TInicial;

implementation

{$R *.fmx}

uses arvore_dm;

procedure TInicial.Image3Click(Sender: TObject);
var
 pp:TThread;
begin
              ListView1.Items.Clear;
             animacao;
            RoundRect3.Margins.Top:=220;
           FloatAnimation2.Start;
          Lay_listview.Visible := true;
      // e um layout criado com os campos para digitacao
     // Carrega minha Query com um filtro sobre o nome e o like faz buscas
    // O UpperCase , faz o campo ficar maiusculo
   // QuoTedStr => pega o nome dentro do edit
  // Vou fazer uma busca na minha Query e listar  na LIST_VIEW
    pp:=TThread.CreateAnonymousThread(procedure
        begin
          DM.tab_nomeF.Filtered:=False;
          DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+UpperCase(Edit10.Text)+'%');
          DM.tab_nomeF.Filtered:=True;
          DM.tab_nomeF.Open;
          DM.tab_nomeF.First;
          DM.RESTRequest1.Execute;
          TThread.Synchronize(nil, procedure
            var
             i:integer;
            begin
              i:=220;
            while NOT DM.tab_nomeF.Eof do
                  begin
                   AddLancamentosListView(ListView1,
                   DM.tab_nomeF.FieldByName('id').AsInteger,
                   DM.tab_nomeF.FieldByName('nome').AsString);
                   DM.tab_nomeF.Next;
                   i:=i+50;
                   RoundRect3.Margins.Top:=i;
                  end;

            end);
        end);
  pp.OnTerminate := ThreadLoginTerminate; // depois que passa a thread
  pp.Start;
  // depois de listar, vou buscar o item escolhido
  // se a listview1 estiver com 0 , e porque nao achou nada
  // Objetivo deste bloco e mudar o valor de ALTERAR
  // verifico se tem algum item no list_view , caso nao tenha
  // desabilito o layout e abro a digitacao  [abre_digitacao]
  // Encontrei nomes, ao escolher um, sou jogado para o ListView1ItemClick
  // onde o sistema aponta o nome que eu cliquei
  // Mesmo encontrando, digito um nome diferente e
  // abandono a lista e entro na digitacao x=2

end;





  //====================//
 //     LIST_VIEW      //
//====================//
procedure TInicial.AddLancamentosListView(listview: TListView; id :integer;nome:string);
var
txt : TListItemText;
begin
    with Listview1.Items.Add  do
    begin
     TagString := IntToStr(id);
     TListItemText(Objects.FindDrawable('Text2')).Text := TagString;
     TListItemText(Objects.FindDrawable('Text1')).Text := nome;
    end;
end;




  //------------------//
 // TERMINATE Thread //
//------------------//
procedure  TInicial.ThreadLoginTerminate(Sender: TObject);
begin

  if Sender is TThread then
    begin
     if Assigned(TThread(Sender).FatalException) then
      begin
       showmessage(Exception(TThread(sender).FatalException).Message);
       exit;
      end;
    end;
    RoundRect3.Visible:=false;
 if (ListView1.ItemCount=0) or (Alterar=2)   then // se dentro da lista = 0 incluir // o alterar=2 em caso de repassagem
    begin
      Alterar:=1;
      Lay_listview.Visible:=false; // nao achou nada, fecha janela (lay_listiview)
      abre_digitacao; // DIGITAR OS DADOS PARA INCLUSAO
      incluir;
    end
    else
    begin
       Alterar:=2; // ja passei aqui, e nao quero a lista
    end;
 end;





end.
