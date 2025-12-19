import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LogsRecord extends FirestoreRecord {
  LogsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "userNome" field.
  String? _userNome;
  String get userNome => _userNome ?? '';
  bool hasUserNome() => _userNome != null;

  // "userPhoto" field.
  String? _userPhoto;
  String get userPhoto => _userPhoto ?? '';
  bool hasUserPhoto() => _userPhoto != null;

  // "userEmail" field.
  String? _userEmail;
  String get userEmail => _userEmail ?? '';
  bool hasUserEmail() => _userEmail != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "actionType" field.
  String? _actionType;
  String get actionType => _actionType ?? '';
  bool hasActionType() => _actionType != null;

  // "ambientId" field.
  String? _ambientId;
  String get ambientId => _ambientId ?? '';
  bool hasAmbientId() => _ambientId != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _userNome = snapshotData['userNome'] as String?;
    _userPhoto = snapshotData['userPhoto'] as String?;
    _userEmail = snapshotData['userEmail'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _actionType = snapshotData['actionType'] as String?;
    _ambientId = snapshotData['ambientId'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('logs');

  static Stream<LogsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LogsRecord.fromSnapshot(s));

  static Future<LogsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LogsRecord.fromSnapshot(s));

  static LogsRecord fromSnapshot(DocumentSnapshot snapshot) => LogsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LogsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LogsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LogsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LogsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLogsRecordData({
  DocumentReference? userRef,
  String? userNome,
  String? userPhoto,
  String? userEmail,
  DateTime? createdAt,
  String? actionType,
  String? ambientId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'userNome': userNome,
      'userPhoto': userPhoto,
      'userEmail': userEmail,
      'createdAt': createdAt,
      'actionType': actionType,
      'ambientId': ambientId,
    }.withoutNulls,
  );

  return firestoreData;
}

class LogsRecordDocumentEquality implements Equality<LogsRecord> {
  const LogsRecordDocumentEquality();

  @override
  bool equals(LogsRecord? e1, LogsRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.userNome == e2?.userNome &&
        e1?.userPhoto == e2?.userPhoto &&
        e1?.userEmail == e2?.userEmail &&
        e1?.createdAt == e2?.createdAt &&
        e1?.actionType == e2?.actionType &&
        e1?.ambientId == e2?.ambientId;
  }

  @override
  int hash(LogsRecord? e) => const ListEquality().hash([
        e?.userRef,
        e?.userNome,
        e?.userPhoto,
        e?.userEmail,
        e?.createdAt,
        e?.actionType,
        e?.ambientId
      ]);

  @override
  bool isValidKey(Object? o) => o is LogsRecord;
}
