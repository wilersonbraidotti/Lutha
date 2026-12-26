unit ufrmOrcamentos;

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
  cxButtons, Vcl.ExtCtrls, cxButtonEdit, cxCurrencyEdit, cxCalendar, cxSpinEdit, cxGroupBox, cxRadioGroup, cxMemo,
  cxCheckBox;

type
  TfrmOrcamentos = class(TfrmPadraoMan)
    DSItens: TDataSource;
    Itens: TFDQuery;
    Itensidorcamento: TIntegerField;
    Itensnitem: TIntegerField;
    Itensidpecas: TStringField;
    Itensdescricao: TStringField;
    Itensidunidades: TStringField;
    Itensquantidade: TIntegerField;
    Itensvalorunitario: TBCDField;
    Itensvalortotal: TBCDField;
    Itensobs: TStringField;
    Itensidusuarios: TIntegerField;
    ActionItens: TActionList;
    PrimeiroItem: TDataSetFirst;
    AnteriorItem: TDataSetPrior;
    ProximoItens: TDataSetNext;
    UltimoItem: TDataSetLast;
    IncluirItens: TDataSetInsert;
    ExcluirItens: TDataSetDelete;
    EditarItens: TDataSetEdit;
    GravarItens: TDataSetPost;
    CancelarItens: TDataSetCancel;
    AtualizarItens: TDataSetRefresh;
    PanelCompras: TPanel;
    Label1: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    PanelItensCompras: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label24: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    PanelOperacoes: TPanel;
    Label12: TLabel;
    cxButton12: TcxButton;
    cxButton14: TcxButton;
    cxButton15: TcxButton;
    cxButton16: TcxButton;
    cxButton17: TcxButton;
    cxButton18: TcxButton;
    cxButton19: TcxButton;
    cxButton20: TcxButton;
    cxButton21: TcxButton;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    cxDBTextEdit5: TcxDBTextEdit;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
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
    DSClientes: TDataSource;
    Clientes: TFDQuery;
    Clientesidclientes: TFDAutoIncField;
    Clientesativo: TStringField;
    Clientestipopessoa: TStringField;
    Clientesfantasia: TStringField;
    Clientesrazaosocial: TStringField;
    Clientesdatacadastro: TDateField;
    Clientesendereco: TStringField;
    Clientescomplemento: TStringField;
    Clientescep: TStringField;
    Clientesidcidades: TIntegerField;
    Clientesbairro: TStringField;
    Clientesidestados: TStringField;
    Clientescnpj: TStringField;
    Clientesie: TStringField;
    Clientescpf: TStringField;
    Clientesrg: TStringField;
    Clientesemail: TStringField;
    Clientestelefone1: TStringField;
    Clientestelefone2: TStringField;
    Clientescelular: TStringField;
    Clientesfax: TStringField;
    Clientesobs: TMemoField;
    Clientespecasproduzidas: TIntegerField;
    Clientespecasdescartadas: TIntegerField;
    Clientespecasentregues: TIntegerField;
    Clientesidusuarios: TIntegerField;
    DSVendedor: TDataSource;
    Vendedor: TFDQuery;
    Vendedoridvendedores: TFDAutoIncField;
    Vendedornome: TStringField;
    Vendedortelefone1: TStringField;
    Vendedortelefone2: TStringField;
    Vendedorcelular: TStringField;
    Vendedoremail: TStringField;
    Vendedoridusuarios: TIntegerField;
    DSTransportadora: TDataSource;
    Transportadora: TFDQuery;
    Label3: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label13: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    Label14: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label15: TLabel;
    cxDBLookupComboBox7: TcxDBLookupComboBox;
    Label16: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label17: TLabel;
    cxDBMemo1: TcxDBMemo;
    cxDBRadioGroup1: TcxDBRadioGroup;
    Label18: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    Label19: TLabel;
    Label20: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBRadioGroup2: TcxDBRadioGroup;
    Label22: TLabel;
    cxDBLookupComboBox8: TcxDBLookupComboBox;
    Transportadoraidtransportadora: TFDAutoIncField;
    Transportadorarazaosocial: TStringField;
    Transportadorafantasia: TStringField;
    Transportadoradatacadastro: TDateField;
    Transportadoraendereco: TStringField;
    Transportadoracomplemento: TStringField;
    Transportadoracep: TStringField;
    Transportadoraidcidades: TIntegerField;
    Transportadorabairro: TStringField;
    Transportadoraidestados: TStringField;
    Transportadoracnpj: TStringField;
    Transportadoraie: TStringField;
    Transportadoraemail: TStringField;
    Transportadoratelefone1: TStringField;
    Transportadoratelefone2: TStringField;
    Transportadoracelular: TStringField;
    Transportadorafax: TStringField;
    Transportadoraobs: TMemoField;
    Transportadoraidusuarios: TIntegerField;
    Panel2: TPanel;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBCheckBox7: TcxDBCheckBox;
    cxDBCheckBox8: TcxDBCheckBox;
    cxDBCheckBox9: TcxDBCheckBox;
    DSUnidades: TDataSource;
    Unidades: TFDQuery;
    Unidadesidunidades: TStringField;
    Unidadesdescricao: TStringField;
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
    Pecaspdfpeca: TStringField;
    Pecasidusuarios: TIntegerField;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    Label23: TLabel;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxGridDBTableView2nitem: TcxGridDBColumn;
    cxGridDBTableView2idpecas: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2idunidades: TcxGridDBColumn;
    cxGridDBTableView2quantidade: TcxGridDBColumn;
    cxGridDBTableView2valorunitario: TcxGridDBColumn;
    cxGridDBTableView2valortotal: TcxGridDBColumn;
    Ultimo: TFDQuery;
    Ultimoqtde: TLargeintField;
    cxDBTextEdit8: TcxDBTextEdit;
    ItensGrid: TFDQuery;
    DSItensGrid: TDataSource;
    ItensGrididorcamento: TIntegerField;
    ItensGridnitem: TIntegerField;
    ItensGrididpecas: TStringField;
    ItensGriddescricao: TStringField;
    ItensGrididunidades: TStringField;
    ItensGridquantidade: TIntegerField;
    ItensGridvalorunitario: TBCDField;
    ItensGridvalortotal: TBCDField;
    ItensGridobs: TStringField;
    ItensGrididusuarios: TIntegerField;
    cxGrid1Level2: TcxGridLevel;
    cxGrid1DBTableView2: TcxGridDBTableView;
    cxGrid1DBTableView2nitem: TcxGridDBColumn;
    cxGrid1DBTableView2idpecas: TcxGridDBColumn;
    cxGrid1DBTableView2descricao: TcxGridDBColumn;
    cxGrid1DBTableView2idunidades: TcxGridDBColumn;
    cxGrid1DBTableView2quantidade: TcxGridDBColumn;
    cxGrid1DBTableView2valorunitario: TcxGridDBColumn;
    cxGrid1DBTableView2valortotal: TcxGridDBColumn;
    cxGrid1DBTableView2idusuarios: TcxGridDBColumn;
    cxGrid1DBTableView1idorcamento: TcxGridDBColumn;
    cxGrid1DBTableView1idclientes: TcxGridDBColumn;
    cxGrid1DBTableView1idpedidos: TcxGridDBColumn;
    cxGrid1DBTableView1data: TcxGridDBColumn;
    cxGrid1DBTableView1dataprevista: TcxGridDBColumn;
    cxGrid1DBTableView1validade: TcxGridDBColumn;
    cxGrid1DBTableView1idvendedor: TcxGridDBColumn;
    cxGrid1DBTableView1contato: TcxGridDBColumn;
    cxGrid1DBTableView1totalitens: TcxGridDBColumn;
    cxGrid1DBTableView1desconto: TcxGridDBColumn;
    cxGrid1DBTableView1valortotal: TcxGridDBColumn;
    cxGrid1DBTableView1status: TcxGridDBColumn;
    cxGrid1DBTableView1formapag: TcxGridDBColumn;
    cxGrid1DBTableView1prazoentrega: TcxGridDBColumn;
    cxGrid1DBTableView1tipofrete: TcxGridDBColumn;
    cxGrid1DBTableView1idtransportadora: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    cxDBLookupComboBox9: TcxDBLookupComboBox;
    Label25: TLabel;
    TPadraonomecliente: TStringField;
    TPadraonomevendedor: TStringField;
    TPadraonometransportadora: TStringField;
    TPadraoapelido: TStringField;
    cxButton22: TcxButton;
    ROrcamento: TfrxReport;
    DSRItems: TfrxDBDataset;
    TPadraoestado: TStringField;
    Itensnomeunidade: TStringField;
    Clientescidade: TStringField;
    TPadraocidade: TStringField;
    cxButton23: TcxButton;
    Label26: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label27: TLabel;
    Label28: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    TPadraovalorfrete: TBCDField;
    Label29: TLabel;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    TPadraototalorcamento: TBCDField;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure ItensNewRecord(DataSet: TDataSet);
    procedure ItensBeforePost(DataSet: TDataSet);
    procedure cxDBCurrencyEdit4Exit(Sender: TObject);
    procedure ItensAfterPost(DataSet: TDataSet);
    procedure ExcluirItensExecute(Sender: TObject);
    procedure cxDBLookupComboBox1PropertiesCloseUp(Sender: TObject);
    procedure ItensAfterDelete(DataSet: TDataSet);
    procedure ItensAfterInsert(DataSet: TDataSet);
    procedure cxButton22Click(Sender: TObject);
    procedure ROrcamentoBeforePrint(Sender: TfrxReportComponent);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure DSItensDataChange(Sender: TObject; Field: TField);
    procedure cxDBLookupComboBox1Exit(Sender: TObject);
    procedure ItensAfterEdit(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure ItensBeforeCancel(DataSet: TDataSet);
    procedure ItensBeforeDelete(DataSet: TDataSet);
    procedure cxButton23Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOrcamentos: TfrmOrcamentos;
  InsereItens: Boolean;

implementation

{$R *.dfm}

uses uprincipal, ufrmVerLog;

procedure TfrmOrcamentos.cxButton22Click(Sender: TObject);
begin
  inherited;
  ROrcamento.ShowReport(True);
end;

procedure TfrmOrcamentos.cxButton23Click(Sender: TObject);
begin
  inherited;
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := Itensidorcamento.AsString+Itensnitem.AsString;
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Itens Orcamento';
   frmVerLog.Log.Refresh;
end;

procedure TfrmOrcamentos.cxDBCurrencyEdit4Exit(Sender: TObject);
begin
  inherited;
  if Itens.State in [dsEdit,dsInsert] then
     ItensValorTotal.Value := (ItensValorUnitario.Value * ItensQuantidade.Value);
end;

procedure TfrmOrcamentos.cxDBLookupComboBox1Exit(Sender: TObject);
begin
  inherited;
  if Itens.State in [dsEdit,dsInsert] then begin
     Itensidunidades.Value := pecasidunidades.Value;
     Itensvalorunitario.Value := pecasvalortotal.Value;
  end;
end;

procedure TfrmOrcamentos.cxDBLookupComboBox1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if Itens.State in [dsEdit,dsInsert] then
     ItensDescricao.Value := PecasDescricao.Value;
end;

procedure TfrmOrcamentos.DSItensDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  cxDBLookupComboBox1.Enabled := (Itens.State = dsInsert);
  cxDBLookupComboBox9.Enabled := (Itens.State = dsInsert);
end;

procedure TfrmOrcamentos.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  PanelItensCompras.Visible := (TPadrao.State <> dsInsert) and (TPadrao.RecordCount > 0);
end;

procedure TfrmOrcamentos.ExcluirItensExecute(Sender: TObject);
begin
  inherited;
   if MessageDlg('Deseja Realmente Excluir este Item ?', mtInformation, [mbYes,mbNo],0) = mrYes then begin
      Itens.Delete;
      TPadrao.Refresh;
   end
   else Abort;
end;

procedure TfrmOrcamentos.FormActivate(Sender: TObject);
begin
  inherited;
  frmLutha.NomeJanela.Caption := '[Orçamentos]';
end;

procedure TfrmOrcamentos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmLutha.PanelMenu.Visible := (frmLutha.MDIChildCount = 1);
  inherited;
end;

procedure TfrmOrcamentos.FormCreate(Sender: TObject);
begin
  inherited;
  Itens.Open;
  Usuarios.Open;
  Clientes.Open;
  Vendedor.Open;
  Transportadora.Open;
  Unidades.Open;
  Ultimo.Open;
  Pecas.Open;
  ItensGrid.Open;
  frxPDFExport1.DefaultPath := frmLutha.EscolheEmpresa.FieldByName('PASTAORCAMENTO').AsString;
end;

procedure TfrmOrcamentos.ItensAfterDelete(DataSet: TDataSet);
Var nItem: Integer;
begin
  inherited;
  ItensGrid.Refresh;
  nItem := 1;
  Itens.First;
  while not Itens.Eof do begin
     Itens.Edit;
     Itensnitem.Value := nItem;
     Itens.Post;
     Itens.Next;
     nItem := nItem + 1;
  end;
  Itens.First;
end;

procedure TfrmOrcamentos.ItensAfterEdit(DataSet: TDataSet);
begin
  inherited;
  cxDBTextEdit5.SetFocus;
end;

procedure TfrmOrcamentos.ItensAfterInsert(DataSet: TDataSet);
begin
  inherited;
  ItensGrid.Refresh;
end;

procedure TfrmOrcamentos.ItensAfterPost(DataSet: TDataSet);
begin
  inherited;

  if InsereItens then begin
     GravaLog('I', 'Itens Orcamento', Itens, Itensidorcamento.AsString+Itensnitem.AsString);
     InsereItens := False;
  end;

  TPadrao.Refresh;
  Itens.Refresh;
  ItensGrid.Refresh;
end;

procedure TfrmOrcamentos.ItensBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  InsereItens := False;
end;

procedure TfrmOrcamentos.ItensBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  GravaLog('E', 'Itens Orcamento', Itens, Itensidorcamento.AsString+Itensnitem.AsString);
end;

procedure TfrmOrcamentos.ItensBeforePost(DataSet: TDataSet);
begin
  inherited;
  if ItensValorUnitario.Value = 0 then begin
     ShowMessage( 'Valor do Item não pode ser zero !!!');
     Abort;
  end;
  if ItensQuantidade.Value = 0 then begin
     ShowMessage( 'Qtde do Item não pode ser zero !!!');
     Abort;
  end;
  ItensDescricao.Value := PecasDescricao.Value;
  ItensValorTotal.Value := (ItensValorUnitario.Value * ItensQuantidade.Value);
  if Itens.State = dsEdit then GravaLog('A', 'Itens Orcamento', Itens, Itensidorcamento.AsString+Itensnitem.AsString);


end;

procedure TfrmOrcamentos.ItensNewRecord(DataSet: TDataSet);
begin
  inherited;

  InsereItens := True;

  Ultimo.Refresh;
  Itensidorcamento.Value := TPadraoidorcamento.Value;
  Itens.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  Itensnitem.Value := Ultimo.FieldByName('qtde').AsInteger + 1;
  ItensQuantidade.Value := 1;
  ItensValorunitario.Value := 0;
  ItensValorTotal.Value := 0;
  Itensidunidades.Value := 'CX';
  Itensvalorunitario.Value := pecasvalortotal.Value;

  if cxDBLookupComboBox1.Enabled then cxDBLookupComboBox1.SetFocus
  else cxDBTextEdit5.SetFocus;

end;

procedure TfrmOrcamentos.ROrcamentoBeforePrint(Sender: TfrxReportComponent);
Var Year, Month, Day, Hour, Min, Sec, MSec: Word;
    Mes,Pos: String;
    Present: TDateTime;
begin
  inherited;

  Present := TPadrao.FieldByName('DATA').Value;
  DecodeDate(Present, Year, Month, Day);

  if Month = 1 then Mes := 'Janeiro';
  if Month = 2 then Mes := 'Fevereiro';
  if Month = 3 then Mes := 'Marco';
  if Month = 4 then Mes := 'Abril';
  if Month = 5 then Mes := 'Maio';
  if Month = 6 then Mes := 'Junho';
  if Month = 7 then Mes := 'Julho';
  if Month = 8 then Mes := 'Agosto';
  if Month = 9 then Mes := 'Setembro';
  if Month = 10 then Mes := 'Outubro';
  if Month = 11 then Mes := 'Novembro';
  if Month = 12 then Mes := 'Dezembro';

  if (Sender.Name = 'dataextenso') then begin
     (Sender as TfrxMemoView).Lines.Text := 'Piracicaba, ' + IntToStr( Day ) + ' de ' + Mes + ' de ' + IntToStr( Year );
  end;

end;

procedure TfrmOrcamentos.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATA').Value := Now;
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('VALIDADE').Value := Date + 10;
  TPadrao.FieldByName('TIPOFRETE').Value := 'F';
  TPadrao.FieldByName('IDTRANSPORTADORA').Value := 1;
  TPadrao.FieldByName('IDVENDEDOR').Value := 1;
  TPadrao.FieldByName('TOTALITENS').Value := 0;
  TPadrao.FieldByName('DESCONTO').Value := 0;
  TPadrao.FieldByName('VALORTOTAL').Value := 0;
  TPadrao.FieldByName('STATUS').Value := 'E';
  TPadrao.FieldByName('MATERIAPRIMA').Value := 'S';
  TPadrao.FieldByName('TRATTERMICO').Value := 'S';
  TPadrao.FieldByName('EMBALAGEM').Value := 'S';
  TPadrao.FieldByName('TRANSPORTE').Value := 'S';
  TPadrao.FieldByName('ICMS').Value := 'S';
  TPadrao.FieldByName('IPI').Value := 'S';
  TPadrao.FieldByName('PRECOFIXO').Value := 'S';
  TPadrao.FieldByName('PRECOREAJ').Value := 'S';
  TPadrao.FieldByName('TITANIO').Value := 'S';
end;

end.
