import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'plano_form_page_widget.dart' show PlanoFormPageWidget;
import 'package:flutter/material.dart';

class PlanoFormPageModel extends FlutterFlowModel<PlanoFormPageWidget> {
  ///  Local state fields for this page.

  bool pageVisible = false;

  List<String> listaBeneficios = [];
  void addToListaBeneficios(String item) => listaBeneficios.add(item);
  void removeFromListaBeneficios(String item) => listaBeneficios.remove(item);
  void removeAtIndexFromListaBeneficios(int index) =>
      listaBeneficios.removeAt(index);
  void insertAtIndexInListaBeneficios(int index, String item) =>
      listaBeneficios.insert(index, item);
  void updateListaBeneficiosAtIndex(int index, Function(String) updateFn) =>
      listaBeneficios[index] = updateFn(listaBeneficios[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getCurrentUserLocal] action in PlanoFormPage widget.
  String? usuarioSupabase;
  // State field(s) for checkStatus widget.
  bool? checkStatusValue;
  // State field(s) for checkPopular widget.
  bool? checkPopularValue;
  // State field(s) for tfOrder widget.
  FocusNode? tfOrderFocusNode;
  TextEditingController? tfOrderTextController;
  String? Function(BuildContext, String?)? tfOrderTextControllerValidator;
  // State field(s) for tfTituloPlano widget.
  FocusNode? tfTituloPlanoFocusNode;
  TextEditingController? tfTituloPlanoTextController;
  String? Function(BuildContext, String?)? tfTituloPlanoTextControllerValidator;
  // State field(s) for tfPrecoMensal widget.
  FocusNode? tfPrecoMensalFocusNode;
  TextEditingController? tfPrecoMensalTextController;
  String? Function(BuildContext, String?)? tfPrecoMensalTextControllerValidator;
  // State field(s) for tfPrecoAnual widget.
  FocusNode? tfPrecoAnualFocusNode;
  TextEditingController? tfPrecoAnualTextController;
  String? Function(BuildContext, String?)? tfPrecoAnualTextControllerValidator;
  // State field(s) for tfDescricao widget.
  FocusNode? tfDescricaoFocusNode;
  TextEditingController? tfDescricaoTextController;
  String? Function(BuildContext, String?)? tfDescricaoTextControllerValidator;
  // State field(s) for tfLimiteUsuarios widget.
  FocusNode? tfLimiteUsuariosFocusNode;
  TextEditingController? tfLimiteUsuariosTextController;
  String? Function(BuildContext, String?)?
      tfLimiteUsuariosTextControllerValidator;
  // State field(s) for tfLimiteEmpresas widget.
  FocusNode? tfLimiteEmpresasFocusNode1;
  TextEditingController? tfLimiteEmpresasTextController1;
  String? Function(BuildContext, String?)?
      tfLimiteEmpresasTextController1Validator;
  // State field(s) for tfLimiteEmpresas widget.
  FocusNode? tfLimiteEmpresasFocusNode2;
  TextEditingController? tfLimiteEmpresasTextController2;
  String? Function(BuildContext, String?)?
      tfLimiteEmpresasTextController2Validator;
  // State field(s) for ddSuporteOferecido widget.
  String? ddSuporteOferecidoValue;
  FormFieldController<String>? ddSuporteOferecidoValueController;
  // State field(s) for tfBeneficio widget.
  FocusNode? tfBeneficioFocusNode;
  TextEditingController? tfBeneficioTextController;
  String? Function(BuildContext, String?)? tfBeneficioTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfOrderFocusNode?.dispose();
    tfOrderTextController?.dispose();

    tfTituloPlanoFocusNode?.dispose();
    tfTituloPlanoTextController?.dispose();

    tfPrecoMensalFocusNode?.dispose();
    tfPrecoMensalTextController?.dispose();

    tfPrecoAnualFocusNode?.dispose();
    tfPrecoAnualTextController?.dispose();

    tfDescricaoFocusNode?.dispose();
    tfDescricaoTextController?.dispose();

    tfLimiteUsuariosFocusNode?.dispose();
    tfLimiteUsuariosTextController?.dispose();

    tfLimiteEmpresasFocusNode1?.dispose();
    tfLimiteEmpresasTextController1?.dispose();

    tfLimiteEmpresasFocusNode2?.dispose();
    tfLimiteEmpresasTextController2?.dispose();

    tfBeneficioFocusNode?.dispose();
    tfBeneficioTextController?.dispose();
  }
}
