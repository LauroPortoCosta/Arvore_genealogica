unit arvore_dados;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.StdCtrls, FMX.ListView, FMX.Ani, FMX.Objects, FMX.Controls.Presentation,
  FMX.Edit, FMX.Layouts;

type
  Tdados_ent = class(TForm)
    Layout2: TLayout;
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
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    Image2: TImage;
    Image1: TImage;
    Label5: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Layout1: TLayout;
    Rectangle2: TRectangle;
    Layout6: TLayout;
    Line1: TLine;
    procedure Image3Click(Sender: TObject);
    procedure ListView1ItemClick(const Sender: TObject;
      const AItem: TListViewItem);
    procedure Image2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure AddLancamentosListView(listview: TListView; id: integer;
      nome: string);
    procedure ThreadLoginTerminate(Sender: TObject);
    procedure animacao;
    procedure abre_digitacao;
    procedure carrega;
    { Private declarations }
  public
    { Public declarations }
   quem_sou : string  ;   // define quem escolhi na listi_view
   Alterar  : integer ;  // vai indicar se vou alterar ou incluir // Alterar=2 estou alterando
   z        : integer ;  // conta quantos registros tem dentro do arquivo   RODA
//  quem_sou  : string  ;   // define quem escolhi na listi_view
 end;

var
  dados_ent: Tdados_ent;

implementation

{$R *.fmx}

uses arvore_dm, arvore5_Unit1, arvore2_Unit1, arvore4_Unit1, arvore5_rel2,
  arvore3_Unit1, arvore_menu;






  //====================//
 //     AMPULHETA      //
//====================//
procedure Tdados_ent.Image2Click(Sender: TObject);
begin

  if not Assigned(menu) then                                                    // pergunta se o programa ja existe, se nao cria
     Application.CreateForm(Tmenu, menu);                                       // cria o formulario
     Application.MainForm := menu       ;                                       // informa que o programa MENU se tornou o principal
     //FreeAndNil(dados_ent)            ;
     dados_ent.Close                    ;
     menu.Show                          ;
end;

procedure Tdados_ent.Image3Click(Sender: TObject);
var
 pp:TThread;
begin
          ListView1.Items.Clear;
          animacao;
          RoundRect3.Margins.Top:=220;
          FloatAnimation2.Start;
          Lay_listview.Visible := true;
    pp:=TThread.CreateAnonymousThread(procedure
        var
        nomeX:string;
        begin
          nomeX:= Trim(Edit10.Text);
          DM.tab_nomeF.Filtered:=False;
          DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+UpperCase(nomeX)+'%');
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
end;






  //====================//
 //  ACHEI NA LISTA    //
//====================//
procedure Tdados_ent.ListView1ItemClick(const Sender: TObject;
  const AItem: TListViewItem);
begin
   if Alterar < 3  then
      begin
        quem_sou := AItem.TagString;                           // recebe o numero que cliquei na lista
        z:=StrToInt(quem_sou);
        Lay_listview.Visible := false;                       // encerra a list_view
        Edit10.Text:=TModeliArvore.New.numero_id(quem_sou) ;
        abre_digitacao;                                     // vou para digitacao com ALTERAR
     end;
end;






//====================//
 //     LIST_VIEW      //
//====================//
procedure Tdados_ent.AddLancamentosListView(listview: TListView; id :integer;nome:string);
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


procedure  Tdados_ent.ThreadLoginTerminate(Sender: TObject);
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
//**      abre_digitacao; // DIGITAR OS DADOS PARA INCLUSAO
//**      incluir;
    end
    else
    begin
       Alterar:=2; // ja passei aqui, e nao quero a lista
    end;
 end;






  //-------------------//
 //  A N I M A C A O  //
//-------------------//
procedure Tdados_ent.animacao;
begin
try
    Arc1.Visible:=True;
    AnimationArc.Start;
    RoundRect3.Visible:=true;
    AnimationLarg.Inverse := false;
    AnimationLarg.Start;
    lbl_arc.AnimateFloat('Opacity', 0, 0.4);
     finally

     end;
end;





//======================================//
//  ABRE      D I G I T A C A O        //
//====================================//
procedure Tdados_ent.abre_digitacao;   // ver => ListView1ItemClick
 begin
   Image3.Visible:=false       ;
   Image2.Visible:=false       ;
   SpeedButton1.Visible:=false ;
   SpeedButton2.Visible:=false ;

   Rectangle1.Visible := true  ; // digitacao
   DM.RESTRequest1.Execute     ; //
   DM.tab_nomeF.Open           ;
   DM.tab_nomeF.First          ;
  while Not DM.tab_nomeF.Eof do   // faco uma nova consulta porque so tenho o nome
       begin
       if DM.tab_nomeFnome.Value = Edit10.Text then
          Begin
            Alterar:=2;             // vai indicar para o sistema que estou alterando
            carrega   ;            // Joga tudo do BANCO para os Edits
          End;                     // !!! ATENCAO !!! SE FOR COLOCAR TABELA CLOSE NO ARVORE3,UNIT VAI DAR ERRO
            DM.tab_nomeF.Next;
       end;
            Edit_nome.Text := Edit10.Text;
    if Alterar <> 2 then   // o valor <> e para INCLUIR
       begin
       end;
 end;



//         C A R E G A
// ----------------------------------
//  Do banco de  DADOS  para  o  EDIT
//  Transforma o numero pai... em nome
// ----------------------------------
procedure Tdados_ent.carrega; // Ver => abre_digitacao
var
x,y,z:string;
begin
  Edit_conjuge.Text     := DM.tab_nomeFsconjuge.Value   ;
  Edit_mae.Text         := DM.tab_nomeFsmae.Value       ;
  Edit_pai.Text         := DM.tab_nomeFspai.Value       ;
  Edit_profissao.Text   := DM.tab_nomeFprofissao.Value  ;
  Edit_url.Text         := DM.tab_nomeFurl.Value        ;
  Edit_sangue.Text      := DM.tab_nomeFsangue.Value     ;
  Edit_nome.Text        := DM.tab_nomeFnome.Value       ;
  Edit_tronco.Text      := DM.tab_nomeFtronco.Value     ;
  Edit_cid_nasc.Text    := DM.tab_nomeFcidade.Value     ;
  Edit_localmorte.Text  := DM.tab_nomeFlocalmorte.Value ;
  Edit_causamorte.Text  := DM.tab_nomeFcausamorte.Value ;
  Edit_nascimento.Text  := DM.tab_nomeFnascimento.Value ;
  Edit_falecimento.Text := DM.tab_nomeFfalecimento.Value;
  // se o campo Edit pai,mae,conjuge  estiver vazio '' ... MAS tenho o codigo Tmae e Tpai
  if Edit_mae.Text    = '' then Edit_mae.Text     := TModeliArvore.New.spai(DM.tab_nomeFTmae.Value);
  if Edit_pai.Text    = '' then Edit_pai.Text     := TModeliArvore.New.spai(DM.tab_nomeFTpai.Value);
  if Edit_conjuge.Text= '' then Edit_conjuge.Text := TModeliArvore.New.spai(DM.tab_nomeFTconjuge.Value);
end;



procedure Tdados_ent.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Edit10.Text          :=' '   ;
   ListView1.Items.Clear;
   Rectangle1.Visible   := false;
   SpeedButton1.Visible := true ;
   SpeedButton2.Visible := true ;
   Image3.Visible       := true ;
   FloatAnimation2.Start        ;
   Image2.Visible       := true ;
end;


end.
