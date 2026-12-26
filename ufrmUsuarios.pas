unit ufrmUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, ufrmPadraoMan, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
  Vcl.ComCtrls, Vcl.DBCtrls, Vcl.ExtCtrls, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.DBActns,
  System.Actions, Vcl.ActnList, cxControls, cxContainer, cxEdit, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxSpinEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, frxClass, frxDBSet, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, dxSkinsCore, dxSkinLiquidSky, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinSevenClassic, dxSkinscxPCPainter, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, frxExportText, frxExportRTF,
  frxExportCSV, frxExportPDF, cxCheckBox, Vcl.Buttons, FireDAC.UI.Intf,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util, FireDAC.Comp.Script,Vcl.Themes, Vcl.Styles, dxSkinDevExpressDarkStyle,
  dxSkinFoggy, dxSkinSilver, Vcl.ExtDlgs, cxImage, cxButtonEdit;

type
  TfrmUsuarios = class(TfrmPadraoMan)
    Label1: TLabel;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label4: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    cxGrid1DBTableView1CODIGOUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1FULLNAME: TcxGridDBColumn;
    cxDBTextEdit5: TcxDBTextEdit;
    GridAcessos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    DSAcessos: TDataSource;
    Acessos: TFDQuery;
    cxGridDBTableView1ACESSAR: TcxGridDBColumn;
    cxGridDBTableView1INCLUIR: TcxGridDBColumn;
    cxGridDBTableView1ALTERAR: TcxGridDBColumn;
    cxGridDBTableView1EXCLUIR: TcxGridDBColumn;
    DSOpcao: TDataSource;
    Opcao: TFDQuery;
    cxGridDBTableView1DESCRICAO: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    DSUsuarios2: TDataSource;
    Usuarios2: TFDQuery;
    Transacao: TFDTransaction;
    IB_Script1: TFDScript;
    cxButton12: TcxButton;
    Panel2: TPanel;
    Label5: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cxDBCheckBox1: TcxDBCheckBox;
    Usuarios2idusuarios: TFDAutoIncField;
    Usuarios2nome: TStringField;
    Usuarios2apelido: TStringField;
    Usuarios2senha: TStringField;
    Usuarios2tema: TStringField;
    Acessosidusuarios: TIntegerField;
    Acessosidopcoesdeacesso: TIntegerField;
    Acessosincluir: TStringField;
    Acessosalterar: TStringField;
    Acessosexcluir: TStringField;
    Acessosacessar: TStringField;
    AcessosDESCRICAO: TStringField;
    TPadraoidusuarios: TFDAutoIncField;
    TPadraonome: TStringField;
    TPadraoapelido: TStringField;
    TPadraosenha: TStringField;
    TPadraotema: TStringField;
    Opcaoidopcoesdeacesso: TFDAutoIncField;
    Opcaodescricao: TStringField;
    TPadraoadmin: TStringField;
    Usuarios2admin: TStringField;
    cxGrid1DBTableView1Admin: TcxGridDBColumn;
    Label24: TLabel;
    cxDBButtonEdit1: TcxDBButtonEdit;
    Label23: TLabel;
    cxImage1: TcxImage;
    Button1: TButton;
    OpenPictureDialog1: TOpenPictureDialog;
    Usuarios2foto: TStringField;
    TPadraofoto: TStringField;
    procedure DSPadraoStateChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DSPadraoDataChange(Sender: TObject; Field: TField);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cxButton12Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure cxImage1DblClick(Sender: TObject);
    procedure cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
  private
    { Private declarations }
     procedure LoadStyles;
  public
    { Public declarations }
  end;

var
  frmUsuarios: TfrmUsuarios;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmUsuarios.BitBtn1Click(Sender: TObject);
begin
  inherited;
  if MessageDlg('Deseja confirmar a copia dos acessos para este usuário', mtinformation, [mbNo,mbYes], 0) = mrYes then begin
     Transacao.StartTransaction;
     IB_Script1.SQLScripts[0].SQL.Clear;
     IB_Script1.SQLScripts[0].SQL.Add( 'delete from acessos where idusuarios = ' + Usuarios2.FieldByName('idusuarios').AsString + ';' );
     IB_Script1.SQLScripts[0].SQL.Add( 'INSERT INTO acessos SELECT ' + Usuarios2.FieldByName('idusuarios').AsString + ',O.idopcoesdeacesso, O.ACESSAR, O.INCLUIR, O.ALTERAR, O.EXCLUIR' );
     IB_Script1.SQLScripts[0].SQL.Add( 'FROM acessos O WHERE O.idusuarios = ' + TPadrao.FieldByName('idusuarios').AsString + ';' );
     IB_Script1.ValidateAll;
     IB_Script1.ExecuteAll;
     Transacao.Commit;

     ShowMessage( 'Acessos Transferidos com Sucesso' );

  end;
end;

procedure TfrmUsuarios.BitBtn2Click(Sender: TObject);
begin
  inherited;
  Panel2.Visible := False;
end;

procedure TfrmUsuarios.Button1Click(Sender: TObject);
begin
  inherited;
  if TPadrao.State = dsEdit then Begin
     TPadrao.FieldByName( 'FOTO').AsString := '';
     cxImage1.Picture.Assign(nil);
  end

end;

procedure TfrmUsuarios.cxButton12Click(Sender: TObject);
begin
  inherited;
  Panel2.Visible := True;
  DBLookupComboBox1.SetFocus;
end;

procedure TfrmUsuarios.cxDBButtonEdit1PropertiesButtonClick(Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State in [dsEdit,dsInsert] then Begin
        TPadrao.FieldByName( 'FOTO').AsString := OpenPictureDialog1.FileName;
     end
  end;
end;

procedure TfrmUsuarios.cxImage1DblClick(Sender: TObject);
begin
  inherited;
  if OpenPictureDialog1.Execute then begin
     cxImage1.Picture.LoadFromFile( OpenPictureDialog1.FileName );
     if TPadrao.State in [dsEdit,dsInsert] then Begin
        TPadrao.FieldByName( 'FOTO').AsString := OpenPictureDialog1.FileName;
     end
  end;

end;

procedure TfrmUsuarios.DSPadraoDataChange(Sender: TObject; Field: TField);
begin
  inherited;
  if Acessos.Active then begin
     Acessos.ParamByName('CODIGOUSUARIO').Value := TPadrao.FieldByName('idusuarios').Value;
     Acessos.Refresh;
  end;
  if Usuarios2.Active then begin
     Usuarios2.ParamByName('CODIGOUSUARIO').Value := TPadrao.FieldByName('idusuarios').Value;
     Usuarios2.Refresh;
     DBLookupComboBox1.KeyValue := Usuarios2.FieldByName('idusuarios').Value;
  end;
  cxImage1.Picture.Assign(nil);
  if TPadrao.FieldByName( 'FOTO').AsString <> '' then begin
     try
        cxImage1.Picture.LoadFromFile( TPadrao.FieldByName( 'FOTO').AsString );
     except
        cxImage1.Picture.Assign(nil);
        Abort;
     end;
  end

end;

procedure TfrmUsuarios.DSPadraoStateChange(Sender: TObject);
begin
  inherited;
  cxDBTextEdit5.Visible := (DSPadrao.State <> dsInsert);
  Label1.Visible := (DSPadrao.State <> dsInsert);
  GridAcessos.Enabled := not (DSPadrao.State in [dsInsert,dsEdit]);
end;

procedure TfrmUsuarios.FormActivate(Sender: TObject);
begin
  inherited;
  if Usuarios2.Active then begin
     Usuarios2.ParamByName('CODIGOUSUARIO').Value := TPadrao.FieldByName('idusuarios').Value;
     Usuarios2.Refresh;
     DBLookupComboBox1.KeyValue := Usuarios2.FieldByName('idusuarios').Value;
  end;
  GridAcessos.Height := Screen.Height - 370;
end;

procedure TfrmUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmLutha.ImagemUsuario.Picture.LoadFromFile( TPadrao.FieldByName('FOTO').AsString );
  inherited;
  frmLutha.AtualizaAcessos(Sender);
  frmLutha.Usuarios.Refresh;
  frmLutha.Usuario.Caption := UsuarioSistema;
end;

procedure TfrmUsuarios.FormCreate(Sender: TObject);
begin
  cTabelaPrincipal := 'Usuários';
  inherited;
  Opcao.Open();

  frmLutha.AcessosTag.ParamByName('CODIGOUSUARIO').Value := frmLutha.Usuarios.FieldByName('idusuarios').Value;
  frmLutha.AcessosTag.ParamByName('CODIGOTAG').Value := 21;
  frmLutha.AcessosTag.Open;
  Acessos.UpdateOptions.EnableUpdate := ((frmLutha.AcessosTag.FieldByName( 'ACESSAR' ).AsString = 'S') or (frmLutha.AcessosTag.FieldByName( 'ALTERAR' ).AsString = 'S'));
  frmLutha.AcessosTag.Close;

  Acessos.ParamByName('CODIGOUSUARIO').Value := TPadrao.FieldByName('idusuarios').Value;
  Acessos.Open();

  TPadrao.Locate('NOME',UsuarioSistema,[loPartialKey]);

  Usuarios2.ParamByName('CODIGOUSUARIO').Value := TPadrao.FieldByName('idusuarios').Value;
  Usuarios2.Open();
  Usuarios2.First;

  Log.Open;

end;

procedure TfrmUsuarios.FormShow(Sender: TObject);
begin
  inherited;
  LoadStyles;
end;

procedure TfrmUsuarios.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  Acessos.DisableControls;
  Acessos.First;
  while not Acessos.Eof do begin
     Acessos.Edit;
     if SpeedButton1.Down then
        Acessos.FieldByName('ACESSAR').Value := 'N'
     else
        Acessos.FieldByName('ACESSAR').Value := 'S';
     Acessos.Post;
     Acessos.Next;
  end;
  Acessos.First;
  Acessos.EnableControls;
end;

procedure TfrmUsuarios.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  Acessos.DisableControls;
  Acessos.First;
  while not Acessos.Eof do begin
     Acessos.Edit;
     if SpeedButton2.Down then
        Acessos.FieldByName('INCLUIR').Value := 'N'
     else
        Acessos.FieldByName('INCLUIR').Value := 'S';
     Acessos.Post;
     Acessos.Next;
  end;
  Acessos.First;
  Acessos.EnableControls;
end;

procedure TfrmUsuarios.SpeedButton3Click(Sender: TObject);
begin
  inherited;
  Acessos.DisableControls;
  Acessos.First;
  while not Acessos.Eof do begin
     Acessos.Edit;
     if SpeedButton3.Down then
        Acessos.FieldByName('ALTERAR').Value := 'N'
     else
        Acessos.FieldByName('ALTERAR').Value := 'S';
     Acessos.Post;
     Acessos.Next;
  end;
  Acessos.First;
  Acessos.EnableControls;
end;

procedure TfrmUsuarios.SpeedButton4Click(Sender: TObject);
begin
  inherited;
  Acessos.DisableControls;
  Acessos.First;
  while not Acessos.Eof do begin
     Acessos.Edit;
     if SpeedButton4.Down then
        Acessos.FieldByName('EXCLUIR').Value := 'N'
     else
        Acessos.FieldByName('EXCLUIR').Value := 'S';
     Acessos.Post;
     Acessos.Next;
  end;
  Acessos.First;
  Acessos.EnableControls;
end;

procedure TfrmUsuarios.LoadStyles;
var sStyles: String;
begin
{
   cbxStyle.Properties.Items.BeginUpdate;
   try
     cbxStyle.Properties.Items.Clear;
     for sStyles in TStyleManager.StyleNames do
         cbxStyle.Properties.Items.Add(sStyles);
     cbxStyle.Properties.Sorted := True;
     cbxStyle.ItemIndex := cbxStyle.Properties.Items.IndexOf(TStyleManager.ActiveStyle.Name);
   finally
     cbxStyle.Properties.Items.EndUpdate;
   end;  }
end;

end.
