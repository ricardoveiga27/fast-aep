import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'riscos_ergonomicos_list_page_widget.dart'
    show RiscosErgonomicosListPageWidget;
import 'package:flutter/material.dart';

class RiscosErgonomicosListPageModel
    extends FlutterFlowModel<RiscosErgonomicosListPageWidget> {
  ///  Local state fields for this page.

  List<String> filterFields = ['codigo', 'nome', 'consequencia_dano', 'grupo'];
  void addToFilterFields(String item) => filterFields.add(item);
  void removeFromFilterFields(String item) => filterFields.remove(item);
  void removeAtIndexFromFilterFields(int index) => filterFields.removeAt(index);
  void insertAtIndexInFilterFields(int index, String item) =>
      filterFields.insert(index, item);
  void updateFilterFieldsAtIndex(int index, Function(String) updateFn) =>
      filterFields[index] = updateFn(filterFields[index]);

  String? searcheText;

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
