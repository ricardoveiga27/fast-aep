import '../database.dart';

class EmpresasAepTable extends SupabaseTable<EmpresasAepRow> {
  @override
  String get tableName => 'empresas_aep';

  @override
  EmpresasAepRow createRow(Map<String, dynamic> data) => EmpresasAepRow(data);
}

class EmpresasAepRow extends SupabaseDataRow {
  EmpresasAepRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasAepTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get empresaId => getField<String>('empresa_id');
  set empresaId(String? value) => setField<String>('empresa_id', value);

  String? get titulo => getField<String>('titulo');
  set titulo(String? value) => setField<String>('titulo', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get conclusao => getField<String>('conclusao');
  set conclusao(String? value) => setField<String>('conclusao', value);

  String get escopo => getField<String>('escopo')!;
  set escopo(String value) => setField<String>('escopo', value);

  String? get criadoPor => getField<String>('criado_por');
  set criadoPor(String? value) => setField<String>('criado_por', value);

  String? get atualizadoPor => getField<String>('atualizado_por');
  set atualizadoPor(String? value) => setField<String>('atualizado_por', value);

  DateTime get atualizadoEm => getField<DateTime>('atualizado_em')!;
  set atualizadoEm(DateTime value) =>
      setField<DateTime>('atualizado_em', value);

  List<String> get usuariosAutorizados =>
      getListField<String>('usuarios_autorizados');
  set usuariosAutorizados(List<String>? value) =>
      setListField<String>('usuarios_autorizados', value);

  List<String> get gruposGhe => getListField<String>('grupos_ghe');
  set gruposGhe(List<String>? value) =>
      setListField<String>('grupos_ghe', value);

  DateTime? get dataRealizacao => getField<DateTime>('data_realizacao');
  set dataRealizacao(DateTime? value) =>
      setField<DateTime>('data_realizacao', value);

  DateTime? get dataInspecao => getField<DateTime>('data_inspecao');
  set dataInspecao(DateTime? value) =>
      setField<DateTime>('data_inspecao', value);

  DateTime? get dataRevisao => getField<DateTime>('data_revisao');
  set dataRevisao(DateTime? value) => setField<DateTime>('data_revisao', value);

  DateTime? get dataEncerramento => getField<DateTime>('data_encerramento');
  set dataEncerramento(DateTime? value) =>
      setField<DateTime>('data_encerramento', value);

  String? get avaliadorId => getField<String>('avaliador_id');
  set avaliadorId(String? value) => setField<String>('avaliador_id', value);

  String? get pdfUrl => getField<String>('pdf_url');
  set pdfUrl(String? value) => setField<String>('pdf_url', value);

  DateTime? get pdfData => getField<DateTime>('pdf_data');
  set pdfData(DateTime? value) => setField<DateTime>('pdf_data', value);

  double? get pdfSize => getField<double>('pdf_size');
  set pdfSize(double? value) => setField<double>('pdf_size', value);

  String? get pdfDir => getField<String>('pdf_dir');
  set pdfDir(String? value) => setField<String>('pdf_dir', value);
}
