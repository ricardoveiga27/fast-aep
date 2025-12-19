import '/flutter_flow/flutter_flow_util.dart';
import 'usuario_editar_widget.dart' show UsuarioEditarWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class UsuarioEditarModel extends FlutterFlowModel<UsuarioEditarWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadData66n = false;
  FFUploadedFile uploadedLocalFile_uploadData66n =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData66n = '';

  // State field(s) for tfNomeCompleto widget.
  FocusNode? tfNomeCompletoFocusNode;
  TextEditingController? tfNomeCompletoTextController;
  String? Function(BuildContext, String?)?
      tfNomeCompletoTextControllerValidator;
  // State field(s) for tfPhone widget.
  FocusNode? tfPhoneFocusNode;
  TextEditingController? tfPhoneTextController;
  late MaskTextInputFormatter tfPhoneMask;
  String? Function(BuildContext, String?)? tfPhoneTextControllerValidator;
  // State field(s) for tfCPF widget.
  FocusNode? tfCPFFocusNode;
  TextEditingController? tfCPFTextController;
  late MaskTextInputFormatter tfCPFMask;
  String? Function(BuildContext, String?)? tfCPFTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeCompletoFocusNode?.dispose();
    tfNomeCompletoTextController?.dispose();

    tfPhoneFocusNode?.dispose();
    tfPhoneTextController?.dispose();

    tfCPFFocusNode?.dispose();
    tfCPFTextController?.dispose();
  }
}
