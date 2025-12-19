import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'equipes_list_page_widget.dart' show EquipesListPageWidget;
import 'package:flutter/material.dart';

class EquipesListPageModel extends FlutterFlowModel<EquipesListPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel;
  // State field(s) for tfEmail widget.
  FocusNode? tfEmailFocusNode;
  TextEditingController? tfEmailTextController;
  String? Function(BuildContext, String?)? tfEmailTextControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesAutorizadosRow>? emailExiste;

  @override
  void initState(BuildContext context) {
    ambienteHeaderModel = createModel(context, () => AmbienteHeaderModel());
  }

  @override
  void dispose() {
    ambienteHeaderModel.dispose();
    tfEmailFocusNode?.dispose();
    tfEmailTextController?.dispose();
  }
}
