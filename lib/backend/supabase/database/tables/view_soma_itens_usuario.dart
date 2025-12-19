import '../database.dart';

class ViewSomaItensUsuarioTable extends SupabaseTable<ViewSomaItensUsuarioRow> {
  @override
  String get tableName => 'view_soma_itens_usuario';

  @override
  ViewSomaItensUsuarioRow createRow(Map<String, dynamic> data) =>
      ViewSomaItensUsuarioRow(data);
}

class ViewSomaItensUsuarioRow extends SupabaseDataRow {
  ViewSomaItensUsuarioRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ViewSomaItensUsuarioTable();

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  String? get nomeUsuario => getField<String>('nome_usuario');
  set nomeUsuario(String? value) => setField<String>('nome_usuario', value);

  int? get aep => getField<int>('aep');
  set aep(int? value) => setField<int>('aep', value);

  int? get relatorio => getField<int>('relatorio');
  set relatorio(int? value) => setField<int>('relatorio', value);
}
