unit ufrmFuncionarios;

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
  cxButtons, Vcl.ExtCtrls, cxMemo, cxCalendar, cxCheckBox, cxSpinEdit, cxImage, cxButtonEdit, Vcl.ExtDlgs;

type
  TfrmFuncionarios = class(TfrmPadraoMan)
    TabSheet3: TTabSheet;
    DSEstadoCivil: TDataSource;
    EstadoCivil: TFDQuery;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    DSEstado: TDataSource;
    Estado: TFDQuery;
    Estadoidestados: TStringField;
    Estadodescricao: TStringField;
    Estadoregiao: TStringField;
    Estadoibge: TIntegerField;
    Cidades: TFDQuery;
    Cidadesidcidades: TFDAutoIncField;
    Cidadesnomecidade: TStringField;
    Cidadesidestados: TStringField;
    Cidadesibge: TIntegerField;
    Cidadesibge7: TIntegerField;
    DSCidades: TDataSource;
    ContatoFun: TFDQuery;
    DSContatoFun: TDataSource;
    EstadoCivilidestadocivil: TStringField;
    EstadoCivildescricao: TStringField;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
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
    Label14: TLabel;
    NomeFuncionario: TcxDBTextEdit;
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
    Label4: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label5: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label20: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label9: TLabel;
    cxDBMaskEdit1: TcxDBMaskEdit;
    Label10: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label11: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label12: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label16: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    Label17: TLabel;
    cxDBMaskEdit5: TcxDBMaskEdit;
    Label19: TLabel;
    cxDBMaskEdit7: TcxDBMaskEdit;
    Label22: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label23: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    Label24: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label25: TLabel;
    cxDBMaskEdit4: TcxDBMaskEdit;
    Label32: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label13: TLabel;
    Label15: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    TPadraoidfuncionarios: TFDAutoIncField;
    TPadraodatacadastro: TDateField;
    TPadraonome: TStringField;
    TPadraoapelido: TStringField;
    TPadraoestadocivil: TStringField;
    TPadraonascimento: TDateField;
    TPadraoendereco: TStringField;
    TPadraocomplemento: TStringField;
    TPadraobairro: TStringField;
    TPadraoidcidades: TIntegerField;
    TPadraocep: TStringField;
    TPadraoidestados: TStringField;
    TPadraotelefone: TStringField;
    TPadraocelular: TStringField;
    TPadraoadmissao: TDateField;
    TPadraodemissao: TDateField;
    TPadraocpf: TStringField;
    TPadraorg: TStringField;
    TPadraoemail: TStringField;
    TPadraofoto: TStringField;
    TPadraoidusuarios: TIntegerField;
    ContatoFunidcontatos: TFDAutoIncField;
    ContatoFunidfuncionarios: TIntegerField;
    ContatoFunnome: TStringField;
    ContatoFuncargo: TStringField;
    ContatoFuntelefone1: TStringField;
    ContatoFuntelefone2: TStringField;
    ContatoFuncelular: TStringField;
    ContatoFunemail: TStringField;
    ContatoFunidusuarios: TIntegerField;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    Label27: TLabel;
    Label33: TLabel;
    cxDBDateEdit4: TcxDBDateEdit;
    Label34: TLabel;
    cxImage1: TcxImage;
    Button1: TButton;
    cxGrid1DBTableView1idfuncionarios: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1nome: TcxGridDBColumn;
    cxGrid1DBTableView1apelido: TcxGridDBColumn;
    cxGrid1DBTableView1estadocivil: TcxGridDBColumn;
    cxGrid1DBTableView1nascimento: TcxGridDBColumn;
    cxGrid1DBTableView1endereco: TcxGridDBColumn;
    cxGrid1DBTableView1complemento: TcxGridDBColumn;
    cxGrid1DBTableView1bairro: TcxGridDBColumn;
    cxGrid1DBTableView1idcidades: TcxGridDBColumn;
    cxGrid1DBTableView1cep: TcxGridDBColumn;
    cxGrid1DBTableView1idestados: TcxGridDBColumn;
    cxGrid1DBTableView1telefone: TcxGridDBColumn;
    cxGrid1DBTableView1celular: TcxGridDBColumn;
    cxGrid1DBTableView1admissao: TcxGridDBColumn;
    cxGrid1DBTableView1demissao: TcxGridDBColumn;
    cxGrid1DBTableView1cpf: TcxGridDBColumn;
    cxGrid1DBTableView1rg: TcxGridDBColumn;
    cxGrid1DBTableView1email: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    OpenPictureDialog1: TOpenPictureDialog;
    Label18: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    TPadraoapelidousuario: TStringField;
    TPadraonestadocivil: TStringField;
    TPadraonomecidade: TStringField;
    cxDBDateEdit2: TcxDBDateEdit;
    TPadraoobs: TBlobField;
    procedure FormCreate(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure ContatoFunNewRecord(DataSet: TDataSet);
    procedure cxImage1DblClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure Button1Click(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFuncionarios: TfrmFuncionarios;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmFuncionarios.Button1Click(Sender: TObject);
begin
  inherited;
  if TPadrao.State = dsEdit then Begin
     TPadrao.FieldByName( 'FOTO').AsString := '';
     cxImage1.Picture.Assign(nil);
  end

end;

procedure TfrmFuncionarios.ContatoFunNewRecord(DataSet: TDataSet);
begin
  inherited;
  ContatoFun.FieldByName('idusuarios').Value := CodigoUsuarioSistema;
  NomeFuncionario.SetFocus;
end;

procedure TfrmFuncionarios.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State in [dsEdit,dsInsert] then Begin
        TPadrao.FieldByName( 'FOTO').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmFuncionarios.cxImage1DblClick(Sender: TObject);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State in [dsEdit,dsInsert] then Begin
        TPadrao.FieldByName( 'FOTO').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmFuncionarios.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxImage1.Picture.Assign(nil);
  if TPadrao.FieldByName( 'FOTO').AsString <> '' then begin
     try
        cxImage1.Picture.LoadFromFile( TPadrao.FieldByName( 'FOTO').AsString );
     except
        cxImage1.Picture.Assign(nil);
        Abort;
     end;
  end;

end;

procedure TfrmFuncionarios.FormCreate(Sender: TObject);
begin
  inherited;
  Cidades.Open;
  Estado.Open;
  Usuarios.Open;
  ContatoFun.Open;
  EstadoCivil.Open;
end;

procedure TfrmFuncionarios.PageControl1Change(Sender: TObject);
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
     DataSetFirst1.DataSource := DSContatoFun;
     DataSetPrior1.DataSource := DSContatoFun;
     DataSetNext1.DataSource := DSContatoFun;
     DataSetLast1.DataSource := DSContatoFun;
     DataSetInsert1.DataSource := DSContatoFun;
     DataSetDelete1.DataSource := DSContatoFun;
     DataSetEdit1.DataSource := DSContatoFun;
     DataSetPost1.DataSource := DSContatoFun;
     DataSetCancel1.DataSource := DSContatoFun;
     DataSetRefresh1.DataSource := DSContatoFun;
  end;
end;

procedure TfrmFuncionarios.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATACADASTRO').Value := Now;
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('IDESTADOS').Value := 'SP';
  TPadrao.FieldByName('IDCIDADES').Value := 3701;
  TPadrao.FieldByName('ESTADOCIVIL').Value := 'S';
end;

end.
