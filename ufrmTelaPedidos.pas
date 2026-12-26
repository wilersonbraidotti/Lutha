unit ufrmTelaPedidos;

interface

uses
   Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Menus, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxStatusBar, cxScrollBox,
  dxGDIPlusClasses, Vcl.ExtCtrls, cxContainer, cxEdit, cxImage, dxSkinsCore,
  dxSkinLiquidSky, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxSkinSevenClassic, dxSkinsdxStatusBarPainter, Vcl.ImgList, cxClasses,
  cxLocalization, dxSkinsdxNavBarPainter, dxNavBar, dxSkinsForm, Vcl.AppEvnts,
  FireDAC.UI.Intf, FireDAC.Stan.Intf, FireDAC.Comp.UI,
  dxScreenTip, dxCustomHint, cxHint, cxMaskEdit, cxTextEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxButtons, cxMRUEdit, cxDBEdit,
  Vcl.DBCtrls, dxSkinOffice2010Silver, cxPC, dxDockControl, dxDockPanel,
  Vcl.ComCtrls, dxNavBarCollns, dxNavBarBase, Vcl.Themes, Vcl.Styles, FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Comp.Script,
  dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinSilver, cxStyles, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Phys.FBDef, FireDAC.Phys.IBBase,
  FireDAC.Phys.FB, Vcl.Buttons, dxSkinscxPCPainter, dxLayoutContainer, dxLayoutControl, cxCurrencyEdit, cxSpinEdit,
  cxMemo, cxGroupBox, cxRadioGroup, cxCalendar, cxButtonEdit, ShellAPI, Vcl.ExtDlgs;

type
  TfrmTelaPedidos = class(TForm)
    PanelItensPedidos: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label24: TLabel;
    Label23: TLabel;
    Label6: TLabel;
    Label25: TLabel;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    cxDBLookupComboBox6: TcxDBLookupComboBox;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox9: TcxDBLookupComboBox;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    Label1: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Panel8: TPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Panel9: TPanel;
    Label18: TLabel;
    Image1: TImage;
    cxDBSpinEdit3: TcxDBSpinEdit;
    cxDBSpinEdit4: TcxDBSpinEdit;
    cxDBSpinEdit5: TcxDBSpinEdit;
    cxDBSpinEdit6: TcxDBSpinEdit;
    cxDBSpinEdit7: TcxDBSpinEdit;
    cxDBSpinEdit8: TcxDBSpinEdit;
    cxDBSpinEdit9: TcxDBSpinEdit;
    cxDBSpinEdit10: TcxDBSpinEdit;
    cxDBSpinEdit11: TcxDBSpinEdit;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label12: TLabel;
    Label13: TLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    Label14: TLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit10: TcxDBTextEdit;
    Label16: TLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    Label17: TLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    Label21: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    Label30: TLabel;
    cxDBTextEdit14: TcxDBTextEdit;
    Label31: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label32: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxDBMemo1: TcxDBMemo;
    Label33: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label34: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label35: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    VerCQMP: TPanel;
    Label38: TLabel;
    Image2: TImage;
    Label46: TLabel;
    cxDBButtonEdit2: TcxDBButtonEdit;
    VerCQTT: TPanel;
    Label52: TLabel;
    Image3: TImage;
    OpenPictureDialog1: TOpenPictureDialog;
    OpenPictureDialog2: TOpenPictureDialog;
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cxDBLookupComboBox1Exit(Sender: TObject);
    procedure cxDBSpinEdit1Exit(Sender: TObject);
    procedure cxDBSpinEdit2Exit(Sender: TObject);
    procedure cxDBSpinEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure cxDBTextEdit2Exit(Sender: TObject);
    procedure cxDBCurrencyEdit4Exit(Sender: TObject);
    procedure VerCQMPClick(Sender: TObject);
    procedure VerCQTTClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaPedidos: TfrmTelaPedidos;

implementation

{$R *.dfm}

uses ufrmPedidos, uprincipal;

procedure TfrmTelaPedidos.cxButton1Click(Sender: TObject);
begin
   cxDBTextEdit2Exit(Sender);
   cxDBSpinEdit1Exit(Sender);
   cxDBSpinEdit2Exit(Sender);

   if frmPedidos.Itensqtdepedido.Value = 0 then begin
      ShowMessage( 'Quantidade do Pedido não pode ser Zero !!!' );
      cxDBTextEdit2.SetFocus;
      Abort;
   end;

   if frmPedidos.Itensvalorunitario.Value = 0 then begin
      ShowMessage( 'Valor Unitário do Pedido não pode ser Zero !!!' );
      cxDBCurrencyEdit4.SetFocus;
      Abort;
   end;

   if ((frmPedidos.Itensqtdeaentregar.Value > 0) and cxDBSpinEdit1.Enabled) then begin
      if MessageDlg('Existe qtde a ser entregue ao cliente, você não poderá mais alterar este campo pois vai afetar o estoque ... Confirma ?', mtinformation, [mbYes,mbNo], 0 ) = mrNo then
         Abort;
   end;
   if ((frmPedidos.Itensqtdeaentregar.Value > 0) and (not cxDBSpinEdit1.Enabled)) then begin
       if (frmPedidos.Itensqtdepedido.Value < frmPedidos.Itensqtdeaentregar.Value) then begin
           ShowMessage( 'Quantidade do pedido não pode ser menor que a qtde entregue !!!' );
           Abort;
       end;
   end;
   if (frmPedidos.Itensqtdeaproduzir.Value = 0) then begin
      if MessageDlg('OS não tem qtde a produzir ... Confirma o Fechamento da OS ?', mtinformation, [mbYes,mbNo], 0 ) = mrNo then
         Abort
      else begin
        frmPedidos.Itensstatus.Value := 'X';
        frmPedidos.Itensstatusa.Value := 'X';
      end;
   end;

   if (frmLutha.EscolheEmpresausamov.Value = 'N') then begin
      if frmPedidos.Itensstatus.Value = 'A' then begin
        frmPedidos.Itensstatus.Value := 'M';
        frmPedidos.Itensstatusa.Value := 'A';
        frmPedidos.Itensqtdemovimento.Value := frmPedidos.Itensqtdeaproduzir.Value;
      end;
   end;

   frmPedidos.Itens.Post;

   //Gera Movimento da Peça
   frmPedidos.ApagaMovimento.ParamByName('idordemservico').Value := frmPedidos.itensidordemservico.Value;
   frmPedidos.ApagaMovimento.ExecSQL;

   frmPedidos.Movimento.Open;
   frmPedidos.PecasTempos.First;
   while not frmPedidos.PecasTempos.Eof do begin
      with frmpedidos do begin
         Movimento.Append;
         if (frmLutha.EscolheEmpresausamov.Value = 'N') then begin
            Movimentodata.Value := Date;
            Movimentoqtde.Value := Itensqtdeaproduzir.Value;
            Movimentohorainicial.Value := StrToTime('01:00:00');
            Movimentohorafinal.Value := StrToTime('01:10:00');
            Movimentotemporealizado.Value := StrToTime('00:10:00') * Itensqtdeaproduzir.Value;
            Movimentotempoprevisto.Value := StrToTime(PecasTempostempo.Value) * Itensqtdeaproduzir.Value;
            Movimentodiferenca.Value := Movimentotemporealizado.Value - Movimentotempoprevisto.Value;
            Movimentotempomaquina.Value := StrToTime(PecasTempostempo.Value);
            end
         else begin
            Movimentohorainicial.Value := StrToTime('00:00:00');
            Movimentohorafinal.Value := StrToTime('00:00:00');
            Movimentotemporealizado.Value := StrToTime('00:00:00');
            Movimentodiferenca.Value := StrToTime('00:00:00');
            if PecasTempostempo.AsString > '23:59:59' then begin
               Movimentotempomaquina.Value := StrToTime('23:59:59');
               Movimentotempoprevisto.Value := StrToTime('23:59:59') * Itensqtdeaproduzir.Value;
               end
            else begin
               Movimentotempomaquina.Value := StrToTime(PecasTempostempo.Value);
               Movimentotempoprevisto.Value := StrToTime(PecasTempostempo.Value) * Itensqtdeaproduzir.Value;
            end;
         end;
         Movimentoidordemservico.Value := Itensidordemservico.Value;
         Movimentoetapa.Value := 1;
         Movimentoidmaquinas.Value := PecasTemposidmaquinas.Value;
         Movimentoidfuncionarios.Value := 0;
         Movimentoqtde.Value := Itensqtdeaproduzir.Value;
         Movimentoidusuarios.Value := CodigoUsuarioSistema;
         Movimento.Post;
      end;

      frmPedidos.PecasTempos.Next;
   end;
   frmPedidos.PecasTempos.First;
   frmPedidos.Movimento.Close;

   frmPedidos.Itens.Refresh;

   Close;
end;

procedure TfrmTelaPedidos.cxButton2Click(Sender: TObject);
begin
   frmPedidos.Itens.Cancel;
   Close;
end;

procedure TfrmTelaPedidos.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  if OpenPictureDialog1.Execute then begin
     if frmPedidos.Itens.State in [dsEdit,dsInsert] then Begin
        frmPedidos.Itens.FieldByName( 'PDFCQMP').AsString := OpenPictureDialog1.FileName;
     end
  end;
end;

procedure TfrmTelaPedidos.cxDBButtonEdit2PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  if OpenPictureDialog2.Execute then begin
     if frmPedidos.Itens.State in [dsEdit,dsInsert] then Begin
        frmPedidos.Itens.FieldByName( 'PDFCQTT').AsString := OpenPictureDialog2.FileName;
     end
  end;
end;

procedure TfrmTelaPedidos.cxDBCurrencyEdit4Exit(Sender: TObject);
begin
   if frmPedidos.Itens.State in [dsEdit,dsInsert] then
      frmPedidos.Itensvalortotal.Value := frmPedidos.Itensqtdepedido.Value * frmPedidos.Itensvalorunitario.Value;
end;

procedure TfrmTelaPedidos.cxDBLookupComboBox1Exit(Sender: TObject);
begin
  if frmPedidos.Itens.State in [dsInsert] then begin
     frmPedidos.Itensqtdeestoque.Value := frmPedidos.Pecasestoqueminimo.Value;
     frmPedidos.Itensestoqueatual.Value := frmPedidos.Pecasestoqueatual.Value;
     frmPedidos.Itensqtdeaentregar.Value := 0;
     frmPedidos.Itensidunidades.Value := frmPedidos.Pecasidunidades.Value;
     frmPedidos.Itensvalorunitario.Value := frmPedidos.Pecasvalortotal.Value;

     frmPedidos.Itenspdfcqmp.Value := frmLutha.EscolheEmpresaPastaCQMP.AsString + '\' + frmPedidos.Itensidpecas.AsString + '.pdf';
     frmPedidos.Itenspdfcqtt.Value := frmLutha.EscolheEmpresaPastaCQTT.AsString + '\' + frmPedidos.Itensidpecas.AsString + '.pdf';

     cxDBSpinEdit1.Properties.MaxValue := frmPedidos.Pecasestoqueatual.Value;
    cxDBSpinEdit2.Properties.MinValue := frmPedidos.Pecasestoqueminimo.Value;

  end;
end;

procedure TfrmTelaPedidos.cxDBSpinEdit1Exit(Sender: TObject);
begin
  if frmPedidos.Itens.State in [dsEdit,dsInsert] then begin
     with frmPedidos do begin
         Itenssaldo.Value := ItensEstoqueAtual.Value - ItensQtdeaEntregar.Value;
         Itensqtdeproducao.Value := Itensqtdepedido.Value - ItensQtdeaEntregar.Value;
         cxDBSpinEdit2.Properties.MinValue := frmPedidos.Pecasestoqueminimo.Value - Itenssaldo.Value;
     end;
  end;

end;

procedure TfrmTelaPedidos.cxDBSpinEdit1KeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
            if not ((ActiveControl is TCustomListBox)) then begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
             end;
          end;
  end;

end;

procedure TfrmTelaPedidos.cxDBSpinEdit2Exit(Sender: TObject);
begin
  if frmPedidos.Itens.State in [dsEdit,dsInsert] then begin
     with frmPedidos do
          Itensqtdeaproduzir.Value := Itensqtdeproducao.Value + Itensqtdeestoque.Value;
  end;
end;

procedure TfrmTelaPedidos.cxDBTextEdit2Exit(Sender: TObject);
begin
   if frmPedidos.Itensqtdepedido.Value <= frmPedidos.Itensestoqueatual.Value then
      cxDBSpinEdit1.Properties.MaxValue := frmPedidos.Itensqtdepedido.Value
   else
      cxDBSpinEdit1.Properties.MaxValue := frmPedidos.Itensestoqueatual.Value;
   cxDBSpinEdit1Exit(Sender);
end;

procedure TfrmTelaPedidos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmLutha.AlphaBlend := False;
  frmLutha.AlphaBlendValue := 255;
  if frmPedidos.Itens.State in [dsEdit,dsInsert] then frmPedidos.Itens.Cancel;
  Action := caFree;
end;

procedure TfrmTelaPedidos.FormCreate(Sender: TObject);
begin
   frmPedidos.Pecas.Refresh;

   OpenPictureDialog1.InitialDir := frmLutha.EscolheEmpresaPastaCQMP.AsString + '\';
   OpenPictureDialog2.InitialDir := frmLutha.EscolheEmpresaPastaCQTT.AsString + '\';

end;

procedure TfrmTelaPedidos.FormKeyPress(Sender: TObject; var Key: Char);
begin
case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;

end;

procedure TfrmTelaPedidos.FormShow(Sender: TObject);
begin
   cxButton1.Enabled := (frmPedidos.ItensStatus.Value = 'A') and (frmPedidos.Itensqtdemovimento.Value = 0);

   cxDBLookupComboBox1.Enabled := (frmPedidos.Itens.State = dsInsert);
   cxDBLookupComboBox9.Enabled := (frmPedidos.Itens.State = dsInsert);

   cxDBSpinEdit1.Properties.MaxValue := frmPedidos.Pecasestoqueatual.Value;
   cxDBSpinEdit2.Properties.MinValue := frmPedidos.Pecasestoqueminimo.Value;

   cxDBSpinEdit1.Enabled := (frmPedidos.Itensqtdeaentregar.Value = 0);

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

procedure TfrmTelaPedidos.VerCQMPClick(Sender: TObject);
begin
  OpenPDF(frmPedidos.Itens.FieldByName( 'PDFCQMP').AsString, SW_SHOWMAXIMIZED);
end;

procedure TfrmTelaPedidos.VerCQTTClick(Sender: TObject);
begin
  OpenPDF(frmPedidos.Itens.FieldByName( 'PDFCQTT').AsString, SW_SHOWMAXIMIZED);
end;

end.
