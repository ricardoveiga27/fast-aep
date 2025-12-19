import '../database.dart';

class EmpresasGheRiscosTable extends SupabaseTable<EmpresasGheRiscosRow> {
  @override
  String get tableName => 'empresas_ghe_riscos';

  @override
  EmpresasGheRiscosRow createRow(Map<String, dynamic> data) =>
      EmpresasGheRiscosRow(data);
}

class EmpresasGheRiscosRow extends SupabaseDataRow {
  EmpresasGheRiscosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EmpresasGheRiscosTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get grupoHomogeneoId => getField<String>('grupo_homogeneo_id');
  set grupoHomogeneoId(String? value) =>
      setField<String>('grupo_homogeneo_id', value);

  String? get riscoId => getField<String>('risco_id');
  set riscoId(String? value) => setField<String>('risco_id', value);

  DateTime get dataAvaliacao => getField<DateTime>('data_avaliacao')!;
  set dataAvaliacao(DateTime value) =>
      setField<DateTime>('data_avaliacao', value);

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

  int get somaResposta => getField<int>('soma_resposta')!;
  set somaResposta(int value) => setField<int>('soma_resposta', value);

  int get probabilidade => getField<int>('probabilidade')!;
  set probabilidade(int value) => setField<int>('probabilidade', value);

  int get severidade => getField<int>('severidade')!;
  set severidade(int value) => setField<int>('severidade', value);

  int get controle => getField<int>('controle')!;
  set controle(int value) => setField<int>('controle', value);

  bool get melhoriaInformada => getField<bool>('melhoria_informada')!;
  set melhoriaInformada(bool value) =>
      setField<bool>('melhoria_informada', value);

  String? get riscoNome => getField<String>('risco_nome');
  set riscoNome(String? value) => setField<String>('risco_nome', value);

  String? get fonteGeradora => getField<String>('fonte_geradora');
  set fonteGeradora(String? value) => setField<String>('fonte_geradora', value);

  int? get frequenciaExposicao => getField<int>('frequencia_exposicao');
  set frequenciaExposicao(int? value) =>
      setField<int>('frequencia_exposicao', value);

  int? get tempoExposicao => getField<int>('tempo_exposicao');
  set tempoExposicao(int? value) => setField<int>('tempo_exposicao', value);

  String? get medidasImplementadas => getField<String>('medidas_implementadas');
  set medidasImplementadas(String? value) =>
      setField<String>('medidas_implementadas', value);

  String? get obs => getField<String>('obs');
  set obs(String? value) => setField<String>('obs', value);

  String? get riscoIcone => getField<String>('risco_icone');
  set riscoIcone(String? value) => setField<String>('risco_icone', value);

  String? get riscoImagem => getField<String>('risco_imagem');
  set riscoImagem(String? value) => setField<String>('risco_imagem', value);

  String? get riscoCodigo => getField<String>('risco_codigo');
  set riscoCodigo(String? value) => setField<String>('risco_codigo', value);

  String? get riscoDescricao => getField<String>('risco_descricao');
  set riscoDescricao(String? value) =>
      setField<String>('risco_descricao', value);

  String? get riscoConsequencia => getField<String>('risco_consequencia');
  set riscoConsequencia(String? value) =>
      setField<String>('risco_consequencia', value);

  String? get riscoGrupo => getField<String>('risco_grupo');
  set riscoGrupo(String? value) => setField<String>('risco_grupo', value);
}
