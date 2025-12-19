import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagamento_view_page_widget.dart' show PagamentoViewPageWidget;
import 'package:flutter/material.dart';

class PagamentoViewPageModel extends FlutterFlowModel<PagamentoViewPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNomeAmbiente widget.
  FocusNode? tfNomeAmbienteFocusNode;
  TextEditingController? tfNomeAmbienteTextController;
  String? Function(BuildContext, String?)?
      tfNomeAmbienteTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeAmbienteFocusNode?.dispose();
    tfNomeAmbienteTextController?.dispose();
  }
}
