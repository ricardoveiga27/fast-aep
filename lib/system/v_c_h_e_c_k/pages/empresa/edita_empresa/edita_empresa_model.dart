import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'edita_empresa_widget.dart' show EditaEmpresaWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EditaEmpresaModel extends FlutterFlowModel<EditaEmpresaWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in editaEmpresa widget.
  EmpresasRecord? docEmpresaLoad;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  bool isDataUploading_uploadDataS7b = false;
  FFUploadedFile uploadedLocalFile_uploadDataS7b =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataS7b = '';

  // State field(s) for tfRazaoSocial widget.
  FocusNode? tfRazaoSocialFocusNode;
  TextEditingController? tfRazaoSocialTextController;
  String? Function(BuildContext, String?)? tfRazaoSocialTextControllerValidator;
  // State field(s) for tfCNPJ widget.
  FocusNode? tfCNPJFocusNode;
  TextEditingController? tfCNPJTextController;
  late MaskTextInputFormatter tfCNPJMask;
  String? Function(BuildContext, String?)? tfCNPJTextControllerValidator;
  // State field(s) for tfEndereco widget.
  FocusNode? tfEnderecoFocusNode;
  TextEditingController? tfEnderecoTextController;
  String? Function(BuildContext, String?)? tfEnderecoTextControllerValidator;
  // State field(s) for tfTelefone widget.
  FocusNode? tfTelefoneFocusNode;
  TextEditingController? tfTelefoneTextController;
  late MaskTextInputFormatter tfTelefoneMask;
  String? Function(BuildContext, String?)? tfTelefoneTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for tfCidade widget.
  FocusNode? tfCidadeFocusNode;
  TextEditingController? tfCidadeTextController;
  String? Function(BuildContext, String?)? tfCidadeTextControllerValidator;
  // State field(s) for tfEstado widget.
  FocusNode? tfEstadoFocusNode;
  TextEditingController? tfEstadoTextController;
  String? Function(BuildContext, String?)? tfEstadoTextControllerValidator;
  // State field(s) for tfEmail widget.
  FocusNode? tfEmailFocusNode;
  TextEditingController? tfEmailTextController;
  String? Function(BuildContext, String?)? tfEmailTextControllerValidator;
  // State field(s) for tfSetorNome widget.
  FocusNode? tfSetorNomeFocusNode;
  TextEditingController? tfSetorNomeTextController;
  String? Function(BuildContext, String?)? tfSetorNomeTextControllerValidator;
  // State field(s) for tfSetorDescricao widget.
  FocusNode? tfSetorDescricaoFocusNode;
  TextEditingController? tfSetorDescricaoTextController;
  String? Function(BuildContext, String?)?
      tfSetorDescricaoTextControllerValidator;
  // Stores action output result for [Custom Action - newUUID] action in btSetorAdd widget.
  String? novoID;
  // Stores action output result for [Bottom Sheet - ListarUsuariosFirebase] action in IconButton widget.
  List<DocumentReference>? usuariosSelecioandos;
  // State field(s) for tfUsuarioEmail widget.
  FocusNode? tfUsuarioEmailFocusNode;
  TextEditingController? tfUsuarioEmailTextController;
  String? Function(BuildContext, String?)?
      tfUsuarioEmailTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in btSetorAdd widget.
  UsersRecord? usuarioEncontrado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    tfRazaoSocialFocusNode?.dispose();
    tfRazaoSocialTextController?.dispose();

    tfCNPJFocusNode?.dispose();
    tfCNPJTextController?.dispose();

    tfEnderecoFocusNode?.dispose();
    tfEnderecoTextController?.dispose();

    tfTelefoneFocusNode?.dispose();
    tfTelefoneTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController5?.dispose();

    tfCidadeFocusNode?.dispose();
    tfCidadeTextController?.dispose();

    tfEstadoFocusNode?.dispose();
    tfEstadoTextController?.dispose();

    tfEmailFocusNode?.dispose();
    tfEmailTextController?.dispose();

    tfSetorNomeFocusNode?.dispose();
    tfSetorNomeTextController?.dispose();

    tfSetorDescricaoFocusNode?.dispose();
    tfSetorDescricaoTextController?.dispose();

    tfUsuarioEmailFocusNode?.dispose();
    tfUsuarioEmailTextController?.dispose();
  }
}
