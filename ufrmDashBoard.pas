unit ufrmDashBoard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils, dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy,
  dxSkinOffice2010Blue, dxSkinSilver, Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.Menus,
  cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLabel, cxDBLabel, Vcl.Grids, Vcl.DBGrids, VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.Series,
  VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart;

type
  TfrmDashboard = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DataI: TcxDateEdit;
    Label2: TLabel;
    DataF: TcxDateEdit;
    Processar: TButton;
    FecharJanela: TcxButton;
    Status: TFDQuery;
    Panel2: TPanel;
    Label3: TLabel;
    Shape1: TShape;
    S1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    PanelPedidos: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    S2: TLabel;
    Shape2: TShape;
    S3: TLabel;
    Shape3: TShape;
    S4: TLabel;
    Shape4: TShape;
    S5: TLabel;
    Shape5: TShape;
    S6: TLabel;
    Shape6: TShape;
    S7: TLabel;
    Shape7: TShape;
    Statusstatus: TStringField;
    Statusqtde: TLargeintField;
    Panel3: TPanel;
    Shape8: TShape;
    Shape9: TShape;
    Shape10: TShape;
    Shape11: TShape;
    Shape12: TShape;
    Shape13: TShape;
    Label10: TLabel;
    Shape14: TShape;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Panel4: TPanel;
    StatusQ: TFDQuery;
    P1: TcxDBLabel;
    DSStatusQ: TDataSource;
    StatusQp1: TFMTBCDField;
    StatusQp2: TFMTBCDField;
    StatusQp3: TFMTBCDField;
    StatusQp4: TFMTBCDField;
    StatusQp5: TFMTBCDField;
    StatusQp6: TFMTBCDField;
    StatusQp7: TFMTBCDField;
    P2: TcxDBLabel;
    P3: TcxDBLabel;
    P4: TcxDBLabel;
    P5: TcxDBLabel;
    P6: TcxDBLabel;
    P7: TcxDBLabel;
    AProduzir: TFDQuery;
    DSAProduzir: TDataSource;
    Panel5: TPanel;
    Panel6: TPanel;
    DBGrid1: TDBGrid;
    AProduziridordemservico: TFDAutoIncField;
    AProduziridpecas: TStringField;
    AProduzirqtde: TLargeintField;
    Panel7: TPanel;
    Panel8: TPanel;
    DBGrid2: TDBGrid;
    AEntregar: TFDQuery;
    DSAEntregar: TDataSource;
    AEntregaridordemservico: TFDAutoIncField;
    AEntregaridpecas: TStringField;
    AEntregarqtde: TIntegerField;
    AEntregardataprevista: TDateField;
    Producao: TFDQuery;
    DSProducao: TDataSource;
    Panel9: TPanel;
    Panel10: TPanel;
    DBGrid3: TDBGrid;
    Producaoidordemservico: TFDAutoIncField;
    Producaoidpecas: TStringField;
    Producaoqtde: TIntegerField;
    Panel11: TPanel;
    Panel12: TPanel;
    DBGrid4: TDBGrid;
    DSQualidade: TDataSource;
    Qualidade: TFDQuery;
    Qualidadeidordemservico: TFDAutoIncField;
    Qualidadeidpecas: TStringField;
    Qualidadeqtde: TIntegerField;
    Maquinas: TFDQuery;
    DSMaquinas: TDataSource;
    Maquinasidmaquinas: TFDAutoIncField;
    Maquinasnome: TStringField;
    Maquinasrealizado: TLargeintField;
    Maquinaspendente: TLargeintField;
    Panel13: TPanel;
    Panel14: TPanel;
    DBGrid5: TDBGrid;
    Panel15: TPanel;
    Panel16: TPanel;
    DBGrid6: TDBGrid;
    Pecas: TFDQuery;
    DSPecas: TDataSource;
    Pecasidpecas: TStringField;
    Pecasqtdeaproduzir: TFMTBCDField;
    Pecasqtdeproduzida: TFMTBCDField;
    Pecassaldo: TFMTBCDField;
    Pecassaldoentrega: TFMTBCDField;
    Pecasqtdedescartada: TFMTBCDField;
    Pecasqtdepedido: TFMTBCDField;
    Button1: TButton;
    Edit1: TEdit;
    Grafico: TFDQuery;
    DSGrafico: TDataSource;
    DBChart1: TDBChart;
    Series1: TBarSeries;
    DBChart2: TDBChart;
    BarSeries1: TBarSeries;
    Graficomes: TStringField;
    Graficoqtdeproduzida: TFMTBCDField;
    Graficovalortotal: TFMTBCDField;
    procedure FecharJanelaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure ProcessarClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure DBGrid3DblClick(Sender: TObject);
    procedure DBGrid4DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDashboard: TfrmDashboard;

implementation

{$R *.dfm}

uses uprincipal, ufrmPedidos;

procedure TfrmDashboard.ProcessarClick(Sender: TObject);
begin

   if Status.Active then Status.Close;
   Status.ParamByName('DATAI').Value := DataI.Date;
   Status.ParamByName('DATAF').Value := DataF.Date;
   Status.Open;

   S1.Caption := '0'; S2.Caption := '0'; S3.Caption := '0'; S4.Caption := '0';
   S5.Caption := '0'; S6.Caption := '0'; S7.Caption := '0';

   if Status.Locate('status','A',[loPartialKey]) then S1.Caption := Statusqtde.AsString;
   if Status.Locate('status','M',[loPartialKey]) then S2.Caption := Statusqtde.AsString;
   if Status.Locate('status','Q',[loPartialKey]) then S3.Caption := Statusqtde.AsString;
   if Status.Locate('status','P',[loPartialKey]) then S4.Caption := Statusqtde.AsString;
   if Status.Locate('status','E',[loPartialKey]) then S5.Caption := Statusqtde.AsString;
   if Status.Locate('status','X',[loPartialKey]) then S6.Caption := Statusqtde.AsString;
   if Status.Locate('status','Z',[loPartialKey]) then S7.Caption := Statusqtde.AsString;

   if StatusQ.Active then StatusQ.Close;
   StatusQ.ParamByName('DATAI').Value := DataI.Date;
   StatusQ.ParamByName('DATAF').Value := DataF.Date;
   StatusQ.Open;

   if AProduzir.Active then AProduzir.Close;
   AProduzir.ParamByName('DATAI').Value := DataI.Date;
   AProduzir.ParamByName('DATAF').Value := DataF.Date;
   AProduzir.Open;

   if AEntregar.Active then AEntregar.Close;
   AEntregar.ParamByName('DATAI').Value := DataI.Date;
   AEntregar.ParamByName('DATAF').Value := DataF.Date;
   AEntregar.Open;

   if Producao.Active then Producao.Close;
   Producao.ParamByName('DATAI').Value := DataI.Date;
   Producao.ParamByName('DATAF').Value := DataF.Date;
   Producao.Open;

   if Qualidade.Active then Qualidade.Close;
   Qualidade.ParamByName('DATAI').Value := DataI.Date;
   Qualidade.ParamByName('DATAF').Value := DataF.Date;
   Qualidade.Open;

   if Maquinas.Active then Maquinas.Close;
   Maquinas.ParamByName('DATAI').Value := DataI.Date;
   Maquinas.ParamByName('DATAF').Value := DataF.Date;
   Maquinas.Open;

   if Pecas.Active then Pecas.Close;
   Pecas.ParamByName('DATAI').Value := DataI.Date;
   Pecas.ParamByName('DATAF').Value := DataF.Date;
   Pecas.Open;

   if Grafico.Active then Grafico.Close;
   Grafico.ParamByName('DATAI').Value := DataI.Date;
   Grafico.ParamByName('DATAF').Value := DataF.Date;
   Grafico.Open;

end;

procedure TfrmDashboard.Button1Click(Sender: TObject);
begin
   if not Pecas.Locate('idpecas', Edit1.Text, [loPartialKey]) then begin
      ShowMessage( 'Peça não encontrada' );
      Edit1.SetFocus;
   end;
   Edit1.Clear;
end;

procedure TfrmDashboard.DBGrid1DblClick(Sender: TObject);
begin
   if AProduzir.RecordCount > 0 then begin
      if Application.FindComponent('frmPedidos') = nil then
          frmPedidos := TfrmPedidos.Create(Application);
      frmlutha.PanelDados.Visible := False;

      frmPedidos.Show;
      frmlutha.NomeJanela.Caption := '[Pedidos Venda]';

      frmlutha.PanelMenu.Visible := False;

      frmPedidos.BuscaOS.Text := AProduziridordemservico.AsString;
      frmPedidos.Button1Click(Sender);
   end;
end;

procedure TfrmDashboard.DBGrid2DblClick(Sender: TObject);
begin
   if AEntregar.RecordCount > 0 then begin
      if Application.FindComponent('frmPedidos') = nil then
         frmPedidos := TfrmPedidos.Create(Application);
      frmlutha.PanelDados.Visible := False;

      frmPedidos.Show;
      frmlutha.NomeJanela.Caption := '[Pedidos Venda]';

      frmlutha.PanelMenu.Visible := False;

      frmPedidos.BuscaOS.Text := AEntregaridordemservico.AsString;
      frmPedidos.Button1Click(Sender);
   end;
end;

procedure TfrmDashboard.DBGrid3DblClick(Sender: TObject);
begin
   if Producao.RecordCount > 0 then begin
      if Application.FindComponent('frmPedidos') = nil then
          frmPedidos := TfrmPedidos.Create(Application);
      frmlutha.PanelDados.Visible := False;

      frmPedidos.Show;
      frmlutha.NomeJanela.Caption := '[Pedidos Venda]';

      frmlutha.PanelMenu.Visible := False;

      frmPedidos.BuscaOS.Text := Producaoidordemservico.AsString;
      frmPedidos.Button1Click(Sender);
   end;
end;

procedure TfrmDashboard.DBGrid4DblClick(Sender: TObject);
begin
   if Qualidade.RecordCount > 0 then begin
      if Application.FindComponent('frmPedidos') = nil then
          frmPedidos := TfrmPedidos.Create(Application);
      frmlutha.PanelDados.Visible := False;

      frmPedidos.Show;
      frmlutha.NomeJanela.Caption := '[Pedidos Venda]';

      frmlutha.PanelMenu.Visible := False;

      frmPedidos.BuscaOS.Text := Qualidadeidordemservico.AsString;
      frmPedidos.Button1Click(Sender);
   end;

end;

procedure TfrmDashboard.FecharJanelaClick(Sender: TObject);
begin
    Close;
end;

procedure TfrmDashboard.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   frmLutha.PanelDados.Visible := True;
   frmLutha.PanelMenu.Visible := True;
end;

procedure TfrmDashboard.FormCreate(Sender: TObject);
begin
   DataI.Text := '01/01/2000';
   DataF.Text := DateToStr(Now);
end;

procedure TfrmDashboard.FormKeyPress(Sender: TObject; var Key: Char);
begin
case Key of
    #13 : begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
          end;
  end;
end;

end.

