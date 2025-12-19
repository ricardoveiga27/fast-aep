import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_empresa_item/relatorio_a_e_p_empresa_item_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_g_h_e_indice/relatorio_a_e_p_g_h_e_indice_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_g_h_e_item/relatorio_a_e_p_g_h_e_item_widget.dart';
import '/fast_a_e_p/empresas/aep/relatorio/componentes/relatorio_a_e_p_item/relatorio_a_e_p_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'relatorio_a_e_p_page_widget.dart' show RelatorioAEPPageWidget;
import 'package:flutter/material.dart';

class RelatorioAEPPageModel extends FlutterFlowModel<RelatorioAEPPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for RelatorioAEP_Empresa_Item component.
  late RelatorioAEPEmpresaItemModel relatorioAEPEmpresaItemModel;
  // Model for RelatorioAEP_Item component.
  late RelatorioAEPItemModel relatorioAEPItemModel;
  // Model for Relatorio_AEP_GHE_Indice component.
  late RelatorioAEPGHEIndiceModel relatorioAEPGHEIndiceModel;
  // Model for RelatorioAEP_GHE_Item component.
  late RelatorioAEPGHEItemModel relatorioAEPGHEItemModel;

  @override
  void initState(BuildContext context) {
    relatorioAEPEmpresaItemModel =
        createModel(context, () => RelatorioAEPEmpresaItemModel());
    relatorioAEPItemModel = createModel(context, () => RelatorioAEPItemModel());
    relatorioAEPGHEIndiceModel =
        createModel(context, () => RelatorioAEPGHEIndiceModel());
    relatorioAEPGHEItemModel =
        createModel(context, () => RelatorioAEPGHEItemModel());
  }

  @override
  void dispose() {
    relatorioAEPEmpresaItemModel.dispose();
    relatorioAEPItemModel.dispose();
    relatorioAEPGHEIndiceModel.dispose();
    relatorioAEPGHEItemModel.dispose();
  }
}
