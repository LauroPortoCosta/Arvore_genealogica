unit arvore_apresenta;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Layouts, FMX.Controls.Presentation, FMX.StdCtrls, FMX.Memo.Types,
  FMX.ScrollBox, FMX.Memo, FMX.Ani, FMX.ListView.Types,
  FMX.ListView.Appearances, FMX.ListView.Adapters.Base, FMX.ListView;

type
  Tapresentacao = class(TForm)
    Lay1_cabecalho : TLayout     ;
    Lay3_central   : TLayout     ;
    Label1         : TLabel      ;
    Memo1          : TMemo       ;
    Image1         : TImage      ;
    RoundRect3     : TRoundRect  ;
    lbl_arc        : TLabel      ;
    Arc1           : TArc        ;
    AnimationArc   : TFloatAnimation      ;
    AnimationLarg  : TFloatAnimation      ;
    SpeedButton1: TSpeedButton;
    ListView1: TListView;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Rectangle2: TRectangle;
    Layout1: TLayout;
    procedure Image1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject) ;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    private
    procedure avo(Sender: TObject)          ;
    procedure ThreadLoginTerminate(Sender: TObject);
    procedure ThreadLoginFinaliza(Sender: TObject);
    procedure limpa;
    procedure parte;
    procedure parte2;
    procedure parte3;
    procedure addcategoria(d1, d2, d3, d4, d5: string);
    { Private declarations }
    public
    { Public declarations }
// 00 // VARIAVEIS GLOBAIS------------------------------------------------------
  t, b, y, o, d, g, u         : string ;
  v01,   v02,   v03,   v04,   v05,   v06,   v07,   v08,   v09,   v10 : string ;
  v11,   v12,   v13,   v14,   v15,   v16,   v17,   v18,   v19,   v20 : string ;
  v21,   v22,   v23,   v24,   v25,   v26,   v27,   v28,   v29,   v30 : string ;
  v31,   v32,   v33,   v34,   v35,   v36,   v37,   v38,   v39,   v40 : string ;
  v41,   v42,   v43,   v44,   v45,   v46,   v47,   v48,   v49,   v50 : string ;
  v51,   v52,   v53,   v54,   v55,   v56,   v57,   v58,   v59,   v60 : string ;

 todos,    avopP,    avopM,    avomP,    avomM, mae, pai :string;
 mae2, pai2, filho, descricao :string;

        bisavoppp, bisavoppm, bisavopmp, bisavopmm       :string;
        bisavompp, bisavompm, bisavommp, bisavommm       :string;

        trisavopppp, trisavopppm, trisavoppmp, trisavoppmm       :string;
        trisavopmpp, trisavopmpm, trisavopmmp, trisavopmmm       :string;
        trisavomppp, trisavomppm, trisavompmp, trisavompmm       :string;
        trisavommpp, trisavommpm, trisavommmp, trisavommmm       :string;

  total:integer;
  libera:string; // para receber valores processados xpais smae ...

end;

var
  apresentacao: Tapresentacao;

implementation

{$R *.fmx}
{$R *.NmXhdpiPh.fmx ANDROID}
{$R *.iPhone4in.fmx IOS}

uses arvore_dm, arvore_inicial, arvore3_Unit1, arvore2_Unit1, arvore_menu,
  arvore4_Unit1, arvore_roda, arvore_roda2;

// ON CREATE *******************************************************************
 procedure Tapresentacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin

//   Action:= TCloseAction.caFree;
//   apresentacao := nil;
//    FreeAndNil(apresentacao);
end;

procedure Tapresentacao.FormCreate(Sender: TObject);
var
  roda1  : Troda   ;
  roda2  : Troda2  ;
  tt     : TThread ;

 begin
    limpa;
    RoundRect3.Visible    := true  ;
    Arc1.Visible          := true  ;
    AnimationArc.Start             ;
    AnimationLarg.Inverse := true ;
    AnimationLarg.Start            ;
    RoundRect3.Margins.Top:=150    ;
    AnimationLarg.Inverse := false ;
    AnimationLarg.Start            ;

 tt:=TThread.CreateAnonymousThread(procedure
    begin
     // FILTRO OS DADOS
     DM.tab_nomeF .Filtered:=False ;                                            // Carrega minha Query com um filtro sobre o nome e o like faz buscas
     DM.tab_nomeF .Filter:='nome like'+ QuoTedStr('%'+'A'+'%');
     DM.tab_nomeF .Filtered:=True  ;                                            //  QuoTedStr => pega o nome dentro do edit
     DM.tab_nomeF .Open            ;
     DM.tab_nomeF .First           ;
     DM.RESTRequest1.Execute       ;
     roda1 := Troda.Create         ;                                            // instancia a roda1 / class  Troda  -> Lista1_item : TObjectList<Troda2> , Lista1_id
     roda1 .Lista1_item.Clear      ;
     roda1 .Lista1_id := 1         ;
     roda1 .lista3(Inicial.resultado_tag); // aqui e gerado a lista                                     // function Troda.lista3(Value: string): TObjectList<Troda2>;

     TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          roda1. Lista1_item := roda1.lista3(Inicial.resultado_tag);
          y       := roda1.Lista1_item[4].registro2  ;  // codigo pai
          o       := roda1.Lista1_item[5].registro2  ;  // codigo mae
          v60     := roda1.Lista1_item[0].registro2  ;
          parte3;  // partir o nome completo , ficando so o inicial
          pai:= todos;
          v60     :=roda1.Lista1_item[1].registro2  ;
          parte3;
          mae:= todos;
          filho   := roda1.Lista1_item[3].registro2 ;
          pai2    := roda1.Lista1_item[0].registro2 ;
          mae2    := roda1.Lista1_item[1].registro2 ;
          addcategoria('Filho e Pais :',filho, pai2 , mae2, filho );
         end);
    end);
   tt.OnTerminate := ThreadLoginTerminate;                                       // depois que passa a thread
   tt.Start ;
 end;




procedure Tapresentacao.FormShow(Sender: TObject);
begin
     if total = 2 then FormCreate(Sender);
end;

// 00 // TERMINATE -------------------------------------------------------------
procedure Tapresentacao.ThreadLoginTerminate(Sender: TObject);
begin
  RoundRect3.Visible:=true;
  if Sender is TThread then
    begin
     if Assigned(TThread(Sender).FatalException) then
      begin
       showmessage(Exception(TThread(sender).FatalException).Message);
       exit;
      end;
    end;
  avo(Sender);
 end;


 // 00 // TERMINATE -------------------------------------------------------------
procedure Tapresentacao.ThreadLoginFinaliza(Sender: TObject);
begin
  if Sender is TThread then
    begin
     if Assigned(TThread(Sender).FatalException) then
      begin
       showmessage(Exception(TThread(sender).FatalException).Message);
       exit;
      end;
    end;
   RoundRect3.Visible    := False ;
   Arc1.Visible          := False ;
   AnimationArc.Stop              ;
   AnimationLarg.Stop             ;
 end;


//-----------------------------------------------------------------------------

procedure Tapresentacao.Image1Click(Sender: TObject);
begin
  if not Assigned(menu) then                                                    // pergunta se o programa ja existe, se nao cria
     Application.CreateForm(Tmenu, menu);                                       // cria o formulario
     Application.MainForm := menu       ;                                       // informa que o programa MENU se tornou o principal
     FreeAndNil(Inicial);
     apresentacao.Close                 ;
     menu.Show                          ;
end;



procedure Tapresentacao.Image3Click(Sender: TObject);
begin

end;

//----------------------------------------------------------------------------
//         NIVEL I  -  AVOS     y,o
//----------------------------------------------------------------------------
procedure Tapresentacao.avo(Sender: TObject);
var
    roda1  : Troda                           ;
    pp     : TThread                         ;
 begin
RoundRect3.Margins.Top:=250                  ;
    roda1 := Troda.Create                    ;                                    // instancia a roda1 / class  Troda  -> Lista1_item : TObjectList<Troda2> , Lista1_id
    roda1 .Lista1_id := 1                    ;

  pp:=TThread.CreateAnonymousThread(procedure
   begin
      roda1 .Lista1_item.Clear                                          ;
      if y <> ''  then begin
        roda1 .lista3(y)                                                  ;          // function Troda.lista3(Value: string): TObjectList<Troda2>;
        TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
        begin
          AnimationArc.Start             ;
          b      := roda1.Lista1_item[4].registro2  ;         // codigo pai
          t      := roda1.Lista1_item[5].registro2  ;         // codigo mae
          v57    := roda1.Lista1_item[0].registro2  ;
          v58    := roda1.Lista1_item[1].registro2  ;
          filho  := roda1.Lista1_item[3].registro2  ;
          pai2   := roda1.Lista1_item[0].registro2  ;
          mae2   := roda1.Lista1_item[1].registro2  ;
          addcategoria('Avo(s) : paternos :', pai, pai2 , mae2, filho );
        end);
      end;


      if  o  <> '' then begin
        roda1 .Lista1_item.Clear ;
        roda1 .lista3(o)         ;                                            // function Troda.lista3(Value: string): TObjectList<Troda2>;
        TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
        begin
RoundRect3.Margins.Top:=270    ;
          AnimationArc.Start             ;
          d      := roda1.Lista1_item[4].registro2  ;   // codigo pai
          g      := roda1.Lista1_item[5].registro2  ;   // codigo mae
          v59    := roda1.Lista1_item[0].registro2  ;
          v60    := roda1.Lista1_item[1].registro2  ;
          parte2;
          filho  := roda1.Lista1_item[3].registro2  ;
          pai2   := roda1.Lista1_item[0].registro2  ;
          mae2   := roda1.Lista1_item[1].registro2  ;
          addcategoria('Avo(s)  : maternos : ', mae, pai2 , mae2, filho );
        end);

      end;

//----------------------------------------------------------------------------
//         NIVEL II  -  BISAVOS     p(b4,t5)    m=(d4,g5)
//----------------------------------------------------------------------------


      if  b  <> '' then begin
        roda1 .Lista1_item.Clear  ;
        roda1 .lista3(b)  ;                                        // function Troda.lista3(Value: string): TObjectList<Troda2>;
        TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
        begin
          AnimationArc.Start             ;
          v01      := roda1.Lista1_item[4].registro2  ;  // codigo pai
          v02      := roda1.Lista1_item[5].registro2  ;  // codigo mae
          v60      := roda1.Lista1_item[0].registro2  ;
          parte3;
          bisavopPp:= todos;
          v60      := roda1.Lista1_item[1].registro2  ;
          parte3;
          bisavopPm:= todos;
          filho    := roda1.Lista1_item[3].registro2 ;
          pai2     := roda1.Lista1_item[0].registro2 ;
          mae2     := roda1.Lista1_item[1].registro2 ;
          addcategoria('Bisavo(s) /Avo(p) /Pai : ', pai, pai2 , mae2, filho );
        end);
      end;




///------------------------------------------------------------------------------------



      if  t  <> '' then begin
        roda1 .Lista1_item.Clear ;
        roda1 .lista3(t) ;                                                   // function Troda.lista3(Value: string): TObjectList<Troda2>;
        TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
        begin
          AnimationArc.Start             ;
          v03       := roda1.Lista1_item[4].registro2      ;  // codigo pai
          v04       := roda1.Lista1_item[5].registro2      ;  // codigo mae
          v60       := roda1.Lista1_item[0].registro2      ;
          parte3                                           ;
          bisavopMp := todos                               ;
          v60       := roda1.Lista1_item[1].registro2      ;
          parte3                                           ;
          bisavopMm := todos                               ;
          filho     := roda1.Lista1_item[3].registro2      ;
          if filho   ='' then  filho:='nome nao declarado' ;
          pai2      := roda1.Lista1_item[0].registro2      ;
          if pai2    ='' then  pai2:='nome nao declarado'  ;
          mae2      := roda1.Lista1_item[1].registro2      ;
          if mae2    ='' then  mae2:='nome nao declarado'  ;
          addcategoria('Bisavo(s)/Avo(m) /Pai: ',pai, pai2 , mae2, filho );
        end);
      end;




      if  d  <> '' then begin
         roda1 .Lista1_item.Clear  ;
         roda1 .lista3(d)          ;                                           // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           AnimationArc.Start                               ;
           v05        := roda1.Lista1_item[4].registro2     ;   // codigo pai
           v06        := roda1.Lista1_item[5].registro2     ;   // codigo mae
           v60        := roda1.Lista1_item[0].registro2     ;
           parte3                                           ;
           bisavomPp  := todos                              ;
           v60        := roda1.Lista1_item[1].registro2     ;
           parte3                                           ;
           bisavomPm  := todos                              ;
          filho       := roda1.Lista1_item[3].registro2     ;
          if filho     ='' then  filho:='nome nao declarado';
          pai2        := roda1.Lista1_item[0].registro2     ;
          if pai2      ='' then  pai2:='nome nao declarado' ;
          mae2        := roda1.Lista1_item[1].registro2     ;
          if mae2      ='' then  mae2:='nome nao declarado' ;
          addcategoria('Bisavo(s) /Avo(p) /Mae: ',mae, pai2 , mae2, filho );
         end);
      end;


      if  g  <> '' then begin
         roda1 .Lista1_item.Clear   ;
         roda1 .lista3(g) ;                                                   // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          v07       := roda1.Lista1_item[4].registro2     ;  // codigo pai
          v08       := roda1.Lista1_item[5].registro2     ;  // codigo mae
          v60       := roda1.Lista1_item[0].registro2     ;
          parte3                                          ;
          bisavomMp := todos                              ;
          v60       := roda1.Lista1_item[1].registro2     ;
          parte3                                          ;
          bisavomMm := todos                              ;
          filho     := roda1.Lista1_item[3].registro2     ;
          if filho   ='' then  filho:='nome nao declarado';
          pai2      := roda1.Lista1_item[0].registro2     ;
          if pai2    ='' then  pai2:='nome nao declarado' ;
          mae2      := roda1.Lista1_item[1].registro2     ;
          if mae2    ='' then  mae2:='nome nao declarado' ;
          addcategoria('Bisavo(s) /Avo(m) /Mae: ',mae, pai2 , mae2, filho );
         end);
      end;

//----------------------------------------------------------------------------
//         NIVEL III  - TRISAVO     p(b4,t5)  ->  p(V01p , V02m)   m=(V03p, V04m)
//         NIVEL III  - TRISAVO     m(d4,g5)  ->  p(V05p , V06m)   m=(V07p, V08m)
//----------------------------------------------------------------------------

     if ( b <> '') or ( t <> '') or ( d <> '' ) or ( g <> '' ) then begin

      if v01  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3 (v01) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          descricao   :=(' '+bisavoppp+'/ ' +avopp+'/ '+pai) ;
          v09         :=     roda1.Lista1_item[4].registro2  ;   // codigo pai
          v10         :=     roda1.Lista1_item[5].registro2  ;  // codigo mae
          v60         :=     roda1.Lista1_item[0].registro2  ;
          parte3                                             ;
          trisavopppp := todos                               ;
          v60         :=     roda1.Lista1_item[1].registro2  ;
          parte3                                             ;
          trisavopppm := todos                               ;
          filho       := roda1.Lista1_item[3].registro2      ;
          if filho     ='' then  filho:='nome nao declarado' ;
          pai2        := roda1.Lista1_item[0].registro2      ;
          if pai2      ='' then  pai2:='nome nao declarado'  ;
          mae2        := roda1.Lista1_item[1].registro2      ;
          if mae2      ='' then  mae2:='nome nao declarado'  ;
          addcategoria('Trisavo /Bisavo(p) /Avo(p) /Pai : ',descricao, pai2 , mae2, filho );
         end);
      end;


      if  v02  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v02) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          descricao:=(' '+bisavoppm+'/ ' +avopp+'/ '+pai);
          v11 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
          v12 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=                              roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavoppmp:= todos;
          v60:=                              roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavoppmm:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo /Bisavo(m) /Avo(p) /Pai : ',descricao, pai2 , mae2, filho );
         end);
      end;

      if  v03  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v03) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          descricao:=(' '+bisavopmp+'/ ' +avopm+'/ '+pai);
          v13 :=      roda1.Lista1_item[4].registro2;   // codigo pai
          v14 :=      roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=       roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavopmpp:= todos;
          v60:=       roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavopmpm:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo(s) /Bisavo(p) /Avo(m) /Pai  :  ',descricao, pai2 , mae2, filho );
         end);
      end;


      if  v04  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v04) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          descricao:=(' '+bisavopmm+'/ ' +avopm+'/ '+pai);
          v15 :=  roda1.Lista1_item[4].registro2;   // codigo pai
          v16 :=  roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=   roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavopmmp:= todos;
          v60:=   roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavopmmm:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo(s) /Bisavo(m) /Avo(m) /Pai  : ',descricao, pai2 , mae2, filho );
         end);
      end;


      if  v05  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v05) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
RoundRect3.Margins.Top:=440    ;
          descricao:=(' '+bisavompp+'/ ' +avomp+'/ '+mae);
          v17 :=  roda1.Lista1_item[4].registro2;   // codigo pai
          v18 :=  roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=   roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavomppp:= todos;
          v60:=   roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavomppm:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo(s) /Bisavo(p) /Avo(p) /Mae : ',descricao, pai2 , mae2, filho );
         end);
      end;


      if  v06  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v06) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
RoundRect3.Margins.Top:=460    ;
          descricao:=(' '+bisavompm+'/ ' +avomp+'/ '+mae);
          v19 :=   roda1.Lista1_item[4].registro2;   // codigo pai
          v20 :=   roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=    roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavompmm:= todos;
          v60:=    roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavompmp:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo(s) /Bisavo(p) /Avo(p) /Mae : ',descricao, pai2 , mae2, filho );
         end);
      end;



      if  v07  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v07) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          descricao:=(' '+bisavommp+'/ ' +avomm+'/ '+mae);
          v21 :=   roda1.Lista1_item[4].registro2;   // codigo pai
          v22 :=   roda1.Lista1_item[5].registro2;  // codigo mae
          v60:=   roda1.Lista1_item[0].registro2  ;
          parte3;
          trisavommpp:= todos;
          v60:=   roda1.Lista1_item[1].registro2  ;
          parte3;
          trisavommpm:= todos;
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Trisavo(s) /Bisavo(p) /Avo(m) /Mae : ',descricao, pai2 , mae2, filho );

         end);
      end;



      if  v08  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v08) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
RoundRect3.Margins.Top:=500    ;
          descricao:=(' '+bisavommm+'/ ' +avomm+'/ '+mae);
          v23        :=   roda1.Lista1_item[4].registro2 ;   // codigo pai
          v24        :=   roda1.Lista1_item[5].registro2 ;  // codigo mae
          v60        :=   roda1.Lista1_item[0].registro2 ;
          parte3     ;
          trisavommmp:= todos;
          v60        :=   roda1.Lista1_item[1].registro2  ;
          parte3     ;
          trisavommmm:= todos;
          filho   := roda1.Lista1_item[3].registro2      ;
          if filho ='' then  filho:='nome nao declarado' ;
          pai2    := roda1.Lista1_item[0].registro2      ;
          if pai2  ='' then  pai2:='nome nao declarado'  ;
          mae2    := roda1.Lista1_item[1].registro2      ;
          if mae2  ='' then  mae2:='nome nao declarado'  ;
          addcategoria('Trisavo(s) /Bisavo(m) /Avo(m) /Mae : ',descricao, pai2 , mae2, filho );


         end);
      end;

//----------------------------------------------------------------------------
//         NIVEL IIII  - TATARAVO    p(b4,t5)  ->  p(V01p , V02m)   m(V03p, V04m)
//         NIVEL IIII  - TATARAVO    m(d4,g5)  ->  p(V05p , V06m)   m(V07p, V08m)
//
//                                !  p(V01p , V02m)  p( p(v09p v10m) m(v11p v12m) )
//                           p    !  m(V03p,  V04m)  m( p(v13p v14m) m(v15p v16m) )
//
//                                !  p(V05p , V06m)  p( P(v17p v18m) m(v19P v20m) )
//                           m    !  m(V07p,  V08m)  m( P(v21p v22m) m(v23p v24m) )
//
//----------------------------------------------------------------------------




       if ( v01 <> '') or ( v02 <> '') or ( v03 <> '' ) or ( v04 <> '' ) or ( v05 <> '') or ( v06 <> '') or ( v07 <> '' ) or ( v08 <> '' ) then begin

        if  v09  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v09) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopppp+   '/ '+bisavoppp+'/ ' +avopp+'/ '+pai);
           v25 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v26 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(p) /Avo(p) /Pai: ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v10  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v10) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopppm+   '/ '+bisavoppp+'/ ' +avopp+'/ '+pai);
           v27 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v28 :=                            roda1.Lista1_item[5].registro2;  // codigo mae

          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(p) /Avo(p) /Pai: ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v11  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v11) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavoppmp+   '/ '+bisavoppm+'/ ' +avopp+'/ '+pai);
           v29 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v30 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(m) /Avo(p) /Pai: ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v12  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v12) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavoppmm+   '/ '+bisavoppm+'/ ' +avopp+'/ '+pai);
           v31 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v32 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(m) /Avo(p) /Pai:  ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v13  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v13) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopmpp+   '/ '+bisavopmp+'/ ' +avopm+'/ '+pai);
           v33 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v34 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(p) /Avo(m) /Pai: ',descricao, pai2 , mae2, filho );

         end);
        end;

        if  v14  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v14) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopmpm+   '/ '+bisavopmp+'/ ' +avopm+'/ '+pai);
           v35 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v36 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(p) /Avo(m) /Pai: ',descricao, pai2 , mae2, filho );
         end);
        end;


        if  v15  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v15) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopmmp+   '/ '+bisavopmm+'/ ' +avopm+'/ '+pai);
           v37 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v38 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(m) /Avo(m) /Pai: ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v16  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v16) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavopmmm+   '/ '+bisavopmm+'/ ' +avopm+'/ '+pai);
           v39 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v40 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(m) /Avo(m) /Pai: ',descricao, pai2 , mae2, filho );
         end);
        end;



        if  v17  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v17) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavomppp+   '/ '+bisavompp+'/ ' +avomp+'/ '+mae);
           v41 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v42 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(p) /Avo(p) /mae:  ',descricao, pai2 , mae2, filho );
         end);
        end;

        if  v18  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v18) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavomppm+   '/ '+bisavompp+'/ ' +avomp+'/ '+mae);
           v43 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v44 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(p) /Avo(p) /mae: ',descricao, pai2 , mae2, filho );
         end);
        end;



        if  v19  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v19) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavompmp+   '/ '+bisavompm+'/ ' +avomp+'/ '+mae);
           v45 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v46 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(m) /Avo(p) /mae: ',descricao, pai2 , mae2, filho );
         end);
        end;



        if  v20  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v20) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavompmm+   '/ '+bisavompm+'/ ' +avomp+'/ '+mae);
           v47 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v48 :=                            roda1.Lista1_item[5].registro2;  // codigo mae

          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(m) /Avo(p) /mae: ',descricao, pai2 , mae2, filho );
         end);
        end;


        if  v21  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v21) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavommpp+   '/ '+bisavommp+'/ ' +avomm+'/ '+mae);
           v49 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v50 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(p) /Avo(m) /mae:  ',descricao, pai2 , mae2, filho );
         end);
        end;



        if  v22  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v22) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavommpm+   '/ '+bisavommp+'/ ' +avomm+'/ '+mae);
           v51 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v52 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(p) /Avo(m) /mae:  ',descricao, pai2 , mae2, filho );
         end);
        end;



        if  v23  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v23) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavommmp+   '/ '+bisavommm+'/ ' +avomm+'/ '+mae);
           v53 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v54 :=                            roda1.Lista1_item[5].registro2;  // codigo mae

          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(m) /Bisavo(p) /Avo(m) /mae:  ',descricao, pai2 , mae2, filho );

         end);
        end;


        if  v24  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v24) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
           descricao:=(' '+trisavommmm+   '/ '+bisavommm+'/ ' +avomm+'/ '+mae);
           v55 :=                            roda1.Lista1_item[4].registro2;   // codigo pai
           v56 :=                            roda1.Lista1_item[5].registro2;  // codigo mae
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Tataravo /Trisavo(p) /Bisavo(p) /Avo(p) /mae:  ', descricao, pai2 , mae2, filho );
         end);
        end;
//------------------------------------------------------------------------------
//       PENTAVO    PENTAVO   PENTAVO   PENTAVO  PENTAVO  PENTAVO  PENTAVO
//------------------------------------------------------------------------------
        if  v25  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v25) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin

          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v26  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v26) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;



        if  v27  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v27) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );

         end);
        end;


        if  v28  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v28) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );

         end);
        end;


        if  v29  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v29) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v30  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v30) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v31  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v31) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v32  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v32) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v33  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v33) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v34  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v34) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v35  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v35) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v36  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v36) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v37  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v37) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v38  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v38) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v39  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v39) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v40  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v40) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v41  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v41) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v42  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v42) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v43  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v43) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v44  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v44) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v45  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v45) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v46  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v46) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v47  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v47) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v48  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v48) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v49  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v49) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v50  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v50) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v51  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v51) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v52  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v52) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v53  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v53) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v54  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v54) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v55  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v55) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;


        if  v56  <> '' then begin
         roda1 .Lista1_item.Clear ;
         roda1 .lista3(v56) ; // function Troda.lista3(Value: string): TObjectList<Troda2>;
         TThread.Synchronize(nil, procedure                                         // ACIONO A THREAD
         begin
          filho := roda1.Lista1_item[3].registro2 ;
          if filho='' then  filho:='nome nao declarado';
          pai2   := roda1.Lista1_item[0].registro2 ;
          if pai2='' then  pai2:='nome nao declarado';
          mae2   := roda1.Lista1_item[1].registro2 ;
          if mae2='' then  mae2:='nome nao declarado';
          addcategoria('Pentavo / Tataravo /Trisavo /Bisavo /Avo /mae:  ', ' ', pai2 , mae2, filho );
         end);
        end;
       end;
     end;
   end);
     pp.OnTerminate := ThreadLoginFinaliza;                                       // depois que passa a thread
     pp.Start ;
     total:=2;
 end;

procedure Tapresentacao.limpa;
begin
  t:='';
  b:='';
  y:='';
  o:='';
  d:='';
  g:='';
  u:='';
  v01:='';
  v02:='';
  v03:='';
  v04:='';
  v05:='';
  v06:='';
  v07:='';
  v08:='';
  v09:='';
  v10 :='';

  v11:='';
  v12:='';
  v13:='';
  v14:='';
  v15:='';
  v16:='';
  v17:='';
  v18:='';
  v19:='';
 v20 :='';

  v21:='';
  v22:='';
  v23:='';
  v24:='';
  v25:='';
  v26:='';
  v27:='';
  v28:='';
  v29:='';
  v30:='';

  v31:='';
  v32:='';
  v33:='';
  v34:='';
  v35:='';
  v36:='';
  v37:='';
  v38:='';
  v39:='';
  v40:='';

  v41:='';
  v42:='';
  v43:='';
  v44:='';
  v45:='';
  v46:='';
  v47:='';
  v48:='';
  v49:='';
  v50:='';

  v51:='';
  v52:='';
  v53:='';
  v54:='';
  v55:='';
  v56:='';
  v57:='';
  v58:='';
  v59:='';
  v60:='';
  pai:='';
  mae:='';
  avomP:='';
  avomM:='';
  avopP:='';
  avopM:='';

end;


procedure Tapresentacao.parte;
var
  controle  : integer ;
  I , k     : integer ;
      a     : string  ;
begin
  controle:=1;
  a:=v59;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             pai := pai + a[I] ;
           end;
        end;
    end;
 end;

 controle:=1;
 a:=v60;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             mae := mae + a[I] ;
           end;
        end;
    end;
 end;
 end;

//-------------------------------

procedure Tapresentacao.parte2;
var
  controle  : integer ;
  I , k     : integer ;
      a     : string  ;
begin
  controle:=1;
  if v57='' then v57:='Nome nao declarado';
  a:=v57;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             avopP := avopP + a[I] ;
           end;
        end;
    end;
 end;



 controle:=1;
 if v58='' then v58:='Nome nao declarado';
 a:=v58;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             avopM := avopM + a[I] ;
           end;
        end;
    end;
 end;




  controle:=1;
  if v59='' then v59:='Nome nao declarado';
  a:=v59;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             avomP := avomP + a[I] ;
           end;
        end;
    end;
 end;




 controle:=1;
 if v60='' then v60:='Nome nao declarado';
 a:=v60;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             avomM := avomM + a[I] ;
           end;
        end;
    end;
 end;

 end;

//---------------------------------------
procedure Tapresentacao.parte3;
var
  controle  : integer ;
  I , k     : integer ;
      a     : string  ;
begin
  todos:='';
  controle:=1;
  if v60='' then v60:='Nome nao declarado';
  a:=v60;
 for k := 1 to 2 do  begin
    for I := 1 to 19 do begin
        if controle=1 then begin
           if a[I] = ' ' then
             begin
             controle := 2 ;
           end
           else
           begin
             todos := todos + a[I] ;
           end;
        end;
    end;
 end;
end;

//-------------------------------







procedure Tapresentacao.addcategoria(d1, d2, d3, d4, d5 : string );
var
item : TListViewItem;
 begin

   with ListView1.items.Add do
   begin


       TListItemText(Objects.FindDrawable('Text7')).Text:= d1 ;
       TListItemText(Objects.FindDrawable('Text8')).Text:= d2 ;
       TListItemText(Objects.FindDrawable('Text1')).Text:= ('Pai   '+d3 ) ;             // coloco meu edit1.text dentro da mina list_view1
       TListItemText(Objects.FindDrawable('Text2')).Text:= ('Mae   '+d4 ) ;             // coloco meu edit1.text dentro da mina list_view1
       TListItemText(Objects.FindDrawable('Text3')).Text:= ('Filho  '+d5) ;             // coloco meu edit1.text dentro da mina list_view1

       TListItemImage(Objects.FindDrawable('Image4')).Bitmap:= Image2.Bitmap ;    // publicado a foto
       TListItemImage(Objects.FindDrawable('Image5')).Bitmap:= Image3.Bitmap ;    // publicado a foto
       TListItemImage(Objects.FindDrawable('Image6')).Bitmap:= Image4.Bitmap ;    // publicado a foto

   end;

 end;



end.




