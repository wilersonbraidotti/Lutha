unit ufrmImportacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, Vcl.ComCtrls,
  cxGroupBox, cxCheckGroup, Vcl.StdCtrls, Vcl.Buttons, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, cxButtons, FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.Phys.FB, FireDAC.Phys.FBDef;

type
  TfrmImportacao = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    Processar: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    BitBtn1: TBitBtn;
    cxCheckGroup1: TcxCheckGroup;
    ProgressBar1: TProgressBar;
    Apaga: TFDQuery;
    TPadrao: TFDQuery;
    DSPadrao: TDataSource;
    FecharJanela: TcxButton;
    LuthaFDB: TFDConnection;
    DSPadraoFDB: TDataSource;
    TPadraoFDB: TFDQuery;
    DSCidades: TDataSource;
    Cidades: TFDQuery;
    DSPecas: TDataSource;
    Pecas: TFDQuery;
    DSPecasTempo: TDataSource;
    PecasTempo: TFDQuery;
    PecasCODIGOPECA: TStringField;
    PecasCODCLI: TStringField;
    PecasDESCRICAO: TStringField;
    PecasUNIDADE: TStringField;
    PecasTIPOMATERIAL: TMemoField;
    PecasCODIGOMATERIAL: TStringField;
    PecasDIAMETRO: TStringField;
    PecasCOMPRIMENTO: TCurrencyField;
    PecasTRATAMENTO: TStringField;
    PecasDATATRATAMENTO: TDateField;
    PecasIMPOSTO: TSmallintField;
    PecasLUCRO: TSmallintField;
    PecasCODFOR: TStringField;
    PecasVALORTOTAL: TBCDField;
    PecasSALDO: TCurrencyField;
    PecasGRUPO: TStringField;
    PecasSUBGRUPO: TStringField;
    PecasNOMEGRUPO: TStringField;
    PecasNOMESUBGRUPO: TStringField;
    PecasDATACADASTRO: TDateField;
    PecasDULTVENDA: TDateField;
    PecasFOTOPECA: TStringField;
    PecasNOMEMATERIAL: TStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure FecharJanelaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmImportacao: TfrmImportacao;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmImportacao.BitBtn1Click(Sender: TObject);
var i: integer;
begin

  Cidades.Open;

  if cxCheckGroup1.States[0] = cbsChecked then begin //Clientes

     Label1.Caption := 'Processando: Clientes';
     Label1.Repaint;

     Apaga.SQL.Text := 'DELETE FROM clientes';
     Apaga.ExecSQL;
     Apaga.SQL.Text := 'ALTER TABLE clientes AUTO_INCREMENT = 0';
     Apaga.ExecSQL;

     TPadrao.SQL.Text := 'SELECT * from clientes';
     TPadrao.UpdateOptions.AutoIncFields := 'idclientes';
     TPadrao.Open;

     TPadraoFDB.SQL.Text := 'SELECT * from clientes';
     TPadraoFDB.Open;

     ProgressBar1.Max := TPadraoFDB.RecordCount;

     i := 0;
     while not TPadraoFDB.Eof do begin

       Inc(i);

       TPadrao.Append;
       TPadrao.FieldByName('ativo').Value := TPadraoFDB.FieldByName('ATIVO').Value;
       TPadrao.FieldByName('tipopessoa').Value := 'J';
       TPadrao.FieldByName('fantasia').Value := TPadraoFDB.FieldByName('FANTASIA').Value;
       TPadrao.FieldByName('razaosocial').Value := TPadraoFDB.FieldByName('NOME').Value;
       TPadrao.FieldByName('datacadastro').Value := TPadraoFDB.FieldByName('DATACADASTRO').Value;
       TPadrao.FieldByName('endereco').Value := TPadraoFDB.FieldByName('LOGRADOURO').AsString + ' ' + TPadraoFDB.FieldByName('ENDERECO').AsString;
       TPadrao.FieldByName('complemento').Value := TPadraoFDB.FieldByName('COMPLEMENTO').AsString;
       TPadrao.FieldByName('cep').Value := TPadraoFDB.FieldByName('CEP').AsString;

       Cidades.ParamByName('CIDADE').Value := TPadraoFDB.FieldByName('CIDADE').AsString;
       Cidades.Refresh;
       if Cidades.RecordCount > 0 then
          TPadrao.FieldByName('idcidades').Value := Cidades.FieldByName('idcidades').Value
       else
          TPadrao.FieldByName('idcidades').Value := 3701;

       TPadrao.FieldByName('bairro').Value := TPadraoFDB.FieldByName('BAIRRO').AsString;
       if (TPadraoFDB.FieldByName('ESTADO').AsString = '') then
           TPadrao.FieldByName('idestados').Value := 'SP'
       else
           TPadrao.FieldByName('idestados').Value := TPadraoFDB.FieldByName('ESTADO').AsString;
       TPadrao.FieldByName('cnpj').Value := TPadraoFDB.FieldByName('CNPJ').AsString;
       TPadrao.FieldByName('ie').Value := TPadraoFDB.FieldByName('IE').AsString;
       TPadrao.FieldByName('cpf').Value := '';
       TPadrao.FieldByName('rg').Value := '';
       TPadrao.FieldByName('email').Value := TPadraoFDB.FieldByName('EMAIL').AsString;
       TPadrao.FieldByName('telefone1').Value := TPadraoFDB.FieldByName('TELEFONE').AsString;
       TPadrao.FieldByName('telefone2').Value := '';
       TPadrao.FieldByName('celular').Value := TPadraoFDB.FieldByName('CELULAR').AsString;
       TPadrao.FieldByName('fax').Value := TPadraoFDB.FieldByName('FAX').AsString;
       TPadrao.FieldByName('obs').Value := TPadraoFDB.FieldByName('OBS').AsString;
       TPadrao.FieldByName('idusuarios').Value := 1;
       TPadrao.Post;

       ProgressBar1.Position := i;
       Processar.Caption := 'Processando Registro: ' + IntToStr(i) + ' de ' + IntToStr(ProgressBar1.Max);
       Processar.Repaint;

       TPadraoFDB.Next;

       Application.ProcessMessages;
     end;
     cxCheckGroup1.States[0] := cbsUnChecked;
  end;

  if cxCheckGroup1.States[1] = cbsChecked then begin //Fornecedores

     Label1.Caption := 'Processando: Fornecedores';
     Label1.Repaint;

     Apaga.SQL.Text := 'DELETE FROM fornecedores';
     Apaga.ExecSQL;
     Apaga.SQL.Text := 'ALTER TABLE fornecedores AUTO_INCREMENT = 0';
     Apaga.ExecSQL;

     TPadrao.SQL.Text := 'SELECT * from fornecedores';
     TPadrao.UpdateOptions.AutoIncFields := 'idfornecedores';
     TPadrao.Open;

     TPadraoFDB.SQL.Text := 'SELECT * from fornecedores';
     TPadraoFDB.Open;

     ProgressBar1.Max := TPadraoFDB.RecordCount;

     i := 0;
     while not TPadraoFDB.Eof do begin

       Inc(i);

       TPadrao.Append;
       TPadrao.FieldByName('ativo').Value := TPadraoFDB.FieldByName('ATIVO').Value;
       TPadrao.FieldByName('fantasia').Value := TPadraoFDB.FieldByName('FANTASIA').Value;
       TPadrao.FieldByName('razaosocial').Value := TPadraoFDB.FieldByName('NOME').Value;
       TPadrao.FieldByName('datacadastro').Value := TPadraoFDB.FieldByName('DATACADASTRO').Value;
       TPadrao.FieldByName('idramoatividade').Value := 1;
       TPadrao.FieldByName('endereco').Value := TPadraoFDB.FieldByName('LOGRADOURO').AsString + ' ' + TPadraoFDB.FieldByName('ENDERECO').AsString;
       TPadrao.FieldByName('complemento').Value := TPadraoFDB.FieldByName('COMPLEMENTO').AsString;
       TPadrao.FieldByName('cep').Value := TPadraoFDB.FieldByName('CEP').AsString;

       Cidades.ParamByName('CIDADE').Value := TPadraoFDB.FieldByName('CIDADE').AsString;
       Cidades.Refresh;
       if Cidades.RecordCount > 0 then
          TPadrao.FieldByName('idcidades').Value := Cidades.FieldByName('idcidades').Value
       else
          TPadrao.FieldByName('idcidades').Value := 3701;

       TPadrao.FieldByName('bairro').Value := TPadraoFDB.FieldByName('BAIRRO').AsString;
       if (TPadraoFDB.FieldByName('ESTADO').AsString = '') then
           TPadrao.FieldByName('idestados').Value := 'SP'
       else
           TPadrao.FieldByName('idestados').Value := TPadraoFDB.FieldByName('ESTADO').AsString;
       TPadrao.FieldByName('cnpj').Value := TPadraoFDB.FieldByName('CNPJ').AsString;
       TPadrao.FieldByName('ie').Value := TPadraoFDB.FieldByName('IE').AsString;
       TPadrao.FieldByName('email').Value := TPadraoFDB.FieldByName('EMAIL').AsString;
       TPadrao.FieldByName('telefone1').Value := TPadraoFDB.FieldByName('TELEFONE').AsString;
       TPadrao.FieldByName('telefone2').Value := '';
       TPadrao.FieldByName('celular').Value := TPadraoFDB.FieldByName('CELULAR').AsString;
       TPadrao.FieldByName('fax').Value := TPadraoFDB.FieldByName('FAX').AsString;
       TPadrao.FieldByName('obs').Value := TPadraoFDB.FieldByName('OBS').AsString;
       TPadrao.FieldByName('idusuarios').Value := 1;
       TPadrao.Post;

       ProgressBar1.Position := i;
       Processar.Caption := 'Processando Registro: ' + IntToStr(i) + ' de ' + IntToStr(ProgressBar1.Max);
       Processar.Repaint;

       TPadraoFDB.Next;

       Application.ProcessMessages;
     end;
     cxCheckGroup1.States[1] := cbsUnChecked;
  end;

  if cxCheckGroup1.States[2] = cbsChecked then begin //Pecas

     Label1.Caption := 'Processando: Pecas';
     Label1.Repaint;

{     Apaga.SQL.Text := 'DELETE FROM pecas';
     Apaga.ExecSQL;

     TPadrao.SQL.Text := 'SELECT * from pecas';
     TPadrao.Open;

//     TPadraoFDB.SQL.Text := 'SELECT distinct codigopeca from pecas where ((codcli = ' + '''' + '000108' + '''' + ') or (codcli=' + '''' + '00036' + '''' + '))';
     TPadraoFDB.SQL.Text := 'SELECT codigopeca from pecas where ((codcli=' + '''' + '00108' + '''' + '))';
     TPadraoFDB.Open;

     Pecas.Open;
     PecasTempo.Open;

     ProgressBar1.Max := TPadraoFDB.RecordCount;

     i := 0;
     while not TPadraoFDB.Eof do begin

       Inc(i);

       Pecas.ParamByName('codigopeca').Value := TPadraoFDB.FieldByName('codigopeca').Value;
       Pecas.Refresh;

       try
          TPadrao.Append;
          TPadrao.FieldByName('idpecas').Value := Pecas.FieldByName('codigopeca').value;
          TPadrao.FieldByName('descricao').Value := Pecas.FieldByName('descricao').value;
          TPadrao.FieldByName('idunidades').Value := Pecas.FieldByName('unidade').value;
          TPadrao.FieldByName('descricaodet').Value := Pecas.FieldByName('tipomaterial').value;
          TPadrao.FieldByName('idmateriais').Value := Pecas.FieldByName('codigomaterial').value;

          if Pecas.FieldByName('diametro').AsString = '' then
             TPadrao.FieldByName('idpolegada').Value := '1'
          else
             TPadrao.FieldByName('idpolegada').Value := Pecas.FieldByName('diametro').value;

          TPadrao.FieldByName('comprimento').AsFloat := Pecas.FieldByName('comprimento').AsFloat;
          TPadrao.FieldByName('tratamento').Value := Pecas.FieldByName('tratamento').value;
          TPadrao.FieldByName('imposto').Value := Pecas.FieldByName('imposto').value;
          TPadrao.FieldByName('lucro').Value := Pecas.FieldByName('lucro').value;
          TPadrao.FieldByName('valortotal').Value := Pecas.FieldByName('valortotal').value;
          TPadrao.FieldByName('estoqueinicial').Value := 0;
          TPadrao.FieldByName('estoqueminimo').Value := 0;
          TPadrao.FieldByName('qtdeproduzida').Value := 0;
          TPadrao.FieldByName('qtdeaproduzir').Value := 0;
          TPadrao.FieldByName('qtdeentregue').Value :=  0;
          TPadrao.FieldByName('estoqueatual').Value :=  0;
          TPadrao.FieldByName('datacadastro').Value := Date;
          TPadrao.FieldByName('pdfpeca').Value := Pecas.FieldByName('fotopeca').value;
          TPadrao.FieldByName('idusuarios').Value := 1;
          TPadrao.Post;

          if (Pecas.FieldByName('tratamento').asString = 'S') then begin
             PecasTempo.Append;
             PecasTempo.FieldByName('idpecas').Value := Pecas.FieldByName('codigopeca').value;
             PecasTempo.FieldByName('idmaquinas').Value := 11;
             PecasTempo.FieldByName('tempo').Value := '00:10:00';
             PecasTempo.FieldByName('idusuarios').Value := 1;
             PecasTempo.Post;
          end;

       except
          TPadrao.Cancel;
       end;

       ProgressBar1.Position := i;
       Processar.Caption := 'Processando Registro: ' + IntToStr(i) + ' de ' + IntToStr(ProgressBar1.Max);
       Processar.Repaint;

       TPadraoFDB.Next;

       Application.ProcessMessages;

     end;

     Pecas.Close;
     PecasTempo.Close;
}
     Label1.Caption := 'Processando: Pecas Tempos';
     Label1.Repaint;

     TPadrao.SQL.Text := 'SELECT * from pecastempos';
     TPadrao.Open;

//     TPadraoFDB.SQL.Text := 'select distinct codigopeca,codmaq,tempo from pecastempo where ((codcli=' + '''' + '000108' + '''' + ') or (codcli=' + '''' + '00036' + '''' + '))';
     TPadraoFDB.SQL.Text := 'select distinct codigopeca,codmaq,tempo from pecastempo where ((codcli=' + '''' + '00108' + '''' + '))';
     TPadraoFDB.Open;

     ProgressBar1.Max := TPadraoFDB.RecordCount;

     i := 0;
     while not TPadraoFDB.Eof do begin

       Inc(i);

       try
          TPadrao.Append;
          TPadrao.FieldByName('idpecas').Value := TPadraoFDB.FieldByName('codigopeca').value;
          TPadrao.FieldByName('idmaquinas').Value := TPadraoFDB.FieldByName('codmaq').value;
          TPadrao.FieldByName('tempo').Value := TPadraoFDB.FieldByName('tempo').value;
          TPadrao.FieldByName('idusuarios').Value := 1;
          TPadrao.Post;
       except
          TPadrao.Cancel;
       end;

       ProgressBar1.Position := i;
       Processar.Caption := 'Processando Registro: ' + IntToStr(i) + ' de ' + IntToStr(ProgressBar1.Max);
       Processar.Repaint;

       TPadraoFDB.Next;

       Application.ProcessMessages;
    end;
     cxCheckGroup1.States[2] := cbsUnChecked;
  end;

  TPadraoFDB.Close;
  Cidades.Close;

  ProgressBar1.Position := 0;
  Processar.Caption := '';
  Processar.Repaint;

end;

procedure TfrmImportacao.FecharJanelaClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmImportacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   frmLutha.PanelDados.Visible := True;
   Action := caFree;
end;

end.
