import '/backend/supabase/supabase.dart';
import '/fast_a_e_p/componentes/drop_down_classificacao/drop_down_classificacao_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/instant_timer.dart';
import 'emrpesa_risco_resposta_item_widget.dart'
    show EmrpesaRiscoRespostaItemWidget;
import 'package:flutter/material.dart';

class EmrpesaRiscoRespostaItemModel
    extends FlutterFlowModel<EmrpesaRiscoRespostaItemWidget> {
  ///  Local state fields for this component.

  bool onTerminate = false;

  EmpresasGheRiscosRow? docRisco;

  List<String> listaMelhorias = [];
  void addToListaMelhorias(String item) => listaMelhorias.add(item);
  void removeFromListaMelhorias(String item) => listaMelhorias.remove(item);
  void removeAtIndexFromListaMelhorias(int index) =>
      listaMelhorias.removeAt(index);
  void insertAtIndexInListaMelhorias(int index, String item) =>
      listaMelhorias.insert(index, item);
  void updateListaMelhoriasAtIndex(int index, Function(String) updateFn) =>
      listaMelhorias[index] = updateFn(listaMelhorias[index]);

  int indexLocal = 0;

  List<String> listaMelhoriasGravadasNoBanco = [];
  void addToListaMelhoriasGravadasNoBanco(String item) =>
      listaMelhoriasGravadasNoBanco.add(item);
  void removeFromListaMelhoriasGravadasNoBanco(String item) =>
      listaMelhoriasGravadasNoBanco.remove(item);
  void removeAtIndexFromListaMelhoriasGravadasNoBanco(int index) =>
      listaMelhoriasGravadasNoBanco.removeAt(index);
  void insertAtIndexInListaMelhoriasGravadasNoBanco(int index, String item) =>
      listaMelhoriasGravadasNoBanco.insert(index, item);
  void updateListaMelhoriasGravadasNoBancoAtIndex(
          int index, Function(String) updateFn) =>
      listaMelhoriasGravadasNoBanco[index] =
          updateFn(listaMelhoriasGravadasNoBanco[index]);

  bool onRefreshPainelMelhorias = true;

  bool onRefreshListaMelhorias = true;

  List<EmpresasGheRiscosMelhoriasRow> listaDocMelhoriasGrupo = [];
  void addToListaDocMelhoriasGrupo(EmpresasGheRiscosMelhoriasRow item) =>
      listaDocMelhoriasGrupo.add(item);
  void removeFromListaDocMelhoriasGrupo(EmpresasGheRiscosMelhoriasRow item) =>
      listaDocMelhoriasGrupo.remove(item);
  void removeAtIndexFromListaDocMelhoriasGrupo(int index) =>
      listaDocMelhoriasGrupo.removeAt(index);
  void insertAtIndexInListaDocMelhoriasGrupo(
          int index, EmpresasGheRiscosMelhoriasRow item) =>
      listaDocMelhoriasGrupo.insert(index, item);
  void updateListaDocMelhoriasGrupoAtIndex(
          int index, Function(EmpresasGheRiscosMelhoriasRow) updateFn) =>
      listaDocMelhoriasGrupo[index] = updateFn(listaDocMelhoriasGrupo[index]);

  DateTime? tempoExposicao;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in EmrpesaRiscoRespostaItem widget.
  List<EmpresasGheRiscosRow>? existeResposta;
  // Stores action output result for [Backend Call - Insert Row] action in EmrpesaRiscoRespostaItem widget.
  EmpresasGheRiscosRow? respostaRiscoCriada;
  // Stores action output result for [Backend Call - Query Rows] action in EmrpesaRiscoRespostaItem widget.
  List<EmpresasGheRiscosMelhoriasRow>? buscaTodasMelhoriasMarcadasOnLoad;
  // State field(s) for tfFonteAtividadeGeradora widget.
  FocusNode? tfFonteAtividadeGeradoraFocusNode;
  TextEditingController? tfFonteAtividadeGeradoraTextController;
  String? Function(BuildContext, String?)?
      tfFonteAtividadeGeradoraTextControllerValidator;
  // Stores action output result for [Backend Call - Update Row(s)] action in tfFonteAtividadeGeradora widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoFonteAtividadeGeradora;
  // State field(s) for ddFrequenciaExposicao widget.
  String? ddFrequenciaExposicaoValue;
  FormFieldController<String>? ddFrequenciaExposicaoValueController;
  // Stores action output result for [Backend Call - Update Row(s)] action in ddFrequenciaExposicao widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoFonteFrequenciaExposicao;
  // State field(s) for ddControle widget.
  String? ddControleValue;
  FormFieldController<String>? ddControleValueController;
  // Stores action output result for [Backend Call - Update Row(s)] action in ddControle widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoControle;
  // State field(s) for sliderTempoExposicao widget.
  double? sliderTempoExposicaoValue;
  // Stores action output result for [Backend Call - Update Row(s)] action in sliderTempoExposicao widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoTempoExposicao;
  // State field(s) for tfObservacoes widget.
  FocusNode? tfObservacoesFocusNode;
  TextEditingController? tfObservacoesTextController;
  String? Function(BuildContext, String?)? tfObservacoesTextControllerValidator;
  // Stores action output result for [Backend Call - Update Row(s)] action in tfObservacoes widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoObservacoes;
  // Model for ddProbabilidade.
  late DropDownClassificacaoModel ddProbabilidadeModel;
  // Stores action output result for [Backend Call - Update Row(s)] action in ddProbabilidade widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoProbabilidade;
  // Model for ddSeveridade.
  late DropDownClassificacaoModel ddSeveridadeModel;
  // Stores action output result for [Backend Call - Update Row(s)] action in ddSeveridade widget.
  List<EmpresasGheRiscosRow>? riscoAtualizadoSeveridade;
  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<EmpresasGheRiscosRow>? docRiscoAtualizadoExibirMelhorias;
  // State field(s) for ddMelhorias widget.
  List<String>? ddMelhoriasValue;
  FormFieldController<List<String>>? ddMelhoriasValueController;
  // Stores action output result for [Backend Call - Query Rows] action in ddMelhorias widget.
  List<EmpresasGheRiscosMelhoriasRow>? melhoriasGrupoExistentes;
  // Stores action output result for [Backend Call - Query Rows] action in ddMelhorias widget.
  List<EmpresasGheRiscosMelhoriasRow>? buscaTodasMelhoriasMarcadas;
  InstantTimer? dropdownMelhoriasRefresh;
  Stream<List<EmpresasGheRiscosMelhoriasRow>>? listViewSupabaseStream;
  InstantTimer? removerMelhoriasRefresh;

  @override
  void initState(BuildContext context) {
    ddProbabilidadeModel =
        createModel(context, () => DropDownClassificacaoModel());
    ddSeveridadeModel =
        createModel(context, () => DropDownClassificacaoModel());
  }

  @override
  void dispose() {
    tfFonteAtividadeGeradoraFocusNode?.dispose();
    tfFonteAtividadeGeradoraTextController?.dispose();

    tfObservacoesFocusNode?.dispose();
    tfObservacoesTextController?.dispose();

    ddProbabilidadeModel.dispose();
    ddSeveridadeModel.dispose();
    dropdownMelhoriasRefresh?.cancel();
    removerMelhoriasRefresh?.cancel();
  }
}
