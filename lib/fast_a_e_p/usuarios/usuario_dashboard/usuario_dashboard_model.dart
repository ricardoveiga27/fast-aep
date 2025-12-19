import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'usuario_dashboard_widget.dart' show UsuarioDashboardWidget;
import 'package:flutter/material.dart';

class UsuarioDashboardModel extends FlutterFlowModel<UsuarioDashboardWidget> {
  ///  Local state fields for this page.

  bool showQrCode = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesRow>? docAmbiente;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
