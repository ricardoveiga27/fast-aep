import '../database.dart';

class AmbientesTemplatesBlocosTable
    extends SupabaseTable<AmbientesTemplatesBlocosRow> {
  @override
  String get tableName => 'ambientes_templates_blocos';

  @override
  AmbientesTemplatesBlocosRow createRow(Map<String, dynamic> data) =>
      AmbientesTemplatesBlocosRow(data);
}

class AmbientesTemplatesBlocosRow extends SupabaseDataRow {
  AmbientesTemplatesBlocosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesTemplatesBlocosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get templateId => getField<String>('template_id');
  set templateId(String? value) => setField<String>('template_id', value);

  String get tipoContainer => getField<String>('tipo_container')!;
  set tipoContainer(String value) => setField<String>('tipo_container', value);

  int get ordem => getField<int>('ordem')!;
  set ordem(int value) => setField<int>('ordem', value);

  String? get conteudoHtml => getField<String>('conteudo_html');
  set conteudoHtml(String? value) => setField<String>('conteudo_html', value);

  bool get bloqueado => getField<bool>('bloqueado')!;
  set bloqueado(bool value) => setField<bool>('bloqueado', value);

  String? get nome => getField<String>('nome');
  set nome(String? value) => setField<String>('nome', value);

  DateTime get criadoEm => getField<DateTime>('criado_em')!;
  set criadoEm(DateTime value) => setField<DateTime>('criado_em', value);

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

  String? get titulo => getField<String>('titulo');
  set titulo(String? value) => setField<String>('titulo', value);

  String? get imagem1 => getField<String>('imagem1');
  set imagem1(String? value) => setField<String>('imagem1', value);

  String? get imagem2 => getField<String>('imagem2');
  set imagem2(String? value) => setField<String>('imagem2', value);

  String? get imagem3 => getField<String>('imagem3');
  set imagem3(String? value) => setField<String>('imagem3', value);

  String? get conteudoRodape => getField<String>('conteudo_rodape');
  set conteudoRodape(String? value) =>
      setField<String>('conteudo_rodape', value);

  String? get posicaoConteudo => getField<String>('posicao_conteudo');
  set posicaoConteudo(String? value) =>
      setField<String>('posicao_conteudo', value);
}
