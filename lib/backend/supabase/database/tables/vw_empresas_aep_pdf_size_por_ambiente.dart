import '../database.dart';

class VwEmpresasAepPdfSizePorAmbienteTable
    extends SupabaseTable<VwEmpresasAepPdfSizePorAmbienteRow> {
  @override
  String get tableName => 'vw_empresas_aep_pdf_size_por_ambiente';

  @override
  VwEmpresasAepPdfSizePorAmbienteRow createRow(Map<String, dynamic> data) =>
      VwEmpresasAepPdfSizePorAmbienteRow(data);
}

class VwEmpresasAepPdfSizePorAmbienteRow extends SupabaseDataRow {
  VwEmpresasAepPdfSizePorAmbienteRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VwEmpresasAepPdfSizePorAmbienteTable();

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  double? get totalPdfSize => getField<double>('total_pdf_size');
  set totalPdfSize(double? value) => setField<double>('total_pdf_size', value);
}
