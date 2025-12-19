import '../database.dart';

class AmbientesRiscosPerguntasTable
    extends SupabaseTable<AmbientesRiscosPerguntasRow> {
  @override
  String get tableName => 'ambientes_riscos_perguntas';

  @override
  AmbientesRiscosPerguntasRow createRow(Map<String, dynamic> data) =>
      AmbientesRiscosPerguntasRow(data);
}

class AmbientesRiscosPerguntasRow extends SupabaseDataRow {
  AmbientesRiscosPerguntasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesRiscosPerguntasTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get pergunta => getField<String>('pergunta')!;
  set pergunta(String value) => setField<String>('pergunta', value);

  String? get riscoId => getField<String>('risco_id');
  set riscoId(String? value) => setField<String>('risco_id', value);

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
}
