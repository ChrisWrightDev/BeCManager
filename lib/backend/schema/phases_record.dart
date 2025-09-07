import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PhasesRecord extends FirestoreRecord {
  PhasesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "details" field.
  String? _details;
  String get details => _details ?? '';
  bool hasDetails() => _details != null;

  // "due_date" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "project_ref" field.
  DocumentReference? _projectRef;
  DocumentReference? get projectRef => _projectRef;
  bool hasProjectRef() => _projectRef != null;

  // "next_phase" field.
  DocumentReference? _nextPhase;
  DocumentReference? get nextPhase => _nextPhase;
  bool hasNextPhase() => _nextPhase != null;

  // "tasks" field.
  List<TaskDetailsStruct>? _tasks;
  List<TaskDetailsStruct> get tasks => _tasks ?? const [];
  bool hasTasks() => _tasks != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _details = snapshotData['details'] as String?;
    _dueDate = snapshotData['due_date'] as DateTime?;
    _projectRef = snapshotData['project_ref'] as DocumentReference?;
    _nextPhase = snapshotData['next_phase'] as DocumentReference?;
    _tasks = getStructList(
      snapshotData['tasks'],
      TaskDetailsStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('phases');

  static Stream<PhasesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PhasesRecord.fromSnapshot(s));

  static Future<PhasesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PhasesRecord.fromSnapshot(s));

  static PhasesRecord fromSnapshot(DocumentSnapshot snapshot) => PhasesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PhasesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PhasesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PhasesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PhasesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPhasesRecordData({
  String? title,
  String? details,
  DateTime? dueDate,
  DocumentReference? projectRef,
  DocumentReference? nextPhase,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'details': details,
      'due_date': dueDate,
      'project_ref': projectRef,
      'next_phase': nextPhase,
    }.withoutNulls,
  );

  return firestoreData;
}

class PhasesRecordDocumentEquality implements Equality<PhasesRecord> {
  const PhasesRecordDocumentEquality();

  @override
  bool equals(PhasesRecord? e1, PhasesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.details == e2?.details &&
        e1?.dueDate == e2?.dueDate &&
        e1?.projectRef == e2?.projectRef &&
        e1?.nextPhase == e2?.nextPhase &&
        listEquality.equals(e1?.tasks, e2?.tasks);
  }

  @override
  int hash(PhasesRecord? e) => const ListEquality().hash([
        e?.title,
        e?.details,
        e?.dueDate,
        e?.projectRef,
        e?.nextPhase,
        e?.tasks
      ]);

  @override
  bool isValidKey(Object? o) => o is PhasesRecord;
}
