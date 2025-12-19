import '../database.dart';

class ViewAepRelatorioRiscosMelhoriasTable
    extends SupabaseTable<ViewAepRelatorioRiscosMelhoriasRow> {
  @override
  String get tableName => 'view_aep_relatorio_riscos_melhorias';

  @override
  ViewAepRelatorioRiscosMelhoriasRow createRow(Map<String, dynamic> data) =>
      ViewAepRelatorioRiscosMelhoriasRow(data);
}

class ViewAepRelatorioRiscosMelhoriasRow extends SupabaseDataRow {
  ViewAepRelatorioRiscosMelhoriasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewAepRelatorioRiscosMelhoriasTable();

  String? get aepId => getField<String>('aep_id');
  set aepId(String? value) => setField<String>('aep_id', value);

  String? get grupoId => getField<String>('grupo_id');
  set grupoId(String? value) => setField<String>('grupo_id', value);

  String? get grupoNome => getField<String>('grupo_nome');
  set grupoNome(String? value) => setField<String>('grupo_nome', value);

  String? get riscoGrupoId => getField<String>('risco_grupo_id');
  set riscoGrupoId(String? value) => setField<String>('risco_grupo_id', value);

  String? get riscoNome => getField<String>('risco_nome');
  set riscoNome(String? value) => setField<String>('risco_nome', value);

  int? get probabilidade => getField<int>('probabilidade');
  set probabilidade(int? value) => setField<int>('probabilidade', value);

  int? get severidade => getField<int>('severidade');
  set severidade(int? value) => setField<int>('severidade', value);

  int? get somaResposta => getField<int>('soma_resposta');
  set somaResposta(int? value) => setField<int>('soma_resposta', value);

  bool? get melhoriaInformada => getField<bool>('melhoria_informada');
  set melhoriaInformada(bool? value) =>
      setField<bool>('melhoria_informada', value);

  String? get melhoriaNome => getField<String>('melhoria_nome');
  set melhoriaNome(String? value) => setField<String>('melhoria_nome', value);

  int? get prioridade => getField<int>('prioridade');
  set prioridade(int? value) => setField<int>('prioridade', value);

  String? get responsavel => getField<String>('responsavel');
  set responsavel(String? value) => setField<String>('responsavel', value);

  DateTime? get prazo => getField<DateTime>('prazo');
  set prazo(DateTime? value) => setField<DateTime>('prazo', value);

  String? get localAplicacao => getField<String>('local_aplicacao');
  set localAplicacao(String? value) =>
      setField<String>('local_aplicacao', value);

  String? get conhecimentoNecessario =>
      getField<String>('conhecimento_necessario');
  set conhecimentoNecessario(String? value) =>
      setField<String>('conhecimento_necessario', value);

  String? get ferramentasNecessarias =>
      getField<String>('ferramentas_necessarias');
  set ferramentasNecessarias(String? value) =>
      setField<String>('ferramentas_necessarias', value);
}
