unit ufrmPadraoMan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.Grids, Vcl.DBGrids,
  Vcl.DBCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.DBActns, System.Actions,
  Vcl.ActnList, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons, frxClass, frxDBSet, frxPreview, cxControls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, dxSkinsCore, dxSkinBlue, dxSkinscxPCPainter,
  dxSkinLiquidSky, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxSkinSevenClassic, cxContainer, cxTextEdit, cxDBEdit, cxMaskEdit, dxCore,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  frxExportText, frxExportRTF, frxExportCSV, frxExportPDF,cxDBRichEdit, cxRichEdit, ShellAPI, dxSkinDevExpressDarkStyle,
  dxSkinFoggy, dxSkinSilver, Vcl.AppEvnts;

type
  TColor = -$7FFFFFFF-1..$7FFFFFFF;
  TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
  TNotifyEventClose = procedure(Sender: TObject; var Close: Boolean) of object;

  TfrmPadraoMan = class(TForm)
    Panel1: TPanel;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    DSPadrao: TDataSource;
    TPadrao: TFDQuery;
    AList: TActionList;
    DatasetFirst1: TDataSetFirst;
    DatasetPrior1: TDataSetPrior;
    DatasetNext1: TDataSetNext;
    DatasetLast1: TDataSetLast;
    DatasetInsert1: TDataSetInsert;
    DatasetDelete1: TDataSetDelete;
    DatasetEdit1: TDataSetEdit;
    DatasetPost1: TDataSetPost;
    DatasetCancel1: TDataSetCancel;
    DatasetRefresh1: TDataSetRefresh;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxButton5: TcxButton;
    cxButton6: TcxButton;
    cxButton7: TcxButton;
    cxButton8: TcxButton;
    cxButton9: TcxButton;
    cxButton10: TcxButton;
    cxButton11: TcxButton;
    cxButton13: TcxButton;
    DSRPadrao: TfrxDBDataset;
    Relatorio: TfrxReport;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    frxPDFExport1: TfrxPDFExport;
    frxCSVExport1: TfrxCSVExport;
    frxRTFExport1: TfrxRTFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    LabelRegistros: TLabel;
    Registros: TLabel;
    cxButton122: TcxButton;
    FecharJanela: TcxButton;
    Log: TFDQuery;
    DSLog: TDataSource;
    Alterado: TLabel;
    Logidlog: TFDAutoIncField;
    Logdatahora: TSQLTimeStampField;
    Logtipo: TStringField;
    Logcampo: TStringField;
    Logdescricao: TStringField;
    Logidusuario: TIntegerField;
    Logregistro: TStringField;
    Logoperador: TStringField;
    Logtabela: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure cxButton13Click(Sender: TObject);
    procedure cxGrid1DBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure DatasetFirst1Execute(Sender: TObject);
    procedure DatasetPrior1Execute(Sender: TObject);
    procedure DatasetNext1Execute(Sender: TObject);
    procedure DatasetLast1Execute(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure cxButton11Click(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure DSPadraoStateChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DatasetDelete1Execute(Sender: TObject);
    procedure cxGrid1DBTableView1ColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TPadraoAfterPost(DataSet: TDataSet);
    function MessageDlgPosColor(const Msg: string; DlgType: TMsgDlgType;
             Buttons: TMsgDlgButtons; HelpCtx: Longint; X, Y: Integer;
             const HelpFileName: string; AColor : TColor): Integer;
    function MessageDlgColor(const Msg: string; DlgType: TMsgDlgType;
             Buttons: TMsgDlgButtons; AColor : TColor): Integer;
    procedure AtualizaAcessos(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure TPadraoAfterCancel(DataSet: TDataSet);
    procedure TPadraoAfterDelete(DataSet: TDataSet);
    procedure cxButton122Click(Sender: TObject);
    procedure FecharJanelaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TPadraoBeforePost(DataSet: TDataSet);
    procedure TPadraoBeforeDelete(DataSet: TDataSet);
    procedure TPadraoNewRecord(DataSet: TDataSet);
    procedure Ordenar(crescente: boolean; campo: string);
  private
    FOnKeyEscClose: TNotifyEventClose;
    FControl: TControl;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    { Private declarations }
  public
    { Public declarations }
    property OnKeyEscClose: TNotifyEventClose
       read FOnKeyEscClose write FOnKeyEscClose;
    procedure GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
    var cTabelaPrincipal: String;
    Var GravarLog: String;
    Var Inserindo: Boolean;
    Var Crescente: Boolean;
    Var NomeCampo: String;

  end;

var
  frmPadraoMan: TfrmPadraoMan;
  CanClose: Boolean;
  nReg: Integer;

implementation

{$R *.dfm}

uses uprincipal, ufrmVerLog;

procedure TfrmPadraoMan.CMDialogKey(var Message: TCMDialogKey);
begin
  with Message do Begin
    if (CharCode = VK_ESCAPE) then
    begin
      Result := 1;
      CanClose := True;
      if Assigned(FOnKeyEscClose) then
        FOnKeyEscClose(Self, CanClose);
      if CanClose then Self.Close;
    end;
    if (CharCode = VK_TAB) then Result := 0
    else inherited;
  end;
  inherited;
end;

procedure TfrmPadraoMan.cxButton11Click(Sender: TObject);
begin
   if Application.FindComponent('frmVerLog') = nil then
     frmVerLog := TfrmVerLog.Create(Application)
   else frmVerLog.Show;

   if frmVerLog.Log.Active then frmVerLog.Log.Close;

   frmVerLog.Log.Open;
   frmVerLog.Log.ParamByName('REGISTRO').AsString := VarToStr(TPadrao.Fields[0].Value);
   frmVerLog.Log.ParamByName('TABELA').AsString := self.cTabelaPrincipal;
   frmVerLog.Log.Refresh;

end;

procedure TfrmPadraoMan.cxButton122Click(Sender: TObject);
var Arquivo: TextFile;
    nX, nY: SmallInt;
    Cabecalho: TStringLIst;
    LinhaDados: String;
begin
  inherited;

//  cxButton11Click(Sender);

  if not DirectoryExists('C:\tmp') then
     ForceDirectories('C:\tmp');

  DeleteFile('C:\tmp\padrao.csv');

  Cabecalho := TStringList.Create;
  AssignFile(Arquivo, 'c:\tmp\padrao.csv');
  ReWrite(Arquivo);
  Cabecalho := TPadrao.FieldList;
  nY := Cabecalho.Count-1;
  LinhaDados := '';
  For nX := 0 to nY do
  begin
    LinhaDados := LinhaDados + Cabecalho.Strings[nX] + ';';
  end;
  WriteLn(Arquivo, LinhaDados);
  nY := TPadrao.FieldCount-1;
  TPadrao.First;
  TPadrao.DisableControls;
  while not TPadrao.Eof do begin
    LinhaDados := '';
    For nX := 0 to nY do
    begin
      if TPadrao.FieldByName(Cabecalho.Strings[nX]).IsBlob then
         LinhaDados := LinhaDados + ' ' + ';'
      else
         LinhaDados := LinhaDados + TPadrao.FieldByName(Cabecalho.Strings[nX]).AsString+';';
    end;
    WriteLn(Arquivo, LinhaDados);
    TPadrao.Next;
  end;
//  Cabecalho.Free;
  CloseFile(Arquivo);
  TPadrao.EnableControls;
  TPadrao.First;

  ShellExecute(0,'open',PChar('C:\tmp\padrao.csv'),nil,nil,SW_SHOW);
end;

procedure TfrmPadraoMan.cxButton13Click(Sender: TObject);
var
 Memo1: TfrxMemoView; Memo2: TfrxMemoView; Imagem: TfrxPictureView; ponteiro:pointer;
begin
   ponteiro := TPadrao.GetBookmark;
   TPadrao.DisableControls;

   Memo1 := Relatorio.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := self.Caption;

   Memo2 := Relatorio.FindObject('Memo11') as TfrxMemoView;
   Memo2.Text := frmLutha.EscolheEmpresa.FieldByName('razaosocial').AsString;

   Imagem := Relatorio.FindObject('Picture2') as TfrxPictureView;
   Imagem.Picture.LoadFromFile( frmLutha.EscolheEmpresa.FieldByName('logotipo').Value );

   Relatorio.ShowReport(True);

   TPadrao.EnableControls;
   TPadrao.GotoBookmark(ponteiro);

end;

procedure TfrmPadraoMan.cxGrid1DBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  NomeCampo := TcxGridDBTableView(Sender).Columns[AColumn.Index].DataBinding.FieldName;
  Crescente := (TcxGridTableView(Sender).Columns[AColumn.Index].SortOrder = soAscending);
  if Crescente then
     TPadrao.IndexFieldNames := Nomecampo + ':D'
  else
     TPadrao.IndexFieldNames := Nomecampo;

end;

procedure TfrmPadraoMan.cxGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
{
 if AViewInfo.GridRecord.Selected then
  begin
    ACanvas.Brush.Color       := clAqua;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style :=[fsBold];
  end
  else
  begin
    if AViewInfo.GridRecord.RecordIndex mod 2 = 0 then
      ACanvas.Brush.Color := clWindow
    else
      ACanvas.Brush.Color := clSkyBlue;
  end; }
end;

procedure TfrmPadraoMan.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadraoMan.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadraoMan.DatasetDelete1Execute(Sender: TObject);
begin
  if MessageDlg('Deseja Realmente Excluir este Registro ?', mtInformation, [mbYes,mbNo],0) = mrYes then
     DatasetDelete1.DataSource.DataSet.Delete
  else Abort;
end;

procedure TfrmPadraoMan.DatasetFirst1Execute(Sender: TObject);
begin
    DatasetFirst1.DataSource.DataSet.First;
    if PageControl1.ActivePageIndex = 1 then cxGrid1.SetFocus;

end;

procedure TfrmPadraoMan.DatasetLast1Execute(Sender: TObject);
begin
    DatasetLast1.DataSource.DataSet.Last;
    if PageControl1.ActivePageIndex = 1 then cxGrid1.SetFocus;

end;

procedure TfrmPadraoMan.DatasetNext1Execute(Sender: TObject);
begin
    DatasetNext1.DataSource.DataSet.Next;
    if PageControl1.ActivePageIndex = 1 then cxGrid1.SetFocus;

end;

procedure TfrmPadraoMan.DatasetPrior1Execute(Sender: TObject);
begin
    DatasetPrior1.DataSource.DataSet.Prior;
    if PageControl1.ActivePageIndex = 1 then cxGrid1.SetFocus;

end;

procedure TfrmPadraoMan.DBGrid1DblClick(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadraoMan.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
   Registros.Caption := IntToStr(TPadrao.Recno) + ' de ' + IntToStr(nReg);
   Registros.Repaint;
end;

procedure TfrmPadraoMan.DSPadraoStateChange(Sender: TObject);
var i : Integer;
    Temp: TComponent;
begin
   if PageControl1.ActivePageIndex = 1 then
      PageControl1.ActivePageIndex := 0;
   if (TPadrao.State = dsInsert) then begin
     For i := 0 to ComponentCount - 1 do Begin
           Temp := Components[i];
           if Components[i].Tag = -1 then Begin
              if ((Temp is TcxDBTextEdit) And (Temp As TcxDBTextEdit).Enabled) then Begin
                 if (Temp As TcxDBTextEdit).Visible then (Temp As TcxDBTextEdit).SetFocus;
                 Exit;
              end;
              if ((Temp is TcxDBDateEdit) And (Temp As TcxDBDateEdit).Enabled) then Begin
                 if (Temp As TcxDBDateEdit).Visible then (Temp As TcxDBDateEdit).SetFocus;
                Exit;
             end;
              if ((Temp is TcxDBLookupComboBox) And (Temp As TcxDBLookupComboBox).Enabled) then Begin
                 if (Temp As TcxDBLookupComboBox).Visible then (Temp As TcxDBLookupComboBox).SetFocus;
                 Exit;
             end;
          end;
      end;
   end;
end;

procedure TfrmPadraoMan.FecharJanelaClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmPadraoMan.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if TPadrao.State in [dsInsert, dsEdit] then Begin
     if MessageDlg( 'Deseja salvar as Alterações', mtInformation, [mbNo, mbYes], 0 ) = mrYes then
           TPadrao.Post;
  End;
  TPadrao.Close;

  frmLutha.PanelDados.Visible := (frmLutha.MDIChildCount = 1);

  Log.Close;
  Action := caFree;
  self := nil;
  frmLutha.NomeJanela.caption := '';
  frmLutha.NomeJanela.Repaint;

end;

procedure TfrmPadraoMan.FormCreate(Sender: TObject);
begin
  GravarLog := 'S';

  TPadrao.Open;
  TPadrao.First;

  Log.ParamByName('REGISTRO').AsString := VarToStr(TPadrao.Fields[0].Value);
  Log.ParamByName('TABELA').AsString := self.cTabelaPrincipal;
  Log.Open;

  AtualizaAcessos(Sender);
  nReg := TPadrao.RecordCount;
  Registros.Caption := IntToStr(TPadrao.Recno) + ' de ' + IntToStr(nReg);
  Registros.Repaint;

  Alterado.Visible := (Log.RecordCount > 0);

  cTabelaPrincipal := self.Caption;

end;

procedure TfrmPadraoMan.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
            if not ((ActiveControl is TcxDBRichEdit) or
                    (ActiveControl is TcxRichEdit) or
                    (ActiveControl is TcxDBMemo) or
                    (ActiveControl is TCustomListBox)) then begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
             end;
          end;
  end;
end;

procedure TfrmPadraoMan.FormShow(Sender: TObject);
begin
   Inserindo := False;
   nReg := TPadrao.RecordCount;
   Registros.Caption := IntToStr(TPadrao.Recno) + ' de ' + IntToStr(nReg);
   Registros.Repaint;
   PageControl1.ActivePageIndex := 0;
   TPadrao.Refresh;
end;

procedure TfrmPadraoMan.PageControl1Change(Sender: TObject);
begin
   if PageControl1.ActivePageIndex = 1 then cxGrid1.SetFocus;
end;

procedure TfrmPadraoMan.TPadraoAfterCancel(DataSet: TDataSet);
begin
   Inserindo := False;
end;

procedure TfrmPadraoMan.TPadraoAfterDelete(DataSet: TDataSet);
begin
   nReg := TPadrao.RecordCount;
   Registros.Caption := IntToStr(TPadrao.Recno) + ' de ' + IntToStr(nReg);
   Registros.Repaint;
   PageControl1.ActivePageIndex := 1;
   TPadrao.Refresh;
end;

procedure TfrmPadraoMan.TPadraoAfterPost(DataSet: TDataSet);
begin
   if (Gravarlog = 'S') then begin
      if Inserindo then GravaLog('I', self.cTabelaPrincipal, DataSet, '0');
      Inserindo := False;
   end;
   TPadrao.Refresh;
   nReg := TPadrao.RecordCount;
   Registros.Caption := IntToStr(TPadrao.Recno) + ' de ' + IntToStr(nReg);
   Registros.Repaint;
   Log.Refresh;
end;

procedure TfrmPadraoMan.TPadraoBeforeDelete(DataSet: TDataSet);
begin
   if (GravarLog = 'S') then GravaLog('E', self.cTabelaPrincipal, DataSet, '0');
end;

procedure TfrmPadraoMan.TPadraoBeforePost(DataSet: TDataSet);
Var cTipo: String;
begin
   if (Gravarlog = 'S') then begin
      if TPadrao.State = dsEdit  then GravaLog('A', self.cTabelaPrincipal, DataSet, '0');
   end;
end;

procedure TfrmPadraoMan.TPadraoNewRecord(DataSet: TDataSet);
begin
   Inserindo := True;
end;

function TfrmPadraoMan.MessageDlgPosColor(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons; HelpCtx: Longint; X, Y: Integer;
  const HelpFileName: string; AColor : TColor): Integer;
begin
  with CreateMessageDialog(Msg, DlgType, Buttons) do
    try
      Color := AColor;
      HelpContext := HelpCtx;
      HelpFile := HelpFileName;
      if X >= 0 then Left := X;
      if Y >= 0 then Top := Y;
      if (Y < 0) and (X < 0) then Position := poScreenCenter;
      Result := ShowModal;
    finally
      Free;
    end;
end;

function TfrmPadraoMan.MessageDlgColor(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons; AColor : TColor): Integer;
begin
  Result := MessageDlgPosColor(Msg, DlgType, Buttons, 0, -1, -1, '', AColor);
end;

procedure TfrmPadraoMan.AtualizaAcessos(Sender: TObject);
Var I: Integer;
    Temp: TComponent;
begin
    frmLutha.Acessos.ParamByName('CODIGOUSUARIO').Value := frmLutha.Usuarios.FieldByName('idusuarios').Value;
    frmLutha.Acessos.Refresh;
    frmLutha.Acessos.First;
    While not frmLutha.Acessos.Eof do Begin
       for I := ComponentCount - 1 downto 0 do
       begin
          Temp := Components[I];
          if (Temp.Tag = frmLutha.Acessos.FieldByName( 'idopcoesdeacesso' ).AsInteger) then Begin
            if (Temp is TFDQuery) then Begin

                (Temp as TFDQuery).UpdateOptions.EnableInsert := (frmLutha.Acessos.FieldByName( 'INCLUIR' ).AsString = 'S');
                (Temp as TFDQuery).UpdateOptions.EnableUpdate   := (frmLutha.Acessos.FieldByName( 'ALTERAR' ).AsString = 'S');
                (Temp as TFDQuery).UpdateOptions.EnableDelete  := (frmLutha.Acessos.FieldByName( 'EXCLUIR' ).AsString = 'S');

                cxButton5.Enabled := (frmLutha.Acessos.FieldByName( 'INCLUIR' ).AsString = 'S');
                cxButton6.Enabled := (frmLutha.Acessos.FieldByName( 'ALTERAR' ).AsString = 'S');
                cxButton9.Enabled := (frmLutha.Acessos.FieldByName( 'EXCLUIR' ).AsString = 'S');

                Break;
             end;
          end;
       end;
       frmLutha.Acessos.Next;
    end;
    frmLutha.Acessos.First;
end;

procedure TfrmPadraoMan.GravaLog(cTipo: String; cTabela: String; DataSet: TDataSet; cRegistro: String);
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
               LogDescricao.Value := 'Alterado de:' + '"' + VarToStr(DataSet.Fields[i].OldValue) + '"' + ' PARA: ' + '"' + VarToStr(DataSet.Fields[i].NewValue) + '"';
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

procedure TfrmPadraoMan.Ordenar(crescente: boolean; campo: string);
begin
    if not Crescente then
       TPadrao.IndexFieldNames := campo
    else
       TPadrao.IndexFieldNames := campo + ':D';
    TPadrao.Refresh;
end;


end.
