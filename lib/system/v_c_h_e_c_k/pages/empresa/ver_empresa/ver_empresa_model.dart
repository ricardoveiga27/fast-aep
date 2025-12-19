import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/instant_timer.dart';
import '/index.dart';
import 'ver_empresa_widget.dart' show VerEmpresaWidget;
import 'package:flutter/material.dart';

class VerEmpresaModel extends FlutterFlowModel<VerEmpresaWidget> {
  ///  Local state fields for this page.

  SetorStruct? setorSelecioando;
  void updateSetorSelecioandoStruct(Function(SetorStruct) updateFn) {
    updateFn(setorSelecioando ??= SetorStruct());
  }

  CheckListModelStruct? modeloSelecionado;
  void updateModeloSelecionadoStruct(Function(CheckListModelStruct) updateFn) {
    updateFn(modeloSelecionado ??= CheckListModelStruct());
  }

  DateTime? dataSelecionada;

  bool exibirCalendario = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for ddSetor widget.
  String? ddSetorValue;
  FormFieldController<String>? ddSetorValueController;
  // State field(s) for ddCheckList widget.
  String? ddCheckListValue;
  FormFieldController<String>? ddCheckListValueController;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ChecklistAplicadosRecord? aplicadoCriado;
  InstantTimer? instantTimerExibirCaclendario;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;
  // State field(s) for ddSetorListagem widget.
  String? ddSetorListagemValue;
  FormFieldController<String>? ddSetorListagemValueController;
  // State field(s) for ddCheckListListagem widget.
  String? ddCheckListListagemValue;
  FormFieldController<String>? ddCheckListListagemValueController;

  @override
  void initState(BuildContext context) {
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    instantTimerExibirCaclendario?.cancel();
  }
}
