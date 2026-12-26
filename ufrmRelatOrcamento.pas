unit ufrmRelatOrcamento;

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
  TfrmRelatOrcamento = class(TfrmPadraoRelat)
    TPadraoidorcamento: TFDAutoIncField;
    TPadraoidclientes: TIntegerField;
    TPadraoidpedidos: TStringField;
    TPadraodata: TDateField;
    TPadraodataprevista: TDateField;
    TPadraovalidade: TDateField;
    TPadraoidvendedor: TIntegerField;
    TPadraocontato: TStringField;
    TPadraoobs: TMemoField;
    TPadraototalitens: TBCDField;
    TPadraodesconto: TBCDField;
    TPadraovalortotal: TBCDField;
    TPadraostatus: TStringField;
    TPadraoformapag: TStringField;
    TPadraoprazoentrega: TStringField;
    TPadraomateriaprima: TStringField;
    TPadraotrattermico: TStringField;
    TPadraoembalagem: TStringField;
    TPadraotransporte: TStringField;
    TPadraoicms: TStringField;
    TPadraoipi: TStringField;
    TPadraoprecofixo: TStringField;
    TPadraoprecoreaj: TStringField;
    TPadraotitanio: TStringField;
    TPadraotipofrete: TStringField;
    TPadraoidtransportadora: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    TPadraorazaosocial: TStringField;
    TPadraonomevendedor: TStringField;
    TPadraonometransp: TStringField;
    TPadraoapelido: TStringField;
    TPadraonitem: TIntegerField;
    TPadraoidpecas: TStringField;
    TPadraodescricao: TStringField;
    TPadraoidunidades: TStringField;
    TPadraoquantidade: TIntegerField;
    TPadraovalorunitario: TBCDField;
    TPadraovalortotal_1: TBCDField;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatOrcamento: TfrmRelatOrcamento;

implementation

{$R *.dfm}

procedure TfrmRelatOrcamento.cxButton11Click(Sender: TObject);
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
     TPadrao.SQL.Add( 'SELECT p.*, c.razaosocial, v.nome nomevendedor, t.razaosocial nometransp, u.apelido, i.*' );
     TPadrao.SQL.Add( 'from orcamento p, clientes c,' );
     TPadrao.SQL.Add( '     vendedores v, transportadora t,' );
     TPadrao.SQL.Add( '     usuarios u, orcamentoitens i' );
     TPadrao.SQL.Add( 'where p.idclientes = c.idclientes' );
     TPadrao.SQL.Add( 'and p.idvendedor = v.idvendedores' );
     TPadrao.SQL.Add( 'and p.idtransportadora = t.idtransportadora' );
     TPadrao.SQL.Add( 'and p.idusuarios = u.idusuarios' );
     TPadrao.SQL.Add( 'and p.idorcamento = i.idorcamento' );

     TPadrao.SQL.Add( ' AND ((p.DATA >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (p.DATA <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

    if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND p.idclientes = ' + Cliente.FieldByName('idclientes').AsString );
        cFiltro := cFiltro + ' - Cliente: ' + Copy( Cliente.FieldByName('razaosocial').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND p.idvendedor = ' + Fornec.FieldByName('idvendedores').AsString );
        cFiltro := cFiltro + ' - Vend: ' + Copy( Fornec.FieldByName('nome').AsString, 1, 15 );
     end;

     TPadrao.SQL.Add( 'ORDER BY ' + self.OrdemRelatCampo[1].Strings[EscolheOrdem.ItemIndex] + cOrdem );

     TPadrao.Open;

     CriaColunas(Sender, TPadrao);

     Dados.Columns[13].Width := 70;
     Dados.Columns[15].Width := 70;

     Dados.Columns[13].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[13].Width := 110;
     colprop := Dados.Columns[13].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[13].Summary.FooterKind := skSum;
     Dados.Columns[15].Summary.FooterKind := skSum;

    end;
end;
procedure TfrmRelatOrcamento.FormCreate(Sender: TObject);
begin
  inherited;
  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Orçamentos');
  self.TituloRelat[1] := 'Relatório Detalhado Orçamentos';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data');
  self.OrdemRelat[1].Add('Data Prevista');
  self.OrdemRelat[1].Add('Data Validade');
  self.OrdemRelat[1].Add('Valor Total');
  self.OrdemRelat[1].Add('Status');
  self.OrdemRelat[1].Add('Forma Pagamento');
  self.OrdemRelat[1].Add('Cliente');
  self.OrdemRelat[1].Add('Vendedor');
  self.OrdemRelat[1].Add('Transportadora');
  self.OrdemRelat[1].Add('Usuario');
  self.OrdemRelat[1].Add('Peça');

  self.OrdemRelatCampo[1] := TStringList.Create;
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.data');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.dataprevista');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.validade');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.valortotal');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.status');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.formapag');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.razaosocial');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.nomevendedor');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.nometransp');
  self.OrdemRelatCampo[1].Add('p.idorcamento, p.apelido');
  self.OrdemRelatCampo[1].Add('p.idorcamento, i.idpecas');

  TipoRelatorio.ItemIndex := 0;
  TipoRelatorioPropertiesCloseUp(Sender);
end;

end.
