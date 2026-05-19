unit arvore_entrada;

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
  FMX.DateTimeCtrls;



type
  Tentrada = class(TForm)
    Layout2: TLayout;
    Edit_nome       : TEdit;
    Edit_nascimento : TEdit;
    Edit_falecimento: TEdit;
    Edit_tronco     : TEdit;
    Edit_pai        : TEdit;
    Edit_mae        : TEdit;
    Edit_conjuge    : TEdit;
    Edit_sangue     : TEdit;
    Edit_profissao  : TEdit;
    Edit_url        : TEdit;
    Edit_cid_nasc   : TEdit;
    Edit_localmorte : TEdit;
    Edit_causamorte : TEdit;
    L1_nome         : TLabel;
    L2_nascimento   : TLabel;
    L3_falecimento  : TLabel;
    L4_tronco       : TLabel;
    L5_pai          : TLabel;
    L6_mae          : TLabel;
    L7_conjuge      : TLabel;
    L8_sangue       : TLabel;
    L10_profissao   : TLabel;
    L11_url         : TLabel;
    Label17         : TLabel;
    Rectangle2      : TRectangle;
    Layout1: TLayout;
    Rectangle1: TRectangle;
    Rectangle3: TRectangle;
    Edit10: TEdit;
    Label1: TLabel;
    Button2: TButton;
    Image2: TImage;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Lay_listview: TLayout;
    ListView1: TListView;
    Image3: TImage;
    Button1: TButton;
    Image4: TImage;
    Image5: TImage;
    Layout3: TLayout;
    Layout4: TLayout;
    Layout5: TLayout;
    FloatAnimation2: TFloatAnimation;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    Lay_rodape: TLayout;
    Rectangle4: TRectangle;
    Image6: TImage;
    SpeedButton1: TSpeedButton;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure ListView1ItemClick(const Sender: TObject;
      const AItem: TListViewItem);
    procedure Image3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure Edit10CanFocus(Sender: TObject; var ACanFocus: Boolean);
    procedure Edit10Change(Sender: TObject);
    procedure Edit10Resize(Sender: TObject);
    procedure Edit_paiChange(Sender: TObject);
    procedure Edit_paiResize(Sender: TObject);
    procedure Edit_maeResize(Sender: TObject);
    procedure Edit_maeChange(Sender: TObject);
    procedure Edit_conjugeChange(Sender: TObject);
    procedure Edit_conjugeResize(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    private
    procedure AddLancamentosListView(listview: TListView; id: integer;
      nome: string);
    procedure abre_digitacao;
    procedure alteracao2;
    procedure carrega;
    procedure incluir;
    procedure lateral(Sender: TObject);
    procedure carrega2;
    procedure grava(Sender: TObject);
    procedure conta;
    procedure ThreadLoginTerminate(Sender: TObject);
    procedure animacao;
    procedure grava2;
    procedure retorno;
    { Private declarations }
  public
    { Public declarations }
  quem_sou : string  ;   // define quem escolhi na listi_view
  Alterar  : integer ;  // vai indicar se vou alterar ou incluir // Alterar=2 estou alterando
  z        : integer ;  // conta quantos registros tem dentro do arquivo   RODA
  y1,y2,y3 : string ;
  g1,g2,g3 : string ;  // serve para mandar para dentro da URL o spai, smae, sconjuge ... esta dentro do carrega
  end;
var
  entrada: Tentrada;
implementation
{$R *.fmx}
uses arvore3_Unit1,arvore_dm, arvore_menu;
  //================================//
 //   AMPULETA DE CONSULTA NOME    //
//================================//
procedure Tentrada.Image3Click(Sender: TObject);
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




//============================================//
//                ACHEI NA LISTA              //
//============================================//
procedure Tentrada.ListView1ItemClick(const Sender: TObject;
  const AItem: TListViewItem);
begin
   if Alterar < 3  then
      begin
        quem_sou := AItem.TagString;                           // recebe o numero que cliquei na lista
        Edit10.Text:= TModeliArvore.New.numero_id(quem_sou);  // transforma o numero em nome
        z:=StrToInt(quem_sou);
        Lay_listview.Visible := false;                       // encerra a list_view
        showmessage('Voce escolheu : '+Edit10.Text);
        abre_digitacao;                                     // vou para digitacao com ALTERAR
      end;

//============================================//
// TESTA SE PAI MAE E CONJUGE ESTA CADASTRADO //
//============================================//
  if Alterar = 4 then
     begin
//showmessage('ola ...... alterar 4 ;..... ');

       quem_sou := AItem.TagString;  // recebe o numero que cliquei na lista
       Edit_mae.Text:= TModeliArvore.New.spai(quem_sou);  // transforma o numero em nome
       Lay_listview.Visible := false; // encerra a list_view
       Rectangle3.Visible := false;
       Rectangle1.Visible := true;
     end;
  if Alterar = 5 then
     begin
       quem_sou := AItem.TagString;  // recebe o numero que cliquei na lista
       Edit_conjuge.Text:= TModeliArvore.New.spai((quem_sou));  // transforma o numero em nome
       Lay_listview.Visible := false; // encerra a list_view
       Rectangle3.Visible := false;
       Rectangle1.Visible := true;
     end;
  if Alterar = 6 then
     begin
      quem_sou := AItem.TagString;  // recebe o numero que cliquei na lista
      Edit_pai.Text:= TModeliArvore.New.spai((quem_sou));  // transforma o numero em nome
      Lay_listview.Visible := false; // encerra a list_view
      Rectangle3.Visible := false;
      Rectangle1.Visible := true;
     end;
end;




//======================================//
//  ABRE      D I G I T A C A O        //
//====================================//
procedure Tentrada.abre_digitacao;   // ver => ListView1ItemClick
 begin
   Rectangle3.Visible := false; // retangulo da pesquisa
   Rectangle1.Visible := true; // digitacao
   DM.RESTRequest1.Execute;  //
   DM.tab_nomeF.Open;
   DM.tab_nomeF.First;
  while Not DM.tab_nomeF.Eof do   // faco uma nova consulta porque so tenho o nome
       begin
       if DM.tab_nomeFnome.Value = Edit10.Text then
          Begin
            Button1.Visible:= true ; // Button1 = BOTAO_alterar
            Alterar:=2;             // vai indicar para o sistema que estou alterando
            carrega;               // Joga tudo do BANCO para os Edits
          End;                     // !!! ATENCAO !!! SE FOR COLOCAR TABELA CLOSE NO ARVORE3,UNIT VAI DAR ERRO
            DM.tab_nomeF.Next;
       end;
            Edit_nome.Text := Edit10.Text;
    if Alterar <> 2 then   // o valor <> e para INCLUIR
       begin
            Button2.Visible:= true  ;  //incluir
            Button1.Visible:= false ; // alterar
       end;
 end;



//         C A R E G A
// ----------------------------------
//  Do banco de  DADOS  para  o  EDIT
//  Transforma o numero pai... em nome
// ----------------------------------
procedure Tentrada.carrega; // Ver => abre_digitacao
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




  //====================//
 //  IMAGEM DA SETA    //
//====================//
procedure Tentrada.Image4Click(Sender: TObject);
begin //  >  BOTAO DA MAE
  Alterar:=4;
  lateral(Sender);
end;
procedure Tentrada.Image5Click(Sender: TObject);
begin  //  > BOTAO conjuge
  Alterar:=5;
  lateral(Sender);
end;
procedure Tentrada.Image6Click(Sender: TObject);
begin // > BOTAO Pai
  Alterar:=6;
  lateral(Sender);
end;



  //====================//
 //     LIST_VIEW      //
//====================//
procedure Tentrada.AddLancamentosListView(listview: TListView; id :integer;nome:string);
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




   //-------------*****-//
  // INCLUSAO  BOTAO 2 //
 //------------*****--//
procedure Tentrada.Button2Click(Sender: TObject);
 begin
 try
   grava2;
 finally
   close;
 end;
 end;


  //--------------//
 //   INCLUIR    //
//--------------//
procedure Tentrada.incluir;
begin
   Rectangle3.Visible := false       ;     // pesquisar
   Rectangle1.Visible := true        ;    // tela de digitar
   Edit_nome.Text     := Edit10.Text ;   // nome
   Button2.Visible    := true        ;  // incluir
   Button1.Visible    := false       ; // alterar
end;



  //-------------------//
 //    ALTERACAO  1   //
//-------------------//
procedure Tentrada.Button1Click(Sender: TObject);
begin
Alterar:=2;
alteracao2; //
grava(Sender);
close;
end;



  //--------------//
 // ALTERACAO 2  //
//--------------//
procedure Tentrada.alteracao2; // Ver => Button1
begin
  DM.tab_nomeF.Open;
  DM.tab_nomeF.First;
    while not DM.tab_nomeF.Eof  do
    begin
      if DM.tab_nomeFnome.Value = Edit_nome.Text then
      begin
        DM.tab_nomeF.Edit;
        carrega2; // Transfere Edit.text para BANCO   + PAI +MAE +CONJ
      end;
      DM.tab_nomeF.Next;
    end;
end;




  //--------------//
 // CARREGA  2   //
//--------------//
procedure Tentrada.carrega2; // Ver => inclusao3, alteracao2
var
 ypai,ymae,ycon : string;
 begin

    DM.tab_nomeFnome.Value        := Edit_nome.Text      ;
    DM.tab_nomeFprofissao.Value   := Edit_profissao.Text ;
    DM.tab_nomeFurl.Value         := Edit_url.Text       ;
    DM.tab_nomeFsangue.Value      := Edit_sangue.Text    ;
    DM.tab_nomeFtronco.Value      := Edit_tronco.Text    ;
    DM.tab_nomeFcidade.Value      := Edit_cid_nasc.Text  ;
    DM.tab_nomeFLOCALMORTE.Value  := Edit_localmorte.Text;
    DM.tab_nomeFcausamorte.Value  := Edit_causamorte.Text;
    DM.tab_nomeFnascimento.Value  := Edit_nascimento.Text;
    DM.tab_nomeFfalecimento.Value := Edit_falecimento.Text;

 // vou consultar se o que esta no meu Edit: pai,mae,conjuge (texto) tem
 // referencia dentro do BANCO DE DADOS com Tpai,Tmae,Tconjuge (numero)

    if Edit_pai.Text <> ''  then
          begin // recebeu o nome do pai e transformou em numero
            ypai :=TModeliArvore.New.converteZ(Edit_pai.Text) ;
            DM.tab_nomeFTpai.Value := ypai ;
          end;

    if Edit_mae.Text <> ''  then
          begin
             ymae:= TModeliArvore.New.converteZ(Edit_mae.Text)  ;
             DM.tab_nomeFTmae.Value :=  ymae ;
          end;

    if Edit_conjuge.Text <> ''  then
          begin
             ycon :=TModeliArvore.New.converteZ(Edit_conjuge.Text);
             DM.tab_nomeFTconjuge.Value  :=  ycon                 ;
          end;
//------------------------------------------------------------------------//
//  CASO TENHO O NUMERO CADASTRADO,       numero => nome
//------------------------------------------------------------------------//
    if (DM.tab_nomeFTpai.Value <> '') and ( Edit_pai.Text = '') then
          begin
            Edit_pai.Text :=TModeliArvore.New.spai(DM.tab_nomeFTpai.Value) ;
            DM.tab_nomeFspai.Value := Edit_pai.Text ;
          end;
    if (DM.tab_nomeFTmae.Value <> '') and ( Edit_mae.Text = '') then
          begin
            Edit_mae.Text :=TModeliArvore.New.spai(DM.tab_nomeFTmae.Value) ;
            DM.tab_nomeFsmae.Value := Edit_mae.Text ;
          end;
    if (DM.tab_nomeFTconjuge.Value <> '') and ( Edit_conjuge.Text = '') then
          begin
            Edit_conjuge.Text :=TModeliArvore.New.spai(DM.tab_nomeFTconjuge.Value) ;
            DM.tab_nomeFsconjuge.Value := Edit_conjuge.Text ;
          end;
 end;




//============================================//
//           L A T E R A L                    //
//============================================//
procedure Tentrada.lateral(Sender: TObject);
var
lateral2:string;
 begin

    ListView1.Items.Clear;

    if Alterar=4 then  lateral2 := Edit_mae.Text;
    if Alterar=5 then  lateral2 := Edit_conjuge.Text;
    if Alterar=6 then  lateral2 := Edit_pai.Text;

    Rectangle1.Visible := False;                                                 // e um layout criado com os campos para digitacao
    Lay_listview.Visible := true;                                                 // e um layout criado com os campos para digitacao

    DM.tab_nomeF.Filtered:=False;                                                 // Carrega minha Query com um filtro sobre o nome e o like faz buscas
    DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+lateral2+'%');                //  QuoTedStr => pega o nome dentro do edit
    DM.tab_nomeF.Filtered:=True;
    DM.tab_nomeF.Open;
    DM.tab_nomeF.First;
//    DM.RESTRequest1.Execute;

      while NOT DM.tab_nomeF.Eof do // Vou fazer uma busca na minha Query e listar  na LIST_VIEW
         begin
          AddLancamentosListView(ListView1,
          DM.tab_nomeF.FieldByName('id').AsInteger,
          DM.tab_nomeF.FieldByName('nome').AsString);
          DM.tab_nomeF.Next;
         end;
         if ListView1.ItemCount=0 then
         begin
          showmessage(' Nao existe na LISTA ');
          Lay_listview.Visible:=false;
          Rectangle1.Visible:=true;
         end;
 end;




procedure Tentrada.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    entrada.Close;
end;

procedure Tentrada.FormCreate(Sender: TObject);
begin
  Button2.Visible:= false;
end;



procedure Tentrada.Image2Click(Sender: TObject);
begin
close;
 end;




    //-------------------//
   //   G R A V A 2     //
  //                   //
 // A L T E R A C A O //
//-------------------//
procedure Tentrada.grava(Sender: TObject);
var
 cc  :string ;
 xx  :string ;
 z1  :string ;
 pai :string ;
 mae :string ;
 conj:string ;
begin
try
pai := TModeliArvore.New.converteZ(Edit_pai.Text);
mae := TModeliArvore.New.converteZ(Edit_mae.Text);
conj:= TModeliArvore.New.converteZ(Edit_conjuge.Text);
// No estudo ficou registrado que o z e recebido no inicio do processo
// e as variaveis z1 e quem sou , ficam alteradas e faz o sistema ficar ineficiente

// z1:=DM.tab_nomeFid.Value;
// if z1='' then  z1:=quem_sou;
// showmessage('valor de z1[ '+z1+' ] valor de quem sou [' +quem_sou+'] z '+IntToStr(z));

 z1:=IntToStr(z);
 DM.RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_arvore/nomes/'+z1+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
 DM.RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
 DM.RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
 DM.RESTRequest1.Params.AddItem;                                                     // adiciona item
 DM.RESTRequest1.Params.Items[0].name  := 'param';                                   // item = param
 cc:= '{"causamorte":"'+Edit_causamorte.Text+'","cidade":"'+Edit_cid_nasc.Text+'","falecimento":"' +Edit_falecimento.Text+'","id":"'+z1+'","localmorte":"'+Edit_localmorte.Text+'","nascimento":"'+Edit_nascimento.Text+'","nome":"'+Edit_nome.Text+'","profissao":"'+Edit_profissao.Text+'","sangue":"'+Edit_sangue.Text+'","statusx":"s","tronco":"'+Edit_tronco.Text+'","url":"'+Edit_url.Text+'","smae":"'+Edit_mae.Text+'","spai":"'+Edit_pai.Text+'","sconjuge":"'+Edit_conjuge.Text+'","obs":" nao incrementado","Tmae":"'+mae+'","Tpai":"'+pai+'","Tconjuge":"'+conj+'"}';
 DM.RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
 DM.RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
 DM.RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
 DM.RESTRequest1.Execute;
 showmessage('registro enviado');
   finally
   close;
end;



end;

  //-----------------//
 //  C O N T A      //
//-----------------//
procedure Tentrada.conta;
begin
  z:=0;
  DM.RESTRequest2.Execute;
  DM.tab_filtro.Open;
  DM.tab_filtro.First;
  while Not DM.tab_filtro.Eof do
        begin
          z:=z+1;

          if Edit10.Text = DM.tab_filtronome.Value then  showmessage( 'voce tem um homonimo');

          DM.tab_filtro.Next;
        end;
 end;




  //-----------------//
 //  MAIUSCULO      //
//-----------------//
procedure Tentrada.Edit10CanFocus(Sender: TObject; var ACanFocus: Boolean);
begin
 Edit10.Text := UpperCase( Edit10.Text)                ;
 FloatAnimation2.Start                                 ;
end                                                    ;
procedure Tentrada.Edit10Change(Sender: TObject)       ;
begin
     Edit10.Text := UpperCase( Edit10.Text)            ;
end                                                    ;
procedure Tentrada.Edit10Resize(Sender: TObject)       ;
begin
     Edit10.Text := UpperCase( Edit10.Text)            ;
end                                                    ;
procedure Tentrada.Edit_conjugeChange(Sender: TObject );
begin
     Edit_conjuge.Text := UpperCase( Edit_conjuge.Text);
end                                                    ;
procedure Tentrada.Edit_conjugeResize(Sender: TObject) ;
begin
     Edit_conjuge.Text := UpperCase( Edit_conjuge.Text);
end                                                    ;
procedure Tentrada.Edit_maeChange(Sender: TObject)     ;
begin
     Edit_mae.Text := UpperCase( Edit_mae.Text)        ;
end                                                    ;
procedure Tentrada.Edit_maeResize(Sender: TObject)     ;
begin
     Edit_mae.Text := UpperCase( Edit_mae.Text)        ;
end                                                    ;
procedure Tentrada.Edit_paiChange(Sender: TObject)     ;
begin
     Edit_pai.Text := UpperCase( Edit_pai.Text)        ;
end                                                    ;
procedure Tentrada.Edit_paiResize(Sender: TObject)     ;
begin
     Edit_pai.Text := UpperCase( Edit_pai.Text)        ;
end                                                    ;

  //------------------//
 // TERMINATE Thread //
//------------------//
procedure Tentrada.ThreadLoginTerminate(Sender: TObject);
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




  //-------------------//
 //  A N I M A C A O  //
//-------------------//
procedure Tentrada.animacao;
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




    //------------------//
   //  G R A V A 2     //
  //                  //
 // I N C L U S A O  //
//------------------//
procedure Tentrada.grava2;
var
 cc:string;
 xx:string;
 z1:string;
 pai,mae,conj:string;
 begin
   conta; // gera o numero do ID
   z1:=IntToStr(z);
   pai := TModeliArvore.New.converteZ(Edit_pai.Text);
   mae := TModeliArvore.New.converteZ(Edit_mae.Text);
   conj:= TModeliArvore.New.converteZ(Edit_conjuge.Text);
   DM.RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_arvore/nomes/'+z1+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
   DM.RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
   DM.RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
   DM.RESTRequest1.Params.AddItem;                                                     // adiciona item
   DM.RESTRequest1.Params.Items[0].name  := 'param';                                   // item = param
   cc:= '{"causamorte":"'+Edit_causamorte.Text+'","cidade":"'+Edit_cid_nasc.Text+'","falecimento":"' +Edit_falecimento.Text+'","id":"'+z1+'","localmorte":"'+Edit_localmorte.Text+'","nascimento":"'+Edit_nascimento.Text+'","nome":"'+Edit_nome.Text+'","profissao":"'+Edit_profissao.Text+'","sangue":"'+Edit_sangue.Text+'","statusx":"s","tronco":"'+Edit_tronco.Text+'","url":"'+Edit_url.Text+'","smae":"'+Edit_mae.Text+'","spai":"'+Edit_pai.Text+'","sconjuge":"'+Edit_conjuge.Text+'","obs":" nao incrementado","Tmae":"'+mae+'","Tpai":"'+pai+'","Tconjuge":"'+conj+'"}';
   DM.RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
   DM.RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
   DM.RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
   DM.RESTRequest1.Execute;
   showmessage('registro enviado');

// Este bloco testa se o (PAI, MAE, e CONJUGE) ainda nao foi GERADO
     if pai ='' then
     begin
     showmessage('pai nao esta gravado');
     if Edit_pai.Text <> '' then
     begin
     Edit_nome.Text := Edit_pai.Text;
     retorno;
     end;
     end;
     if mae ='' then
     begin
     showmessage('mae nao esta gravado');
     if Edit_mae.Text <> '' then
     begin
     Edit_nome.Text := Edit_mae.Text;
     retorno;
     end;
     end;
     if conj ='' then
     begin
     showmessage('conjuge nao esta gravado');
     if Edit_conjuge.Text <> '' then
     begin
     Edit_nome.Text := Edit_conjuge.Text;
     retorno;
     end;
     end;

  close;
 end;





  //-----------------//
 //  G R A V A 2    //
//-----------------//
{ A finalidade do RETORNO , e que ele serve para
  gravar o nome do pai, mae, ou conjuge.
  A geracao e simples, so o nome e o id , e no momento,
  ele nao faz a assossiacao automatica,}

procedure Tentrada.retorno;
var
 cc:string;
 z1:string;
 begin
     try
      conta;
      z1:=IntToStr(z);
      DM.RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_arvore/nomes/'+z1+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
      DM.RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
      DM.RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
      DM.RESTRequest1.Params.AddItem;                                                     // adiciona item
      DM.RESTRequest1.Params.Items[0].name  := 'param';                                   // item = param
      cc:= '{"id":"'+z1+'","nome":"'+Edit_nome.Text+'"}';
      DM.RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
      DM.RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
      DM.RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
      DM.RESTRequest1.Execute;
      finally
     end;
 end;



end.

