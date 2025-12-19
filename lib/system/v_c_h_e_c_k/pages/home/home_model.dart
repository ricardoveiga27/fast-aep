import '/flutter_flow/flutter_flow_util.dart';
import '/system/v_c_h_e_c_k/icon_menu_home/icon_menu_home_widget.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Icon_EmpresasAut.
  late IconMenuHomeModel iconEmpresasAutModel1;
  // Model for Icon_MinhasEmprsas.
  late IconMenuHomeModel iconMinhasEmprsasModel;
  // Model for Icon_Modelos_CL.
  late IconMenuHomeModel iconModelosCLModel;
  // Model for Icon_Usuarios.
  late IconMenuHomeModel iconUsuariosModel;
  // Model for Icon_Modelos_CL2.
  late IconMenuHomeModel iconModelosCL2Model;
  // Model for Icon_EmpresasAut.
  late IconMenuHomeModel iconEmpresasAutModel2;
  // Model for Icon_MinhasEmpresas2.
  late IconMenuHomeModel iconMinhasEmpresas2Model;

  @override
  void initState(BuildContext context) {
    iconEmpresasAutModel1 = createModel(context, () => IconMenuHomeModel());
    iconMinhasEmprsasModel = createModel(context, () => IconMenuHomeModel());
    iconModelosCLModel = createModel(context, () => IconMenuHomeModel());
    iconUsuariosModel = createModel(context, () => IconMenuHomeModel());
    iconModelosCL2Model = createModel(context, () => IconMenuHomeModel());
    iconEmpresasAutModel2 = createModel(context, () => IconMenuHomeModel());
    iconMinhasEmpresas2Model = createModel(context, () => IconMenuHomeModel());
  }

  @override
  void dispose() {
    iconEmpresasAutModel1.dispose();
    iconMinhasEmprsasModel.dispose();
    iconModelosCLModel.dispose();
    iconUsuariosModel.dispose();
    iconModelosCL2Model.dispose();
    iconEmpresasAutModel2.dispose();
    iconMinhasEmpresas2Model.dispose();
  }
}
