unit ufrmRelatQuali;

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
  TfrmRelatQuali = class(TfrmPadraoRelat)
    TPadraoidordemservico: TIntegerField;
    TPadraoetapa: TIntegerField;
    TPadraoqtdemovimento: TIntegerField;
    TPadraoqtdeaprovada: TIntegerField;
    TPadraoqtdeperda: TIntegerField;
    TPadraodata: TDateField;
    TPadraoobs: TMemoField;
    TPadraostatus: TStringField;
    TPadraoidfuncionarios: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    TPadraofuncionario: TStringField;
    TPadraoapelido: TStringField;
    TPadraoidpecas: TStringField;
    TPadraodescricao: TStringField;
    TPadraodataentregue: TDateField;
    TPadraodataprevista: TDateField;
    TPadraoidclientes: TIntegerField;
    TPadraorazaosocial: TStringField;
    TPadraoqtdeaproduzir: TIntegerField;
    TPadraoqtdepedido: TIntegerField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    Medidas: TFDQuery;
    Medidasidordemservico: TIntegerField;
    Medidasetapa: TIntegerField;
    Medidasidtipomedidas: TIntegerField;
    Medidasdesenho: TStringField;
    Medidasmaximo: TStringField;
    Medidasminimo: TStringField;
    Medidasnomemedida: TStringField;
    DSRMedidas: TfrxDBDataset;
    DSMedidas: TDataSource;
    procedure cxButton11Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatQuali: TfrmRelatQuali;

implementation

{$R *.dfm}

procedure TfrmRelatQuali.cxButton11Click(Sender: TObject);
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
     TPadrao.SQL.Add( '   SELECT m.*, f.apelido funcionario, u.apelido apelido,' );
     TPadrao.SQL.Add( '       p.idpecas, p.descricao,p.dataentregue,p.dataprevista, p.idclientes,' );
     TPadrao.SQL.Add( '       c.razaosocial,p.qtdeaproduzir, p.qtdepedido, p.qtdeproduzida, p.qtdeentregue' );
     TPadrao.SQL.Add( 'from qualidade m, funcionarios f, usuarios u, pedidositens p, clientes c' );
     TPadrao.SQL.Add( 'where m.idfuncionarios = f.idfuncionarios' );
     TPadrao.SQL.Add( 'and m.idusuarios = u.idusuarios' );
     TPadrao.SQL.Add( 'and m.idordemservico = p.idordemservico' );
     TPadrao.SQL.Add( 'and p.idclientes = c.idclientes' );
     TPadrao.SQL.Add( ' AND ((m.DATA >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (m.DATA <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

     if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND p.idclientes = ' + Cliente.FieldByName('idclientes').AsString );
        cFiltro := cFiltro + ' - Cliente: ' + Copy( Cliente.FieldByName('razaosocial').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND m.idfuncionarios = ' + Fornec.FieldByName('idfuncionarios').AsString );
        cFiltro := cFiltro + ' - Func: ' + Copy( Fornec.FieldByName('apelido').AsString, 1, 15 );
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
{     Dados.Columns[6].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[6].Width := 110;
     colprop := Dados.Columns[6].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00'; }

     Dados.Columns[2].Summary.FooterKind := skSum;
     Dados.Columns[3].Summary.FooterKind := skSum;
     Dados.Columns[4].Summary.FooterKind := skSum;
     Dados.Columns[18].Summary.FooterKind := skSum;
     Dados.Columns[19].Summary.FooterKind := skSum;
     Dados.Columns[20].Summary.FooterKind := skSum;
     Dados.Columns[21].Summary.FooterKind := skSum;

    end;
end;

procedure TfrmRelatQuali.FormCreate(Sender: TObject);
begin
  inherited;

  Medidas.Open;

  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Qualidade');
  self.TituloRelat[1] := 'Relatório Detalhado de Qualidade';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data');
  self.OrdemRelat[1].Add('Qtde Movimento');
  self.OrdemRelat[1].Add('Qtde Aprovada');
  self.OrdemRelat[1].Add('Qtde Perda');
  self.OrdemRelat[1].Add('Status');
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
  self.OrdemRelatCampo[1].Add('m.data');
  self.OrdemRelatCampo[1].Add('m.qtdemovimento');
  self.OrdemRelatCampo[1].Add('m.qtdeaprovada');
  self.OrdemRelatCampo[1].Add('m.qtdeperda');
  self.OrdemRelatCampo[1].Add('m.status');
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
