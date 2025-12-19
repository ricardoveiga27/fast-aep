import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "shortDescription" field.
  String? _shortDescription;
  String get shortDescription => _shortDescription ?? '';
  bool hasShortDescription() => _shortDescription != null;

  // "last_active_time" field.
  DateTime? _lastActiveTime;
  DateTime? get lastActiveTime => _lastActiveTime;
  bool hasLastActiveTime() => _lastActiveTime != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "isMaster" field.
  bool? _isMaster;
  bool get isMaster => _isMaster ?? false;
  bool hasIsMaster() => _isMaster != null;

  // "isEditor" field.
  bool? _isEditor;
  bool get isEditor => _isEditor ?? false;
  bool hasIsEditor() => _isEditor != null;

  // "isClientUser" field.
  bool? _isClientUser;
  bool get isClientUser => _isClientUser ?? false;
  bool hasIsClientUser() => _isClientUser != null;

  // "usuario_id" field.
  String? _usuarioId;
  String get usuarioId => _usuarioId ?? '';
  bool hasUsuarioId() => _usuarioId != null;

  // "ambiente_id" field.
  String? _ambienteId;
  String get ambienteId => _ambienteId ?? '';
  bool hasAmbienteId() => _ambienteId != null;

  // "empresa_id" field.
  String? _empresaId;
  String get empresaId => _empresaId ?? '';
  bool hasEmpresaId() => _empresaId != null;

  // "papel" field.
  TipoUsuario? _papel;
  TipoUsuario? get papel => _papel;
  bool hasPapel() => _papel != null;

  // "cpf" field.
  String? _cpf;
  String get cpf => _cpf ?? '';
  bool hasCpf() => _cpf != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _shortDescription = snapshotData['shortDescription'] as String?;
    _lastActiveTime = snapshotData['last_active_time'] as DateTime?;
    _title = snapshotData['title'] as String?;
    _isMaster = snapshotData['isMaster'] as bool?;
    _isEditor = snapshotData['isEditor'] as bool?;
    _isClientUser = snapshotData['isClientUser'] as bool?;
    _usuarioId = snapshotData['usuario_id'] as String?;
    _ambienteId = snapshotData['ambiente_id'] as String?;
    _empresaId = snapshotData['empresa_id'] as String?;
    _papel = snapshotData['papel'] is TipoUsuario
        ? snapshotData['papel']
        : deserializeEnum<TipoUsuario>(snapshotData['papel']);
    _cpf = snapshotData['cpf'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? shortDescription,
  DateTime? lastActiveTime,
  String? title,
  bool? isMaster,
  bool? isEditor,
  bool? isClientUser,
  String? usuarioId,
  String? ambienteId,
  String? empresaId,
  TipoUsuario? papel,
  String? cpf,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'shortDescription': shortDescription,
      'last_active_time': lastActiveTime,
      'title': title,
      'isMaster': isMaster,
      'isEditor': isEditor,
      'isClientUser': isClientUser,
      'usuario_id': usuarioId,
      'ambiente_id': ambienteId,
      'empresa_id': empresaId,
      'papel': papel,
      'cpf': cpf,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.shortDescription == e2?.shortDescription &&
        e1?.lastActiveTime == e2?.lastActiveTime &&
        e1?.title == e2?.title &&
        e1?.isMaster == e2?.isMaster &&
        e1?.isEditor == e2?.isEditor &&
        e1?.isClientUser == e2?.isClientUser &&
        e1?.usuarioId == e2?.usuarioId &&
        e1?.ambienteId == e2?.ambienteId &&
        e1?.empresaId == e2?.empresaId &&
        e1?.papel == e2?.papel &&
        e1?.cpf == e2?.cpf;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.shortDescription,
        e?.lastActiveTime,
        e?.title,
        e?.isMaster,
        e?.isEditor,
        e?.isClientUser,
        e?.usuarioId,
        e?.ambienteId,
        e?.empresaId,
        e?.papel,
        e?.cpf
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
