unit ufrmAjusteEstoque;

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
  cxButtons, Vcl.ExtCtrls, cxCalendar, cxSpinEdit, cxMemo, Vcl.Buttons;

type
  TfrmAjusteEstoque = class(TfrmPadraoMan)
    TPadraoidajusteestoque: TFDAutoIncField;
    TPadraoidpecas: TStringField;
    TPadraodescricao: TStringField;
    TPadraodatajuste: TDateField;
    TPadraoobs: TMemoField;
    TPadraomaisoumenos: TStringField;
    TPadraoqtde: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    cxGrid1DBTableView1idajusteestoque: TcxGridDBColumn;
    cxGrid1DBTableView1idpecas: TcxGridDBColumn;
    cxGrid1DBTableView1descricao: TcxGridDBColumn;
    cxGrid1DBTableView1datajuste: TcxGridDBColumn;
    cxGrid1DBTableView1obs: TcxGridDBColumn;
    cxGrid1DBTableView1maisoumenos: TcxGridDBColumn;
    cxGrid1DBTableView1qtde: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    Pecas: TFDQuery;
    DSPecas: TDataSource;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label6: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label25: TLabel;
    cxDBLookupComboBox9: TcxDBLookupComboBox;
    cxDBComboBox1: TcxDBComboBox;
    Label21: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    TPadraoapelido2: TStringField;
    Pecasidpecas: TStringField;
    Pecasativo: TStringField;
    Pecasdescricao: TStringField;
    Pecasidunidades: TStringField;
    Pecasdescricaodet: TMemoField;
    Pecasidmateriais: TIntegerField;
    Pecasidpolegada: TStringField;
    Pecascomprimento: TBCDField;
    Pecastratamento: TStringField;
    Pecasimposto: TBCDField;
    Pecaslucro: TBCDField;
    Pecasvalortotal: TBCDField;
    Pecasestoqueinicial: TIntegerField;
    Pecasestoqueminimo: TIntegerField;
    Pecasqtdeproduzida: TIntegerField;
    Pecasqtdepedabertos: TIntegerField;
    Pecasqtdeaproduzir: TIntegerField;
    Pecasqtdeaentregar: TIntegerField;
    Pecasqtdeentregue: TIntegerField;
    Pecasqtdedescartada: TIntegerField;
    Pecasestoqueprevisto: TIntegerField;
    Pecasestoqueatual: TIntegerField;
    Pecasdatacadastro: TDateField;
    Pecasdultvenda: TDateField;
    Pecasvlrultvenda: TBCDField;
    Pecaspdfpeca: TStringField;
    Pecasidusuarios: TIntegerField;
    Pecastotalvendas: TBCDField;
    Label5: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label7: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    Label8: TLabel;
    cxDBSpinEdit5: TcxDBSpinEdit;
    Label9: TLabel;
    cxDBMemo1: TcxDBMemo;
    TabSheet3: TTabSheet;
    DSFilial: TDataSource;
    Filial: TFDQuery;
    Filialidpecas: TStringField;
    Filialdescricao: TStringField;
    Filialestoqueatual: TIntegerField;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxGridDBTableView2idpecas: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2estoqueatual: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure TPadraoAfterPost(DataSet: TDataSet);
    procedure TPadraoAfterDelete(DataSet: TDataSet);
    procedure cxGridDBTableView2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem,
      AFocusedItem: TcxCustomGridTableItem);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAjusteEstoque: TfrmAjusteEstoque;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmAjusteEstoque.cxGridDBTableView2FocusedItemChanged(Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  cxGridDBTableView2.OptionsBehavior.IncSearch := not AFocusedItem.Editable;
end;

procedure TfrmAjusteEstoque.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxDBComboBox1.Enabled := (TPadrao.State = dsInsert);
end;

procedure TfrmAjusteEstoque.FormCreate(Sender: TObject);
begin
  inherited;
  Usuarios.Open;
  Pecas.Open;
  Filial.Open;
end;

procedure TfrmAjusteEstoque.TPadraoAfterDelete(DataSet: TDataSet);
begin
  inherited;
  Pecas.Refresh;
end;

procedure TfrmAjusteEstoque.TPadraoAfterPost(DataSet: TDataSet);
begin
  inherited;
  Pecas.Refresh;
end;

procedure TfrmAjusteEstoque.TPadraoBeforePost(DataSet: TDataSet);
begin
  inherited;
  TPadraoDescricao.Value := PecasDescricao.Value;
end;

procedure TfrmAjusteEstoque.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadraodatajuste.Value := Now;
  TPadraomaisoumenos.Value := '+';
  TPadraoqtde.Value := 1;
  TPadraoidusuarios.Value := CodigoUsuarioSistema;
  cxDBLookupComboBox1.SetFocus;
end;

end.
