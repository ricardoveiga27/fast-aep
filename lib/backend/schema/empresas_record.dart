import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EmpresasRecord extends FirestoreRecord {
  EmpresasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "razaoSocial" field.
  String? _razaoSocial;
  String get razaoSocial => _razaoSocial ?? '';
  bool hasRazaoSocial() => _razaoSocial != null;

  // "cnpj" field.
  String? _cnpj;
  String get cnpj => _cnpj ?? '';
  bool hasCnpj() => _cnpj != null;

  // "endereco" field.
  String? _endereco;
  String get endereco => _endereco ?? '';
  bool hasEndereco() => _endereco != null;

  // "cidade" field.
  String? _cidade;
  String get cidade => _cidade ?? '';
  bool hasCidade() => _cidade != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "telefone" field.
  String? _telefone;
  String get telefone => _telefone ?? '';
  bool hasTelefone() => _telefone != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "numFuncionarios" field.
  int? _numFuncionarios;
  int get numFuncionarios => _numFuncionarios ?? 0;
  bool hasNumFuncionarios() => _numFuncionarios != null;

  // "logoPath" field.
  String? _logoPath;
  String get logoPath => _logoPath ?? '';
  bool hasLogoPath() => _logoPath != null;

  // "setores" field.
  List<SetorStruct>? _setores;
  List<SetorStruct> get setores => _setores ?? const [];
  bool hasSetores() => _setores != null;

  // "userCreate" field.
  DocumentReference? _userCreate;
  DocumentReference? get userCreate => _userCreate;
  bool hasUserCreate() => _userCreate != null;

  // "userAccess" field.
  List<DocumentReference>? _userAccess;
  List<DocumentReference> get userAccess => _userAccess ?? const [];
  bool hasUserAccess() => _userAccess != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  bool hasCreated() => _created != null;

  // "modified" field.
  DateTime? _modified;
  DateTime? get modified => _modified;
  bool hasModified() => _modified != null;

  // "userModified" field.
  DocumentReference? _userModified;
  DocumentReference? get userModified => _userModified;
  bool hasUserModified() => _userModified != null;

  void _initializeFields() {
    _razaoSocial = snapshotData['razaoSocial'] as String?;
    _cnpj = snapshotData['cnpj'] as String?;
    _endereco = snapshotData['endereco'] as String?;
    _cidade = snapshotData['cidade'] as String?;
    _estado = snapshotData['estado'] as String?;
    _telefone = snapshotData['telefone'] as String?;
    _email = snapshotData['email'] as String?;
    _numFuncionarios = castToType<int>(snapshotData['numFuncionarios']);
    _logoPath = snapshotData['logoPath'] as String?;
    _setores = getStructList(
      snapshotData['setores'],
      SetorStruct.fromMap,
    );
    _userCreate = snapshotData['userCreate'] as DocumentReference?;
    _userAccess = getDataList(snapshotData['userAccess']);
    _created = snapshotData['created'] as DateTime?;
    _modified = snapshotData['modified'] as DateTime?;
    _userModified = snapshotData['userModified'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('empresas');

  static Stream<EmpresasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EmpresasRecord.fromSnapshot(s));

  static Future<EmpresasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EmpresasRecord.fromSnapshot(s));

  static EmpresasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EmpresasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EmpresasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EmpresasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EmpresasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EmpresasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEmpresasRecordData({
  String? razaoSocial,
  String? cnpj,
  String? endereco,
  String? cidade,
  String? estado,
  String? telefone,
  String? email,
  int? numFuncionarios,
  String? logoPath,
  DocumentReference? userCreate,
  DateTime? created,
  DateTime? modified,
  DocumentReference? userModified,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'razaoSocial': razaoSocial,
      'cnpj': cnpj,
      'endereco': endereco,
      'cidade': cidade,
      'estado': estado,
      'telefone': telefone,
      'email': email,
      'numFuncionarios': numFuncionarios,
      'logoPath': logoPath,
      'userCreate': userCreate,
      'created': created,
      'modified': modified,
      'userModified': userModified,
    }.withoutNulls,
  );

  return firestoreData;
}

class EmpresasRecordDocumentEquality implements Equality<EmpresasRecord> {
  const EmpresasRecordDocumentEquality();

  @override
  bool equals(EmpresasRecord? e1, EmpresasRecord? e2) {
    const listEquality = ListEquality();
    return e1?.razaoSocial == e2?.razaoSocial &&
        e1?.cnpj == e2?.cnpj &&
        e1?.endereco == e2?.endereco &&
        e1?.cidade == e2?.cidade &&
        e1?.estado == e2?.estado &&
        e1?.telefone == e2?.telefone &&
        e1?.email == e2?.email &&
        e1?.numFuncionarios == e2?.numFuncionarios &&
        e1?.logoPath == e2?.logoPath &&
        listEquality.equals(e1?.setores, e2?.setores) &&
        e1?.userCreate == e2?.userCreate &&
        listEquality.equals(e1?.userAccess, e2?.userAccess) &&
        e1?.created == e2?.created &&
        e1?.modified == e2?.modified &&
        e1?.userModified == e2?.userModified;
  }

  @override
  int hash(EmpresasRecord? e) => const ListEquality().hash([
        e?.razaoSocial,
        e?.cnpj,
        e?.endereco,
        e?.cidade,
        e?.estado,
        e?.telefone,
        e?.email,
        e?.numFuncionarios,
        e?.logoPath,
        e?.setores,
        e?.userCreate,
        e?.userAccess,
        e?.created,
        e?.modified,
        e?.userModified
      ]);

  @override
  bool isValidKey(Object? o) => o is EmpresasRecord;
}
