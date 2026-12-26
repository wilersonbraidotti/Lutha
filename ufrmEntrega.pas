unit ufrmEntrega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore,
  dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxTextEdit,
  cxDBEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxMemo, cxCurrencyEdit, cxCalendar,
  cxMaskEdit, cxSpinEdit, Vcl.StdCtrls, Vcl.Samples.Spin, cxButtons, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCheckBox, frxClass, frxDBSet;

type
  TfrmEntrega = class(TForm)
    PanelTop: TPanel;
    Label1: TLabel;
    Pesquisar: TcxButton;
    ImprimirDesenho: TcxButton;
    FecharJanela: TcxButton;
    Ordem: TSpinEdit;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    DSUsuarios: TDataSource;
    TPadrao: TFDQuery;
    DSPadrao: TDataSource;
    Pedidos: TFDQuery;
    Pedidosidordemservico: TFDAutoIncField;
    Pedidosidpedidos: TStringField;
    Pedidosidclientes: TIntegerField;
    Pedidositem: TIntegerField;
    Pedidosidpecas: TStringField;
    Pedidosdescricao: TStringField;
    Pedidosidunidades: TStringField;
    Pedidosestoqueatual: TIntegerField;
    Pedidosqtdepedido: TIntegerField;
    Pedidossaldo: TIntegerField;
    Pedidosqtdeproducao: TIntegerField;
    Pedidosqtdeminima: TIntegerField;
    Pedidosqtdeestoque: TIntegerField;
    Pedidosqtdeaproduzir: TIntegerField;
    Pedidosqtdemovimento: TIntegerField;
    Pedidosqtdeproduzida: TIntegerField;
    Pedidosqtdedescartada: TIntegerField;
    Pedidosqtdeentregue: TIntegerField;
    Pedidosqtdeaentregar: TIntegerField;
    Pedidossaldoentrega: TIntegerField;
    Pedidosvalorunitario: TBCDField;
    Pedidosvalortotal: TBCDField;
    Pedidosobs: TMemoField;
    Pedidosdataprevista: TDateField;
    Pedidosdataentregue: TDateField;
    Pedidosstatus: TStringField;
    Pedidospdfcqmp: TStringField;
    Pedidospdfcqtt: TStringField;
    Pedidosidusuarios: TIntegerField;
    Pedidosrazaosocial: TStringField;
    DSPedidos: TDataSource;
    PanelMovimento: TPanel;
    Label21: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Cancelar: TcxButton;
    Gravar: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    PanelPecas: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBSpinEdit2: TcxDBSpinEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBMemo1: TcxDBMemo;
    cxDBSpinEdit3: TcxDBSpinEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    cxDBSpinEdit4: TcxDBSpinEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxButton6: TcxButton;
    cxGrid1DBTableView1dataentrega: TcxGridDBColumn;
    cxGrid1DBTableView1datadig: TcxGridDBColumn;
    cxGrid1DBTableView1idformaentrega: TcxGridDBColumn;
    cxGrid1DBTableView1nf: TcxGridDBColumn;
    cxGrid1DBTableView1serie: TcxGridDBColumn;
    cxGrid1DBTableView1qtdetotal: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeentregue: TcxGridDBColumn;
    cxGrid1DBTableView1saldo: TcxGridDBColumn;
    cxGrid1DBTableView1etiqueta: TcxGridDBColumn;
    cxGrid1DBTableView1custoentrega: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    Label13: TLabel;
    cxDBDateEdit3: TcxDBDateEdit;
    Label14: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label15: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label16: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label17: TLabel;
    cxDBSpinEdit5: TcxDBSpinEdit;
    Label20: TLabel;
    cxDBSpinEdit6: TcxDBSpinEdit;
    Label22: TLabel;
    cxDBSpinEdit7: TcxDBSpinEdit;
    Label23: TLabel;
    cxDBSpinEdit8: TcxDBSpinEdit;
    Label24: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    ExisteQualidade: TFDQuery;
    cxButton5: TcxButton;
    cxButton9: TcxButton;
    FormaE: TFDQuery;
    DSFormaE: TDataSource;
    FormaEidformaentrega: TFDAutoIncField;
    FormaEdescricao: TStringField;
    Etiqueta: TcxButton;
    TPadraoidordemservico: TIntegerField;
    TPadraonf: TStringField;
    TPadraodataentrega: TDateField;
    TPadraodatadig: TDateField;
    TPadraoidformaentrega: TIntegerField;
    TPadraoserie: TStringField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdeaentregar: TIntegerField;
    TPadraoqtdetotal: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    TPadraosaldo: TIntegerField;
    TPadraoetiqueta: TStringField;
    TPadraocustoentrega: TBCDField;
    TPadraoidusuarios: TIntegerField;
    TPadraoidclientes: TIntegerField;
    TPadraoidpecas: TStringField;
    Pedidosstatusa: TStringField;
    TPadraoqtdeentreguep: TIntegerField;
    Label25: TLabel;
    cxDBSpinEdit9: TcxDBSpinEdit;
    cxGrid1DBTableView1qtdeentreguep: TcxGridDBColumn;
    TPadraovalortotal: TBCDField;
    Label26: TLabel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    OSCompleta: TfrxReport;
    DSRMovimento: TfrxDBDataset;
    RMovimento: TFDQuery;
    DSRDados: TfrxDBDataset;
    RDados: TFDQuery;
    RDadositem: TIntegerField;
    RDadosidpecas: TStringField;
    RDadosdescricao: TStringField;
    RDadosidunidades: TStringField;
    RDadosqtdepedido: TIntegerField;
    RDadosqtdeestoque: TIntegerField;
    RDadosqtdeaproduzir: TIntegerField;
    RDadosqtdeaentregar: TIntegerField;
    RDadosidpedidos: TStringField;
    RDadosdatapedido: TDateField;
    RDadosdataentrega: TDateField;
    RDadosidclientes: TIntegerField;
    RDadosrazaosocial: TStringField;
    RDadosapelido: TStringField;
    RDadosdescricaodet: TMemoField;
    RDadosidmateriais: TIntegerField;
    RDadosmaterial: TStringField;
    RDadosidpolegada: TStringField;
    RDadoscomprimento: TBCDField;
    RDadostratamento: TStringField;
    RDadospdfpeca: TStringField;
    RMovimentoidordemservico: TIntegerField;
    RMovimentonf: TStringField;
    RMovimentoserie: TStringField;
    RMovimentodataentrega: TDateField;
    RMovimentodatadig: TDateField;
    RMovimentoidformaentrega: TIntegerField;
    RMovimentoqtdeproduzida: TIntegerField;
    RMovimentoqtdeaentregar: TIntegerField;
    RMovimentoqtdetotal: TIntegerField;
    RMovimentoqtdeentregue: TIntegerField;
    RMovimentoqtdeentreguep: TIntegerField;
    RMovimentosaldo: TIntegerField;
    RMovimentoetiqueta: TStringField;
    RMovimentocustoentrega: TBCDField;
    RMovimentoidusuarios: TIntegerField;
    RMovimentoidclientes: TIntegerField;
    RMovimentoidpecas: TStringField;
    RMovimentovalortotal: TBCDField;
    RMovimentoformaentrega: TStringField;
    Log: TFDQuery;
    Logidlog: TFDAutoIncField;
    Logdatahora: TSQLTimeStampField;
    Logtabela: TStringField;
    Logtipo: TStringField;
    Logcampo: TStringField;
    Logdescricao: TStringField;
    Logidusuario: TIntegerField;
    Logregistro: TStringField;
    Logoperador: TStringField;
    DSLog: TDataSource;
    cxButton22: TcxButton;
    Qualidade: TFDQuery;
    DSQualidade: TDataSource;
    ExisteMovimento: TFDQuery;
    ExisteMovimentoqtde: TLargeintField;
    Verificamovimento: TFDQuery;
    Verificamovimentoqtde: TLargeintField;
    Qualidadeidordemservico: TIntegerField;
    Qualidadeetapa: TIntegerField;
    Qualidadeqtdemovimento: TIntegerField;
    Qualidadeqtdeaprovada: TIntegerField;
    Qualidadeqtdeperda: TIntegerField;
    Qualidadedata: TDateField;
    Qualidadeobs: TMemoField;
    Qualidadestatus: TStringField;
    Qualidadeidfuncionarios: TIntegerField;
    Qualidadeidusuarios: TIntegerField;
    Medidas: TFDQuery;
    Medidasidordemservico: TIntegerField;
    Medidasetapa: TIntegerField;
    Medidasidtipomedidas: TIntegerField;
    Medidasdesenho: TStringField;
    Medidasmaximo: TStringField;
    Medidasminimo: TStringField;
    DSMedidas: TDataSource;
    DSPecasMedidas: TDataSource;
    PecasMedidas: TFDQuery;
    PecasMedidasidpecas: TStringField;
    PecasMedidasidtipomedidas: TIntegerField;
    PecasMedidasdesenho: TStringField;
    PecasMedidasmaximo: TStringField;
    PecasMedidasminimo: TStringField;
    ExisteQualidadeqtde: TLargeintField;
    Pecas: TFDQuery;
    Clientes: TFDQuery;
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
    procedure PesquisarClick(Sender: TObject);
    procedure TPadraoBeforeEdit(DataSet: TDataSet);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FecharJanelaClick(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure cxButton6Click(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure GravarClick(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton9Click(Sender: TObject);
    procedure GeraQualidade(Sender: TObject);
    procedure cxDBSpinEdit4Exit(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure TPadraoAfterDelete(DataSet: TDataSet);
    procedure ImprimirDesenhoClick(Sender: TObject);
    procedure cxButton22Click(Sender: TObject);
    procedure TPadraoAfterPost(DataSet: TDataSet);
    procedure TPadraoBeforeDelete(DataSet: TDataSet);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure TPadraoBeforeCancel(DataSet: TDataSet);
    procedure MedidasAfterPost(DataSet: TDataSet);
    procedure MedidasNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    procedure GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
    { Public declarations }
  end;

var
  frmEntrega: TfrmEntrega;
  InsereItens: Boolean;

implementation

{$R *.dfm}

uses uprincipal, ufrmVerLog;

procedure TfrmEntrega.CancelarClick(Sender: TObject);
begin
TPadrao.Cancel;
   cxGrid1.SetFocus;
end;

procedure TfrmEntrega.cxButton22Click(Sender: TObject);
begin
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := TPadraoidordemservico.AsString+TPadraonf.AsString+TPadraoserie.AsString;
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Entrega';
   frmVerLog.Log.Refresh;
end;

procedure TfrmEntrega.cxButton5Click(Sender: TObject);
begin
  TPadrao.Insert;
  TPadraoidordemservico.Value := Ordem.Value;
  TPadraodatadig.Value := Now;
  TPadraoidformaentrega.Value := 1;

  if Pedidosqtdeproduzida.Value < Pedidossaldoentrega.Value then begin
     TPadraoqtdeproduzida.Value := Pedidosqtdeproduzida.Value;
     ShowMessage( 'Quantidade de Entrega produzida é menor que a do pedido !!! Qtde permitida será a produzida ...' );
     ShowMessage( 'Gere uma nova etapa de produção para completar o pedido !!!' );
     end
  else
     TPadraoqtdeproduzida.Value := Pedidossaldoentrega.Value;

  TPadraoqtdeaentregar.Value := Pedidosqtdeaentregar.Value;
  TPadraoqtdetotal.Value := TPadraoqtdeproduzida.Value + TPadraoqtdeaentregar.Value;
  TPadraoQtdeentregue.Value := 0;
  TPadraosaldo.Value := TPadraoqtdetotal.Value;
  TPadraoetiqueta.Value := 'N';
  TPadraocustoentrega.Value := 0;
  TPadraovalortotal.Value := Pedidosvalortotal.Value;
  TPadraoidusuarios.Value := CodigoUsuarioSistema;
  cxDBDateEdit2.SetFocus;

  cxDBSpinEdit9.Properties.MaxValue := TPadraoqtdeproduzida.Value;
  cxDBSpinEdit4.Properties.MaxValue := TPadraoqtdeaentregar.Value;

  cxDBSpinEdit9.Enabled := (TPadraoqtdeproduzida.Value > 0);
  cxDBSpinEdit4.Enabled := (TPadraoqtdeaentregar.Value > 0);

end;

procedure TfrmEntrega.cxButton6Click(Sender: TObject);
begin
   TPadrao.Edit;
   cxDBSpinEdit9.Properties.MaxValue := TPadraoqtdeproduzida.Value;
   cxDBSpinEdit4.Properties.MaxValue := TPadraoqtdeaentregar.Value;
//   cxDBSpinEdit4.Properties.MinValue := TPadraoqtdeaentregar.Value;

  cxDBSpinEdit9.Enabled := (TPadraoqtdeproduzida.Value > 0);
  cxDBSpinEdit4.Enabled := (TPadraoqtdeaentregar.Value > 0);

   cxDBDateEdit2.SetFocus;
end;

procedure TfrmEntrega.cxButton9Click(Sender: TObject);
begin
  if MessageDlg( 'Deseja realmente excluir esta entrega ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then
     TPadrao.Delete;
end;

procedure TfrmEntrega.cxDBSpinEdit4Exit(Sender: TObject);
begin
   if TPadrao.State in [dsEdit,dsInsert] then begin
      TPadraosaldo.Value := TPadraoqtdetotal.Value - TPadraoqtdeentregue.Value - TPadraoqtdeentreguep.Value;
   end;
end;

procedure TfrmEntrega.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
   Gravar.Enabled := (TPadrao.State in [dsEdit,dsInsert]) and ((PedidosStatus.AsString = 'Q') or (PedidosStatus.AsString = 'P') or
                                                               (PedidosStatus.AsString = 'E') or (PedidosStatus.AsString = 'X'));
   Cancelar.Enabled := (TPadrao.State in [dsEdit,dsInsert]);
   cxButton5.Enabled := ((Pedidosqtdeproduzida.Value + Pedidosqtdeaentregar.Value) > 0);
end;

procedure TfrmEntrega.FecharJanelaClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmEntrega.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if TPadrao.State in [dsInsert, dsEdit] then Begin
     if MessageDlg( 'Deseja salvar as Alterações', mtInformation, [mbNo, mbYes], 0 ) = mrYes then
           TPadrao.Post;
  End;
  TPadrao.Close;

  frmLutha.PanelDados.Visible := (frmLutha.MDIChildCount = 1);

  frmLutha.PanelMenu.Visible := (Application.FindComponent('frmPedidos') = nil);

  Action := caFree;
  self := nil;
  frmLutha.NomeJanela.caption := '';
  frmLutha.NomeJanela.Repaint;
end;

procedure TfrmEntrega.FormCreate(Sender: TObject);
begin
   TPadrao.Open;
   Qualidade.Open;
   Usuarios.Open;
   Pedidos.Open;
   FormaE.Open;
   RMovimento.Open;
   RDados.Open;
   Log.Open;
   Medidas.Open;
   PecasMedidas.Open;
end;

procedure TfrmEntrega.FormKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;
end;

procedure TfrmEntrega.GravarClick(Sender: TObject);
begin
  if (TPadraonf.AsString = '') then begin
      ShowMessage( 'NF tem que ser preenchida' );
      cxDBTextEdit4.SetFocus;
      Abort;
  end;
  if (TPadraoserie.AsString = '') then begin
      ShowMessage( 'Serie tem que ser preenchida' );
      cxDBTextEdit5.SetFocus;
      Abort;
  end;
  if (TPadraoqtdeentregue.Value + TPadraoqtdeentreguep.Value) = 0 then begin
      ShowMessage( 'Qtde Entregue Prod + Qtde Entregue tem que ser maior que zero !!!' );
      cxDBSpinEdit9.SetFocus;
      Abort;
  end;

  if (TPadraodataentrega.AsString = '') then begin
      ShowMessage( 'Data da Entrega tem que ser preenchida' );
      cxDBDateEdit2.SetFocus;
      Abort;
   end;
   TPadrao.Post;

   Pedidos.Refresh;
   Gravar.Enabled := (TPadrao.State in [dsEdit,dsInsert]) and ((PedidosStatus.AsString = 'Q') or (PedidosStatus.AsString = 'P') or
                                                               (PedidosStatus.AsString = 'E') or (PedidosStatus.AsString = 'X'));
   Cancelar.Enabled := (TPadrao.State in [dsEdit,dsInsert]);
   cxButton5.Enabled := ((Pedidosqtdeproduzida.Value + Pedidosqtdeaentregar.Value) > 0);

   cxGrid1.SetFocus;
end;

procedure TfrmEntrega.ImprimirDesenhoClick(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Imagem: TfrxPictureView;begin
   inherited;

   RMovimento.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RMovimento.Refresh;

   RDados.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RDados.Refresh;

   Memo1 := OSCompleta.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := 'Relátorio de Entrega - O.S. - ' + Pedidosidordemservico.AsString;

   Memo2 := OSCompleta.FindObject('Memo11') as TfrxMemoView;
   Memo2.Text := frmLutha.EscolheEmpresa.FieldByName('razaosocial').AsString;

   Imagem := OSCompleta.FindObject('Picture2') as TfrxPictureView;
   Imagem.Picture.LoadFromFile( frmLutha.EscolheEmpresa.FieldByName('logotipo').Value );

   OSCompleta.ShowReport(True);

end;


procedure TfrmEntrega.MedidasAfterPost(DataSet: TDataSet);
begin
//  GravaLog('I', 'Qualidade Medidas', Medidas, Medidasidordemservico.AsString+MedidasEtapa.AsString+Medidasidtipomedidas.AsString);
end;

procedure TfrmEntrega.MedidasNewRecord(DataSet: TDataSet);
begin
   Medidas.FieldByName('idordemservico').Value := Ordem.Value;
   Medidas.FieldByName('etapa').Value := 1;
end;

procedure TfrmEntrega.PesquisarClick(Sender: TObject);
begin

   TPadrao.ParamByName('idordemservico').Value := Ordem.Value;
   TPadrao.Refresh;

   Pedidos.ParamByName('idordemservico').Value := Ordem.Value;
   Pedidos.Refresh;

   if frmLutha.EscolheEmpresausaqualidade.AsString = 'N' then begin
      Qualidade.ParamByName('idordemservico').Value := Ordem.Value;
      Qualidade.ParamByName('etapa').Value := 1;
      Qualidade.Refresh;

      ExisteMovimento.ParamByName('idordemservico').Value := Ordem.Value;
      ExisteMovimento.ParamByName('idetapa').Value := 1;
      ExisteMovimento.Open;
      if ExisteMovimentoQtde.AsInteger = 0 then begin
         ShowMessage( 'Ordem de Servico / Etapa não Existe !!!' );
         ExisteMovimento.Close;
         Ordem.Clear;
         Ordem.SetFocus;
         Abort;
      end;
      ExisteMovimento.Close;

      VerificaMovimento.ParamByName('idordemservico').Value := Ordem.Value;
      VerificaMovimento.ParamByName('idetapa').Value := 1;
      VerificaMovimento.Open;
      if VerificaMovimentoQtde.AsInteger > 0 then begin
         ShowMessage( 'Movimento da Peça não foi concluido !!!' );
         VerificaMovimento.Close;
         Ordem.Clear;
         Ordem.SetFocus;
         Abort;
      end;
      VerificaMovimento.Close;

      if Pedidosqtdeaproduzir.Value > 0 then begin
         ExisteQualidade.ParamByName('idordemservico').Value := Ordem.Value;
         ExisteQualidade.Open;
         if ExisteQualidadeQtde.AsInteger = 0 then GeraQualidade( Sender );
         ExisteQualidade.Close;
      end;
   end;

   if Pedidosqtdeaproduzir.Value > 0 then begin
      ExisteQualidade.ParamByName('idordemservico').Value := Ordem.Value;
      ExisteQualidade.Open;
      if ExisteQualidadeQtde.AsInteger = 0 then begin
         ShowMessage( 'Ordem de Servico / Etapa não Encontrada no arquivo de qualidade' );
         ExisteQualidade.Close;
         Ordem.Clear;
         Ordem.SetFocus;
         Abort;
      end;
      ExisteQualidade.Close;
      end
   else begin
     if Pedidos.RecordCount = 0 then begin
        ShowMessage( 'Ordem de Servico não Encontrada no arquivo de pedidos' );
        Ordem.Clear;
        Ordem.SetFocus;
        Abort;
     end;
   end;

   PanelPecas.Visible := True;
   ImprimirDesenho.Visible := True;
   PanelMovimento.Visible := True;
   Etiqueta.Visible := True;

   cxDBSpinEdit4.Properties.MaxValue := Pedidosqtdeaproduzir.Value - Pedidosqtdeproduzida.Value;
   if cxDBSpinEdit4.Properties.MaxValue = 0 then
      cxDBSpinEdit4.Properties.MaxValue := Pedidosqtdeaentregar.Value;

   Gravar.Enabled := (TPadrao.State in [dsEdit,dsInsert]) and ((PedidosStatus.AsString = 'Q') or (PedidosStatus.AsString = 'P') or
                                                               (PedidosStatus.AsString = 'E') or (PedidosStatus.AsString = 'X'));
   Cancelar.Enabled := (TPadrao.State in [dsEdit,dsInsert]);
   cxButton5.Enabled := ((Pedidosqtdeproduzida.Value + Pedidosqtdeaentregar.Value) > 0);

   cxGrid1.SetFocus;

end;

procedure TfrmEntrega.TPadraoAfterDelete(DataSet: TDataSet);
begin
  if TPadraoqtdeentregue.Value = 0 then begin
     Pedidos.Edit;
     PedidosStatus.Value := PedidosStatusa.Value;
     Pedidosdataentregue.Clear;
     Pedidos.Post;
     Pedidos.Refresh;
   end;

end;

procedure TfrmEntrega.TPadraoAfterPost(DataSet: TDataSet);
begin
  if InsereItens then begin
     GravaLog('I', 'Entrega', TPadrao, TPadraoidordemservico.AsString+TPadraonf.AsString+TPadraoserie.AsString);
     InsereItens := False;
  end;
end;

procedure TfrmEntrega.TPadraoBeforeCancel(DataSet: TDataSet);
begin
   InsereItens := False;
end;

procedure TfrmEntrega.TPadraoBeforeDelete(DataSet: TDataSet);
begin
   GravaLog('E', 'Entrega', TPadrao, TPadraoidordemservico.AsString+TPadraonf.AsString+TPadraoserie.AsString);
end;

procedure TfrmEntrega.TPadraoBeforeEdit(DataSet: TDataSet);
begin
   cxDBDateEdit2.SetFocus;
end;

procedure TfrmEntrega.TPadraoBeforePost(DataSet: TDataSet);
begin
   TPadraosaldo.Value := TPadraoqtdetotal.Value - TPadraoqtdeentregue.Value - TPadraoqtdeentreguep.Value;
   TPadraoidclientes.Value := Pedidosidclientes.Value;
   TPadraoidpecas.Value := Pedidosidpecas.Value;

   if TPadraosaldo.Value = 0 then begin
      Pedidos.Edit;
      PedidosStatus.Value := 'E';
      Pedidos.Post;
      Pedidos.Refresh;
      end
   else begin
      Pedidos.Edit;
      PedidosStatus.Value := 'P';
      Pedidos.Post;
      Pedidos.Refresh;
   end;

   if TPadrao.State = dsEdit then GravaLog('A', 'Entrega', TPadrao, TPadraoidordemservico.AsString+TPadraonf.AsString+TPadraoserie.AsString);

end;

procedure TfrmEntrega.TPadraoNewRecord(DataSet: TDataSet);
begin
   InsereItens := True;
end;

procedure TfrmEntrega.GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
Var i: Integer;
    cCampos: String;
begin
    cCampos := '';
    for i := 0 to DataSet.FieldCount - 1 do begin
         cCampos := cCampos + DataSet.Fields[i].DisplayLabel + ':' + VarToStr(DataSet.Fields[i].Value) + ' - ';
    end;
    if (cTipo = 'I') then begin
       Log.Append;
       Log.FieldByName('datahora').Value := Now;
       Log.FieldByName('Tabela').Value := cTabela;
       LogTipo.Value := 'Inclusão';
       LogCampo.Value := 'Todos';
       LogDescricao.Value := Copy('Reg.Incluido - Campos: ' + cCampos,1,150);
       LogOperador.Value := frmLutha.Usuarios.FieldByName('APELIDO').Value;
       Logidusuario.Value := CodigoUsuarioSistema;
       if (cRegistro = '0') then LogRegistro.Value := VarToStr(DataSet.Fields[0].Value) else LogRegistro.Value := cRegistro;
       Log.Post;
    end;
    if (cTipo = 'A') then begin
        for i := 0 to DataSet.FieldCount - 1 do begin
            if ((Trim(VarToStr(DataSet.Fields[i].OldValue)) <> Trim(VarToStr(DataSet.Fields[i].NewValue)))) then begin
               Log.Append;
               Log.FieldByName('datahora').Value := Now;
               LogTabela.Value := cTabela;
               LogTipo.Value := 'Alteração';
               LogCampo.Value := DataSet.Fields[i].DisplayLabel;
               LogDescricao.Value := 'Alterado de:' + VarToStr(DataSet.Fields[i].OldValue) + '" PARA: "' + VarToStr(DataSet.Fields[i].NewValue) + '"';
               LogOperador.Value := frmLutha.Usuarios.FieldByName('APELIDO').Value;
               Logidusuario.Value := CodigoUsuarioSistema;
               if (cRegistro = '0') then LogRegistro.Value := VarToStr(DataSet.Fields[0].Value) else LogRegistro.Value := cRegistro;
               Log.Post;
            end;
        end;
    end;
    if (cTipo = 'E') then begin
       Log.Append;
       Log.FieldByName('datahora').Value := Now;
       LogTabela.Value := cTabela;
       LogTipo.Value := 'Exclusão';
       LogCampo.Value := 'Todos';
       LogDescricao.Value := Copy('Reg.Excluido - Campos: ' + cCampos,1,150);
       LogOperador.Value := frmLutha.Usuarios.FieldByName('APELIDO').Value;
       Logidusuario.Value := CodigoUsuarioSistema;
       if (cRegistro = '0') then LogRegistro.Value := VarToStr(DataSet.Fields[0].Value) else LogRegistro.Value := cRegistro;
       Log.Post;
    end;
end;

procedure TfrmEntrega.GeraQualidade(Sender: TObject);
begin

   ExisteQualidade.ParamByName('idordemservico').Value := Ordem.Value;
   ExisteQualidade.Open;
   if ExisteQualidadeQtde.AsInteger = 0 then begin
      Qualidade.Append;
      Qualidadeidordemservico.Value := Ordem.Value;
      Qualidadeetapa.Value := 1;
      QualidadeData.Value := Now;
      Qualidadeqtdemovimento.Value := Pedidosqtdemovimento.Value;
      Qualidadeqtdeaprovada.Value := Pedidosqtdemovimento.Value;
      Qualidadeqtdeperda.Value := 0;
      Qualidadestatus.Value := 'C';
      Qualidadeidfuncionarios.Value := 0;
      Qualidadeidusuarios.Value := CodigoUsuarioSistema;
      Qualidade.Post;
      Qualidade.Refresh;
      ExisteQualidade.Close;
   end;
   ExisteQualidade.Close;

   Medidas.ParamByName('idordemservico').Value := Ordem.Value;
   Medidas.ParamByName('idetapa').Value := 1;
   Medidas.Refresh;

   if (Medidas.RecordCount = 0) then begin
      PecasMedidas.First;
      while not PecasMedidas.Eof do begin
         Medidas.Append;
         Medidas.FieldByName('idordemservico').Value := Ordem.Value;
         Medidas.FieldByName('etapa').Value := 1;
         Medidas.FieldByName('idtipomedidas').Value := PecasMedidas.FieldByName('idtipomedidas').Value;
         Medidas.FieldByName('desenho').Value := PecasMedidas.FieldByName('desenho').Value;
         Medidas.FieldByName('maximo').Value := PecasMedidas.FieldByName('maximo').Value;
         Medidas.FieldByName('minimo').Value := PecasMedidas.FieldByName('minimo').Value;
         Medidas.Post;
         PecasMedidas.Next;
      end;
   end;

   Pedidos.Edit;
   Pedidosqtdeproduzida.Value := Pedidosqtdeproduzida.Value + Qualidadeqtdeaprovada.Value;
   Pedidosqtdedescartada.Value := Pedidosqtdedescartada.Value + Qualidadeqtdeperda.Value;
   Pedidossaldoentrega.Value := Pedidosqtdepedido.Value - Pedidosqtdeentregue.Value - Pedidosqtdeaentregar.Value;
   Pedidosstatus.Value := 'Q';
   Pedidosstatusa.Value := 'Q';
   Pedidosvalortotal.Value := Pedidosvalorunitario.Value * Pedidosqtdeproduzida.Value;
   Pedidos.Post;
   Pedidos.Refresh;

   Pecas.ParamByName('idpecas').Value := Pedidosidpecas.Value;
   Pecas.Open;
   Pecas.Edit;
   Pecasqtdeproduzida.Value := Pecasqtdeproduzida.Value + Qualidadeqtdeaprovada.Value;
   Pecasqtdepedabertos.Value := Pecasqtdepedabertos.Value - Pedidosqtdeproducao.Value;
   Pecasqtdeaproduzir.Value := Pecasqtdeaproduzir.Value - Pedidosqtdeaproduzir.Value;
   Pecasqtdedescartada.Value := Pecasqtdedescartada.Value + Qualidadeqtdeperda.Value;
   PecasEstoqueAtual.Value := PecasEstoqueInicial.Value + Pecasqtdeproduzida.Value - Pecasqtdeaentregar.Value -
                              PecasqtdeEntregue.Value;
   Pecasestoqueprevisto.Value := PecasEstoqueAtual.Value + Pecasqtdeaproduzir.Value - Pecasqtdepedabertos.Value;
   Pecas.Post;
   Pecas.Close;

   Clientes.ParamByName('idclientes').Value := Pedidosidclientes.Value;
   Clientes.Open;
   Clientes.Edit;
   Clientespecasproduzidas.Value := Clientespecasproduzidas.Value + Qualidadeqtdeaprovada.Value;
   Clientespecasdescartadas.Value := Clientespecasdescartadas.Value + Qualidadeqtdeperda.Value;
   Clientes.Post;
   Clientes.Close;

end;


end.
