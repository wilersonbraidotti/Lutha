unit ufrmEtiquetas;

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
  cxButtons, Vcl.ExtCtrls, cxSpinEdit, dxmdaset;

type
  TfrmEtiquetas = class(TfrmPadraoMan)
    TPadraoidetiquetas: TFDAutoIncField;
    TPadraoidpecas: TStringField;
    TPadraoidpedidos: TStringField;
    TPadraoqtde: TIntegerField;
    TPadraoidordemservico: TIntegerField;
    TPadraocliente: TStringField;
    TPadraocopias: TIntegerField;
    cxGrid1DBTableView1idetiquetas: TcxGridDBColumn;
    cxGrid1DBTableView1idpecas: TcxGridDBColumn;
    cxGrid1DBTableView1idpedidos: TcxGridDBColumn;
    cxGrid1DBTableView1qtde: TcxGridDBColumn;
    cxGrid1DBTableView1idordemservico: TcxGridDBColumn;
    cxGrid1DBTableView1cliente: TcxGridDBColumn;
    cxGrid1DBTableView1copias: TcxGridDBColumn;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label4: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    Label7: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    DSPecas: TDataSource;
    Pecas: TFDQuery;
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
    Etiqueta: TfrxReport;
    TEtiqueta: TdxMemData;
    TEtiquetaidetiquetas: TIntegerField;
    TEtiquetaidpecas: TStringField;
    TEtiquetaidpedidos: TStringField;
    TEtiquetaqtde: TIntegerField;
    TEtiquetaidordemservico: TIntegerField;
    TEtiquetacliente: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure cxButton13Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEtiquetas: TfrmEtiquetas;

implementation

{$R *.dfm}

procedure TfrmEtiquetas.cxButton13Click(Sender: TObject);
var i,nCopias: integer;
begin
//  inherited;
  TEtiqueta.Open;
  while not TEtiqueta.eof do
      TEtiqueta.Delete;
  TPadrao.First;
  while not TPadrao.Eof do begin
     nCopias := TPadraocopias.Value;
     i := 1;
     while (i <= nCopias ) do begin
         TEtiqueta.Insert;
         TEtiquetaidpecas.Value := TPadraoidpecas.Value;
         TEtiquetaidpedidos.Value := TPadraoidpedidos.Value;
         TEtiquetaqtde.Value := TPadraoqtde.Value;
         TEtiquetaidordemservico.Value := TPadraoidordemservico.Value;
         TEtiquetacliente.Value := TPadraocliente.Value;
         TEtiqueta.Post;
         i := i + 1;
     end;
     TPadrao.Next;
  end;
  TPadrao.First;
  Etiqueta.ShowReport(True);
  TEtiqueta.Close;
end;

procedure TfrmEtiquetas.FormCreate(Sender: TObject);
begin
  inherited;
  Pecas.Open;
end;

procedure TfrmEtiquetas.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadraoqtde.Value := 1;
  TPadraoidordemservico.Value := 0;
  TPadraocopias.Value := 1;
  cxDBLookupComboBox1.SetFocus;

end;

end.
