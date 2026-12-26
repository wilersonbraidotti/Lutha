program Lutha;

uses
  Vcl.Forms,
  Vcl.Themes,
  Vcl.Styles,
  uprincipal in 'uprincipal.pas' {frmLutha},
  ufrmPadraoMan in 'ufrmPadraoMan.pas' {frmPadraoMan},
  ufrmEmpresas in 'ufrmEmpresas.pas' {frmEmpresas},
  ufrmVerLog in 'ufrmVerLog.pas' {frmVerLog},
  ufrmCidades in 'ufrmCidades.pas' {frmCidades},
  ufrmEstados in 'ufrmEstados.pas' {frmEstados},
  ufrmOpcoesSistema in 'ufrmOpcoesSistema.pas' {frmOpcoesSistema},
  ufrmUnidades in 'ufrmUnidades.pas' {frmUnidades},
  ufrmEstadoCivil in 'ufrmEstadoCivil.pas' {frmEstadoCivil},
  ufrmTiposMedidas in 'ufrmTiposMedidas.pas' {frmTiposMedidas},
  ufrmMaquinas in 'ufrmMaquinas.pas' {frmMaquinas},
  ufrmMedidas in 'ufrmMedidas.pas' {frmMedidas},
  ufrmMateriais in 'ufrmMateriais.pas' {frmMateriais},
  ufrmRamoAtividade in 'ufrmRamoAtividade.pas' {frmRamoAtividade},
  ufrmTipoEntrega in 'ufrmTipoEntrega.pas' {frmTipoEntrega},
  ufrmImportacao in 'ufrmImportacao.pas' {frmImportacao},
  ufrmUsuarios in 'ufrmUsuarios.pas' {frmUsuarios},
  ufrmVendedores in 'ufrmVendedores.pas' {frmVendedores},
  ufrmClientes in 'ufrmClientes.pas' {frmClientes},
  ufrmFornecedores in 'ufrmFornecedores.pas' {frmFornecedores},
  ufrmFuncionarios in 'ufrmFuncionarios.pas' {frmFuncionarios},
  ufrmTransportadora in 'ufrmTransportadora.pas' {frmTransportadora},
  ufrmPecas in 'ufrmPecas.pas' {frmPecas},
  ufrmCompras in 'ufrmCompras.pas' {frmCompras},
  ufrmOrcamentos in 'ufrmOrcamentos.pas' {frmOrcamentos},
  ufrmPedidos in 'ufrmPedidos.pas' {frmPedidos},
  ufrmTelaPedidos in 'ufrmTelaPedidos.pas' {frmTelaPedidos},
  ufrmImportarOrcamentos in 'ufrmImportarOrcamentos.pas' {frmImportarOrcamentos},
  ufrmMovimento in 'ufrmMovimento.pas' {frmMovimento},
  ufrmQualidade in 'ufrmQualidade.pas' {frmQualidade},
  ufrmEntrega in 'ufrmEntrega.pas' {frmEntrega},
  ufrmAjusteEstoque in 'ufrmAjusteEstoque.pas' {frmAjusteEstoque},
  ufrmDashBoard in 'ufrmDashBoard.pas' {frmDashboard},
  ufrmLogSistema in 'ufrmLogSistema.pas' {frmLogSistema},
  ufrmPadrao in 'ufrmPadrao.pas' {frmPadrao},
  frmPadraoRelatorios in 'frmPadraoRelatorios.pas' {frmPadraoRelat},
  ufrmRelatPecas in 'ufrmRelatPecas.pas' {frmRelatPecas},
  ufrmRelatCompras in 'ufrmRelatCompras.pas' {frmRelatCompras},
  ufrmRelatOrcamento in 'ufrmRelatOrcamento.pas' {frmRelatOrcamento},
  ufrmRelatMov in 'ufrmRelatMov.pas' {frmRelatMov},
  ufrmRelatQuali in 'ufrmRelatQuali.pas' {frmRelatQuali},
  ufrmRelatEntrega in 'ufrmRelatEntrega.pas' {frmRelatEntrega},
  ufrmRelatVendas in 'ufrmRelatVendas.pas' {frmRelatVendas},
  ufrmEtiquetas in 'ufrmEtiquetas.pas' {frmEtiquetas},
  ufrmRelatEstoque in 'ufrmRelatEstoque.pas' {frmRelatEstoque};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLutha, frmLutha);
  Application.Run;
end.
