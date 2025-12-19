import '/fast_a_e_p/componentes/selecionar_icone/selecionar_icone_widget.dart';
import '/fast_a_e_p/componentes/upload_icone/upload_icone_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'risco_ergonomico_form_page_widget.dart'
    show RiscoErgonomicoFormPageWidget;
import 'package:flutter/material.dart';

class RiscoErgonomicoFormPageModel
    extends FlutterFlowModel<RiscoErgonomicoFormPageWidget> {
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
  // State field(s) for ddGrupo widget.
  String? ddGrupoValue;
  FormFieldController<String>? ddGrupoValueController;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for tfConsequencia widget.
  FocusNode? tfConsequenciaFocusNode;
  TextEditingController? tfConsequenciaTextController;
  String? Function(BuildContext, String?)?
      tfConsequenciaTextControllerValidator;
  // Model for Selecionar_Icone component.
  late SelecionarIconeModel selecionarIconeModel;
  // Model for Upload_Icone component.
  late UploadIconeModel uploadIconeModel;
  bool isDataUploading_uploadDataJwi1 = false;
  FFUploadedFile uploadedLocalFile_uploadDataJwi1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataJwi1 = '';

  @override
  void initState(BuildContext context) {
    selecionarIconeModel = createModel(context, () => SelecionarIconeModel());
    uploadIconeModel = createModel(context, () => UploadIconeModel());
  }

  @override
  void dispose() {
    tfNomeRiscoFocusNode?.dispose();
    tfNomeRiscoTextController?.dispose();

    tfCodigoRiscoFocusNode?.dispose();
    tfCodigoRiscoTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    tfConsequenciaFocusNode?.dispose();
    tfConsequenciaTextController?.dispose();

    selecionarIconeModel.dispose();
    uploadIconeModel.dispose();
  }
}
