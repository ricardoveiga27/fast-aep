import '../database.dart';

class AmbientesRiscosTable extends SupabaseTable<AmbientesRiscosRow> {
  @override
  String get tableName => 'ambientes_riscos';

  @override
  AmbientesRiscosRow createRow(Map<String, dynamic> data) =>
      AmbientesRiscosRow(data);
}

class AmbientesRiscosRow extends SupabaseDataRow {
  AmbientesRiscosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesRiscosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get codigo => getField<String>('codigo')!;
  set codigo(String value) => setField<String>('codigo', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get imagem => getField<String>('imagem');
  set imagem(String? value) => setField<String>('imagem', value);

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

  String? get consequenciaDano => getField<String>('consequencia_dano');
  set consequenciaDano(String? value) =>
      setField<String>('consequencia_dano', value);

  String? get icone => getField<String>('icone');
  set icone(String? value) => setField<String>('icone', value);

  String? get grupo => getField<String>('grupo');
  set grupo(String? value) => setField<String>('grupo', value);
}
