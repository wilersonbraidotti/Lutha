unit ufrmRelatVendas;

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
  TfrmRelatVendas = class(TfrmPadraoRelat)
    cxCheckBox1: TcxCheckBox;
    cxLookupComboBox1: TcxLookupComboBox;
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
    TPadraoidordemservico: TFDAutoIncField;
    TPadraoidpedidos: TStringField;
    TPadraoidclientes: TIntegerField;
    TPadraoitem: TIntegerField;
    TPadraoidpecas: TStringField;
    TPadraodescricao: TStringField;
    TPadraoidunidades: TStringField;
    TPadraoestoqueatual: TIntegerField;
    TPadraoqtdepedido: TIntegerField;
    TPadraosaldo: TIntegerField;
    TPadraoqtdeproducao: TIntegerField;
    TPadraoqtdeminima: TIntegerField;
    TPadraoqtdeestoque: TIntegerField;
    TPadraoqtdeaproduzir: TIntegerField;
    TPadraoqtdemovimento: TIntegerField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdedescartada: TIntegerField;
    TPadraoqtdeaentregar: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    TPadraosaldoentrega: TIntegerField;
    TPadraovalorunitario: TBCDField;
    TPadraovalortotal: TBCDField;
    TPadraoobs: TMemoField;
    TPadraodataprevista: TDateField;
    TPadraodataentregue: TDateField;
    TPadraostatus: TStringField;
    TPadraopdfcqmp: TStringField;
    TPadraopdfcqtt: TStringField;
    TPadraoidusuarios: TIntegerField;
    TPadraodatapedido: TDateField;
    TPadraodataentrega: TDateField;
    TPadraovendedor: TStringField;
    TPadraorazaosocial: TStringField;
    TPadraoobsp: TMemoField;
    TPadraoqtdeitens: TIntegerField;
    TPadraovalortotalp: TBCDField;
    TPadraoqtdepedidos: TIntegerField;
    TPadraoqtdeproduzidap: TIntegerField;
    TPadraoqtdedescartadap: TIntegerField;
    TPadraoqtdeentreguep: TIntegerField;
    TPadraoqtdeaentregarp: TIntegerField;
    TPadraosaldoentregap: TIntegerField;
    TPadraoorcamento: TIntegerField;
    TPadraoapelido: TStringField;
    TPadraodescstatus: TStringField;
    cxCheckBox4: TcxCheckBox;
    cxComboBox1: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
    procedure cxCheckBox4Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatVendas: TfrmRelatVendas;
  cSQL: String;

implementation

{$R *.dfm}

procedure TfrmRelatVendas.cxButton11Click(Sender: TObject);
var colprop : TcxCurrencyEditProperties;
    cOrdem: String;
begin
  inherited;
  cFiltro := '';

  if OrdemASC.Checked then cOrdem := ' ASC' else cOrdem := ' DESC';

  if TipoRelatorio.ItemIndex = 0 then begin

     if TPadrao.Active then TPadrao.Close;

     Dados.DataController.DataSource := DSPadrao;

     TPadrao.SQL.Text := cSQL;
     TPadrao.SQL.Add( ' AND ((p.DATAPEDIDO >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (p.DATAPEDIDO <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

     if cxCheckBox1.Checked then begin
        TPadrao.SQL.Add( ' AND pi.idpecas = ' + '''' + Pecas.FieldByName('idpecas').AsString + '''' );
        cFiltro := cFiltro + ' - Peça: ' + Copy( Pecas.FieldByName('descricao').AsString, 1, 15 );
     end;
     if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND pi.idclientes = ' + Cliente.FieldByName('idclientes').AsString );
        cFiltro := cFiltro + ' - Cliente: ' + Copy( Cliente.FieldByName('razaosocial').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND p.idvendedores = ' + Fornec.FieldByName('idvendedores').AsString );
        cFiltro := cFiltro + ' - Vend: ' + Copy( Fornec.FieldByName('nome').AsString, 1, 15 );
     end;
     if cxCheckBox4.Checked then begin
        TPadrao.SQL.Add( ' AND pi.status = ' + '''' + Copy( cxComboBox1.Text, 1, 1 ) + '''');
        cFiltro := cFiltro + ' - Status: ' + Copy( cxComboBox1.Text, 2, 15 );
     end;

     TPadrao.SQL.Add( 'ORDER BY ' + self.OrdemRelatCampo[1].Strings[EscolheOrdem.ItemIndex] + cOrdem );

     TPadrao.Open;

     CriaColunas(Sender, TPadrao);
    {
     Dados.Columns[3].Width := 200;
     Dados.Columns[11].Width := 150;
     Dados.Columns[14].Width := 150;
     Dados.Columns[20].Width := 300; }

     Dados.Columns[15].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[15].Width := 110;
     colprop := Dados.Columns[15].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[16].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[16].Width := 110;
     colprop := Dados.Columns[16].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[14].Summary.FooterKind := skSum;
     Dados.Columns[15].Summary.FooterKind := skSum;
     Dados.Columns[16].Summary.FooterKind := skSum;
     Dados.Columns[17].Summary.FooterKind := skSum;
     Dados.Columns[18].Summary.FooterKind := skSum;
     Dados.Columns[19].Summary.FooterKind := skSum;
     Dados.Columns[20].Summary.FooterKind := skSum;
     Dados.Columns[21].Summary.FooterKind := skSum;
     Dados.Columns[22].Summary.FooterKind := skSum;
     Dados.Columns[23].Summary.FooterKind := skSum;
     Dados.Columns[24].Summary.FooterKind := skSum;
     Dados.Columns[25].Summary.FooterKind := skSum;
     Dados.Columns[26].Summary.FooterKind := skSum;
     Dados.Columns[27].Summary.FooterKind := skSum;
     Dados.Columns[28].Summary.FooterKind := skSum;

    end;
end;


procedure TfrmRelatVendas.cxCheckBox1Click(Sender: TObject);
begin
  inherited;
  cxLookupComboBox1.Visible := cxCheckBox1.Checked;
  if cxLookupComboBox1.Visible then cxLookupComboBox1.SetFocus;

end;

procedure TfrmRelatVendas.cxCheckBox4Click(Sender: TObject);
begin
  inherited;
  cxComboBox1.Visible := cxCheckBox4.Checked;
  if cxComboBox1.Visible then cxComboBox1.SetFocus;
end;

procedure TfrmRelatVendas.FormCreate(Sender: TObject);
begin
  inherited;

  Pecas.Open;

  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Ped.Vendas');
  self.TituloRelat[1] := 'Relatório Detalhado de Ped.Vendas';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data Pedido');
  self.OrdemRelat[1].Add('Ordem Servico');
  self.OrdemRelat[1].Add('Pedido');
  self.OrdemRelat[1].Add('Vendedor');
  self.OrdemRelat[1].Add('Razao Social');
  self.OrdemRelat[1].Add('Usuario');
  self.OrdemRelat[1].Add('Peca');
  self.OrdemRelat[1].Add('Descrição Peça');
  self.OrdemRelat[1].Add('Data Entregue');
  self.OrdemRelat[1].Add('Data Prevista');
  self.OrdemRelat[1].Add('Status');
  self.OrdemRelat[1].Add('Qtde a Produzir');
  self.OrdemRelat[1].Add('Qtde Pedido');
  self.OrdemRelat[1].Add('Qtde Produzida');
  self.OrdemRelat[1].Add('Qtde Entregue');
  self.OrdemRelatCampo[1] := TStringList.Create;
  self.OrdemRelatCampo[1].Add('p.datapedido');
  self.OrdemRelatCampo[1].Add('pi.idordemservico');
  self.OrdemRelatCampo[1].Add('p.idpedidos');
  self.OrdemRelatCampo[1].Add('v.nome');
  self.OrdemRelatCampo[1].Add('c.razaosocial');
  self.OrdemRelatCampo[1].Add('u.apelido');
  self.OrdemRelatCampo[1].Add('pi.idpecas');
  self.OrdemRelatCampo[1].Add('pi.descricao');
  self.OrdemRelatCampo[1].Add('pi.dataentregue');
  self.OrdemRelatCampo[1].Add('pi.dataprevista');
  self.OrdemRelatCampo[1].Add('pi.status');
  self.OrdemRelatCampo[1].Add('pi.qtdeaproduzir');
  self.OrdemRelatCampo[1].Add('pi.qtdepedido');
  self.OrdemRelatCampo[1].Add('pi.qtdeproduzida');
  self.OrdemRelatCampo[1].Add('pi.qtdeentregue');
  TipoRelatorio.ItemIndex := 0;
  TipoRelatorioPropertiesCloseUp(Sender);

end;

procedure TfrmRelatVendas.FormShow(Sender: TObject);
begin
  inherited;
  cSQL := TPadrao.SQL.Text;
end;

end.
