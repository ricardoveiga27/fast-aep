import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'empresas_list_page_widget.dart' show EmpresasListPageWidget;
import 'package:flutter/material.dart';

class EmpresasListPageModel extends FlutterFlowModel<EmpresasListPageWidget> {
  ///  Local state fields for this page.

  List<String> filterFields = [
    'razao_social',
    'nome_fantasia',
    'telefone',
    'email'
  ];
  void addToFilterFields(String item) => filterFields.add(item);
  void removeFromFilterFields(String item) => filterFields.remove(item);
  void removeAtIndexFromFilterFields(int index) => filterFields.removeAt(index);
  void insertAtIndexInFilterFields(int index, String item) =>
      filterFields.insert(index, item);
  void updateFilterFieldsAtIndex(int index, Function(String) updateFn) =>
      filterFields[index] = updateFn(filterFields[index]);

  AmbientesRow? docAmbienteLocal;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in EmpresasListPage widget.
  List<AmbientesRow>? docAmbienteUsuario;
  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel;
  // State field(s) for tfSearchEmpresa widget.
  FocusNode? tfSearchEmpresaFocusNode;
  TextEditingController? tfSearchEmpresaTextController;
  String? Function(BuildContext, String?)?
      tfSearchEmpresaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    ambienteHeaderModel = createModel(context, () => AmbienteHeaderModel());
  }

  @override
  void dispose() {
    ambienteHeaderModel.dispose();
    tfSearchEmpresaFocusNode?.dispose();
    tfSearchEmpresaTextController?.dispose();
  }
}
