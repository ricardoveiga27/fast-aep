import '../database.dart';

class EmpresasGheRiscosMelhoriasTable
    extends SupabaseTable<EmpresasGheRiscosMelhoriasRow> {
  @override
  String get tableName => 'empresas_ghe_riscos_melhorias';

  @override
  EmpresasGheRiscosMelhoriasRow createRow(Map<String, dynamic> data) =>
      EmpresasGheRiscosMelhoriasRow(data);
}

class EmpresasGheRiscosMelhoriasRow extends SupabaseDataRow {
  EmpresasGheRiscosMelhoriasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasGheRiscosMelhoriasTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get riscoGrupoId => getField<String>('risco_grupo_id');
  set riscoGrupoId(String? value) => setField<String>('risco_grupo_id', value);

  String? get melhoriaId => getField<String>('melhoria_id');
  set melhoriaId(String? value) => setField<String>('melhoria_id', value);

  int get prioridade => getField<int>('prioridade')!;
  set prioridade(int value) => setField<int>('prioridade', value);

  String get responsavel => getField<String>('responsavel')!;
  set responsavel(String value) => setField<String>('responsavel', value);

  DateTime get prazo => getField<DateTime>('prazo')!;
  set prazo(DateTime value) => setField<DateTime>('prazo', value);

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

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String get escopo => getField<String>('escopo')!;
  set escopo(String value) => setField<String>('escopo', value);

  String? get criadoPor => getField<String>('criado_por');
  set criadoPor(String? value) => setField<String>('criado_por', value);

  String? get atualizadoPor => getField<String>('atualizado_por');
  set atualizadoPor(String? value) => setField<String>('atualizado_por', value);

  DateTime get atualizadoEm => getField<DateTime>('atualizado_em')!;
  set atualizadoEm(DateTime value) =>
      setField<DateTime>('atualizado_em', value);

  String? get melhoriaNome => getField<String>('melhoria_nome');
  set melhoriaNome(String? value) => setField<String>('melhoria_nome', value);

  String? get melhoriaDescricao => getField<String>('melhoria_descricao');
  set melhoriaDescricao(String? value) =>
      setField<String>('melhoria_descricao', value);
}
