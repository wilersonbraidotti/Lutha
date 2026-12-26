unit ufrmClientes;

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
  cxButtons, Vcl.ExtCtrls, cxCheckBox, cxCalendar, cxSpinEdit, cxMemo, cxGroupBox, cxRadioGroup;

type
  TfrmClientes = class(TfrmPadraoMan)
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
    TPadraoidclientes: TFDAutoIncField;
    TPadraoativo: TStringField;
    TPadraotipopessoa: TStringField;
    TPadraofantasia: TStringField;
    TPadraorazaosocial: TStringField;
    TPadraodatacadastro: TDateField;
    TPadraoendereco: TStringField;
    TPadraocomplemento: TStringField;
    TPadraocep: TStringField;
    TPadraoidcidades: TIntegerField;
    TPadraobairro: TStringField;
    TPadraoidestados: TStringField;
    TPadraocnpj: TStringField;
    TPadraoie: TStringField;
    TPadraocpf: TStringField;
    TPadraorg: TStringField;
    TPadraoemail: TStringField;
    TPadraotelefone1: TStringField;
    TPadraotelefone2: TStringField;
    TPadraocelular: TStringField;
    TPadraofax: TStringField;
    TPadraoobs: TMemoField;
    TPadraoidusuarios: TIntegerField;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    DSUsuarios: TDataSource;
    cxGrid1DBTableView1idclientes: TcxGridDBColumn;
    cxGrid1DBTableView1ativo: TcxGridDBColumn;
    cxGrid1DBTableView1tipopessoa: TcxGridDBColumn;
    cxGrid1DBTableView1fantasia: TcxGridDBColumn;
    cxGrid1DBTableView1razaosocial: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1endereco: TcxGridDBColumn;
    cxGrid1DBTableView1complemento: TcxGridDBColumn;
    cxGrid1DBTableView1cep: TcxGridDBColumn;
    cxGrid1DBTableView1idcidades: TcxGridDBColumn;
    cxGrid1DBTableView1bairro: TcxGridDBColumn;
    cxGrid1DBTableView1idestados: TcxGridDBColumn;
    cxGrid1DBTableView1cnpj: TcxGridDBColumn;
    cxGrid1DBTableView1ie: TcxGridDBColumn;
    cxGrid1DBTableView1cpf: TcxGridDBColumn;
    cxGrid1DBTableView1rg: TcxGridDBColumn;
    cxGrid1DBTableView1email: TcxGridDBColumn;
    cxGrid1DBTableView1telefone1: TcxGridDBColumn;
    cxGrid1DBTableView1telefone2: TcxGridDBColumn;
    cxGrid1DBTableView1celular: TcxGridDBColumn;
    cxGrid1DBTableView1fax: TcxGridDBColumn;
    cxGrid1DBTableView1obs: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    Label3: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label8: TLabel;
    cxDBMaskEdit1: TcxDBMaskEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label9: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label10: TLabel;
    Label11: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label12: TLabel;
    cxDBMaskEdit2: TcxDBMaskEdit;
    cxDBMaskEdit3: TcxDBMaskEdit;
    Label13: TLabel;
    Label14: TLabel;
    cxDBMaskEdit4: TcxDBMaskEdit;
    Label15: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label16: TLabel;
    cxDBMaskEdit5: TcxDBMaskEdit;
    cxDBMaskEdit6: TcxDBMaskEdit;
    Label17: TLabel;
    Label18: TLabel;
    cxDBMaskEdit7: TcxDBMaskEdit;
    Label19: TLabel;
    cxDBMaskEdit8: TcxDBMaskEdit;
    Label20: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label21: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    Label22: TLabel;
    cxDBMemo1: TcxDBMemo;
    TabSheet3: TTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel2: TPanel;
    Label23: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label24: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    Label25: TLabel;
    cxDBRadioGroup1: TcxDBRadioGroup;
    DSContatoCli: TDataSource;
    ContatoCli: TFDQuery;
    ContatoCliidcontatos: TFDAutoIncField;
    ContatoCliidclientes: TIntegerField;
    ContatoClinome: TStringField;
    ContatoClicargo: TStringField;
    ContatoClitelefone1: TStringField;
    ContatoClitelefone2: TStringField;
    ContatoClicelular: TStringField;
    ContatoCliemail: TStringField;
    ContatoCliidusuarios: TIntegerField;
    cxGridDBTableView1nome: TcxGridDBColumn;
    cxGridDBTableView1cargo: TcxGridDBColumn;
    cxGridDBTableView1telefone1: TcxGridDBColumn;
    cxGridDBTableView1telefone2: TcxGridDBColumn;
    cxGridDBTableView1celular: TcxGridDBColumn;
    cxGridDBTableView1email: TcxGridDBColumn;
    cxGridDBTableView1idusuarios: TcxGridDBColumn;
    Label2: TLabel;
    NomeCliente: TcxDBTextEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    Label26: TLabel;
    Label27: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    cxDBMaskEdit9: TcxDBMaskEdit;
    cxDBMaskEdit10: TcxDBMaskEdit;
    cxDBMaskEdit11: TcxDBMaskEdit;
    Label31: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    TPadraonomecidade: TStringField;
    TPadraoapelido: TStringField;
    TPadraopecasproduzidas: TIntegerField;
    TPadraopecasdescartadas: TIntegerField;
    TPadraopecasentregues: TIntegerField;
    Panel3: TPanel;
    Label32: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label33: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    Label34: TLabel;
    cxDBSpinEdit5: TcxDBSpinEdit;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure ContatoCliNewRecord(DataSet: TDataSet);
    procedure PageControl1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmClientes: TfrmClientes;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmClientes.ContatoCliNewRecord(DataSet: TDataSet);
begin
  inherited;
  ContatoCli.FieldByName('idusuarios').Value := CodigoUsuarioSistema;
  NomeCliente.SetFocus;
end;

procedure TfrmClientes.FormCreate(Sender: TObject);
begin
  inherited;
  Cidades.Open;
  Estado.Open;
  Usuarios.Open;
  ContatoCli.Open;
end;

procedure TfrmClientes.PageControl1Change(Sender: TObject);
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
     DataSetFirst1.DataSource := DSContatoCli;
     DataSetPrior1.DataSource := DSContatoCli;
     DataSetNext1.DataSource := DSContatoCli;
     DataSetLast1.DataSource := DSContatoCli;
     DataSetInsert1.DataSource := DSContatoCli;
     DataSetDelete1.DataSource := DSContatoCli;
     DataSetEdit1.DataSource := DSContatoCli;
     DataSetPost1.DataSource := DSContatoCli;
     DataSetCancel1.DataSource := DSContatoCli;
     DataSetRefresh1.DataSource := DSContatoCli;
  end;

end;

procedure TfrmClientes.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATACADASTRO').Value := Now;
  TPadrao.FieldByName('ATIVO').Value := 'S';
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('IDESTADOS').Value := 'SP';
  TPadrao.FieldByName('IDCIDADES').Value := 3701;
  TPadrao.FieldByName('TIPOPESSOA').Value := 'J';
end;

end.
