import '../database.dart';

class UsuariosAutorizadosPorAmbienteTable
    extends SupabaseTable<UsuariosAutorizadosPorAmbienteRow> {
  @override
  String get tableName => 'usuarios_autorizados_por_ambiente';

  @override
  UsuariosAutorizadosPorAmbienteRow createRow(Map<String, dynamic> data) =>
      UsuariosAutorizadosPorAmbienteRow(data);
}

class UsuariosAutorizadosPorAmbienteRow extends SupabaseDataRow {
  UsuariosAutorizadosPorAmbienteRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsuariosAutorizadosPorAmbienteTable();

  String? get idAutorizacao => getField<String>('id_autorizacao');
  set idAutorizacao(String? value) => setField<String>('id_autorizacao', value);

  String? get ambienteId => getField<String>('ambiente_id');
  set ambienteId(String? value) => setField<String>('ambiente_id', value);

  String? get nomeAutorizado => getField<String>('nome_autorizado');
  set nomeAutorizado(String? value) =>
      setField<String>('nome_autorizado', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  String? get conselhoClasse => getField<String>('conselho_classe');
  set conselhoClasse(String? value) =>
      setField<String>('conselho_classe', value);

  String? get numeroConselho => getField<String>('numero_conselho');
  set numeroConselho(String? value) =>
      setField<String>('numero_conselho', value);

  String? get estado => getField<String>('estado');
  set estado(String? value) => setField<String>('estado', value);

  String? get urlFoto => getField<String>('url_foto');
  set urlFoto(String? value) => setField<String>('url_foto', value);

  String? get escopoAutorizado => getField<String>('escopo_autorizado');
  set escopoAutorizado(String? value) =>
      setField<String>('escopo_autorizado', value);

  String? get criadoPorAutorizado => getField<String>('criado_por_autorizado');
  set criadoPorAutorizado(String? value) =>
      setField<String>('criado_por_autorizado', value);

  String? get atualizadoPorAutorizado =>
      getField<String>('atualizado_por_autorizado');
  set atualizadoPorAutorizado(String? value) =>
      setField<String>('atualizado_por_autorizado', value);

  DateTime? get atualizadoEmAutorizado =>
      getField<DateTime>('atualizado_em_autorizado');
  set atualizadoEmAutorizado(DateTime? value) =>
      setField<DateTime>('atualizado_em_autorizado', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  String? get emailAutorizado => getField<String>('email_autorizado');
  set emailAutorizado(String? value) =>
      setField<String>('email_autorizado', value);

  String? get idUsuario => getField<String>('id_usuario');
  set idUsuario(String? value) => setField<String>('id_usuario', value);

  String? get nomeUsuario => getField<String>('nome_usuario');
  set nomeUsuario(String? value) => setField<String>('nome_usuario', value);

  String? get emailUsuario => getField<String>('email_usuario');
  set emailUsuario(String? value) => setField<String>('email_usuario', value);

  String? get tipoUsuario => getField<String>('tipo_usuario');
  set tipoUsuario(String? value) => setField<String>('tipo_usuario', value);

  String? get ambienteUsuarioId => getField<String>('ambiente_usuario_id');
  set ambienteUsuarioId(String? value) =>
      setField<String>('ambiente_usuario_id', value);

  String? get escopoUsuario => getField<String>('escopo_usuario');
  set escopoUsuario(String? value) => setField<String>('escopo_usuario', value);

  String? get fotoUsuario => getField<String>('foto_usuario');
  set fotoUsuario(String? value) => setField<String>('foto_usuario', value);
}
