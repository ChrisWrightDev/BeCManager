import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProjectsRecord extends FirestoreRecord {
  ProjectsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "start_date" field.
  DateTime? _startDate;
  DateTime? get startDate => _startDate;
  bool hasStartDate() => _startDate != null;

  // "due_date" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "created_by" field.
  DocumentReference? _createdBy;
  DocumentReference? get createdBy => _createdBy;
  bool hasCreatedBy() => _createdBy != null;

  // "project_team" field.
  List<DocumentReference>? _projectTeam;
  List<DocumentReference> get projectTeam => _projectTeam ?? const [];
  bool hasProjectTeam() => _projectTeam != null;

  // "completed" field.
  bool? _completed;
  bool get completed => _completed ?? false;
  bool hasCompleted() => _completed != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "current_phase" field.
  DocumentReference? _currentPhase;
  DocumentReference? get currentPhase => _currentPhase;
  bool hasCurrentPhase() => _currentPhase != null;

  // "tank_id" field.
  String? _tankId;
  String get tankId => _tankId ?? '';
  bool hasTankId() => _tankId != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _startDate = snapshotData['start_date'] as DateTime?;
    _dueDate = snapshotData['due_date'] as DateTime?;
    _createdBy = snapshotData['created_by'] as DocumentReference?;
    _projectTeam = getDataList(snapshotData['project_team']);
    _completed = snapshotData['completed'] as bool?;
    _type = snapshotData['type'] as String?;
    _currentPhase = snapshotData['current_phase'] as DocumentReference?;
    _tankId = snapshotData['tank_id'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('projects');

  static Stream<ProjectsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProjectsRecord.fromSnapshot(s));

  static Future<ProjectsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProjectsRecord.fromSnapshot(s));

  static ProjectsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProjectsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProjectsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProjectsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProjectsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProjectsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProjectsRecordData({
  String? title,
  DateTime? startDate,
  DateTime? dueDate,
  DocumentReference? createdBy,
  bool? completed,
  String? type,
  DocumentReference? currentPhase,
  String? tankId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'start_date': startDate,
      'due_date': dueDate,
      'created_by': createdBy,
      'completed': completed,
      'type': type,
      'current_phase': currentPhase,
      'tank_id': tankId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProjectsRecordDocumentEquality implements Equality<ProjectsRecord> {
  const ProjectsRecordDocumentEquality();

  @override
  bool equals(ProjectsRecord? e1, ProjectsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.startDate == e2?.startDate &&
        e1?.dueDate == e2?.dueDate &&
        e1?.createdBy == e2?.createdBy &&
        listEquality.equals(e1?.projectTeam, e2?.projectTeam) &&
        e1?.completed == e2?.completed &&
        e1?.type == e2?.type &&
        e1?.currentPhase == e2?.currentPhase &&
        e1?.tankId == e2?.tankId;
  }

  @override
  int hash(ProjectsRecord? e) => const ListEquality().hash([
        e?.title,
        e?.startDate,
        e?.dueDate,
        e?.createdBy,
        e?.projectTeam,
        e?.completed,
        e?.type,
        e?.currentPhase,
        e?.tankId
      ]);

  @override
  bool isValidKey(Object? o) => o is ProjectsRecord;
}
