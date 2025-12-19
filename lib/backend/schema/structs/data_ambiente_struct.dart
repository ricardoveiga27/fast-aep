// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class DataAmbienteStruct extends FFFirebaseStruct {
  DataAmbienteStruct({
    String? id,
    String? nome,
    DateTime? criadoEm,
    String? logo,
    int? quantidadeEmpresas,
    int? quantidadeAnalises,
    int? quantidadeUsuarios,
    String? usuarioId,
    String? planoId,
    String? planoNome,
    double? planoValor,
    String? planoPeriodicidade,
    DateTime? dataContratacao,
    DateTime? dataValidade,
    DateTime? proximaCobranca,
    DateTime? downgradeData,
    DateTime? upgradeData,
    int? diasRestantes,
    double? progressoBar,
    double? storageSizeUsed,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _nome = nome,
        _criadoEm = criadoEm,
        _logo = logo,
        _quantidadeEmpresas = quantidadeEmpresas,
        _quantidadeAnalises = quantidadeAnalises,
        _quantidadeUsuarios = quantidadeUsuarios,
        _usuarioId = usuarioId,
        _planoId = planoId,
        _planoNome = planoNome,
        _planoValor = planoValor,
        _planoPeriodicidade = planoPeriodicidade,
        _dataContratacao = dataContratacao,
        _dataValidade = dataValidade,
        _proximaCobranca = proximaCobranca,
        _downgradeData = downgradeData,
        _upgradeData = upgradeData,
        _diasRestantes = diasRestantes,
        _progressoBar = progressoBar,
        _storageSizeUsed = storageSizeUsed,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "criado_em" field.
  DateTime? _criadoEm;
  DateTime? get criadoEm => _criadoEm;
  set criadoEm(DateTime? val) => _criadoEm = val;

  bool hasCriadoEm() => _criadoEm != null;

  // "logo" field.
  String? _logo;
  String get logo => _logo ?? '';
  set logo(String? val) => _logo = val;

  bool hasLogo() => _logo != null;

  // "quantidade_empresas" field.
  int? _quantidadeEmpresas;
  int get quantidadeEmpresas => _quantidadeEmpresas ?? 0;
  set quantidadeEmpresas(int? val) => _quantidadeEmpresas = val;

  void incrementQuantidadeEmpresas(int amount) =>
      quantidadeEmpresas = quantidadeEmpresas + amount;

  bool hasQuantidadeEmpresas() => _quantidadeEmpresas != null;

  // "quantidade_analises" field.
  int? _quantidadeAnalises;
  int get quantidadeAnalises => _quantidadeAnalises ?? 0;
  set quantidadeAnalises(int? val) => _quantidadeAnalises = val;

  void incrementQuantidadeAnalises(int amount) =>
      quantidadeAnalises = quantidadeAnalises + amount;

  bool hasQuantidadeAnalises() => _quantidadeAnalises != null;

  // "quantidade_usuarios" field.
  int? _quantidadeUsuarios;
  int get quantidadeUsuarios => _quantidadeUsuarios ?? 0;
  set quantidadeUsuarios(int? val) => _quantidadeUsuarios = val;

  void incrementQuantidadeUsuarios(int amount) =>
      quantidadeUsuarios = quantidadeUsuarios + amount;

  bool hasQuantidadeUsuarios() => _quantidadeUsuarios != null;

  // "usuario_id" field.
  String? _usuarioId;
  String get usuarioId => _usuarioId ?? '';
  set usuarioId(String? val) => _usuarioId = val;

  bool hasUsuarioId() => _usuarioId != null;

  // "plano_id" field.
  String? _planoId;
  String get planoId => _planoId ?? '';
  set planoId(String? val) => _planoId = val;

  bool hasPlanoId() => _planoId != null;

  // "plano_nome" field.
  String? _planoNome;
  String get planoNome => _planoNome ?? '';
  set planoNome(String? val) => _planoNome = val;

  bool hasPlanoNome() => _planoNome != null;

  // "plano_valor" field.
  double? _planoValor;
  double get planoValor => _planoValor ?? 0.0;
  set planoValor(double? val) => _planoValor = val;

  void incrementPlanoValor(double amount) => planoValor = planoValor + amount;

  bool hasPlanoValor() => _planoValor != null;

  // "plano_periodicidade" field.
  String? _planoPeriodicidade;
  String get planoPeriodicidade => _planoPeriodicidade ?? '';
  set planoPeriodicidade(String? val) => _planoPeriodicidade = val;

  bool hasPlanoPeriodicidade() => _planoPeriodicidade != null;

  // "data_contratacao" field.
  DateTime? _dataContratacao;
  DateTime? get dataContratacao => _dataContratacao;
  set dataContratacao(DateTime? val) => _dataContratacao = val;

  bool hasDataContratacao() => _dataContratacao != null;

  // "data_validade" field.
  DateTime? _dataValidade;
  DateTime? get dataValidade => _dataValidade;
  set dataValidade(DateTime? val) => _dataValidade = val;

  bool hasDataValidade() => _dataValidade != null;

  // "proxima_cobranca" field.
  DateTime? _proximaCobranca;
  DateTime? get proximaCobranca => _proximaCobranca;
  set proximaCobranca(DateTime? val) => _proximaCobranca = val;

  bool hasProximaCobranca() => _proximaCobranca != null;

  // "downgrade_data" field.
  DateTime? _downgradeData;
  DateTime? get downgradeData => _downgradeData;
  set downgradeData(DateTime? val) => _downgradeData = val;

  bool hasDowngradeData() => _downgradeData != null;

  // "upgrade_data" field.
  DateTime? _upgradeData;
  DateTime? get upgradeData => _upgradeData;
  set upgradeData(DateTime? val) => _upgradeData = val;

  bool hasUpgradeData() => _upgradeData != null;

  // "dias_restantes" field.
  int? _diasRestantes;
  int get diasRestantes => _diasRestantes ?? 0;
  set diasRestantes(int? val) => _diasRestantes = val;

  void incrementDiasRestantes(int amount) =>
      diasRestantes = diasRestantes + amount;

  bool hasDiasRestantes() => _diasRestantes != null;

  // "progressoBar" field.
  double? _progressoBar;
  double get progressoBar => _progressoBar ?? 0.0;
  set progressoBar(double? val) => _progressoBar = val;

  void incrementProgressoBar(double amount) =>
      progressoBar = progressoBar + amount;

  bool hasProgressoBar() => _progressoBar != null;

  // "storageSizeUsed" field.
  double? _storageSizeUsed;
  double get storageSizeUsed => _storageSizeUsed ?? 0.0;
  set storageSizeUsed(double? val) => _storageSizeUsed = val;

  void incrementStorageSizeUsed(double amount) =>
      storageSizeUsed = storageSizeUsed + amount;

  bool hasStorageSizeUsed() => _storageSizeUsed != null;

  static DataAmbienteStruct fromMap(Map<String, dynamic> data) =>
      DataAmbienteStruct(
        id: data['id'] as String?,
        nome: data['nome'] as String?,
        criadoEm: data['criado_em'] as DateTime?,
        logo: data['logo'] as String?,
        quantidadeEmpresas: castToType<int>(data['quantidade_empresas']),
        quantidadeAnalises: castToType<int>(data['quantidade_analises']),
        quantidadeUsuarios: castToType<int>(data['quantidade_usuarios']),
        usuarioId: data['usuario_id'] as String?,
        planoId: data['plano_id'] as String?,
        planoNome: data['plano_nome'] as String?,
        planoValor: castToType<double>(data['plano_valor']),
        planoPeriodicidade: data['plano_periodicidade'] as String?,
        dataContratacao: data['data_contratacao'] as DateTime?,
        dataValidade: data['data_validade'] as DateTime?,
        proximaCobranca: data['proxima_cobranca'] as DateTime?,
        downgradeData: data['downgrade_data'] as DateTime?,
        upgradeData: data['upgrade_data'] as DateTime?,
        diasRestantes: castToType<int>(data['dias_restantes']),
        progressoBar: castToType<double>(data['progressoBar']),
        storageSizeUsed: castToType<double>(data['storageSizeUsed']),
      );

  static DataAmbienteStruct? maybeFromMap(dynamic data) => data is Map
      ? DataAmbienteStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nome': _nome,
        'criado_em': _criadoEm,
        'logo': _logo,
        'quantidade_empresas': _quantidadeEmpresas,
        'quantidade_analises': _quantidadeAnalises,
        'quantidade_usuarios': _quantidadeUsuarios,
        'usuario_id': _usuarioId,
        'plano_id': _planoId,
        'plano_nome': _planoNome,
        'plano_valor': _planoValor,
        'plano_periodicidade': _planoPeriodicidade,
        'data_contratacao': _dataContratacao,
        'data_validade': _dataValidade,
        'proxima_cobranca': _proximaCobranca,
        'downgrade_data': _downgradeData,
        'upgrade_data': _upgradeData,
        'dias_restantes': _diasRestantes,
        'progressoBar': _progressoBar,
        'storageSizeUsed': _storageSizeUsed,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'criado_em': serializeParam(
          _criadoEm,
          ParamType.DateTime,
        ),
        'logo': serializeParam(
          _logo,
          ParamType.String,
        ),
        'quantidade_empresas': serializeParam(
          _quantidadeEmpresas,
          ParamType.int,
        ),
        'quantidade_analises': serializeParam(
          _quantidadeAnalises,
          ParamType.int,
        ),
        'quantidade_usuarios': serializeParam(
          _quantidadeUsuarios,
          ParamType.int,
        ),
        'usuario_id': serializeParam(
          _usuarioId,
          ParamType.String,
        ),
        'plano_id': serializeParam(
          _planoId,
          ParamType.String,
        ),
        'plano_nome': serializeParam(
          _planoNome,
          ParamType.String,
        ),
        'plano_valor': serializeParam(
          _planoValor,
          ParamType.double,
        ),
        'plano_periodicidade': serializeParam(
          _planoPeriodicidade,
          ParamType.String,
        ),
        'data_contratacao': serializeParam(
          _dataContratacao,
          ParamType.DateTime,
        ),
        'data_validade': serializeParam(
          _dataValidade,
          ParamType.DateTime,
        ),
        'proxima_cobranca': serializeParam(
          _proximaCobranca,
          ParamType.DateTime,
        ),
        'downgrade_data': serializeParam(
          _downgradeData,
          ParamType.DateTime,
        ),
        'upgrade_data': serializeParam(
          _upgradeData,
          ParamType.DateTime,
        ),
        'dias_restantes': serializeParam(
          _diasRestantes,
          ParamType.int,
        ),
        'progressoBar': serializeParam(
          _progressoBar,
          ParamType.double,
        ),
        'storageSizeUsed': serializeParam(
          _storageSizeUsed,
          ParamType.double,
        ),
      }.withoutNulls;

  static DataAmbienteStruct fromSerializableMap(Map<String, dynamic> data) =>
      DataAmbienteStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        criadoEm: deserializeParam(
          data['criado_em'],
          ParamType.DateTime,
          false,
        ),
        logo: deserializeParam(
          data['logo'],
          ParamType.String,
          false,
        ),
        quantidadeEmpresas: deserializeParam(
          data['quantidade_empresas'],
          ParamType.int,
          false,
        ),
        quantidadeAnalises: deserializeParam(
          data['quantidade_analises'],
          ParamType.int,
          false,
        ),
        quantidadeUsuarios: deserializeParam(
          data['quantidade_usuarios'],
          ParamType.int,
          false,
        ),
        usuarioId: deserializeParam(
          data['usuario_id'],
          ParamType.String,
          false,
        ),
        planoId: deserializeParam(
          data['plano_id'],
          ParamType.String,
          false,
        ),
        planoNome: deserializeParam(
          data['plano_nome'],
          ParamType.String,
          false,
        ),
        planoValor: deserializeParam(
          data['plano_valor'],
          ParamType.double,
          false,
        ),
        planoPeriodicidade: deserializeParam(
          data['plano_periodicidade'],
          ParamType.String,
          false,
        ),
        dataContratacao: deserializeParam(
          data['data_contratacao'],
          ParamType.DateTime,
          false,
        ),
        dataValidade: deserializeParam(
          data['data_validade'],
          ParamType.DateTime,
          false,
        ),
        proximaCobranca: deserializeParam(
          data['proxima_cobranca'],
          ParamType.DateTime,
          false,
        ),
        downgradeData: deserializeParam(
          data['downgrade_data'],
          ParamType.DateTime,
          false,
        ),
        upgradeData: deserializeParam(
          data['upgrade_data'],
          ParamType.DateTime,
          false,
        ),
        diasRestantes: deserializeParam(
          data['dias_restantes'],
          ParamType.int,
          false,
        ),
        progressoBar: deserializeParam(
          data['progressoBar'],
          ParamType.double,
          false,
        ),
        storageSizeUsed: deserializeParam(
          data['storageSizeUsed'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'DataAmbienteStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DataAmbienteStruct &&
        id == other.id &&
        nome == other.nome &&
        criadoEm == other.criadoEm &&
        logo == other.logo &&
        quantidadeEmpresas == other.quantidadeEmpresas &&
        quantidadeAnalises == other.quantidadeAnalises &&
        quantidadeUsuarios == other.quantidadeUsuarios &&
        usuarioId == other.usuarioId &&
        planoId == other.planoId &&
        planoNome == other.planoNome &&
        planoValor == other.planoValor &&
        planoPeriodicidade == other.planoPeriodicidade &&
        dataContratacao == other.dataContratacao &&
        dataValidade == other.dataValidade &&
        proximaCobranca == other.proximaCobranca &&
        downgradeData == other.downgradeData &&
        upgradeData == other.upgradeData &&
        diasRestantes == other.diasRestantes &&
        progressoBar == other.progressoBar &&
        storageSizeUsed == other.storageSizeUsed;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        nome,
        criadoEm,
        logo,
        quantidadeEmpresas,
        quantidadeAnalises,
        quantidadeUsuarios,
        usuarioId,
        planoId,
        planoNome,
        planoValor,
        planoPeriodicidade,
        dataContratacao,
        dataValidade,
        proximaCobranca,
        downgradeData,
        upgradeData,
        diasRestantes,
        progressoBar,
        storageSizeUsed
      ]);
}

DataAmbienteStruct createDataAmbienteStruct({
  String? id,
  String? nome,
  DateTime? criadoEm,
  String? logo,
  int? quantidadeEmpresas,
  int? quantidadeAnalises,
  int? quantidadeUsuarios,
  String? usuarioId,
  String? planoId,
  String? planoNome,
  double? planoValor,
  String? planoPeriodicidade,
  DateTime? dataContratacao,
  DateTime? dataValidade,
  DateTime? proximaCobranca,
  DateTime? downgradeData,
  DateTime? upgradeData,
  int? diasRestantes,
  double? progressoBar,
  double? storageSizeUsed,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DataAmbienteStruct(
      id: id,
      nome: nome,
      criadoEm: criadoEm,
      logo: logo,
      quantidadeEmpresas: quantidadeEmpresas,
      quantidadeAnalises: quantidadeAnalises,
      quantidadeUsuarios: quantidadeUsuarios,
      usuarioId: usuarioId,
      planoId: planoId,
      planoNome: planoNome,
      planoValor: planoValor,
      planoPeriodicidade: planoPeriodicidade,
      dataContratacao: dataContratacao,
      dataValidade: dataValidade,
      proximaCobranca: proximaCobranca,
      downgradeData: downgradeData,
      upgradeData: upgradeData,
      diasRestantes: diasRestantes,
      progressoBar: progressoBar,
      storageSizeUsed: storageSizeUsed,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DataAmbienteStruct? updateDataAmbienteStruct(
  DataAmbienteStruct? dataAmbiente, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    dataAmbiente
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDataAmbienteStructData(
  Map<String, dynamic> firestoreData,
  DataAmbienteStruct? dataAmbiente,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (dataAmbiente == null) {
    return;
  }
  if (dataAmbiente.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && dataAmbiente.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final dataAmbienteData =
      getDataAmbienteFirestoreData(dataAmbiente, forFieldValue);
  final nestedData =
      dataAmbienteData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = dataAmbiente.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDataAmbienteFirestoreData(
  DataAmbienteStruct? dataAmbiente, [
  bool forFieldValue = false,
]) {
  if (dataAmbiente == null) {
    return {};
  }
  final firestoreData = mapToFirestore(dataAmbiente.toMap());

  // Add any Firestore field values
  dataAmbiente.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDataAmbienteListFirestoreData(
  List<DataAmbienteStruct>? dataAmbientes,
) =>
    dataAmbientes?.map((e) => getDataAmbienteFirestoreData(e, true)).toList() ??
    [];
