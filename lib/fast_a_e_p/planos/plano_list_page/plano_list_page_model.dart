import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/rodape_view_item/rodape_view_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'plano_list_page_widget.dart' show PlanoListPageWidget;
import 'package:flutter/material.dart';

class PlanoListPageModel extends FlutterFlowModel<PlanoListPageWidget> {
  ///  Local state fields for this page.

  int qtdPlanos = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getCurrentUserLocal] action in PlanoListPage widget.
  String? usuarioSupabase;
  // Stores action output result for [Backend Call - Query Rows] action in PlanoListPage widget.
  List<PlanosRow>? totalPlanos;
  // State field(s) for choicePlanoPeriodicidade widget.
  FormFieldController<List<String>>? choicePlanoPeriodicidadeValueController;
  String? get choicePlanoPeriodicidadeValue =>
      choicePlanoPeriodicidadeValueController?.value?.firstOrNull;
  set choicePlanoPeriodicidadeValue(String? val) =>
      choicePlanoPeriodicidadeValueController?.value = val != null ? [val] : [];
  // Model for RodapeViewItem component.
  late RodapeViewItemModel rodapeViewItemModel;

  @override
  void initState(BuildContext context) {
    rodapeViewItemModel = createModel(context, () => RodapeViewItemModel());
  }

  @override
  void dispose() {
    rodapeViewItemModel.dispose();
  }
}
