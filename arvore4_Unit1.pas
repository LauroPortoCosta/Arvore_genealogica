unit arvore4_Unit1;

interface

uses
  arvore5_Unit1;


type

TModeliArvore2=Class(TInterfacedObject,iArvore2)
 private
    Fdmae   : string ;
    Fdpai   : string ;
    Fnome   : string ;
    Fpai    : string;
    Fmae    : string;

     function xpai ( Value : string ): iArvore2 ;
     function xmae ( Value : string ): iArvore2 ;
     function xfil ( Value : string ): iArvore2 ;
     function xspai( Value : string ): string  ;
     function xsmae( Value : string ): string  ;
     function xsfil( Value : string ): string  ;


 public
 Xid_nome: string;
 constructor xcreate;
 destructor  destroy; override;
 class function New : iArvore2;
End;

implementation

{ TModeliArvore }

uses arvore_dm;



{ TModeliArvore2 }

destructor TModeliArvore2.destroy;
begin

  inherited;
end;

class function TModeliArvore2.New: iArvore2;
begin
Result :=Self.create;
end;

constructor TModeliArvore2.xcreate;
begin

end;


function TModeliArvore2.xfil(Value: string): iArvore2;
begin
result:=self;
Xid_nome:=Value;
end;

function TModeliArvore2.xmae(Value: string): iArvore2;
begin
result:=self;
Fmae:=Value;

end;

function TModeliArvore2.xpai(Value: string): iArvore2;
begin
result:=self;
Fpai:=Value;
end;



function TModeliArvore2.xsfil(Value: string): string;
begin
    DM.RESTRequest2.Execute;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    result:='lauro';
end;

function TModeliArvore2.xsmae(Value: string): string;
var
x:integer;
begin
    x:=0;   // transforma ID em numero  -> -> ->  M A E
    DM.RESTRequest2.Execute;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
          begin
          if DM.tab_filtroid.Value = Value then
             begin

               Result := DM.tab_filtroTmae.Value;
               x:=2;
             end;
             DM.tab_filtro.Next;
          end;
          if x=0 then Result:='';
end;






function TModeliArvore2.xspai(Value: string): string;
var
x:integer;   // transforma ID em numero  -> -> ->  P A I
begin
    x:=0;
    DM.tab_filtro.Open;
    DM.tab_filtro.First;
    while Not DM.tab_filtro.Eof do
          begin
          if DM.tab_filtroid.Value = Value then
             begin
               Result := DM.tab_filtroTpai.Value;
               x:=2;
             end;
             DM.tab_filtro.Next;
          end;
          if x=0 then Result:='';
end;

end.
