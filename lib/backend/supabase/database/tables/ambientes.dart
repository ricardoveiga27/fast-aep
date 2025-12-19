import '../database.dart';

class AmbientesTable extends SupabaseTable<AmbientesRow> {
  @override
  String get tableName => 'ambientes';

  @override
  AmbientesRow createRow(Map<String, dynamic> data) => AmbientesRow(data);
}

class AmbientesRow extends SupabaseDataRow {
  AmbientesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String? get logo => getField<String>('logo');
  set logo(String? value) => setField<String>('logo', value);

  DateTime get criadoEm => getField<DateTime>('criado_em')!;
  set criadoEm(DateTime value) => setField<DateTime>('criado_em', value);

  int get quantidadeEmpresas => getField<int>('quantidade_empresas')!;
  set quantidadeEmpresas(int value) =>
      setField<int>('quantidade_empresas', value);

  int get quantidadeAnalises => getField<int>('quantidade_analises')!;
  set quantidadeAnalises(int value) =>
      setField<int>('quantidade_analises', value);

  int get quantidadeUsuarios => getField<int>('quantidade_usuarios')!;
  set quantidadeUsuarios(int value) =>
      setField<int>('quantidade_usuarios', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  String? get planoId => getField<String>('plano_id');
  set planoId(String? value) => setField<String>('plano_id', value);

  String? get planoNome => getField<String>('plano_nome');
  set planoNome(String? value) => setField<String>('plano_nome', value);

  double? get planoValor => getField<double>('plano_valor');
  set planoValor(double? value) => setField<double>('plano_valor', value);

  String? get planoPeriodicidade => getField<String>('plano_periodicidade');
  set planoPeriodicidade(String? value) =>
      setField<String>('plano_periodicidade', value);

  DateTime? get dataContratacao => getField<DateTime>('data_contratacao');
  set dataContratacao(DateTime? value) =>
      setField<DateTime>('data_contratacao', value);

  DateTime? get dataValidade => getField<DateTime>('data_validade');
  set dataValidade(DateTime? value) =>
      setField<DateTime>('data_validade', value);

  DateTime? get proximaCobranca => getField<DateTime>('proxima_cobranca');
  set proximaCobranca(DateTime? value) =>
      setField<DateTime>('proxima_cobranca', value);

  DateTime? get downgradeData => getField<DateTime>('downgrade_data');
  set downgradeData(DateTime? value) =>
      setField<DateTime>('downgrade_data', value);

  DateTime? get upgradeData => getField<DateTime>('upgrade_data');
  set upgradeData(DateTime? value) => setField<DateTime>('upgrade_data', value);
}
