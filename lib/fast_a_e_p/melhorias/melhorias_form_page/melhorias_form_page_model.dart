import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/selecionar_icone/selecionar_icone_widget.dart';
import '/fast_a_e_p/componentes/upload_image/upload_image_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'melhorias_form_page_widget.dart' show MelhoriasFormPageWidget;
import 'package:flutter/material.dart';

class MelhoriasFormPageModel extends FlutterFlowModel<MelhoriasFormPageWidget> {
  ///  Local state fields for this page.

  AmbientesMelhoriasRow? docMelhoriaLocal;

  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNomeRisco widget.
  FocusNode? tfNomeRiscoFocusNode;
  TextEditingController? tfNomeRiscoTextController;
  String? Function(BuildContext, String?)? tfNomeRiscoTextControllerValidator;
  // State field(s) for ccEscopo widget.
  FormFieldController<List<String>>? ccEscopoValueController;
  String? get ccEscopoValue => ccEscopoValueController?.value?.firstOrNull;
  set ccEscopoValue(String? val) =>
      ccEscopoValueController?.value = val != null ? [val] : [];
  // State field(s) for tfCodigoRisco widget.
  FocusNode? tfCodigoRiscoFocusNode;
  TextEditingController? tfCodigoRiscoTextController;
  String? Function(BuildContext, String?)? tfCodigoRiscoTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // Model for upload_image.
  late UploadImageModel uploadImageModel;
  // Model for Selecionar_Icone component.
  late SelecionarIconeModel selecionarIconeModel;
  bool isDataUploading_uploadDataJwi2212221 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJwi2212221 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJwi2212221 = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<AmbientesMelhoriasRow>? docMelhoriasAtualizadas;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesMelhoriasRow? docNovaMelhoria;

  @override
  void initState(BuildContext context) {
    uploadImageModel = createModel(context, () => UploadImageModel());
    selecionarIconeModel = createModel(context, () => SelecionarIconeModel());
  }

  @override
  void dispose() {
    tfNomeRiscoFocusNode?.dispose();
    tfNomeRiscoTextController?.dispose();

    tfCodigoRiscoFocusNode?.dispose();
    tfCodigoRiscoTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    uploadImageModel.dispose();
    selecionarIconeModel.dispose();
  }
}
