import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/selecionar_icone/selecionar_icone_widget.dart';
import '/fast_a_e_p/componentes/upload_image/upload_image_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'empresa_form_page_widget.dart' show EmpresaFormPageWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EmpresaFormPageModel extends FlutterFlowModel<EmpresaFormPageWidget> {
  ///  Local state fields for this page.

  EmpresasRow? docEmpresaLocal;

  ///  State fields for stateful widgets in this page.

  // State field(s) for tfNomeEmpresa widget.
  FocusNode? tfNomeEmpresaFocusNode;
  TextEditingController? tfNomeEmpresaTextController;
  String? Function(BuildContext, String?)? tfNomeEmpresaTextControllerValidator;
  // State field(s) for tfNomeFantasia widget.
  FocusNode? tfNomeFantasiaFocusNode;
  TextEditingController? tfNomeFantasiaTextController;
  String? Function(BuildContext, String?)?
      tfNomeFantasiaTextControllerValidator;
  // State field(s) for tfCodigoCNAE widget.
  FocusNode? tfCodigoCNAEFocusNode;
  TextEditingController? tfCodigoCNAETextController;
  String? Function(BuildContext, String?)? tfCodigoCNAETextControllerValidator;
  // State field(s) for tfDescricaoCNAE widget.
  FocusNode? tfDescricaoCNAEFocusNode;
  TextEditingController? tfDescricaoCNAETextController;
  String? Function(BuildContext, String?)?
      tfDescricaoCNAETextControllerValidator;
  // State field(s) for tfCNPJ widget.
  FocusNode? tfCNPJFocusNode;
  TextEditingController? tfCNPJTextController;
  late MaskTextInputFormatter tfCNPJMask;
  String? Function(BuildContext, String?)? tfCNPJTextControllerValidator;
  // State field(s) for tfResponsavelNome widget.
  FocusNode? tfResponsavelNomeFocusNode;
  TextEditingController? tfResponsavelNomeTextController;
  String? Function(BuildContext, String?)?
      tfResponsavelNomeTextControllerValidator;
  // State field(s) for tfTelefone widget.
  FocusNode? tfTelefoneFocusNode;
  TextEditingController? tfTelefoneTextController;
  late MaskTextInputFormatter tfTelefoneMask;
  String? Function(BuildContext, String?)? tfTelefoneTextControllerValidator;
  // State field(s) for tfEmail widget.
  FocusNode? tfEmailFocusNode;
  TextEditingController? tfEmailTextController;
  String? Function(BuildContext, String?)? tfEmailTextControllerValidator;
  // State field(s) for tfCEP widget.
  FocusNode? tfCEPFocusNode;
  TextEditingController? tfCEPTextController;
  late MaskTextInputFormatter tfCEPMask;
  String? Function(BuildContext, String?)? tfCEPTextControllerValidator;
  // State field(s) for tfEndereco widget.
  FocusNode? tfEnderecoFocusNode;
  TextEditingController? tfEnderecoTextController;
  String? Function(BuildContext, String?)? tfEnderecoTextControllerValidator;
  // State field(s) for tfCidade widget.
  FocusNode? tfCidadeFocusNode;
  TextEditingController? tfCidadeTextController;
  String? Function(BuildContext, String?)? tfCidadeTextControllerValidator;
  // State field(s) for ddUF widget.
  String? ddUFValue;
  FormFieldController<String>? ddUFValueController;
  // Model for upload_image.
  late UploadImageModel uploadImageModel;
  // Model for Selecionar_Icone component.
  late SelecionarIconeModel selecionarIconeModel;
  bool isDataUploading_uploadDataJwi222 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJwi222 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJwi222 = '';

  // Stores action output result for [Custom Action - validDocumento] action in Button widget.
  bool? cnpJValido;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasRow>? cnpjJaExisteCadastrado;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<EmpresasRow>? docEmpresaConsultaCNPJ;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasRow>? docEmpresaAtualizada;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  EmpresasRow? docNovaEmpresa;

  @override
  void initState(BuildContext context) {
    uploadImageModel = createModel(context, () => UploadImageModel());
    selecionarIconeModel = createModel(context, () => SelecionarIconeModel());
  }

  @override
  void dispose() {
    tfNomeEmpresaFocusNode?.dispose();
    tfNomeEmpresaTextController?.dispose();

    tfNomeFantasiaFocusNode?.dispose();
    tfNomeFantasiaTextController?.dispose();

    tfCodigoCNAEFocusNode?.dispose();
    tfCodigoCNAETextController?.dispose();

    tfDescricaoCNAEFocusNode?.dispose();
    tfDescricaoCNAETextController?.dispose();

    tfCNPJFocusNode?.dispose();
    tfCNPJTextController?.dispose();

    tfResponsavelNomeFocusNode?.dispose();
    tfResponsavelNomeTextController?.dispose();

    tfTelefoneFocusNode?.dispose();
    tfTelefoneTextController?.dispose();

    tfEmailFocusNode?.dispose();
    tfEmailTextController?.dispose();

    tfCEPFocusNode?.dispose();
    tfCEPTextController?.dispose();

    tfEnderecoFocusNode?.dispose();
    tfEnderecoTextController?.dispose();

    tfCidadeFocusNode?.dispose();
    tfCidadeTextController?.dispose();

    uploadImageModel.dispose();
    selecionarIconeModel.dispose();
  }
}
