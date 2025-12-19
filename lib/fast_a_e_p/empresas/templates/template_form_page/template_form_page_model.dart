import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'template_form_page_widget.dart' show TemplateFormPageWidget;
import 'package:flutter/material.dart';

class TemplateFormPageModel extends FlutterFlowModel<TemplateFormPageWidget> {
  ///  Local state fields for this page.

  AmbientesTemplatesRow? docTemplateLocal;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for tfNome widget.
  FocusNode? tfNomeFocusNode;
  TextEditingController? tfNomeTextController;
  String? Function(BuildContext, String?)? tfNomeTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for tfCapaTexto widget.
  FocusNode? tfCapaTextoFocusNode;
  TextEditingController? tfCapaTextoTextController;
  String? Function(BuildContext, String?)? tfCapaTextoTextControllerValidator;
  // State field(s) for tfCabecalho widget.
  FocusNode? tfCabecalhoFocusNode1;
  TextEditingController? tfCabecalhoTextController1;
  String? Function(BuildContext, String?)? tfCabecalhoTextController1Validator;
  // State field(s) for tfCabecalho widget.
  FocusNode? tfCabecalhoFocusNode2;
  TextEditingController? tfCabecalhoTextController2;
  String? Function(BuildContext, String?)? tfCabecalhoTextController2Validator;
  // State field(s) for checkExibirData widget.
  bool? checkExibirDataValue;
  // State field(s) for checkPaginaNumero widget.
  bool? checkPaginaNumeroValue;
  // State field(s) for checkAssinatura widget.
  bool? checkAssinaturaValue;
  // State field(s) for checkPadrao widget.
  bool? checkPadraoValue;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<AmbientesTemplatesRow>? docTemplateAtualizado;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesTemplatesRow? docTemplateCriado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfNomeFocusNode?.dispose();
    tfNomeTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    tfCapaTextoFocusNode?.dispose();
    tfCapaTextoTextController?.dispose();

    tfCabecalhoFocusNode1?.dispose();
    tfCabecalhoTextController1?.dispose();

    tfCabecalhoFocusNode2?.dispose();
    tfCabecalhoTextController2?.dispose();
  }
}
