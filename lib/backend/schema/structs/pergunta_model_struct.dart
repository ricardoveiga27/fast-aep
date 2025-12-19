// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PerguntaModelStruct extends FFFirebaseStruct {
  PerguntaModelStruct({
    int? id,
    String? texto,
    String? respostaComentario,
    String? respostaImagem,
    DateTime? respostaData,
    String? repostaSelecionada,
    int? tipoResposta,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _texto = texto,
        _respostaComentario = respostaComentario,
        _respostaImagem = respostaImagem,
        _respostaData = respostaData,
        _repostaSelecionada = repostaSelecionada,
        _tipoResposta = tipoResposta,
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

  // "respostaComentario" field.
  String? _respostaComentario;
  String get respostaComentario => _respostaComentario ?? '';
  set respostaComentario(String? val) => _respostaComentario = val;

  bool hasRespostaComentario() => _respostaComentario != null;

  // "respostaImagem" field.
  String? _respostaImagem;
  String get respostaImagem => _respostaImagem ?? '';
  set respostaImagem(String? val) => _respostaImagem = val;

  bool hasRespostaImagem() => _respostaImagem != null;

  // "respostaData" field.
  DateTime? _respostaData;
  DateTime? get respostaData => _respostaData;
  set respostaData(DateTime? val) => _respostaData = val;

  bool hasRespostaData() => _respostaData != null;

  // "repostaSelecionada" field.
  String? _repostaSelecionada;
  String get repostaSelecionada => _repostaSelecionada ?? '';
  set repostaSelecionada(String? val) => _repostaSelecionada = val;

  bool hasRepostaSelecionada() => _repostaSelecionada != null;

  // "tipoResposta" field.
  int? _tipoResposta;
  int get tipoResposta => _tipoResposta ?? 0;
  set tipoResposta(int? val) => _tipoResposta = val;

  void incrementTipoResposta(int amount) =>
      tipoResposta = tipoResposta + amount;

  bool hasTipoResposta() => _tipoResposta != null;

  static PerguntaModelStruct fromMap(Map<String, dynamic> data) =>
      PerguntaModelStruct(
        id: castToType<int>(data['id']),
        texto: data['texto'] as String?,
        respostaComentario: data['respostaComentario'] as String?,
        respostaImagem: data['respostaImagem'] as String?,
        respostaData: data['respostaData'] as DateTime?,
        repostaSelecionada: data['repostaSelecionada'] as String?,
        tipoResposta: castToType<int>(data['tipoResposta']),
      );

  static PerguntaModelStruct? maybeFromMap(dynamic data) => data is Map
      ? PerguntaModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'texto': _texto,
        'respostaComentario': _respostaComentario,
        'respostaImagem': _respostaImagem,
        'respostaData': _respostaData,
        'repostaSelecionada': _repostaSelecionada,
        'tipoResposta': _tipoResposta,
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
        'respostaComentario': serializeParam(
          _respostaComentario,
          ParamType.String,
        ),
        'respostaImagem': serializeParam(
          _respostaImagem,
          ParamType.String,
        ),
        'respostaData': serializeParam(
          _respostaData,
          ParamType.DateTime,
        ),
        'repostaSelecionada': serializeParam(
          _repostaSelecionada,
          ParamType.String,
        ),
        'tipoResposta': serializeParam(
          _tipoResposta,
          ParamType.int,
        ),
      }.withoutNulls;

  static PerguntaModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      PerguntaModelStruct(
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
        respostaComentario: deserializeParam(
          data['respostaComentario'],
          ParamType.String,
          false,
        ),
        respostaImagem: deserializeParam(
          data['respostaImagem'],
          ParamType.String,
          false,
        ),
        respostaData: deserializeParam(
          data['respostaData'],
          ParamType.DateTime,
          false,
        ),
        repostaSelecionada: deserializeParam(
          data['repostaSelecionada'],
          ParamType.String,
          false,
        ),
        tipoResposta: deserializeParam(
          data['tipoResposta'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'PerguntaModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PerguntaModelStruct &&
        id == other.id &&
        texto == other.texto &&
        respostaComentario == other.respostaComentario &&
        respostaImagem == other.respostaImagem &&
        respostaData == other.respostaData &&
        repostaSelecionada == other.repostaSelecionada &&
        tipoResposta == other.tipoResposta;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        texto,
        respostaComentario,
        respostaImagem,
        respostaData,
        repostaSelecionada,
        tipoResposta
      ]);
}

PerguntaModelStruct createPerguntaModelStruct({
  int? id,
  String? texto,
  String? respostaComentario,
  String? respostaImagem,
  DateTime? respostaData,
  String? repostaSelecionada,
  int? tipoResposta,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PerguntaModelStruct(
      id: id,
      texto: texto,
      respostaComentario: respostaComentario,
      respostaImagem: respostaImagem,
      respostaData: respostaData,
      repostaSelecionada: repostaSelecionada,
      tipoResposta: tipoResposta,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PerguntaModelStruct? updatePerguntaModelStruct(
  PerguntaModelStruct? perguntaModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    perguntaModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPerguntaModelStructData(
  Map<String, dynamic> firestoreData,
  PerguntaModelStruct? perguntaModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (perguntaModel == null) {
    return;
  }
  if (perguntaModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && perguntaModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final perguntaModelData =
      getPerguntaModelFirestoreData(perguntaModel, forFieldValue);
  final nestedData =
      perguntaModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = perguntaModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPerguntaModelFirestoreData(
  PerguntaModelStruct? perguntaModel, [
  bool forFieldValue = false,
]) {
  if (perguntaModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(perguntaModel.toMap());

  // Add any Firestore field values
  perguntaModel.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPerguntaModelListFirestoreData(
  List<PerguntaModelStruct>? perguntaModels,
) =>
    perguntaModels
        ?.map((e) => getPerguntaModelFirestoreData(e, true))
        .toList() ??
    [];
