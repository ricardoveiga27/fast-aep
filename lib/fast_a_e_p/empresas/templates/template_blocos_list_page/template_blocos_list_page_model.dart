import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'template_blocos_list_page_widget.dart'
    show TemplateBlocosListPageWidget;
import 'package:flutter/material.dart';

class TemplateBlocosListPageModel
    extends FlutterFlowModel<TemplateBlocosListPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
  }
}
