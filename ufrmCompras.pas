unit ufrmCompras;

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
  cxButtons, Vcl.ExtCtrls, cxCurrencyEdit, cxCalendar, cxSpinEdit, cxButtonEdit, Vcl.ExtDlgs, ShellAPI, dxGDIPlusClasses;

type
  TfrmCompras = class(TfrmPadraoMan)
    TPadraoidcompras: TFDAutoIncField;
    TPadraoidfornecedores: TIntegerField;
    TPadraonf: TStringField;
    TPadraoserie: TStringField;
    TPadraodata: TDateField;
    TPadraototalnf: TBCDField;
    TPadraoidusuarios: TIntegerField;
    DSFornecedores: TDataSource;
    Fornecedores: TFDQuery;
    Fornecedoresidfornecedores: TFDAutoIncField;
    Fornecedoresativo: TStringField;
    Fornecedoresfantasia: TStringField;
    Fornecedoresrazaosocial: TStringField;
    Fornecedoresdatacadastro: TDateField;
    Fornecedoresidramoatividade: TFDAutoIncField;
    Fornecedoresendereco: TStringField;
    Fornecedorescomplemento: TStringField;
    Fornecedorescep: TStringField;
    Fornecedoresidcidades: TIntegerField;
    Fornecedoresbairro: TStringField;
    Fornecedoresidestados: TStringField;
    Fornecedorescnpj: TStringField;
    Fornecedoresie: TStringField;
    Fornecedoresemail: TStringField;
    Fornecedorestelefone1: TStringField;
    Fornecedorestelefone2: TStringField;
    Fornecedorescelular: TStringField;
    Fornecedoresfax: TStringField;
    Fornecedoresobs: TMemoField;
    Fornecedoresidusuarios: TIntegerField;
    cxGrid1DBTableView1idcompras: TcxGridDBColumn;
    cxGrid1DBTableView1idfornecedores: TcxGridDBColumn;
    cxGrid1DBTableView1nf: TcxGridDBColumn;
    cxGrid1DBTableView1serie: TcxGridDBColumn;
    cxGrid1DBTableView1data: TcxGridDBColumn;
    cxGrid1DBTableView1totalnf: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    PanelCompras: TPanel;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label10: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label5: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label21: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    PanelItensCompras: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    TPadraorazaosocial: TStringField;
    TPadraoapelido: TStringField;
    ActionItens: TActionList;
    PrimeiroItem: TDataSetFirst;
    AnteriorItem: TDataSetPrior;
    ProximoItens: TDataSetNext;
    UltimoItem: TDataSetLast;
    IncluirItens: TDataSetInsert;
    ExcluirItens: TDataSetDelete;
    EditarItens: TDataSetEdit;
    GravarItens: TDataSetPost;
    CancelarItens: TDataSetCancel;
    AtualizarItens: TDataSetRefresh;
    DSItens: TDataSource;
    Itens: TFDQuery;
    Itensidcomprasitens: TFDAutoIncField;
    Itensidcompras: TIntegerField;
    Itensidmateriais: TIntegerField;
    Itensidunidades: TStringField;
    Itensnrcert: TStringField;
    Itensidusuarios: TIntegerField;
    DSUnidades: TDataSource;
    Unidades: TFDQuery;
    Unidadesidunidades: TStringField;
    Unidadesdescricao: TStringField;
    PanelOperacoes: TPanel;
    cxButton12: TcxButton;
    cxButton14: TcxButton;
    cxButton15: TcxButton;
    cxButton16: TcxButton;
    cxButton17: TcxButton;
    cxButton18: TcxButton;
    cxButton19: TcxButton;
    cxButton20: TcxButton;
    cxButton21: TcxButton;
    cxGridDBTableView2idmateriais: TcxGridDBColumn;
    cxGridDBTableView2idunidades: TcxGridDBColumn;
    cxGridDBTableView2qtde: TcxGridDBColumn;
    cxGridDBTableView2nrcert: TcxGridDBColumn;
    cxGridDBTableView2idusuarios: TcxGridDBColumn;
    Label6: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Materiais: TFDQuery;
    Materiaisidmateriais: TFDAutoIncField;
    Materiaisdescricao: TStringField;
    Materiaisidunidades: TFDAutoIncField;
    Materiaisvalorkg: TBCDField;
    Materiaisvalormp: TBCDField;
    Materiaisudatacompra: TDateField;
    Materiaisvlrultcompra: TBCDField;
    Materiaisidusuarios: TIntegerField;
    DSMateriais: TDataSource;
    Label7: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    Label8: TLabel;
    Label9: TLabel;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    Label11: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label24: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    Label12: TLabel;
    Itensqtde: TBCDField;
    cxDBTextEdit5: TcxDBTextEdit;
    OpenPictureDialog1: TOpenPictureDialog;
    cxGrid1Level2: TcxGridLevel;
    cxGrid1DBTableView2: TcxGridDBTableView;
    cxGrid1DBTableView2idmateriais: TcxGridDBColumn;
    cxGrid1DBTableView2idunidades: TcxGridDBColumn;
    cxGrid1DBTableView2qtde: TcxGridDBColumn;
    cxGrid1DBTableView2nrcert: TcxGridDBColumn;
    cxGrid1DBTableView2idusuarios: TcxGridDBColumn;
    DSItensGrid: TDataSource;
    ItensGrid: TFDQuery;
    ItensGrididcomprasitens: TFDAutoIncField;
    ItensGrididcompras: TIntegerField;
    ItensGrididmateriais: TIntegerField;
    ItensGrididunidades: TStringField;
    ItensGridqtde: TBCDField;
    ItensGridnrcert: TStringField;
    ItensGridpdfcqmp: TStringField;
    ItensGrididusuarios: TIntegerField;
    VerPeca: TPanel;
    Label30: TLabel;
    Image2: TImage;
    Label31: TLabel;
    Itenspdfcqmp: TStringField;
    cxButton22: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure ItensNewRecord(DataSet: TDataSet);
    procedure ItensBeforeEdit(DataSet: TDataSet);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBTextEdit3Exit(Sender: TObject);
    procedure ExcluirItensExecute(Sender: TObject);
    procedure VerPecaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ItensBeforeDelete(DataSet: TDataSet);
    procedure ItensBeforePost(DataSet: TDataSet);
    procedure cxButton22Click(Sender: TObject);
    procedure ItensAfterPost(DataSet: TDataSet);
    procedure ItensBeforeCancel(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCompras: TfrmCompras;
  InsereItens: Boolean;

implementation

{$R *.dfm}

uses uprincipal, ufrmVerLog;

procedure TfrmCompras.cxButton22Click(Sender: TObject);
begin
  inherited;
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := VarToStr(Itens.Fields[0].Value);
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Itens Ped Compra';
   frmVerLog.Log.Refresh;

end;

procedure TfrmCompras.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     if Itens.State in [dsEdit,dsInsert] then Begin
        Itens.FieldByName( 'PDFCQMP').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmCompras.cxDBTextEdit3Exit(Sender: TObject);
begin
  inherited;
  if Itens.State = dsInsert then
     Itenspdfcqmp.Value := OpenPictureDialog1.InitialDir + '\' + Itensnrcert.AsString + '.pdf';
end;

procedure TfrmCompras.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  PanelItensCompras.Visible := ((TPadrao.State <> dsInsert) and (TPadrao.RecordCount > 0));
end;

procedure TfrmCompras.ExcluirItensExecute(Sender: TObject);
begin
  inherited;
   if MessageDlg('Deseja Realmente Excluir este Material ?', mtInformation, [mbYes,mbNo],0) = mrYes then
      Itens.Delete
  else Abort;
end;

procedure TfrmCompras.FormActivate(Sender: TObject);
begin
  inherited;
  frmLutha.NomeJanela.Caption := '[Compras]';
end;

procedure TfrmCompras.FormCreate(Sender: TObject);
begin
  inherited;
  Fornecedores.Open;
  Usuarios.Open;
  Unidades.Open;
  Materiais.Open;
  Itens.Open;
  ItensGrid.Open;

  OpenPictureDialog1.InitialDir := frmLutha.EscolheEmpresaPastaCQMP.AsString + '\';

end;

procedure TfrmCompras.ItensAfterPost(DataSet: TDataSet);
begin
  inherited;
  if InsereItens then begin
     GravaLog('I', 'Itens Ped Compra', Itens, Itensidcomprasitens.AsString);
     InsereItens := False;
  end;
end;

procedure TfrmCompras.ItensBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  InsereItens := False;
end;

procedure TfrmCompras.ItensBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  GravaLog('E', 'Itens Ped Compra', Itens, Itensidcomprasitens.AsString);
end;

procedure TfrmCompras.ItensBeforeEdit(DataSet: TDataSet);
begin
  inherited;
  cxDBLookupComboBox1.SetFocus;
end;

procedure TfrmCompras.ItensBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Itens.State = dsEdit then GravaLog('A', 'Itens Ped Compra', Itens, Itensidcomprasitens.AsString);
end;

procedure TfrmCompras.ItensNewRecord(DataSet: TDataSet);
begin
  inherited;
  InsereItens := True;
  Itens.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  Itens.FieldByName('IDUNIDADES').Value := 'KG';
  cxDBLookupComboBox1.SetFocus;
end;

procedure TfrmCompras.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATA').Value := Now;
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
end;

procedure OpenPDF(aFile : TFileName; TypeForm : Integer = SW_NORMAL);
var
  Pdir: PChar;
begin
  GetMem(pDir, 256);
  StrPCopy(pDir, aFile);
  ShellExecute(0, nil, Pchar(aFile), nil, Pdir, TypeForm);
  FreeMem(pdir, 256);
end;


procedure TfrmCompras.VerPecaClick(Sender: TObject);
begin
  inherited;
  OpenPDF(Itens.FieldByName( 'PDFCQMP').AsString, SW_SHOWMAXIMIZED);
end;

end.
