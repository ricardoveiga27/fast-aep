import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'check_list_pergunta_widget.dart' show CheckListPerguntaWidget;
import 'package:flutter/material.dart';

class CheckListPerguntaModel extends FlutterFlowModel<CheckListPerguntaWidget> {
  ///  Local state fields for this component.

  CheckListModelStruct? checkListLocalPergunta;
  void updateCheckListLocalPerguntaStruct(
      Function(CheckListModelStruct) updateFn) {
    updateFn(checkListLocalPergunta ??= CheckListModelStruct());
  }

  bool onTerminate = false;

  PerguntaModelStruct? perguntaTemp;
  void updatePerguntaTempStruct(Function(PerguntaModelStruct) updateFn) {
    updateFn(perguntaTemp ??= PerguntaModelStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
