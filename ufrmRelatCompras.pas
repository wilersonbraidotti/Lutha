unit ufrmRelatCompras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, frmPadraoRelatorios, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue,
  dxSkinSilver, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB,
  cxDBData, Vcl.ComCtrls, dxCore, cxDateUtils, Vcl.Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.Client, frxExportText, frxExportRTF, frxExportCSV, frxClass, frxExportPDF, frxDBSet, Vcl.DBActns,
  System.Actions, Vcl.ActnList, FireDAC.Comp.DataSet, Vcl.StdCtrls, cxDropDownEdit, cxCheckBox, cxDBLookupComboBox,
  cxButtons, cxCalendar, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxLookupEdit, cxDBLookupEdit, cxTextEdit, cxDBEdit, cxCurrencyEdit;

type
  TfrmRelatCompras = class(TfrmPadraoRelat)
    TPadraoidcompras: TIntegerField;
    TPadraoidfornecedores: TIntegerField;
    TPadraonf: TStringField;
    TPadraoserie: TStringField;
    TPadraodata: TDateField;
    TPadraototalnf: TBCDField;
    TPadraoidusuarios: TIntegerField;
    TPadraoidmateriais: TIntegerField;
    TPadraoidunidades: TStringField;
    TPadraoqtde: TBCDField;
    TPadraonrcert: TStringField;
    TPadraopdfcqmp: TStringField;
    TPadraorazaosocial: TStringField;
    TPadraodescricaomat: TStringField;
    TPadraoapelido: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatCompras: TfrmRelatCompras;

implementation

{$R *.dfm}

procedure TfrmRelatCompras.cxButton11Click(Sender: TObject);
var colprop : TcxCurrencyEditProperties;
    cOrdem: String;
begin
  inherited;
  cFiltro := '';
  if OrdemASC.Checked then cOrdem := ' ASC' else cOrdem := ' DESC';

  if TipoRelatorio.ItemIndex = 0 then begin

     if TPadrao.Active then TPadrao.Close;

     Dados.DataController.DataSource := DSPadrao;

     TPadrao.SQL.Clear;
     TPadrao.SQL.Add( 'SELECT p.*, i.*, f.razaosocial, m.descricao descricaomat, u.apelido' );
     TPadrao.SQL.Add( 'FROM compras p, comprasitens i, fornecedores f, materiais m, usuarios u' );
     TPadrao.SQL.Add( 'where p.idcompras = i.idcompras' );
     TPadrao.SQL.Add( 'and p.idfornecedores = f.idfornecedores' );
     TPadrao.SQL.Add( 'and i.idmateriais = m.idmateriais and p.idusuarios = u.idusuarios' );
     TPadrao.SQL.Add( ' AND ((p.DATA >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (p.DATA <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

    if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND i.idmateriais = ' + '''' + Cliente.FieldByName('idmateriais').AsString + '''' );
        cFiltro := cFiltro + ' - Material: ' + Copy( Cliente.FieldByName('descricao').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND p.idfornecedores = ' + Fornec.FieldByName('idfornecedores').AsString );
        cFiltro := cFiltro + ' - Fornec: ' + Copy( Fornec.FieldByName('razaosocial').AsString, 1, 15 );
     end;

     TPadrao.SQL.Add( 'ORDER BY ' + self.OrdemRelatCampo[1].Strings[EscolheOrdem.ItemIndex] + cOrdem );

     TPadrao.Open;

     CriaColunas(Sender, TPadrao);

     //Dados.Columns[9].Width := 70;
     Dados.Columns[12].Width := 70;

     Dados.Columns[6].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[6].Width := 110;
     colprop := Dados.Columns[6].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[6].Summary.FooterKind := skSum;
     Dados.Columns[12].Summary.FooterKind := skSum;

    end;
end;

procedure TfrmRelatCompras.FormCreate(Sender: TObject);
begin
  inherited;
  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Compras');
  self.TituloRelat[1] := 'Relatório Detalhado Compras';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data');
  self.OrdemRelat[1].Add('NF');
  self.OrdemRelat[1].Add('Cód Fornecedor');

  self.OrdemRelatCampo[1] := TStringList.Create;
  self.OrdemRelatCampo[1].Add('p.idcompras, p.data');
  self.OrdemRelatCampo[1].Add('p.idcompras, p.nf');
  self.OrdemRelatCampo[1].Add('p.idcompras, p.idfornecedores');
  TipoRelatorio.ItemIndex := 0;
  TipoRelatorioPropertiesCloseUp(Sender);

end;

end.
