import '../database.dart';

class AmbientesAutorizadosTable extends SupabaseTable<AmbientesAutorizadosRow> {
  @override
  String get tableName => 'ambientes_autorizados';

  @override
  AmbientesAutorizadosRow createRow(Map<String, dynamic> data) =>
      AmbientesAutorizadosRow(data);
}

class AmbientesAutorizadosRow extends SupabaseDataRow {
  AmbientesAutorizadosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesAutorizadosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get conselhoClasse => getField<String>('conselho_classe');
  set conselhoClasse(String? value) =>
      setField<String>('conselho_classe', value);

  String? get numeroConselho => getField<String>('numero_conselho');
  set numeroConselho(String? value) =>
      setField<String>('numero_conselho', value);

  String? get estado => getField<String>('estado');
  set estado(String? value) => setField<String>('estado', value);

  String? get urlFoto => getField<String>('url_foto');
  set urlFoto(String? value) => setField<String>('url_foto', value);

  String get escopo => getField<String>('escopo')!;
  set escopo(String value) => setField<String>('escopo', value);

  String? get criadoPor => getField<String>('criado_por');
  set criadoPor(String? value) => setField<String>('criado_por', value);

  String? get atualizadoPor => getField<String>('atualizado_por');
  set atualizadoPor(String? value) => setField<String>('atualizado_por', value);

  DateTime get atualizadoEm => getField<DateTime>('atualizado_em')!;
  set atualizadoEm(DateTime value) =>
      setField<DateTime>('atualizado_em', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get ambineteNome => getField<String>('ambinete_nome');
  set ambineteNome(String? value) => setField<String>('ambinete_nome', value);

  String? get titulo => getField<String>('titulo');
  set titulo(String? value) => setField<String>('titulo', value);
}
