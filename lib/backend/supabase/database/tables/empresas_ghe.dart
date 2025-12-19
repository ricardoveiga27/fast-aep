import '../database.dart';

class EmpresasGheTable extends SupabaseTable<EmpresasGheRow> {
  @override
  String get tableName => 'empresas_ghe';

  @override
  EmpresasGheRow createRow(Map<String, dynamic> data) => EmpresasGheRow(data);
}

class EmpresasGheRow extends SupabaseDataRow {
  EmpresasGheRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasGheTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get empresaId => getField<String>('empresa_id');
  set empresaId(String? value) => setField<String>('empresa_id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  DateTime get criadoEm => getField<DateTime>('criado_em')!;
  set criadoEm(DateTime value) => setField<DateTime>('criado_em', value);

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

  int? get numeroHomens => getField<int>('numero_homens');
  set numeroHomens(int? value) => setField<int>('numero_homens', value);

  int? get numeroMulheres => getField<int>('numero_mulheres');
  set numeroMulheres(int? value) => setField<int>('numero_mulheres', value);

  String? get funcoesCargos => getField<String>('funcoes_cargos');
  set funcoesCargos(String? value) => setField<String>('funcoes_cargos', value);

  String? get localizacao => getField<String>('localizacao');
  set localizacao(String? value) => setField<String>('localizacao', value);

  String? get descricaoLocal => getField<String>('descricao_local');
  set descricaoLocal(String? value) =>
      setField<String>('descricao_local', value);

  String? get descricaoAtividades => getField<String>('descricao_atividades');
  set descricaoAtividades(String? value) =>
      setField<String>('descricao_atividades', value);

  String? get mobiliario => getField<String>('mobiliario');
  set mobiliario(String? value) => setField<String>('mobiliario', value);

  String? get equipamentos => getField<String>('equipamentos');
  set equipamentos(String? value) => setField<String>('equipamentos', value);

  String? get maquinas => getField<String>('maquinas');
  set maquinas(String? value) => setField<String>('maquinas', value);

  String? get tipoPiso => getField<String>('tipo_piso');
  set tipoPiso(String? value) => setField<String>('tipo_piso', value);

  String? get tipoDivisoesParedes => getField<String>('tipo_divisoes_paredes');
  set tipoDivisoesParedes(String? value) =>
      setField<String>('tipo_divisoes_paredes', value);

  String? get tipoCoberturaTelhado =>
      getField<String>('tipo_cobertura_telhado');
  set tipoCoberturaTelhado(String? value) =>
      setField<String>('tipo_cobertura_telhado', value);

  double? get alturaPeDireito => getField<double>('altura_pe_direito');
  set alturaPeDireito(double? value) =>
      setField<double>('altura_pe_direito', value);

  String? get tipoIluminacao => getField<String>('tipo_iluminacao');
  set tipoIluminacao(String? value) =>
      setField<String>('tipo_iluminacao', value);

  int? get iluminamentoLux => getField<int>('iluminamento_lux');
  set iluminamentoLux(int? value) => setField<int>('iluminamento_lux', value);

  String? get tipoVentilacao => getField<String>('tipo_ventilacao');
  set tipoVentilacao(String? value) =>
      setField<String>('tipo_ventilacao', value);

  double? get temperatura => getField<double>('temperatura');
  set temperatura(double? value) => setField<double>('temperatura', value);

  int? get umidadeRelativaAr => getField<int>('umidade_relativa_ar');
  set umidadeRelativaAr(int? value) =>
      setField<int>('umidade_relativa_ar', value);

  int? get jornadaTrabalho => getField<int>('jornada_trabalho');
  set jornadaTrabalho(int? value) => setField<int>('jornada_trabalho', value);

  String? get obsJornadaAlmocoPausa =>
      getField<String>('obs_jornada_almoco_pausa');
  set obsJornadaAlmocoPausa(String? value) =>
      setField<String>('obs_jornada_almoco_pausa', value);

  String? get obsGeral => getField<String>('obs_geral');
  set obsGeral(String? value) => setField<String>('obs_geral', value);

  int? get pausaJornadaTrabalhoMin =>
      getField<int>('pausa_jornada_trabalho_min');
  set pausaJornadaTrabalhoMin(int? value) =>
      setField<int>('pausa_jornada_trabalho_min', value);

  int? get horaAlmocoMin => getField<int>('hora_almoco_min');
  set horaAlmocoMin(int? value) => setField<int>('hora_almoco_min', value);

  String? get codigo => getField<String>('codigo');
  set codigo(String? value) => setField<String>('codigo', value);

  List<String> get riscosMarcados => getListField<String>('riscos_marcados');
  set riscosMarcados(List<String>? value) =>
      setListField<String>('riscos_marcados', value);

  List<String> get galeriaFotos => getListField<String>('galeria_fotos');
  set galeriaFotos(List<String>? value) =>
      setListField<String>('galeria_fotos', value);

  String? get obs => getField<String>('obs');
  set obs(String? value) => setField<String>('obs', value);
}
