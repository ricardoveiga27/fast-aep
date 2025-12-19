// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CheckListModelStruct extends FFFirebaseStruct {
  CheckListModelStruct({
    DocumentReference? createRef,
    DocumentReference? empresaRef,
    List<PerguntaModelStruct>? perguntas,
    DateTime? created,
    bool? isPublic,
    DocumentReference? modeloRef,
    DocumentReference? aplicadoRef,
    String? nome,
    String? descricao,
    SetorStruct? setor,
    List<AssinaturaUserStruct>? assinaturas,
    DateTime? terminated,
    int? step,
    List<DateTime>? timelineAbertura,
    List<DateTime>? timelineFechamento,
    String? linkPDF,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _createRef = createRef,
        _empresaRef = empresaRef,
        _perguntas = perguntas,
        _created = created,
        _isPublic = isPublic,
        _modeloRef = modeloRef,
        _aplicadoRef = aplicadoRef,
        _nome = nome,
        _descricao = descricao,
        _setor = setor,
        _assinaturas = assinaturas,
        _terminated = terminated,
        _step = step,
        _timelineAbertura = timelineAbertura,
        _timelineFechamento = timelineFechamento,
        _linkPDF = linkPDF,
        super(firestoreUtilData);

  // "createRef" field.
  DocumentReference? _createRef;
  DocumentReference? get createRef => _createRef;
  set createRef(DocumentReference? val) => _createRef = val;

  bool hasCreateRef() => _createRef != null;

  // "empresaRef" field.
  DocumentReference? _empresaRef;
  DocumentReference? get empresaRef => _empresaRef;
  set empresaRef(DocumentReference? val) => _empresaRef = val;

  bool hasEmpresaRef() => _empresaRef != null;

  // "perguntas" field.
  List<PerguntaModelStruct>? _perguntas;
  List<PerguntaModelStruct> get perguntas => _perguntas ?? const [];
  set perguntas(List<PerguntaModelStruct>? val) => _perguntas = val;

  void updatePerguntas(Function(List<PerguntaModelStruct>) updateFn) {
    updateFn(_perguntas ??= []);
  }

  bool hasPerguntas() => _perguntas != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  set created(DateTime? val) => _created = val;

  bool hasCreated() => _created != null;

  // "isPublic" field.
  bool? _isPublic;
  bool get isPublic => _isPublic ?? false;
  set isPublic(bool? val) => _isPublic = val;

  bool hasIsPublic() => _isPublic != null;

  // "modeloRef" field.
  DocumentReference? _modeloRef;
  DocumentReference? get modeloRef => _modeloRef;
  set modeloRef(DocumentReference? val) => _modeloRef = val;

  bool hasModeloRef() => _modeloRef != null;

  // "aplicadoRef" field.
  DocumentReference? _aplicadoRef;
  DocumentReference? get aplicadoRef => _aplicadoRef;
  set aplicadoRef(DocumentReference? val) => _aplicadoRef = val;

  bool hasAplicadoRef() => _aplicadoRef != null;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  set descricao(String? val) => _descricao = val;

  bool hasDescricao() => _descricao != null;

  // "setor" field.
  SetorStruct? _setor;
  SetorStruct get setor => _setor ?? SetorStruct();
  set setor(SetorStruct? val) => _setor = val;

  void updateSetor(Function(SetorStruct) updateFn) {
    updateFn(_setor ??= SetorStruct());
  }

  bool hasSetor() => _setor != null;

  // "assinaturas" field.
  List<AssinaturaUserStruct>? _assinaturas;
  List<AssinaturaUserStruct> get assinaturas => _assinaturas ?? const [];
  set assinaturas(List<AssinaturaUserStruct>? val) => _assinaturas = val;

  void updateAssinaturas(Function(List<AssinaturaUserStruct>) updateFn) {
    updateFn(_assinaturas ??= []);
  }

  bool hasAssinaturas() => _assinaturas != null;

  // "terminated" field.
  DateTime? _terminated;
  DateTime? get terminated => _terminated;
  set terminated(DateTime? val) => _terminated = val;

  bool hasTerminated() => _terminated != null;

  // "step" field.
  int? _step;
  int get step => _step ?? 0;
  set step(int? val) => _step = val;

  void incrementStep(int amount) => step = step + amount;

  bool hasStep() => _step != null;

  // "timelineAbertura" field.
  List<DateTime>? _timelineAbertura;
  List<DateTime> get timelineAbertura => _timelineAbertura ?? const [];
  set timelineAbertura(List<DateTime>? val) => _timelineAbertura = val;

  void updateTimelineAbertura(Function(List<DateTime>) updateFn) {
    updateFn(_timelineAbertura ??= []);
  }

  bool hasTimelineAbertura() => _timelineAbertura != null;

  // "timelineFechamento" field.
  List<DateTime>? _timelineFechamento;
  List<DateTime> get timelineFechamento => _timelineFechamento ?? const [];
  set timelineFechamento(List<DateTime>? val) => _timelineFechamento = val;

  void updateTimelineFechamento(Function(List<DateTime>) updateFn) {
    updateFn(_timelineFechamento ??= []);
  }

  bool hasTimelineFechamento() => _timelineFechamento != null;

  // "linkPDF" field.
  String? _linkPDF;
  String get linkPDF => _linkPDF ?? '';
  set linkPDF(String? val) => _linkPDF = val;

  bool hasLinkPDF() => _linkPDF != null;

  static CheckListModelStruct fromMap(Map<String, dynamic> data) =>
      CheckListModelStruct(
        createRef: data['createRef'] as DocumentReference?,
        empresaRef: data['empresaRef'] as DocumentReference?,
        perguntas: getStructList(
          data['perguntas'],
          PerguntaModelStruct.fromMap,
        ),
        created: data['created'] as DateTime?,
        isPublic: data['isPublic'] as bool?,
        modeloRef: data['modeloRef'] as DocumentReference?,
        aplicadoRef: data['aplicadoRef'] as DocumentReference?,
        nome: data['nome'] as String?,
        descricao: data['descricao'] as String?,
        setor: data['setor'] is SetorStruct
            ? data['setor']
            : SetorStruct.maybeFromMap(data['setor']),
        assinaturas: getStructList(
          data['assinaturas'],
          AssinaturaUserStruct.fromMap,
        ),
        terminated: data['terminated'] as DateTime?,
        step: castToType<int>(data['step']),
        timelineAbertura: getDataList(data['timelineAbertura']),
        timelineFechamento: getDataList(data['timelineFechamento']),
        linkPDF: data['linkPDF'] as String?,
      );

  static CheckListModelStruct? maybeFromMap(dynamic data) => data is Map
      ? CheckListModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'createRef': _createRef,
        'empresaRef': _empresaRef,
        'perguntas': _perguntas?.map((e) => e.toMap()).toList(),
        'created': _created,
        'isPublic': _isPublic,
        'modeloRef': _modeloRef,
        'aplicadoRef': _aplicadoRef,
        'nome': _nome,
        'descricao': _descricao,
        'setor': _setor?.toMap(),
        'assinaturas': _assinaturas?.map((e) => e.toMap()).toList(),
        'terminated': _terminated,
        'step': _step,
        'timelineAbertura': _timelineAbertura,
        'timelineFechamento': _timelineFechamento,
        'linkPDF': _linkPDF,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'createRef': serializeParam(
          _createRef,
          ParamType.DocumentReference,
        ),
        'empresaRef': serializeParam(
          _empresaRef,
          ParamType.DocumentReference,
        ),
        'perguntas': serializeParam(
          _perguntas,
          ParamType.DataStruct,
          isList: true,
        ),
        'created': serializeParam(
          _created,
          ParamType.DateTime,
        ),
        'isPublic': serializeParam(
          _isPublic,
          ParamType.bool,
        ),
        'modeloRef': serializeParam(
          _modeloRef,
          ParamType.DocumentReference,
        ),
        'aplicadoRef': serializeParam(
          _aplicadoRef,
          ParamType.DocumentReference,
        ),
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'descricao': serializeParam(
          _descricao,
          ParamType.String,
        ),
        'setor': serializeParam(
          _setor,
          ParamType.DataStruct,
        ),
        'assinaturas': serializeParam(
          _assinaturas,
          ParamType.DataStruct,
          isList: true,
        ),
        'terminated': serializeParam(
          _terminated,
          ParamType.DateTime,
        ),
        'step': serializeParam(
          _step,
          ParamType.int,
        ),
        'timelineAbertura': serializeParam(
          _timelineAbertura,
          ParamType.DateTime,
          isList: true,
        ),
        'timelineFechamento': serializeParam(
          _timelineFechamento,
          ParamType.DateTime,
          isList: true,
        ),
        'linkPDF': serializeParam(
          _linkPDF,
          ParamType.String,
        ),
      }.withoutNulls;

  static CheckListModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      CheckListModelStruct(
        createRef: deserializeParam(
          data['createRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        empresaRef: deserializeParam(
          data['empresaRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['empresas'],
        ),
        perguntas: deserializeStructParam<PerguntaModelStruct>(
          data['perguntas'],
          ParamType.DataStruct,
          true,
          structBuilder: PerguntaModelStruct.fromSerializableMap,
        ),
        created: deserializeParam(
          data['created'],
          ParamType.DateTime,
          false,
        ),
        isPublic: deserializeParam(
          data['isPublic'],
          ParamType.bool,
          false,
        ),
        modeloRef: deserializeParam(
          data['modeloRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['checklist_modelos'],
        ),
        aplicadoRef: deserializeParam(
          data['aplicadoRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['empresas', 'checklist_aplicados'],
        ),
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        descricao: deserializeParam(
          data['descricao'],
          ParamType.String,
          false,
        ),
        setor: deserializeStructParam(
          data['setor'],
          ParamType.DataStruct,
          false,
          structBuilder: SetorStruct.fromSerializableMap,
        ),
        assinaturas: deserializeStructParam<AssinaturaUserStruct>(
          data['assinaturas'],
          ParamType.DataStruct,
          true,
          structBuilder: AssinaturaUserStruct.fromSerializableMap,
        ),
        terminated: deserializeParam(
          data['terminated'],
          ParamType.DateTime,
          false,
        ),
        step: deserializeParam(
          data['step'],
          ParamType.int,
          false,
        ),
        timelineAbertura: deserializeParam<DateTime>(
          data['timelineAbertura'],
          ParamType.DateTime,
          true,
        ),
        timelineFechamento: deserializeParam<DateTime>(
          data['timelineFechamento'],
          ParamType.DateTime,
          true,
        ),
        linkPDF: deserializeParam(
          data['linkPDF'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CheckListModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is CheckListModelStruct &&
        createRef == other.createRef &&
        empresaRef == other.empresaRef &&
        listEquality.equals(perguntas, other.perguntas) &&
        created == other.created &&
        isPublic == other.isPublic &&
        modeloRef == other.modeloRef &&
        aplicadoRef == other.aplicadoRef &&
        nome == other.nome &&
        descricao == other.descricao &&
        setor == other.setor &&
        listEquality.equals(assinaturas, other.assinaturas) &&
        terminated == other.terminated &&
        step == other.step &&
        listEquality.equals(timelineAbertura, other.timelineAbertura) &&
        listEquality.equals(timelineFechamento, other.timelineFechamento) &&
        linkPDF == other.linkPDF;
  }

  @override
  int get hashCode => const ListEquality().hash([
        createRef,
        empresaRef,
        perguntas,
        created,
        isPublic,
        modeloRef,
        aplicadoRef,
        nome,
        descricao,
        setor,
        assinaturas,
        terminated,
        step,
        timelineAbertura,
        timelineFechamento,
        linkPDF
      ]);
}

CheckListModelStruct createCheckListModelStruct({
  DocumentReference? createRef,
  DocumentReference? empresaRef,
  DateTime? created,
  bool? isPublic,
  DocumentReference? modeloRef,
  DocumentReference? aplicadoRef,
  String? nome,
  String? descricao,
  SetorStruct? setor,
  DateTime? terminated,
  int? step,
  String? linkPDF,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CheckListModelStruct(
      createRef: createRef,
      empresaRef: empresaRef,
      created: created,
      isPublic: isPublic,
      modeloRef: modeloRef,
      aplicadoRef: aplicadoRef,
      nome: nome,
      descricao: descricao,
      setor: setor ?? (clearUnsetFields ? SetorStruct() : null),
      terminated: terminated,
      step: step,
      linkPDF: linkPDF,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CheckListModelStruct? updateCheckListModelStruct(
  CheckListModelStruct? checkListModel, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    checkListModel
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCheckListModelStructData(
  Map<String, dynamic> firestoreData,
  CheckListModelStruct? checkListModel,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (checkListModel == null) {
    return;
  }
  if (checkListModel.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && checkListModel.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final checkListModelData =
      getCheckListModelFirestoreData(checkListModel, forFieldValue);
  final nestedData =
      checkListModelData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = checkListModel.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCheckListModelFirestoreData(
  CheckListModelStruct? checkListModel, [
  bool forFieldValue = false,
]) {
  if (checkListModel == null) {
    return {};
  }
  final firestoreData = mapToFirestore(checkListModel.toMap());

  // Handle nested data for "setor" field.
  addSetorStructData(
    firestoreData,
    checkListModel.hasSetor() ? checkListModel.setor : null,
    'setor',
    forFieldValue,
  );

  // Add any Firestore field values
  checkListModel.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCheckListModelListFirestoreData(
  List<CheckListModelStruct>? checkListModels,
) =>
    checkListModels
        ?.map((e) => getCheckListModelFirestoreData(e, true))
        .toList() ??
    [];
