import '../database.dart';

class AmbientesPagamentosTable extends SupabaseTable<AmbientesPagamentosRow> {
  @override
  String get tableName => 'ambientes_pagamentos';

  @override
  AmbientesPagamentosRow createRow(Map<String, dynamic> data) =>
      AmbientesPagamentosRow(data);
}

class AmbientesPagamentosRow extends SupabaseDataRow {
  AmbientesPagamentosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AmbientesPagamentosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get ambienteId => getField<String>('ambiente_id')!;
  set ambienteId(String value) => setField<String>('ambiente_id', value);

  String get planoId => getField<String>('plano_id')!;
  set planoId(String value) => setField<String>('plano_id', value);

  double get valorPago => getField<double>('valor_pago')!;
  set valorPago(double value) => setField<double>('valor_pago', value);

  String get metodoPagamento => getField<String>('metodo_pagamento')!;
  set metodoPagamento(String value) =>
      setField<String>('metodo_pagamento', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  DateTime? get criadoEm => getField<DateTime>('criado_em');
  set criadoEm(DateTime? value) => setField<DateTime>('criado_em', value);

  DateTime? get atualizadoEm => getField<DateTime>('atualizado_em');
  set atualizadoEm(DateTime? value) =>
      setField<DateTime>('atualizado_em', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  String? get periodicidade => getField<String>('periodicidade');
  set periodicidade(String? value) => setField<String>('periodicidade', value);
}
