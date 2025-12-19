import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'templates_list_page_widget.dart' show TemplatesListPageWidget;
import 'package:flutter/material.dart';

class TemplatesListPageModel extends FlutterFlowModel<TemplatesListPageWidget> {
  ///  Local state fields for this page.

  int index = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<AmbientesTemplatesBlocosRow>? docsBlocosDoTemplate;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  AmbientesTemplatesRow? docTemplateNovoCriado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
