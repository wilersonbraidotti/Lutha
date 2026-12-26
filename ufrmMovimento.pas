unit ufrmMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, Vcl.StdCtrls, cxButtons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxContainer, cxTextEdit, cxDBEdit, cxMemo, cxCurrencyEdit, cxDropDownEdit, cxCalendar, cxMaskEdit, cxSpinEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Samples.Spin, frxClass, frxDBSet, frxOLE, ShellAPI;

type
  TfrmMovimento = class(TForm)
    PanelTop: TPanel;
    PanelMovimento: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Pesquisar: TcxButton;
    ImprimirDesenho: TcxButton;
    FecharJanela: TcxButton;
    TPadrao: TFDQuery;
    DSPadrao: TDataSource;
    Cancelar: TcxButton;
    Gravar: TcxButton;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    DSMaquinas: TDataSource;
    Maquinas: TFDQuery;
    Maquinasidmaquinas: TFDAutoIncField;
    Maquinasnome: TStringField;
    Maquinasvalorhora: TBCDField;
    DSFuncio: TDataSource;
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
    TPadraoidordemservico: TIntegerField;
    TPadraoetapa: TIntegerField;
    TPadraoidmaquinas: TIntegerField;
    TPadraoidfuncionarios: TIntegerField;
    TPadraoqtde: TIntegerField;
    TPadraoidusuarios: TIntegerField;
    cxGrid1DBTableView1idmaquinas: TcxGridDBColumn;
    cxGrid1DBTableView1horainicial: TcxGridDBColumn;
    cxGrid1DBTableView1horafinal: TcxGridDBColumn;
    cxGrid1DBTableView1tempoprevisto: TcxGridDBColumn;
    cxGrid1DBTableView1temporealizado: TcxGridDBColumn;
    cxGrid1DBTableView1diferenca: TcxGridDBColumn;
    cxGrid1DBTableView1qtde: TcxGridDBColumn;
    TPadraonomemaquina: TStringField;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    DSUsuarios: TDataSource;
    TPadraoapelido: TStringField;
    cxGrid1DBTableView1nomemaquina: TcxGridDBColumn;
    cxGrid1DBTableView1apelido: TcxGridDBColumn;
    TPadraoapelidofuncio: TStringField;
    cxGrid1DBTableView1apelidofuncio: TcxGridDBColumn;
    DSPedidos: TDataSource;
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
    PanelPecas: TPanel;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Pedidosrazaosocial: TStringField;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label5: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label6: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label8: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label9: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label10: TLabel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label11: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label7: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label12: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label16: TLabel;
    Label17: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label21: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    funcionar: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Label18: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    cxGrid1DBTableView1data: TcxGridDBColumn;
    Label19: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBMaskEdit1: TcxDBMaskEdit;
    cxDBMaskEdit2: TcxDBMaskEdit;
    cxDBMaskEdit3: TcxDBMaskEdit;
    TPadraodata: TDateField;
    TPadraohorainicial: TTimeField;
    TPadraohorafinal: TTimeField;
    TPadraotempoprevisto: TTimeField;
    TPadraotemporealizado: TTimeField;
    TPadraodiferenca: TTimeField;
    cxButton6: TcxButton;
    Edit1: TSpinEdit;
    Ordem: TSpinEdit;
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
    RMovimentoapelido: TStringField;
    RMovimentonomemaquina: TStringField;
    Relatorio: TfrxReport;
    frxOLEObject1: TfrxOLEObject;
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
    RDados: TFDQuery;
    DSRDados: TfrxDBDataset;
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
    Label20: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    TPadraotempomaquina: TTimeField;
    Verificamovimento: TFDQuery;
    Verificamovimentoqtde: TLargeintField;
    RDadosdataprevista: TDateField;
    cxButton1: TcxButton;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FecharJanelaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure PesquisarClick(Sender: TObject);
    procedure TPadraoBeforeEdit(DataSet: TDataSet);
    procedure GravarClick(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure cxDBMaskEdit3Exit(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure cxDBSpinEdit4Exit(Sender: TObject);
    procedure ImprimirDesenhoClick(Sender: TObject);
    procedure RelatorioBeforePrint(Sender: TfrxReportComponent);
    procedure cxButton22Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    procedure GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
    { Public declarations }
  end;

var
  frmMovimento: TfrmMovimento;

implementation

{$R *.dfm}

uses uprincipal, ufrmPedidos, ufrmVerLog;

procedure TfrmMovimento.GravarClick(Sender: TObject);
begin
   if (TPadraodata.AsString = '') then begin
      ShowMessage( 'Data tem que ser preenchida' );
      cxDBDateEdit2.SetFocus;
      Abort;
   end;
   if (TPadraohorafinal.Value < TPadraohorainicial.Value) then begin
      ShowMessage( 'Hora Final tem que ser maior que a Hora Inicial' );
      cxDBMaskEdit3.SetFocus;
      Abort;
   end;
   if (TPadraoqtde.Value <= 0) then begin
      ShowMessage( 'Quantidade tem que ser maior que zero !!!' );
      cxDBSpinEdit4.SetFocus;
      Abort;
   end;
   TPadraoTempoPrevisto.Value := TPadraoTempomaquina.Value * TPadraoqtde.Value;
   TPadrao.Post;
   cxGrid1.SetFocus;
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

procedure TfrmMovimento.ImprimirDesenhoClick(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Imagem: TfrxPictureView;begin
   inherited;

   RMovimento.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RMovimento.ParamByName('idetapa').Value := Edit1.Value;
   RMovimento.Refresh;

   RDados.ParamByName('idordemservico').Value := Pedidosidordemservico.Value;
   RDados.Refresh;

   OpenPDF(RDados.FieldByName( 'PDFPECA').AsString, SW_SHOWMAXIMIZED);

   Memo1 := OSCompleta.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := 'Ordem de Servico - ' + Pedidosidordemservico.AsString + ' - Etapa: ' + IntToStr(Edit1.Value);

   Memo2 := OSCompleta.FindObject('Memo11') as TfrxMemoView;
   Memo2.Text := frmLutha.EscolheEmpresa.FieldByName('razaosocial').AsString;

   Imagem := OSCompleta.FindObject('Picture2') as TfrxPictureView;
   Imagem.Picture.LoadFromFile( frmLutha.EscolheEmpresa.FieldByName('logotipo').Value );

   OSCompleta.ShowReport(True);

end;

procedure TfrmMovimento.CancelarClick(Sender: TObject);
begin
   TPadrao.Cancel;
   cxGrid1.SetFocus;
end;

procedure TfrmMovimento.cxButton1Click(Sender: TObject);
begin
   TPadrao.First;
   while not TPadrao.Eof do begin
      TPadrao.Edit;
      TPadrao.FieldByName('DATA').Value := Date;
      TPadrao.FieldByName('QTDE').Value := Pedidosqtdeaproduzir.Value;
      TPadrao.FieldByName('horainicial').Value := StrToTime( '01:00:00');
      TPadrao.FieldByName('horafinal').Value := StrToTime('01:10:00');
      TPadrao.Next
   end;
   TPadrao.First;
end;

procedure TfrmMovimento.cxButton22Click(Sender: TObject);
begin
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := TPadraoidordemservico.AsString+TPadraoetapa.AsString+TPadraoidmaquinas.AsString;
   frmVerLog.Log.ParamByName('TABELA').AsString := 'Movimento';
   frmVerLog.Log.Refresh;
end;

procedure TfrmMovimento.cxButton6Click(Sender: TObject);
begin
   TPadrao.Edit;
   if ((TPadrao.FieldByName('idmaquinas').Value = 10) or (TPadrao.FieldByName('idmaquinas').Value = 11)) then begin
      TPadrao.FieldByName('horainicial').AsString := '01:00:00';
      TPadrao.FieldByName('horafinal').AsString := '01:10:00';
   end;
   cxDBDateEdit2.SetFocus;
end;

procedure TfrmMovimento.cxDBMaskEdit3Exit(Sender: TObject);
begin
   if TPadrao.State = dsEdit then begin
      TPadraotemporealizado.Value := TPadraohorafinal.Value - TPadraohorainicial.Value;
      TPadraodiferenca.Value := TPadraotemporealizado.Value - TPadraotempoprevisto.Value;
   end;
end;

procedure TfrmMovimento.cxDBSpinEdit4Exit(Sender: TObject);
begin
   if TPadraoqtde.Value > (Pedidosqtdeaproduzir.Value - Pedidosqtdeproduzida.Value) then begin
      ShowMessage( 'Quantidade Inválida !!!' );
      cxDBSpinEdit4.SetFocus;
   end;
   if TPadrao.State in [dsEdit,dsInsert] then
      TPadraoTempoPrevisto.Value := TPadraoTempomaquina.Value * TPadraoqtde.Value;

end;

procedure TfrmMovimento.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
   Gravar.Enabled := (TPadrao.State = dsEdit) and ((PedidosStatus.AsString = 'A') or (PedidosStatus.AsString = 'M'));
   Cancelar.Enabled := (TPadrao.State = dsEdit);
end;

procedure TfrmMovimento.FecharJanelaClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmMovimento.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmMovimento.FormCreate(Sender: TObject);
begin
   TPadrao.Open;
   Maquinas.Open;
   Funcio.Open;
   Usuarios.Open;
   Pedidos.Open;
   RMovimento.Open;
   RDados.Open;
   Pecas.Open;
   Log.Open;
end;

procedure TfrmMovimento.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;
end;

procedure TfrmMovimento.PesquisarClick(Sender: TObject);
begin
   TPadrao.ParamByName('idordemservico').Value := Ordem.Value;
   TPadrao.ParamByName('etapa').Value := Edit1.Value;
   TPadrao.Refresh;
   if TPadrao.RecordCount = 0 then begin
      ShowMessage( 'Ordem de Servico / Etapa não Encontrada' );
      Ordem.Clear;
      Ordem.SetFocus;
      Abort;
   end;
   Pedidos.Refresh;
   cxDBSpinEdit4.Properties.MinValue := 1;
   cxDBSpinEdit4.Properties.MaxValue := (Pedidosqtdeaproduzir.Value - Pedidosqtdeproduzida.Value);

   PanelPecas.Visible := True;
   ImprimirDesenho.Visible := True;
   PanelMovimento.Visible := True;
   cxGrid1.SetFocus;
end;

procedure TfrmMovimento.RelatorioBeforePrint(Sender: TfrxReportComponent);
var
   aStream : TMemoryStream;
begin

Pecas.Refresh;

 if (Sender.Name = 'OLE1') then begin
   try
      aStream := TMemoryStream.Create;
      aStream.LoadFromFile( Pecas.FieldByName('pdfpeca').Value );
      aStream.Seek( 0, soFromBeginning);
      aStream.Position := 0;
      (Sender as TfrxOleView).LoadFromStream( aStream );
   finally
      aStream.Free;
   end;
end;

Relatorio.ShowReport(True);

end;

procedure TfrmMovimento.TPadraoBeforeEdit(DataSet: TDataSet);
begin
   cxDBDateEdit2.SetFocus;
end;

procedure TfrmMovimento.TPadraoBeforePost(DataSet: TDataSet);
begin
   TPadraoidusuarios.Value := CodigoUsuarioSistema;
   TPadraotemporealizado.Value := TPadraohorafinal.Value - TPadraohorainicial.Value;
   TPadraodiferenca.Value := TPadraotemporealizado.Value - TPadraotempoprevisto.Value;
   if TPadrao.State = dsEdit then GravaLog('A', 'Movimento', TPadrao, TPadraoidordemservico.AsString+TPadraoetapa.AsString+TPadraoidmaquinas.AsString);
end;

procedure TfrmMovimento.GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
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
