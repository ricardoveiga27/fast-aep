import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'analises_list_page_widget.dart' show AnalisesListPageWidget;
import 'package:flutter/material.dart';

class AnalisesListPageModel extends FlutterFlowModel<AnalisesListPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<EmpresasRow>? docEmpresa;
  // Stores action output result for [Backend Call - Query Rows] action in Container widget.
  List<EmpresasAepRow>? docAEP;

  @override
  void initState(BuildContext context) {
    ambienteHeaderModel = createModel(context, () => AmbienteHeaderModel());
  }

  @override
  void dispose() {
    ambienteHeaderModel.dispose();
  }
}
