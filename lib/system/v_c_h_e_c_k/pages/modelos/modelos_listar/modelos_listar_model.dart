import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'modelos_listar_widget.dart' show ModelosListarWidget;
import 'package:flutter/material.dart';

class ModelosListarModel extends FlutterFlowModel<ModelosListarWidget> {
  ///  Local state fields for this page.

  CheckListModelStruct? modeloSelecionado;
  void updateModeloSelecionadoStruct(Function(CheckListModelStruct) updateFn) {
    updateFn(modeloSelecionado ??= CheckListModelStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
