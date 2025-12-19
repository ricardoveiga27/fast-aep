import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'ambientes_list_page_d_e_s_a_t_i_v_a_d_o_widget.dart'
    show AmbientesListPageDESATIVADOWidget;
import 'package:flutter/material.dart';

class AmbientesListPageDESATIVADOModel
    extends FlutterFlowModel<AmbientesListPageDESATIVADOWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
