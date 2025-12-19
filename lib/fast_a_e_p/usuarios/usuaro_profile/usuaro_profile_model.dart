import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'usuaro_profile_widget.dart' show UsuaroProfileWidget;
import 'package:flutter/material.dart';

class UsuaroProfileModel extends FlutterFlowModel<UsuaroProfileWidget> {
  ///  Local state fields for this page.

  AmbientesRow? docAmbiente;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in UsuaroProfile widget.
  List<AmbientesRow>? docAmbienteCarregado;
  // Stores action output result for [Backend Call - Query Rows] action in contentView_1 widget.
  List<AmbientesAutorizadosRow>? docUsuarioAutorizadoAmbeinte;
  bool verificacaoDigital = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
