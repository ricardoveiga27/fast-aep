import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/upload_image/upload_image_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'template_bloco_form_page_widget.dart' show TemplateBlocoFormPageWidget;
import 'package:flutter/material.dart';

class TemplateBlocoFormPageModel
    extends FlutterFlowModel<TemplateBlocoFormPageWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? fotoEnviada;

  AmbientesTemplatesBlocosRow? docTemplateBlocoLocal;

  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for ddTipo widget.
  String? ddTipoValue;
  FormFieldController<String>? ddTipoValueController;
  // State field(s) for ddLocalPosicao widget.
  String? ddLocalPosicaoValue;
  FormFieldController<String>? ddLocalPosicaoValueController;
  // State field(s) for tfTitulo widget.
  FocusNode? tfTituloFocusNode;
  TextEditingController? tfTituloTextController;
  String? Function(BuildContext, String?)? tfTituloTextControllerValidator;
  // State field(s) for tfConteudo widget.
  FocusNode? tfConteudoFocusNode;
  TextEditingController? tfConteudoTextController;
  String? Function(BuildContext, String?)? tfConteudoTextControllerValidator;
  // Model for upload_image.
  late UploadImageModel uploadImageModel;
  // State field(s) for tfOrdem widget.
  FocusNode? tfOrdemFocusNode;
  TextEditingController? tfOrdemTextController;
  String? Function(BuildContext, String?)? tfOrdemTextControllerValidator;
  // State field(s) for checkBloqueado widget.
  bool? checkBloqueadoValue;
  bool isDataUploading_uploadDataX6t = false;
  FFUploadedFile uploadedLocalFile_uploadDataX6t =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataX6t = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<AmbientesTemplatesBlocosRow>? docTemplateBlocoAtualizado;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesTemplatesBlocosRow? docTemplateBlocoCriado;

  @override
  void initState(BuildContext context) {
    uploadImageModel = createModel(context, () => UploadImageModel());
  }

  @override
  void dispose() {
    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    tfTituloFocusNode?.dispose();
    tfTituloTextController?.dispose();

    tfConteudoFocusNode?.dispose();
    tfConteudoTextController?.dispose();

    uploadImageModel.dispose();
    tfOrdemFocusNode?.dispose();
    tfOrdemTextController?.dispose();
  }
}
