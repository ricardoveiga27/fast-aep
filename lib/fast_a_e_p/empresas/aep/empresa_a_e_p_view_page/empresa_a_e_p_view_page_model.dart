import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'empresa_a_e_p_view_page_widget.dart' show EmpresaAEPViewPageWidget;
import 'package:flutter/material.dart';

class EmpresaAEPViewPageModel
    extends FlutterFlowModel<EmpresaAEPViewPageWidget> {
  ///  Local state fields for this page.

  List<String> listaGrupoGHE = [];
  void addToListaGrupoGHE(String item) => listaGrupoGHE.add(item);
  void removeFromListaGrupoGHE(String item) => listaGrupoGHE.remove(item);
  void removeAtIndexFromListaGrupoGHE(int index) =>
      listaGrupoGHE.removeAt(index);
  void insertAtIndexInListaGrupoGHE(int index, String item) =>
      listaGrupoGHE.insert(index, item);
  void updateListaGrupoGHEAtIndex(int index, Function(String) updateFn) =>
      listaGrupoGHE[index] = updateFn(listaGrupoGHE[index]);

  EmpresasAepRow? docAEPLocal;

  UsuariosRow? docAvaliadorLocal;

  AmbientesTemplatesRow? docTemplateLocal;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in EmpresaAEPViewPage widget.
  List<UsuariosRow>? docAvaliadorOnPageLoad;
  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel;
  // Stores action output result for [Backend Call - Update Row(s)] action in IconButton widget.
  List<EmpresasAepRow>? docAEPAtualziadaDepoiSremoverGHE;
  // State field(s) for ddGrupoVincular widget.
  String? ddGrupoVincularValue;
  FormFieldController<String>? ddGrupoVincularValueController;
  // Stores action output result for [Backend Call - Update Row(s)] action in ddGrupoVincular widget.
  List<EmpresasAepRow>? docAEPAtualizada;
  // Stores action output result for [Backend Call - Query Rows] action in Column widget.
  List<UsuariosRow>? docAvalaidorCriouRegistro;
  // Stores action output result for [Backend Call - Update Row(s)] action in Container widget.
  List<EmpresasAepRow>? docAEPAtualizadaAvaliador;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasGheRiscosRow>? docsRiscosViewPage;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasGheRiscosMelhoriasRow>? docsMelhoriasViewPage;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesTemplatesRow>? templatePadraoAmbiente;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesTemplatesRow>? templatePadraoGlobnal;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesTemplatesBlocosRow>? docsBlocos;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasGheRiscosRow>? docsRiscos;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasGheRiscosMelhoriasRow>? docsMelhorias;
  // Stores action output result for [Custom Action - gerarRelatorioEAP] action in Button widget.
  FFUploadedFile? arquivoPDF;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasAepRow>? docAEPCarregarPDFURL;
  bool isDataUploading_uploadDataOzr = false;
  FFUploadedFile uploadedLocalFile_uploadDataOzr =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataOzr = '';

  @override
  void initState(BuildContext context) {
    appBarTopoModel = createModel(context, () => AppBarTopoModel());
  }

  @override
  void dispose() {
    appBarTopoModel.dispose();
  }
}
