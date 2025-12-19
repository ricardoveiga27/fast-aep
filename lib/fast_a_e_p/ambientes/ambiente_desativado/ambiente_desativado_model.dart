import '/components/assinatura_renovar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ambiente_desativado_widget.dart' show AmbienteDesativadoWidget;
import 'package:flutter/material.dart';

class AmbienteDesativadoModel
    extends FlutterFlowModel<AmbienteDesativadoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Assinatura_Renovar component.
  late AssinaturaRenovarModel assinaturaRenovarModel;

  @override
  void initState(BuildContext context) {
    assinaturaRenovarModel =
        createModel(context, () => AssinaturaRenovarModel());
  }

  @override
  void dispose() {
    assinaturaRenovarModel.dispose();
  }
}
