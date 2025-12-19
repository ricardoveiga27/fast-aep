import '../database.dart';

class RespostasPerguntasGrupoTable
    extends SupabaseTable<RespostasPerguntasGrupoRow> {
  @override
  String get tableName => 'respostas_perguntas_grupo';

  @override
  RespostasPerguntasGrupoRow createRow(Map<String, dynamic> data) =>
      RespostasPerguntasGrupoRow(data);
}

class RespostasPerguntasGrupoRow extends SupabaseDataRow {
  RespostasPerguntasGrupoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RespostasPerguntasGrupoTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get grupoHomogeneoId => getField<String>('grupo_homogeneo_id');
  set grupoHomogeneoId(String? value) =>
      setField<String>('grupo_homogeneo_id', value);

  String? get perguntaRiscoId => getField<String>('pergunta_risco_id');
  set perguntaRiscoId(String? value) =>
      setField<String>('pergunta_risco_id', value);

  String get resposta => getField<String>('resposta')!;
  set resposta(String value) => setField<String>('resposta', value);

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
