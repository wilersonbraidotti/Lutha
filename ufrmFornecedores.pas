unit ufrmFornecedores;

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
  cxButtons, Vcl.ExtCtrls, cxMemo, cxCalendar, cxCheckBox, cxSpinEdit;

type
  TfrmFornecedores = class(TfrmPadraoMan)
    TPadraoidfornecedores: TFDAutoIncField;
    TPadraoativo: TStringField;
    TPadraofantasia: TStringField;
    TPadraorazaosocial: TStringField;
    TPadraodatacadastro: TDateField;
    TPadraoidramoatividade: TIntegerField;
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
    cxGrid1DBTableView1idfornecedores: TcxGridDBColumn;
    cxGrid1DBTableView1ativo: TcxGridDBColumn;
    cxGrid1DBTableView1fantasia: TcxGridDBColumn;
    cxGrid1DBTableView1razaosocial: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1idramoatividade: TcxGridDBColumn;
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
    ContatoFor: TFDQuery;
    DSContatoFor: TDataSource;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBDateEdit1: TcxDBDateEdit;
    Label1: TLabel;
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
    Label2: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    Label3: TLabel;
    TabSheet3: TTabSheet;
    Panel2: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    Label14: TLabel;
    NomeFornecedor: TcxDBTextEdit;
    Label26: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    Label28: TLabel;
    cxDBMaskEdit11: TcxDBMaskEdit;
    Label29: TLabel;
    cxDBMaskEdit10: TcxDBMaskEdit;
    Label30: TLabel;
    cxDBMaskEdit9: TcxDBMaskEdit;
    Label31: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label27: TLabel;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1nome: TcxGridDBColumn;
    cxGridDBTableView1cargo: TcxGridDBColumn;
    cxGridDBTableView1telefone1: TcxGridDBColumn;
    cxGridDBTableView1telefone2: TcxGridDBColumn;
    cxGridDBTableView1celular: TcxGridDBColumn;
    cxGridDBTableView1email: TcxGridDBColumn;
    cxGridDBTableView1idusuarios: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    DSRamo: TDataSource;
    Ramo: TFDQuery;
    Ramoidramoatividade: TFDAutoIncField;
    Ramodescricao: TStringField;
    ContatoForidcontatos: TFDAutoIncField;
    ContatoForidfornecedores: TIntegerField;
    ContatoFornome: TStringField;
    ContatoForcargo: TStringField;
    ContatoFortelefone1: TStringField;
    ContatoFortelefone2: TStringField;
    ContatoForcelular: TStringField;
    ContatoForemail: TStringField;
    ContatoForidusuarios: TIntegerField;
    TPadraoramoatividade: TStringField;
    TPadraonomecidade: TStringField;
    TPadraoapelido: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure ContatoForNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFornecedores: TfrmFornecedores;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmFornecedores.ContatoForNewRecord(DataSet: TDataSet);
begin
  inherited;
  ContatoFor.FieldByName('idusuarios').Value := CodigoUsuarioSistema;
  NomeFornecedor.SetFocus;
end;

procedure TfrmFornecedores.FormCreate(Sender: TObject);
begin
  inherited;
  Cidades.Open;
  Estado.Open;
  Usuarios.Open;
  ContatoFor.Open;
  Ramo.Open;
end;

procedure TfrmFornecedores.PageControl1Change(Sender: TObject);
begin
  inherited;
  if PageControl1.ActivePageIndex <= 1 then begin
     DataSetFirst1.DataSource := DSPadrao;
     DataSetPrior1.DataSource := DSPadrao;
     DataSetNext1.DataSource := DSPadrao;
     DataSetLast1.DataSource := DSPadrao;
     DataSetInsert1.DataSource := DSPadrao;
     DataSetDelete1.DataSource := DSPadrao;
     DataSetEdit1.DataSource := DSPadrao;
     DataSetPost1.DataSource := DSPadrao;
     DataSetCancel1.DataSource := DSPadrao;
     DataSetRefresh1.DataSource := DSPadrao;
  end;
  if PageControl1.ActivePageIndex = 2 then begin
     DataSetFirst1.DataSource := DSContatoFor;
     DataSetPrior1.DataSource := DSContatoFor;
     DataSetNext1.DataSource := DSContatoFor;
     DataSetLast1.DataSource := DSContatoFor;
     DataSetInsert1.DataSource := DSContatoFor;
     DataSetDelete1.DataSource := DSContatoFor;
     DataSetEdit1.DataSource := DSContatoFor;
     DataSetPost1.DataSource := DSContatoFor;
     DataSetCancel1.DataSource := DSContatoFor;
     DataSetRefresh1.DataSource := DSContatoFor;
  end;

end;

procedure TfrmFornecedores.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATACADASTRO').Value := Now;
  TPadrao.FieldByName('ATIVO').Value := 'S';
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('IDESTADOS').Value := 'SP';
  TPadrao.FieldByName('IDCIDADES').Value := 3701;
  TPadrao.FieldByName('IDRAMOATIVIDADE').Value := 1;
end;

end.
