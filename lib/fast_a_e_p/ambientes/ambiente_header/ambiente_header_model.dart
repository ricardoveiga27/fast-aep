import '/backend/supabase/supabase.dart';
import '/components/usuario_painel_info_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ambiente_header_widget.dart' show AmbienteHeaderWidget;
import 'package:flutter/material.dart';

class AmbienteHeaderModel extends FlutterFlowModel<AmbienteHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<AmbientesRow>? docAmbienteEditar;
  // Model for Usuario_Painel_Info component.
  late UsuarioPainelInfoModel usuarioPainelInfoModel;

  @override
  void initState(BuildContext context) {
    usuarioPainelInfoModel =
        createModel(context, () => UsuarioPainelInfoModel());
  }

  @override
  void dispose() {
    usuarioPainelInfoModel.dispose();
  }
}
