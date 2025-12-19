import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'respsota_choice_widget.dart' show RespsotaChoiceWidget;
import 'package:flutter/material.dart';

class RespsotaChoiceModel extends FlutterFlowModel<RespsotaChoiceWidget> {
  ///  Local state fields for this component.

  String? valor;

  ///  State fields for stateful widgets in this component.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
