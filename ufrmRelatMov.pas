unit ufrmRelatMov;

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
  TfrmRelatMov = class(TfrmPadraoRelat)
    TPadraoidordemservico: TIntegerField;
    TPadraoetapa: TIntegerField;
    TPadraoidmaquinas: TIntegerField;
    TPadraodata: TDateField;
    TPadraohorainicial: TTimeField;
    TPadraohorafinal: TTimeField;
    TPadraotempoprevisto: TTimeField;
    TPadraotemporealizado: TTimeField;
    TPadraodiferenca: TTimeField;
    TPadraoidfuncionarios: TIntegerField;
    TPadraoqtde: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    TPadraonomemaquina: TStringField;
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
    cxCheckBox1: TcxCheckBox;
    cxLookupComboBox1: TcxLookupComboBox;
    DSMaq: TDataSource;
    Maq: TFDQuery;
    Maqidmaquinas: TFDAutoIncField;
    Maqnome: TStringField;
    Maqvalorhora: TBCDField;
    procedure FormCreate(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
    procedure cxCheckBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelatMov: TfrmRelatMov;

implementation

{$R *.dfm}

procedure TfrmRelatMov.cxButton11Click(Sender: TObject);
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
     TPadrao.SQL.Add( '   SELECT m.*, m1.nome nomemaquina, f.apelido funcionario, u.apelido apelido,' );
     TPadrao.SQL.Add( '       p.idpecas, p.descricao,p.dataentregue,p.dataprevista, p.idclientes,' );
     TPadrao.SQL.Add( '       c.razaosocial,p.qtdeaproduzir, p.qtdepedido, p.qtdeproduzida, p.qtdeentregue' );
     TPadrao.SQL.Add( 'from movimento m, maquinas m1, funcionarios f, usuarios u, pedidositens p, clientes c' );
     TPadrao.SQL.Add( 'where m1.idmaquinas = m.idmaquinas' );
     TPadrao.SQL.Add( 'and m.idfuncionarios = f.idfuncionarios' );
     TPadrao.SQL.Add( 'and m.idusuarios = u.idusuarios' );
     TPadrao.SQL.Add( 'and m.idordemservico = p.idordemservico' );
     TPadrao.SQL.Add( 'and p.idclientes = c.idclientes' );
     TPadrao.SQL.Add( ' AND ((m.DATA >= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataI.Date ) + '''' + ')' );
     TPadrao.SQL.Add( ' AND  (m.DATA <= ' + '''' + FormatDateTime( 'yyyy-mm-dd', DataF.Date ) + '''' + '))' );

     if cxCheckBox1.Checked then begin
        TPadrao.SQL.Add( ' AND m.idmaquinas = ' + '''' + Maq.FieldByName('idmaquinas').AsString + '''' );
        cFiltro := cFiltro + ' - Maquina: ' + Copy( Maq.FieldByName('nome').AsString, 1, 15 );
     end;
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

     Dados.Columns[3].Width := 200;
     Dados.Columns[11].Width := 150;
     Dados.Columns[14].Width := 150;
     Dados.Columns[20].Width := 300;

{     Dados.Columns[6].PropertiesClassName := 'TcxCurrencyEditProperties';
     Dados.Columns[6].Width := 110;
     colprop := Dados.Columns[6].Properties as TcxCurrencyEditProperties;
     colprop.DisplayFormat := '#,##0.00'; }

     Dados.Columns[12].Summary.FooterKind := skSum;
     Dados.Columns[21].Summary.FooterKind := skSum;
     Dados.Columns[22].Summary.FooterKind := skSum;
     Dados.Columns[23].Summary.FooterKind := skSum;
     Dados.Columns[24].Summary.FooterKind := skSum;

    end;
end;

procedure TfrmRelatMov.cxCheckBox1Click(Sender: TObject);
begin
  inherited;
  cxLookupComboBox1.Visible := cxCheckBox1.Checked;
  if cxLookupComboBox1.Visible then begin
     Maq.First;
     cxLookupComboBox1.ItemIndex := 0;
     cxLookupComboBox1.SetFocus;
  end;

end;

procedure TfrmRelatMov.FormCreate(Sender: TObject);
begin
  inherited;

  Maq.Open;

  TipoRelatorio.Properties.Items.Clear;

  TipoRelatorio.Properties.Items.Add('Relatório Detalhado de Movimento');
  self.TituloRelat[1] := 'Relatório Detalhado de Movimento';
  self.OrdemRelat[1] := TStringList.Create;
  self.OrdemRelat[1].Add('Data');
  self.OrdemRelat[1].Add('Ordem Servico');
  self.OrdemRelat[1].Add('Maquina');
  self.OrdemRelat[1].Add('Tempo Realizado');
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
  self.OrdemRelatCampo[1].Add('m.idordemservico');
  self.OrdemRelatCampo[1].Add('m1.nome');
  self.OrdemRelatCampo[1].Add('m.temporealizado');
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
