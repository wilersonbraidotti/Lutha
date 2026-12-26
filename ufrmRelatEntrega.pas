unit ufrmRelatEntrega;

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
  TfrmRelatEntrega = class(TfrmPadraoRelat)
    TPadraoidordemservico: TIntegerField;
    TPadraonf: TStringField;
    TPadraoserie: TStringField;
    TPadraodataentrega: TDateField;
    TPadraodatadig: TDateField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdetotal: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    TPadraoqtdeentreguep: TIntegerField;
    TPadraosaldo: TIntegerField;
    TPadraocustoentrega: TBCDField;
    TPadraoidclientes: TIntegerField;
    TPadraoidpecas: TStringField;
    TPadraovalortotal: TBCDField;
    TPadraoapelido: TStringField;
    TPadraodescricaoforma: TStringField;
    TPadraoidpecasos: TStringField;
    TPadraodescricao: TStringField;
    TPadraodataentregue: TDateField;
    TPadraodataprevista: TDateField;
    TPadraorazaosocial: TStringField;
    TPadraoqtdeaproduzir: TIntegerField;
    TPadraoqtdepedido: TIntegerField;
    TPadraoqtdeproduzidaos: TIntegerField;
    TPadraoqtdeentregueos: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatEntrega: TfrmRelatEntrega;

implementation

{$R *.dfm}

procedure TfrmRelatEntrega.cxButton11Click(Sender: TObject);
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
     TPadrao.SQL.Add( 'SELECT m.*, u.apelido apelido, f.descricao descricaoforma, p.idpecas idpecasos, p.descricao,' );
     TPadrao.SQL.Add( '       p.dataentregue,p.dataprevista, p.idclientes idclientesos, c.razaosocial, p.qtdeaproduzir,' );
     TPadrao.SQL.Add( '       p.qtdepedido, p.qtdeproduzida qtdeproduzidaos, p.qtdeentregue qtdeentregueos' );
     TPadrao.SQL.Add( 'from entrega m, usuarios u, pedidositens p, clientes c, formaentrega f' );
     TPadrao.SQL.Add( 'where m.idusuarios = u.idusuarios' );
     TPadrao.SQL.Add( ' and m.idordemservico = p.idordemservico' );
     TPadrao.SQL.Add( ' and p.idclientes = c.idclientes' );
     TPadrao.SQL.Add( ' and f.idformaentrega = m.idformaentrega' );
     TPadrao.SQL.Add( ' AND ((m.DATAENTREGA >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (m.DATAENTREGA <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

     if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND p.idclientes = ' + Cliente.FieldByName('idclientes').AsString );
        cFiltro := cFiltro + ' - Cliente: ' + Copy( Cliente.FieldByName('razaosocial').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND m.idformaentrega = ' + Fornec.FieldByName('idformaentrega').AsString );
        cFiltro := cFiltro + ' - Func: ' + Copy( Fornec.FieldByName('descricao').AsString, 1, 15 );
     end;

     TPadrao.SQL.Add( 'ORDER BY ' + self.OrdemRelatCampo[1].Strings[EscolheOrdem.ItemIndex] + cOrdem );

     TPadrao.Open;

     CriaColunas(Sender, TPadrao);

{
     Dados.Columns[3].Width := 200;
     Dados.Columns[11].Width := 150;
     Dados.Columns[14].Width := 150;
     Dados.Columns[20].Width := 300;
 }
     Dados.Columns[11].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[11].Width := 110;
     colprop := Dados.Columns[11].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[16].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[16].Width := 110;
     colprop := Dados.Columns[16].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[6].Summary.FooterKind := skSum;
     Dados.Columns[7].Summary.FooterKind := skSum;
     Dados.Columns[8].Summary.FooterKind := skSum;
     Dados.Columns[9].Summary.FooterKind := skSum;
     Dados.Columns[10].Summary.FooterKind := skSum;
     Dados.Columns[11].Summary.FooterKind := skSum;
     Dados.Columns[16].Summary.FooterKind := skSum;
     Dados.Columns[21].Summary.FooterKind := skSum;
     Dados.Columns[22].Summary.FooterKind := skSum;
     Dados.Columns[23].Summary.FooterKind := skSum;
     Dados.Columns[24].Summary.FooterKind := skSum;

    end;
end;

procedure TfrmRelatEntrega.FormCreate(Sender: TObject);
begin
  inherited;

  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Entrega');
  self.TituloRelat[1] := 'Relatório Detalhado de Entrega';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data Entrega');
  self.OrdemRelat[1].Add('NF');
  self.OrdemRelat[1].Add('Data Digitação');
  self.OrdemRelat[1].Add('Qtde Total');
  self.OrdemRelat[1].Add('Qtde Entregue');
  self.OrdemRelat[1].Add('Saldo');
  self.OrdemRelat[1].Add('Custo Entrega');
  self.OrdemRelat[1].Add('Ordem Servico');
  self.OrdemRelat[1].Add('Funcionario');
  self.OrdemRelat[1].Add('Usuario');
  self.OrdemRelat[1].Add('Peca');
  self.OrdemRelat[1].Add('Descrição Peça');
  self.OrdemRelat[1].Add('Data Entregue');
  self.OrdemRelat[1].Add('Data Prevista');
  self.OrdemRelat[1].Add('Razao Social');
  self.OrdemRelat[1].Add('Qtde a Produzir');
  self.OrdemRelat[1].Add('Qtde Pedido');
  self.OrdemRelat[1].Add('Qtde Produzida');
  self.OrdemRelat[1].Add('Qtde Entregue');

  self.OrdemRelatCampo[1] := TStringList.Create;
  self.OrdemRelatCampo[1].Add('m.dataentrega');
  self.OrdemRelatCampo[1].Add('m.nf');
  self.OrdemRelatCampo[1].Add('m.datadig');
  self.OrdemRelatCampo[1].Add('m.qtdetotal');
  self.OrdemRelatCampo[1].Add('m.qtdeentregue');
  self.OrdemRelatCampo[1].Add('m.saldo');
  self.OrdemRelatCampo[1].Add('m.custoentrega');
  self.OrdemRelatCampo[1].Add('m.idordemservico');
  self.OrdemRelatCampo[1].Add('f.apelido');
  self.OrdemRelatCampo[1].Add('u.apelido');
  self.OrdemRelatCampo[1].Add('p.idpecas');
  self.OrdemRelatCampo[1].Add('p.descricao');
  self.OrdemRelatCampo[1].Add('p.dataentregue');
  self.OrdemRelatCampo[1].Add('p.dataprevista');
  self.OrdemRelatCampo[1].Add('c.razaosocial');
  self.OrdemRelatCampo[1].Add('p.qtdeaproduzir');
  self.OrdemRelatCampo[1].Add('p.qtdepedido');
  self.OrdemRelatCampo[1].Add('p.qtdeproduzida');
  self.OrdemRelatCampo[1].Add('p.qtdeentregue');
  TipoRelatorio.ItemIndex := 0;
  TipoRelatorioPropertiesCloseUp(Sender);
end;

end.
