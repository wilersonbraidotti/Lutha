unit ufrmVerLog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinOffice2010Blue, cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView,
  cxGrid, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, dxSkinDevExpressDarkStyle, dxSkinFoggy, dxSkinSilver;

type
  TfrmVerLog = class(TForm)
    PanelLog: TPanel;
    cxButton21: TcxButton;
    cxGrid3: TcxGrid;
    cxGrid3DBTableView1: TcxGridDBTableView;
    cxGrid3DBTableView1datahora: TcxGridDBColumn;
    cxGrid3DBTableView1tipo: TcxGridDBColumn;
    cxGrid3DBTableView1campo: TcxGridDBColumn;
    cxGrid3DBTableView1descricao: TcxGridDBColumn;
    cxGrid3DBTableView1operador: TcxGridDBColumn;
    cxGrid3Level1: TcxGridLevel;
    DSLog: TDataSource;
    Log: TFDQuery;
    Logidlog: TFDAutoIncField;
    Logdatahora: TSQLTimeStampField;
    Logtipo: TStringField;
    Logcampo: TStringField;
    Logdescricao: TStringField;
    Logidusuario: TIntegerField;
    Logregistro: TStringField;
    Logoperador: TStringField;
    Logtabela: TStringField;
    procedure cxButton21Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVerLog: TfrmVerLog;

implementation

{$R *.dfm}

uses uprincipal;

procedure TfrmVerLog.cxButton21Click(Sender: TObject);
begin
   Close;
end;

end.
