// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RespostaModelStruct extends FFFirebaseStruct {
  RespostaModelStruct({
    int? id,
    String? texto,
    String? tipo,
    String? valor,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _texto = texto,
        _tipo = tipo,
        _valor = valor,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "texto" field.
  String? _texto;
  String get texto => _texto ?? '';
  set texto(String? val) => _texto = val;

  bool hasTexto() => _texto != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "valor" field.
  String? _valor;
  String get valor => _valor ?? '';
  set valor(String? val) => _valor = val;

  bool hasValor() => _valor != null;

  static RespostaModelStruct fromMap(Map<String, dynamic> data) =>
      RespostaModelStruct(
        id: castToType<int>(data['id']),
        texto: data['texto'] as String?,
        tipo: data['tipo'] as String?,
        valor: data['valor'] as String?,
      );

  static RespostaModelStruct? maybeFromMap(dynamic data) => data is Map
      ? RespostaModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'texto': _texto,
        'tipo': _tipo,
        'valor': _valor,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'texto': serializeParam(
          _texto,
          ParamType.String,
        ),
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'valor': serializeParam(
          _valor,
          ParamType.String,
        ),
      }.withoutNulls;

  static RespostaModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      RespostaModelStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        texto: deserializeParam(
          data['texto'],
          ParamType.String,
          false,
        ),
        tipo: deserializeParam(
          data['tipo'],
          ParamType.String,
          false,
        ),
        valor: deserializeParam(
          data['valor'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RespostaModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RespostaModelStruct &&
        id == other.id &&
        texto == other.texto &&
        tipo == other.tipo &&
        valor == other.valor;
  }

  @override
  int get hashCode => const ListEquality().hash([id, texto, tipo, valor]);
}

RespostaModelStruct createRespostaModelStruct({
  int? id,
  String? texto,
  String? tipo,
  String? valor,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RespostaModelStruct(
      id: id,
      texto: texto,
      tipo: tipo,
      valor: valor,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RespostaModelStruct? updateRespostaModelStruct(
  RespostaModelStruct? respostaModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    respostaModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRespostaModelStructData(
  Map<String, dynamic> firestoreData,
  RespostaModelStruct? respostaModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (respostaModel == null) {
    return;
  }
  if (respostaModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && respostaModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final respostaModelData =
      getRespostaModelFirestoreData(respostaModel, forFieldValue);
  final nestedData =
      respostaModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = respostaModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRespostaModelFirestoreData(
  RespostaModelStruct? respostaModel, [
  bool forFieldValue = false,
]) {
  if (respostaModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(respostaModel.toMap());

  // Add any Firestore field values
  respostaModel.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRespostaModelListFirestoreData(
  List<RespostaModelStruct>? respostaModels,
) =>
    respostaModels
        ?.map((e) => getRespostaModelFirestoreData(e, true))
        .toList() ??
    [];
