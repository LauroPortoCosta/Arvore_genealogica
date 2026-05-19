unit arvore_plataforma;

interface

uses
  System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Objects, FMX.Layouts,
  FMX.Memo.Types, FMX.ScrollBox, FMX.Memo,
  System.SysUtils,
  System.Generics.Collections;

type
  Tplataforma = class(TForm)
    Lay_cabecalho: TLayout;
    Lay_central: TLayout;
    Lay_rodape: TLayout;
    Rectangle1: TRectangle;
    Button1: TButton;
    Memo1: TMemo;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  plataforma: Tplataforma;

implementation

{$R *.fmx}

uses arvore_roda, arvore_roda2, arvore_dm, arvore5_rel2;

procedure Tplataforma.Button1Click(Sender: TObject);
var
  roda2  : Troda2  ; // var : roda2 / class Troda2 / arquivo arvore_roda2 / FLista2_id , Fid2 , Fregistro2
  roda1  : Troda   ; // var : roda1 / class Troda / arquivo arvore_roda /  Lista1_item : TObjectList<Troda2> , Lista1_id
  x      : string  ; // var : x
  I      : integer ; // var : I

 begin
  try
    roda1 := Troda.Create ;         // instanciado o roda1
    roda1 .Lista1_item.Clear ;    // roda1/Troda/Lista1_item/clear  limpa a lista de items
    roda1 .Lista1_id := 1 ;        // incrementado em roda1/Troda/Lista1_id/integer = 1

    DM.RESTRequest1.Execute;   // executo minha requisicao
    DM.tab_nomeF.Open;        // abro meu arquivo
    DM.tab_nomeF.First;      // trago meu registro dentro do arquivo para o primeiro item

    while Not DM.tab_nomeF.Eof do  // faca em quanto nao for fim do arquivo
          begin
             if DM.tab_nomeFid.Value = '2' then  // se meu ID for 2 entao faca
                begin
{  Quem e Roda1 : uma classe  : do arquivo avore_roda
   O que tem dentro de cless Roda1 : Lista1_item / TObjectList<Troda2> , Lista1_id
   O que e Troda2 dentro da lista : e uma sub lista que esta no arquivo arvore_roda2
   O que faz < AcionarItem > : PROCEDURE do arquivo roda que faz o seguinte
   : pega o pProduto e lanca dentro da Lista1_item
   : FLista1_item[I].id2       := I          ;         // atribuo uma valor e I para a variavel de RODA2 dentro da list1_item = id2
   : FLista1_item[I].Lista2_id := FLista1_id ;        // faco com que o id da lista1 seja o mesmo do id da lista2
   : FLista1_item[I].registro2 := pProduto   ;       // adiciono varios produtos pProduto a lista2
   Quem e registro2  ;
   esta no arquivo ARVORE_RODA2 e faz parte do roda2  : Property registro2 : string  Read  Fregistro2   Write   Fregistro2 ;    }

                 roda1. AcionarItem(DM.tab_nomeFspai.Value)     ; // procedure Troda.AcionarItem(pProduto: string);
                 roda1. AcionarItem(DM.tab_nomeFsmae.Value)     ; //  FLista1_item[I].registro2 := pProduto   ;       // adiciono varios produtos pProduto a lista2
                 roda1. AcionarItem(DM.tab_nomeFsconjuge.Value) ; // roda 1 p=> roda2  registro2
                 roda1. AcionarItem(DM.tab_nomeFnome.Value)     ; // roda 1 p=> roda2  registro2
                 roda1. AcionarItem(DM.tab_nomeFTpai.Value)     ; // roda 1 p=> roda2  registro2
                 roda1. AcionarItem(DM.tab_nomeFTmae.Value)     ; // roda 1 p=> roda2  registro2
                 roda1. AcionarItem(DM.tab_nomeFTconjuge.Value) ; // roda 1 p=> roda2  registro2
                 roda1. AcionarItem(DM.tab_nomeFid.Value)       ; // roda 1 p=> roda2  registro2
                 showmessage(DM.tab_nomeFnome.Value);
                end;
             DM.tab_nomeF.Next;
          end;

//     Recebe um registro de Roda2 dentro da lista de roda1.Lista1_Item
        for roda2 in roda1.Lista1_Item do                       // para cada roda2 dentro da lita do roda1 faca ....
            begin
             Memo1.Lines.Add('id2.:' + IntToStr(roda2.id2));  // conteudo de roda2_id2 ... este e acrescido sequencialmente
             Memo1.Lines.Add('reg :' + roda2.registro2 );    // mostra um registro a cada passagem
             Memo1.Lines.Add(' ');
            end;
      finally
              roda1.Destroy;
      end;
end;




procedure Tplataforma.Button2Click(Sender: TObject);
var
  roda2  : Troda2  ;
  roda1  : Troda   ;
begin

 roda1 := Troda.Create    ;  // instancia a roda1 / class  Troda  -> Lista1_item : TObjectList<Troda2> , Lista1_id
 roda1 .Lista1_item.Clear ;
 roda1 .Lista1_id := 1    ;
 roda1 .lista3('2')       ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
 Memo1 .Lines.Clear       ;


 for roda2 in roda1.Lista1_Item do
    begin
     Memo1.Lines.Add('id2.:' + IntToStr(roda2.id2));  // conteudo de roda2_id2 ... este e acrescido sequencialmente
     Memo1.Lines.Add('reg :' + roda2.registro2 );    // mostra um registro a cada passagem
     Memo1.Lines.Add(' ');
    end;

// neste modelo uso o arvore_roda para tratar a entrada de dados e so me devolver o resultado
// uso uma funcao que devolve uma lita



 end;




procedure Tplataforma.Button3Click(Sender: TObject);
begin
  ShowMessage( 'livre ');
end;




procedure Step(var loop: integer; step: integer);
 begin
  loop := loop + step - 1;
end;





end.



{

 for i := 1 to 1 do begin
     Writeln(i);
     Step(i, 2);
 end;



