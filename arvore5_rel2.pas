unit arvore5_rel2;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Memo.Types,
  FMX.Controls.Presentation, FMX.ScrollBox, FMX.Memo, FMX.StdCtrls, FMX.Edit,
  FMX.Ani, FMX.Objects, FMX.Layouts;

type
  Trelatorio = class(TForm)
    Memo1: TMemo;
    Edit1: TEdit;
    RoundRect3: TRoundRect;
    lbl_arc: TLabel;
    Arc1: TArc;
    AnimationArc: TFloatAnimation;
    AnimationLarg: TFloatAnimation;
    Image2: TImage;
    Image3: TImage;
    Label1: TLabel;
    GradientAnimation1: TGradientAnimation;
    Lay_corpo: TLayout;
    Lay_cabecalho: TLayout;
    Label3: TLabel;
    GradientAnimation2: TGradientAnimation;
    procedure Image2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit1Resize(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure ThreadLoginTerminate(Sender: TObject);
    { Private declarations }
  public
    { Public declarations }

  end;

var
  relatorio: Trelatorio;

implementation

{$R *.fmx}

uses arvore_dm, arvore4_Unit1, arvore_inicial, arvore3_Unit1, arvore5_Unit1,
  arvore_filtro;



// 03 // TERMINATE -------------------------------------------------------------
procedure Trelatorio.ThreadLoginTerminate(Sender: TObject);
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
 end;



procedure Trelatorio.Edit1Change(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);

end;

procedure Trelatorio.Edit1Click(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);

end;

procedure Trelatorio.Edit1Resize(Sender: TObject);
begin
Edit1.Text := UpperCase( Edit1.Text);
end;

procedure Trelatorio.FormCreate(Sender: TObject);
begin
Edit1.Text:=TModeliArvore.New.spai(filtro.resultado_tag);
end;


procedure Trelatorio.FormShow(Sender: TObject);
begin
Image3Click(Sender);
end;

procedure Trelatorio.Image2Click(Sender: TObject);
begin
close;
end;



procedure Trelatorio.Image3Click(Sender: TObject);
var
a:string;
x:integer;
 begin
 try
        x:=0;
        Memo1.Lines.Clear;
        DM.tab_nomeF.Filtered:=False;  // Carrega minha Query com um filtro sobre o nome e o like faz buscas
        DM.tab_nomeF.Filter:='nome like'+ QuoTedStr('%'+'A'+'%');
        DM.tab_nomeF.Filtered:=True;    //  QuoTedStr => pega o nome dentro do edit
        DM.tab_nomeF.Open;
        DM.tab_nomeF.First;
        DM.RESTRequest1.Execute;
        DM.RESTRequest2.Execute;
        a:=TModeliArvore.New.converte(Edit1.Text);
   while Not DM.tab_nomeF.Eof do
     begin
       if (DM.tab_nomeFid.Value = a) or (DM.tab_nomeFTpai.Value = a) or (DM.tab_nomeFTmae.Value = a) then
          begin
              Memo1.Lines.Add(DM.tab_nomeFnome.Value);
              Memo1.Lines.Add(' ');

          end;

           if (x=0) and (DM.tab_nomeFnome.Value = Edit1.Text) then
              begin
                x:=1;
                Memo1.Lines.Add(DM.tab_nomeFsconjuge.Value);
              Memo1.Lines.Add(' ');
              end;

      DM.tab_nomeF.Next;
     end;
 finally
 end;

end;
 end.
