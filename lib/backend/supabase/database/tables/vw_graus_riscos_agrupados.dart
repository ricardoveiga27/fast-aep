import '../database.dart';

class VwGrausRiscosAgrupadosTable
    extends SupabaseTable<VwGrausRiscosAgrupadosRow> {
  @override
  String get tableName => 'vw_graus_riscos_agrupados';

  @override
  VwGrausRiscosAgrupadosRow createRow(Map<String, dynamic> data) =>
      VwGrausRiscosAgrupadosRow(data);
}

class VwGrausRiscosAgrupadosRow extends SupabaseDataRow {
  VwGrausRiscosAgrupadosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VwGrausRiscosAgrupadosTable();

  String? get grupoHomogeneoId => getField<String>('grupo_homogeneo_id');
  set grupoHomogeneoId(String? value) =>
      setField<String>('grupo_homogeneo_id', value);

  int? get codigo => getField<int>('codigo');
  set codigo(int? value) => setField<int>('codigo', value);

  String? get graduacao => getField<String>('graduacao');
  set graduacao(String? value) => setField<String>('graduacao', value);

  int? get quantidade => getField<int>('quantidade');
  set quantidade(int? value) => setField<int>('quantidade', value);

  double? get porcentagem => getField<double>('porcentagem');
  set porcentagem(double? value) => setField<double>('porcentagem', value);

  double? get valor => getField<double>('valor');
  set valor(double? value) => setField<double>('valor', value);
}
