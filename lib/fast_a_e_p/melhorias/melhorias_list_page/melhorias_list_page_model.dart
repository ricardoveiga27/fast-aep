import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'melhorias_list_page_widget.dart' show MelhoriasListPageWidget;
import 'package:flutter/material.dart';

class MelhoriasListPageModel extends FlutterFlowModel<MelhoriasListPageWidget> {
  ///  Local state fields for this page.

  List<String> filterFields = ['codigo', 'nome', 'consequencia_dano', 'grupo'];
  void addToFilterFields(String item) => filterFields.add(item);
  void removeFromFilterFields(String item) => filterFields.remove(item);
  void removeAtIndexFromFilterFields(int index) => filterFields.removeAt(index);
  void insertAtIndexInFilterFields(int index, String item) =>
      filterFields.insert(index, item);
  void updateFilterFieldsAtIndex(int index, Function(String) updateFn) =>
      filterFields[index] = updateFn(filterFields[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
