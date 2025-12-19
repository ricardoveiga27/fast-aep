import '../database.dart';

class ViewGrupoRiscosTable extends SupabaseTable<ViewGrupoRiscosRow> {
  @override
  String get tableName => 'view_grupo_riscos';

  @override
  ViewGrupoRiscosRow createRow(Map<String, dynamic> data) =>
      ViewGrupoRiscosRow(data);
}

class ViewGrupoRiscosRow extends SupabaseDataRow {
  ViewGrupoRiscosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewGrupoRiscosTable();

  String? get grupoId => getField<String>('grupo_id');
  set grupoId(String? value) => setField<String>('grupo_id', value);

  String? get riscoGrupoId => getField<String>('risco_grupo_id');
  set riscoGrupoId(String? value) => setField<String>('risco_grupo_id', value);

  String? get riscoNome => getField<String>('risco_nome');
  set riscoNome(String? value) => setField<String>('risco_nome', value);

  String? get riscoDescricao => getField<String>('risco_descricao');
  set riscoDescricao(String? value) =>
      setField<String>('risco_descricao', value);

  DateTime? get dataAvaliacao => getField<DateTime>('data_avaliacao');
  set dataAvaliacao(DateTime? value) =>
      setField<DateTime>('data_avaliacao', value);

  int? get probabilidade => getField<int>('probabilidade');
  set probabilidade(int? value) => setField<int>('probabilidade', value);

  int? get severidade => getField<int>('severidade');
  set severidade(int? value) => setField<int>('severidade', value);

  int? get controle => getField<int>('controle');
  set controle(int? value) => setField<int>('controle', value);

  int? get somaResposta => getField<int>('soma_resposta');
  set somaResposta(int? value) => setField<int>('soma_resposta', value);

  bool? get melhoriaInformada => getField<bool>('melhoria_informada');
  set melhoriaInformada(bool? value) =>
      setField<bool>('melhoria_informada', value);
}
