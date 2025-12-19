import '../database.dart';

class PlanosTable extends SupabaseTable<PlanosRow> {
  @override
  String get tableName => 'planos';

  @override
  PlanosRow createRow(Map<String, dynamic> data) => PlanosRow(data);
}

class PlanosRow extends SupabaseDataRow {
  PlanosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PlanosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get titulo => getField<String>('titulo')!;
  set titulo(String value) => setField<String>('titulo', value);

  String get descricao => getField<String>('descricao')!;
  set descricao(String value) => setField<String>('descricao', value);

  List<dynamic> get features => getListField<dynamic>('features');
  set features(List<dynamic>? value) =>
      setListField<dynamic>('features', value);

  double get valorMes => getField<double>('valor_mes')!;
  set valorMes(double value) => setField<double>('valor_mes', value);

  String? get periodicidade => getField<String>('periodicidade');
  set periodicidade(String? value) => setField<String>('periodicidade', value);

  int get qtdItensValidos => getField<int>('qtd_itens_validos')!;
  set qtdItensValidos(int value) => setField<int>('qtd_itens_validos', value);

  bool get maisPopular => getField<bool>('mais_popular')!;
  set maisPopular(bool value) => setField<bool>('mais_popular', value);

  DateTime? get criadoEm => getField<DateTime>('criado_em');
  set criadoEm(DateTime? value) => setField<DateTime>('criado_em', value);

  DateTime? get atualizadoEm => getField<DateTime>('atualizado_em');
  set atualizadoEm(DateTime? value) =>
      setField<DateTime>('atualizado_em', value);

  bool? get exibirPlano => getField<bool>('exibir_plano');
  set exibirPlano(bool? value) => setField<bool>('exibir_plano', value);

  double? get valorAno => getField<double>('valor_ano');
  set valorAno(double? value) => setField<double>('valor_ano', value);

  String? get tipoSuporte => getField<String>('tipo_suporte');
  set tipoSuporte(String? value) => setField<String>('tipo_suporte', value);

  int? get limiteUsuarios => getField<int>('limite_usuarios');
  set limiteUsuarios(int? value) => setField<int>('limite_usuarios', value);

  int? get limiteEmpresas => getField<int>('limite_empresas');
  set limiteEmpresas(int? value) => setField<int>('limite_empresas', value);

  int? get limiteAnalises => getField<int>('limite_analises');
  set limiteAnalises(int? value) => setField<int>('limite_analises', value);

  int? get order => getField<int>('order');
  set order(int? value) => setField<int>('order', value);
}
