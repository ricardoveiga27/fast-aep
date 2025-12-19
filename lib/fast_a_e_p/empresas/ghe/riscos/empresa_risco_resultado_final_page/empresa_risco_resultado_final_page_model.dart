import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'empresa_risco_resultado_final_page_widget.dart'
    show EmpresaRiscoResultadoFinalPageWidget;
import 'package:flutter/material.dart';

class EmpresaRiscoResultadoFinalPageModel
    extends FlutterFlowModel<EmpresaRiscoResultadoFinalPageWidget> {
  ///  Local state fields for this page.

  int pageIndexLocal = 0;

  ///  State fields for stateful widgets in this page.

  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {
    appBarTopoModel = createModel(context, () => AppBarTopoModel());
  }

  @override
  void dispose() {
    appBarTopoModel.dispose();
  }
}
