import '../database.dart';

class ViewEmpresasAepPorAmbienteTable
    extends SupabaseTable<ViewEmpresasAepPorAmbienteRow> {
  @override
  String get tableName => 'view_empresas_aep_por_ambiente';

  @override
  ViewEmpresasAepPorAmbienteRow createRow(Map<String, dynamic> data) =>
      ViewEmpresasAepPorAmbienteRow(data);
}

class ViewEmpresasAepPorAmbienteRow extends SupabaseDataRow {
  ViewEmpresasAepPorAmbienteRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewEmpresasAepPorAmbienteTable();

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String? get empresaId => getField<String>('empresa_id');
  set empresaId(String? value) => setField<String>('empresa_id', value);

  String? get razaoSocial => getField<String>('razao_social');
  set razaoSocial(String? value) => setField<String>('razao_social', value);

  String? get nomeFantasia => getField<String>('nome_fantasia');
  set nomeFantasia(String? value) => setField<String>('nome_fantasia', value);

  String? get telefone => getField<String>('telefone');
  set telefone(String? value) => setField<String>('telefone', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get nomeResponsavel => getField<String>('nome_responsavel');
  set nomeResponsavel(String? value) =>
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

  int? get nivelRisco => getField<int>('nivel_risco');
  set nivelRisco(int? value) => setField<int>('nivel_risco', value);

  int? get quantidadeFuncionarios => getField<int>('quantidade_funcionarios');
  set quantidadeFuncionarios(int? value) =>
      setField<int>('quantidade_funcionarios', value);

  String? get codigoCnae => getField<String>('codigo_cnae');
  set codigoCnae(String? value) => setField<String>('codigo_cnae', value);

  String? get descricaoCnae => getField<String>('descricao_cnae');
  set descricaoCnae(String? value) => setField<String>('descricao_cnae', value);

  String? get urlLogo => getField<String>('url_logo');
  set urlLogo(String? value) => setField<String>('url_logo', value);

  DateTime? get empresaCriadoEm => getField<DateTime>('empresa_criado_em');
  set empresaCriadoEm(DateTime? value) =>
      setField<DateTime>('empresa_criado_em', value);

  String? get empresaEscopo => getField<String>('empresa_escopo');
  set empresaEscopo(String? value) => setField<String>('empresa_escopo', value);

  String? get empresaCriadoPor => getField<String>('empresa_criado_por');
  set empresaCriadoPor(String? value) =>
      setField<String>('empresa_criado_por', value);

  String? get empresaAtualizadoPor =>
      getField<String>('empresa_atualizado_por');
  set empresaAtualizadoPor(String? value) =>
      setField<String>('empresa_atualizado_por', value);

  DateTime? get empresaAtualizadoEm =>
      getField<DateTime>('empresa_atualizado_em');
  set empresaAtualizadoEm(DateTime? value) =>
      setField<DateTime>('empresa_atualizado_em', value);

  String? get aepId => getField<String>('aep_id');
  set aepId(String? value) => setField<String>('aep_id', value);

  String? get titulo => getField<String>('titulo');
  set titulo(String? value) => setField<String>('titulo', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get conclusao => getField<String>('conclusao');
  set conclusao(String? value) => setField<String>('conclusao', value);

  String? get aepEscopo => getField<String>('aep_escopo');
  set aepEscopo(String? value) => setField<String>('aep_escopo', value);

  String? get aepCriadoPor => getField<String>('aep_criado_por');
  set aepCriadoPor(String? value) => setField<String>('aep_criado_por', value);

  String? get aepAtualizadoPor => getField<String>('aep_atualizado_por');
  set aepAtualizadoPor(String? value) =>
      setField<String>('aep_atualizado_por', value);

  DateTime? get aepAtualizadoEm => getField<DateTime>('aep_atualizado_em');
  set aepAtualizadoEm(DateTime? value) =>
      setField<DateTime>('aep_atualizado_em', value);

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
}
