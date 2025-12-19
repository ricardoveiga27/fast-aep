// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class AssinaturaUserStruct extends FFFirebaseStruct {
  AssinaturaUserStruct({
    String? nome,
    String? cargo,
    DateTime? dataHora,
    LatLng? localizacao,
    String? localizacaoAddress,
    DocumentReference? userRef,
    String? userRefNome,
    String? assinaturaImageURL,
    DateTime? dataHoraTermino,
    bool? encerrado,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nome = nome,
        _cargo = cargo,
        _dataHora = dataHora,
        _localizacao = localizacao,
        _localizacaoAddress = localizacaoAddress,
        _userRef = userRef,
        _userRefNome = userRefNome,
        _assinaturaImageURL = assinaturaImageURL,
        _dataHoraTermino = dataHoraTermino,
        _encerrado = encerrado,
        super(firestoreUtilData);

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "cargo" field.
  String? _cargo;
  String get cargo => _cargo ?? '';
  set cargo(String? val) => _cargo = val;

  bool hasCargo() => _cargo != null;

  // "dataHora" field.
  DateTime? _dataHora;
  DateTime? get dataHora => _dataHora;
  set dataHora(DateTime? val) => _dataHora = val;

  bool hasDataHora() => _dataHora != null;

  // "localizacao" field.
  LatLng? _localizacao;
  LatLng? get localizacao => _localizacao;
  set localizacao(LatLng? val) => _localizacao = val;

  bool hasLocalizacao() => _localizacao != null;

  // "localizacao_address" field.
  String? _localizacaoAddress;
  String get localizacaoAddress => _localizacaoAddress ?? '';
  set localizacaoAddress(String? val) => _localizacaoAddress = val;

  bool hasLocalizacaoAddress() => _localizacaoAddress != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  set userRef(DocumentReference? val) => _userRef = val;

  bool hasUserRef() => _userRef != null;

  // "userRefNome" field.
  String? _userRefNome;
  String get userRefNome => _userRefNome ?? '';
  set userRefNome(String? val) => _userRefNome = val;

  bool hasUserRefNome() => _userRefNome != null;

  // "assinaturaImageURL" field.
  String? _assinaturaImageURL;
  String get assinaturaImageURL => _assinaturaImageURL ?? '';
  set assinaturaImageURL(String? val) => _assinaturaImageURL = val;

  bool hasAssinaturaImageURL() => _assinaturaImageURL != null;

  // "dataHoraTermino" field.
  DateTime? _dataHoraTermino;
  DateTime? get dataHoraTermino => _dataHoraTermino;
  set dataHoraTermino(DateTime? val) => _dataHoraTermino = val;

  bool hasDataHoraTermino() => _dataHoraTermino != null;

  // "encerrado" field.
  bool? _encerrado;
  bool get encerrado => _encerrado ?? false;
  set encerrado(bool? val) => _encerrado = val;

  bool hasEncerrado() => _encerrado != null;

  static AssinaturaUserStruct fromMap(Map<String, dynamic> data) =>
      AssinaturaUserStruct(
        nome: data['nome'] as String?,
        cargo: data['cargo'] as String?,
        dataHora: data['dataHora'] as DateTime?,
        localizacao: data['localizacao'] as LatLng?,
        localizacaoAddress: data['localizacao_address'] as String?,
        userRef: data['userRef'] as DocumentReference?,
        userRefNome: data['userRefNome'] as String?,
        assinaturaImageURL: data['assinaturaImageURL'] as String?,
        dataHoraTermino: data['dataHoraTermino'] as DateTime?,
        encerrado: data['encerrado'] as bool?,
      );

  static AssinaturaUserStruct? maybeFromMap(dynamic data) => data is Map
      ? AssinaturaUserStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nome': _nome,
        'cargo': _cargo,
        'dataHora': _dataHora,
        'localizacao': _localizacao,
        'localizacao_address': _localizacaoAddress,
        'userRef': _userRef,
        'userRefNome': _userRefNome,
        'assinaturaImageURL': _assinaturaImageURL,
        'dataHoraTermino': _dataHoraTermino,
        'encerrado': _encerrado,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'cargo': serializeParam(
          _cargo,
          ParamType.String,
        ),
        'dataHora': serializeParam(
          _dataHora,
          ParamType.DateTime,
        ),
        'localizacao': serializeParam(
          _localizacao,
          ParamType.LatLng,
        ),
        'localizacao_address': serializeParam(
          _localizacaoAddress,
          ParamType.String,
        ),
        'userRef': serializeParam(
          _userRef,
          ParamType.DocumentReference,
        ),
        'userRefNome': serializeParam(
          _userRefNome,
          ParamType.String,
        ),
        'assinaturaImageURL': serializeParam(
          _assinaturaImageURL,
          ParamType.String,
        ),
        'dataHoraTermino': serializeParam(
          _dataHoraTermino,
          ParamType.DateTime,
        ),
        'encerrado': serializeParam(
          _encerrado,
          ParamType.bool,
        ),
      }.withoutNulls;

  static AssinaturaUserStruct fromSerializableMap(Map<String, dynamic> data) =>
      AssinaturaUserStruct(
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        cargo: deserializeParam(
          data['cargo'],
          ParamType.String,
          false,
        ),
        dataHora: deserializeParam(
          data['dataHora'],
          ParamType.DateTime,
          false,
        ),
        localizacao: deserializeParam(
          data['localizacao'],
          ParamType.LatLng,
          false,
        ),
        localizacaoAddress: deserializeParam(
          data['localizacao_address'],
          ParamType.String,
          false,
        ),
        userRef: deserializeParam(
          data['userRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        userRefNome: deserializeParam(
          data['userRefNome'],
          ParamType.String,
          false,
        ),
        assinaturaImageURL: deserializeParam(
          data['assinaturaImageURL'],
          ParamType.String,
          false,
        ),
        dataHoraTermino: deserializeParam(
          data['dataHoraTermino'],
          ParamType.DateTime,
          false,
        ),
        encerrado: deserializeParam(
          data['encerrado'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'AssinaturaUserStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AssinaturaUserStruct &&
        nome == other.nome &&
        cargo == other.cargo &&
        dataHora == other.dataHora &&
        localizacao == other.localizacao &&
        localizacaoAddress == other.localizacaoAddress &&
        userRef == other.userRef &&
        userRefNome == other.userRefNome &&
        assinaturaImageURL == other.assinaturaImageURL &&
        dataHoraTermino == other.dataHoraTermino &&
        encerrado == other.encerrado;
  }

  @override
  int get hashCode => const ListEquality().hash([
        nome,
        cargo,
        dataHora,
        localizacao,
        localizacaoAddress,
        userRef,
        userRefNome,
        assinaturaImageURL,
        dataHoraTermino,
        encerrado
      ]);
}

AssinaturaUserStruct createAssinaturaUserStruct({
  String? nome,
  String? cargo,
  DateTime? dataHora,
  LatLng? localizacao,
  String? localizacaoAddress,
  DocumentReference? userRef,
  String? userRefNome,
  String? assinaturaImageURL,
  DateTime? dataHoraTermino,
  bool? encerrado,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AssinaturaUserStruct(
      nome: nome,
      cargo: cargo,
      dataHora: dataHora,
      localizacao: localizacao,
      localizacaoAddress: localizacaoAddress,
      userRef: userRef,
      userRefNome: userRefNome,
      assinaturaImageURL: assinaturaImageURL,
      dataHoraTermino: dataHoraTermino,
      encerrado: encerrado,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AssinaturaUserStruct? updateAssinaturaUserStruct(
  AssinaturaUserStruct? assinaturaUser, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    assinaturaUser
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAssinaturaUserStructData(
  Map<String, dynamic> firestoreData,
  AssinaturaUserStruct? assinaturaUser,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (assinaturaUser == null) {
    return;
  }
  if (assinaturaUser.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && assinaturaUser.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final assinaturaUserData =
      getAssinaturaUserFirestoreData(assinaturaUser, forFieldValue);
  final nestedData =
      assinaturaUserData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = assinaturaUser.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAssinaturaUserFirestoreData(
  AssinaturaUserStruct? assinaturaUser, [
  bool forFieldValue = false,
]) {
  if (assinaturaUser == null) {
    return {};
  }
  final firestoreData = mapToFirestore(assinaturaUser.toMap());

  // Add any Firestore field values
  assinaturaUser.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAssinaturaUserListFirestoreData(
  List<AssinaturaUserStruct>? assinaturaUsers,
) =>
    assinaturaUsers
        ?.map((e) => getAssinaturaUserFirestoreData(e, true))
        .toList() ??
    [];
