program arvore_gen;

uses
  System.StartUpCopy,
  FMX.Forms,
  arvore_novo in 'arvore_novo.pas' {novo},
  arvore_dm in 'arvore_dm.pas' {DM: TDataModule},
  arvore_menu in 'arvore_menu.pas' {menu},
  arvore_entrada in 'arvore_entrada.pas' {entrada},
  arvore5_Unit1 in 'arvore5_Unit1.pas',
  arvore4_Unit1 in 'arvore4_Unit1.pas',
  arvore2_Unit1 in 'arvore2_Unit1.pas',
  arvore5_rel2 in 'arvore5_rel2.pas' {relatorio},
  arvore_filtro in 'arvore_filtro.pas' {filtro},
  arvore_apresenta in 'arvore_apresenta.pas' {apresentacao},
  arvore_fotos1 in 'arvore_fotos1.pas' {arvore_fotos},
  arvore_inicial in 'arvore_inicial.pas' {Inicial},
  arvore_dados in 'arvore_dados.pas' {dados_ent},
  arvore3_Unit1 in 'arvore3_Unit1.pas',
  arvore_help in 'arvore_help.pas' {arvore_hel},
  arvore_roda in 'arvore_roda.pas',
  arvore_roda2 in 'arvore_roda2.pas',
  arvore_plataforma in 'arvore_plataforma.pas' {plataforma};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(Tmenu, menu);
  Application.Run;
end.
