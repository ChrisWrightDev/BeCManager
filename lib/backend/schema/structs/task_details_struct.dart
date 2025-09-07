// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TaskDetailsStruct extends FFFirebaseStruct {
  TaskDetailsStruct({
    String? title,
    String? details,
    bool? excludeFromDailies,
    bool? isComplete,
    List<String>? items,
    FrequencyStruct? frequency,
    bool? timeSensitive,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _title = title,
        _details = details,
        _excludeFromDailies = excludeFromDailies,
        _isComplete = isComplete,
        _items = items,
        _frequency = frequency,
        _timeSensitive = timeSensitive,
        super(firestoreUtilData);

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "details" field.
  String? _details;
  String get details => _details ?? '';
  set details(String? val) => _details = val;

  bool hasDetails() => _details != null;

  // "exclude_from_dailies" field.
  bool? _excludeFromDailies;
  bool get excludeFromDailies => _excludeFromDailies ?? false;
  set excludeFromDailies(bool? val) => _excludeFromDailies = val;

  bool hasExcludeFromDailies() => _excludeFromDailies != null;

  // "is_complete" field.
  bool? _isComplete;
  bool get isComplete => _isComplete ?? false;
  set isComplete(bool? val) => _isComplete = val;

  bool hasIsComplete() => _isComplete != null;

  // "items" field.
  List<String>? _items;
  List<String> get items => _items ?? const [];
  set items(List<String>? val) => _items = val;

  void updateItems(Function(List<String>) updateFn) {
    updateFn(_items ??= []);
  }

  bool hasItems() => _items != null;

  // "frequency" field.
  FrequencyStruct? _frequency;
  FrequencyStruct get frequency => _frequency ?? FrequencyStruct();
  set frequency(FrequencyStruct? val) => _frequency = val;

  void updateFrequency(Function(FrequencyStruct) updateFn) {
    updateFn(_frequency ??= FrequencyStruct());
  }

  bool hasFrequency() => _frequency != null;

  // "time_sensitive" field.
  bool? _timeSensitive;
  bool get timeSensitive => _timeSensitive ?? false;
  set timeSensitive(bool? val) => _timeSensitive = val;

  bool hasTimeSensitive() => _timeSensitive != null;

  static TaskDetailsStruct fromMap(Map<String, dynamic> data) =>
      TaskDetailsStruct(
        title: data['title'] as String?,
        details: data['details'] as String?,
        excludeFromDailies: data['exclude_from_dailies'] as bool?,
        isComplete: data['is_complete'] as bool?,
        items: getDataList(data['items']),
        frequency: data['frequency'] is FrequencyStruct
            ? data['frequency']
            : FrequencyStruct.maybeFromMap(data['frequency']),
        timeSensitive: data['time_sensitive'] as bool?,
      );

  static TaskDetailsStruct? maybeFromMap(dynamic data) => data is Map
      ? TaskDetailsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'details': _details,
        'exclude_from_dailies': _excludeFromDailies,
        'is_complete': _isComplete,
        'items': _items,
        'frequency': _frequency?.toMap(),
        'time_sensitive': _timeSensitive,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'details': serializeParam(
          _details,
          ParamType.String,
        ),
        'exclude_from_dailies': serializeParam(
          _excludeFromDailies,
          ParamType.bool,
        ),
        'is_complete': serializeParam(
          _isComplete,
          ParamType.bool,
        ),
        'items': serializeParam(
          _items,
          ParamType.String,
          isList: true,
        ),
        'frequency': serializeParam(
          _frequency,
          ParamType.DataStruct,
        ),
        'time_sensitive': serializeParam(
          _timeSensitive,
          ParamType.bool,
        ),
      }.withoutNulls;

  static TaskDetailsStruct fromSerializableMap(Map<String, dynamic> data) =>
      TaskDetailsStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        details: deserializeParam(
          data['details'],
          ParamType.String,
          false,
        ),
        excludeFromDailies: deserializeParam(
          data['exclude_from_dailies'],
          ParamType.bool,
          false,
        ),
        isComplete: deserializeParam(
          data['is_complete'],
          ParamType.bool,
          false,
        ),
        items: deserializeParam<String>(
          data['items'],
          ParamType.String,
          true,
        ),
        frequency: deserializeStructParam(
          data['frequency'],
          ParamType.DataStruct,
          false,
          structBuilder: FrequencyStruct.fromSerializableMap,
        ),
        timeSensitive: deserializeParam(
          data['time_sensitive'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'TaskDetailsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is TaskDetailsStruct &&
        title == other.title &&
        details == other.details &&
        excludeFromDailies == other.excludeFromDailies &&
        isComplete == other.isComplete &&
        listEquality.equals(items, other.items) &&
        frequency == other.frequency &&
        timeSensitive == other.timeSensitive;
  }

  @override
  int get hashCode => const ListEquality().hash([
        title,
        details,
        excludeFromDailies,
        isComplete,
        items,
        frequency,
        timeSensitive
      ]);
}

TaskDetailsStruct createTaskDetailsStruct({
  String? title,
  String? details,
  bool? excludeFromDailies,
  bool? isComplete,
  FrequencyStruct? frequency,
  bool? timeSensitive,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TaskDetailsStruct(
      title: title,
      details: details,
      excludeFromDailies: excludeFromDailies,
      isComplete: isComplete,
      frequency: frequency ?? (clearUnsetFields ? FrequencyStruct() : null),
      timeSensitive: timeSensitive,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TaskDetailsStruct? updateTaskDetailsStruct(
  TaskDetailsStruct? taskDetails, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    taskDetails
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTaskDetailsStructData(
  Map<String, dynamic> firestoreData,
  TaskDetailsStruct? taskDetails,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (taskDetails == null) {
    return;
  }
  if (taskDetails.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && taskDetails.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final taskDetailsData =
      getTaskDetailsFirestoreData(taskDetails, forFieldValue);
  final nestedData =
      taskDetailsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = taskDetails.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTaskDetailsFirestoreData(
  TaskDetailsStruct? taskDetails, [
  bool forFieldValue = false,
]) {
  if (taskDetails == null) {
    return {};
  }
  final firestoreData = mapToFirestore(taskDetails.toMap());

  // Handle nested data for "frequency" field.
  addFrequencyStructData(
    firestoreData,
    taskDetails.hasFrequency() ? taskDetails.frequency : null,
    'frequency',
    forFieldValue,
  );

  // Add any Firestore field values
  taskDetails.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTaskDetailsListFirestoreData(
  List<TaskDetailsStruct>? taskDetailss,
) =>
    taskDetailss?.map((e) => getTaskDetailsFirestoreData(e, true)).toList() ??
    [];
