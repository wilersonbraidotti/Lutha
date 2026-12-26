unit ufrmTransportadora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadraoMan, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, cxControls, cxContainer,
  cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, frxExportText, frxExportRTF, frxExportCSV,
  frxClass, frxExportPDF, frxDBSet, Vcl.DBActns, System.Actions, Vcl.ActnList, FireDAC.Comp.Client, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit, Vcl.ComCtrls, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, cxMemo, cxCalendar, cxSpinEdit;

type
  TfrmTransportadora = class(TfrmPadraoMan)
    TPadraoidtransportadora: TFDAutoIncField;
    TPadraorazaosocial: TStringField;
    TPadraofantasia: TStringField;
    TPadraodatacadastro: TDateField;
    TPadraoendereco: TStringField;
    TPadraocomplemento: TStringField;
    TPadraocep: TStringField;
    TPadraoidcidades: TIntegerField;
    TPadraobairro: TStringField;
    TPadraoidestados: TStringField;
    TPadraocnpj: TStringField;
    TPadraoie: TStringField;
    TPadraoemail: TStringField;
    TPadraotelefone1: TStringField;
    TPadraotelefone2: TStringField;
    TPadraocelular: TStringField;
    TPadraofax: TStringField;
    TPadraoobs: TMemoField;
    TPadraoidusuarios: TIntegerField;
    DSCidades: TDataSource;
    Cidades: TFDQuery;
    Cidadesidcidades: TFDAutoIncField;
    Cidadesnomecidade: TStringField;
    Cidadesidestados: TStringField;
    Cidadesibge: TIntegerField;
    Cidadesibge7: TIntegerField;
    Estado: TFDQuery;
    Estadoidestados: TStringField;
    Estadodescricao: TStringField;
    Estadoregiao: TStringField;
    Estadoibge: TIntegerField;
    DSEstado: TDataSource;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label20: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label8: TLabel;
    cxDBMaskEdit1: TcxDBMaskEdit;
    Label9: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label11: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label10: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label12: TLabel;
    cxDBMaskEdit2: TcxDBMaskEdit;
    Label13: TLabel;
    cxDBMaskEdit3: TcxDBMaskEdit;
    Label16: TLabel;
    cxDBMaskEdit5: TcxDBMaskEdit;
    Label17: TLabel;
    cxDBMaskEdit6: TcxDBMaskEdit;
    Label18: TLabel;
    cxDBMaskEdit7: TcxDBMaskEdit;
    Label19: TLabel;
    cxDBMaskEdit8: TcxDBMaskEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label21: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    Label22: TLabel;
    cxDBMemo1: TcxDBMemo;
    cxGrid1DBTableView1idtransportadora: TcxGridDBColumn;
    cxGrid1DBTableView1razaosocial: TcxGridDBColumn;
    cxGrid1DBTableView1fantasia: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1endereco: TcxGridDBColumn;
    cxGrid1DBTableView1complemento: TcxGridDBColumn;
    cxGrid1DBTableView1cep: TcxGridDBColumn;
    cxGrid1DBTableView1idcidades: TcxGridDBColumn;
    cxGrid1DBTableView1bairro: TcxGridDBColumn;
    cxGrid1DBTableView1idestados: TcxGridDBColumn;
    cxGrid1DBTableView1cnpj: TcxGridDBColumn;
    cxGrid1DBTableView1ie: TcxGridDBColumn;
    cxGrid1DBTableView1email: TcxGridDBColumn;
    cxGrid1DBTableView1telefone1: TcxGridDBColumn;
    cxGrid1DBTableView1telefone2: TcxGridDBColumn;
    cxGrid1DBTableView1celular: TcxGridDBColumn;
    cxGrid1DBTableView1fax: TcxGridDBColumn;
    cxGrid1DBTableView1obs: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    TPadraoapelido: TStringField;
    TPadraonomecidade: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTransportadora: TfrmTransportadora;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmTransportadora.FormCreate(Sender: TObject);
begin
  inherited;
  Cidades.Open;
  Estado.Open;
  Usuarios.Open;
end;

procedure TfrmTransportadora.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATACADASTRO').Value := Now;
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('IDESTADOS').Value := 'SP';
  TPadrao.FieldByName('IDCIDADES').Value := 3701;
end;

end.
