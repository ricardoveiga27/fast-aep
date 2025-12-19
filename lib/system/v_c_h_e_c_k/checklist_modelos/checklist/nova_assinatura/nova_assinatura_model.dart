import '/flutter_flow/flutter_flow_util.dart';
import 'nova_assinatura_widget.dart' show NovaAssinaturaWidget;
import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

class NovaAssinaturaModel extends FlutterFlowModel<NovaAssinaturaWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for tfNomeCompleto widget.
  FocusNode? tfNomeCompletoFocusNode;
  TextEditingController? tfNomeCompletoTextController;
  String? Function(BuildContext, String?)?
      tfNomeCompletoTextControllerValidator;
  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for Signature widget.
  SignatureController? signatureController;
  String uploadedSignatureUrl = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeCompletoFocusNode?.dispose();
    tfNomeCompletoTextController?.dispose();

    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    signatureController?.dispose();
  }
}
