import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/app_bar_topo/app_bar_topo_widget.dart';
import '/fast_a_e_p/componentes/quantidade_item/quantidade_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'empresa_g_h_e_form_page_widget.dart' show EmpresaGHEFormPageWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class EmpresaGHEFormPageModel
    extends FlutterFlowModel<EmpresaGHEFormPageWidget> {
  ///  Local state fields for this page.

  EmpresasGheRow? docGrupoHomogenioLocal;

  List<String> listaAEPGrupoGHE = [];
  void addToListaAEPGrupoGHE(String item) => listaAEPGrupoGHE.add(item);
  void removeFromListaAEPGrupoGHE(String item) => listaAEPGrupoGHE.remove(item);
  void removeAtIndexFromListaAEPGrupoGHE(int index) =>
      listaAEPGrupoGHE.removeAt(index);
  void insertAtIndexInListaAEPGrupoGHE(int index, String item) =>
      listaAEPGrupoGHE.insert(index, item);
  void updateListaAEPGrupoGHEAtIndex(int index, Function(String) updateFn) =>
      listaAEPGrupoGHE[index] = updateFn(listaAEPGrupoGHE[index]);

  List<String> listaFotos = [];
  void addToListaFotos(String item) => listaFotos.add(item);
  void removeFromListaFotos(String item) => listaFotos.remove(item);
  void removeAtIndexFromListaFotos(int index) => listaFotos.removeAt(index);
  void insertAtIndexInListaFotos(int index, String item) =>
      listaFotos.insert(index, item);
  void updateListaFotosAtIndex(int index, Function(String) updateFn) =>
      listaFotos[index] = updateFn(listaFotos[index]);

  ///  State fields for stateful widgets in this page.

  // Model for App_Bar_topo component.
  late AppBarTopoModel appBarTopoModel;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  bool isDataUploading_uploadDataM09 = false;
  FFUploadedFile uploadedLocalFile_uploadDataM09 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataM09 = '';

  // State field(s) for tfCodigoGrupo widget.
  FocusNode? tfCodigoGrupoFocusNode;
  TextEditingController? tfCodigoGrupoTextController;
  String? Function(BuildContext, String?)? tfCodigoGrupoTextControllerValidator;
  // State field(s) for tfNomeGrupo widget.
  FocusNode? tfNomeGrupoFocusNode;
  TextEditingController? tfNomeGrupoTextController;
  String? Function(BuildContext, String?)? tfNomeGrupoTextControllerValidator;
  // State field(s) for tfDescricaoGrupo widget.
  FocusNode? tfDescricaoGrupoFocusNode;
  TextEditingController? tfDescricaoGrupoTextController;
  String? Function(BuildContext, String?)?
      tfDescricaoGrupoTextControllerValidator;
  // Model for tfNumeroMulheres.
  late QuantidadeItemModel tfNumeroMulheresModel;
  // Model for tfNumeroDeHomens.
  late QuantidadeItemModel tfNumeroDeHomensModel;
  // State field(s) for tfFuncoesCargos widget.
  FocusNode? tfFuncoesCargosFocusNode;
  TextEditingController? tfFuncoesCargosTextController;
  String? Function(BuildContext, String?)?
      tfFuncoesCargosTextControllerValidator;
  // State field(s) for tfLocalizacao widget.
  FocusNode? tfLocalizacaoFocusNode;
  TextEditingController? tfLocalizacaoTextController;
  String? Function(BuildContext, String?)? tfLocalizacaoTextControllerValidator;
  // State field(s) for tfDescricaoLocal widget.
  FocusNode? tfDescricaoLocalFocusNode;
  TextEditingController? tfDescricaoLocalTextController;
  String? Function(BuildContext, String?)?
      tfDescricaoLocalTextControllerValidator;
  // State field(s) for tfDescricaoAtividades widget.
  FocusNode? tfDescricaoAtividadesFocusNode;
  TextEditingController? tfDescricaoAtividadesTextController;
  String? Function(BuildContext, String?)?
      tfDescricaoAtividadesTextControllerValidator;
  // State field(s) for tfMobiliario widget.
  FocusNode? tfMobiliarioFocusNode;
  TextEditingController? tfMobiliarioTextController;
  String? Function(BuildContext, String?)? tfMobiliarioTextControllerValidator;
  // State field(s) for tfEquipamentos widget.
  FocusNode? tfEquipamentosFocusNode;
  TextEditingController? tfEquipamentosTextController;
  String? Function(BuildContext, String?)?
      tfEquipamentosTextControllerValidator;
  // State field(s) for tfMaquinas widget.
  FocusNode? tfMaquinasFocusNode;
  TextEditingController? tfMaquinasTextController;
  String? Function(BuildContext, String?)? tfMaquinasTextControllerValidator;
  // State field(s) for ddTipoDePiso widget.
  String? ddTipoDePisoValue;
  FormFieldController<String>? ddTipoDePisoValueController;
  // State field(s) for ddTipoParedes widget.
  String? ddTipoParedesValue;
  FormFieldController<String>? ddTipoParedesValueController;
  // State field(s) for ddTipoCobertura widget.
  String? ddTipoCoberturaValue;
  FormFieldController<String>? ddTipoCoberturaValueController;
  // State field(s) for ddTipoIluminacao widget.
  String? ddTipoIluminacaoValue;
  FormFieldController<String>? ddTipoIluminacaoValueController;
  // Model for tfNumeroIluminacao.
  late QuantidadeItemModel tfNumeroIluminacaoModel;
  // State field(s) for tfAlturaDoPeDireito widget.
  FocusNode? tfAlturaDoPeDireitoFocusNode;
  TextEditingController? tfAlturaDoPeDireitoTextController;
  String? Function(BuildContext, String?)?
      tfAlturaDoPeDireitoTextControllerValidator;
  // State field(s) for ddTipoVentilacao widget.
  String? ddTipoVentilacaoValue;
  FormFieldController<String>? ddTipoVentilacaoValueController;
  // State field(s) for tfTemperatura widget.
  FocusNode? tfTemperaturaFocusNode;
  TextEditingController? tfTemperaturaTextController;
  String? Function(BuildContext, String?)? tfTemperaturaTextControllerValidator;
  // State field(s) for tfUmidade widget.
  FocusNode? tfUmidadeFocusNode;
  TextEditingController? tfUmidadeTextController;
  String? Function(BuildContext, String?)? tfUmidadeTextControllerValidator;
  // State field(s) for tfJorandaTrabalho widget.
  FocusNode? tfJorandaTrabalhoFocusNode;
  TextEditingController? tfJorandaTrabalhoTextController;
  String? Function(BuildContext, String?)?
      tfJorandaTrabalhoTextControllerValidator;
  // State field(s) for tfPausasJornada widget.
  FocusNode? tfPausasJornadaFocusNode;
  TextEditingController? tfPausasJornadaTextController;
  String? Function(BuildContext, String?)?
      tfPausasJornadaTextControllerValidator;
  // State field(s) for tfHoraDoAlmoco widget.
  FocusNode? tfHoraDoAlmocoFocusNode;
  TextEditingController? tfHoraDoAlmocoTextController;
  String? Function(BuildContext, String?)?
      tfHoraDoAlmocoTextControllerValidator;
  // State field(s) for tfObservacoesJornadaPausaAlmoco widget.
  FocusNode? tfObservacoesJornadaPausaAlmocoFocusNode;
  TextEditingController? tfObservacoesJornadaPausaAlmocoTextController;
  String? Function(BuildContext, String?)?
      tfObservacoesJornadaPausaAlmocoTextControllerValidator;
  // State field(s) for tfObservacoesGerais widget.
  FocusNode? tfObservacoesGeraisFocusNode;
  TextEditingController? tfObservacoesGeraisTextController;
  String? Function(BuildContext, String?)?
      tfObservacoesGeraisTextControllerValidator;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasGheRow>? docGrupoHomogenioAtualizado;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  EmpresasGheRow? docNovoGrupoHomogenio;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasAepRow>? docAEPNovo;

  @override
  void initState(BuildContext context) {
    appBarTopoModel = createModel(context, () => AppBarTopoModel());
    tfNumeroMulheresModel = createModel(context, () => QuantidadeItemModel());
    tfNumeroDeHomensModel = createModel(context, () => QuantidadeItemModel());
    tfNumeroIluminacaoModel = createModel(context, () => QuantidadeItemModel());
  }

  @override
  void dispose() {
    appBarTopoModel.dispose();
    expandableExpandableController.dispose();
    tfCodigoGrupoFocusNode?.dispose();
    tfCodigoGrupoTextController?.dispose();

    tfNomeGrupoFocusNode?.dispose();
    tfNomeGrupoTextController?.dispose();

    tfDescricaoGrupoFocusNode?.dispose();
    tfDescricaoGrupoTextController?.dispose();

    tfNumeroMulheresModel.dispose();
    tfNumeroDeHomensModel.dispose();
    tfFuncoesCargosFocusNode?.dispose();
    tfFuncoesCargosTextController?.dispose();

    tfLocalizacaoFocusNode?.dispose();
    tfLocalizacaoTextController?.dispose();

    tfDescricaoLocalFocusNode?.dispose();
    tfDescricaoLocalTextController?.dispose();

    tfDescricaoAtividadesFocusNode?.dispose();
    tfDescricaoAtividadesTextController?.dispose();

    tfMobiliarioFocusNode?.dispose();
    tfMobiliarioTextController?.dispose();

    tfEquipamentosFocusNode?.dispose();
    tfEquipamentosTextController?.dispose();

    tfMaquinasFocusNode?.dispose();
    tfMaquinasTextController?.dispose();

    tfNumeroIluminacaoModel.dispose();
    tfAlturaDoPeDireitoFocusNode?.dispose();
    tfAlturaDoPeDireitoTextController?.dispose();

    tfTemperaturaFocusNode?.dispose();
    tfTemperaturaTextController?.dispose();

    tfUmidadeFocusNode?.dispose();
    tfUmidadeTextController?.dispose();

    tfJorandaTrabalhoFocusNode?.dispose();
    tfJorandaTrabalhoTextController?.dispose();

    tfPausasJornadaFocusNode?.dispose();
    tfPausasJornadaTextController?.dispose();

    tfHoraDoAlmocoFocusNode?.dispose();
    tfHoraDoAlmocoTextController?.dispose();

    tfObservacoesJornadaPausaAlmocoFocusNode?.dispose();
    tfObservacoesJornadaPausaAlmocoTextController?.dispose();

    tfObservacoesGeraisFocusNode?.dispose();
    tfObservacoesGeraisTextController?.dispose();
  }
}
