import '/components/assinatura_renovar_widget.dart';
import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/fast_a_e_p/componentes/toolbar_button/toolbar_button_widget.dart';
import '/fast_a_e_p/componentes/toolbar_button_height/toolbar_button_height_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'ambiente_dashboard_widget.dart' show AmbienteDashboardWidget;
import 'package:flutter/material.dart';

class AmbienteDashboardModel extends FlutterFlowModel<AmbienteDashboardWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel;
  // Model for Toolbar_Button_Height component.
  late ToolbarButtonHeightModel toolbarButtonHeightModel1;
  // Model for Toolbar_Button_Height component.
  late ToolbarButtonHeightModel toolbarButtonHeightModel2;
  // Model for Toolbar_Button_Height component.
  late ToolbarButtonHeightModel toolbarButtonHeightModel3;
  // Model for Toolbar_Button component.
  late ToolbarButtonModel toolbarButtonModel1;
  // Model for Toolbar_Button component.
  late ToolbarButtonModel toolbarButtonModel2;
  // Model for Toolbar_Button component.
  late ToolbarButtonModel toolbarButtonModel3;
  // Model for Toolbar_Button component.
  late ToolbarButtonModel toolbarButtonModel4;
  // Model for Assinatura_Renovar component.
  late AssinaturaRenovarModel assinaturaRenovarModel;

  @override
  void initState(BuildContext context) {
    ambienteHeaderModel = createModel(context, () => AmbienteHeaderModel());
    toolbarButtonHeightModel1 =
        createModel(context, () => ToolbarButtonHeightModel());
    toolbarButtonHeightModel2 =
        createModel(context, () => ToolbarButtonHeightModel());
    toolbarButtonHeightModel3 =
        createModel(context, () => ToolbarButtonHeightModel());
    toolbarButtonModel1 = createModel(context, () => ToolbarButtonModel());
    toolbarButtonModel2 = createModel(context, () => ToolbarButtonModel());
    toolbarButtonModel3 = createModel(context, () => ToolbarButtonModel());
    toolbarButtonModel4 = createModel(context, () => ToolbarButtonModel());
    assinaturaRenovarModel =
        createModel(context, () => AssinaturaRenovarModel());
  }

  @override
  void dispose() {
    ambienteHeaderModel.dispose();
    toolbarButtonHeightModel1.dispose();
    toolbarButtonHeightModel2.dispose();
    toolbarButtonHeightModel3.dispose();
    toolbarButtonModel1.dispose();
    toolbarButtonModel2.dispose();
    toolbarButtonModel3.dispose();
    toolbarButtonModel4.dispose();
    assinaturaRenovarModel.dispose();
  }
}
