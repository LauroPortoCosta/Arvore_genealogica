unit arvore_dm;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef, FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.FMXUI.Wait, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Types, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope;

type
  TDM = class(TDataModule)
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    tab_nomeF: TFDMemTable;
    tab_nomeFTavo: TWideStringField;
    tab_nomeFTconjuge: TWideStringField;
    tab_nomeFTfilho: TWideStringField;
    tab_nomeFTmae: TWideStringField;
    tab_nomeFTpai: TWideStringField;
    tab_nomeFcausamorte: TWideStringField;
    tab_nomeFcidade: TWideStringField;
    tab_nomeFfalecimento: TWideStringField;
    tab_nomeFid: TWideStringField;
    tab_nomeFlocalmorte: TWideStringField;
    tab_nomeFmae: TWideStringField;
    tab_nomeFnascimento: TWideStringField;
    tab_nomeFnome: TWideStringField;
    tab_nomeFobs: TWideStringField;
    tab_nomeFprofissao: TWideStringField;
    tab_nomeFsangue: TWideStringField;
    tab_nomeFsconjuge: TWideStringField;
    tab_nomeFsmae: TWideStringField;
    tab_nomeFspai: TWideStringField;
    tab_nomeFstatusx: TWideStringField;
    tab_nomeFtronco: TWideStringField;
    tab_nomeFurl: TWideStringField;
    RESTClient2: TRESTClient;
    RESTRequest2: TRESTRequest;
    RESTResponse2: TRESTResponse;
    RESTResponseDataSetAdapter2: TRESTResponseDataSetAdapter;
    tab_filtro: TFDMemTable;
    tab_filtroTconjuge: TWideStringField;
    tab_filtroTfilho: TWideStringField;
    tab_filtroTmae: TWideStringField;
    tab_filtroTpai: TWideStringField;
    tab_filtroid: TWideStringField;
    tab_filtromae: TWideStringField;
    tab_filtronome: TWideStringField;
//    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

//procedure TDM.DataModuleCreate(Sender: TObject);
//begin
//
//    Arvore_arquivoConnection.Connected :=true;
//
//
//    with Arvore_arquivoConnection do
//    begin
//        {$IFDEF MSWINDOWS}
//        try
////            Params.Values['Database'] := 'C:\AULA\arvore\arvore.db';
//            Connected := true;  // COMANDO DE CONEXAO COM O BANCO DE DADOS
//            except on E:Exception do  // SE DEU ERRO VAI CAIR AQUI
//            raise Exception.Create('Erro de conexão com o banco de dados: ' + E.Message);
//        end;
//
//        {$ELSE}
//
//        Params.Values['DriverID'] := 'SQLite';
//        try
//            Params.Values['Database'] := TPath.Combine(TPath.GetDocumentsPath, 'arvore.db');
//            Connected := true;
//        except on E:Exception do
//            raise Exception.Create('Erro de conexão com o banco de dados: ' + E.Message);
//        end;
//        {$ENDIF}
//    end;
//end;








end.
