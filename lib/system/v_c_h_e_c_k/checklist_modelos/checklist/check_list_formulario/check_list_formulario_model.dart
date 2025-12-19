import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/system/v_c_h_e_c_k/checklist_modelos/checklist/check_list_pergunta/check_list_pergunta_widget.dart';
import 'check_list_formulario_widget.dart' show CheckListFormularioWidget;
import 'package:flutter/material.dart';

class CheckListFormularioModel
    extends FlutterFlowModel<CheckListFormularioWidget> {
  ///  Local state fields for this component.

  CheckListModelStruct? checkListLocalFormulario;
  void updateCheckListLocalFormularioStruct(
      Function(CheckListModelStruct) updateFn) {
    updateFn(checkListLocalFormulario ??= CheckListModelStruct());
  }

  int index = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for CheckListPergunta component.
  late CheckListPerguntaModel checkListPerguntaModel;
  // Stores action output result for [Bottom Sheet - novaAssinatura] action in IconButton widget.
  AssinaturaUserStruct? assinaturaPreenchida;
  // Stores action output result for [Custom Action - gerarRelatorioCheckList] action in btContinuar widget.
  FFUploadedFile? arquivoPDF;
  bool isDataUploading_uploadDataTdn = false;
  FFUploadedFile uploadedLocalFile_uploadDataTdn =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataTdn = '';

  @override
  void initState(BuildContext context) {
    checkListPerguntaModel =
        createModel(context, () => CheckListPerguntaModel());
  }

  @override
  void dispose() {
    checkListPerguntaModel.dispose();
  }
}
