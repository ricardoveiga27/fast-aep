import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/upload_image/upload_image_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'avaliadores_form_page_widget.dart' show AvaliadoresFormPageWidget;
import 'package:flutter/material.dart';

class AvaliadoresFormPageModel
    extends FlutterFlowModel<AvaliadoresFormPageWidget> {
  ///  Local state fields for this page.

  AmbientesAutorizadosRow? docAvaliadorLocal;

  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNomeAvaliador widget.
  FocusNode? tfNomeAvaliadorFocusNode;
  TextEditingController? tfNomeAvaliadorTextController;
  String? Function(BuildContext, String?)?
      tfNomeAvaliadorTextControllerValidator;
  // State field(s) for tfEmailAvaliador widget.
  FocusNode? tfEmailAvaliadorFocusNode;
  TextEditingController? tfEmailAvaliadorTextController;
  String? Function(BuildContext, String?)?
      tfEmailAvaliadorTextControllerValidator;
  // State field(s) for tfConselhoClass widget.
  FocusNode? tfConselhoClassFocusNode;
  TextEditingController? tfConselhoClassTextController;
  String? Function(BuildContext, String?)?
      tfConselhoClassTextControllerValidator;
  // State field(s) for tfNumeroConselho widget.
  FocusNode? tfNumeroConselhoFocusNode;
  TextEditingController? tfNumeroConselhoTextController;
  String? Function(BuildContext, String?)?
      tfNumeroConselhoTextControllerValidator;
  // State field(s) for tfDescricaoAvaliador widget.
  FocusNode? tfDescricaoAvaliadorFocusNode;
  TextEditingController? tfDescricaoAvaliadorTextController;
  String? Function(BuildContext, String?)?
      tfDescricaoAvaliadorTextControllerValidator;
  // Model for upload_image.
  late UploadImageModel uploadImageModel;
  // State field(s) for ddSatusAvalaidor widget.
  String? ddSatusAvalaidorValue;
  FormFieldController<String>? ddSatusAvalaidorValueController;
  bool isDataUploading_uploadDataJwi2212 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJwi2212 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJwi2212 = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<AmbientesAutorizadosRow>? docMelhoriasAtualizadas;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesAutorizadosRow>? checkEmailExisteAvalaidores;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesAutorizadosRow? docNovaMelhoria;

  @override
  void initState(BuildContext context) {
    uploadImageModel = createModel(context, () => UploadImageModel());
  }

  @override
  void dispose() {
    tfNomeAvaliadorFocusNode?.dispose();
    tfNomeAvaliadorTextController?.dispose();

    tfEmailAvaliadorFocusNode?.dispose();
    tfEmailAvaliadorTextController?.dispose();

    tfConselhoClassFocusNode?.dispose();
    tfConselhoClassTextController?.dispose();

    tfNumeroConselhoFocusNode?.dispose();
    tfNumeroConselhoTextController?.dispose();

    tfDescricaoAvaliadorFocusNode?.dispose();
    tfDescricaoAvaliadorTextController?.dispose();

    uploadImageModel.dispose();
  }
}
