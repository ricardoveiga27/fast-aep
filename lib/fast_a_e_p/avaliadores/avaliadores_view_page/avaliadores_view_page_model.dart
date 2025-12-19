import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'avaliadores_view_page_widget.dart' show AvaliadoresViewPageWidget;
import 'package:flutter/material.dart';

class AvaliadoresViewPageModel
    extends FlutterFlowModel<AvaliadoresViewPageWidget> {
  ///  Local state fields for this page.

  AmbientesRow? docAmbienteUsuarioLocal;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in AvaliadoresViewPage widget.
  List<AmbientesRow>? docAmbienteUsuario;
  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for tfConselhoClasse widget.
  FocusNode? tfConselhoClasseFocusNode;
  TextEditingController? tfConselhoClasseTextController;
  String? Function(BuildContext, String?)?
      tfConselhoClasseTextControllerValidator;
  // State field(s) for tfConselhoNumero widget.
  FocusNode? tfConselhoNumeroFocusNode;
  TextEditingController? tfConselhoNumeroTextController;
  String? Function(BuildContext, String?)?
      tfConselhoNumeroTextControllerValidator;
  // State field(s) for tfTitulo widget.
  FocusNode? tfTituloFocusNode;
  TextEditingController? tfTituloTextController;
  String? Function(BuildContext, String?)? tfTituloTextControllerValidator;
  // Stores action output result for [Backend Call - Update Row(s)] action in btSalvarProfissional widget.
  List<AmbientesAutorizadosRow>? docAvaliadorAtualizaod;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    tfConselhoClasseFocusNode?.dispose();
    tfConselhoClasseTextController?.dispose();

    tfConselhoNumeroFocusNode?.dispose();
    tfConselhoNumeroTextController?.dispose();

    tfTituloFocusNode?.dispose();
    tfTituloTextController?.dispose();
  }
}
