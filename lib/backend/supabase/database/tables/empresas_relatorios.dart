import '../database.dart';

class EmpresasRelatoriosTable extends SupabaseTable<EmpresasRelatoriosRow> {
  @override
  String get tableName => 'empresas_relatorios';

  @override
  EmpresasRelatoriosRow createRow(Map<String, dynamic> data) =>
      EmpresasRelatoriosRow(data);
}

class EmpresasRelatoriosRow extends SupabaseDataRow {
  EmpresasRelatoriosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasRelatoriosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get empresaId => getField<String>('empresa_id');
  set empresaId(String? value) => setField<String>('empresa_id', value);

  String? get geradoPor => getField<String>('gerado_por');
  set geradoPor(String? value) => setField<String>('gerado_por', value);

  DateTime get dataRelatorio => getField<DateTime>('data_relatorio')!;
  set dataRelatorio(DateTime value) =>
      setField<DateTime>('data_relatorio', value);

  String get urlDocumento => getField<String>('url_documento')!;
  set urlDocumento(String value) => setField<String>('url_documento', value);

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
