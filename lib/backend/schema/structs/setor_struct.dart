// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SetorStruct extends FFFirebaseStruct {
  SetorStruct({
    String? uid,
    String? nome,
    String? descsricao,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _uid = uid,
        _nome = nome,
        _descsricao = descsricao,
        super(firestoreUtilData);

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  set uid(String? val) => _uid = val;

  bool hasUid() => _uid != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "descsricao" field.
  String? _descsricao;
  String get descsricao => _descsricao ?? '';
  set descsricao(String? val) => _descsricao = val;

  bool hasDescsricao() => _descsricao != null;

  static SetorStruct fromMap(Map<String, dynamic> data) => SetorStruct(
        uid: data['uid'] as String?,
        nome: data['nome'] as String?,
        descsricao: data['descsricao'] as String?,
      );

  static SetorStruct? maybeFromMap(dynamic data) =>
      data is Map ? SetorStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'uid': _uid,
        'nome': _nome,
        'descsricao': _descsricao,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'uid': serializeParam(
          _uid,
          ParamType.String,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'descsricao': serializeParam(
          _descsricao,
          ParamType.String,
        ),
      }.withoutNulls;

  static SetorStruct fromSerializableMap(Map<String, dynamic> data) =>
      SetorStruct(
        uid: deserializeParam(
          data['uid'],
          ParamType.String,
          false,
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        descsricao: deserializeParam(
          data['descsricao'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SetorStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SetorStruct &&
        uid == other.uid &&
        nome == other.nome &&
        descsricao == other.descsricao;
  }

  @override
  int get hashCode => const ListEquality().hash([uid, nome, descsricao]);
}

SetorStruct createSetorStruct({
  String? uid,
  String? nome,
  String? descsricao,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SetorStruct(
      uid: uid,
      nome: nome,
      descsricao: descsricao,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SetorStruct? updateSetorStruct(
  SetorStruct? setor, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    setor
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSetorStructData(
  Map<String, dynamic> firestoreData,
  SetorStruct? setor,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (setor == null) {
    return;
  }
  if (setor.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && setor.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final setorData = getSetorFirestoreData(setor, forFieldValue);
  final nestedData = setorData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = setor.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSetorFirestoreData(
  SetorStruct? setor, [
  bool forFieldValue = false,
]) {
  if (setor == null) {
    return {};
  }
  final firestoreData = mapToFirestore(setor.toMap());

  // Add any Firestore field values
  setor.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSetorListFirestoreData(
  List<SetorStruct>? setors,
) =>
    setors?.map((e) => getSetorFirestoreData(e, true)).toList() ?? [];
