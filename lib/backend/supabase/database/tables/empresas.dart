import '../database.dart';

class EmpresasTable extends SupabaseTable<EmpresasRow> {
  @override
  String get tableName => 'empresas';

  @override
  EmpresasRow createRow(Map<String, dynamic> data) => EmpresasRow(data);
}

class EmpresasRow extends SupabaseDataRow {
  EmpresasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String get razaoSocial => getField<String>('razao_social')!;
  set razaoSocial(String value) => setField<String>('razao_social', value);

  String? get nomeFantasia => getField<String>('nome_fantasia');
  set nomeFantasia(String? value) => setField<String>('nome_fantasia', value);

  String? get telefone => getField<String>('telefone');
  set telefone(String? value) => setField<String>('telefone', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String get nomeResponsavel => getField<String>('nome_responsavel')!;
  set nomeResponsavel(String value) =>
      setField<String>('nome_responsavel', value);

  String? get cnpj => getField<String>('cnpj');
  set cnpj(String? value) => setField<String>('cnpj', value);

  String? get cep => getField<String>('cep');
  set cep(String? value) => setField<String>('cep', value);

  String? get endereco => getField<String>('endereco');
  set endereco(String? value) => setField<String>('endereco', value);

  String? get cidade => getField<String>('cidade');
  set cidade(String? value) => setField<String>('cidade', value);

  String? get estado => getField<String>('estado');
  set estado(String? value) => setField<String>('estado', value);

  int get nivelRisco => getField<int>('nivel_risco')!;
  set nivelRisco(int value) => setField<int>('nivel_risco', value);

  int get quantidadeFuncionarios => getField<int>('quantidade_funcionarios')!;
  set quantidadeFuncionarios(int value) =>
      setField<int>('quantidade_funcionarios', value);

  String? get codigoCnae => getField<String>('codigo_cnae');
  set codigoCnae(String? value) => setField<String>('codigo_cnae', value);

  String? get descricaoCnae => getField<String>('descricao_cnae');
  set descricaoCnae(String? value) => setField<String>('descricao_cnae', value);

  String? get urlLogo => getField<String>('url_logo');
  set urlLogo(String? value) => setField<String>('url_logo', value);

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
}
