unit ufrmPecas;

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
  cxButtons, Vcl.ExtCtrls, cxMemo, cxCalendar, cxCurrencyEdit, cxCheckBox, cxCalc, cxButtonEdit, dxGDIPlusClasses,
  cxSpinEdit, dxBevel, ShellAPI, Vcl.ExtDlgs, Vcl.AppEvnts;

type
  TfrmPecas = class(TfrmPadraoMan)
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
    TPadraoqtdeentregue: TIntegerField;
    TPadraoqtdedescartada: TIntegerField;
    TPadraoestoqueatual: TIntegerField;
    TPadraodatacadastro: TDateField;
    TPadraodultvenda: TDateField;
    TPadraoidusuarios: TIntegerField;
    cxGrid1DBTableView1idpecas: TcxGridDBColumn;
    cxGrid1DBTableView1descricao: TcxGridDBColumn;
    cxGrid1DBTableView1idunidades: TcxGridDBColumn;
    cxGrid1DBTableView1descricaodet: TcxGridDBColumn;
    cxGrid1DBTableView1idmateriais: TcxGridDBColumn;
    cxGrid1DBTableView1idpolegada: TcxGridDBColumn;
    cxGrid1DBTableView1comprimento: TcxGridDBColumn;
    cxGrid1DBTableView1tratamento: TcxGridDBColumn;
    cxGrid1DBTableView1imposto: TcxGridDBColumn;
    cxGrid1DBTableView1lucro: TcxGridDBColumn;
    cxGrid1DBTableView1valortotal: TcxGridDBColumn;
    cxGrid1DBTableView1estoqueinicial: TcxGridDBColumn;
    cxGrid1DBTableView1estoqueminimo: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeproduzida: TcxGridDBColumn;
    cxGrid1DBTableView1qtdepedabertos: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeaproduzir: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeaentregar: TcxGridDBColumn;
    cxGrid1DBTableView1qtdeentregue: TcxGridDBColumn;
    cxGrid1DBTableView1qtdedescartada: TcxGridDBColumn;
    cxGrid1DBTableView1estoqueatual: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1dultvenda: TcxGridDBColumn;
    cxGrid1DBTableView1pdfpeca: TcxGridDBColumn;
    cxGrid1DBTableView1idusuarios: TcxGridDBColumn;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label2: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    Usuariostema: TStringField;
    DSUnidades: TDataSource;
    Unidades: TFDQuery;
    Unidadesidunidades: TStringField;
    Unidadesdescricao: TStringField;
    Label10: TLabel;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    Label3: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label4: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    DSMateriais: TDataSource;
    Label5: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label6: TLabel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    DSMedidas: TDataSource;
    Medidas: TFDQuery;
    Medidasidpolegada: TStringField;
    Medidasmm: TBCDField;
    Medidaspeso: TBCDField;
    Label7: TLabel;
    cxDBCalcEdit1: TcxDBCalcEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    Label8: TLabel;
    cxDBCalcEdit2: TcxDBCalcEdit;
    Label9: TLabel;
    cxDBCalcEdit3: TcxDBCalcEdit;
    Label11: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    Label12: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    Label24: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    Label21: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    TPadraoidpecas: TStringField;
    TPadraoativo: TStringField;
    cxDBCheckBox2: TcxDBCheckBox;
    DSPecasTempo: TDataSource;
    PecasTempo: TFDQuery;
    PecasTempoidpecas: TStringField;
    PecasTempoidmaquinas: TIntegerField;
    PecasTempotempo: TStringField;
    PecasTempoidusuarios: TIntegerField;
    TPadraoapelido: TStringField;
    TPadraonomeunidade: TStringField;
    TPadraonomematerial: TStringField;
    PanelMaquinas: TPanel;
    Panel3: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1idmaquinas: TcxGridDBColumn;
    cxGridDBTableView1tempo: TcxGridDBColumn;
    DSMaquinas: TDataSource;
    Maquinas: TFDQuery;
    Maquinasidmaquinas: TFDAutoIncField;
    Maquinasnome: TStringField;
    Maquinasvalorhora: TBCDField;
    Label13: TLabel;
    Image9: TImage;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label14: TLabel;
    cxDBMaskEdit1: TcxDBMaskEdit;
    Label15: TLabel;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    Panel6: TPanel;
    Panel7: TPanel;
    TPadraoestoqueprevisto: TIntegerField;
    Panel8: TPanel;
    Panel9: TPanel;
    Label18: TLabel;
    Image1: TImage;
    Label16: TLabel;
    EstoqueInicial: TcxDBSpinEdit;
    Label17: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label19: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label20: TLabel;
    cxDBSpinEdit4: TcxDBSpinEdit;
    Label22: TLabel;
    cxDBSpinEdit5: TcxDBSpinEdit;
    Label23: TLabel;
    cxDBSpinEdit6: TcxDBSpinEdit;
    Label25: TLabel;
    cxDBSpinEdit7: TcxDBSpinEdit;
    Label26: TLabel;
    cxDBSpinEdit8: TcxDBSpinEdit;
    Label27: TLabel;
    cxDBSpinEdit9: TcxDBSpinEdit;
    Label28: TLabel;
    cxDBSpinEdit10: TcxDBSpinEdit;
    Label29: TLabel;
    cxDBSpinEdit11: TcxDBSpinEdit;
    dxBevel1: TdxBevel;
    VerPeca: TPanel;
    Label30: TLabel;
    Image2: TImage;
    Label31: TLabel;
    OpenPictureDialog1: TOpenPictureDialog;
    CaculaPeca: TPanel;
    Label32: TLabel;
    Image3: TImage;
    Label33: TLabel;
    TPadraopdfpeca: TStringField;
    TPadraoqtdeaentregar: TIntegerField;
    CalculaTodas: TPanel;
    Label34: TLabel;
    Image4: TImage;
    Label35: TLabel;
    ProgressBar1: TProgressBar;
    Processamento: TLabel;
    MedidasC: TFDQuery;
    MaquinasC: TFDQuery;
    MedidasCidpolegada: TStringField;
    MedidasCmm: TBCDField;
    MedidasCpeso: TBCDField;
    MaquinasCidmaquinas: TFDAutoIncField;
    MaquinasCnome: TStringField;
    MaquinasCvalorhora: TBCDField;
    PecasTempoC: TFDQuery;
    PecasTempoCidpecas: TStringField;
    PecasTempoCidmaquinas: TIntegerField;
    PecasTempoCtempo: TStringField;
    PecasTempoCidusuarios: TIntegerField;
    DSPecasTempoC: TDataSource;
    Label36: TLabel;
    Label37: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Shape1: TShape;
    TPadraovlrultvenda: TBCDField;
    TPadraototalvendas: TBCDField;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    Label38: TLabel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxGrid1DBTableView1vlrultvenda: TcxGridDBColumn;
    cxGrid1DBTableView1totalvendas: TcxGridDBColumn;
    Pedidos: TFDQuery;
    cxButton12: TcxButton;
    TabSheet3: TTabSheet;
    Panel10: TPanel;
    Label46: TLabel;
    Panel11: TPanel;
    Label47: TLabel;
    Image5: TImage;
    Panel12: TPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxDBLookupComboBox7: TcxDBLookupComboBox;
    Panel15: TPanel;
    Panel16: TPanel;
    Label48: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    Label49: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label50: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label51: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    DSPecasMedidas: TDataSource;
    PecasMedidas: TFDQuery;
    PecasMedidasidpecas: TStringField;
    PecasMedidasidtipomedidas: TIntegerField;
    PecasMedidasdesenho: TStringField;
    PecasMedidasmaximo: TStringField;
    PecasMedidasminimo: TStringField;
    cxGridDBTableView2idtipomedidas: TcxGridDBColumn;
    cxGridDBTableView2desenho: TcxGridDBColumn;
    cxGridDBTableView2maximo: TcxGridDBColumn;
    cxGridDBTableView2minimo: TcxGridDBColumn;
    TipoMedidas: TFDQuery;
    TipoMedidasidtipomedidas: TFDAutoIncField;
    TipoMedidasnome: TStringField;
    TipoMedidassimbolo: TStringField;
    DSTipoMedidas: TDataSource;
    Materiais: TFDQuery;
    MateriaisC: TFDQuery;
    MateriaisCidmateriais: TFDAutoIncField;
    MateriaisCdescricao: TStringField;
    MateriaisCidunidades: TStringField;
    MateriaisCvalorkg: TBCDField;
    MateriaisCvalormp: TBCDField;
    MateriaisCudatacompra: TDateField;
    MateriaisCvlrultcompra: TBCDField;
    MateriaisCidusuarios: TIntegerField;
    Materiaisidmateriais: TFDAutoIncField;
    Materiaisdescricao: TStringField;
    Materiaisidunidades: TStringField;
    Materiaisvalorkg: TBCDField;
    Materiaisvalormp: TBCDField;
    Materiaisudatacompra: TDateField;
    Materiaisvlrultcompra: TBCDField;
    Materiaisidusuarios: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure PecasTempoNewRecord(DataSet: TDataSet);
    procedure FecharJanelaClick(Sender: TObject);
    procedure Panel6Click(Sender: TObject);
    procedure Panel7Click(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
    procedure Panel4Click(Sender: TObject);
    procedure Panel5Click(Sender: TObject);
    procedure Cal(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure CaculaPecaClick(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure CalculaTodasClick(Sender: TObject);
    procedure cxDBTextEdit1Exit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cxButton12Click(Sender: TObject);
    procedure Panel15Click(Sender: TObject);
    procedure Panel16Click(Sender: TObject);
    procedure Panel12Click(Sender: TObject);
    procedure Panel13Click(Sender: TObject);
    procedure Panel14Click(Sender: TObject);
    procedure PecasMedidasNewRecord(DataSet: TDataSet);
    procedure PecasTempoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPecas: TfrmPecas;
  TotalPeca: Real;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmPecas.CaculaPecaClick(Sender: TObject);
Var nValorHora, total, npeso,nvalorkg,nvalormp,n1: Real;
    nhora,nmin,nsec,segundos: integer;
    cTempo: String;
begin
  inherited;
  //Rotina de Valor Total da Peca

  MateriaisC.Refresh;
  MaquinasC.Refresh;
  MedidasC.Refresh;
  PecasTempoC.Refresh;

  total := 0;
  PecasTempoC.First;
  while not PecasTempoC.eof do begin

     nValorHora := 0;
//     if Maquinas.Locate('idmaquinas', PecasTempoidmaquinas.Value, [loPartialKey]) then begin

        nValorHora := MaquinasCValorHora.Value;
        cTempo := PecasTempoCTempo.AsString;

        n1 := (nValorHora / 3600);
        nhora := StrToInt(Copy(cTempo,1,2));
        nmin := StrToInt(Copy(cTempo,4,2));
        nsec := StrToInt(Copy(cTempo,7,2));
        segundos := ((nhora * 60 * 60) + (nmin * 60) + nsec);

        total := total + (n1*segundos);

 //    end;
 //    if MateriaisC.Locate('idmateriais', TPadraoidmateriais.Value, [loPartialKey]) then begin
        nValorKg := MateriaisCValorKG.Value;
        nValormp := MateriaisCValorMP.Value;
//     end;
//     if MedidasC.Locate('idpolegada', TPadraoidpolegada.Value, [loPartialKey]) then begin
        nPeso := MedidasCPeso.Value;
//     end;

     PecasTempoC.Next;
  end;
  PecasTempoC.First;

  if TPadraoTratamento.Value = 'S' then begin
     total := total + (nPeso * nValorKg * TPadraoComprimento.Value);
  end;
  total := total + (nPeso * nValorMP * TPadraoComprimento.Value);

  total := total * ( 1 + (TPadraoLucro.Value/100));
  total := total * ( 1 + (TPadraoImposto.Value/100));

  TotalPeca := total;

end;

procedure TfrmPecas.cxButton12Click(Sender: TObject);
begin
  inherited;
  PageControl1.ActivePageIndex := 2;
end;

procedure TfrmPecas.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     if TPadrao.State in [dsEdit,dsInsert] then Begin
        TPadrao.FieldByName( 'PDFPECA').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmPecas.cxDBTextEdit1Exit(Sender: TObject);
begin
  inherited;
  if TPadrao.State = dsInsert then
     TPadraopdfpeca.Value := OpenPictureDialog1.InitialDir + '\' + TPadraoidpecas.AsString + '.pdf';
end;

procedure TfrmPecas.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  PanelMaquinas.Visible := (TPadrao.State <> dsInsert);
  EstoqueInicial.Enabled := (Pedidos.RecordCount = 0);
end;

procedure TfrmPecas.FecharJanelaClick(Sender: TObject);
begin
  if frmLutha.MDIChildCount = 1 then
     frmLutha.PanelMenu.Visible := True;
  inherited;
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

procedure TfrmPecas.FormActivate(Sender: TObject);
begin
  inherited;
  frmLutha.NomeJanela.Caption := '[Peças]';
end;

procedure TfrmPecas.FormCreate(Sender: TObject);
begin
  inherited;
  Unidades.Open;
  Materiais.Open;
  Usuarios.Open;
  Medidas.Open;
  Maquinas.Open;
  TipoMedidas.Open;
  PecasTempo.Open;
  PecasMedidas.Open;

  MateriaisC.Open;
  MaquinasC.Open;
  MedidasC.Open;
  PecasTempoC.Open;

  Pedidos.Open;

  OpenPictureDialog1.InitialDir := frmLutha.EscolheEmpresaPastaDesenho.AsString + '\';

end;

procedure TfrmPecas.Panel12Click(Sender: TObject);
begin
  inherited;
  PecasMedidas.Append;
  cxDBLookupComboBox7.SetFocus;

end;

procedure TfrmPecas.Panel13Click(Sender: TObject);
begin
  inherited;
   if not (PecasMedidas.State in [dsEdit,dsInsert]) then PecasMedidas.Edit;
   cxDBLookupComboBox7.SetFocus;

end;

procedure TfrmPecas.Panel14Click(Sender: TObject);
begin
  inherited;
  if PecasMedidas.RecordCount > 0 then begin
     if MessageDlg( 'Deseja Excluir Esta Medida desta peca ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
        PecasMedidas.Delete;
     end;
  end;
end;

procedure TfrmPecas.Panel15Click(Sender: TObject);
begin
  inherited;
  if PecasMedidas.State in [dsEdit,dsInsert] then PecasMedidas.Post;
  cxGrid3.SetFocus;

end;

procedure TfrmPecas.Panel16Click(Sender: TObject);
begin
  inherited;
  if PecasMedidas.State in [dsEdit,dsInsert] then PecasMedidas.Cancel;
  cxGrid3.SetFocus;

end;

procedure TfrmPecas.Panel2Click(Sender: TObject);
begin
  inherited;
  PecasTempo.Insert;
end;

procedure TfrmPecas.Panel4Click(Sender: TObject);
begin
  inherited;
  if not (PecasTempo.State in [dsEdit,dsInsert]) then PecasTempo.Edit;
  cxDBMaskEdit1.SetFocus;
end;

procedure TfrmPecas.Panel5Click(Sender: TObject);
begin
  inherited;
  if PecasTempo.RecordCount > 0 then begin
     if MessageDlg( 'Deseja Excluir Esta Maquina desta peca ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
        PecasTempo.Delete;
        if not (TPadrao.State in [dsEdit,dsEdit]) then begin
           TPadrao.Edit;
           TPadrao.Post;
        end;
     end;
  end;
end;

procedure TfrmPecas.Panel6Click(Sender: TObject);
begin
  inherited;
  if PecasTempo.State in [dsEdit,dsInsert] then PecasTempo.Post;
  cxGrid2.SetFocus;

  //Realizar o Calculo da peça
  if not (TPadrao.State in [dsEdit,dsEdit]) then begin
     TPadrao.Edit;
     TPadrao.Post;
  end;

end;

procedure TfrmPecas.Panel7Click(Sender: TObject);
begin
  inherited;
  if PecasTempo.State in [dsEdit,dsInsert] then PecasTempo.Cancel;
  cxGrid2.SetFocus;
end;

procedure TfrmPecas.PecasMedidasNewRecord(DataSet: TDataSet);
begin
  inherited;
//  PecasMedidas.FieldByName('idpecas').Value := TPadrao.FieldByName('idpecas').Value;
  PecasMedidas.FieldByName('idtipomedidas').Value := 1;
end;

procedure TfrmPecas.PecasTempoBeforePost(DataSet: TDataSet);
begin
  inherited;
  if PecasTempoTempo.AsString > '23:59:59' then begin
     ShowMessage( 'Tempo mais que 24hs, para calculo no tempo do pedido o valor será de 23:59:59' );
  end;
end;

procedure TfrmPecas.PecasTempoNewRecord(DataSet: TDataSet);
begin
  inherited;
  PecasTempoidusuarios.Value := CodigoUsuarioSistema;
  cxDBLookupComboBox6.SetFocus;
end;

procedure TfrmPecas.TPadraoBeforePost(DataSet: TDataSet);
begin
  inherited;
  CaculaPecaClick(self);
  TPadraoValorTotal.Value := TotalPeca;
  TPadraoEstoqueAtual.Value := TPadraoEstoqueInicial.Value + TPadraoqtdeproduzida.Value - TPadraoqtdeaentregar.Value -
                               TPadraoqtdeEntregue.Value;
  TPadraoEstoquePrevisto.Value := TPadraoEstoqueAtual.Value + TPadraoqtdeaproduzir.Value - TPadraoqtdepedabertos.Value;
end;

procedure TfrmPecas.TPadraoNewRecord(DataSet: TDataSet);
begin
  inherited;
  TPadraoDataCadastro.Value := Date;
  TPadraoAtivo.Value := 'S';
  TPadraoidusuarios.Value := CodigoUsuarioSistema;
  TPadraoLucro.Value := 12;
  TPadraoImposto.Value := 18;
  TPadraoidunidades.Value := 'CX';
  TPadraovalortotal.Value := 0;
  TPadraoComprimento.Value := 0;
  TPadraoqtdeaentregar.Value := 0;
  TPadraoestoqueinicial.Value := 0;
  TPadraoestoqueminimo.Value := 0;
  TPadraoqtdeproduzida.Value := 0;
  TPadraoqtdepedabertos.Value := 0;
  TPadraoqtdeaproduzir.Value := 0;
  TPadraoqtdeaentregar.Value := 0;
  TPadraoqtdeentregue.Value := 0;
  TPadraoqtdedescartada.Value := 0;
  TPadraoestoqueprevisto.Value := 0;
  TPadraoestoqueatual.Value := 0;
  TPadraototalvendas.Value := 0;
  TPadraoTratamento.Value := 'N';
  TPadraopdfpeca.Value := OpenPictureDialog1.InitialDir + '\' + TPadraoidpecas.AsString;
end;

procedure TfrmPecas.Cal(Sender: TObject);
begin
  inherited;
  OpenPDF(TPadrao.FieldByName( 'PDFPECA').AsString, SW_SHOWMAXIMIZED);
end;



procedure TfrmPecas.CalculaTodasClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('Deseja Realmente Calcular Todas as Peças !!!', mtInformation, [mbYes,mbNo], 0) = mrYes then begin

     TPadrao.DisableControls;
     TPadrao.First;
     ProgressBar1.Max := TPadrao.RecordCount;
     ProgressBar1.Position := 0;
     ProgressBar1.Repaint;
     Processamento.Caption := 'Peças 1 de ' + IntToStr(ProgressBar1.Max);
     Processamento.Repaint;
     while not TPadrao.Eof do begin
        TPadrao.Edit;
        CaculaPecaClick(Sender);
        TPadrao.Post;
        ProgressBar1.Position := ProgressBar1.Position + 1;
        ProgressBar1.Repaint;
        Processamento.Caption := 'Peças ' + IntToStr( ProgressBar1.Position ) + ' de ' + IntToStr(ProgressBar1.Max);
        Processamento.Repaint;
        TPadrao.Next;
        Application.ProcessMessages;
     end;

     ProgressBar1.Position := 0;
     ProgressBar1.Repaint;
     Processamento.Caption := 'A Processar';
     Processamento.Repaint;
     TPadrao.EnableControls;
     TPadrao.First;
     ShowMessage( 'Todas as Peças foram recalculadas !!!');
  end;
end;

end.
