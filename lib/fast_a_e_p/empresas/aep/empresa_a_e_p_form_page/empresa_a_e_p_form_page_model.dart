import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'empresa_a_e_p_form_page_widget.dart' show EmpresaAEPFormPageWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EmpresaAEPFormPageModel
    extends FlutterFlowModel<EmpresaAEPFormPageWidget> {
  ///  Local state fields for this page.

  EmpresasAepRow? docAEPLocal;

  List<String> listaUsuariosAutorizados = [];
  void addToListaUsuariosAutorizados(String item) =>
      listaUsuariosAutorizados.add(item);
  void removeFromListaUsuariosAutorizados(String item) =>
      listaUsuariosAutorizados.remove(item);
  void removeAtIndexFromListaUsuariosAutorizados(int index) =>
      listaUsuariosAutorizados.removeAt(index);
  void insertAtIndexInListaUsuariosAutorizados(int index, String item) =>
      listaUsuariosAutorizados.insert(index, item);
  void updateListaUsuariosAutorizadosAtIndex(
          int index, Function(String) updateFn) =>
      listaUsuariosAutorizados[index] =
          updateFn(listaUsuariosAutorizados[index]);

  List<String> listaGruposGHE = [];
  void addToListaGruposGHE(String item) => listaGruposGHE.add(item);
  void removeFromListaGruposGHE(String item) => listaGruposGHE.remove(item);
  void removeAtIndexFromListaGruposGHE(int index) =>
      listaGruposGHE.removeAt(index);
  void insertAtIndexInListaGruposGHE(int index, String item) =>
      listaGruposGHE.insert(index, item);
  void updateListaGruposGHEAtIndex(int index, Function(String) updateFn) =>
      listaGruposGHE[index] = updateFn(listaGruposGHE[index]);

  ///  State fields for stateful widgets in this page.

  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel;
  // State field(s) for tfTitulo widget.
  FocusNode? tfTituloFocusNode;
  TextEditingController? tfTituloTextController;
  String? Function(BuildContext, String?)? tfTituloTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for tfConclusao widget.
  FocusNode? tfConclusaoFocusNode;
  TextEditingController? tfConclusaoTextController;
  String? Function(BuildContext, String?)? tfConclusaoTextControllerValidator;
  // State field(s) for tfDataRealizacao widget.
  FocusNode? tfDataRealizacaoFocusNode;
  TextEditingController? tfDataRealizacaoTextController;
  late MaskTextInputFormatter tfDataRealizacaoMask;
  String? Function(BuildContext, String?)?
      tfDataRealizacaoTextControllerValidator;
  // State field(s) for tfDataInspencao widget.
  FocusNode? tfDataInspencaoFocusNode;
  TextEditingController? tfDataInspencaoTextController;
  late MaskTextInputFormatter tfDataInspencaoMask;
  String? Function(BuildContext, String?)?
      tfDataInspencaoTextControllerValidator;
  // State field(s) for tfDataRevisao widget.
  FocusNode? tfDataRevisaoFocusNode;
  TextEditingController? tfDataRevisaoTextController;
  late MaskTextInputFormatter tfDataRevisaoMask;
  String? Function(BuildContext, String?)? tfDataRevisaoTextControllerValidator;
  // State field(s) for tfDataEncerramento widget.
  FocusNode? tfDataEncerramentoFocusNode;
  TextEditingController? tfDataEncerramentoTextController;
  late MaskTextInputFormatter tfDataEncerramentoMask;
  String? Function(BuildContext, String?)?
      tfDataEncerramentoTextControllerValidator;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasAepRow>? docAEPAtualizada;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  EmpresasAepRow? docNovaAEP;

  @override
  void initState(BuildContext context) {
    appBarTopoModel = createModel(context, () => AppBarTopoModel());
  }

  @override
  void dispose() {
    appBarTopoModel.dispose();
    tfTituloFocusNode?.dispose();
    tfTituloTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    tfConclusaoFocusNode?.dispose();
    tfConclusaoTextController?.dispose();

    tfDataRealizacaoFocusNode?.dispose();
    tfDataRealizacaoTextController?.dispose();

    tfDataInspencaoFocusNode?.dispose();
    tfDataInspencaoTextController?.dispose();

    tfDataRevisaoFocusNode?.dispose();
    tfDataRevisaoTextController?.dispose();

    tfDataEncerramentoFocusNode?.dispose();
    tfDataEncerramentoTextController?.dispose();
  }
}
