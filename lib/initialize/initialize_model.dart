import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/button_exit_app/button_exit_app_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'initialize_widget.dart' show InitializeWidget;
import 'package:flutter/material.dart';

class InitializeModel extends FlutterFlowModel<InitializeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getCurrentUserLocal] action in initialize widget.
  String? usuarioSupabase;
  // Stores action output result for [Backend Call - Query Rows] action in initialize widget.
  List<UsuariosRow>? docUsuarioSupabase;
  // Stores action output result for [Backend Call - Query Rows] action in initialize widget.
  List<AmbientesRow>? docAmbientePageLoad;
  // Stores action output result for [Backend Call - Query Rows] action in initialize widget.
  List<UsuariosRow>? docUsuarioCarregado;
  // Stores action output result for [Backend Call - Query Rows] action in initialize widget.
  List<VwEmpresasAepPdfSizePorAmbienteRow>? totalStorage;
  // Stores action output result for [Backend Call - Query Rows] action in initialize widget.
  List<UsuariosRow>? docUsuarioAmbienteVazio;
  // Model for Button_Exit_App component.
  late ButtonExitAppModel buttonExitAppModel;

  @override
  void initState(BuildContext context) {
    buttonExitAppModel = createModel(context, () => ButtonExitAppModel());
  }

  @override
  void dispose() {
    buttonExitAppModel.dispose();
  }
}
