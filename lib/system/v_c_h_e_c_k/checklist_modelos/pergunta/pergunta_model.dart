import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/system/v_c_h_e_c_k/checklist_modelos/checklist/respsota_choice/respsota_choice_widget.dart';
import 'pergunta_widget.dart' show PerguntaWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class PerguntaModel extends FlutterFlowModel<PerguntaWidget> {
  ///  Local state fields for this component.

  PerguntaModelStruct? perguntaLocal;
  void updatePerguntaLocalStruct(Function(PerguntaModelStruct) updateFn) {
    updateFn(perguntaLocal ??= PerguntaModelStruct());
  }

  bool editar = false;

  bool commentar = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for tfPergunta widget.
  FocusNode? tfPerguntaFocusNode;
  TextEditingController? tfPerguntaTextController;
  String? Function(BuildContext, String?)? tfPerguntaTextControllerValidator;
  // State field(s) for ddTipoRespota widget.
  int? ddTipoRespotaValue;
  FormFieldController<int>? ddTipoRespotaValueController;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  // Model for respsota_choice component.
  late RespsotaChoiceModel respsotaChoiceModel;
  bool isDataUploading_uploadDataJ292 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJ292 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJ292 = '';

  // State field(s) for tfComentario widget.
  FocusNode? tfComentarioFocusNode;
  TextEditingController? tfComentarioTextController;
  String? Function(BuildContext, String?)? tfComentarioTextControllerValidator;
  bool isDataUploading_uploadDataJ2923gg = false;
  FFUploadedFile uploadedLocalFile_uploadDataJ2923gg =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJ2923gg = '';

  // State field(s) for tfResposta widget.
  FocusNode? tfRespostaFocusNode;
  TextEditingController? tfRespostaTextController;
  String? Function(BuildContext, String?)? tfRespostaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    respsotaChoiceModel = createModel(context, () => RespsotaChoiceModel());
  }

  @override
  void dispose() {
    tfPerguntaFocusNode?.dispose();
    tfPerguntaTextController?.dispose();

    expandableExpandableController.dispose();
    respsotaChoiceModel.dispose();
    tfComentarioFocusNode?.dispose();
    tfComentarioTextController?.dispose();

    tfRespostaFocusNode?.dispose();
    tfRespostaTextController?.dispose();
  }
}
