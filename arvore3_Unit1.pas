unit arvore3_Unit1;

interface

uses
  arvore2_Unit1;

type

TModeliArvore=Class(TInterfacedObject,iArvore)
 private
    Fdmae   : string ;
    Fdpai   : string ;

    Fnome   : string ;
    Fpai    : string;
    Fmae    : string;


     function pai ( Value : string ): iArvore ;
     function mae ( Value : string ): iArvore ;
     function fil ( Value : string ): iArvore ;
     function spai( Value : string ): string  ;
     function smae( Value : string ): string  ;
     function sfil( Value : string ): string  ;
     function converte(Value:string ): string ;
     function converteZ(Value:string): string;
     function cadastro(Value:string): string ;
     function numero_id(Value:string): string  ;

 public
 Fid_nome: string;
 constructor create;
 destructor  destroy; override;
 class function New : iArvore;
End;

implementation

{ TModeliArvore }

uses arvore_dm;




function TModeliArvore.cadastro(Value: string): string;
 begin
    DM.RESTRequest2.Execute;
    Result:='LAURO';
 end;



// CONVERTE NOME EM ID
function TModeliArvore.converte(Value: string): string;
var
x: integer;
 begin
    x:=0;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
    begin
           if DM.tab_filtro.FieldByName('nome').AsString = Value  then
              begin
                 result:= DM.tab_filtro.FieldByName('id').AsString ;
                 x:=1;
              end;
              DM.tab_filtro.next;
    end;
  if x=0  then Result:='';
 end;



 constructor TModeliArvore.create;
begin
    DM.RESTRequest2.Execute;

end;



destructor TModeliArvore.destroy;
begin

  inherited;
end;


//01//
function TModeliArvore.fil(Value: string): iArvore;
begin
result:=self;
Fid_nome:=Value;
end;


//02//
function TModeliArvore.mae(Value: string): iArvore;
begin
result:=self;
Fmae:=Value;

end;



class function TModeliArvore.New: iArvore;
begin
Result :=Self.create;
end;


function TModeliArvore.numero_id(Value: string): string;
var
x:integer;
begin
    x:=0;
    DM.RESTRequest2.Execute;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
        while Not DM.tab_filtro.Eof do
          begin
                if DM.tab_filtroid.Value = Value then
                begin
                   Result:=DM.tab_filtro.FieldByName('nome').AsString;
                   x:=1;
                end;
           DM.tab_filtro.Next;
          end;
  if x=0  then Result:='';
end;





//03//
function TModeliArvore.pai(Value: string): iArvore;
begin
result:=self;
Fpai:=Value;

end;


// LANCADO O ID  o sistema traz O NUMERO DA PAI  ( codigo e codigo )
function TModeliArvore.sfil(Value : string): string;
begin
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
    begin
         if   DM.tab_filtro.FieldByName('id').AsString = Value  then
           begin
              result:= DM.tab_filtro.FieldByName('Tpai').AsString ;
           end
           else
           begin
             Result:='';
           end;

       DM.tab_nomeF.next;
    end;
end;




// LANCADO O ID  o sistema traz O NUMERO DA MAE
function TModeliArvore.smae(Value: string): string;
var
x:integer;
begin
    x:=0;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
        while Not DM.tab_filtro.Eof do
          begin
                  if DM.tab_filtro.FieldByName('id').AsString = Value  then
                begin
                   Result:=DM.tab_filtro.FieldByName('Tmae').AsString;
                   x:=1;
                end;
           DM.tab_filtro.Next;
          end;
  if x=0  then Result:='';
 end;

// LANCADO O ID o sistema traz O NOME
function TModeliArvore.spai(Value: string): string;
var
x:integer;
begin
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
    begin
         if   DM.tab_filtro.FieldByName('id').AsString = Value  then
           begin
              Result:=DM.tab_filtro.FieldByName('nome').AsString;
             x:=1;
           end;
       DM.tab_filtro.next;
    end;
  if x=0  then Result:='';
end;





//  NOME => ID , voce manda o nome, e o sistema traz o  ID
function TModeliArvore.converteZ(Value: string): string;
var
x: integer;
 begin
    x:=0;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
    begin
      if DM.tab_filtro.FieldByName('nome').AsString = Value  then
         begin
            result:= DM.tab_filtro.FieldByName('id').AsString  ;
            x:=1;
         end;

    DM.tab_filtro.next;
    end;

 if x=0 then  result:='';
 end;




end.
