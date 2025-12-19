import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'empresa_risco_form_page_widget.dart' show EmpresaRiscoFormPageWidget;
import 'package:flutter/material.dart';

class EmpresaRiscoFormPageModel
    extends FlutterFlowModel<EmpresaRiscoFormPageWidget> {
  ///  Local state fields for this page.

  List<String> listaRiscosGrupo = [];
  void addToListaRiscosGrupo(String item) => listaRiscosGrupo.add(item);
  void removeFromListaRiscosGrupo(String item) => listaRiscosGrupo.remove(item);
  void removeAtIndexFromListaRiscosGrupo(int index) =>
      listaRiscosGrupo.removeAt(index);
  void insertAtIndexInListaRiscosGrupo(int index, String item) =>
      listaRiscosGrupo.insert(index, item);
  void updateListaRiscosGrupoAtIndex(int index, Function(String) updateFn) =>
      listaRiscosGrupo[index] = updateFn(listaRiscosGrupo[index]);

  ///  State fields for stateful widgets in this page.

  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasGheRow>? docGHEAtualizado;

  @override
  void initState(BuildContext context) {
    appBarTopoModel = createModel(context, () => AppBarTopoModel());
  }

  @override
  void dispose() {
    appBarTopoModel.dispose();
  }
}
