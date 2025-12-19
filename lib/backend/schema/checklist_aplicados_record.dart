import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChecklistAplicadosRecord extends FirestoreRecord {
  ChecklistAplicadosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "resultado" field.
  CheckListModelStruct? _resultado;
  CheckListModelStruct get resultado => _resultado ?? CheckListModelStruct();
  bool hasResultado() => _resultado != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _resultado = snapshotData['resultado'] is CheckListModelStruct
        ? snapshotData['resultado']
        : CheckListModelStruct.maybeFromMap(snapshotData['resultado']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('checklist_aplicados')
          : FirebaseFirestore.instance.collectionGroup('checklist_aplicados');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('checklist_aplicados').doc(id);

  static Stream<ChecklistAplicadosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChecklistAplicadosRecord.fromSnapshot(s));

  static Future<ChecklistAplicadosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ChecklistAplicadosRecord.fromSnapshot(s));

  static ChecklistAplicadosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChecklistAplicadosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChecklistAplicadosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChecklistAplicadosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ChecklistAplicadosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChecklistAplicadosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChecklistAplicadosRecordData({
  CheckListModelStruct? resultado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'resultado': CheckListModelStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "resultado" field.
  addCheckListModelStructData(firestoreData, resultado, 'resultado');

  return firestoreData;
}

class ChecklistAplicadosRecordDocumentEquality
    implements Equality<ChecklistAplicadosRecord> {
  const ChecklistAplicadosRecordDocumentEquality();

  @override
  bool equals(ChecklistAplicadosRecord? e1, ChecklistAplicadosRecord? e2) {
    return e1?.resultado == e2?.resultado;
  }

  @override
  int hash(ChecklistAplicadosRecord? e) =>
      const ListEquality().hash([e?.resultado]);

  @override
  bool isValidKey(Object? o) => o is ChecklistAplicadosRecord;
}
