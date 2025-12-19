import '../database.dart';

class ViewAepGruposTable extends SupabaseTable<ViewAepGruposRow> {
  @override
  String get tableName => 'view_aep_grupos';

  @override
  ViewAepGruposRow createRow(Map<String, dynamic> data) =>
      ViewAepGruposRow(data);
}

class ViewAepGruposRow extends SupabaseDataRow {
  ViewAepGruposRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewAepGruposTable();

  String? get aepId => getField<String>('aep_id');
  set aepId(String? value) => setField<String>('aep_id', value);

  String? get grupoId => getField<String>('grupo_id');
  set grupoId(String? value) => setField<String>('grupo_id', value);

  String? get grupoNome => getField<String>('grupo_nome');
  set grupoNome(String? value) => setField<String>('grupo_nome', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get funcoesCargos => getField<String>('funcoes_cargos');
  set funcoesCargos(String? value) => setField<String>('funcoes_cargos', value);

  String? get localizacao => getField<String>('localizacao');
  set localizacao(String? value) => setField<String>('localizacao', value);

  int? get numeroHomens => getField<int>('numero_homens');
  set numeroHomens(int? value) => setField<int>('numero_homens', value);

  int? get numeroMulheres => getField<int>('numero_mulheres');
  set numeroMulheres(int? value) => setField<int>('numero_mulheres', value);
}
