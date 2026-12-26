unit frmPadraoRelatorios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2010Blue, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls, Vcl.ExtCtrls, frxExportText,
  frxExportRTF, frxExportCSV, frxClass, frxExportPDF, frxDBSet, Vcl.DBActns, System.Actions, Vcl.ActnList, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit, Vcl.ComCtrls, dxCore, cxDateUtils, cxCalendar, Vcl.Menus, cxButtons, cxCheckBox, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ShellAPI, cxCurrencyEdit,
  dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinSilver;

type
  TfrmPadraoRelat = class(TfrmPadrao)
    Empresa: TFDQuery;
    DSEmpresa: TDataSource;
    DSCliente: TDataSource;
    Cliente: TFDQuery;
    DSFornec: TDataSource;
    Fornec: TFDQuery;
    Grid: TcxGrid;
    Dados: TcxGridDBTableView;
    Nivel: TcxGridLevel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    DataI: TcxDateEdit;
    DataF: TcxDateEdit;
    cxButton11: TcxButton;
    cxButton5: TcxButton;
    cxLookupComboBox2: TcxLookupComboBox;
    cxCheckBox2: TcxCheckBox;
    cxCheckBox3: TcxCheckBox;
    cxLookupComboBox3: TcxLookupComboBox;
    GeraRelat: TcxButton;
    Label4: TLabel;
    TipoRelatorio: TcxComboBox;
    FecharJanela: TcxButton;
    TPadrao2: TFDQuery;
    DSPadrao2: TDataSource;
    Relatorio2: TfrxReport;
    DSRPadrao2: TfrxDBDataset;
    Relatorio3: TfrxReport;
    TPadrao3: TFDQuery;
    DSPadrao3: TDataSource;
    DSRPadrao3: TfrxDBDataset;
    Relatorio4: TfrxReport;
    TPadrao4: TFDQuery;
    DSPadrao4: TDataSource;
    DSRPadrao4: TfrxDBDataset;
    Relatorio5: TfrxReport;
    TPadrao5: TFDQuery;
    DSPadrao5: TDataSource;
    DSRPadrao5: TfrxDBDataset;
    Label5: TLabel;
    EscolheOrdem: TcxComboBox;
    RodaProcedure: TFDStoredProc;
    OrdemASC: TRadioButton;
    OrdemDESC: TRadioButton;
    procedure FormCreate(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
    procedure cxCheckBox2Click(Sender: TObject);
    procedure cxCheckBox3Click(Sender: TObject);
    procedure DataFExit(Sender: TObject);
    procedure FecharJanelaClick(Sender: TObject);
    procedure GeraRelatClick(Sender: TObject);
    procedure CriaColunas(Sender: TObject; Tabela: TFDQuery );
    procedure TipoRelatorioPropertiesCloseUp(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    TituloRelat: array[1..5] of string;
    OrdemRelat: array[1..5] of TStringList;
    OrdemRelatCampo: array[1..5] of TStringList;
    cFiltro: String;

  end;

var
  frmPadraoRelat: TfrmPadraoRelat;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmPadraoRelat.cxButton11Click(Sender: TObject);
Var cCondicao : String;
begin
  inherited;

end;

procedure TfrmPadraoRelat.cxButton5Click(Sender: TObject);
var Arquivo: TextFile;
    nX, nY: SmallInt;
    Cabecalho: TStringLIst;
    LinhaDados: String;
begin
  inherited;

  cxButton11Click(Sender);

  if not DirectoryExists('C:\tmp') then ForceDirectories('C:\tmp');

  DeleteFile('C:\tmp\estoque.csv');

  Cabecalho := TStringList.Create;
  AssignFile(Arquivo, 'c:\tmp\relatorios.csv');
  ReWrite(Arquivo);

  if TipoRelatorio.ItemIndex = 0 then Cabecalho := TPadrao.FieldList;
  if TipoRelatorio.ItemIndex = 1 then Cabecalho := TPadrao2.FieldList;
  if TipoRelatorio.ItemIndex = 2 then Cabecalho := TPadrao3.FieldList;
  if TipoRelatorio.ItemIndex = 3 then Cabecalho := TPadrao4.FieldList;
  if TipoRelatorio.ItemIndex = 4 then Cabecalho := TPadrao5.FieldList;

  nY := Cabecalho.Count-1;
  LinhaDados := '';
  For nX := 0 to nY do
  begin
    LinhaDados := LinhaDados + Cabecalho.Strings[nX] + ';';
  end;
  WriteLn(Arquivo, LinhaDados);

  if TipoRelatorio.ItemIndex = 0 then nY := TPadrao.FieldCount-1;
  if TipoRelatorio.ItemIndex = 1 then nY := TPadrao2.FieldCount-1;
  if TipoRelatorio.ItemIndex = 2 then nY := TPadrao3.FieldCount-1;
  if TipoRelatorio.ItemIndex = 3 then nY := TPadrao4.FieldCount-1;
  if TipoRelatorio.ItemIndex = 4 then nY := TPadrao5.FieldCount-1;

  if TipoRelatorio.ItemIndex = 0 then begin
     TPadrao.First;
     TPadrao.DisableControls;
     while not TPadrao.Eof do begin
       LinhaDados := '';
       For nX := 0 to nY do begin
         if TPadrao.FieldByName(Cabecalho.Strings[nX]).IsBlob then
            LinhaDados := LinhaDados + ' ' + ';'
         else
            LinhaDados := LinhaDados + TPadrao.FieldByName(Cabecalho.Strings[nX]).AsString+';';
       end;
       WriteLn(Arquivo, LinhaDados);
       TPadrao.Next;
     end;
  end;
  if TipoRelatorio.ItemIndex = 1 then begin
     TPadrao2.First;
     TPadrao2.DisableControls;
     while not TPadrao2.Eof do begin
       LinhaDados := '';
       For nX := 0 to nY do begin
         if TPadrao2.FieldByName(Cabecalho.Strings[nX]).IsBlob then
            LinhaDados := LinhaDados + ' ' + ';'
         else
            LinhaDados := LinhaDados + TPadrao2.FieldByName(Cabecalho.Strings[nX]).AsString+';';
       end;
       WriteLn(Arquivo, LinhaDados);
       TPadrao2.Next;
     end;
  end;
  if TipoRelatorio.ItemIndex = 2 then begin
     TPadrao3.First;
     TPadrao3.DisableControls;
     while not TPadrao3.Eof do begin
       LinhaDados := '';
       For nX := 0 to nY do begin
         if TPadrao3.FieldByName(Cabecalho.Strings[nX]).IsBlob then
            LinhaDados := LinhaDados + ' ' + ';'
         else
            LinhaDados := LinhaDados + TPadrao3.FieldByName(Cabecalho.Strings[nX]).AsString+';';
       end;
       WriteLn(Arquivo, LinhaDados);
       TPadrao3.Next;
     end;
  end;
  if TipoRelatorio.ItemIndex = 3 then begin
     TPadrao4.First;
     TPadrao4.DisableControls;
     while not TPadrao4.Eof do begin
       LinhaDados := '';
       For nX := 0 to nY do begin
         if TPadrao4.FieldByName(Cabecalho.Strings[nX]).IsBlob then
            LinhaDados := LinhaDados + ' ' + ';'
         else
            LinhaDados := LinhaDados + TPadrao4.FieldByName(Cabecalho.Strings[nX]).AsString+';';
       end;
       WriteLn(Arquivo, LinhaDados);
       TPadrao4.Next;
     end;
  end;
  if TipoRelatorio.ItemIndex = 4 then begin
     TPadrao5.First;
     TPadrao5.DisableControls;
     while not TPadrao5.Eof do begin
       LinhaDados := '';
       For nX := 0 to nY do begin
         if TPadrao5.FieldByName(Cabecalho.Strings[nX]).IsBlob then
            LinhaDados := LinhaDados + ' ' + ';'
         else
            LinhaDados := LinhaDados + TPadrao5.FieldByName(Cabecalho.Strings[nX]).AsString+';';
       end;
       WriteLn(Arquivo, LinhaDados);
       TPadrao5.Next;
     end;
  end;
//  Cabecalho.Free;
  CloseFile(Arquivo);
  if TipoRelatorio.ItemIndex = 0 then begin
     TPadrao.EnableControls;
     TPadrao.First;
  end;
  if TipoRelatorio.ItemIndex = 1 then begin
     TPadrao2.EnableControls;
     TPadrao2.First;
  end;
  if TipoRelatorio.ItemIndex = 2 then begin
     TPadrao3.EnableControls;
     TPadrao3.First;
  end;
  if TipoRelatorio.ItemIndex = 3 then begin
     TPadrao4.EnableControls;
     TPadrao4.First;
  end;
  if TipoRelatorio.ItemIndex = 4 then begin
     TPadrao5.EnableControls;
     TPadrao5.First;
  end;

  ShellExecute(0,'open',PChar('C:\tmp\relatorios.csv'),nil,nil,SW_SHOW);
end;

procedure TfrmPadraoRelat.cxCheckBox2Click(Sender: TObject);
begin
  inherited;
  cxLookupComboBox2.Visible := cxCheckBox2.Checked;
  if cxLookupComboBox2.Visible then begin
     Cliente.First;
     cxLookupComboBox2.ItemIndex := 0;
     cxLookupComboBox2.SetFocus;
  end;
end;

procedure TfrmPadraoRelat.cxCheckBox3Click(Sender: TObject);
begin
  inherited;
  cxLookupComboBox3.Visible := cxCheckBox3.Checked;
  if cxLookupComboBox3.Visible then begin
     Fornec.First;
     cxLookupComboBox3.ItemIndex := 0;
     cxLookupComboBox3.SetFocus;
  end;
end;

procedure TfrmPadraoRelat.DataFExit(Sender: TObject);
begin
  inherited;
  if DataF.Date < DataI.Date then Begin
     ShowMessage( 'Data Final menor que a data inicial !!!' );
     DataF.SetFocus;
  end;
end;

procedure TfrmPadraoRelat.FecharJanelaClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmPadraoRelat.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmLutha.PanelDados.Visible := (frmLutha.MDIChildCount = 1);

  frmLutha.PanelMenu.Visible := (Application.FindComponent('frmPedidos') = nil);

  Action := caFree;
  self := nil;
  frmLutha.NomeJanela.caption := '';
  frmLutha.NomeJanela.Repaint;
end;

procedure TfrmPadraoRelat.FormCreate(Sender: TObject);
var di,df: TDateTime;
begin
  inherited;
   cFiltro := '';
   DataI.Date := StrToDate('01/01/2000'); DataF.Date := Date;

   Empresa.Open;
   Cliente.Open;
   Fornec.Open;

   TituloRelat[1] := 'Relatório';
   TituloRelat[2] := 'Relatório';
   TituloRelat[3] := 'Relatório';
   TituloRelat[4] := 'Relatório';
   TituloRelat[5] := 'Relatório';

 end;

procedure TfrmPadraoRelat.GeraRelatClick(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Memo3: TfrxMemoView; cOrdem: String; Imagem: TfrxPictureView;begin

   cxButton11Click(Sender);

   if TipoRelatorio.ItemIndex = 0 then begin
      Memo1 := Relatorio.FindObject('Memo12') as TfrxMemoView; Memo1.Text := TituloRelat[1] + ' - Ordem: ' + EscolheOrdem.Text;
      Memo2 := Relatorio.FindObject('Memo11') as TfrxMemoView;
      Memo3 := Relatorio.FindObject('Periodo') as TfrxMemoView;
      Imagem := Relatorio.FindObject('Picture2') as TfrxPictureView;
   end;
   if TipoRelatorio.ItemIndex = 1 then begin
      Memo1 := Relatorio2.FindObject('Memo12') as TfrxMemoView; Memo1.Text := TituloRelat[2] + ' - Ordem: ' + EscolheOrdem.Text;
      Memo2 := Relatorio2.FindObject('Memo11') as TfrxMemoView;
      Memo3 := Relatorio2.FindObject('Periodo') as TfrxMemoView;
      Imagem := Relatorio2.FindObject('Picture2') as TfrxPictureView;
   end;
   if TipoRelatorio.ItemIndex = 2 then begin
      Memo1 := Relatorio3.FindObject('Memo12') as TfrxMemoView; Memo1.Text := TituloRelat[3] + ' - Ordem: ' + EscolheOrdem.Text;
      Memo2 := Relatorio3.FindObject('Memo11') as TfrxMemoView;
      Memo3 := Relatorio3.FindObject('Periodo') as TfrxMemoView;
      Imagem := Relatorio3.FindObject('Picture2') as TfrxPictureView;
   end;
   if TipoRelatorio.ItemIndex = 3 then begin
      Memo1 := Relatorio4.FindObject('Memo12') as TfrxMemoView; Memo1.Text := TituloRelat[4] + ' - Ordem: ' + EscolheOrdem.Text;
      Memo2 := Relatorio4.FindObject('Memo11') as TfrxMemoView;
      Memo3 := Relatorio4.FindObject('Periodo') as TfrxMemoView;
      Imagem := Relatorio4.FindObject('Picture2') as TfrxPictureView;
   end;
   if TipoRelatorio.ItemIndex = 4 then begin
      Memo1 := Relatorio5.FindObject('Memo12') as TfrxMemoView; Memo1.Text := TituloRelat[5] + ' - Ordem: ' + EscolheOrdem.Text;
      Memo2 := Relatorio5.FindObject('Memo11') as TfrxMemoView;
      Memo3 := Relatorio.FindObject('Periodo') as TfrxMemoView;
      Imagem := Relatorio5.FindObject('Picture2') as TfrxPictureView;
   end;

   Memo2.Text := Empresa.FieldByName('razaosocial').AsString;

   Imagem.Picture.LoadFromFile( Empresa.FieldByName('logotipo').Value );

   if cFiltro = '' then
      Memo3.Text := 'Periodo: ' + DataI.Text + ' a ' + DataF.Text
   else
      Memo3.Text := 'Periodo: ' + DataI.Text + ' a ' + DataF.Text + ' - Filtro: ' + cFiltro;

   if TipoRelatorio.ItemIndex = 0 then Relatorio.ShowReport(True);
   if TipoRelatorio.ItemIndex = 1 then Relatorio2.ShowReport(True);
   if TipoRelatorio.ItemIndex = 2 then Relatorio3.ShowReport(True);
   if TipoRelatorio.ItemIndex = 3 then Relatorio4.ShowReport(True);
   if TipoRelatorio.ItemIndex = 4 then Relatorio5.ShowReport(True);

end;

procedure TfrmPadraoRelat.CriaColunas(Sender: TObject; Tabela: TFDQuery );
var nX, nY: SmallInt;
    Cabecalho: TStringList;
begin

  Dados.ClearItems;

  Cabecalho := Tabela.FieldList;
  nY := Cabecalho.Count-1;
  For nX := 0 to nY do  begin
      Dados.CreateColumn;
      Dados.Columns[nx].DataBinding.FieldName := Cabecalho.Strings[nX];
      Dados.Columns[nx].Caption := Cabecalho.Strings[nX];
  end;
  Dados.ApplyBestFit();
end;

procedure TfrmPadraoRelat.TipoRelatorioPropertiesCloseUp(Sender: TObject);
Var j:integer;
begin
  inherited;
  if TipoRelatorio.ItemIndex = 0 then begin
     EscolheOrdem.Properties.Items.Clear;
     for j := 0 to OrdemRelat[1].Count-1 do begin
        EscolheOrdem.Properties.Items.Add( OrdemRelat[1].Strings[j] );
     end;
     EscolheOrdem.Text := OrdemRelat[1].Strings[0];
  end;
  if TipoRelatorio.ItemIndex = 1 then begin
     EscolheOrdem.Properties.Items.Clear;
     for j := 0 to OrdemRelat[2].Count-1 do begin
        EscolheOrdem.Properties.Items.Add( OrdemRelat[2].Strings[j] );
     end;
     EscolheOrdem.Text := OrdemRelat[2].Strings[0];
  end;
   if TipoRelatorio.ItemIndex = 2 then begin
     EscolheOrdem.Properties.Items.Clear;
     for j := 0 to OrdemRelat[3].Count-1 do begin
        EscolheOrdem.Properties.Items.Add( OrdemRelat[3].Strings[j] );
     end;
     EscolheOrdem.Text := OrdemRelat[3].Strings[0];
  end;
  if TipoRelatorio.ItemIndex = 3 then begin
     EscolheOrdem.Properties.Items.Clear;
     for j := 0 to OrdemRelat[4].Count-1 do begin
        EscolheOrdem.Properties.Items.Add( OrdemRelat[4].Strings[j] );
     end;
     EscolheOrdem.Text := OrdemRelat[4].Strings[0];
  end;
  if TipoRelatorio.ItemIndex = 4 then begin
     EscolheOrdem.Properties.Items.Clear;
     for j := 0 to OrdemRelat[5].Count-1 do begin
        EscolheOrdem.Properties.Items.Add( OrdemRelat[5].Strings[j] );
     end;
     EscolheOrdem.Text := OrdemRelat[5].Strings[0];
  end;
  EscolheOrdem.ItemIndex := 0;
  EscolheOrdem.Repaint;

end;

end.
