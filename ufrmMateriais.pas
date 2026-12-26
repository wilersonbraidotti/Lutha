unit ufrmMateriais;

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
  cxButtons, Vcl.ExtCtrls, cxCalendar, cxCurrencyEdit, cxSpinEdit;

type
  TfrmMateriais = class(TfrmPadraoMan)
    TPadraoidmateriais: TFDAutoIncField;
    TPadraodescricao: TStringField;
    TPadraoidunidades: TStringField;
    TPadraovalorkg: TBCDField;
    TPadraovalormp: TBCDField;
    TPadraoudatacompra: TDateField;
    TPadraovlrultcompra: TBCDField;
    TPadraoidusuarios: TIntegerField;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label5: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label6: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label7: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    Label8: TLabel;
    Unidades: TFDQuery;
    DSUnidades: TDataSource;
    Usuarios: TFDQuery;
    DSUsuarios: TDataSource;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    Unidadesidunidades: TStringField;
    Unidadesdescricao: TStringField;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    TPadraoapelido: TStringField;
    cxGrid1DBTableView1idmateriais: TcxGridDBColumn;
    cxGrid1DBTableView1descricao: TcxGridDBColumn;
    cxGrid1DBTableView1idunidades: TcxGridDBColumn;
    cxGrid1DBTableView1valorkg: TcxGridDBColumn;
    cxGrid1DBTableView1valormp: TcxGridDBColumn;
    cxGrid1DBTableView1udatacompra: TcxGridDBColumn;
    cxGrid1DBTableView1vlrultcompra: TcxGridDBColumn;
    cxGrid1DBTableView1apelido: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMateriais: TfrmMateriais;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmMateriais.FormCreate(Sender: TObject);
begin
  inherited;
  Usuarios.Open;
  Unidades.Open;
end;

procedure TfrmMateriais.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('idusuarios').Value := CodigoUsuarioSistema;
end;

end.
