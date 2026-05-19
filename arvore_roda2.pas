unit arvore_roda2;

interface

   type
   Troda2 = class
  private
    FLista2_id  : integer;
    Fid2        : integer;
    Fregistro2  : string ;
   public
     Property Lista2_id : integer      Read  FLista2_id   Write   FLista2_id ;
     Property      id2  : integer      Read  Fid2         Write   Fid2       ;
     Property registro2 : string       Read  Fregistro2   Write   Fregistro2 ;
 end;

implementation

end.
