import '/fast_a_e_p/componentes/rodape_view_item/rodape_view_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'privacidade_view_page_widget.dart' show PrivacidadeViewPageWidget;
import 'package:flutter/material.dart';

class PrivacidadeViewPageModel
    extends FlutterFlowModel<PrivacidadeViewPageWidget> {
  ///  State fields for stateful widgets in this page.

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
