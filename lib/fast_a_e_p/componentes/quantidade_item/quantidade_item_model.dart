import '/flutter_flow/flutter_flow_util.dart';
import 'quantidade_item_widget.dart' show QuantidadeItemWidget;
import 'package:flutter/material.dart';

class QuantidadeItemModel extends FlutterFlowModel<QuantidadeItemWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for tfValor widget.
  FocusNode? tfValorFocusNode;
  TextEditingController? tfValorTextController;
  String? Function(BuildContext, String?)? tfValorTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfValorFocusNode?.dispose();
    tfValorTextController?.dispose();
  }
}
