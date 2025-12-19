import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChecklistModelosRecord extends FirestoreRecord {
  ChecklistModelosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "modelo" field.
  CheckListModelStruct? _modelo;
  CheckListModelStruct get modelo => _modelo ?? CheckListModelStruct();
  bool hasModelo() => _modelo != null;

  void _initializeFields() {
    _modelo = snapshotData['modelo'] is CheckListModelStruct
        ? snapshotData['modelo']
        : CheckListModelStruct.maybeFromMap(snapshotData['modelo']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('checklist_modelos');

  static Stream<ChecklistModelosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChecklistModelosRecord.fromSnapshot(s));

  static Future<ChecklistModelosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ChecklistModelosRecord.fromSnapshot(s));

  static ChecklistModelosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChecklistModelosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChecklistModelosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChecklistModelosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChecklistModelosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChecklistModelosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChecklistModelosRecordData({
  CheckListModelStruct? modelo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'modelo': CheckListModelStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "modelo" field.
  addCheckListModelStructData(firestoreData, modelo, 'modelo');

  return firestoreData;
}

class ChecklistModelosRecordDocumentEquality
    implements Equality<ChecklistModelosRecord> {
  const ChecklistModelosRecordDocumentEquality();

  @override
  bool equals(ChecklistModelosRecord? e1, ChecklistModelosRecord? e2) {
    return e1?.modelo == e2?.modelo;
  }

  @override
  int hash(ChecklistModelosRecord? e) => const ListEquality().hash([e?.modelo]);

  @override
  bool isValidKey(Object? o) => o is ChecklistModelosRecord;
}
