import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/system/v_c_h_e_c_k/checklist_modelos/checklist/check_list_pergunta/check_list_pergunta_widget.dart';
import '/index.dart';
import 'modelos_editar_widget.dart' show ModelosEditarWidget;
import 'package:flutter/material.dart';

class ModelosEditarModel extends FlutterFlowModel<ModelosEditarWidget> {
  ///  Local state fields for this page.

  CheckListModelStruct? modeloLocal;
  void updateModeloLocalStruct(Function(CheckListModelStruct) updateFn) {
    updateFn(modeloLocal ??= CheckListModelStruct());
  }

  bool refreshList = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for checkPublic widget.
  bool? checkPublicValue;
  // Model for CheckListPergunta component.
  late CheckListPerguntaModel checkListPerguntaModel;
  InstantTimer? instantTimer;

  @override
  void initState(BuildContext context) {
    checkListPerguntaModel =
        createModel(context, () => CheckListPerguntaModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    checkListPerguntaModel.dispose();
    instantTimer?.cancel();
  }
}
