import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MatedPairsRecord extends FirestoreRecord {
  MatedPairsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "male_name" field.
  String? _maleName;
  String get maleName => _maleName ?? '';
  bool hasMaleName() => _maleName != null;

  // "femaie_name" field.
  String? _femaieName;
  String get femaieName => _femaieName ?? '';
  bool hasFemaieName() => _femaieName != null;

  // "tank_id" field.
  String? _tankId;
  String get tankId => _tankId ?? '';
  bool hasTankId() => _tankId != null;

  // "latest_hatch" field.
  int? _latestHatch;
  int get latestHatch => _latestHatch ?? 0;
  bool hasLatestHatch() => _latestHatch != null;

  // "incubation_time" field.
  int? _incubationTime;
  int get incubationTime => _incubationTime ?? 0;
  bool hasIncubationTime() => _incubationTime != null;

  // "lay_interval" field.
  int? _layInterval;
  int get layInterval => _layInterval ?? 0;
  bool hasLayInterval() => _layInterval != null;

  // "pair_name" field.
  String? _pairName;
  String get pairName => _pairName ?? '';
  bool hasPairName() => _pairName != null;

  void _initializeFields() {
    _maleName = snapshotData['male_name'] as String?;
    _femaieName = snapshotData['femaie_name'] as String?;
    _tankId = snapshotData['tank_id'] as String?;
    _latestHatch = castToType<int>(snapshotData['latest_hatch']);
    _incubationTime = castToType<int>(snapshotData['incubation_time']);
    _layInterval = castToType<int>(snapshotData['lay_interval']);
    _pairName = snapshotData['pair_name'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('mated_pairs');

  static Stream<MatedPairsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MatedPairsRecord.fromSnapshot(s));

  static Future<MatedPairsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MatedPairsRecord.fromSnapshot(s));

  static MatedPairsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MatedPairsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MatedPairsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MatedPairsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MatedPairsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MatedPairsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMatedPairsRecordData({
  String? maleName,
  String? femaieName,
  String? tankId,
  int? latestHatch,
  int? incubationTime,
  int? layInterval,
  String? pairName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'male_name': maleName,
      'femaie_name': femaieName,
      'tank_id': tankId,
      'latest_hatch': latestHatch,
      'incubation_time': incubationTime,
      'lay_interval': layInterval,
      'pair_name': pairName,
    }.withoutNulls,
  );

  return firestoreData;
}

class MatedPairsRecordDocumentEquality implements Equality<MatedPairsRecord> {
  const MatedPairsRecordDocumentEquality();

  @override
  bool equals(MatedPairsRecord? e1, MatedPairsRecord? e2) {
    return e1?.maleName == e2?.maleName &&
        e1?.femaieName == e2?.femaieName &&
        e1?.tankId == e2?.tankId &&
        e1?.latestHatch == e2?.latestHatch &&
        e1?.incubationTime == e2?.incubationTime &&
        e1?.layInterval == e2?.layInterval &&
        e1?.pairName == e2?.pairName;
  }

  @override
  int hash(MatedPairsRecord? e) => const ListEquality().hash([
        e?.maleName,
        e?.femaieName,
        e?.tankId,
        e?.latestHatch,
        e?.incubationTime,
        e?.layInterval,
        e?.pairName
      ]);

  @override
  bool isValidKey(Object? o) => o is MatedPairsRecord;
}
