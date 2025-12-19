import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'modelos_adicionar_widget.dart' show ModelosAdicionarWidget;
import 'package:flutter/material.dart';

class ModelosAdicionarModel extends FlutterFlowModel<ModelosAdicionarWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for checkPublic widget.
  bool? checkPublicValue;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChecklistModelosRecord? modeloCriado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();
  }
}
