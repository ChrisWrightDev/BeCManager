import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TasksRecord extends FirestoreRecord {
  TasksRecord._(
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

  // "completed_on" field.
  DateTime? _completedOn;
  DateTime? get completedOn => _completedOn;
  bool hasCompletedOn() => _completedOn != null;

  // "phase_ref" field.
  DocumentReference? _phaseRef;
  DocumentReference? get phaseRef => _phaseRef;
  bool hasPhaseRef() => _phaseRef != null;

  // "project_ref" field.
  DocumentReference? _projectRef;
  DocumentReference? get projectRef => _projectRef;
  bool hasProjectRef() => _projectRef != null;

  // "type" field.
  TaskTypes? _type;
  TaskTypes? get type => _type;
  bool hasType() => _type != null;

  // "sub_tasks" field.
  List<DocumentReference>? _subTasks;
  List<DocumentReference> get subTasks => _subTasks ?? const [];
  bool hasSubTasks() => _subTasks != null;

  // "is_complete" field.
  bool? _isComplete;
  bool get isComplete => _isComplete ?? false;
  bool hasIsComplete() => _isComplete != null;

  // "due_by" field.
  DateTime? _dueBy;
  DateTime? get dueBy => _dueBy;
  bool hasDueBy() => _dueBy != null;

  // "completed_by_user" field.
  DocumentReference? _completedByUser;
  DocumentReference? get completedByUser => _completedByUser;
  bool hasCompletedByUser() => _completedByUser != null;

  // "tank_number" field.
  String? _tankNumber;
  String get tankNumber => _tankNumber ?? '';
  bool hasTankNumber() => _tankNumber != null;

  // "items" field.
  List<String>? _items;
  List<String> get items => _items ?? const [];
  bool hasItems() => _items != null;

  // "time_sensitive" field.
  bool? _timeSensitive;
  bool get timeSensitive => _timeSensitive ?? false;
  bool hasTimeSensitive() => _timeSensitive != null;

  // "exclude_from_dailies" field.
  bool? _excludeFromDailies;
  bool get excludeFromDailies => _excludeFromDailies ?? false;
  bool hasExcludeFromDailies() => _excludeFromDailies != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _details = snapshotData['details'] as String?;
    _completedOn = snapshotData['completed_on'] as DateTime?;
    _phaseRef = snapshotData['phase_ref'] as DocumentReference?;
    _projectRef = snapshotData['project_ref'] as DocumentReference?;
    _type = snapshotData['type'] is TaskTypes
        ? snapshotData['type']
        : deserializeEnum<TaskTypes>(snapshotData['type']);
    _subTasks = getDataList(snapshotData['sub_tasks']);
    _isComplete = snapshotData['is_complete'] as bool?;
    _dueBy = snapshotData['due_by'] as DateTime?;
    _completedByUser = snapshotData['completed_by_user'] as DocumentReference?;
    _tankNumber = snapshotData['tank_number'] as String?;
    _items = getDataList(snapshotData['items']);
    _timeSensitive = snapshotData['time_sensitive'] as bool?;
    _excludeFromDailies = snapshotData['exclude_from_dailies'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('tasks');

  static Stream<TasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TasksRecord.fromSnapshot(s));

  static Future<TasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TasksRecord.fromSnapshot(s));

  static TasksRecord fromSnapshot(DocumentSnapshot snapshot) => TasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTasksRecordData({
  String? title,
  String? details,
  DateTime? completedOn,
  DocumentReference? phaseRef,
  DocumentReference? projectRef,
  TaskTypes? type,
  bool? isComplete,
  DateTime? dueBy,
  DocumentReference? completedByUser,
  String? tankNumber,
  bool? timeSensitive,
  bool? excludeFromDailies,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'details': details,
      'completed_on': completedOn,
      'phase_ref': phaseRef,
      'project_ref': projectRef,
      'type': type,
      'is_complete': isComplete,
      'due_by': dueBy,
      'completed_by_user': completedByUser,
      'tank_number': tankNumber,
      'time_sensitive': timeSensitive,
      'exclude_from_dailies': excludeFromDailies,
    }.withoutNulls,
  );

  return firestoreData;
}

class TasksRecordDocumentEquality implements Equality<TasksRecord> {
  const TasksRecordDocumentEquality();

  @override
  bool equals(TasksRecord? e1, TasksRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.details == e2?.details &&
        e1?.completedOn == e2?.completedOn &&
        e1?.phaseRef == e2?.phaseRef &&
        e1?.projectRef == e2?.projectRef &&
        e1?.type == e2?.type &&
        listEquality.equals(e1?.subTasks, e2?.subTasks) &&
        e1?.isComplete == e2?.isComplete &&
        e1?.dueBy == e2?.dueBy &&
        e1?.completedByUser == e2?.completedByUser &&
        e1?.tankNumber == e2?.tankNumber &&
        listEquality.equals(e1?.items, e2?.items) &&
        e1?.timeSensitive == e2?.timeSensitive &&
        e1?.excludeFromDailies == e2?.excludeFromDailies;
  }

  @override
  int hash(TasksRecord? e) => const ListEquality().hash([
        e?.title,
        e?.details,
        e?.completedOn,
        e?.phaseRef,
        e?.projectRef,
        e?.type,
        e?.subTasks,
        e?.isComplete,
        e?.dueBy,
        e?.completedByUser,
        e?.tankNumber,
        e?.items,
        e?.timeSensitive,
        e?.excludeFromDailies
      ]);

  @override
  bool isValidKey(Object? o) => o is TasksRecord;
}
