unit ufrmLogSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmLogSistema = class(TForm)
    TPadrao: TFDQuery;
    DSPadrao: TDataSource;
    TPadraoidlog: TFDAutoIncField;
    TPadraodatahora: TSQLTimeStampField;
    TPadraotipo: TStringField;
    TPadraocampo: TStringField;
    TPadraodescricao: TStringField;
    TPadraoidusuario: TIntegerField;
    TPadraoregistro: TStringField;
    TPadraooperador: TStringField;
    cxItensGrid: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView2idlog: TcxGridDBColumn;
    cxGridDBTableView2datahora: TcxGridDBColumn;
    cxGridDBTableView2tabela: TcxGridDBColumn;
    cxGridDBTableView2tipo: TcxGridDBColumn;
    cxGridDBTableView2campo: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2idusuario: TcxGridDBColumn;
    cxGridDBTableView2registro: TcxGridDBColumn;
    cxGridDBTableView2operador: TcxGridDBColumn;
    PanelTop: TPanel;
    FecharJanela: TcxButton;
    Label1: TLabel;
    TPadraotabela: TStringField;
    cxButton1: TcxButton;
    ApagaLog: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    SQLTimeStampField1: TSQLTimeStampField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField5: TStringField;
    StringField6: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FecharJanelaClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogSistema: TfrmLogSistema;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmLogSistema.cxButton1Click(Sender: TObject);
begin
   if MessageDlg( 'Tem certeza que quer apagar todo o log do sistema ?', mtinformation, [mbYes,mbNo], 0 ) = mrYes then begin
      ApagaLog.ExecSQL;
      ShowMessage( 'Log apagado com sucesso !!!' );
      TPadrao.Refresh;
   end;
end;

procedure TfrmLogSistema.FecharJanelaClick(Sender: TObject);
begin
  frmLutha.NomeJanela.caption := '';
  frmLutha.NomeJanela.Repaint;
  frmLutha.PanelDados.Visible := True;
  Close;
end;

procedure TfrmLogSistema.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   frmLutha.PanelMenu.Visible := True;
end;

procedure TfrmLogSistema.FormCreate(Sender: TObject);
begin
   TPadrao.Open;
end;

end.
