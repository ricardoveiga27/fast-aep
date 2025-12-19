import '../database.dart';

class AmbientesTemplatesTable extends SupabaseTable<AmbientesTemplatesRow> {
  @override
  String get tableName => 'ambientes_templates';

  @override
  AmbientesTemplatesRow createRow(Map<String, dynamic> data) =>
      AmbientesTemplatesRow(data);
}

class AmbientesTemplatesRow extends SupabaseDataRow {
  AmbientesTemplatesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesTemplatesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  DateTime get criadoEm => getField<DateTime>('criado_em')!;
  set criadoEm(DateTime value) => setField<DateTime>('criado_em', value);

  String get escopo => getField<String>('escopo')!;
  set escopo(String value) => setField<String>('escopo', value);

  String? get criadoPor => getField<String>('criado_por');
  set criadoPor(String? value) => setField<String>('criado_por', value);

  String? get atualizadoPor => getField<String>('atualizado_por');
  set atualizadoPor(String? value) => setField<String>('atualizado_por', value);

  DateTime get atualizadoEm => getField<DateTime>('atualizado_em')!;
  set atualizadoEm(DateTime value) =>
      setField<DateTime>('atualizado_em', value);

  String? get empresaId => getField<String>('empresa_id');
  set empresaId(String? value) => setField<String>('empresa_id', value);

  bool? get padrao => getField<bool>('padrao');
  set padrao(bool? value) => setField<bool>('padrao', value);

  String? get capaTitulo => getField<String>('capa_titulo');
  set capaTitulo(String? value) => setField<String>('capa_titulo', value);

  String? get capaImagem => getField<String>('capa_imagem');
  set capaImagem(String? value) => setField<String>('capa_imagem', value);

  String? get cabecalho => getField<String>('cabecalho');
  set cabecalho(String? value) => setField<String>('cabecalho', value);

  String? get rodape => getField<String>('rodape');
  set rodape(String? value) => setField<String>('rodape', value);

  bool? get exibirData => getField<bool>('exibir_data');
  set exibirData(bool? value) => setField<bool>('exibir_data', value);

  bool? get exibirNumeroPagina => getField<bool>('exibir_numero_pagina');
  set exibirNumeroPagina(bool? value) =>
      setField<bool>('exibir_numero_pagina', value);

  bool? get exibirAssinatura => getField<bool>('exibir_assinatura');
  set exibirAssinatura(bool? value) =>
      setField<bool>('exibir_assinatura', value);
}
