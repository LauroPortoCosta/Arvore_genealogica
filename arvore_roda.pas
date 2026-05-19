unit arvore_roda;

interface

 uses
  System.Types, System.UITypes, System.Classes,
  System.Variants,
  System.SysUtils,
  System.Generics.Collections ,
  arvore_roda2;


 type
    Troda = class
 private
    FLista1_id: integer;
    FLista1_item: TObjectList<Troda2>;

 public
 function lista4(Value: string): Tlist;
 function lista3(Value: string): TObjectList<Troda2>;
 procedure AcionarItem(pProduto: string);
 Property Lista1_id   : integer              Read FLista1_id    Write FLista1_id  ;
 property Lista1_item : TObjectList<Troda2>  read FLista1_item  write FLista1_item;

 constructor Create;
 destructor  Destroy; override;
 end;




implementation


{ Troda }

uses arvore_dm;

constructor Troda.Create;
begin

  FLista1_id   := 0;                                // atribuido 0 para iniciar a variavel lista1_di do RODA
  FLista1_Item := TObjectList<Troda2>.create;       // criado dentro de lista1_item  uma sub derivada contida  RODA2
end;


destructor Troda.Destroy;
begin
  FreeAndNil(FLista1_Item);                         // apago esta lista ,,,,, LISTA1.ITEM
  inherited;
end;


procedure Troda.AcionarItem(pProduto: string);
var
  I : integer;
begin
  FLista1_item.Add(Troda2.Create) ;                   // crio uma lista dentro do [ lista1.item ] que sua composicao esta em RODA2
  I := FLista1_item.Count -1      ;                  // pergunto quantos elemento tem a lista
  FLista1_item[I].id2       := I          ;         // atribuo uma valor e I para a variavel de RODA2 dentro da list1_item = id2
  FLista1_item[I].Lista2_id := FLista1_id ;        // faco com que o id da lista1 seja o mesmo do id da lista2
  FLista1_item[I].registro2 := pProduto   ;       // adiciono varios produtos pProduto a lista2
  end;




function Troda.lista3(Value: string): TObjectList<Troda2>;
var
  I      : integer ;
  roda2  : Troda2  ;
  roda1  : Troda   ;
  x      : integer ;   // transforma ID em numero  -> -> ->  P A I
begin
    x:=0;
    DM.tab_nomeF.Open;
    DM.tab_nomeF.First;
    DM.RESTRequest1.Execute ;

    while Not DM.tab_nomeF.Eof do
          begin
          if DM.tab_nomeFid.Value = Value then
             begin
               x:=2;
               AcionarItem(DM.tab_nomeFspai.Value)     ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFsmae.Value)     ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFsconjuge.Value) ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFnome.Value)     ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFTpai.Value)     ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFTmae.Value)     ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFTconjuge.Value) ; // roda 1 p=> roda2  registro2
               AcionarItem(DM.tab_nomeFid.Value)     ; // roda 1 p=> roda2  registro2
               Result := FLista1_item;
             end;
             DM.tab_nomeF.Next;
          end;
          if x=0 then Result:=nil;
end;



function Troda.lista4(Value: string): Tlist;
var
  roda2  : Troda2  ;
  roda1  : Troda   ;
  x      : integer ;   // transforma ID em numero  -> -> ->  P A I
  baba   : Tlist;
  begin
    x:=0;
    DM.tab_nomeF.Open;
    DM.tab_nomeF.First;
    DM.RESTRequest1.Execute ;
    baba := Tlist.Create;
    baba.Clear;

    while Not DM.tab_nomeF.Eof do
          begin
          if DM.tab_nomeFid.Value = Value then
             begin
               x:=2;
               roda1.AcionarItem(DM.tab_nomeFspai.Value)     ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFsmae.Value)     ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFsconjuge.Value) ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFnome.Value)     ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFTpai.Value)     ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFTmae.Value)     ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFTconjuge.Value) ; // roda 1 p=> roda2  registro2
               roda1.AcionarItem(DM.tab_nomeFid.Value)     ; // roda 1 p=> roda2  registro2
               Result := baba;
             end;
             DM.tab_nomeF.Next;
          end;

          if x=0 then Result:=nil;

end;






end.
