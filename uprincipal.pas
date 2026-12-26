unit uprincipal;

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
  FireDAC.Phys.FB, Vcl.Buttons, dxSkinscxPCPainter, dxLayoutContainer, dxLayoutControl, FireDAC.VCLUI.Error;

type
  TfrmLutha = class(TForm)
    ListaImagens: TImageList;
    cxLocalizer1: TcxLocalizer;
    ApplicationEvents1: TApplicationEvents;
    PrinterSetupDialog1: TPrinterSetupDialog;
    PanelLogin: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    cxMaskEdit1: TcxMaskEdit;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    DSUsuarios: TDataSource;
    Usuarios: TFDQuery;
    DSAcessos: TDataSource;
    Acessos: TFDQuery;
    AcessosTag: TFDQuery;
    EscolheEmpresa: TFDQuery;
    DSEmpresa: TDataSource;
    dxFloatDockSite1: TdxFloatDockSite;
    DBLookupComboBox1: TcxLookupComboBox;
    PanelTop: TPanel;
    PanelDados: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    EscolheEmpresaidempresa: TFDAutoIncField;
    EscolheEmpresafantasia: TStringField;
    EscolheEmpresarazaosocial: TStringField;
    EscolheEmpresadatacadastro: TDateField;
    EscolheEmpresaendereco: TStringField;
    EscolheEmpresacomplemento: TStringField;
    EscolheEmpresacep: TStringField;
    EscolheEmpresaidcidades: TIntegerField;
    EscolheEmpresabairro: TStringField;
    EscolheEmpresaidestados: TStringField;
    EscolheEmpresacnpj: TStringField;
    EscolheEmpresaie: TStringField;
    EscolheEmpresaemail: TStringField;
    EscolheEmpresatelefone1: TStringField;
    EscolheEmpresatelefone2: TStringField;
    EscolheEmpresacelular: TStringField;
    EscolheEmpresafax: TStringField;
    EscolheEmpresaobs: TMemoField;
    EscolheEmpresapastaicones: TStringField;
    EscolheEmpresapastadesenho: TStringField;
    EscolheEmpresapastacqmp: TStringField;
    EscolheEmpresapastacqtt: TStringField;
    Acessosidusuarios: TIntegerField;
    Acessosidopcoesdeacesso: TIntegerField;
    Acessosincluir: TStringField;
    Acessosalterar: TStringField;
    Acessosexcluir: TStringField;
    Acessosacessar: TStringField;
    AcessosTagidusuarios: TIntegerField;
    AcessosTagidopcoesdeacesso: TIntegerField;
    AcessosTagincluir: TStringField;
    AcessosTagalterar: TStringField;
    AcessosTagexcluir: TStringField;
    AcessosTagacessar: TStringField;
    Usuariosidusuarios: TFDAutoIncField;
    Usuariosnome: TStringField;
    Usuariosapelido: TStringField;
    Usuariossenha: TStringField;
    FDCon: TFDConnection;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    FDTransaction1: TFDTransaction;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    Usuariostema: TStringField;
    cxStyle1: TcxStyle;
    Label4: TLabel;
    PanelSair: TPanel;
    PanelMenu: TPanel;
    Panel1: TPanel;
    Image3: TImage;
    Label3: TLabel;
    Timer1: TTimer;
    DataeHora: TLabel;
    ScrollBox1: TScrollBox;
    Menu3: TPanel;
    Movimento: TPanel;
    Image6: TImage;
    Movimentos: TLabel;
    ItensMovimento: TPanel;
    Shape3: TShape;
    Compras: TPanel;
    Orcamentos: TPanel;
    PedidosVenda: TPanel;
    CMovimento: TPanel;
    Qualidade: TPanel;
    EntregaCliente: TPanel;
    Ajuste: TPanel;
    Menu2: TPanel;
    Principais: TPanel;
    Image5: TImage;
    Label6: TLabel;
    ItensCadastros: TPanel;
    Shape2: TShape;
    Panel6: TPanel;
    TipoMedidas: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    EstadoCivil: TPanel;
    Maquinas: TPanel;
    Materiais: TPanel;
    Medidas: TPanel;
    FormaEntrega: TPanel;
    Menu1: TPanel;
    Basicos: TPanel;
    Image4: TImage;
    Label5: TLabel;
    ItensPrincipais: TPanel;
    Shape1: TShape;
    Panel15: TPanel;
    Panel16: TPanel;
    Forncedores: TPanel;
    Panel18: TPanel;
    Pecas: TPanel;
    Transportadora: TPanel;
    Panel22: TPanel;
    TelaUsuarios: TPanel;
    Menu4: TPanel;
    Relatorios: TPanel;
    Image7: TImage;
    MRelatorios: TLabel;
    ItensRelatorio: TPanel;
    Shape4: TShape;
    Panel35: TPanel;
    Panel36: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    Panel39: TPanel;
    Panel40: TPanel;
    Panel41: TPanel;
    Panel42: TPanel;
    Image8: TImage;
    FundoTela: TImage;
    NomeJanela: TLabel;
    PanelUsuario: TPanel;
    Usuario: TLabel;
    PanelFoto: TPanel;
    ImagemUsuario: TImage;
    EscolheEmpresalogotipo: TStringField;
    RamoAtividade: TPanel;
    Opcoes: TPanel;
    Unidades: TPanel;
    Encerrar: TPanel;
    Image1: TImage;
    Label7: TLabel;
    Usuariosadmin: TStringField;
    Image9: TImage;
    Usuariosfoto: TStringField;
    Importacao: TPanel;
    Image2: TImage;
    Label8: TLabel;
    BuscaAcessos: TFDQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    Panel2: TPanel;
    EscolheEmpresapastaorcamento: TStringField;
    EscolheEmpresausaqualidade: TStringField;
    EscolheEmpresausamov: TStringField;
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure DBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure DBLookupComboBox3CloseUp(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AtualizaAcessos(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cbxStyleChange(Sender: TObject);
    procedure ComboBox1CloseUp(Sender: TObject);
    procedure Panel7MouseEnter(Sender: TObject);
    procedure Panel7MouseLeave(Sender: TObject);
    procedure PanelSairClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure BasicosClick(Sender: TObject);
    procedure PrincipaisClick(Sender: TObject);
    procedure Panel6Click(Sender: TObject);
    procedure Panel7Click(Sender: TObject);
    procedure Panel8Click(Sender: TObject);
    procedure EstadoCivilClick(Sender: TObject);
    procedure MaquinasClick(Sender: TObject);
    procedure MateriaisClick(Sender: TObject);
    procedure TipoMedidasClick(Sender: TObject);
    procedure MedidasClick(Sender: TObject);
    procedure Panel16Click(Sender: TObject);
    procedure ForncedoresClick(Sender: TObject);
    procedure Panel18Click(Sender: TObject);
    procedure PecasClick(Sender: TObject);
    procedure Panel20Click(Sender: TObject);
    procedure TransportadoraClick(Sender: TObject);
    procedure Panel22Click(Sender: TObject);
    procedure TelaUsuariosClick(Sender: TObject);
    procedure Panel15Click(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure PanelMovimentoClick(Sender: TObject);
    procedure RelatoriosClick(Sender: TObject);
    procedure ComprasClick(Sender: TObject);
    procedure OrcamentosClick(Sender: TObject);
    procedure PedidosVendaClick(Sender: TObject);
    procedure QualidadeClick(Sender: TObject);
    procedure EntregarClick(Sender: TObject);
    procedure AjusteClick(Sender: TObject);
    procedure Panel32Click(Sender: TObject);
    procedure Panel24Click(Sender: TObject);
    procedure MovimentosClick(Sender: TObject);
    procedure MRelatoriosClick(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure Panel14Click(Sender: TObject);
    procedure Panel35Click(Sender: TObject);
    procedure Panel36Click(Sender: TObject);
    procedure Panel37Click(Sender: TObject);
    procedure Panel38Click(Sender: TObject);
    procedure Panel39Click(Sender: TObject);
    procedure Panel40Click(Sender: TObject);
    procedure Panel41Click(Sender: TObject);
    procedure Panel42Click(Sender: TObject);
    procedure Panel34Click(Sender: TObject);
    procedure Image8Click(Sender: TObject);
    procedure UnidadesClick(Sender: TObject);
    procedure RamoAtividadeClick(Sender: TObject);
    procedure OpcoesClick(Sender: TObject);
    procedure FormaEntregaClick(Sender: TObject);
    procedure ImportacaoClick(Sender: TObject);
    procedure CMovimentoClick(Sender: TObject);
    procedure EntregaClienteClick(Sender: TObject);
    procedure ApplicationEvents1Exception(Sender: TObject; E: Exception);
    procedure Label3Click(Sender: TObject);
    procedure Panel2Click(Sender: TObject);
  private
    { Private declarations }
    procedure LoadStyles;
  public
    { Public declarations }
  end;

var
  frmLutha: TfrmLutha;
  UsuarioSistema: String;
  CodigoUsuarioSistema: Integer;
  EncerraMDI: Integer;
  BDados: String;

implementation

{$R *.dfm}

uses ufrmEmpresas, ufrmCidades, ufrmEstados, ufrmOpcoesSistema, ufrmUnidades, ufrmEstadoCivil, ufrmTiposMedidas,
  ufrmMaquinas, ufrmMedidas, ufrmMateriais, ufrmRamoAtividade, ufrmTipoEntrega, ufrmImportacao, ufrmUsuarios,
  ufrmVendedores, ufrmClientes, ufrmFornecedores, ufrmFuncionarios, ufrmTransportadora, ufrmPecas, ufrmCompras,
  ufrmOrcamentos, ufrmPedidos, ufrmMovimento, ufrmQualidade, ufrmEntrega, ufrmAjusteEstoque, ufrmDashBoard,
  ufrmLogSistema, ufrmRelatPecas, ufrmRelatCompras, ufrmRelatOrcamento, ufrmRelatMov, ufrmRelatQuali, ufrmRelatEntrega,
  ufrmRelatVendas, ufrmEtiquetas, ufrmRelatEstoque;

{
procedure TfrmLutha.abelaCBHPM1Click(Sender: TObject);
begin
   if Application.FindComponent('frmClientes') = nil then
     frmClientes := TfrmClientes.Create(Application)
  else frmClientes.Show;
end;


procedure TfrmLutha.Calculadora1Click(Sender: TObject);
begin
   WinExec( 'C:\WINDOWS\SYSTEM32\CALC.EXE', 0 );

end;


procedure TfrmLutha.ConfigurarImpressora1Click(Sender: TObject);
begin
 PrinterSetupDialog1.Execute;
end;
}

procedure TfrmLutha.BasicosClick(Sender: TObject);
begin
   ItensCadastros.Visible := not ItensCadastros.Visible;
   ItensPrincipais.Visible := False;
   ItensMovimento.Visible := False;
   ItensRelatorio.Visible := False;
   //Basicos.Top := 0;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.cbxStyleChange(Sender: TObject);
begin
   //TStyleManager.TrySetStyle(cbxStyle.Items[cbxStyle.ItemIndex]);

end;

procedure TfrmLutha.CMovimentoClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmMovimento') = nil then
       frmMovimento := TfrmMovimento.Create(Application);
   PanelDados.Visible := False;

   frmMovimento.Show;
   NomeJanela.Caption := '[Movimento]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmMovimento do begin
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.ComboBox1CloseUp(Sender: TObject);
begin
   //EscolheEmpresa.Locate('razaosocial', ComboBox1.Text, [loPartialKey]);
   Caption := 'Lutha - Sistema Gerencial         Usuário: ' + UsuarioSistema + '       Empresa: ' + EscolheEmpresa.FieldByName('razaosocial').AsString;
   Usuario.Caption := UsuarioSistema;

end;

procedure TfrmLutha.cxButton1Click(Sender: TObject);
begin
   if (Usuarios.FieldByName('SENHA').AsString = cxMaskEdit1.Text) then begin
       CodigoUsuarioSistema := Usuarios.FieldByName( 'idusuarios' ).AsInteger;
       UsuarioSistema := Usuarios.FieldByName( 'NOME' ).Value;
       Caption := 'Lutha - Sistema Gerencial      Usuário: ' + UsuarioSistema + '       Empresa: ' + EscolheEmpresa.FieldByName('razaosocial').AsString;
       Usuario.Caption := UsuarioSistema;
       PanelLogin.Visible := False;

       AtualizaAcessos(Sender);

       cxMaskEdit1.Clear;

       //TStyleManager.TrySetStyle(Usuarios.FieldByName('TEMA').Value);

       PanelTop.Visible := True;
       PanelMenu.Visible := True;
       ImagemUsuario.Picture.LoadFromFile( Usuarios.FieldByName( 'FOTO').AsString );
       Importacao.Visible := (Usuarios.FieldByName('ADMIN').AsString = 'S');
      end
   else begin
       ShowMessage( 'Senha Incorreta !!! Tente novamente' );
       cxMaskEdit1.SetFocus;
   end;

end;

procedure TfrmLutha.cxButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmLutha.DBLookupComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
           end;
  end;
end;

procedure TfrmLutha.DBLookupComboBox3CloseUp(Sender: TObject);
begin
   Caption := 'Lutha - Sistema Gerencial     Usuário: ' + UsuarioSistema + '       Empresa: ' + EscolheEmpresa.FieldByName('razaosocial').AsString;
   Usuario.Caption := UsuarioSistema;
end;

procedure TfrmLutha.TipoMedidasClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmTiposMedidas') = nil then
       frmTiposMedidas := TfrmTiposMedidas.Create(Application);
   PanelDados.Visible := False;

   frmTiposMedidas.Show;
   NomeJanela.Caption := '[Tipos Medidas]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmTiposMedidas do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.FormActivate(Sender: TObject);
begin
   EncerraMDI := 0;
   if PanelLogin.Visible then begin
      ScrollBox1.VertScrollBar.Range := 0;
      //ScrollBox1.AutoScroll := True;
      Timer1Timer(Sender);
      frmLutha.SetFocus;
      DBLookupComboBox1.SetFocus;
   end;
end;

procedure TfrmLutha.FormaEntregaClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

  if Application.FindComponent('frmTipoEntrega') = nil then
       frmTipoEntrega := TfrmTipoEntrega.Create(Application);
   PanelDados.Visible := False;

   frmTipoEntrega.Show;
   NomeJanela.Caption := '[Tipo de Entrega]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmTipoEntrega do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;

end;

procedure TfrmLutha.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if MessageDlg( 'Deseja Encerrar o Sistema ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then
      Action := caFree
   else Action := caNone;
end;

procedure TfrmLutha.FormCreate(Sender: TObject);
var cParam: String;
    i: integer;
begin

   FDCon.Connected := True;

   EscolheEmpresa.Open;


   for i := 0 to ParamCount do
   begin
     cParam := LowerCase(ParamStr(i));

     if cParam = '1' then begin
        EscolheEmpresa.Locate('codigoempresa',1,[loPartialKey]);
        //ComboBox1.Items.Clear;
        //ComboBox1.Items.Add(EscolheEmpresa.FieldByName('nome').AsString) ;
     end;
   end;

   Usuarios.Open;

   Acessos.Open();

end;

procedure TfrmLutha.FormShow(Sender: TObject);
var
   rgn: HRGN;
   dc : HDC;
begin

{  rgn := CreateRoundRectRgn(0, 0, Image2.Width, Image2.Height, 20, 20);
  dc := GetDC(PanelFoto.Handle);
  SetWindowRgn(PanelFoto.Handle, rgn, true);
  ReleaseDC(PanelFoto.Handle, dc);
  DeleteObject(rgn); }

  //Centralizar o login
  //panel2.top := (self.Height div 2) - (panel2.height div 2);

  panelLogin.left := (self.Width div 2) - (panelLogin.width div 2);
  PanelLogin.top := FundoTela.Height + 70;

  LoadStyles;
  DBLookupComboBox1.ItemIndex := 0;
end;

procedure TfrmLutha.Image6Click(Sender: TObject);
begin
   ItensMovimento.Visible := not ItensMovimento.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.Image7Click(Sender: TObject);
begin
   ItensRelatorio.Visible := not ItensRelatorio.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.Image8Click(Sender: TObject);
begin
    PanelMenu.Visible := not PanelMenu.Visible;
end;

procedure TfrmLutha.ImportacaoClick(Sender: TObject);
begin
   if Application.FindComponent('frmImportacao') = nil then
      frmImportacao := TfrmImportacao.Create(Application);
   PanelDados.Visible := False;

   frmImportacao.Show;
   NomeJanela.Caption := '[Importação]';
end;

procedure TfrmLutha.MovimentosClick(Sender: TObject);
begin
   ItensMovimento.Visible := not ItensMovimento.Visible;
   ItensCadastros.Visible := False;
   ItensPrincipais.Visible := False;
   ItensRelatorio.Visible := False;

   PanelMenu.Repaint;
end;

procedure TfrmLutha.Label3Click(Sender: TObject);
begin
  if Application.FindComponent('frmDashBoard') = nil then
     frmDashBoard := TfrmDashBoard.Create(Application);
     PanelDados.Visible := False;
     PanelMenu.Visible := False;
     frmDashBoard.ProcessarClick(Sender);
end;

procedure TfrmLutha.Label7Click(Sender: TObject);
begin
   ItensMovimento.Visible := not ItensMovimento.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.MRelatoriosClick(Sender: TObject);
begin
   ItensRelatorio.Visible := not ItensRelatorio.Visible;
   ItensCadastros.Visible := False;
   ItensPrincipais.Visible := False;
   ItensMovimento.Visible := False;

   PanelMenu.Repaint;

end;

procedure TfrmLutha.OpcoesClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmOpcoesSistema') = nil then
      frmOpcoesSistema := TfrmOpcoesSistema.Create(Application);
   PanelDados.Visible := False;

   frmOpcoesSistema.Show;
   NomeJanela.Caption := '[Opções Sistema]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmOpcoesSistema do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.LoadStyles;
var sStyles: String;
begin
{
   cbxStyle.Items.BeginUpdate;
   try
     cbxStyle.Items.Clear;
     for sStyles in TStyleManager.StyleNames do
         cbxStyle.Items.Add(sStyles);
     cbxStyle.Sorted := True;
     cbxStyle.ItemIndex := cbxStyle.Items.IndexOf(TStyleManager.ActiveStyle.Name);
   finally
     cbxStyle.Items.EndUpdate;
   end;     }
end;

procedure TfrmLutha.RelatoriosClick(Sender: TObject);
begin
   ItensRelatorio.Visible := not ItensRelatorio.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.MaquinasClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmMaquinas') = nil then
       frmMaquinas := TfrmMaquinas.Create(Application);
   PanelDados.Visible := False;

   frmMaquinas.Show;
   NomeJanela.Caption := '[Maquinas]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmMaquinas do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.MateriaisClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmMateriais') = nil then
       frmMateriais := TfrmMateriais.Create(Application);
   PanelDados.Visible := False;

   frmMateriais.Show;
   NomeJanela.Caption := '[Materiais]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmMateriais do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;



end;

procedure TfrmLutha.MedidasClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmMedidas') = nil then
       frmMedidas := TfrmMedidas.Create(Application);
   PanelDados.Visible := False;

   frmMedidas.Show;
   NomeJanela.Caption := '[Medidas]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmMedidas do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.Panel14Click(Sender: TObject);
begin
   ItensRelatorio.Visible := not ItensRelatorio.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.Panel15Click(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmLogSistema') = nil then
       frmLogSistema := TfrmLogSistema.Create(Application);
   PanelDados.Visible := False;

   frmLogSistema.Show;
   NomeJanela.Caption := '[Log do Sistema]';

   PanelMenu.Visible := False;

{  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmLogSistema do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;
 }
end;

procedure TfrmLutha.Panel16Click(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmClientes') = nil then
       frmClientes := TfrmClientes.Create(Application);
   PanelDados.Visible := False;

   frmClientes.Show;
   NomeJanela.Caption := '[Clientes]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmClientes do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.ForncedoresClick(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

  if Application.FindComponent('frmFornecedores') = nil then
       frmFornecedores := TfrmFornecedores.Create(Application);
   PanelDados.Visible := False;

   frmFornecedores.Show;
   NomeJanela.Caption := '[Fornecedores]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmFornecedores do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.Panel18Click(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

  if Application.FindComponent('frmFuncionarios') = nil then
       frmFuncionarios := TfrmFuncionarios.Create(Application);
   PanelDados.Visible := False;

   frmFuncionarios.Show;
   NomeJanela.Caption := '[Funcionários]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmFuncionarios do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.PecasClick(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmPecas') = nil then
       frmPecas := TfrmPecas.Create(Application);
   PanelDados.Visible := False;

   frmPecas.Show;
   NomeJanela.Caption := '[Peças]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmPecas do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.Panel20Click(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;
end;

procedure TfrmLutha.TransportadoraClick(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmTransportadora') = nil then
       frmTransportadora := TfrmTransportadora.Create(Application);
   PanelDados.Visible := False;

   frmTransportadora.Show;
   NomeJanela.Caption := '[Transportadora]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmTransportadora do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;

end;

procedure TfrmLutha.Panel22Click(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmVendedores') = nil then
       frmVendedores := TfrmVendedores.Create(Application);
   PanelDados.Visible := False;

   frmVendedores.Show;
   NomeJanela.Caption := '[Vendedores]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmVendedores do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.TelaUsuariosClick(Sender: TObject);
begin
   Shape1.Top := TPanel(Sender).Top;
   ItensPrincipais.Repaint;

   if Application.FindComponent('frmUsuarios') = nil then
       frmUsuarios := TfrmUsuarios.Create(Application);
   PanelDados.Visible := False;

   frmUsuarios.Show;
   NomeJanela.Caption := '[Usuários]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmUsuarios do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.Panel24Click(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;
end;

procedure TfrmLutha.Panel2Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmEtiquetas') = nil then
       frmEtiquetas := TfrmEtiquetas.Create(Application);
   PanelDados.Visible := False;

   frmEtiquetas.Show;
   NomeJanela.Caption := '[Etiquetas]';

end;

procedure TfrmLutha.ComprasClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmCompras') = nil then
       frmCompras := TfrmCompras.Create(Application);
   PanelDados.Visible := False;

   frmCompras.Show;
   NomeJanela.Caption := '[Compras]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmCompras do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;



end;

procedure TfrmLutha.OrcamentosClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmOrcamentos') = nil then
       frmOrcamentos := TfrmOrcamentos.Create(Application);
   PanelDados.Visible := False;

   frmOrcamentos.Show;
   NomeJanela.Caption := '[Orçamentos]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmOrcamentos do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.PedidosVendaClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmPedidos') = nil then
       frmPedidos := TfrmPedidos.Create(Application);
   PanelDados.Visible := False;

   frmPedidos.Show;
   NomeJanela.Caption := '[Pedidos Venda]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmPedidos do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
        cxButton12.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton14.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton15.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
        AlterarCQMPeCQTT.Visible := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        if (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S') then PopupMenu1.Tag := 0
        else PopupMenu1.Tag := 1;
     end;
  end;
  BuscaAcessos.Close;



end;

procedure TfrmLutha.QualidadeClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmQualidade') = nil then
       frmQualidade := TfrmQualidade.Create(Application);
   PanelDados.Visible := False;

   frmQualidade.Show;
   NomeJanela.Caption := '[Qualidade]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmQualidade do begin
        BotaoAlterar.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        ConcluirQualidade.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        Panel2.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        Panel4.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        Panel5.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.RamoAtividadeClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmRamoAtividade') = nil then
       frmRamoAtividade := TfrmRamoAtividade.Create(Application);
   PanelDados.Visible := False;

   frmRamoAtividade.Show;
   NomeJanela.Caption := '[Ramo Atividade]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmRamoAtividade do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.EntregaClienteClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmEntrega') = nil then
       frmEntrega := TfrmEntrega.Create(Application);
   PanelDados.Visible := False;

   frmEntrega.Show;
   NomeJanela.Caption := '[Entrega Peças]';

   Image8Click(Sender);

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmEntrega do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.EntregarClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

end;

procedure TfrmLutha.AjusteClick(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;

   if Application.FindComponent('frmAjusteEstoque') = nil then
       frmAjusteEstoque := TfrmAjusteEstoque.Create(Application);
   PanelDados.Visible := False;

   frmAjusteEstoque.Show;
   NomeJanela.Caption := '[Ajuste de Estoque]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmAjusteEstoque do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;


end;

procedure TfrmLutha.Panel32Click(Sender: TObject);
begin
   Shape3.Top := TPanel(Sender).Top;
   ItensMovimento.Repaint;
end;

procedure TfrmLutha.Panel34Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;
end;

procedure TfrmLutha.Panel35Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatEstoque') = nil then
       frmRelatEstoque := TfrmRelatEstoque.Create(Application);
   PanelDados.Visible := False;

   frmRelatEstoque.Show;
   NomeJanela.Caption := '[Relat Estoque]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel36Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatOrcamento') = nil then
       frmRelatOrcamento := TfrmRelatOrcamento.Create(Application);
   PanelDados.Visible := False;

   frmRelatOrcamento.Show;
   NomeJanela.Caption := '[Relat Orçamento]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel37Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatCompras') = nil then
       frmRelatCompras := TfrmRelatCompras.Create(Application);
   PanelDados.Visible := False;

   frmRelatCompras.Show;
   NomeJanela.Caption := '[Relat Compras]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel38Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatPecas') = nil then
       frmRelatPecas := TfrmRelatPecas.Create(Application);
   PanelDados.Visible := False;

   frmRelatPecas.Show;
   NomeJanela.Caption := '[Relat Peças]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel39Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatVendas') = nil then
       frmRelatVendas := TfrmRelatVendas.Create(Application);
   PanelDados.Visible := False;

   frmRelatVendas.Show;
   NomeJanela.Caption := '[Relat Ped.Vendas]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel40Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatMov') = nil then
       frmRelatMov := TfrmRelatMov.Create(Application);
   PanelDados.Visible := False;

   frmRelatMov.Show;
   NomeJanela.Caption := '[Relat Movimento]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel41Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatQuali') = nil then
       frmRelatQuali := TfrmRelatQuali.Create(Application);
   PanelDados.Visible := False;

   frmRelatQuali.Show;
   NomeJanela.Caption := '[Relat Qualidade]';

   Image8Click(Sender);

end;

procedure TfrmLutha.Panel42Click(Sender: TObject);
begin
   Shape4.Top := TPanel(Sender).Top;
   ItensRelatorio.Repaint;

   if Application.FindComponent('frmRelatEntrega') = nil then
       frmRelatEntrega := TfrmRelatEntrega.Create(Application);
   PanelDados.Visible := False;

   frmRelatEntrega.Show;
   NomeJanela.Caption := '[Relat Entregas]';

   Image8Click(Sender);

end;

procedure TfrmLutha.UnidadesClick(Sender: TObject);
begin
  Shape2.Top := TPanel(Sender).Top;
  ItensCadastros.Repaint;

  if Application.FindComponent('frmUnidades') = nil then
     frmUnidades := TfrmUnidades.Create(Application);
     PanelDados.Visible := False;

  frmUnidades.Show;
  NomeJanela.Caption := '[Unidades]';

  BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
  BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
  BuscaAcessos.Open;
  if BuscaAcessos.RecordCount > 0 then begin
     with frmUnidades do begin
        cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
        cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
        cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
     end;
  end;
  BuscaAcessos.Close;

end;

procedure TfrmLutha.PanelSairClick(Sender: TObject);
var
   X : Byte;
begin

   if MDIChildCount > 0 then
      for X := 0 to Pred(MDIChildCount) do
         MDIChildren[X].Close;

   PanelTop.Visible := False;
   PanelMenu.Visible := False;
   PanelLogin.Visible := True;
   DBLookupComboBox1.SetFocus;
end;

procedure TfrmLutha.Panel6Click(Sender: TObject);
begin
  Shape2.Top := TPanel(Sender).Top;
  ItensCadastros.Repaint;

  if Application.FindComponent('frmEmpresas') = nil then
     frmEmpresas := TfrmEmpresas.Create(Application);
     PanelDados.Visible := False;

  frmEmpresas.Show;
  NomeJanela.Caption := '[Empresas]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmEmpresas do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;

end;

procedure TfrmLutha.Panel7Click(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmCidades') = nil then
       frmCidades := TfrmCidades.Create(Application);
   PanelDados.Visible := False;

   frmCidades.Show;
   NomeJanela.Caption := '[Cidades]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmCidades do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;

end;

procedure TfrmLutha.Panel7MouseEnter(Sender: TObject);
begin
   TPanel(Sender).Color := $00B0F3FF;
end;

procedure TfrmLutha.Panel7MouseLeave(Sender: TObject);
begin
   TPanel(Sender).Color := clWhite;
end;

procedure TfrmLutha.Panel8Click(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmEstados') = nil then
       frmEstados := TfrmEstados.Create(Application);
   PanelDados.Visible := False;

   frmEstados.Show;
   NomeJanela.Caption := '[Estados]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmEstados do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.EstadoCivilClick(Sender: TObject);
begin
   Shape2.Top := TPanel(Sender).Top;
   ItensCadastros.Repaint;

   if Application.FindComponent('frmEstadoCivil') = nil then
     frmEstadoCivil := TfrmEstadoCivil.Create(Application);
     PanelDados.Visible := False;

  frmEstadoCivil.Show;
  NomeJanela.Caption := '[Estado Civil]';

   BuscaAcessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
   BuscaAcessos.ParamByName('TAG').Value := TPanel(Sender).Tag;
   BuscaAcessos.Open;
   if BuscaAcessos.RecordCount > 0 then begin
       with frmEstadoCivil do begin
          cxButton5.Enabled := (BuscaAcessos.FieldByName( 'INCLUIR' ).AsString = 'S');
          cxButton6.Enabled := (BuscaAcessos.FieldByName( 'ALTERAR' ).AsString = 'S');
          cxButton9.Enabled := (BuscaAcessos.FieldByName( 'EXCLUIR' ).AsString = 'S');
       end;
   end;
   BuscaAcessos.Close;


end;

procedure TfrmLutha.PanelMovimentoClick(Sender: TObject);
begin
   //ItensMovimento.Visible := not ItensMovimento.Visible;
   PanelMenu.Repaint;
end;

procedure TfrmLutha.PrincipaisClick(Sender: TObject);
begin
   ItensPrincipais.Visible := not ItensPrincipais.Visible;
   ItensCadastros.Visible := False;
   ItensMovimento.Visible := False;
   ItensRelatorio.Visible := False;

   PanelMenu.Repaint;
end;

procedure TfrmLutha.Timer1Timer(Sender: TObject);
begin
    DataeHora.Caption := FormatDateTime('dd/mm/yyyy hh:mm', Now);
end;

procedure TfrmLutha.ApplicationEvents1Exception(Sender: TObject; E: Exception);
begin
  if pos('foreign key', E.Message) <> 0 then begin
     ShowMessage( 'Registro não pode ser atualizado por existirem dados em outras tabelas !!!' );
     Abort;
  end;
  if pos('Duplicate entry', E.Message) <> 0 then begin
     ShowMessage( 'Registro Duplicado !!!' );
  end
  else ShowMessage( E.Message );

end;

procedure TfrmLutha.AtualizaAcessos(Sender: TObject);
Var I: Integer;
    Temp: TComponent;
begin
       Acessos.ParamByName('CODIGOUSUARIO').Value := Usuarios.FieldByName('idusuarios').Value;
       Acessos.Refresh;
       Acessos.First;
       While not Acessos.Eof do Begin
          for I := ComponentCount - 1 downto 0 do
          begin
             Temp := Components[I];
             if (Temp.Tag = Acessos.FieldByName( 'idopcoesdeacesso' ).AsInteger) then Begin
                if (Temp is TMenuItem) then Begin
                   (Temp as TMenuItem).Enabled := (Acessos.FieldByName( 'ACESSAR' ).AsString = 'S');
                    Break;
                end;
                if (Temp is TPanel) then Begin
                   (Temp as TPanel).Visible := (Acessos.FieldByName( 'ACESSAR' ).AsString = 'S');
                    Break;
                end;
             end;
          end;
          Acessos.Next;
       end;
       Acessos.First;
       if (EscolheEmpresausaqualidade.AsString = 'N') then Qualidade.Visible := False;
end;

end.
