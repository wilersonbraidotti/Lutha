unit ufrmRelatEstoque;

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
  TfrmRelatEstoque = class(TfrmPadraoRelat)
    TPadraoidpecas: TStringField;
    TPadraoativo: TStringField;
    TPadraodescricao: TStringField;
    TPadraoidunidades: TStringField;
    TPadraodescricaodet: TMemoField;
    TPadraoidmateriais: TIntegerField;
    TPadraoidpolegada: TStringField;
    TPadraocomprimento: TBCDField;
    TPadraotratamento: TStringField;
    TPadraoimposto: TBCDField;
    TPadraolucro: TBCDField;
    TPadraovalortotal: TBCDField;
    TPadraoestoqueinicial: TIntegerField;
    TPadraoestoqueminimo: TIntegerField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdepedabertos: TIntegerField;
    TPadraoqtdeaproduzir: TIntegerField;
    TPadraoqtdeaentregar: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    TPadraoqtdedescartada: TIntegerField;
    TPadraoestoqueprevisto: TIntegerField;
    TPadraoestoqueatual: TIntegerField;
    TPadraodatacadastro: TDateField;
    TPadraodultvenda: TDateField;
    TPadraovlrultvenda: TBCDField;
    TPadraopdfpeca: TStringField;
    TPadraoidusuarios: TIntegerField;
    TPadraototalvendas: TBCDField;
    TPadraodescmaterial: TStringField;
    TPadraoapelido: TStringField;
    cxCheckBox1: TcxCheckBox;
    cxCheckBox4: TcxCheckBox;
    cxCheckBox5: TcxCheckBox;
    cxCheckBox6: TcxCheckBox;
    cxCheckBox7: TcxCheckBox;
    cxCheckBox8: TcxCheckBox;
    cxCheckBox9: TcxCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatEstoque: TfrmRelatEstoque;

implementation

{$R *.dfm}

procedure TfrmRelatEstoque.cxButton11Click(Sender: TObject);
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
     TPadrao.SQL.Add( 'SELECT p.*, m.descricao descmaterial, u.apelido FROM pecas p, materiais m, usuarios u where m.idmateriais = p.idmateriais and u.idusuarios = p.idusuarios' );
     TPadrao.SQL.Add( ' AND ((p.DATACADASTRO >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND (p.DATACADASTRO <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

     if cxCheckBox2.Checked then begin
        TPadrao.SQL.Add( ' AND p.idmateriais = ' + '''' + Cliente.FieldByName('idmateriais').AsString + '''' );
        cFiltro := cFiltro + ' - Material: ' + Copy( Cliente.FieldByName('descricao').AsString, 1, 15 );
     end;
     if cxCheckBox3.Checked then begin
        TPadrao.SQL.Add( ' AND p.idpolegada = ' + '''' + Fornec.FieldByName('idpolegada').AsString + '''' );
        cFiltro := cFiltro + ' - Medida: ' + Copy( Fornec.FieldByName('idpolegada').AsString, 1, 15 );
     end;
     if cxCheckBox1.Checked then begin
        TPadrao.SQL.Add( ' AND p.estoqueatual > 0');
        cFiltro := cFiltro + ' - Estoque Atual > 0';
     end;
     if cxCheckBox4.Checked then begin
        TPadrao.SQL.Add( ' AND p.estoqueprevisto > 0');
        cFiltro := cFiltro + ' - Estoque Previsto > 0';
     end;
     if cxCheckBox5.Checked then begin
        TPadrao.SQL.Add( ' AND p.estoqueminimo > 0');
        cFiltro := cFiltro + ' - Estoque Minimo > 0';
     end;
     if cxCheckBox6.Checked then begin
        TPadrao.SQL.Add( ' AND p.qtdepedabertos > 0');
        cFiltro := cFiltro + ' - Ped em Aberto > 0';
     end;
     if cxCheckBox7.Checked then begin
        TPadrao.SQL.Add( ' AND p.qtdeaentregar > 0');
        cFiltro := cFiltro + ' - Peças a Entregar > 0';
     end;
     if cxCheckBox8.Checked then begin
        TPadrao.SQL.Add( ' AND p.qtdedescartada > 0');
        cFiltro := cFiltro + ' - Peças Descartadas > 0';
     end;
     if cxCheckBox9.Checked then begin
        TPadrao.SQL.Add( ' AND p.estoqueatual < p.estoqueminimo' );
        cFiltro := cFiltro + ' - Estoque Atual < Estoque Minimo';
     end;

     TPadrao.SQL.Add( 'ORDER BY ' + self.OrdemRelatCampo[1].Strings[EscolheOrdem.ItemIndex] + cOrdem );

     TPadrao.Open;

     CriaColunas(Sender, TPadrao);
     {
     Dados.Columns[9].Width := 70;
     Dados.Columns[10].Width := 70;

     Dados.Columns[7].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[7].Width := 110;
     colprop := Dados.Columns[7].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00';

     Dados.Columns[7].Summary.FooterKind := skSum;
     Dados.Columns[9].Summary.FooterKind := skSum;
     Dados.Columns[10].Summary.FooterKind := skSum; }

    end;
end;


procedure TfrmRelatEstoque.FormCreate(Sender: TObject);
begin
  inherited;
  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório do Estoque');
  self.TituloRelat[1] := 'Relatório do Estoque';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Código Peca');
  self.OrdemRelat[1].Add('Descrição');
  self.OrdemRelat[1].Add('Estoque Atual');
  self.OrdemRelat[1].Add('Estoque Previsto');
  self.OrdemRelat[1].Add('Material');
  self.OrdemRelat[1].Add('Medida');
  self.OrdemRelat[1].Add('Valor Total');
  self.OrdemRelat[1].Add('Data Cadastro');
  self.OrdemRelat[1].Add('Data Ult Venda');
  self.OrdemRelat[1].Add('Estoque Inicial');
  self.OrdemRelat[1].Add('Estoque Minimo');
  self.OrdemRelat[1].Add('Qtde Produzida');
  self.OrdemRelat[1].Add('Qtde Ped Abertos');
  self.OrdemRelat[1].Add('Qtde a Produzir');
  self.OrdemRelat[1].Add('Qtde a Entregar');
  self.OrdemRelat[1].Add('Qtde Entregue');
  self.OrdemRelat[1].Add('Qtde Descartada');

  self.OrdemRelatCampo[1] := TStringList.Create;
  self.OrdemRelatCampo[1].Add('idpecas');
  self.OrdemRelatCampo[1].Add('descricao');
  self.OrdemRelatCampo[1].Add('estoqueatual');
  self.OrdemRelatCampo[1].Add('estoqueprevisto');
  self.OrdemRelatCampo[1].Add('idmateriais');
  self.OrdemRelatCampo[1].Add('idpolegada');
  self.OrdemRelatCampo[1].Add('valortotal');
  self.OrdemRelatCampo[1].Add('datacadastro');
  self.OrdemRelatCampo[1].Add('dultvenda');
  self.OrdemRelatCampo[1].Add('estoqueinicial');
  self.OrdemRelatCampo[1].Add('estoqueminimo');
  self.OrdemRelatCampo[1].Add('qtdeproduzida');
  self.OrdemRelatCampo[1].Add('qtdepedabertos');
  self.OrdemRelatCampo[1].Add('qtdeaproduzir');
  self.OrdemRelatCampo[1].Add('qtdeaentregar');
  self.OrdemRelatCampo[1].Add('qtdeentregue');
  self.OrdemRelatCampo[1].Add('qtdedescartada');

  TipoRelatorio.ItemIndex := 0;
  TipoRelatorioPropertiesCloseUp(Sender);

end;

end.
