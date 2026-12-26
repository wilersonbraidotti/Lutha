unit ufrmEmpresas;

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
  cxButtons, Vcl.ExtCtrls, cxMemo, cxCalendar, cxSpinEdit, cxImage, Vcl.ExtDlgs, cxButtonEdit, Vcl.FileCtrl, cxCheckBox;

type
  TfrmEmpresas = class(TfrmPadraoMan)
    TPadraoidempresa: TFDAutoIncField;
    TPadraofantasia: TStringField;
    TPadraorazaosocial: TStringField;
    TPadraodatacadastro: TDateField;
    TPadraoendereco: TStringField;
    TPadraocomplemento: TStringField;
    TPadraocep: TStringField;
    TPadraoidcidades: TIntegerField;
    TPadraobairro: TStringField;
    TPadraoidestados: TStringField;
    TPadraocnpj: TStringField;
    TPadraoie: TStringField;
    TPadraoemail: TStringField;
    TPadraotelefone1: TStringField;
    TPadraotelefone2: TStringField;
    TPadraocelular: TStringField;
    TPadraofax: TStringField;
    TPadraoobs: TMemoField;
    TPadraopastaicones: TStringField;
    TPadraopastadesenho: TStringField;
    TPadraopastacqmp: TStringField;
    TPadraopastacqtt: TStringField;
    cxGrid1DBTableView1idempresa: TcxGridDBColumn;
    cxGrid1DBTableView1fantasia: TcxGridDBColumn;
    cxGrid1DBTableView1razaosocial: TcxGridDBColumn;
    cxGrid1DBTableView1datacadastro: TcxGridDBColumn;
    cxGrid1DBTableView1endereco: TcxGridDBColumn;
    cxGrid1DBTableView1complemento: TcxGridDBColumn;
    cxGrid1DBTableView1cep: TcxGridDBColumn;
    cxGrid1DBTableView1idcidades: TcxGridDBColumn;
    cxGrid1DBTableView1bairro: TcxGridDBColumn;
    cxGrid1DBTableView1idestados: TcxGridDBColumn;
    cxGrid1DBTableView1cnpj: TcxGridDBColumn;
    cxGrid1DBTableView1ie: TcxGridDBColumn;
    cxGrid1DBTableView1email: TcxGridDBColumn;
    cxGrid1DBTableView1telefone1: TcxGridDBColumn;
    cxGrid1DBTableView1telefone2: TcxGridDBColumn;
    cxGrid1DBTableView1celular: TcxGridDBColumn;
    cxGrid1DBTableView1fax: TcxGridDBColumn;
    cxGrid1DBTableView1obs: TcxGridDBColumn;
    cxGrid1DBTableView1pastaicones: TcxGridDBColumn;
    cxGrid1DBTableView1pastadesenho: TcxGridDBColumn;
    cxGrid1DBTableView1pastacqmp: TcxGridDBColumn;
    cxGrid1DBTableView1pastacqtt: TcxGridDBColumn;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label5: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label16: TLabel;
    cxDBTextEdit14: TcxDBTextEdit;
    Label17: TLabel;
    cxDBTextEdit15: TcxDBTextEdit;
    Label18: TLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    Label19: TLabel;
    cxDBMemo1: TcxDBMemo;
    Label20: TLabel;
    Label14: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    cxImage1: TcxImage;
    Button1: TButton;
    OpenPictureDialog1: TOpenPictureDialog;
    cxDBButtonEdit1: TcxDBButtonEdit;
    Label24: TLabel;
    TPadraologotipo: TStringField;
    cxDBButtonEdit2: TcxDBButtonEdit;
    cxDBButtonEdit3: TcxDBButtonEdit;
    cxDBButtonEdit4: TcxDBButtonEdit;
    Label21: TLabel;
    cxDBButtonEdit5: TcxDBButtonEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    DSCidades: TDataSource;
    Cidades: TFDQuery;
    DSEstado: TDataSource;
    Estado: TFDQuery;
    Cidadesidcidades: TFDAutoIncField;
    Cidadesnomecidade: TStringField;
    Cidadesidestados: TStringField;
    Cidadesibge: TIntegerField;
    Cidadesibge7: TIntegerField;
    Estadoidestados: TStringField;
    Estadodescricao: TStringField;
    Estadoregiao: TStringField;
    Estadoibge: TIntegerField;
    Label25: TLabel;
    cxDBButtonEdit6: TcxDBButtonEdit;
    TPadraopastaorcamento: TStringField;
    cxDBCheckBox1: TcxDBCheckBox;
    TPadraousaqualidade: TStringField;
    cxDBCheckBox2: TcxDBCheckBox;
    TPadraousamov: TStringField;
    procedure cxImage1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure cxDBButtonEdit3PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit4PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit5PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure FormActivate(Sender: TObject);
    procedure cxDBButtonEdit6PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEmpresas: TfrmEmpresas;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmEmpresas.Button1Click(Sender: TObject);
begin
  inherited;
  if TPadrao.State = dsEdit then Begin
     TPadrao.FieldByName( 'LOGOTIPO').AsString := '';
     cxImage1.Picture.Assign(nil);
  end

end;

procedure TfrmEmpresas.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
   if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State = dsEdit then Begin
        TPadrao.FieldByName( 'LOGOTIPO').AsString := OpenPictureDialog1.FileName;
     end
  end;
end;

procedure TfrmEmpresas.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var Dir: String;
begin
  inherited;
  Dir := 'C:\Lutha';
  if SelectDirectory(Dir, [sdAllowCreate, sdPerformCreate, sdPrompt],1000) then begin
     if (TPadrao.State in [dsEdit,dsInsert]) then Begin
        TPadrao.FieldByName( 'PASTAICONES').AsString := Dir;
     end;
  end;
end;

procedure TfrmEmpresas.cxDBButtonEdit3PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var Dir: String;
begin
  inherited;
  Dir := 'C:\Lutha';
  if SelectDirectory(Dir, [sdAllowCreate, sdPerformCreate, sdPrompt],1000) then begin
     if (TPadrao.State in [dsEdit,dsInsert]) then Begin
        TPadrao.FieldByName( 'PASTADESENHO').AsString := Dir;
     end;
  end;
end;

procedure TfrmEmpresas.cxDBButtonEdit4PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var Dir: String;
begin
  inherited;
  Dir := 'C:\Lutha';
  if SelectDirectory(Dir, [sdAllowCreate, sdPerformCreate, sdPrompt],1000) then begin
     if (TPadrao.State in [dsEdit,dsInsert]) then Begin
        TPadrao.FieldByName( 'PASTACQTT').AsString := Dir;
     end;
  end;
end;

procedure TfrmEmpresas.cxDBButtonEdit5PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var Dir: String;
begin
  inherited;
  Dir := 'C:\Lutha';
  if SelectDirectory(Dir, [sdAllowCreate, sdPerformCreate, sdPrompt],1000) then begin
     if (TPadrao.State in [dsEdit,dsInsert]) then Begin
        TPadrao.FieldByName( 'PASTACQMP').AsString := Dir;
     end;
  end;
end;

procedure TfrmEmpresas.cxDBButtonEdit6PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
Var Dir: String;
begin
  inherited;
  Dir := 'C:\Lutha';
  if SelectDirectory(Dir, [sdAllowCreate, sdPerformCreate, sdPrompt],1000) then begin
     if (TPadrao.State in [dsEdit,dsInsert]) then Begin
        TPadrao.FieldByName( 'PASTAORCAMENTO').AsString := Dir;
     end;
  end;
end;

procedure TfrmEmpresas.cxImage1DblClick(Sender: TObject);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State = dsEdit then Begin
        TPadrao.FieldByName( 'LOGOTIPO').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmEmpresas.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  if TPadrao.FieldByName( 'LOGOTIPO').AsString <> '' then begin
     try
        cxImage1.Picture.LoadFromFile( TPadrao.FieldByName( 'LOGOTIPO').AsString );
     except
        cxImage1.Picture.Assign(nil);
        Abort;
     end;
  end

end;

procedure TfrmEmpresas.FormActivate(Sender: TObject);
begin
  inherited;
  frmLutha.NomeJanela.Caption := '[Empresas]';
end;

procedure TfrmEmpresas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmLutha.EscolheEmpresa.Refresh;
  frmLutha.AtualizaAcessos(Sender);
end;

procedure TfrmEmpresas.FormCreate(Sender: TObject);
begin
  inherited;
  Cidades.Open;
  Estado.Open;
end;

end.
