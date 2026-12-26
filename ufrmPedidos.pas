unit ufrmPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadraoMan, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue,
  dxSkinSilver, cxControls, cxContainer,
  cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  frxExportText, frxExportRTF, frxExportCSV,
  frxClass, frxExportPDF, frxDBSet, Vcl.DBActns, System.Actions, Vcl.ActnList,
  FireDAC.Comp.Client, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit,
  cxDBEdit, Vcl.ComCtrls, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, cxCheckBox, cxGroupBox, cxRadioGroup, cxMemo,
  cxCurrencyEdit, cxCalendar, cxSpinEdit, dxGDIPlusClasses, cxButtonEdit, Vcl.ExtDlgs, ShellAPI, Vcl.AppEvnts;

type
  TfrmPedidos = class(TfrmPadraoMan)
    cxGrid1DBTableView1idpedidos: TcxGridDBColumn;
    cxGrid1DBTableView1datapedido: TcxGridDBColumn;
    cxGrid1DBTableView1dataentrega: TcxGridDBColumn;
    cxGrid1DBTableView1idclientes: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeitens: TcxGridDBColumn;
    cxGrid1DBTableView1valortotal: TcxGridDBColumn;
    cxGrid1DBTableView1qtdepedidos: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeproduzida: TcxGridDBColumn;
    cxGrid1DBTableView1qtdedescartada: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeentregue: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeaentregar: TcxGridDBColumn;
    cxGrid1DBTableView1saldoentrega: TcxGridDBColumn;
    cxGrid1DBTableView1orcamento: TcxGridDBColumn;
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
    Clientescidade: TStringField;
    Vendedor: TFDQuery;
    DSVendedor: TDataSource;
    Vendedoridvendedores: TFDAutoIncField;
    Vendedornome: TStringField;
    Vendedortelefone1: TStringField;
    Vendedortelefone2: TStringField;
    Vendedorcelular: TStringField;
    Vendedoremail: TStringField;
    Vendedoridusuarios: TIntegerField;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    cxGrid1DBTableView1nomecliente: TcxGridDBColumn;
    cxGrid1DBTableView1nomevendedor: TcxGridDBColumn;
    cxGrid1DBTableView1apelido: TcxGridDBColumn;
    PanelPedidos: TPanel;
    Label10: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    Label3: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBLookupComboBox7: TcxDBLookupComboBox;
    cxDBMemo1: TcxDBMemo;
    cxDBTextEdit8: TcxDBTextEdit;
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
    Itens: TFDQuery;
    DSItens: TDataSource;
    Itensidordemservico: TFDAutoIncField;
    Itensidpedidos: TStringField;
    Itensidclientes: TIntegerField;
    Itensitem: TIntegerField;
    Itensidpecas: TStringField;
    Itensdescricao: TStringField;
    Itensidunidades: TStringField;
    Itensestoqueatual: TIntegerField;
    Itensqtdepedido: TIntegerField;
    Itenssaldo: TIntegerField;
    Itensqtdeestoque: TIntegerField;
    Itensqtdeaproduzir: TIntegerField;
    Itensqtdemovimento: TIntegerField;
    Itensqtdeproduzida: TIntegerField;
    Itensqtdedescartada: TIntegerField;
    Itensqtdeentregue: TIntegerField;
    Itensqtdeaentregar: TIntegerField;
    Itenssaldoentrega: TIntegerField;
    Itensvalorunitario: TBCDField;
    Itensvalortotal: TBCDField;
    Itensobs: TMemoField;
    Itensdataprevista: TDateField;
    Itensdataentregue: TDateField;
    Itensstatus: TStringField;
    Itensidusuarios: TIntegerField;
    Itensapelido: TStringField;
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
    PanelItensPedidos: TPanel;
    cxItensGrid: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2nitem: TcxGridDBColumn;
    cxGridDBTableView2idpecas: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2idunidades: TcxGridDBColumn;
    cxGridDBTableView2quantidade: TcxGridDBColumn;
    cxGridDBTableView2valorunitario: TcxGridDBColumn;
    cxGridDBTableView2valortotal: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    PanelOperacoes: TPanel;
    Label12: TLabel;
    cxButton12: TcxButton;
    cxButton14: TcxButton;
    cxButton15: TcxButton;
    cxButton18: TcxButton;
    cxButton19: TcxButton;
    cxButton20: TcxButton;
    cxButton21: TcxButton;
    DSUnidades: TDataSource;
    Unidades: TFDQuery;
    Unidadesidunidades: TStringField;
    Unidadesdescricao: TStringField;
    Itensnomeunidade: TStringField;
    Ultimo: TFDQuery;
    Ultimoqtde: TLargeintField;
    TPadraoidpedidos: TStringField;
    TPadraodatapedido: TDateField;
    TPadraodataentrega: TDateField;
    TPadraoidclientes: TIntegerField;
    TPadraoidvendedores: TIntegerField;
    TPadraoobs: TMemoField;
    TPadraoqtdeitens: TIntegerField;
    TPadraovalortotal: TBCDField;
    TPadraoqtdepedidos: TIntegerField;
    TPadraoqtdeproduzida: TIntegerField;
    TPadraoqtdedescartada: TIntegerField;
    TPadraoqtdeentregue: TIntegerField;
    TPadraoqtdeaentregar: TIntegerField;
    TPadraosaldoentrega: TIntegerField;
    TPadraoorcamento: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    TPadraonomecliente: TStringField;
    TPadraonomevendedor: TStringField;
    TPadraoapelido: TStringField;
    Label1: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label9: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    cxGridDBTableView2idordemservico: TcxGridDBColumn;
    cxGridDBTableView2apelido: TcxGridDBColumn;
    Operacoes: TcxButton;
    PopupMenu1: TPopupMenu;
    ImportarOrcamento: TMenuItem;
    Opo21: TMenuItem;
    Producao: TMenuItem;
    Qualidade: TMenuItem;
    EntregarPeca: TMenuItem;
    N1: TMenuItem;
    FecharOS: TMenuItem;
    Orcamento: TFDQuery;
    DSOrcamento: TDataSource;
    Orcamentoidorcamento: TFDAutoIncField;
    Orcamentoidclientes: TIntegerField;
    Orcamentoidpedidos: TStringField;
    Orcamentodata: TDateField;
    Orcamentodataprevista: TDateField;
    Orcamentovalidade: TDateField;
    Orcamentoidvendedor: TIntegerField;
    Orcamentocontato: TStringField;
    Orcamentoobs: TMemoField;
    Orcamentototalitens: TBCDField;
    Orcamentodesconto: TBCDField;
    Orcamentovalortotal: TBCDField;
    Orcamentostatus: TStringField;
    Orcamentoformapag: TStringField;
    Orcamentoprazoentrega: TStringField;
    Orcamentomateriaprima: TStringField;
    Orcamentotrattermico: TStringField;
    Orcamentoembalagem: TStringField;
    Orcamentotransporte: TStringField;
    Orcamentoicms: TStringField;
    Orcamentoipi: TStringField;
    Orcamentoprecofixo: TStringField;
    Orcamentoprecoreaj: TStringField;
    Orcamentotitanio: TStringField;
    Orcamentotipofrete: TStringField;
    Orcamentoidtransportadora: TIntegerField;
    Orcamentoidusuarios: TIntegerField;
    ItensGrid: TFDQuery;
    DSItensGrid: TDataSource;
    ItensGrididordemservico: TFDAutoIncField;
    ItensGrididpedidos: TStringField;
    ItensGrididclientes: TIntegerField;
    ItensGriditem: TIntegerField;
    ItensGrididpecas: TStringField;
    ItensGriddescricao: TStringField;
    ItensGrididunidades: TStringField;
    ItensGridestoqueatual: TIntegerField;
    ItensGridqtdepedido: TIntegerField;
    ItensGridsaldo: TIntegerField;
    ItensGridqtdeestoque: TIntegerField;
    ItensGridqtdeaproduzir: TIntegerField;
    ItensGridqtdemovimento: TIntegerField;
    ItensGridqtdeproduzida: TIntegerField;
    ItensGridqtdedescartada: TIntegerField;
    ItensGridqtdeentregue: TIntegerField;
    ItensGridqtdeaentregar: TIntegerField;
    ItensGridsaldoentrega: TIntegerField;
    ItensGridvalorunitario: TBCDField;
    ItensGridvalortotal: TBCDField;
    ItensGridobs: TMemoField;
    ItensGriddataprevista: TDateField;
    ItensGriddataentregue: TDateField;
    ItensGridstatus: TStringField;
    ItensGrididusuarios: TIntegerField;
    OrcamentoItens: TFDQuery;
    Itensidorcamento: TIntegerField;
    Itensnitem: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    Itensquantidade: TIntegerField;
    BCDField1: TBCDField;
    BCDField2: TBCDField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField5: TStringField;
    DSOrcamentoItens: TDataSource;
    Itensqtdeminima: TIntegerField;
    cxGridDBTableView2Status: TcxGridDBColumn;
    cxGrid1Level2: TcxGridLevel;
    cxGrid1DBTableView2: TcxGridDBTableView;
    cxGrid1DBTableView2idordemservico: TcxGridDBColumn;
    cxGrid1DBTableView2item: TcxGridDBColumn;
    cxGrid1DBTableView2idpecas: TcxGridDBColumn;
    cxGrid1DBTableView2descricao: TcxGridDBColumn;
    cxGrid1DBTableView2idunidades: TcxGridDBColumn;
    cxGrid1DBTableView2qtdepedido: TcxGridDBColumn;
    cxGrid1DBTableView2valorunitario: TcxGridDBColumn;
    cxGrid1DBTableView2valortotal: TcxGridDBColumn;
    cxGrid1DBTableView2dataprevista: TcxGridDBColumn;
    cxGrid1DBTableView2dataentregue: TcxGridDBColumn;
    cxGrid1DBTableView2status: TcxGridDBColumn;
    cxGrid1DBTableView2idusuarios: TcxGridDBColumn;
    PecasM: TMenuItem;
    Itensqtdeproducao: TIntegerField;
    BuscaOS: TcxTextEdit;
    Label14: TLabel;
    Button1: TButton;
    Itenspdfcqmp: TStringField;
    Itenspdfcqtt: TStringField;
    AlterarCQMPeCQTT: TMenuItem;
    N3: TMenuItem;
    PanelAlteraCQ: TPanel;
    OpenPictureDialog1: TOpenPictureDialog;
    OpenPictureDialog2: TOpenPictureDialog;
    Label35: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    Label46: TLabel;
    cxDBButtonEdit2: TcxDBButtonEdit;
    VerCQMP: TPanel;
    Label38: TLabel;
    Image2: TImage;
    VerCQTT: TPanel;
    Label52: TLabel;
    Image3: TImage;
    cxButton16: TcxButton;
    cxButton17: TcxButton;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    DSPecasTempo: TDataSource;
    PecasTempos: TFDQuery;
    ApagaMovimento: TFDQuery;
    FDAutoIncField1: TFDAutoIncField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    Movimento: TFDQuery;
    Movimentoidordemservico: TIntegerField;
    Movimentoetapa: TIntegerField;
    Movimentoidmaquinas: TIntegerField;
    Movimentodata: TDateField;
    Movimentohorainicial: TTimeField;
    Movimentohorafinal: TTimeField;
    Movimentotempoprevisto: TTimeField;
    Movimentotemporealizado: TTimeField;
    Movimentodiferenca: TTimeField;
    Movimentoidfuncionarios: TIntegerField;
    Movimentoqtde: TIntegerField;
    Movimentoidusuarios: TIntegerField;
    PecasTemposidpecas: TStringField;
    PecasTemposidmaquinas: TIntegerField;
    PecasTempostempo: TStringField;
    PecasTemposidusuarios: TIntegerField;
    Itensetapa: TIntegerField;
    cxGridDBTableView2Etapa: TcxGridDBColumn;
    N4: TMenuItem;
    Etapamov: TMenuItem;
    N5: TMenuItem;
    VerificaItens: TFDQuery;
    VerificaItensqtde: TLargeintField;
    Itensstatusa: TStringField;
    cxGridDBTableView2qtdeaproduzir: TcxGridDBColumn;
    EmitirOS: TMenuItem;
    FecharOS2: TMenuItem;
    OSCompleta: TfrxReport;
    DSRMovimento: TfrxDBDataset;
    RMovimento: TFDQuery;
    RMovimentoidordemservico: TIntegerField;
    RMovimentoetapa: TIntegerField;
    RMovimentoidmaquinas: TIntegerField;
    RMovimentodata: TDateField;
    RMovimentohorainicial: TTimeField;
    RMovimentohorafinal: TTimeField;
    RMovimentotempoprevisto: TTimeField;
    RMovimentotemporealizado: TTimeField;
    RMovimentodiferenca: TTimeField;
    RMovimentoidfuncionarios: TIntegerField;
    RMovimentoqtde: TIntegerField;
    RMovimentoidusuarios: TIntegerField;
    DSRItensOS: TfrxDBDataset;
    RMovimentoapelido: TStringField;
    RMovimentonomemaquina: TStringField;
    RQualidade: TFDQuery;
    DSRQualidade: TfrxDBDataset;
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
    DSREntrega: TfrxDBDataset;
    REntrega: TFDQuery;
    REntregaidordemservico: TIntegerField;
    REntreganf: TStringField;
    REntregadataentrega: TDateField;
    REntregadatadig: TDateField;
    REntregaidformaentrega: TIntegerField;
    REntregaserie: TStringField;
    REntregaqtdeproduzida: TIntegerField;
    REntregaqtdeaentregar: TIntegerField;
    REntregaqtdetotal: TIntegerField;
    REntregaqtdeentregue: TIntegerField;
    REntregaqtdeentreguep: TIntegerField;
    REntregasaldo: TIntegerField;
    REntregaetiqueta: TStringField;
    REntregacustoentrega: TBCDField;
    REntregaidusuarios: TIntegerField;
    REntregaidclientes: TIntegerField;
    REntregaidpecas: TStringField;
    REntregadescforma: TStringField;
    cxButton22: TcxButton;
    Movimentotempomaquina: TTimeField;
    AtualizaItens: TFDQuery;
    AtualizaItensidordemservico: TFDAutoIncField;
    AtualizaItensidpedidos: TStringField;
    AtualizaItensidclientes: TIntegerField;
    AtualizaItensitem: TIntegerField;
    AtualizaItensidpecas: TStringField;
    AtualizaItensdescricao: TStringField;
    AtualizaItensidunidades: TStringField;
    AtualizaItensestoqueatual: TIntegerField;
    AtualizaItensqtdepedido: TIntegerField;
    AtualizaItenssaldo: TIntegerField;
    AtualizaItensqtdeproducao: TIntegerField;
    AtualizaItensqtdeminima: TIntegerField;
    AtualizaItensqtdeestoque: TIntegerField;
    AtualizaItensqtdeaproduzir: TIntegerField;
    AtualizaItensqtdemovimento: TIntegerField;
    AtualizaItensqtdeproduzida: TIntegerField;
    AtualizaItensqtdedescartada: TIntegerField;
    AtualizaItensqtdeaentregar: TIntegerField;
    AtualizaItensqtdeentregue: TIntegerField;
    AtualizaItenssaldoentrega: TIntegerField;
    AtualizaItensvalorunitario: TBCDField;
    AtualizaItensvalortotal: TBCDField;
    AtualizaItensobs: TMemoField;
    AtualizaItensdataprevista: TDateField;
    AtualizaItensdataentregue: TDateField;
    AtualizaItensstatus: TStringField;
    AtualizaItensstatusa: TStringField;
    AtualizaItenspdfcqmp: TStringField;
    AtualizaItenspdfcqtt: TStringField;
    AtualizaItensidusuarios: TIntegerField;
    AtualizaMovimento: TFDQuery;
    AtualizaMovimentoidordemservico: TIntegerField;
    AtualizaMovimentoetapa: TIntegerField;
    AtualizaMovimentoidmaquinas: TIntegerField;
    AtualizaMovimentodata: TDateField;
    AtualizaMovimentohorainicial: TTimeField;
    AtualizaMovimentohorafinal: TTimeField;
    AtualizaMovimentotempoprevisto: TTimeField;
    AtualizaMovimentotemporealizado: TTimeField;
    AtualizaMovimentodiferenca: TTimeField;
    AtualizaMovimentoidfuncionarios: TIntegerField;
    AtualizaMovimentoqtde: TIntegerField;
    AtualizaMovimentoidusuarios: TIntegerField;
    AtualizaMovimentotempomaquina: TTimeField;
    RPedido: TfrxReport;
    cxButton23: TcxButton;
    DSRItems: TfrxDBDataset;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure ExcluirItensExecute(Sender: TObject);
    procedure ItensAfterDelete(DataSet: TDataSet);
    procedure ItensAfterInsert(DataSet: TDataSet);
    procedure ItensAfterPost(DataSet: TDataSet);
    procedure ItensBeforePost(DataSet: TDataSet);
    procedure ItensNewRecord(DataSet: TDataSet);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure DSItensDataChange(Sender: TObject; Field: TField);
    procedure OperacoesClick(Sender: TObject);
    procedure ImportarOrcamentoClick(Sender: TObject);
    procedure ItensAfterEdit(DataSet: TDataSet);
    procedure PecasMClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ItensBeforeEdit(DataSet: TDataSet);
    procedure FecharOSClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure VerCQMPClick(Sender: TObject);
    procedure VerCQTTClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxButton17Click(Sender: TObject);
    procedure cxButton16Click(Sender: TObject);
    procedure AlterarCQMPeCQTTClick(Sender: TObject);
    procedure cxGridDBTableView2StatusGetDisplayText(Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure ProducaoClick(Sender: TObject);
    procedure EtapamovClick(Sender: TObject);
    procedure QualidadeClick(Sender: TObject);
    procedure EntregarPecaClick(Sender: TObject);
    procedure DatasetDelete1Execute(Sender: TObject);
    procedure ItensAfterCancel(DataSet: TDataSet);
    procedure TPadraoAfterCancel(DataSet: TDataSet);
    procedure TPadraoAfterPost(DataSet: TDataSet);
    procedure EmitirOSClick(Sender: TObject);
    procedure Button1KeyPress(Sender: TObject; var Key: Char);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure cxButton22Click(Sender: TObject);
    procedure ItensBeforeDelete(DataSet: TDataSet);
    procedure ItensBeforeCancel(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure cxButton23Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPedidos: TfrmPedidos;
  InsereItens: Boolean;

implementation

{$R *.dfm}

uses uprincipal, ufrmTelaPedidos, ufrmImportarOrcamentos, ufrmPecas, ufrmMovimento, ufrmQualidade, ufrmEntrega,
  ufrmVerLog;

procedure TfrmPedidos.AlterarCQMPeCQTTClick(Sender: TObject);
begin
  inherited;
  Operacoes.Tag := 1;
  PanelAlteraCQ.Visible := True;
  PanelPedidos.Enabled := False;
  PanelItensPedidos.Enabled := False;
  frmLutha.PanelTop.Enabled := False;
  Panel1.Enabled := False;
  Itens.Edit;
  Pecas.Locate('idpecas', Itensidpecas.Value, [loPartialKey]);
  cxDBButtonEdit1.SetFocus;
end;

procedure TfrmPedidos.Button1Click(Sender: TObject);
begin
  inherited;
  if not ItensGrid.Locate('idordemservico', BuscaOS.Text, [loPartialKey]) then
  begin
    ShowMessage('Ordem de Serviço não encontrada !!!');
    BuscaOS.Clear;
    Abort;
  end;
  TPadrao.Locate('idpedidos', ItensGrididpedidos.Value, [loPartialKey]);
  Itens.Locate('idordemservico', BuscaOS.Text, [loPartialKey]);
  cxItensGrid.SetFocus;
  BuscaOS.Clear;
end;

procedure TfrmPedidos.Button1KeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;

end;

procedure TfrmPedidos.cxButton16Click(Sender: TObject);
begin
  inherited;
  Operacoes.Tag := 0;
  PanelAlteraCQ.Visible := False;
  PanelPedidos.Enabled := True;
  PanelItensPedidos.Enabled := True;
  Panel1.Enabled := True;
  frmLutha.PanelTop.Enabled := True;
  Itens.Post;
end;

procedure TfrmPedidos.cxButton17Click(Sender: TObject);
begin
  inherited;
  Operacoes.Tag := 0;
  PanelAlteraCQ.Visible := False;
  PanelPedidos.Enabled := True;
  PanelItensPedidos.Enabled := True;
  Panel1.Enabled := True;
  frmLutha.PanelTop.Enabled := True;
  Itens.Cancel;
end;

procedure TfrmPedidos.cxButton22Click(Sender: TObject);
begin
  inherited;
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := VarToStr(Itens.Fields[0].Value);
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Ordem Servico';
   frmVerLog.Log.Refresh;

end;

procedure TfrmPedidos.cxButton23Click(Sender: TObject);
begin
  inherited;
  RPedido.ShowReport(True);
end;

procedure TfrmPedidos.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     if frmPedidos.Itens.State = dsEdit then Begin
        frmPedidos.Itens.FieldByName( 'PDFCQMP').AsString := OpenPictureDialog1.FileName;
     end
  end;
end;

procedure TfrmPedidos.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog2.Execute then begin
     if frmPedidos.Itens.State = dsEdit then Begin
        frmPedidos.Itens.FieldByName( 'PDFCQTT').AsString := OpenPictureDialog2.FileName;
     end
  end;
end;

procedure TfrmPedidos.cxGridDBTableView2StatusGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  if AText = 'A' then AText := 'Aberto';
  if AText = 'M' then AText := 'Movimento';
  if AText = 'Q' then AText := 'Qualidade';
  if AText = 'P' then AText := 'Entregue Parcial';
  if AText = 'E' then AText := 'Fechado e Entregue';
  if AText = 'X' then AText := 'Fechado em Estoque';
  if AText = 'Z' then AText := 'Fechado pelo Usuário';

end;

procedure TfrmPedidos.DatasetDelete1Execute(Sender: TObject);
begin
//  inherited;
//   if MessageDlg( 'Deseja excluir este pedido com todos seus itens ?', mtinformation, [mbYes,mbNo], 0 ) = mrYes then
//       TPadrao.Delete;

  VerificaItens.Refresh;
  if (VerificaItensqtde.Value = 0) then begin
     if MessageDlg( 'Deseja excluir este pedido com todos seus itens ?', mtinformation, [mbYes,mbNo], 0 ) = mrYes then
        TPadrao.Delete;
     end
  else begin
     ShowMessage( 'Não é possivel excluir o pedido por ter itens com status diferente de aberto !!!' );
     Abort;
  end;

end;

procedure TfrmPedidos.DSItensDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  ImportarOrcamento.Enabled := (Itens.RecordCount = 0);

  cxButton15.Enabled := ((Itensstatus.Value = 'A') or (Itensstatus.Value = 'M'));

  FecharOS.Enabled := ((Itens.RecordCount > 0) and
    ((Itensstatus.Value <> 'E') and (Itensstatus.Value <> 'X') and
    (Itensstatus.Value <> 'Z')));

  Producao.Enabled := (Itens.RecordCount > 0) and (Itensstatus.Value <> 'X') and (Itensstatus.Value <> 'Z')
                                              and (Itensstatusa.Value <> 'X') and (Itensstatusa.Value <> 'Z');
  Qualidade.Enabled := (Itens.RecordCount > 0) and (Itensstatus.Value <> 'X') and (Itensstatus.Value <> 'Z')
                                               and (Itensstatusa.Value <> 'X') and (Itensstatusa.Value <> 'Z');
  EntregarPeca.Enabled := (Itens.RecordCount > 0) and (Itensstatus.Value <> 'Z');
  PecasM.Enabled := (Itens.RecordCount > 0);
  EmitirOS.Enabled := ((Itens.RecordCount > 0) and (Itensstatus.Value <> 'A'));
  AlterarCQMPeCQTT.Enabled := (Itens.RecordCount > 0);
  Etapamov.Enabled := ((Itensqtdeaproduzir.Value <> Itensqtdeproduzida.Value) and (Itensqtdeproduzida.Value > 0) and
                       ((Itens.RecordCount > 0) and
                        ((Itensstatus.Value <> 'A') and (Itensstatus.Value <> 'M') and (Itensstatus.Value <> 'Z'))));
end;

procedure TfrmPedidos.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  PanelItensPedidos.Visible := (TPadrao.State <> dsInsert) and
    (TPadrao.RecordCount > 0);
  cxDBLookupComboBox3.Enabled := (TPadrao.State = dsInsert);
end;

procedure TfrmPedidos.ExcluirItensExecute(Sender: TObject);
Var nItem: integer;
begin
  inherited;
  if ((Itensstatus.Value = 'A') or (Itensstatus.Value = 'M')) then
  begin
    if MessageDlg('Deseja Realmente Excluir este Item e caso tenha peças a entregar as mesmas vão voltar para o Estoque Confirma ?', mtInformation,
      [mbYes, mbNo], 0) = mrYes then
    begin
      Itens.Delete;
      Itens.Refresh;
      cxItensGrid.Refresh;
      OrcamentoItens.Refresh;
      TPadrao.Refresh;

      nItem := 1;
      Operacoes.Tag := 1;
      Itens.First;
      while not Itens.Eof do begin
        Itens.Edit;
        Itensitem.Value := nItem;
        Itens.Post;
        GravaLog('A', 'Ordem Servico', Itens, Itensidordemservico.AsString);
        Itens.Next;
        nItem := nItem + 1;
      end;
      Itens.First;
      cxItensGrid.Refresh;
      Operacoes.Tag := 0;

    end
    else
      Abort;
  end;
end;

procedure TfrmPedidos.FecharOSClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('Deseja Realmente Encerrar esta OS ?', mtInformation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    Operacoes.Tag := 1;
    if Itens.State in [dsEdit, dsInsert] then
      Itens.Cancel;
    Itens.Edit;
    Itensstatus.Value := 'Z';
    Itens.Post;
    Operacoes.Tag := 0;
  end;
end;

procedure TfrmPedidos.FormActivate(Sender: TObject);
begin
  inherited;
  frmLutha.NomeJanela.Caption := '[Pedidos Venda]';
  if (not (TPadrao.State in [dsEdit,dsInsert])) and (not (Itens.State in [dsEdit,dsInsert] )) then begin
     TPadrao.Refresh;
     Itens.Refresh;
  end;
  if True then
  if PanelItensPedidos.Enabled then
     cxItensGrid.SetFocus;

end;

procedure TfrmPedidos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmLutha.PanelMenu.Visible := (frmLutha.MDIChildCount = 1);
end;

procedure TfrmPedidos.FormCreate(Sender: TObject);
begin
  inherited;
  Vendedor.Open;
  Vendedor.Refresh;

  Clientes.Open;
  Clientes.Refresh;

  Usuarios.Open;
  Usuarios.Refresh;

  Pecas.Open;
  Pecas.Refresh;

  PecasTempos.Open;
  PecasTempos.Refresh;

  Unidades.Open;
  Itens.Open;
  Ultimo.Open;
  ItensGrid.Open;
  Orcamento.Open;
  OrcamentoItens.Open;
  VerificaItens.Open;

  RMovimento.Open;
  RQualidade.Open;
  REntrega.Open;

  OpenPictureDialog1.InitialDir := frmLutha.EscolheEmpresaPastaCQMP.AsString + '\';
  OpenPictureDialog2.InitialDir := frmLutha.EscolheEmpresaPastaCQTT.AsString + '\';

  Qualidade.Visible := (frmLutha.EscolheEmpresausaqualidade.AsString = 'S');

end;

procedure TfrmPedidos.FormShow(Sender: TObject);
begin
  inherited;
  if (frmLutha.EscolheEmpresausamov.Value = 'N') then begin

      AtualizaItens.Open;
      AtualizaItens.First;
      AtualizaMovimento.Open;
      while not AtualizaItens.Eof do
      begin
          AtualizaItens.Edit;
          AtualizaItensStatus.Value := 'M';
          AtualizaItensStatusa.Value := 'A';
          AtualizaItensqtdemovimento.Value := AtualizaItensqtdeaproduzir.Value;
          AtualizaItens.Post;

          AtualizaMovimento.ParamByName('idordemservico').Value := AtualizaItensidordemservico.Value;
          AtualizaMovimento.Refresh;
          AtualizaMovimento.First;
          while not AtualizaMovimento.Eof do begin
             AtualizaMovimento.Edit;
             AtualizaMovimentodata.Value := Date;
             AtualizaMovimentoqtde.Value := AtualizaItensqtdeaproduzir.Value;
             AtualizaMovimentohorainicial.Value := StrToTime('01:00:00');
             AtualizaMovimentohorafinal.Value := StrToTime('01:10:00');
             AtualizaMovimentotemporealizado.Value := StrToTime('00:10:00') * AtualizaItensqtdeaproduzir.Value;
             AtualizaMovimentodiferenca.Value := AtualizaMovimentotemporealizado.Value - AtualizaMovimentotempoprevisto.Value;
             AtualizaMovimento.Post;
             AtualizaMovimento.Next;
          end;

          AtualizaItens.Next;
      end;
      AtualizaItens.Close;
      AtualizaMovimento.Close;

  end;

end;

procedure TfrmPedidos.EmitirOSClick(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Imagem: TfrxPictureView;begin
   inherited;

   RMovimento.ParamByName('idordemservico').Value := Itensidordemservico.Value;
   RMovimento.Refresh;

   RQualidade.ParamByName('idordemservico').Value := Itensidordemservico.Value;
   RQualidade.Refresh;

   REntrega.ParamByName('idordemservico').Value := Itensidordemservico.Value;
   REntrega.Refresh;

   Memo1 := OSCompleta.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := 'Ordem de Servico - ' + Itensidordemservico.AsString;

   Memo2 := OSCompleta.FindObject('Memo11') as TfrxMemoView;
   Memo2.Text := frmLutha.EscolheEmpresa.FieldByName('razaosocial').AsString;

   Imagem := OSCompleta.FindObject('Picture2') as TfrxPictureView;
   Imagem.Picture.LoadFromFile( frmLutha.EscolheEmpresa.FieldByName('logotipo').Value );

   OSCompleta.ShowReport(True);

end;

procedure TfrmPedidos.EntregarPecaClick(Sender: TObject);
begin
  inherited;
  frmLutha.Shape1.Top := TPanel(Sender).Top;
  frmLutha.ItensPrincipais.Repaint;

  if Application.FindComponent('frmEntrega') = nil then
    frmEntrega := TfrmEntrega.Create(Application);
  frmLutha.PanelDados.Visible := False;

  frmEntrega.Show;
  frmLutha.NomeJanela.Caption := '[Entrega Peças]';

  frmEntrega.Ordem.Text := frmPedidos.Itensidordemservico.AsString;
  frmEntrega.Pesquisar.Enabled := True;
  frmEntrega.PesquisarClick(Sender);

  frmLutha.PanelMenu.Visible := False;
end;

procedure TfrmPedidos.EtapamovClick(Sender: TObject);
Var nEtapa: Integer;
    nQtde: Integer;
begin
  inherited;
  if MessageDlg( 'Deseja realmente gerar uma nova etapa de produção para esta peça ?', mtInformation, [mbYes,mbNo], 0) = mrYes then begin

     nEtapa := ItensEtapa.Value + 1;

     frmPedidos.Movimento.Open;
     frmPedidos.PecasTempos.First;
     while not frmPedidos.PecasTempos.Eof do begin
        with frmpedidos do begin
           Movimento.Append;
           Movimentoidordemservico.Value := Itensidordemservico.Value;
           Movimentoetapa.Value := nEtapa;
           Movimentoidmaquinas.Value := PecasTemposidmaquinas.Value;
           Movimentohorainicial.Value := StrToTime('00:00:00');
           Movimentohorafinal.Value := StrToTime('00:00:00');
           Movimentotemporealizado.Value := StrToTime('00:00:00');
           Movimentodiferenca.Value := StrToTime('00:00:00');
           if PecasTempostempo.AsString > '23:59:59' then
               Movimentotempomaquina.Value := StrToTime('23:59:59')
           else
               Movimentotempomaquina.Value := StrToTime(PecasTempostempo.Value);
           Movimentoidfuncionarios.Value := 0;
           nQtde := Itensqtdeaproduzir.Value - Itensqtdeproduzida.Value;
           Movimentoqtde.Value := nQtde;
           Movimentotempoprevisto.Value := StrToTime(PecasTempostempo.Value) * nQtde;
           Movimentoidusuarios.Value := CodigoUsuarioSistema;
           Movimento.Post;
        end;
        frmPedidos.PecasTempos.Next;
     end;
     frmPedidos.PecasTempos.First;
     frmPedidos.Movimento.Close;

     Operacoes.Tag := 1;
     Itens.Edit;
     ItensStatus.Value := 'A';
     Itens.Post;

     if Pecas.Locate('idpecas', Itensidpecas.Value, [loPartialKey]) then begin
        Pecas.Edit;
        Pecasqtdeaproduzir.Value := Pecasqtdeaproduzir.Value + nQtde;
        Pecasqtdepedabertos.Value := Pecasqtdepedabertos.Value + nQtde;
        Pecas.Post;
     end;

     Operacoes.Tag := 0;

  end;
end;

procedure TfrmPedidos.ImportarOrcamentoClick(Sender: TObject);
begin
  inherited;
  frmLutha.AlphaBlend := True;
  frmLutha.AlphaBlendValue := 240;

  if Application.FindComponent('frmImportarOrcamentos') = nil then
    frmImportarOrcamentos := TfrmImportarOrcamentos.Create(Application);

  frmImportarOrcamentos.ShowModal;

  TPadrao.Refresh;
  Orcamento.Refresh;
  OrcamentoItens.Refresh;

end;

procedure TfrmPedidos.ItensAfterCancel(DataSet: TDataSet);
begin
  inherited;
  if PanelItensPedidos.Visible then
     cxItensGrid.SetFocus;
end;

procedure TfrmPedidos.ItensAfterDelete(DataSet: TDataSet);
begin
  inherited;
  ItensGrid.Refresh;
end;

procedure TfrmPedidos.ItensAfterEdit(DataSet: TDataSet);
begin
  inherited;
  if Operacoes.Tag = 0 then
  begin
    frmLutha.AlphaBlend := True;
    frmLutha.AlphaBlendValue := 240;
    if Application.FindComponent('frmTelaPedidos') = nil then
      frmTelaPedidos := TfrmTelaPedidos.Create(Application);
    frmTelaPedidos.ShowModal;
  end;

end;

procedure TfrmPedidos.ItensAfterInsert(DataSet: TDataSet);
begin
  inherited;
  ItensGrid.Refresh;
  cxItensGrid.SetFocus;
end;

procedure TfrmPedidos.ItensAfterPost(DataSet: TDataSet);
begin
  inherited;
  if InsereItens then begin
     GravaLog('I', 'Ordem Servico', Itens, Itensidordemservico.AsString);
     InsereItens := False;
  end;
  TPadrao.Refresh;
  Itens.Refresh;
  ItensGrid.Refresh;
  if PanelItensPedidos.Visible then
     cxItensGrid.SetFocus;
end;

procedure TfrmPedidos.ItensBeforeCancel(DataSet: TDataSet);
begin
  inherited;
  InsereItens := False;
end;

procedure TfrmPedidos.ItensBeforeDelete(DataSet: TDataSet);
begin
  inherited;
  GravaLog('E', 'Ordem Servico', Itens, Itensidordemservico.AsString);
end;

procedure TfrmPedidos.ItensBeforeEdit(DataSet: TDataSet);
begin
  inherited;
  Pecas.Refresh;
end;

procedure TfrmPedidos.ItensBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Operacoes.Tag = 0 then
  begin
    if Itens.State = dsEdit then GravaLog('A', 'Ordem Servico', Itens, Itensidordemservico.AsString);
    if Itensvalorunitario.Value = 0 then
    begin
      ShowMessage('Valor do Item não pode ser zero !!!');
      Abort;
    end;
    if Itensqtdepedido.Value = 0 then
    begin
      ShowMessage('Qtde do Item não pode ser zero !!!');
      Abort;
    end;
    Itensdescricao.Value := Pecasdescricao.Value;
    Itensvalortotal.Value := (Itensvalorunitario.Value * Itensqtdepedido.Value);
    Itensqtdeminima.Value := Pecasestoqueminimo.Value;
    Itenssaldo.Value := Itensestoqueatual.Value - Itensqtdeaentregar.Value;
    Itensqtdeproducao.Value := Itensqtdepedido.Value - Itensqtdeaentregar.Value;
    Itensqtdeaproduzir.Value := Itensqtdeproducao.Value + Itensqtdeestoque.Value;
    Itenssaldoentrega.Value := Itensqtdepedido.Value - Itensqtdeentregue.Value - Itensqtdeaentregar.Value;
    if Itenssaldoentrega.Value < 0 then Itenssaldoentrega.Value := 0;
  end;

end;

procedure TfrmPedidos.ItensNewRecord(DataSet: TDataSet);
begin
  inherited;
  if (Operacoes.Tag = 0) then
  begin
    Ultimo.Refresh;
    InsereItens := True;
    Itensidpedidos.Value := TPadraoidpedidos.Value;
    Itensidclientes.Value := TPadraoidclientes.Value;
    Itens.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
    Itensitem.Value := Ultimo.FieldByName('qtde').AsInteger + 1;
    Itensestoqueatual.Value := Pecasestoqueatual.Value;
    Itensqtdeminima.Value := Pecasestoqueminimo.Value;
    Itensqtdepedido.Value := 0;
    Itensvalorunitario.Value := 0;
    Itensvalortotal.Value := 0;
    Itenssaldo.Value := 0;
    Itensidunidades.Value := 'CX';
    Itensstatus.Value := 'A';
    Itensqtdeestoque.Value := Pecasestoqueminimo.Value;
    Itensdataprevista.Value := TPadrao.FieldByName('dataentrega').Value;
    Itensvalorunitario.Value := Pecasvalortotal.Value;
    Itensqtdeaproduzir.Value := 0;
    Itensqtdemovimento.Value := 0;
    Itensqtdeproduzida.Value := 0;
    Itensqtdedescartada.Value := 0;
    Itensqtdeentregue.Value := 0;
    Itensqtdeaentregar.Value := 0;
    Itenssaldoentrega.Value := 0;

    ItenspdfCQMP.Value := frmLutha.EscolheEmpresaPastaCQMP.AsString + '\';
    ItenspdfCQTT.Value := frmLutha.EscolheEmpresaPastaCQTT.AsString + '\';

    frmLutha.AlphaBlend := True;
    frmLutha.AlphaBlendValue := 240;

    if Application.FindComponent('frmTelaPedidos') = nil then
      frmTelaPedidos := TfrmTelaPedidos.Create(Application);

    frmTelaPedidos.ShowModal;

  end;
end;

procedure TfrmPedidos.OperacoesClick(Sender: TObject);
begin
  inherited;
  PopupMenu1.Popup(Operacoes.Left, 300);
end;

procedure TfrmPedidos.PecasMClick(Sender: TObject);
begin
  inherited;
  frmLutha.Shape1.Top := TPanel(Sender).Top;
  frmLutha.ItensPrincipais.Repaint;

  if Application.FindComponent('frmPecas') = nil then
    frmPecas := TfrmPecas.Create(Application);
  frmLutha.PanelDados.Visible := False;

  frmPecas.Show;
  frmLutha.NomeJanela.Caption := '[Peças]';

  frmLutha.PanelMenu.Visible := False;
  frmPecas.TPadrao.Locate('idpecas', Itensidpecas.Value, [loPartialKey]);
end;

procedure TfrmPedidos.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  if PopupMenu1.Tag = 1 then Abort;

end;

procedure TfrmPedidos.ProducaoClick(Sender: TObject);
begin
  inherited;
  frmLutha.Shape1.Top := TPanel(Sender).Top;
  frmLutha.ItensPrincipais.Repaint;

  if Application.FindComponent('frmMovimento') = nil then
    frmMovimento := TfrmMovimento.Create(Application);
  frmLutha.PanelDados.Visible := False;

  frmMovimento.Show;
  frmLutha.NomeJanela.Caption := '[Movimento]';

  frmMovimento.Ordem.Text := frmPedidos.Itensidordemservico.AsString;

  if Itensetapa.Value = 0 then
     frmMovimento.Edit1.Value := 1
  else
     frmMovimento.Edit1.Value := Itensetapa.Value;

  frmMovimento.Pesquisar.Enabled := True;
  frmMovimento.PesquisarClick(Sender);

  frmLutha.PanelMenu.Visible := False;

end;

procedure TfrmPedidos.QualidadeClick(Sender: TObject);
begin
  inherited;
  frmLutha.Shape1.Top := TPanel(Sender).Top;
  frmLutha.ItensPrincipais.Repaint;

  if Application.FindComponent('frmQualidade') = nil then
    frmQualidade := TfrmQualidade.Create(Application);
  frmLutha.PanelDados.Visible := False;

  frmQualidade.Show;
  frmLutha.NomeJanela.Caption := '[Qualidade]';

  frmQualidade.Ordem.Text := frmPedidos.Itensidordemservico.AsString;

  if Itensetapa.Value = 0 then
     frmQualidade.Edit1.Value := 1
  else
     frmQualidade.Edit1.Value := Itensetapa.Value;

  frmQualidade.Pesquisar.Enabled := True;
  frmQualidade.PesquisarClick(Sender);

  frmLutha.PanelMenu.Visible := False;

end;

procedure TfrmPedidos.TPadraoAfterCancel(DataSet: TDataSet);
begin
  inherited;
  if PanelItensPedidos.Enabled then
     cxItensGrid.SetFocus;

end;

procedure TfrmPedidos.TPadraoAfterPost(DataSet: TDataSet);
begin
  inherited;
  if PanelItensPedidos.Enabled then
     cxItensGrid.SetFocus;

  Operacoes.Tag := 1;
  Itens.First;
  while not itens.eof do begin
     Itens.Edit;
     Itensdataprevista.Value := TPadraoDataEntrega.Value;
     Itens.Post;
     Itens.next;
  end;
  Itens.First;
  Operacoes.Tag := 0;

end;

procedure TfrmPedidos.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadrao.FieldByName('DATAPEDIDO').Value := Now;
  TPadrao.FieldByName('IDUSUARIOS').Value := CodigoUsuarioSistema;
  TPadrao.FieldByName('IDVENDEDORES').Value := 1;
  TPadrao.FieldByName('QTDEITENS').Value := 0;
  TPadrao.FieldByName('VALORTOTAL').Value := 0;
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

procedure TfrmPedidos.VerCQMPClick(Sender: TObject);
begin
  inherited;
  OpenPDF(frmPedidos.Itens.FieldByName( 'PDFCQMP').AsString, SW_SHOWMAXIMIZED);
end;

procedure TfrmPedidos.VerCQTTClick(Sender: TObject);
begin
  inherited;
  OpenPDF(frmPedidos.Itens.FieldByName( 'PDFCQTT').AsString, SW_SHOWMAXIMIZED);
end;

end.
