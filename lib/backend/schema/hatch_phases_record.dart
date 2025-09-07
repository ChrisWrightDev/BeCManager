import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HatchPhasesRecord extends FirestoreRecord {
  HatchPhasesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "food1" field.
  String? _food1;
  String get food1 => _food1 ?? '';
  bool hasFood1() => _food1 != null;

  // "food2" field.
  String? _food2;
  String get food2 => _food2 ?? '';
  bool hasFood2() => _food2 != null;

  // "food3" field.
  String? _food3;
  String get food3 => _food3 ?? '';
  bool hasFood3() => _food3 != null;

  // "feeding_frequency" field.
  int? _feedingFrequency;
  int get feedingFrequency => _feedingFrequency ?? 0;
  bool hasFeedingFrequency() => _feedingFrequency != null;

  // "food1_amount" field.
  String? _food1Amount;
  String get food1Amount => _food1Amount ?? '';
  bool hasFood1Amount() => _food1Amount != null;

  // "food2_amount" field.
  String? _food2Amount;
  String get food2Amount => _food2Amount ?? '';
  bool hasFood2Amount() => _food2Amount != null;

  // "food3_amount" field.
  String? _food3Amount;
  String get food3Amount => _food3Amount ?? '';
  bool hasFood3Amount() => _food3Amount != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _food1 = snapshotData['food1'] as String?;
    _food2 = snapshotData['food2'] as String?;
    _food3 = snapshotData['food3'] as String?;
    _feedingFrequency = castToType<int>(snapshotData['feeding_frequency']);
    _food1Amount = snapshotData['food1_amount'] as String?;
    _food2Amount = snapshotData['food2_amount'] as String?;
    _food3Amount = snapshotData['food3_amount'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('hatch_phases');

  static Stream<HatchPhasesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HatchPhasesRecord.fromSnapshot(s));

  static Future<HatchPhasesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HatchPhasesRecord.fromSnapshot(s));

  static HatchPhasesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HatchPhasesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HatchPhasesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HatchPhasesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HatchPhasesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HatchPhasesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHatchPhasesRecordData({
  String? title,
  String? food1,
  String? food2,
  String? food3,
  int? feedingFrequency,
  String? food1Amount,
  String? food2Amount,
  String? food3Amount,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'food1': food1,
      'food2': food2,
      'food3': food3,
      'feeding_frequency': feedingFrequency,
      'food1_amount': food1Amount,
      'food2_amount': food2Amount,
      'food3_amount': food3Amount,
    }.withoutNulls,
  );

  return firestoreData;
}

class HatchPhasesRecordDocumentEquality implements Equality<HatchPhasesRecord> {
  const HatchPhasesRecordDocumentEquality();

  @override
  bool equals(HatchPhasesRecord? e1, HatchPhasesRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.food1 == e2?.food1 &&
        e1?.food2 == e2?.food2 &&
        e1?.food3 == e2?.food3 &&
        e1?.feedingFrequency == e2?.feedingFrequency &&
        e1?.food1Amount == e2?.food1Amount &&
        e1?.food2Amount == e2?.food2Amount &&
        e1?.food3Amount == e2?.food3Amount;
  }

  @override
  int hash(HatchPhasesRecord? e) => const ListEquality().hash([
        e?.title,
        e?.food1,
        e?.food2,
        e?.food3,
        e?.feedingFrequency,
        e?.food1Amount,
        e?.food2Amount,
        e?.food3Amount
      ]);

  @override
  bool isValidKey(Object? o) => o is HatchPhasesRecord;
}
