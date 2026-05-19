unit arvore_novo;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.Ani, FMX.Objects, FMX.ListView, FMX.StdCtrls, FMX.Controls.Presentation,
  FMX.Edit, FMX.Layouts, FMX.Memo.Types, FMX.ScrollBox, FMX.Memo;

type
  Tnovo = class(TForm)
    GradientAnimation2: TGradientAnimation;
    Lay_cabecalho: TLayout;
    Image2: TImage;
    Image3: TImage;
    GradientAnimation1: TGradientAnimation;
    Edit1: TEdit;
    Label3: TLabel;
    Lay_corpo: TLayout;
    Memo1: TMemo;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    Line1: TLine;
    Rectangle1: TRectangle;
    Layout1: TLayout;
    Label1: TLabel;
    procedure Image2Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
  private
    procedure ThreadLoginTerminate(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  novo: Tnovo;

implementation

{$R *.fmx}

uses arvore_dm, arvore3_Unit1, arvore_menu;



  procedure Tnovo.Image2Click(Sender: TObject);
begin

  if not Assigned(menu) then                                                    // pergunta se o programa ja existe, se nao cria
     Application.CreateForm(Tmenu, menu);                                       // cria o formulario
     Application.MainForm := menu       ;                                       // informa que o programa MENU se tornou o principal
     //FreeAndNil(dados_ent)            ;
     novo.Close                    ;
     menu.Show                          ;
end;





procedure Tnovo.Image3Click(Sender: TObject);
var
a:string;
x:integer;
tt:TThread;

 begin
    Memo1.Lines.Clear;
    RoundRect3.Visible := true;
    Arc1.Visible := true;
    AnimationArc.Start;
    AnimationLarg.Inverse := false;
    AnimationLarg.Start;
    lbl_arc.AnimateFloat('Opacity', 0, 0.4);

    tt:=TThread.CreateAnonymousThread(procedure
        begin
        DM.tab_nomeF.Filtered:=False;  // Carrega minha Query com um filtro sobre o nome e o like faz buscas
        DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+Edit1.Text+'%');
        DM.tab_nomeF.Filtered:=True;    //  QuoTedStr => pega o nome dentro do edit
        DM.tab_nomeF.Open;
        DM.tab_nomeF.First;
        DM.RESTRequest1.Execute;
        DM.RESTRequest2.Execute;
        a:=TModeliArvore.New.converte(Edit1.Text);
        while Not DM.tab_nomeF.Eof do
         begin
           TThread.Synchronize(nil, procedure
             begin
               Memo1.Lines.Add(DM.tab_nomeFnome.Value);
               Memo1.Lines.Add(' ');
             end);
            DM.tab_nomeF.Next;
         end;
       end);

  tt.OnTerminate := ThreadLoginTerminate; // depois que passa a thread
  tt.Start;

 end;

// 03 // TERMINATE -------------------------------------------------------------
procedure Tnovo.ThreadLoginTerminate(Sender: TObject);
var
I:integer;
begin
    if Sender is TThread then
    begin
        if Assigned(TThread(Sender).FatalException) then
        begin
         showmessage(Exception(TThread(sender).FatalException).Message);
         exit;
        end;
    end;
    RoundRect3.Visible := false;

 end;





end.
