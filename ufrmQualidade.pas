unit ufrmQualidade;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGroupBox, cxRadioGroup,
  dxGDIPlusClasses, frxClass, frxDBSet, ShellAPI;

type
  TfrmQualidade = class(TForm)
    PanelTop: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Pesquisar: TcxButton;
    ImprimirDesenho: TcxButton;
    FecharJanela: TcxButton;
    Edit1: TSpinEdit;
    Ordem: TSpinEdit;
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
    PanelQualidade: TPanel;
    Label13: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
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
    v: TIntegerField;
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
    DSMaquinas: TDataSource;
    Maquinas: TFDQuery;
    Maquinasidmaquinas: TFDAutoIncField;
    Maquinasnome: TStringField;
    Maquinasvalorhora: TBCDField;
    Funcio: TFDQuery;
    Funcioidfuncionarios: TFDAutoIncField;
    Funciodatacadastro: TDateField;
    Funcionome: TStringField;
    Funcioapelido: TStringField;
    Funcioestadocivil: TStringField;
    Funcionascimento: TDateField;
    Funcioendereco: TStringField;
    Funciocomplemento: TStringField;
    Funciobairro: TStringField;
    Funcioidcidades: TIntegerField;
    Funciocep: TStringField;
    Funcioidestados: TStringField;
    Funciotelefone: TStringField;
    Funciocelular: TStringField;
    Funcioadmissao: TDateField;
    Funciodemissao: TDateField;
    Funciocpf: TStringField;
    Funciorg: TStringField;
    Funcioemail: TStringField;
    Funciofoto: TStringField;
    Funcioidusuarios: TIntegerField;
    DSFuncio: TDataSource;
    TPadraoidordemservico: TIntegerField;
    TPadraoetapa: TIntegerField;
    TPadraoqtdemovimento: TIntegerField;
    TPadraoqtdeaprovada: TIntegerField;
    TPadraodata: TDateField;
    TPadraoobs: TMemoField;
    TPadraostatus: TStringField;
    TPadraoidfuncionarios: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    TPadraoqtdeperda: TIntegerField;
    DadosQualidade: TPanel;
    funcionar: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label21: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    BotaoAlterar: TcxButton;
    Gravar: TcxButton;
    Cancelar: TcxButton;
    PanelMaquinas: TPanel;
    Panel3: TPanel;
    Label16: TLabel;
    Image9: TImage;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Panel6: TPanel;
    Panel7: TPanel;
    Label17: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label18: TLabel;
    cxDBSpinEdit5: TcxDBSpinEdit;
    Label19: TLabel;
    cxDBSpinEdit6: TcxDBSpinEdit;
    Label20: TLabel;
    cxDBSpinEdit7: TcxDBSpinEdit;
    Label22: TLabel;
    cxDBMemo2: TcxDBMemo;
    cxDBRadioGroup1: TcxDBRadioGroup;
    ConcluirQualidade: TcxButton;
    Verificamovimento: TFDQuery;
    Verificamovimentoqtde: TLargeintField;
    ExisteMovimento: TFDQuery;
    ExisteMovimentoqtde: TLargeintField;
    ExisteQualidade: TFDQuery;
    ExisteQualidadeqtde: TLargeintField;
    DSMedidas: TDataSource;
    Medidas: TFDQuery;
    Label14: TLabel;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    Label23: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label24: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label25: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    TipoMedidas: TFDQuery;
    DSTipoMedidas: TDataSource;
    TipoMedidasidtipomedidas: TFDAutoIncField;
    TipoMedidasnome: TStringField;
    TipoMedidassimbolo: TStringField;
    Medidasidordemservico: TIntegerField;
    Medidasetapa: TIntegerField;
    Medidasidtipomedidas: TIntegerField;
    Medidasdesenho: TStringField;
    Medidasmaximo: TStringField;
    Medidasminimo: TStringField;
    cxGridDBTableView1idtipomedidas: TcxGridDBColumn;
    cxGridDBTableView1desenho: TcxGridDBColumn;
    cxGridDBTableView1maximo: TcxGridDBColumn;
    cxGridDBTableView1minimo: TcxGridDBColumn;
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
    Pedidosstatusa: TStringField;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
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
    RMovimentoetapa: TIntegerField;
    RMovimentoidtipomedidas: TIntegerField;
    RMovimentodesenho: TStringField;
    RMovimentomaximo: TStringField;
    RMovimentominimo: TStringField;
    RMovimentotipomedida: TStringField;
    DSRQualidade: TfrxDBDataset;
    RQualidade: TFDQuery;
    RQualidadeidordemservico: TIntegerField;
    RQualidadeetapa: TIntegerField;
    RQualidadeqtdemovimento: TIntegerField;
    RQualidadeqtdeaprovada: TIntegerField;
    RQualidadeqtdeperda: TIntegerField;
    RQualidadedata: TDateField;
    RQualidadeobs: TMemoField;
    RQualidadestatus: TStringField;
    RQualidadeidfuncionarios: TIntegerField;
    RQualidadeidusuarios: TIntegerField;
    RQualidadeapelido: TStringField;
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
    cxButton3: TcxButton;
    DSPecasMedidas: TDataSource;
    PecasMedidas: TFDQuery;
    PecasMedidasidpecas: TStringField;
    PecasMedidasidtipomedidas: TIntegerField;
    PecasMedidasdesenho: TStringField;
    PecasMedidasmaximo: TStringField;
    PecasMedidasminimo: TStringField;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FecharJanelaClick(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure BotaoAlterarClick(Sender: TObject);
    procedure GravarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure PesquisarClick(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
    procedure Panel4Click(Sender: TObject);
    procedure Panel5Click(Sender: TObject);
    procedure Panel6Click(Sender: TObject);
    procedure Panel7Click(Sender: TObject);
    procedure cxDBSpinEdit6Exit(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure DSMedidasDataChange(Sender: TObject; Field: TField);
    procedure MedidasNewRecord(DataSet: TDataSet);
    procedure ConcluirQualidadeClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure ImprimirDesenhoClick(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure MedidasAfterPost(DataSet: TDataSet);
    procedure MedidasBeforeDelete(DataSet: TDataSet);
    procedure MedidasBeforePost(DataSet: TDataSet);
    procedure MedidasBeforeCancel(DataSet: TDataSet);
    procedure cxButton22Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure ImprimirEtiquetasClick(Sender: TObject);
  private
    { Private declarations }
  public
     procedure GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
    { Public declarations }
  end;

var
  frmQualidade: TfrmQualidade;
  InsereItens: Boolean;

implementation

{$R *.dfm}

uses uprincipal, ufrmVerLog, ufrmEtiquetas;

procedure TfrmQualidade.CancelarClick(Sender: TObject);
begin
   TPadrao.Cancel;
end;

procedure TfrmQualidade.ConcluirQualidadeClick(Sender: TObject);
begin

   if TPadraoqtdeaprovada.Value = 0 then begin
      ShowMessage( 'Qtde Aprovada tem que ser maior que zero !!!' );
      Abort;
   end;

   if MessageDlg( 'Deseja realmente finalizar a qualidade desta peça !!! As peças aprovadas serão adicionadas ao estoque ... Tem certeza ???', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
      if TPadrao.State = dsEdit then TPadrao.Post;
      TPadrao.Edit;
      TPadraoStatus.Value := 'C';
      TPadrao.Post;

      Pedidos.Edit;
      Pedidosqtdeproduzida.Value := Pedidosqtdeproduzida.Value + TPadraoqtdeaprovada.Value;
      Pedidosqtdedescartada.Value := Pedidosqtdedescartada.Value + TPadraoqtdeperda.Value;
      Pedidossaldoentrega.Value := Pedidosqtdepedido.Value - Pedidosqtdeentregue.Value - Pedidosqtdeaentregar.Value;

      Pedidosstatus.Value := 'Q';
      Pedidosstatusa.Value := 'Q';
      Pedidosvalortotal.Value := Pedidosvalorunitario.Value * Pedidosqtdeproduzida.Value;
      Pedidos.Post;

      if Edit1.Value = 1 then begin
         Pecas.ParamByName('idpecas').Value := Pedidosidpecas.Value;
         Pecas.Open;
         Pecas.Edit;
         Pecasqtdeproduzida.Value := Pecasqtdeproduzida.Value + TPadraoqtdeaprovada.Value;
         Pecasqtdepedabertos.Value := Pecasqtdepedabertos.Value - Pedidosqtdeproducao.Value;
         Pecasqtdeaproduzir.Value := Pecasqtdeaproduzir.Value - Pedidosqtdeaproduzir.Value;
         Pecasqtdedescartada.Value := Pecasqtdedescartada.Value + TPadraoqtdeperda.Value;
         PecasEstoqueAtual.Value := PecasEstoqueInicial.Value + Pecasqtdeproduzida.Value - Pecasqtdeaentregar.Value -
                                    PecasqtdeEntregue.Value;
         Pecasestoqueprevisto.Value := PecasEstoqueAtual.Value + Pecasqtdeaproduzir.Value - Pecasqtdepedabertos.Value;
         Pecas.Post;
         Pecas.Close;
         end
      else begin
         Pecas.ParamByName('idpecas').Value := Pedidosidpecas.Value;
         Pecas.Open;
         Pecas.Edit;
         Pecasqtdepedabertos.Value := Pecasqtdepedabertos.Value - (Pedidosqtdeaproduzir.Value - Pedidosqtdeproduzida.Value) - TPadraoQtdeAprovada.Value;
         Pecasqtdeaproduzir.Value := Pecasqtdeaproduzir.Value - (Pedidosqtdeaproduzir.Value - Pedidosqtdeproduzida.Value) - TPadraoQtdeAprovada.Value;
         Pecasqtdeproduzida.Value := Pecasqtdeproduzida.Value + TPadraoqtdeaprovada.Value;
         Pecasqtdedescartada.Value := Pecasqtdedescartada.Value + TPadraoqtdeperda.Value;
         PecasEstoqueAtual.Value := PecasEstoqueInicial.Value + Pecasqtdeproduzida.Value - Pecasqtdeaentregar.Value -
                                    PecasqtdeEntregue.Value;
         Pecasestoqueprevisto.Value := PecasEstoqueAtual.Value + Pecasqtdeaproduzir.Value - Pecasqtdepedabertos.Value;
         Pecas.Post;
         Pecas.Close;
      end;

      Clientes.ParamByName('idclientes').Value := Pedidosidclientes.Value;
      Clientes.Open;
      Clientes.Edit;
      Clientespecasproduzidas.Value := Clientespecasproduzidas.Value + TPadraoqtdeaprovada.Value;
      Clientespecasdescartadas.Value := Clientespecasdescartadas.Value + TPadraoqtdeperda.Value;
      Clientes.Post;
      Clientes.Close;

      PanelQualidade.Visible := False;
      PanelPecas.Visible := False;
      Ordem.Clear;
      Ordem.SetFocus;

      if (Application.FindComponent('frmPedidos') <> nil) then
         Close;

   end;

end;

procedure TfrmQualidade.BotaoAlterarClick(Sender: TObject);
begin
   TPadrao.Edit;
   cxDBDateEdit2.SetFocus;
end;

procedure OpenPDF(aFile : TFileName; TypeForm : Integer = SW_NORMAL);
var
  Pdir: PChar;
begin
  GetMem(pDir, 256);
  StrPCopy(pDir, aFile);
  ShellExecute(0, nil, Pchar(aFile), nil, Pdir, TypeForm);
  FreeMem(pdir, 256);
end;

procedure TfrmQualidade.cxButton1Click(Sender: TObject);
begin
   OpenPDF(Pedidos.FieldByName( 'PDFCQMP').AsString, SW_SHOWMAXIMIZED);
end;

procedure TfrmQualidade.cxButton22Click(Sender: TObject);
begin
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := TPadraoidordemservico.AsString+TPadraoetapa.AsString;
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Qualidade';
   frmVerLog.Log.Refresh;

end;

procedure TfrmQualidade.cxButton2Click(Sender: TObject);
begin
   OpenPDF(Pedidos.FieldByName( 'PDFCQTT').AsString, SW_SHOWMAXIMIZED);
end;

procedure TfrmQualidade.cxButton3Click(Sender: TObject);
begin
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := Medidasidordemservico.AsString+MedidasEtapa.AsString+Medidasidtipomedidas.AsString;
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Qualidade Medidas';
   frmVerLog.Log.Refresh;

end;

procedure TfrmQualidade.cxDBSpinEdit6Exit(Sender: TObject);
begin
   if TPadrao.State = dsEdit then begin
      TPadraoqtdeperda.Value := TPadraoqtdemovimento.Value - TPadraoqtdeaprovada.Value;
   end;
end;

procedure TfrmQualidade.DSMedidasDataChange(Sender: TObject; Field: TField);
begin
   ConcluirQualidade.Enabled := ((Medidas.RecordCount > 0) and (TPadraoStatus.Value = 'A'));
end;

procedure TfrmQualidade.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
 Gravar.Enabled := ((TPadrao.State = dsEdit) and (PedidosStatus.AsString = 'M') and (TPadraoStatus.Value = 'A'));
 Cancelar.Enabled := (TPadrao.State = dsEdit);
 ConcluirQualidade.Enabled := ((Medidas.RecordCount > 0) and (TPadraoStatus.Value = 'A'));
 BotaoAlterar.Enabled := ((TPadrao.RecordCount > 0) and (TPadraoStatus.Value = 'A'));
 PanelMaquinas.Enabled := (TPadraoStatus.Value = 'A');
end;

procedure TfrmQualidade.FecharJanelaClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmQualidade.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmQualidade.FormCreate(Sender: TObject);
begin
   TPadrao.Open;
   Maquinas.Open;
   Usuarios.Open;
   Pedidos.Open;
   Funcio.Open;
   Medidas.Open;
   TipoMedidas.Open;
   RMovimento.Open;
   RQualidade.Open;
   RDados.Open;
   Log.Open;
   PecasMedidas.Open;
end;

procedure TfrmQualidade.FormKeyPress(Sender: TObject; var Key: Char);
begin
case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;
end;

procedure TfrmQualidade.GravarClick(Sender: TObject);
begin
   if (TPadraoqtdeaprovada.Value <= 0) then begin
      ShowMessage( 'Qtde aprovada tem que ser maior que zero !!!' );
      cxDBSpinEdit6.SetFocus;
      Abort;
   end;
   TPadrao.Post;
end;

procedure TfrmQualidade.ImprimirDesenhoClick(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Imagem: TfrxPictureView;begin
   inherited;

   RMovimento.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RMovimento.ParamByName('idetapa').Value := Edit1.Value;
   RMovimento.Refresh;

   RQualidade.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RQualidade.ParamByName('idetapa').Value := Edit1.Value;
   RQualidade.Refresh;

   RDados.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RDados.Refresh;

   Memo1 := OSCompleta.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := 'Relátorio de Dimensionamento - O.S. - ' + Pedidosidordemservico.AsString + ' - Etapa: ' + IntToStr(Edit1.Value);

   Memo2 := OSCompleta.FindObject('Memo11') as TfrxMemoView;
   Memo2.Text := frmLutha.EscolheEmpresa.FieldByName('razaosocial').AsString;

   Imagem := OSCompleta.FindObject('Picture2') as TfrxPictureView;
   Imagem.Picture.LoadFromFile( frmLutha.EscolheEmpresa.FieldByName('logotipo').Value );

   OSCompleta.ShowReport(True);

end;

procedure TfrmQualidade.ImprimirEtiquetasClick(Sender: TObject);
begin
   if Application.FindComponent('frmEtiquetas') = nil then
       frmEtiquetas := TfrmEtiquetas.Create(Application);
   frmLutha.PanelDados.Visible := False;

   frmEtiquetas.Show;
   frmlutha.NomeJanela.Caption := '[Etiquetas]';

end;

procedure TfrmQualidade.MedidasAfterPost(DataSet: TDataSet);
begin
  if InsereItens then begin
     GravaLog('I', 'Qualidade Medidas', Medidas, Medidasidordemservico.AsString+MedidasEtapa.AsString+Medidasidtipomedidas.AsString);
     InsereItens := False;
  end;
end;

procedure TfrmQualidade.MedidasBeforeCancel(DataSet: TDataSet);
begin
   InsereItens := False;
end;

procedure TfrmQualidade.MedidasBeforeDelete(DataSet: TDataSet);
begin
   GravaLog('E', 'Qualidade Medidas', Medidas, Medidasidordemservico.AsString+MedidasEtapa.AsString+Medidasidtipomedidas.AsString);
end;

procedure TfrmQualidade.MedidasBeforePost(DataSet: TDataSet);
begin
   if Medidas.State = dsEdit then GravaLog('A', 'Qualidade Medidas', Medidas, Medidasidordemservico.AsString+MedidasEtapa.AsString+Medidasidtipomedidas.AsString);
end;

procedure TfrmQualidade.MedidasNewRecord(DataSet: TDataSet);
begin
   Medidas.FieldByName('idordemservico').Value := Ordem.Value;
   Medidas.FieldByName('etapa').Value := Edit1.Value;
   InsereItens := True;
end;

procedure TfrmQualidade.Panel2Click(Sender: TObject);
begin
   Medidas.Append;
   cxDBLookupComboBox2.SetFocus;
end;

procedure TfrmQualidade.Panel4Click(Sender: TObject);
begin
   if not (Medidas.State in [dsEdit,dsInsert]) then Medidas.Edit;
   cxDBLookupComboBox2.SetFocus;
end;

procedure TfrmQualidade.Panel5Click(Sender: TObject);
begin
  if Medidas.RecordCount > 0 then begin
     if MessageDlg( 'Deseja Excluir Esta Medida desta peca ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
        Medidas.Delete;
        PesquisarClick(Sender);
     end;
  end;
end;

procedure TfrmQualidade.Panel6Click(Sender: TObject);
begin
  if Medidas.State in [dsEdit,dsInsert] then Medidas.Post;
  cxGrid2.SetFocus;
  PesquisarClick(Sender);
end;

procedure TfrmQualidade.Panel7Click(Sender: TObject);
begin
  if Medidas.State in [dsEdit,dsInsert] then Medidas.Cancel;
  cxGrid2.SetFocus;
end;

procedure TfrmQualidade.PesquisarClick(Sender: TObject);
begin

   TPadrao.ParamByName('idordemservico').Value := Ordem.Value;
   TPadrao.ParamByName('etapa').Value := Edit1.Value;
   TPadrao.Refresh;

   PanelQualidade.Visible := (TPadrao.RecordCount > 0);
   PanelPecas.Visible := (TPadrao.RecordCount > 0);

   Pedidos.ParamByName('idordemservico').Value := Ordem.Value;
   Pedidos.Refresh;

   ExisteMovimento.ParamByName('idordemservico').Value := Ordem.Value;
   ExisteMovimento.ParamByName('idetapa').Value := Edit1.Value;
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
   VerificaMovimento.ParamByName('idetapa').Value := Edit1.Value;
   VerificaMovimento.Open;
   if VerificaMovimentoQtde.AsInteger > 0 then begin
      ShowMessage( 'Movimento da Peça não foi concluido !!!' );
      VerificaMovimento.Close;
      Ordem.Clear;
      Ordem.SetFocus;
      Abort;
   end;
   VerificaMovimento.Close;

   ExisteQualidade.ParamByName('idordemservico').Value := Ordem.Value;
   ExisteQualidade.ParamByName('idetapa').Value := Edit1.Value;
   ExisteQualidade.Open;
   if ExisteQualidadeQtde.AsInteger = 0 then begin
      TPadrao.Append;
      TPadraoidordemservico.Value := Ordem.Value;
      TPadraoetapa.Value := Edit1.Value;
      TPadraoData.Value := Now;
      TPadraoqtdemovimento.Value := Pedidosqtdemovimento.Value;
      TPadraoqtdeaprovada.Value := 0;
      TPadraoqtdeperda.Value := 0;
      TPadraostatus.Value := 'A';
      TPadraoidfuncionarios.Value := 0;
      TPadraoidusuarios.Value := CodigoUsuarioSistema;
      TPadrao.Post;
      TPadrao.Refresh;
      ExisteQualidade.Close;
   end;
   ExisteQualidade.Close;

   PanelPecas.Visible := True;
   PanelQualidade.Visible := (TPadrao.RecordCount > 0);

   Medidas.ParamByName('idordemservico').Value := Ordem.Value;
   Medidas.ParamByName('idetapa').Value := Edit1.Value;
   Medidas.Refresh;

   if (Medidas.RecordCount = 0) then begin
      PecasMedidas.First;
      while not PecasMedidas.Eof do begin
         Medidas.Append;
         Medidas.FieldByName('idordemservico').Value := Ordem.Value;
         Medidas.FieldByName('etapa').Value := Edit1.Value;
         Medidas.FieldByName('idtipomedidas').Value := PecasMedidas.FieldByName('idtipomedidas').Value;
         Medidas.FieldByName('desenho').Value := PecasMedidas.FieldByName('desenho').Value;
         Medidas.FieldByName('maximo').Value := PecasMedidas.FieldByName('maximo').Value;
         Medidas.FieldByName('minimo').Value := PecasMedidas.FieldByName('minimo').Value;
         Medidas.Post;
         PecasMedidas.Next;
      end;
   end;

   ImprimirDesenho.Visible := True;
   cxButton1.Visible := True;
   cxButton2.Visible := True;

   cxDBSpinEdit6.Properties.MaxValue := Pedidosqtdemovimento.Value;

end;

procedure TfrmQualidade.TPadraoBeforePost(DataSet: TDataSet);
begin
   TPadraoqtdeperda.Value := TPadraoqtdemovimento.Value - TPadraoqtdeaprovada.Value;
   if TPadrao.State = dsEdit then GravaLog('A', 'Qualidade', TPadrao, TPadraoidordemservico.AsString+TPadraoetapa.AsString);
end;

procedure TfrmQualidade.GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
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

end.
