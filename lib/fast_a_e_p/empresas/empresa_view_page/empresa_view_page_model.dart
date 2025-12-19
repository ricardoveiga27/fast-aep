import '/fast_a_e_p/ambientes/ambiente_header/ambiente_header_widget.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/fast_a_e_p/empresas/componentes/empresa_view_page_item/empresa_view_page_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'empresa_view_page_widget.dart' show EmpresaViewPageWidget;
import 'package:flutter/material.dart';

class EmpresaViewPageModel extends FlutterFlowModel<EmpresaViewPageWidget> {
  ///  Local state fields for this page.

  int pageIndexLocal = 0;

  Color corHome = Color(4281580757);

  Color corAnalise = Color(4278228914);

  Color corGrupos = Color(4280784895);

  bool onTerminate = false;

  Color? corRelatorio = Color(1277663231);

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel1;
  // Model for EmpresaViewPageItem component.
  late EmpresaViewPageItemModel empresaViewPageItemModel;
  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel2;
  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel1;
  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel3;
  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel2;
  // Model for Ambiente_Header component.
  late AmbienteHeaderModel ambienteHeaderModel4;
  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel3;

  @override
  void initState(BuildContext context) {
    ambienteHeaderModel1 = createModel(context, () => AmbienteHeaderModel());
    empresaViewPageItemModel =
        createModel(context, () => EmpresaViewPageItemModel());
    ambienteHeaderModel2 = createModel(context, () => AmbienteHeaderModel());
    appBarTopoModel1 = createModel(context, () => AppBarTopoModel());
    ambienteHeaderModel3 = createModel(context, () => AmbienteHeaderModel());
    appBarTopoModel2 = createModel(context, () => AppBarTopoModel());
    ambienteHeaderModel4 = createModel(context, () => AmbienteHeaderModel());
    appBarTopoModel3 = createModel(context, () => AppBarTopoModel());
  }

  @override
  void dispose() {
    ambienteHeaderModel1.dispose();
    empresaViewPageItemModel.dispose();
    ambienteHeaderModel2.dispose();
    appBarTopoModel1.dispose();
    ambienteHeaderModel3.dispose();
    appBarTopoModel2.dispose();
    ambienteHeaderModel4.dispose();
    appBarTopoModel3.dispose();
  }
}
