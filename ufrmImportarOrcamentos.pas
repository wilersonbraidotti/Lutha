unit ufrmImportarOrcamentos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinOffice2010Blue, dxSkinSilver, Vcl.Menus, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxDBLookupComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls, cxButtons, cxTextEdit, cxCurrencyEdit, cxDBEdit, Vcl.ExtCtrls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmImportarOrcamentos = class(TForm)
    PanelItensPedidos: TPanel;
    Panel1: TPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    ItensGrid: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView2idorcamento: TcxGridDBColumn;
    cxGridDBTableView2idpedidos: TcxGridDBColumn;
    cxGridDBTableView2data: TcxGridDBColumn;
    cxGridDBTableView2validade: TcxGridDBColumn;
    cxGridDBTableView2contato: TcxGridDBColumn;
    cxGridDBTableView2totalitens: TcxGridDBColumn;
    cxGridDBTableView2desconto: TcxGridDBColumn;
    cxGridDBTableView2valortotal: TcxGridDBColumn;
    cxGridDBTableView2formapag: TcxGridDBColumn;
    cxGridDBTableView2prazoentrega: TcxGridDBColumn;
    cxGridDBTableView2tipofrete: TcxGridDBColumn;
    cxGridDBTableView2idusuarios: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView2nitem: TcxGridDBColumn;
    cxGridDBTableView2idpecas: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2idunidades: TcxGridDBColumn;
    cxGridDBTableView2quantidade: TcxGridDBColumn;
    cxGridDBTableView2valorunitario: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    DSPecas: TDataSource;
    Pecas: TFDQuery;
    Pecasidpecas: TStringField;
    Pecasativo: TStringField;
    Pecasdescricao: TStringField;
    Pecasidunidades: TStringField;
    Pecasdescricaodet: TMemoField;
    Pecasidmateriais: TIntegerField;
    Pecasidpolegada: TStringField;
    Pecascomprimento: TBCDField;
    Pecastratamento: TStringField;
    Pecasimposto: TBCDField;
    Pecaslucro: TBCDField;
    Pecasvalortotal: TBCDField;
    Pecasestoqueinicial: TIntegerField;
    Pecasestoqueminimo: TIntegerField;
    Pecasqtdeproduzida: TIntegerField;
    Pecasqtdepedabertos: TIntegerField;
    Pecasqtdeaproduzir: TIntegerField;
    Pecasqtdeaentregar: TIntegerField;
    Pecasqtdeentregue: TIntegerField;
    Pecasqtdedescartada: TIntegerField;
    Pecasestoqueprevisto: TIntegerField;
    Pecasestoqueatual: TIntegerField;
    Pecasdatacadastro: TDateField;
    Pecasdultvenda: TDateField;
    Pecaspdfpeca: TStringField;
    Pecasidusuarios: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmImportarOrcamentos: TfrmImportarOrcamentos;

implementation

{$R *.dfm}

uses uprincipal, ufrmPedidos;

procedure TfrmImportarOrcamentos.cxButton1Click(Sender: TObject);
begin
   if MessageDlg( 'Deseja Realmente Importar este Orçamento ?', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin

      frmPedidos.Operacoes.Tag := 1;
      frmPedidos.OrcamentoItens.First;
      while not frmPedidos.OrcamentoItens.Eof do begin

          frmPedidos.Itens.Append;
          frmPedidos.Itens.FieldByName('idpedidos').Value := frmPedidos.TPadrao.FieldByName('idpedidos').Value;
          frmPedidos.Itens.FieldByName('idclientes').Value := frmPedidos.TPadrao.FieldByName('idclientes').Value;
          frmPedidos.Itens.FieldByName('item').Value := frmPedidos.OrcamentoItens.FieldByName('nitem').Value;
          frmPedidos.Itens.FieldByName('idpecas').Value := frmPedidos.OrcamentoItens.FieldByName('idpecas').Value;
          frmPedidos.Itens.FieldByName('descricao').Value := frmPedidos.OrcamentoItens.FieldByName('descricao').AsString;
          frmPedidos.Itens.FieldByName('idunidades').Value := frmPedidos.OrcamentoItens.FieldByName('idunidades').Value;
          frmPedidos.Itens.FieldByName('estoqueatual').Value := Pecasestoqueatual.Value;
          frmPedidos.Itens.FieldByName('qtdepedido').Value := frmPedidos.OrcamentoItens.FieldByName('quantidade').Value;
          frmPedidos.Itens.FieldByName('saldo').Value := frmPedidos.ItensEstoqueAtual.Value - frmPedidos.ItensQtdeaEntregar.Value;;
          frmPedidos.Itensqtdeminima.Value := Pecasestoqueminimo.Value;
          if frmPedidos.Itenssaldo.Value < 0 then begin
             frmPedidos.Itensqtdeaproduzir.Value := Abs(frmPedidos.Itenssaldo.Value) - frmPedidos.Itensqtdepedido.Value + frmPedidos.Itensqtdeestoque.Value;
             end
          else begin
             frmPedidos.Itensqtdeaproduzir.Value := frmPedidos.Itensqtdepedido.Value + frmPedidos.Itensqtdeestoque.Value;
          end;
          frmPedidos.Itenssaldoentrega.Value := frmPedidos.Itensqtdepedido.Value - frmPedidos.Itensqtdeentregue.Value;
          frmPedidos.Itens.FieldByName('qtdeestoque').Value := Pecasestoqueminimo.Value;
          frmPedidos.Itens.FieldByName('qtdeproducao').Value := 0;
          frmPedidos.Itens.FieldByName('qtdemovimento').Value := 0;
          frmPedidos.Itens.FieldByName('qtdeproduzida').Value := 0;
          frmPedidos.Itens.FieldByName('qtdedescartada').Value := 0;
          frmPedidos.Itens.FieldByName('qtdeentregue').Value := 0;
          frmPedidos.Itens.FieldByName('qtdeaentregar').Value := 0;
          frmPedidos.Itens.FieldByName('saldoentrega').Value := 0;
          frmPedidos.Itens.FieldByName('valorunitario').Value := frmPedidos.OrcamentoItens.FieldByName('valorunitario').Value;
          frmPedidos.Itens.FieldByName('valortotal').Value := frmPedidos.OrcamentoItens.FieldByName('valortotal').Value;
          frmPedidos.Itens.FieldByName('obs').Value := frmPedidos.OrcamentoItens.FieldByName('obs').Value;
          frmPedidos.Itens.FieldByName('dataprevista').Value := frmPedidos.TPadrao.FieldByName('dataentrega').Value;
          frmPedidos.Itens.FieldByName('status').Value := 'A';
          frmPedidos.Itens.FieldByName('idusuarios').Value := CodigoUsuarioSistema;
          if (frmLutha.EscolheEmpresausamov.Value = 'N') then begin
             frmPedidos.Itensstatus.Value := 'M';
             frmPedidos.Itensstatusa.Value := 'A';
             frmPedidos.Itens.FieldByName('qtdemovimento').Value := frmPedidos.Itensqtdeaproduzir.Value;
          end;
          frmPedidos.Itens.Post;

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
                      if PecasTempostempo.AsString > '23:59:59' then begin
                          Movimentotempoprevisto.Value := StrToTime('23:59:59') * Itensqtdeaproduzir.Value;
                          Movimentodiferenca.Value := Movimentotemporealizado.Value - Movimentotempoprevisto.Value;
                          Movimentotempomaquina.Value := StrToTime('23:59:59');
                          end
                      else begin
                          Movimentotempoprevisto.Value := StrToTime(PecasTempostempo.Value) * Itensqtdeaproduzir.Value;
                          Movimentodiferenca.Value := Movimentotemporealizado.Value - Movimentotempoprevisto.Value;
                          Movimentotempomaquina.Value := StrToTime(PecasTempostempo.Value);
                      end;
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
          frmPedidos.OrcamentoItens.Next;
      end;
      frmPedidos.OrcamentoItens.First;
      ShowMessage( 'Orçamento foi Importado' );
      frmPedidos.Operacoes.Tag := 0;

      frmPedidos.TPadrao.Edit;
      frmPedidos.TPadraoorcamento.Value := frmPedidos.OrcamentoItens.FieldByName('idorcamento').Value;
      frmPedidos.TPadrao.Post;

      Close;
   end;
end;

procedure TfrmImportarOrcamentos.cxButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmImportarOrcamentos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmLutha.AlphaBlend := False;
  frmLutha.AlphaBlendValue := 255;
  Action := caFree;
end;

procedure TfrmImportarOrcamentos.FormCreate(Sender: TObject);
begin
   Pecas.Open;
end;

procedure TfrmImportarOrcamentos.FormKeyPress(Sender: TObject; var Key: Char);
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

end.
