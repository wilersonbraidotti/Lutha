unit ufrmPadrao;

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
  frxExportText, frxExportRTF, frxExportCSV, frxExportPDF,cxDBRichEdit, cxRichEdit, dxSkinDevExpressDarkStyle,
  dxSkinFoggy, dxSkinSilver;

type
  TColor = -$7FFFFFFF-1..$7FFFFFFF;
  TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
  TNotifyEventClose = procedure(Sender: TObject; var Close: Boolean) of object;

  TfrmPadrao = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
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
    DSRPadrao: TfrxDBDataset;
    Relatorio: TfrxReport;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    frxPDFExport1: TfrxPDFExport;
    frxCSVExport1: TfrxCSVExport;
    frxRTFExport1: TfrxRTFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure cxButton13Click(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure DSPadraoStateChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DatasetDelete1Execute(Sender: TObject);
    procedure cxGrid1DBTableView1ColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    function MessageDlgPosColor(const Msg: string; DlgType: TMsgDlgType;
             Buttons: TMsgDlgButtons; HelpCtx: Longint; X, Y: Integer;
             const HelpFileName: string; AColor : TColor): Integer;
    function MessageDlgColor(const Msg: string; DlgType: TMsgDlgType;
             Buttons: TMsgDlgButtons; AColor : TColor): Integer;
    procedure AtualizaAcessos(Sender: TObject);
  private
    FOnKeyEscClose: TNotifyEventClose;
    FControl: TControl;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    { Private declarations }
  public
    { Public declarations }
    property OnKeyEscClose: TNotifyEventClose
       read FOnKeyEscClose write FOnKeyEscClose;
  end;

var
  frmPadrao: TfrmPadrao;
  CanClose: Boolean;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmPadrao.CMDialogKey(var Message: TCMDialogKey);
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

procedure TfrmPadrao.cxButton13Click(Sender: TObject);
var
 Memo1: TfrxMemoView;
begin
   Memo1 := Relatorio.FindObject('Memo12') as TfrxMemoView;
   Memo1.Text := self.Caption;
   Relatorio.ShowReport(True);
end;

procedure TfrmPadrao.cxGrid1DBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
var
  NomeCampo: string;
  Crescente: Boolean;
begin
  NomeCampo := TcxGridDBTableView(Sender).Columns[AColumn.Index].DataBinding.FieldName;

  if Crescente then
    Crescente := TcxGridTableView(Sender).Columns[AColumn.Index].SortOrder = soAscending
  else
    Crescente := TcxGridTableView(Sender).Columns[AColumn.Index].SortOrder = soDescending;

end;

procedure TfrmPadrao.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadrao.cxGrid1DBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadrao.DatasetDelete1Execute(Sender: TObject);
begin
  if MessageDlg('Deseja Realmente Excluir este Registro ?', mtInformation, [mbYes,mbNo],0) = mrYes then
     TPadrao.Delete
  else Abort;
end;

procedure TfrmPadrao.DBGrid1DblClick(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TfrmPadrao.DSPadraoStateChange(Sender: TObject);
var i : Integer;
    Temp: TComponent;
begin

end;

procedure TfrmPadrao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//   if EncerraMDI = 0 then begin
//     if MessageDlg( 'Deseja realmente sair da Tela ?', mtInformation, [mbNo, mbYes], 0 ) = mrYes then begin
   Action := caFree;
//     end
//     else Action := caNone;
//     end
//  else begin
//     Action := caFree;
//  end;
end;

procedure TfrmPadrao.FormCreate(Sender: TObject);
begin
  AtualizaAcessos(Sender);
end;

procedure TfrmPadrao.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
            if not ((ActiveControl is TcxDBRichEdit) or
                    (ActiveControl is TcxRichEdit) or
                    (ActiveControl is TCustomListBox)) then begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
             end;
          end;
  end;
end;

function TfrmPadrao.MessageDlgPosColor(const Msg: string; DlgType: TMsgDlgType;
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

function TfrmPadrao.MessageDlgColor(const Msg: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons; AColor : TColor): Integer;
begin
  Result := MessageDlgPosColor(Msg, DlgType, Buttons, 0, -1, -1, '', AColor);
end;

procedure TfrmPadrao.AtualizaAcessos(Sender: TObject);
Var I: Integer;
    Temp: TComponent;
begin
{
    frmEmepel.Acessos.ParamByName('CODIGOUSUARIO').Value := frmEmepel.Usuarios.FieldByName('CODIGOUSUARIO').Value;
    frmEmepel.Acessos.Refresh;
    frmEmepel.Acessos.First;
    While not frmEmepel.Acessos.Eof do Begin
       for I := ComponentCount - 1 downto 0 do
       begin
          Temp := Components[I];
          if (Temp.Tag = frmEmepel.Acessos.FieldByName( 'CODIGOTAG' ).AsInteger) then Begin
            if (Temp is TFDQuery) then Begin

                (Temp as TFDQuery).UpdateOptions.EnableInsert := (frmEmepel.Acessos.FieldByName( 'INCLUIR' ).AsString = 'S');
                (Temp as TFDQuery).UpdateOptions.EnableUpdate   := (frmEmepel.Acessos.FieldByName( 'ALTERAR' ).AsString = 'S');
                (Temp as TFDQuery).UpdateOptions.EnableDelete  := (frmEmepel.Acessos.FieldByName( 'EXCLUIR' ).AsString = 'S');

                 Break;
             end;
          end;
       end;
       frmEmepel.Acessos.Next;
    end;
    frmEmepel.Acessos.First;     }
end;


end.
