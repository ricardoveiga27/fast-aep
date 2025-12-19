import '../database.dart';

class AmbientesMelhoriasTable extends SupabaseTable<AmbientesMelhoriasRow> {
  @override
  String get tableName => 'ambientes_melhorias';

  @override
  AmbientesMelhoriasRow createRow(Map<String, dynamic> data) =>
      AmbientesMelhoriasRow(data);
}

class AmbientesMelhoriasRow extends SupabaseDataRow {
  AmbientesMelhoriasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesMelhoriasTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String get escopo => getField<String>('escopo')!;
  set escopo(String value) => setField<String>('escopo', value);

  String? get criadoPor => getField<String>('criado_por');
  set criadoPor(String? value) => setField<String>('criado_por', value);

  String? get atualizadoPor => getField<String>('atualizado_por');
  set atualizadoPor(String? value) => setField<String>('atualizado_por', value);

  DateTime get atualizadoEm => getField<DateTime>('atualizado_em')!;
  set atualizadoEm(DateTime value) =>
      setField<DateTime>('atualizado_em', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get imagem => getField<String>('imagem');
  set imagem(String? value) => setField<String>('imagem', value);

  String? get icone => getField<String>('icone');
  set icone(String? value) => setField<String>('icone', value);
}
