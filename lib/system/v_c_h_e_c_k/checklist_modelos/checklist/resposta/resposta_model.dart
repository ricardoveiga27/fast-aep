import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'resposta_widget.dart' show RespostaWidget;
import 'package:flutter/material.dart';

class RespostaModel extends FlutterFlowModel<RespostaWidget> {
  ///  Local state fields for this component.

  RespostaModelStruct? respostaLocal;
  void updateRespostaLocalStruct(Function(RespostaModelStruct) updateFn) {
    updateFn(respostaLocal ??= RespostaModelStruct());
  }

  ///  State fields for stateful widgets in this component.

  // State field(s) for tfResposta widget.
  FocusNode? tfRespostaFocusNode;
  TextEditingController? tfRespostaTextController;
  String? Function(BuildContext, String?)? tfRespostaTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfRespostaFocusNode?.dispose();
    tfRespostaTextController?.dispose();
  }
}
