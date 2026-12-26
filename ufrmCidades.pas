unit ufrmCidades;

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
  dxSkinFoggy, dxSkinSilver, ufrmPadraoMan, cxSpinEdit;

type
  TfrmCidades = class(TfrmPadraoMan)
    TPadraoidcidades: TFDAutoIncField;
    TPadraonomecidade: TStringField;
    TPadraoidestados: TStringField;
    TPadraoibge: TIntegerField;
    TPadraoibge7: TIntegerField;
    cxGrid1DBTableView1idcidades: TcxGridDBColumn;
    cxGrid1DBTableView1nomecidade: TcxGridDBColumn;
    cxGrid1DBTableView1idestados: TcxGridDBColumn;
    cxGrid1DBTableView1ibge: TcxGridDBColumn;
    cxGrid1DBTableView1ibge7: TcxGridDBColumn;
    Label1: TLabel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label5: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Estados: TFDQuery;
    DSEstados: TDataSource;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    Estadosidestados: TStringField;
    Estadosdescricao: TStringField;
    Estadosregiao: TStringField;
    Estadosibge: TIntegerField;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCidades: TfrmCidades;

implementation

{$R *.dfm}

procedure TfrmCidades.FormCreate(Sender: TObject);
begin

  inherited;
  Estados.Open();
end;

end.
