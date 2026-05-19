unit arvore2_Unit1;

interface

type

   iArvore = interface
     ['{C61189C9-822F-492D-B871-4238A39DB7B8}']

     function pai ( Value : string ): iArvore  ;
     function mae ( Value : string ): iArvore  ;
     function fil ( Value : string ): iArvore  ;
     function spai( Value : string ): string   ;
     function smae( Value : string ): string  ;
     function sfil( Value : string ): string  ;

     function converte(Value:string ): string  ;
     function converteZ(Value:string ): string  ;
     function cadastro(Value:string ): string  ;
     function numero_id(Value:string ): string  ;

   end;

implementation

end.
