import '../database.dart';

class GruposDeRiscosDistintosTable
    extends SupabaseTable<GruposDeRiscosDistintosRow> {
  @override
  String get tableName => 'grupos_de_riscos_distintos';

  @override
  GruposDeRiscosDistintosRow createRow(Map<String, dynamic> data) =>
      GruposDeRiscosDistintosRow(data);
}

class GruposDeRiscosDistintosRow extends SupabaseDataRow {
  GruposDeRiscosDistintosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GruposDeRiscosDistintosTable();

  String? get grupo => getField<String>('grupo');
  set grupo(String? value) => setField<String>('grupo', value);

  int? get qtdRiscosPorGrupo => getField<int>('qtd_riscos_por_grupo');
  set qtdRiscosPorGrupo(int? value) =>
      setField<int>('qtd_riscos_por_grupo', value);
}
