// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class FrequencyStruct extends FFFirebaseStruct {
  FrequencyStruct({
    int? cycles,
    String? timeUnit,
    int? numberOfTimeUnits,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _cycles = cycles,
        _timeUnit = timeUnit,
        _numberOfTimeUnits = numberOfTimeUnits,
        super(firestoreUtilData);

  // "cycles" field.
  int? _cycles;
  int get cycles => _cycles ?? 0;
  set cycles(int? val) => _cycles = val;

  void incrementCycles(int amount) => cycles = cycles + amount;

  bool hasCycles() => _cycles != null;

  // "time_unit" field.
  String? _timeUnit;
  String get timeUnit => _timeUnit ?? '';
  set timeUnit(String? val) => _timeUnit = val;

  bool hasTimeUnit() => _timeUnit != null;

  // "number_of_time_units" field.
  int? _numberOfTimeUnits;
  int get numberOfTimeUnits => _numberOfTimeUnits ?? 0;
  set numberOfTimeUnits(int? val) => _numberOfTimeUnits = val;

  void incrementNumberOfTimeUnits(int amount) =>
      numberOfTimeUnits = numberOfTimeUnits + amount;

  bool hasNumberOfTimeUnits() => _numberOfTimeUnits != null;

  static FrequencyStruct fromMap(Map<String, dynamic> data) => FrequencyStruct(
        cycles: castToType<int>(data['cycles']),
        timeUnit: data['time_unit'] as String?,
        numberOfTimeUnits: castToType<int>(data['number_of_time_units']),
      );

  static FrequencyStruct? maybeFromMap(dynamic data) => data is Map
      ? FrequencyStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'cycles': _cycles,
        'time_unit': _timeUnit,
        'number_of_time_units': _numberOfTimeUnits,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'cycles': serializeParam(
          _cycles,
          ParamType.int,
        ),
        'time_unit': serializeParam(
          _timeUnit,
          ParamType.String,
        ),
        'number_of_time_units': serializeParam(
          _numberOfTimeUnits,
          ParamType.int,
        ),
      }.withoutNulls;

  static FrequencyStruct fromSerializableMap(Map<String, dynamic> data) =>
      FrequencyStruct(
        cycles: deserializeParam(
          data['cycles'],
          ParamType.int,
          false,
        ),
        timeUnit: deserializeParam(
          data['time_unit'],
          ParamType.String,
          false,
        ),
        numberOfTimeUnits: deserializeParam(
          data['number_of_time_units'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FrequencyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FrequencyStruct &&
        cycles == other.cycles &&
        timeUnit == other.timeUnit &&
        numberOfTimeUnits == other.numberOfTimeUnits;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([cycles, timeUnit, numberOfTimeUnits]);
}

FrequencyStruct createFrequencyStruct({
  int? cycles,
  String? timeUnit,
  int? numberOfTimeUnits,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    FrequencyStruct(
      cycles: cycles,
      timeUnit: timeUnit,
      numberOfTimeUnits: numberOfTimeUnits,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

FrequencyStruct? updateFrequencyStruct(
  FrequencyStruct? frequency, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    frequency
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addFrequencyStructData(
  Map<String, dynamic> firestoreData,
  FrequencyStruct? frequency,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (frequency == null) {
    return;
  }
  if (frequency.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && frequency.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final frequencyData = getFrequencyFirestoreData(frequency, forFieldValue);
  final nestedData = frequencyData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = frequency.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getFrequencyFirestoreData(
  FrequencyStruct? frequency, [
  bool forFieldValue = false,
]) {
  if (frequency == null) {
    return {};
  }
  final firestoreData = mapToFirestore(frequency.toMap());

  // Add any Firestore field values
  frequency.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getFrequencyListFirestoreData(
  List<FrequencyStruct>? frequencys,
) =>
    frequencys?.map((e) => getFrequencyFirestoreData(e, true)).toList() ?? [];
